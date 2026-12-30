using Microsoft.AspNetCore.Identity;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Moq;
using SIA.Application.Common.Constants;
using SIA.Application.Common.Interfaces;
using SIA.Application.DTOs.System;
using SIA.Infrastructure.Data;
using SIA.Infrastructure.Identity;
using SIA.Infrastructure.Services;
using SIA.Tests.Infrastructure;
using Xunit;

namespace SIA.Tests.Services;

public class RegistrationServiceTests : IDisposable
{
    private const string ValidRegistrationKey = "RahasiaPemilik123";

    private readonly SqliteTestDatabase _db = new();
    private readonly Mock<IAuditService> _auditMock = new();
    private readonly ServiceProvider _sp;
    private readonly UserManager<ApplicationUser> _userManager;
    private readonly RoleManager<IdentityRole> _roleManager;
    private readonly RegistrationService _sut;

    public RegistrationServiceTests()
    {
        var services = new ServiceCollection();
        services.AddLogging();
        services.AddScoped<AppDbContext>(_ => _db.CreateContext());

        services.AddIdentityCore<ApplicationUser>(opts =>
        {
            opts.User.RequireUniqueEmail = true;
            opts.SignIn.RequireConfirmedAccount = false;
            opts.Password.RequiredLength = 8;
            opts.Password.RequireDigit = true;
            opts.Password.RequireLowercase = true;
            opts.Password.RequireUppercase = true;
            opts.Password.RequireNonAlphanumeric = false;
        })
        .AddRoles<IdentityRole>()
        .AddEntityFrameworkStores<AppDbContext>();

        _sp = services.BuildServiceProvider();
        _userManager = _sp.GetRequiredService<UserManager<ApplicationUser>>();
        _roleManager = _sp.GetRequiredService<RoleManager<IdentityRole>>();

        foreach (var role in Roles.All)
        {
            _roleManager.CreateAsync(new IdentityRole(role)).GetAwaiter().GetResult();
        }

        _sut = CreateService(ValidRegistrationKey);
    }

    private RegistrationService CreateService(string? configuredKey)
    {
        var configMock = new Mock<IConfiguration>();
        configMock.Setup(c => c[RegistrationService.SecretKeyConfigKey]).Returns(configuredKey);
        return new RegistrationService(_userManager, _auditMock.Object, configMock.Object);
    }

    public void Dispose()
    {
        _sp.Dispose();
        _db.Dispose();
    }

    [Theory]
    [InlineData(Roles.Admin)]
    [InlineData(Roles.Staff)]
    [InlineData(Roles.Viewer)]
    public async Task RegisterAsync_AllowedRole_CreatesActiveUserAndAssignsRole(string role)
    {
        var dto = new RegisterAccountDto
        {
            FullName = "Budi Santoso",
            Email = $"budi.{role.ToLowerInvariant()}@sia.local",
            Role = role,
            Password = "Password123",
            ConfirmPassword = "Password123",
            RegistrationKey = ValidRegistrationKey,
        };

        var result = await _sut.RegisterAsync(dto);

        Assert.True(result.IsSuccess);
        Assert.NotNull(result.Value);
        Assert.Equal(dto.Email, result.Value.Email);
        Assert.Equal(dto.FullName, result.Value.FullName);
        Assert.Equal(role, result.Value.Role);
        Assert.True(result.Value.IsActive);

        var savedUser = await _userManager.FindByEmailAsync(dto.Email);
        Assert.NotNull(savedUser);
        Assert.True(await _userManager.IsInRoleAsync(savedUser, role));
        _auditMock.Verify(
            a => a.LogAsync("Register", "User", savedUser.Id, null, It.IsAny<string>(), It.IsAny<CancellationToken>()),
            Times.Once);
    }

    [Fact]
    public async Task RegisterAsync_InvalidRole_ReturnsFailureAndDoesNotCreateUser()
    {
        var dto = new RegisterAccountDto
        {
            FullName = "Role Tidak Valid",
            Email = "invalid.role@sia.local",
            Role = "SuperUser",
            Password = "Password123",
            ConfirmPassword = "Password123",
            RegistrationKey = ValidRegistrationKey,
        };

        var result = await _sut.RegisterAsync(dto);

        Assert.False(result.IsSuccess);
        Assert.Contains("Admin, Staff, atau Viewer", result.Error);
        Assert.Null(await _userManager.FindByEmailAsync(dto.Email));
    }

    [Fact]
    public async Task RegisterAsync_DuplicateEmail_ReturnsFailure()
    {
        var first = new RegisterAccountDto
        {
            FullName = "Pengguna Satu",
            Email = "sama@sia.local",
            Role = Roles.Staff,
            Password = "Password123",
            ConfirmPassword = "Password123",
            RegistrationKey = ValidRegistrationKey,
        };
        var firstResult = await _sut.RegisterAsync(first);
        Assert.True(firstResult.IsSuccess);

        var second = new RegisterAccountDto
        {
            FullName = "Pengguna Dua",
            Email = "sama@sia.local",
            Role = Roles.Viewer,
            Password = "Password123",
            ConfirmPassword = "Password123",
            RegistrationKey = ValidRegistrationKey,
        };
        var secondResult = await _sut.RegisterAsync(second);

        Assert.False(secondResult.IsSuccess);
        Assert.Contains("sudah terdaftar", secondResult.Error);
    }

    [Fact]
    public async Task RegisterAsync_WeakPassword_ReturnsFailure()
    {
        var dto = new RegisterAccountDto
        {
            FullName = "Sandi Lemah",
            Email = "lemah@sia.local",
            Role = Roles.Viewer,
            Password = "password",
            ConfirmPassword = "password",
            RegistrationKey = ValidRegistrationKey,
        };

        var result = await _sut.RegisterAsync(dto);

        Assert.False(result.IsSuccess);
        Assert.Null(await _userManager.FindByEmailAsync(dto.Email));
    }

    [Fact]
    public async Task RegisterAsync_WrongRegistrationKey_ReturnsFailureAndDoesNotCreateUser()
    {
        var dto = new RegisterAccountDto
        {
            FullName = "Pengguna Asing",
            Email = "asing@sia.local",
            Role = Roles.Admin,
            Password = "Password123",
            ConfirmPassword = "Password123",
            RegistrationKey = "KunciSalah",
        };

        var result = await _sut.RegisterAsync(dto);

        Assert.False(result.IsSuccess);
        Assert.Contains("Kode registrasi tidak valid", result.Error);
        Assert.Null(await _userManager.FindByEmailAsync(dto.Email));
    }

    [Fact]
    public async Task RegisterAsync_MissingConfiguredSecretKey_ReturnsDisabledFailure()
    {
        var disabledSut = CreateService(null);
        var dto = new RegisterAccountDto
        {
            FullName = "Pengguna Baru",
            Email = "nonaktif@sia.local",
            Role = Roles.Staff,
            Password = "Password123",
            ConfirmPassword = "Password123",
            RegistrationKey = ValidRegistrationKey,
        };

        var result = await disabledSut.RegisterAsync(dto);

        Assert.False(result.IsSuccess);
        Assert.Contains("dinonaktifkan", result.Error);
        Assert.Null(await _userManager.FindByEmailAsync(dto.Email));
    }
}
