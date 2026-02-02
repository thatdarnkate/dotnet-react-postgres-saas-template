#!/bin/bash
set -e

echo "Running frontend tests..."
cd frontend

echo "Running unit tests..."
npm run test

echo "Running E2E tests..."
npx playwright install --with-deps chromium
npm run test:e2e

echo "All frontend tests passed!"
