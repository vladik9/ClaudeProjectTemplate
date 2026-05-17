# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

The #1 file. Loads every session.
Lives at repo root or inside .claude/.
Target: under 200 lines. Bloat = ignored.
NOT the system prompt -- it's a user message.

# Development Standards

## Philosophy
- No speculative features.
- Justify new dependencies.
- Remove dead code. Finish the job.

## Hard Limits
- Functions <= 100 lines.
- Complexity <= 8. 100-char lines.

## Toolchain -- always bun
```
bun run typecheck
bun run test -- -t "name"
bun run lint && bun run test
```

## Git
- Feature branches + PRs.
- Commits: imperative, <= 72 chars.
- Use trash, never rm -rf.
