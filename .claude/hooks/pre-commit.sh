#!/usr/bin/env bash
# Pre-commit hook -- runs before every commit
set -euo pipefail

echo "Running pre-commit checks..."

# Typecheck
bun run typecheck

# Lint
bun run lint

# Tests
bun run test --bail

echo "Pre-commit checks passed."
