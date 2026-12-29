using Microsoft.Extensions.Diagnostics.HealthChecks;
using SIA.Application.Common.Interfaces;

namespace SIA.Web.Health;

/// <summary>
/// Health check konektivitas database untuk endpoint /health tanpa mengakses DbContext secara langsung.
/// </summary>
public sealed class DatabaseHealthCheck : IHealthCheck
{
    private readonly IDatabaseHealthService _databaseHealthService;

    public DatabaseHealthCheck(IDatabaseHealthService databaseHealthService)
    {
        _databaseHealthService = databaseHealthService;
    }

    public async Task<HealthCheckResult> CheckHealthAsync(
        HealthCheckContext context,
        CancellationToken cancellationToken = default)
    {
        var canConnect = await _databaseHealthService.CanConnectAsync(cancellationToken);
        return canConnect
            ? HealthCheckResult.Healthy("Database terhubung.")
            : HealthCheckResult.Unhealthy("Database tidak dapat diakses.");
    }
}
