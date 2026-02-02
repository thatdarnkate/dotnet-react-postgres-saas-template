#!/bin/bash
set -e

echo "Starting SaaS application..."
docker compose up --build -d

echo "Waiting for services to be ready..."
sleep 5

echo "Application started!"
echo "Frontend: http://localhost:3000"
echo "Backend API: http://localhost:5000"
echo "Health check: http://localhost:5000/health"
