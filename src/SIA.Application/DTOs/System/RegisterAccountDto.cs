using System.ComponentModel.DataAnnotations;
using SIA.Application.Common.Constants;

namespace SIA.Application.DTOs.System;

/// <summary>
/// Input registrasi akun mandiri melalui halaman publik /register.
/// Hanya mengizinkan role Staff atau Viewer (Admin dibuat lewat /admin/users).
/// </summary>
public class RegisterAccountDto
{
    [Required(ErrorMessage = "Nama lengkap wajib diisi.")]
    [StringLength(100, ErrorMessage = "Nama lengkap maksimal 100 karakter.")]
    public string FullName { get; set; } = string.Empty;

    [Required(ErrorMessage = "Email wajib diisi.")]
    [EmailAddress(ErrorMessage = "Format email tidak valid.")]
    [StringLength(256, ErrorMessage = "Email maksimal 256 karakter.")]
    public string Email { get; set; } = string.Empty;

    [Required(ErrorMessage = "Role wajib dipilih.")]
    public string Role { get; set; } = Roles.Staff;

    [Required(ErrorMessage = "Kata sandi wajib diisi.")]
    [StringLength(100, MinimumLength = 8, ErrorMessage = "Kata sandi minimal 8 karakter.")]
    public string Password { get; set; } = string.Empty;

    [Required(ErrorMessage = "Konfirmasi kata sandi wajib diisi.")]
    [Compare(nameof(Password), ErrorMessage = "Konfirmasi kata sandi tidak cocok.")]
    public string ConfirmPassword { get; set; } = string.Empty;

    [Required(ErrorMessage = "Kode registrasi wajib diisi.")]
    [StringLength(128, ErrorMessage = "Kode registrasi maksimal 128 karakter.")]
    public string RegistrationKey { get; set; } = string.Empty;
}
