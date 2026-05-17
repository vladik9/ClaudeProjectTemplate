#!/usr/bin/env bash
# session-start hook -- runs on SessionStart
set -euo pipefail

echo "Session started at $(date)"

# Print current branch and status summary
git branch --show-current 2>/dev/null && git status --short 2>/dev/null || true
