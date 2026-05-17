---
paths:
  - "app/api/**/*.ts"
  - "src/api/**/*.{ts,tsx}"
---

# API Route Rules

## Validation
- Parse every body with Zod.
- Schemas in lib/schemas/.
- Reject 400 on safeParse fail.

## Auth
- requireAuth() at top of handler.
- 401 { error: "unauthorized" }.
- UUID-validate before DB write.

## Rate limiting
- Public: withRateLimit(10/1m).
- Checkout/webhook: max 3.

## Logging
- Redact password, token, email.
