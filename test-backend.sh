#!/bin/bash
set -e

echo "Running backend tests..."
cd backend

echo "Running unit tests..."
dotnet test Backend.Tests.Unit/Backend.Tests.Unit.csproj --verbosity normal

echo "Running E2E tests..."
dotnet test Backend.Tests.E2E/Backend.Tests.E2E.csproj --verbosity normal

echo "All backend tests passed!"
