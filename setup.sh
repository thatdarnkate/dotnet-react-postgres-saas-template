#!/bin/bash
set -e

echo "Setting up SaaS application..."

# Pull Docker images
echo "Pulling Docker images..."
docker pull postgres:16-alpine
docker pull mcr.microsoft.com/dotnet/sdk:9.0
docker pull mcr.microsoft.com/dotnet/aspnet:9.0
docker pull node:20-alpine
docker pull nginx:alpine

# Install backend dependencies
echo "Installing backend dependencies..."
cd backend
dotnet restore
cd ..

# Install frontend dependencies
echo "Installing frontend dependencies..."
cd frontend
npm install
cd ..

echo "Setup complete!"
