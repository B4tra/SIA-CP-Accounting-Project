using System.Globalization;
using Microsoft.AspNetCore.Components.Server.Circuits;
using Microsoft.AspNetCore.DataProtection;
using Microsoft.AspNetCore.HttpOverrides;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Localization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.DependencyInjection.Extensions;
using MudBlazor.Services;
using SIA.Application.Common.Constants;
using SIA.Application.Common.Interfaces;
using SIA.Infrastructure;
using SIA.Infrastructure.Data;
using SIA.Infrastructure.Data.Seed;
using SIA.Infrastructure.Identity;
using SIA.Web.Components;
using SIA.Web.Health;
using SIA.Web.Security;

// Culture tunggal: Indonesia (Rp 1.250.000, tanggal dd/MM/yyyy).
var culture = new CultureInfo("id-ID");
CultureInfo.DefaultThreadCurrentCulture = culture;
CultureInfo.DefaultThreadCurrentUICulture = culture;

var builder = WebApplication.CreateBuilder(args);

// Razor Components (Blazor Server) + MudBlazor
builder.Services.AddRazorComponents()
    .AddInteractiveServerComponents();
builder.Services.AddMudServices();

// Infrastructure: DbContext, repository, Identity store
builder.Services.AddInfrastructure(builder.Configuration);

// Autentikasi cookie Identity + SignInManager
builder.Services.AddAuthentication(options =>
    {
        options.DefaultScheme = IdentityConstants.ApplicationScheme;
        options.DefaultSignInScheme = IdentityConstants.ExternalScheme;
    })
    .AddIdentityCookies();
builder.Services.ConfigureApplicationCookie(options =>
{
    options.LoginPath = "/login";
    options.LogoutPath = "/logout";
    options.AccessDeniedPath = "/access-denied";
    options.ExpireTimeSpan = TimeSpan.FromHours(8);
    options.SlidingExpiration = true;
});
new IdentityBuilder(typeof(ApplicationUser), typeof(IdentityRole), builder.Services)
    .AddSignInManager();

// Otorisasi berbasis policy (pemetaan role di SIA.Application.Common.Constants.Policies)
builder.Services.AddAuthorization(options =>
{
    foreach (var (policy, roles) in Policies.RoleMap)
    {
        options.AddPolicy(policy, p => p.RequireAuthenticatedUser().RequireRole(roles));
    }
});
builder.Services.AddCascadingAuthenticationState();

// User saat ini (dipakai service & AuditSaveChangesInterceptor)
builder.Services.AddHttpContextAccessor();
builder.Services.AddScoped<CircuitUserAccessor>();
builder.Services.TryAddEnumerable(ServiceDescriptor.Scoped<CircuitHandler, UserCircuitHandler>());
builder.Services.AddScoped<ICurrentUserService, CurrentUserService>();

// DataProtection keys persistence (mencegah logout & error antiforgery saat redeploy container)
var dataProtectionKeysPath = builder.Configuration["DataProtection:KeysPath"];
if (!string.IsNullOrWhiteSpace(dataProtectionKeysPath))
{
    Directory.CreateDirectory(dataProtectionKeysPath);
    builder.Services.AddDataProtection()
        .PersistKeysToFileSystem(new DirectoryInfo(dataProtectionKeysPath))
        .SetApplicationName("SIA.Web");
}

// Health check untuk Docker & CI/CD
builder.Services.AddHealthChecks()
    .AddCheck<DatabaseHealthCheck>("database");

var reverseProxyEnabled = builder.Configuration.GetValue<bool>("ReverseProxy:Enabled");
if (reverseProxyEnabled)
{
    builder.Services.Configure<ForwardedHeadersOptions>(options =>
    {
        options.ForwardedHeaders = ForwardedHeaders.XForwardedFor | ForwardedHeaders.XForwardedProto;
        options.KnownNetworks.Clear();
        options.KnownProxies.Clear();
    });
}

var app = builder.Build();

if (reverseProxyEnabled)
{
    app.UseForwardedHeaders();
}

// Migrasi database otomatis saat startup jika diaktifkan (mis. pada container Production)
if (builder.Configuration.GetValue<bool>(DatabaseInitializer.AutoMigrateConfigKey))
{
    var startupLogger = app.Services.GetRequiredService<ILoggerFactory>().CreateLogger("DatabaseInitializer");
    try
    {
        await DatabaseInitializer.MigrateWithRetryAsync(app.Services, startupLogger);
    }
    catch (Exception ex)
    {
        startupLogger.LogCritical(ex, "Migrasi database gagal setelah seluruh percobaan.");
        if (!app.Environment.IsDevelopment())
            throw;
    }
}

// Seeding Identity: role selalu dipastikan ada; akun uji di Development atau jika EnableDemoUsers=true;
// di Production membuat 1 Admin awal jika belum ada.
await SeedIdentityAsync(app);

// Seeding data master (Chart of Accounts & konfigurasi nomor transaksi) wajib di semua environment.
await SeedMasterDataAsync(app);

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error", createScopeForErrors: true);
    // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
    app.UseHsts();
}

if (!reverseProxyEnabled)
{
    app.UseHttpsRedirection();
}

app.UseRequestLocalization(new RequestLocalizationOptions
{
    DefaultRequestCulture = new RequestCulture(culture),
    SupportedCultures = new[] { culture },
    SupportedUICultures = new[] { culture },
});

app.UseStaticFiles();

app.UseAuthentication();
app.UseAuthorization();
app.UseAntiforgery();

app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode();

app.MapHealthChecks("/health")
    .AllowAnonymous();

// Logout: POST + antiforgery (parameter form mengaktifkan validasi token).
app.MapPost("/logout", async (SignInManager<ApplicationUser> signInManager, [FromForm] string? returnUrl) =>
    {
        await signInManager.SignOutAsync();
        return TypedResults.LocalRedirect("/login");
    })
    .RequireAuthorization();

app.Run();

static async Task SeedIdentityAsync(WebApplication app)
{
    using var scope = app.Services.CreateScope();
    var services = scope.ServiceProvider;
    var logger = services.GetRequiredService<ILoggerFactory>().CreateLogger("IdentitySeeder");

    try
    {
        await IdentitySeeder.SeedRolesAsync(services.GetRequiredService<RoleManager<IdentityRole>>(), logger);

        var userManager = services.GetRequiredService<UserManager<ApplicationUser>>();
        var enableDemoUsers = app.Configuration.GetValue<bool>(IdentitySeeder.EnableDemoUsersConfigKey);

        if (app.Environment.IsDevelopment() || enableDemoUsers)
        {
            await IdentitySeeder.SeedTestUsersAsync(
                userManager,
                app.Configuration[IdentitySeeder.DefaultPasswordConfigKey],
                logger);
        }
        else
        {
            await IdentitySeeder.SeedBootstrapAdminAsync(
                userManager,
                app.Configuration[IdentitySeeder.AdminEmailConfigKey],
                app.Configuration[IdentitySeeder.AdminPasswordConfigKey],
                app.Configuration[IdentitySeeder.AdminFullNameConfigKey],
                logger);
        }
    }
    catch (Exception ex)
    {
        logger.LogError(ex, "Seeding Identity gagal. Pastikan database sudah dimigrasi dan dapat diakses.");
    }
}

static async Task SeedMasterDataAsync(WebApplication app)
{
    using var scope = app.Services.CreateScope();
    var logger = scope.ServiceProvider.GetRequiredService<ILoggerFactory>().CreateLogger("MasterDataSeeder");

    try
    {
        await MasterDataSeeder.SeedAsync(scope.ServiceProvider, logger);
    }
    catch (Exception ex)
    {
        logger.LogError(ex, "Seeding data master gagal. Pastikan database sudah dimigrasi dan dapat diakses.");
    }
}
