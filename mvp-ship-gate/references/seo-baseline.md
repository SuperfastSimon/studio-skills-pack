# SEO baseline (web and commercial SaaS)

Apply to every publicly indexable page. Private app shells behind login only need correct `noindex` plus a marketed public site that follows this list.

## Per public page

- Unique title, 50–60 characters, primary phrase first
- Unique meta description, 120–160 characters, written for humans
- One `h1` that matches the promise of the title
- `link rel="canonical"` when the production origin is known
- `html lang="nl"` or `en` (or a real BCP-47 tag)
- Social tags: `og:title`, `og:description`, `og:image`, `og:url`, `og:type`, Twitter equivalents
- `og:image` is a real file shipped with the project (recommended 1200×630)
- Descriptive URL slugs, no `page1`, no session ids

## Site-wide

- Favicon (`favicon.ico` and at least one SVG or 32px PNG)
- `robots.txt` that allows public pages and points at the sitemap
- `sitemap.xml` listing only canonical public URLs
- 404 that links home and primary nav
- Footer with working Terms and Privacy links
- HTTPS assumed in canonicals when the live host is HTTPS
- No leftover `noindex` on pages that should rank

## Commercial SaaS extras

- JSON-LD `Organization` and/or `SoftwareApplication` on the marketing home
- Pricing page that does not contradict Terms
- Indexable landing + product + terms + privacy
- App routes behind auth send `noindex,nofollow`

## Content quality (MVP floor)

- Copy answers who it is for and what happens after the CTA
- Images have alt that describes function, not "image1"
- No keyword stuffing, no hidden text
- Core pages are crawlable without executing a single mystery client router hole (provide real links, not click-only divs)

## Do not pretend

If the production domain is unknown, skip fake canonicals and use relative paths. Note the gap in the gate report as a follow-up, not as a PASS on canonicals.
