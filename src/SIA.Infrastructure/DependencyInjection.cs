using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using SIA.Application.Common.Interfaces;
using SIA.Application.Services.Accounting;
using SIA.Application.Services.Inventory;
using SIA.Application.Services.Payments;
using SIA.Application.Services.Purchasing;
using SIA.Application.Services.Reporting;
using SIA.Application.Services.Sales;
using SIA.Application.Services.System;
using SIA.Infrastructure.Data;
using SIA.Infrastructure.Data.Interceptors;
using SIA.Infrastructure.Identity;
using SIA.Infrastructure.Repositories;
using SIA.Infrastructure.Services;

namespace SIA.Infrastructure;

public static class DependencyInjection
{
    public const string ConnectionStringName = "DefaultConnection";
    public const string DefaultServerVersion = "8.0.36-mysql";

    /// <summary>
    /// Mendaftarkan DbContext (MySQL/Pomelo), interceptor audit, repository, dan unit of work.
    /// Connection string diambil dari <c>ConnectionStrings:DefaultConnection</c>
    /// (user-secrets / environment variable — jangan disimpan di appsettings yang di-commit).
    /// </summary>
    public static IServiceCollection AddInfrastructure(this IServiceCollection services, IConfiguration configuration)
    {
        var connectionString = configuration.GetConnectionString(ConnectionStringName)
            ?? throw new InvalidOperationException(
                $"Connection string '{ConnectionStringName}' belum dikonfigurasi. " +
                "Atur lewat user-secrets atau environment variable 'ConnectionStrings__DefaultConnection'.");

        var serverVersion = ServerVersion.Parse(configuration["Database:ServerVersion"] ?? DefaultServerVersion);

        services.AddScoped<AuditSaveChangesInterceptor>();

        services.AddDbContext<AppDbContext>((sp, options) =>
        {
            options.UseMySql(connectionString, serverVersion,
                mySql => mySql.MigrationsAssembly(typeof(AppDbContext).Assembly.FullName));
            options.AddInterceptors(sp.GetRequiredService<AuditSaveChangesInterceptor>());
        });

        services.AddScoped(typeof(IRepository<>), typeof(Repository<>));
        services.AddScoped<IUnitOfWork, UnitOfWork>();

        // Service aplikasi (Tahap 2: data master & nomor transaksi)
        services.AddScoped<ITransactionNumberService, TransactionNumberService>();
        services.AddScoped<IAccountService, AccountService>();
        services.AddScoped<IProductService, ProductService>();
        services.AddScoped<IStockCardService, StockCardService>();
        services.AddScoped<ICustomerService, CustomerService>();
        services.AddScoped<ISupplierService, SupplierService>();

        // Service aplikasi (Tahap penjualan, pembelian & pembayaran)
        services.AddScoped<ISaleService, SaleService>();
        services.AddScoped<IPurchaseOrderService, PurchaseOrderService>();
        services.AddScoped<IPaymentService, PaymentService>();

        // Service aplikasi (Retur penjualan & retur pembelian)
        services.AddScoped<ISaleReturnService, SaleReturnService>();
        services.AddScoped<IPurchaseReturnService, PurchaseReturnService>();

        // Service aplikasi (Jurnal umum, laporan keuangan & dashboard)
        services.AddScoped<IJournalService, JournalService>();
        services.AddScoped<IFinancialReportService, FinancialReportService>();
        services.AddScoped<IDashboardService, DashboardService>();

        // Service aplikasi (Tahap Admin & Infrastruktur)
        services.AddScoped<IAuditService, AuditService>();
        services.AddScoped<IUserService, UserService>();
        services.AddScoped<IRegistrationService, RegistrationService>();
        services.AddScoped<IDatabaseHealthService, DatabaseHealthService>();

        // Identity: user, role, store EF Core. SignInManager & cookie didaftarkan di layer Web.
        services.AddIdentityCore<ApplicationUser>(options =>
            {
                options.User.RequireUniqueEmail = true;
                options.SignIn.RequireConfirmedAccount = false;

                options.Password.RequiredLength = 8;
                options.Password.RequireDigit = true;
                options.Password.RequireLowercase = true;
                options.Password.RequireUppercase = true;
                options.Password.RequireNonAlphanumeric = false;

                options.Lockout.AllowedForNewUsers = true;
                options.Lockout.MaxFailedAccessAttempts = 5;
                options.Lockout.DefaultLockoutTimeSpan = TimeSpan.FromMinutes(15);
            })
            .AddRoles<IdentityRole>()
            .AddEntityFrameworkStores<AppDbContext>()
            .AddClaimsPrincipalFactory<AppUserClaimsPrincipalFactory>();

        return services;
    }
}
