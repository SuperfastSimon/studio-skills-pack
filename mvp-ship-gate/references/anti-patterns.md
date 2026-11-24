# Anti-patterns that fail the gate

## Copy

- lorem ipsum, dolor sit amet
- "Coming soon", "Binnenkort", "TBD", "TODO", "FIXME"
- "John Doe", "Jane Doe", "test user"
- `test@example.com`, `youremail@`, `naam@bedrijf.nl` as if they were live contacts
- "Click here" with no destination
- "Learn more" that repeats the hero and goes nowhere
- Dummy prices that the checkout cannot honor

## Markup and JS

- `href="#"` or `href=""` on elements styled as actions
- `javascript:void(0)`
- `<a>` without href
- `<button>` with no type and no handler and no form
- `onClick={() => {}}` / `onClick={() => undefined}`
- `preventDefault()` then nothing
- router push to a route file that does not exist
- modal trigger with no modal in the tree
- disabled CTA that looks enabled
- success toast after a mocked timeout with no backend and no waiver

## SEO / chrome

- identical title on every page
- missing `lang`
- og:image pointing at 404
- robots disallowing the whole site by accident
- sitemap with localhost URLs shipped as production

## Legal

- Terms that name a different product
- Privacy that claims "we do not collect data" on a page with a lead form
- Cookie banner that cannot reject
- Cookie banner on a site with no non-essential cookies (violates pin 2A)
- Invented KvK, address, or lawyer text presented as final
- English-only terms on a Dutch UI, or Dutch-only terms on an English UI (violates pin 3A)
- "WCAG 2.2 AA compliant" (or similar) without an audit (violates pin 4A)

## Process

- Gate report with Status PASS and a non-empty failure list
- "Looks good" without scan output
- Adding three extra landing sections to hide that the primary action is dead
- Omitting Status FAIL from the user-facing summary (violates pin 5A)
- Running the full DoD matrix on a one-line patch (violates pin 1B)
