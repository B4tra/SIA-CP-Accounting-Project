using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging;

namespace SIA.Infrastructure.Data;

/// <summary>
/// Menjalankan migrasi database saat startup aplikasi dengan mekanisme retry bertahap
/// untuk mengantisipasi cold-start kontainer MySQL tanpa mengaktifkan EnableRetryOnFailure global.
/// </summary>
public static class DatabaseInitializer
{
    public const string AutoMigrateConfigKey = "Database:AutoMigrateOnStartup";

    public static async Task MigrateWithRetryAsync(
        IServiceProvider serviceProvider,
        ILogger logger,
        int maxAttempts = 5,
        TimeSpan? initialDelay = null,
        CancellationToken cancellationToken = default)
    {
        if (maxAttempts < 1)
            throw new ArgumentOutOfRangeException(nameof(maxAttempts), "Jumlah percobaan minimal 1.");

        var delay = initialDelay ?? TimeSpan.FromSeconds(2);

        for (var attempt = 1; attempt <= maxAttempts; attempt++)
        {
            try
            {
                using var scope = serviceProvider.CreateScope();
                var context = scope.ServiceProvider.GetRequiredService<AppDbContext>();
                await context.Database.MigrateAsync(cancellationToken);
                logger.LogInformation("Migrasi database berhasil diverifikasi.");
                return;
            }
            catch (OperationCanceledException)
            {
                throw;
            }
            catch (Exception ex) when (attempt < maxAttempts)
            {
                logger.LogWarning(
                    ex,
                    "Migrasi database gagal pada percobaan {Attempt}/{MaxAttempts}. Mencoba lagi dalam {DelaySeconds} detik.",
                    attempt,
                    maxAttempts,
                    delay.TotalSeconds);

                await Task.Delay(delay, cancellationToken);
                delay = TimeSpan.FromSeconds(Math.Min(delay.TotalSeconds * 2, 16));
            }
        }
    }
}
