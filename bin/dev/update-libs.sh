#!/bin/bash

# Update all project dependencies
set -e

WORKSPACE_ROOT="${WORKSPACE_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"

cd "$WORKSPACE_ROOT"

(cd "$WORKSPACE_ROOT" && npm update) &
ROOT_PID=$!

# Wait for background processes to complete
echo "Waiting for update to complete..."
wait $ROOT_PID && echo "✓ Dependencies updated"

echo "Migrating biome config..."
(cd "$WORKSPACE_ROOT" && npx biome migrate --write) && echo "✓ Biome migrated"
