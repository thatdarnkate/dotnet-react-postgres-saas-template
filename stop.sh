#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MODE="${1:-docker}"

show_usage() {
    echo "Usage: ./stop.sh [local|docker]"
    echo "  local  - Stop locally running services"
    echo "  docker - Stop Docker containers (default)"
}

stop_local() {
    echo "Stopping local services..."

    # Stop backend (port 5001)
    BACKEND_PID=$(lsof -ti :5001 2>/dev/null)
    if [ -n "$BACKEND_PID" ]; then
        echo "Stopping backend (PID: $BACKEND_PID)..."
        kill -9 $BACKEND_PID 2>/dev/null || true
    fi

    # Stop frontend (port 3000)
    FRONTEND_PID=$(lsof -ti :3000 2>/dev/null)
    if [ -n "$FRONTEND_PID" ]; then
        echo "Stopping frontend (PID: $FRONTEND_PID)..."
        kill -9 $FRONTEND_PID 2>/dev/null || true
    fi

    echo "Local services stopped!"
}

stop_docker() {
    echo "Stopping Docker services..."
    cd "$SCRIPT_DIR"
    docker compose down
    echo "Docker services stopped!"
}

case "$MODE" in
    local)
        stop_local
        ;;
    docker)
        stop_docker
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
