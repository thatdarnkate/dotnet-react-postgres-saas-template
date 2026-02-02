using Backend.API.Services;

namespace Backend.Tests.Unit;

public class TenantServiceTests
{
    [Fact]
    public void GetCurrentTenantId_ReturnsNull_WhenNoTenantSet()
    {
        var service = new TenantService();

        var result = service.GetCurrentTenantId();

        Assert.Null(result);
    }

    [Theory]
    [InlineData("tenant-1")]
    [InlineData("tenant-2")]
    [InlineData("abc-123")]
    public void SetCurrentTenant_SetsAndReturnsTenantId(string tenantId)
    {
        var service = new TenantService();

        service.SetCurrentTenant(tenantId);
        var result = service.GetCurrentTenantId();

        Assert.Equal(tenantId, result);
    }

    [Fact]
    public void SetCurrentTenant_OverwritesPreviousTenant()
    {
        var service = new TenantService();

        service.SetCurrentTenant("tenant-1");
        service.SetCurrentTenant("tenant-2");
        var result = service.GetCurrentTenantId();

        Assert.Equal("tenant-2", result);
    }
}
