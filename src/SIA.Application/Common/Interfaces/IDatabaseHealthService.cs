namespace SIA.Application.Common.Interfaces;

/// <summary>
/// Pemeriksaan konektivitas database untuk endpoint health check tanpa mengekspos DbContext ke layer Web.
/// </summary>
public interface IDatabaseHealthService
{
    Task<bool> CanConnectAsync(CancellationToken cancellationToken = default);
}
