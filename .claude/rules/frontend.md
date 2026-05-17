---
paths:
  - "app/**/*.tsx"
  - "src/components/**/*.{ts,tsx}"
  - "src/app/**/*.{ts,tsx}"
---

# Frontend Rules

## Components
- One component per file.
- Props interfaces defined in the same file, above the component.
- No inline styles — use Tailwind classes.

## Data fetching
- Server components fetch data; client components receive it as props.
- Use SWR or React Query for client-side mutations.
- Always handle loading and error states visibly.

## Accessibility
- Interactive elements need aria-label if text is absent.
- Colour contrast >= 4.5:1 for body text.
- Keyboard navigation must work for all interactive elements.

## Performance
- Images via next/image or equivalent — never bare <img>.
- Dynamic imports for components > 10 KB that aren't above the fold.
