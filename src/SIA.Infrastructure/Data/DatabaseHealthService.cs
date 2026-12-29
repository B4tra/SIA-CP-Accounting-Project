using SIA.Application.Common.Interfaces;

namespace SIA.Infrastructure.Data;

/// <summary>
/// Implementasi <see cref="IDatabaseHealthService"/> berbasis EF Core <see cref="AppDbContext"/>.
/// </summary>
public class DatabaseHealthService : IDatabaseHealthService
{
    private readonly AppDbContext _context;

    public DatabaseHealthService(AppDbContext context)
    {
        _context = context;
    }

    public async Task<bool> CanConnectAsync(CancellationToken cancellationToken = default)
    {
        cancellationToken.ThrowIfCancellationRequested();

        try
        {
            return await _context.Database.CanConnectAsync(cancellationToken);
        }
        catch (OperationCanceledException)
        {
            throw;
        }
        catch
        {
            return false;
        }
    }
}
