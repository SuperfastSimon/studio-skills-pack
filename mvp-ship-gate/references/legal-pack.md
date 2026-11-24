# Legal pack

Templates in `assets/` are starting points. They are not legal advice and they are not a lawyer review. Say that in the document footer.

## Always

- Terms of use (`TERMS.md`). On a website or SaaS, also expose them at `/terms` or `/voorwaarden`.
- Link Terms from the public footer and from any sign-up screen.

## When privacy is required

Add Privacy when any of these is true:

- accounts or email collection
- contact forms
- newsletter
- analytics or ads
- payments
- uploaded files that can contain personal data
- the product is offered to people in the EEA/UK (default yes for NL users)

Expose Privacy at `/privacy` or `/privacybeleid` and link it next to Terms.

## Language (pin 3A)

Match the primary UI. Do not default to English.

- NL UI: `TERMS.md` / `PRIVACY.md` in Dutch; public routes `/voorwaarden` and `/privacybeleid` when those pages exist.
- EN UI: English documents; `/terms` and `/privacy`.
- Mixed UI: legal pages in the language of the marketing/home surface; optional alias redirects.

## Privacy trigger (pin 2A)

Skip `PRIVACY.md` on a static brochure with no form, no analytics, no accounts, no uploads. Terms still ship.

## Cookies (pin 2A)

- No non-essential cookies → no cookie wall.
- Essential cookies only → short sentence in Privacy is enough (and only if Privacy exists).
- Analytics/ads/embeds → cookie notice with a real reject path. Do not add analytics just to have a banner.

## Identity fields

Never invent:

- legal entity name
- KvK / VAT
- visiting address
- DPO name
- jurisdiction that contradicts the user

If identity is unknown, keep bracket tokens such as `[BEDRIJFSNAAM]` and list them in `WAIVERS.md` as unresolved legal identity. Do not replace them with plausible fiction.

## Dutch commercial sites (default when UI is NL)

Prefer Dutch filenames/routes when the product is NL-facing (`/voorwaarden`, `/privacybeleid`) and keep English slugs when the product is EN-facing. Do not mix both without redirects.

Mention in Terms:

- what the product does
- who may use it
- that the MVP may change
- limitation of liability in plain language
- governing law placeholder (`[RECHT — bijv. Nederland]`)
- how to contact

Mention in Privacy:

- what data
- why (purpose + legal basis stated as a placeholder if unknown)
- processors only if they actually exist in the stack
- retention in general terms
- rights access/rectify/erase
- how to contact

## LICENSE vs TERMS

- Open-source reusable code: add a real SPDX LICENSE plus Terms for the hosted service if any.
- Closed product: Terms are enough; still state "proprietary" in README.
