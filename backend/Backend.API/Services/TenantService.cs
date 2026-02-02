namespace Backend.API.Services;

public class TenantService : ITenantService
{
    private string? _currentTenantId;

    public string? GetCurrentTenantId() => _currentTenantId;

    public void SetCurrentTenant(string tenantId)
    {
        _currentTenantId = tenantId;
    }
}
