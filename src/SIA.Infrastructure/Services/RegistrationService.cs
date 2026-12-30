using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Microsoft.AspNetCore.Identity;
using Microsoft.Extensions.Configuration;
using SIA.Application.Common.Constants;
using SIA.Application.Common.Interfaces;
using SIA.Application.Common.Models;
using SIA.Application.DTOs.System;
using SIA.Application.Services.System;
using SIA.Infrastructure.Identity;

namespace SIA.Infrastructure.Services;

/// <summary>
/// Implementasi <see cref="IRegistrationService"/> untuk registrasi mandiri di halaman /register.
/// Mendukung role Admin, Staff, dan Viewer.
/// </summary>
public class RegistrationService : IRegistrationService
{
    public const string SecretKeyConfigKey = "Registration:SecretKey";

    private readonly UserManager<ApplicationUser> _userManager;
    private readonly IAuditService _auditService;
    private readonly IConfiguration _configuration;

    public RegistrationService(
        UserManager<ApplicationUser> userManager,
        IAuditService auditService,
        IConfiguration configuration)
    {
        _userManager = userManager;
        _auditService = auditService;
        _configuration = configuration;
    }

    public async Task<Result<UserDto>> RegisterAsync(
        RegisterAccountDto dto,
        CancellationToken cancellationToken = default)
    {
        var errors = ServiceGuard.Validate(dto).ToList();
        if (errors.Count > 0)
            return Result<UserDto>.Failure(errors);

        var expectedKey = _configuration[SecretKeyConfigKey]?.Trim();
        if (string.IsNullOrEmpty(expectedKey))
            return Result<UserDto>.Failure("Registrasi mandiri sedang dinonaktifkan. Hubungi Admin untuk pembuatan akun.");

        var providedKey = dto.RegistrationKey?.Trim() ?? string.Empty;
        var expectedBytes = Encoding.UTF8.GetBytes(expectedKey);
        var providedBytes = Encoding.UTF8.GetBytes(providedKey);
        if (!CryptographicOperations.FixedTimeEquals(providedBytes, expectedBytes))
            return Result<UserDto>.Failure("Kode registrasi tidak valid.");

        var role = dto.Role?.Trim() ?? string.Empty;
        if (!Roles.All.Contains(role))
            return Result<UserDto>.Failure("Role registrasi tidak valid. Pilih salah satu: Admin, Staff, atau Viewer.");

        var email = dto.Email.Trim();
        var existing = await _userManager.FindByEmailAsync(email);
        if (existing is not null)
            return Result<UserDto>.Failure($"Email '{email}' sudah terdaftar.");

        var user = new ApplicationUser
        {
            UserName = email,
            Email = email,
            FullName = dto.FullName.Trim(),
            IsActive = true,
            EmailConfirmed = true,
            CreatedAt = DateTime.UtcNow,
        };

        var createResult = await _userManager.CreateAsync(user, dto.Password);
        if (!createResult.Succeeded)
            return Result<UserDto>.Failure(createResult.Errors.Select(e => e.Description));

        var roleResult = await _userManager.AddToRoleAsync(user, role);
        if (!roleResult.Succeeded)
        {
            await _userManager.DeleteAsync(user);
            return Result<UserDto>.Failure(roleResult.Errors.Select(e => e.Description));
        }

        // Catat audit tanpa kata sandi atau hash
        var newValues = JsonSerializer.Serialize(new Dictionary<string, object?>
        {
            ["FullName"] = user.FullName,
            ["Email"] = user.Email,
            ["Role"] = role,
            ["IsActive"] = user.IsActive,
        });

        await _auditService.LogAsync("Register", "User", user.Id, null, newValues, cancellationToken);

        return Result<UserDto>.Success(new UserDto
        {
            Id = user.Id,
            UserName = user.UserName!,
            Email = user.Email!,
            FullName = user.FullName,
            PhoneNumber = user.PhoneNumber,
            Role = role,
            IsActive = user.IsActive,
            CreatedAt = user.CreatedAt,
        });
    }
}
