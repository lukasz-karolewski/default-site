#!/bin/bash

# Update all project dependencies
set -e

WORKSPACE_ROOT="${WORKSPACE_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"

cd "$WORKSPACE_ROOT"

(
    npm install -g pnpm vercel @anthropic-ai/claude-code @google/gemini-cli @github/copilot @openai/codex @biomejs/biome
) &
NPM_PID=$!

(cd "$WORKSPACE_ROOT" && npm update) &
ROOT_PID=$!

# Wait for background processes to complete
echo "Waiting for update to complete..."
wait $NPM_PID && echo "✓ NPM global packages updated"
wait $ROOT_PID && echo "✓ Dependencies updated"

echo "Migrating biome config..."
(cd "$WORKSPACE_ROOT" && npx biome migrate --write) && echo "✓ Biome migrated"
