using SIA.Application.Common.Models;
using SIA.Application.DTOs.System;

namespace SIA.Application.Services.System;

/// <summary>
/// Layanan registrasi akun mandiri untuk halaman publik /register.
/// Hanya mengizinkan pembuatan akun dengan role Staff atau Viewer.
/// </summary>
public interface IRegistrationService
{
    Task<Result<UserDto>> RegisterAsync(
        RegisterAccountDto dto,
        CancellationToken cancellationToken = default);
}
