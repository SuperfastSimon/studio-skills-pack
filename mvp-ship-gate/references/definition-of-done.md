# Definition of Done

Use this list during the gate report. Check items that apply to the project type. An unchecked applicable item is a FAIL unless it has a named waiver.

## A. Function

- [ ] Every promised user journey can be completed without a dead end
- [ ] Every button, link, menu item, card click, and icon-button has a real handler or a real href
- [ ] Forms validate on the client, show field-level errors, and do not claim success unless something actually happened
- [ ] Destructive actions have confirm or undo as appropriate
- [ ] Auth-gated screens have a signed-out path (redirect or honest message)
- [ ] Pagination, search, filters, and tabs either work or are absent
- [ ] External links use real destinations; no invented vendor URLs
- [ ] Downloads point at real files
- [ ] Hash/anchor links land on an element that exists

## B. Honesty

- [ ] No lorem ipsum or equivalent dummy paragraphs
- [ ] No `TODO`, `FIXME`, `XXX`, `HACK` in user-facing copy or in shipped UI strings
- [ ] No "Coming soon", "TBD", "lorem", "John Doe", "test@test.com" unless waived
- [ ] Loading, empty, error, success, and disabled states exist for data-backed views
- [ ] Badges, counts, and status pills reflect real state
- [ ] Feature flags that are off are not shown as clickable product

## C. Documents

- [ ] `README.md` at repo root with purpose, run instructions, stack, env, limits
- [ ] `TERMS.md` plus working legal route on web/SaaS
- [ ] `PRIVACY.md` plus working route when personal data, accounts, forms, or analytics exist (pin 2A — skip on data-free brochures)
- [ ] Legal docs and routes follow primary UI language (pin 3A)
- [ ] `WAIVERS.md` only if the user approved specific gaps
- [ ] `UX_NOTES.md` or README Design section exists
- [ ] `.env.example` exists when the app needs env; no real secrets committed
- [ ] License stated (MIT/proprietary/other) when the repo is meant to be reused

## D. UI / UX

- [ ] Visual system traces to research notes, design.md/rules.md, or a named expert reference
- [ ] Hierarchy is readable: one primary CTA per view
- [ ] Touch targets are usable on mobile for public web
- [ ] Contrast is adequate for body text and primary controls
- [ ] Focus states exist for keyboard users on interactive elements
- [ ] Images have alt text
- [ ] Public layout is responsive; no horizontal overflow at 360px and 1280px
- [ ] Language of UI matches audience; mixed NL/EN is intentional, not sloppy
- [ ] A11y floor only (pin 4A) — contrast, focus, labels, alt, 360px. No WCAG AA / AAA stamp without an audit

## E. Web / SaaS SEO and chrome

- [ ] Per-page title and meta description
- [ ] `html lang` set
- [ ] Favicon present
- [ ] Working Open Graph image
- [ ] robots.txt present
- [ ] sitemap present or generated
- [ ] 404 page present
- [ ] Footer legal links work
- [ ] Headings are semantic; one h1 per public page
- [ ] JSON-LD on commercial marketing home

## F. Resilience and safety

- [ ] API/network failure shows an error state, not a blank screen
- [ ] No secrets, private keys, or dumped `.env` in the tree
- [ ] User-generated content is escaped in HTML
- [ ] Recovery after a failed submit does not lose the typed form (progress bar, not data loss)

## G. Verification

- [ ] `scripts/validate.sh <root> full` (or `light` on scaffolds) was actually executed
- [ ] Every scan hit is fixed, waived, or explained as false positive
- [ ] Manual walk of primary journeys recorded in the gate report
- [ ] Gate status is visible in the user-facing summary (pin 5A). FAIL still delivers files. PASS is never combined with open failures.
