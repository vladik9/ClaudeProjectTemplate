#!/usr/bin/env bash
# lint-on-save hook -- triggered PostToolUse on Edit|Write
set -euo pipefail

FILE="${1:-}"
if [[ -z "$FILE" ]]; then
  exit 0
fi

# Only lint supported file types
case "$FILE" in
  *.ts|*.tsx|*.js|*.jsx|*.json)
    prettier --write "$FILE" 2>/dev/null || true
    ;;
esac
