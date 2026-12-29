using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging.Abstractions;
using SIA.Infrastructure.Data;
using Xunit;

namespace SIA.Tests.Infrastructure;

public class DatabaseDeploymentServicesTests
{
    [Fact]
    public async Task DatabaseHealthService_CanConnectAsync_ReturnsTrueOnActiveSqliteDatabase()
    {
        using var db = new SqliteTestDatabase();
        using var context = db.CreateContext();
        var sut = new DatabaseHealthService(context);

        var canConnect = await sut.CanConnectAsync();

        Assert.True(canConnect);
    }

    [Fact]
    public async Task DatabaseHealthService_CanConnectAsync_RespectsCancellation()
    {
        using var db = new SqliteTestDatabase();
        using var context = db.CreateContext();
        var sut = new DatabaseHealthService(context);
        using var cts = new CancellationTokenSource();
        cts.Cancel();

        await Assert.ThrowsAnyAsync<OperationCanceledException>(
            () => sut.CanConnectAsync(cts.Token));
    }

    [Fact]
    public async Task DatabaseHealthService_CanConnectAsync_ReturnsFalseWhenContextDisposed()
    {
        var db = new SqliteTestDatabase();
        var context = db.CreateContext();
        var sut = new DatabaseHealthService(context);
        await context.DisposeAsync();
        db.Dispose();

        var canConnect = await sut.CanConnectAsync();

        Assert.False(canConnect);
    }

    [Fact]
    public async Task DatabaseInitializer_MigrateWithRetryAsync_ThrowsWhenProviderMissingDbContext()
    {
        using var sp = new ServiceCollection().BuildServiceProvider();

        await Assert.ThrowsAsync<InvalidOperationException>(() =>
            DatabaseInitializer.MigrateWithRetryAsync(
                sp,
                NullLogger.Instance,
                maxAttempts: 2,
                initialDelay: TimeSpan.FromMilliseconds(10)));
    }
}
