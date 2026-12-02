using System.Globalization;
using Microsoft.EntityFrameworkCore;
using SIA.Application.Common.Constants;
using SIA.Application.Common.Models;
using SIA.Application.Services.System;
using SIA.Domain.Entities.Accounting;
using SIA.Domain.Enums;
using SIA.Infrastructure.Data;

namespace SIA.Infrastructure.Services;

/// <summary>
/// Helper internal terpusat untuk memvalidasi kecukupan dana serta memposting/membalik
/// jurnal kas otomatis (1-1001 Kas / 1-1002 Bank) saat pembayaran Purchase Order atau Penjualan.
/// Selalu berjalan di dalam transaksi database aktif milik pemanggil.
/// </summary>
internal static class CashJournalHelper
{
    private static readonly CultureInfo IdCulture = CultureInfo.GetCultureInfo("id-ID");

    /// <summary>Memetakan metode pembayaran ke kode akun sumber (Tunai → 1-1001 Kas, Transfer → 1-1002 Bank).</summary>
    public static string GetCashOrBankCode(PaymentMethod method) =>
        method == PaymentMethod.Transfer ? AccountCodes.Bank : AccountCodes.Cash;

    /// <summary>Memvalidasi keberadaan, status aktif, dan kecukupan saldo akun Kas/Bank sebelum pembayaran PO.</summary>
    public static async Task<Result> ValidateSufficientFundsAsync(
        AppDbContext context,
        PaymentMethod method,
        decimal amount,
        CancellationToken cancellationToken)
    {
        var code = GetCashOrBankCode(method);
        var account = await context.Accounts.SingleOrDefaultAsync(a => a.Code == code, cancellationToken);
        if (account is null || !account.IsActive)
        {
            return Result.Failure($"Akun '{code}' tidak ditemukan atau sedang nonaktif. Pastikan Bagan Akun sudah tersedia.");
        }

        await context.Entry(account).ReloadAsync(cancellationToken);

        if (amount > account.Balance)
        {
            return Result.Failure(BuildInsufficientFundsMessage(account, amount));
        }

        return Result.Success();
    }

    /// <summary>Memposting jurnal pembayaran PO: Debit 1-1004 Persediaan, Kredit 1-1001 Kas / 1-1002 Bank.</summary>
    public static Task<Result> PostPurchaseOrderPaymentJournalAsync(
        AppDbContext context,
        ITransactionNumberService transactionNumbers,
        string userId,
        string poNumber,
        string paymentNumber,
        DateTime paymentDate,
        PaymentMethod method,
        decimal amount,
        CancellationToken cancellationToken)
    {
        return PostTwoLineJournalAsync(
            context,
            transactionNumbers,
            userId,
            paymentDate,
            $"Pembayaran PO {poNumber} ({paymentNumber})",
            debitAccountCode: AccountCodes.Inventory,
            creditAccountCode: GetCashOrBankCode(method),
            amount,
            requireSufficientCreditBalance: true,
            cancellationToken);
    }

    /// <summary>Memposting jurnal penerimaan penjualan: Debit 1-1001 Kas / 1-1002 Bank, Kredit 4-1001 Penjualan.</summary>
    public static Task<Result> PostSalePaymentJournalAsync(
        AppDbContext context,
        ITransactionNumberService transactionNumbers,
        string userId,
        string invoiceNumber,
        string paymentNumber,
        DateTime paymentDate,
        PaymentMethod method,
        decimal amount,
        CancellationToken cancellationToken)
    {
        return PostTwoLineJournalAsync(
            context,
            transactionNumbers,
            userId,
            paymentDate,
            $"Penerimaan pembayaran penjualan {invoiceNumber} ({paymentNumber})",
            debitAccountCode: GetCashOrBankCode(method),
            creditAccountCode: AccountCodes.Sales,
            amount,
            requireSufficientCreditBalance: false,
            cancellationToken);
    }

    /// <summary>
    /// Membalikkan saldo akun dan melakukan soft-delete jurnal yang terkait dengan <paramref name="paymentNumber"/>.
    /// Aman apabila pembayaran lama belum memiliki jurnal otomatis.
    /// </summary>
    public static async Task ReversePaymentJournalAsync(
        AppDbContext context,
        string paymentNumber,
        CancellationToken cancellationToken)
    {
        var marker = $"({paymentNumber})";
        var journal = await context.JournalEntries
            .Include(j => j.Lines)
            .FirstOrDefaultAsync(j => EF.Functions.Like(j.Description, $"%{marker}%"), cancellationToken);

        if (journal is null)
            return;

        var accountIds = journal.Lines.Select(l => l.AccountId).Distinct().ToList();
        var accounts = await context.Accounts
            .Where(a => accountIds.Contains(a.Id))
            .ToDictionaryAsync(a => a.Id, cancellationToken);

        foreach (var account in accounts.Values)
        {
            await context.Entry(account).ReloadAsync(cancellationToken);
        }

        foreach (var line in journal.Lines)
        {
            if (accounts.TryGetValue(line.AccountId, out var account))
            {
                ApplyLineToBalance(account, line.Debit, line.Credit, reverse: true);
            }
        }

        var now = DateTime.UtcNow;
        journal.IsDeleted = true;
        journal.DeletedAt = now;
        journal.UpdatedAt = now;

        foreach (var line in journal.Lines)
        {
            line.IsDeleted = true;
            line.DeletedAt = now;
            line.UpdatedAt = now;
        }
    }

    private static async Task<Result> PostTwoLineJournalAsync(
        AppDbContext context,
        ITransactionNumberService transactionNumbers,
        string userId,
        DateTime transactionDate,
        string description,
        string debitAccountCode,
        string creditAccountCode,
        decimal amount,
        bool requireSufficientCreditBalance,
        CancellationToken cancellationToken)
    {
        var accounts = await context.Accounts
            .Where(a => a.Code == debitAccountCode || a.Code == creditAccountCode)
            .ToDictionaryAsync(a => a.Code, cancellationToken);

        if (!accounts.TryGetValue(debitAccountCode, out var debitAccount) || !debitAccount.IsActive)
        {
            return Result.Failure($"Akun '{debitAccountCode}' tidak ditemukan atau sedang nonaktif. Pastikan Bagan Akun sudah tersedia.");
        }

        if (!accounts.TryGetValue(creditAccountCode, out var creditAccount) || !creditAccount.IsActive)
        {
            return Result.Failure($"Akun '{creditAccountCode}' tidak ditemukan atau sedang nonaktif. Pastikan Bagan Akun sudah tersedia.");
        }

        await context.Entry(debitAccount).ReloadAsync(cancellationToken);
        await context.Entry(creditAccount).ReloadAsync(cancellationToken);

        if (requireSufficientCreditBalance && amount > creditAccount.Balance)
        {
            return Result.Failure(BuildInsufficientFundsMessage(creditAccount, amount));
        }

        var journalNumber = await transactionNumbers.GenerateAsync(
            TransactionTypes.JournalEntry,
            transactionDate,
            cancellationToken);

        ApplyLineToBalance(debitAccount, debit: amount, credit: 0m, reverse: false);
        ApplyLineToBalance(creditAccount, debit: 0m, credit: amount, reverse: false);

        var journal = new JournalEntry
        {
            JournalNumber = journalNumber,
            TransactionDate = transactionDate,
            Description = description,
            UserId = userId,
            Lines = new List<JournalEntryLine>
            {
                new()
                {
                    AccountId = debitAccount.Id,
                    Debit = amount,
                    Credit = 0m,
                },
                new()
                {
                    AccountId = creditAccount.Id,
                    Debit = 0m,
                    Credit = amount,
                },
            },
        };

        context.JournalEntries.Add(journal);
        return Result.Success();
    }

    private static void ApplyLineToBalance(Account account, decimal debit, decimal credit, bool reverse)
    {
        var sign = reverse ? -1m : 1m;
        if (account.NormalBalance == NormalBalance.Debit)
        {
            account.Balance += sign * (debit - credit);
        }
        else if (account.NormalBalance == NormalBalance.Credit)
        {
            account.Balance += sign * (credit - debit);
        }
    }

    private static string BuildInsufficientFundsMessage(Account account, decimal amount) =>
        $"Saldo {account.Name} ({account.Code}) tidak mencukupi (tersedia {FormatRupiah(account.Balance)}, dibutuhkan {FormatRupiah(amount)}). Silakan isi saldo melalui Jurnal Umum atau pilih metode pembayaran lain.";

    private static string FormatRupiah(decimal value)
    {
        var text = Math.Abs(value).ToString("N0", IdCulture);
        return value < 0 ? $"-Rp {text}" : $"Rp {text}";
    }
}
