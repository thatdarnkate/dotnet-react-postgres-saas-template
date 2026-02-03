#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MODE="${1:-docker}"

show_usage() {
    echo "Usage: ./start.sh [local|docker]"
    echo "  local  - Start services locally (dotnet run + npm run dev)"
    echo "  docker - Start services in Docker containers (default)"
}

start_local() {
    echo "Starting local services..."

    # Stop any existing local services first
    "$SCRIPT_DIR/stop.sh" local 2>/dev/null || true

    # Start backend
    echo "Starting backend on port 5001..."
    cd "$SCRIPT_DIR/backend"
    dotnet run --project Backend.API --no-launch-profile --urls "http://localhost:5001" > /dev/null 2>&1 &
    echo "Backend started (PID: $!)"

    # Start frontend
    echo "Starting frontend on port 3000..."
    cd "$SCRIPT_DIR/frontend"
    npm run dev > /dev/null 2>&1 &
    echo "Frontend started (PID: $!)"

    sleep 3
    echo ""
    echo "Local services started!"
    echo "Frontend: http://localhost:3000"
    echo "Backend API: http://localhost:5001"
    echo "Health check: http://localhost:5001/health"
    echo ""
    echo "Run './stop.sh local' to stop services"
}

start_docker() {
    echo "Starting Docker services..."
    cd "$SCRIPT_DIR"
    docker compose up --build -d

    echo "Waiting for services to be ready..."
    sleep 5

    echo ""
    echo "Docker services started!"
    echo "Frontend: http://localhost:3000"
    echo "Backend API: http://localhost:5001"
    echo "Health check: http://localhost:5001/health"
    echo ""
    echo "Run './stop.sh docker' to stop services"
}

case "$MODE" in
    local)
        start_local
        ;;
    docker)
        start_docker
        ;;
    -h|--help|help)
        show_usage
        ;;
    *)
        echo "Unknown mode: $MODE"
        show_usage
        exit 1
        ;;
esac
