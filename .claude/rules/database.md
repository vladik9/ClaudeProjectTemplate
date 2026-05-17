---
paths:
  - "lib/db/**/*.ts"
  - "src/db/**/*.ts"
  - "prisma/**/*"
  - "supabase/**/*"
---

# Database Rules

## Queries
- Never SELECT *. Name every column.
- Use parameterised queries — no string interpolation.
- Paginate with cursor, not OFFSET.

## Migrations
- One concern per migration file.
- Always include a rollback (down migration).
- Test against a local DB before committing.

## Row-level security
- Enable RLS on every user-facing table.
- Policies default to deny; grant explicitly.

## Transactions
- Wrap multi-step writes in a transaction.
- Keep transactions short — no network calls inside.
