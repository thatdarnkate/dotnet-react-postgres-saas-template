# SaaS Application Template

A multi-tenant SaaS application scaffold with .NET 9 backend, React/TypeScript frontend, PostgreSQL database, and Docker orchestration.

## Project Structure

```
/
├── backend/                  # .NET 9 Web API
│   ├── Backend.API/          # Main API project
│   ├── Backend.Tests.Unit/   # Unit tests
│   └── Backend.Tests.E2E/    # End-to-end tests
├── frontend/                 # React + TypeScript (Vite)
│   ├── src/                  # Source code
│   └── e2e/                  # Playwright E2E tests
├── docker/                   # Dockerfiles
├── docker-compose.yml
├── setup.sh
├── start.sh
├── restart-backend.sh
├── restart-frontend.sh
├── test-backend.sh
└── test-frontend.sh
```

## Prerequisites

- Docker and Docker Compose
- .NET 9 SDK
- Node.js 20+

## Quick Start

### Setup

Install dependencies and pull Docker images:

```bash
./setup.sh
```

### Start the Application

Launch the full stack with Docker Compose:

```bash
./start.sh
```

Access the application:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **Health Check**: http://localhost:5000/health

### Restart Individual Services

Rebuild and restart the backend:

```bash
./restart-backend.sh
```

Rebuild and restart the frontend:

```bash
./restart-frontend.sh
```

### Stop the Application

```bash
docker compose down
```

## Testing

### Backend Tests

Run all backend tests:

```bash
./test-backend.sh
```

Or run individually:

```bash
cd backend
dotnet test Backend.Tests.Unit/Backend.Tests.Unit.csproj
dotnet test Backend.Tests.E2E/Backend.Tests.E2E.csproj
```

### Frontend Tests

Run all frontend tests:

```bash
./test-frontend.sh
```

Or run individually:

```bash
cd frontend
npm run test        # Unit tests
npm run test:e2e    # E2E tests
```

## Architecture

### Backend

- **.NET 9 Web API** with minimal APIs
- **Multi-tenancy** via header (`X-Tenant-Id`) or JWT claims
- **JWT Bearer Authentication** with role-based authorization
- **Entity Framework Core** with PostgreSQL
- **Swagger/OpenAPI** documentation

#### Authorization Policies

- `SuperAdmin` - Full system access
- `TenantAdmin` - Tenant-level admin access
- `TenantUser` - Basic tenant user access

### Frontend

- **React 19** with TypeScript
- **Vite** for fast development and building
- **Vitest** for unit testing
- **Playwright** for E2E testing

### Database

- **PostgreSQL 16** with automatic tenant query filters

## Configuration

### Backend Configuration

Environment variables or `appsettings.json`:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Host=postgres;Database=saas_db;Username=postgres;Password=postgres"
  },
  "JwtSettings": {
    "Secret": "your-secret-key-at-least-32-characters",
    "Issuer": "SaaSApp",
    "Audience": "SaaSApp",
    "ExpirationInMinutes": 60
  }
}
```

### Docker Environment

Configure in `docker-compose.yml` or via environment variables:

- `ASPNETCORE_ENVIRONMENT` - Runtime environment
- `ConnectionStrings__DefaultConnection` - Database connection string

## Development

### Local Backend Development

```bash
cd backend
dotnet watch run --project Backend.API
```

### Local Frontend Development

```bash
cd frontend
npm run dev
```

The frontend dev server proxies `/api/*` requests to the backend.
