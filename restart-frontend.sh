#!/bin/bash
set -e

echo "Rebuilding and restarting frontend..."
docker compose up --build -d frontend

echo "Frontend restarted!"
