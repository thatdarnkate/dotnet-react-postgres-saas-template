namespace Backend.API.Services;

public interface ITenantService
{
    string? GetCurrentTenantId();
    void SetCurrentTenant(string tenantId);
}
