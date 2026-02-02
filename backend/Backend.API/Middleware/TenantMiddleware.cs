using System.Security.Claims;
using Backend.API.Services;

namespace Backend.API.Middleware;

public class TenantMiddleware
{
    private readonly RequestDelegate _next;
    private const string TenantHeaderName = "X-Tenant-Id";
    private const string TenantClaimType = "tenant_id";

    public TenantMiddleware(RequestDelegate next)
    {
        _next = next;
    }

    public async Task InvokeAsync(HttpContext context, ITenantService tenantService)
    {
        var tenantId = ExtractTenantId(context);

        if (!string.IsNullOrEmpty(tenantId))
        {
            tenantService.SetCurrentTenant(tenantId);
        }

        await _next(context);
    }

    private static string? ExtractTenantId(HttpContext context)
    {
        if (context.Request.Headers.TryGetValue(TenantHeaderName, out var headerValue))
        {
            return headerValue.ToString();
        }

        var tenantClaim = context.User.FindFirst(TenantClaimType);
        return tenantClaim?.Value;
    }
}
