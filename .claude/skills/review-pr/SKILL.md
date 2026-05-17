---
name: review-pr
description: Review an open PR. Fetches diff, checks for issues, posts a structured review comment.
argument-hint: [pr-number]
allowed-tools: Bash(git *) Bash(gh *) Read Grep
---

# review-pr

## 1. Fetch
- gh pr checkout $PR_NUMBER
- gh pr diff $PR_NUMBER

## 2. Review (delegate to code-reviewer agent)
- Security: secrets, auth, injection
- Correctness: null handling, race conditions
- Performance: N+1, O(n^2)

## 3. Post review
- gh pr review $PR_NUMBER --comment --body "..."
- End comment with: SHIP / REQUEST_CHANGES / BLOCK
