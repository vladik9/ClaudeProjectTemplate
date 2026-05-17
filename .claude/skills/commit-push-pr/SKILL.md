---
name: commit-push-pr
description: Stage, commit, push, and open a PR. Runs lint/typecheck/tests first.
argument-hint: [pr-title]
allowed-tools: Bash(git *) Bash(gh *)
---

# commit-push-pr

## 1. Pre-flight
- git status --short (abort if clean)
- bun run lint && typecheck
- bun test --bail

## 2. Stage + commit
- Check no .env*, *.pem in diff.
- Conventional Commit, <= 60 chars.
- Never --amend or --no-verify.

## 3. Push + PR
- git push -u origin HEAD
- gh pr create --base main
- gh pr checks --watch
