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
├── stop.sh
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

Start services locally (recommended for development):

```bash
./start.sh local
```

Or start with Docker:

```bash
./start.sh docker
```

Access the application:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5001
- **Health Check**: http://localhost:5001/health

### Stop the Application

Stop local services:

```bash
./stop.sh local
```

Stop Docker containers:

```bash
./stop.sh docker
```

### Restart Individual Docker Services

Rebuild and restart the backend (Docker only):

```bash
./restart-backend.sh
```

Rebuild and restart the frontend (Docker only):

```bash
./restart-frontend.sh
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

## Environment Configuration

The application supports three environments: **development**, **staging**, and **production**.

### Backend Environments

Configuration files in `backend/Backend.API/`:

| File | Environment | Usage |
|------|-------------|-------|
| `appsettings.json` | Base | Default configuration |
| `appsettings.Development.json` | Development | Local development with localhost |
| `appsettings.Staging.json` | Staging | Staging server (update placeholders) |
| `appsettings.Production.json` | Production | Production server (update placeholders) |

Set the environment via `ASPNETCORE_ENVIRONMENT`:

```bash
# Development
ASPNETCORE_ENVIRONMENT=Development dotnet run

# Staging
ASPNETCORE_ENVIRONMENT=Staging dotnet run

# Production
ASPNETCORE_ENVIRONMENT=Production dotnet run
```

### Frontend Environments

Environment files in `frontend/`:

| File | Environment | Usage |
|------|-------------|-------|
| `.env.development` | Development | Local development (http://localhost:5001) |
| `.env.staging` | Staging | Staging API URL (update placeholder) |
| `.env.production` | Production | Production API URL (update placeholder) |
| `.env.example` | Reference | Template for environment variables |

Build commands:

```bash
cd frontend

# Development server
npm run dev

# Build for environments
npm run build:development
npm run build:staging
npm run build:production
```

### Configuring Staging/Production URLs

1. **Backend** - Update the placeholder values in:
   - `appsettings.Staging.json` - Replace `STAGING_*_PLACEHOLDER` values
   - `appsettings.Production.json` - Replace `PRODUCTION_*_PLACEHOLDER` values

2. **Frontend** - Update the API URLs in:
   - `.env.staging` - Set `VITE_API_URL` to your staging API URL
   - `.env.production` - Set `VITE_API_URL` to your production API URL

## Development

### Local Development (Recommended)

Start both services locally:

```bash
./start.sh local
```

Stop local services:

```bash
./stop.sh local
```

### Manual Local Development

Backend:

```bash
cd backend
dotnet watch run --project Backend.API --urls "http://localhost:5001"
```

Frontend (in a separate terminal):

```bash
cd frontend
npm run dev
```

The frontend dev server proxies `/api/*` requests to the backend.
