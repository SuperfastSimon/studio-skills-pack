# UX research protocol (short)

This is a 15–25 minute pass, not a research department. The goal is a design that is traceable, not original for its own sake.

## When to skip the open web

Skip external research when any of these is true and documented:

- `design.md` and `rules.md` already define tokens and components
- The user supplied a brand board, screenshots, or "keep this aesthetic"
- The project is a CLI with no GUI

Still write three lines in README explaining the source.

## Pass

1. Name the job-to-be-done in one sentence and the primary user in one sentence.
2. Pick 2–3 living products in the same category (not generic "SaaS dashboards"). Prefer official marketing or app surfaces from the last year.
3. For each reference capture only:
   - information architecture (nav items, grouping)
   - primary CTA and its placement
   - trust devices (logos, prices, legal, support)
   - form pattern (single column, stepper, inline errors)
   - density (sparse marketing vs dense tool)
4. Decide what to copy as pattern vs what would be cargo-cult. Write the rejects down. Rejected neon-hacker chrome belongs here when the product is a professional tool.
5. Derive a tiny system: type scale, 1 accent + neutrals, spacing rhythm, radius, and 4–8 components max.
6. Store the note in `UX_NOTES.md`.

## UX_NOTES.md shape

```md
# UX notes
- Job: ...
- User: ...
- References: [name — what was taken]
- Rejected: [pattern — why]
- System: colors, type, spacing, components
- Locale: nl | en | mixed
- Accessibility floor: contrast, focus, labels
```

## Defects that mean "unresearched"

- Three visual styles on one page
- Every card is a different radius and shadow
- Decorative charts with no data
- Navigation labels that do not match the page titles
- A "Learn more" that goes nowhere
- Hero with no one primary action
