#!/bin/bash
set -e

echo "Rebuilding and restarting backend..."
docker compose up --build -d backend

echo "Backend restarted!"
