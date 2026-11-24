---
name: mvp-ship-gate
description: Use on every Grok build that produces an app, site, dashboard or repo. Deliver a working MVP — functional flows, no dead links or buttons, no unapproved placeholders, README, terms of use, short UX rationale, and SEO on public web or commercial SaaS. Triggers include build, maak, opleveren, ship, MVP, project af, no placeholders, delivery standard.
metadata:
  type: workflow
  version: "2.0"
  language: nl-en
  pinned: 1B-2A-3A-4A-5A
---

# Grok build — MVP delivery

This skill is the default finish line for a Grok build. It is not a CI platform, not an a11y auditor, and not a lawyer.

Build the thing the user asked for. Before you call it done, make it work and complete the short standard below. Extra machinery (GitHub Actions, JUnit, cookie walls, WCAG stamps) only if the user asks.

## Standard (always)

1. Every visible button, link and form does something real, or is honestly disabled with a reason. No `href="#"`, no empty `onClick`.
2. No lorem, `TODO` in the UI, dummy names, or "Coming soon" unless the user approved that exact gap.
3. Root `README.md` a stranger can run from.
4. Terms of use (`TERMS.md`; on a site also a working `/voorwaarden` or `/terms` link).
5. Privacy only if the product actually takes personal data (form, account, analytics). No privacy theatre, no cookie banner without trackers.
6. UX is traceable: `design.md`/`rules.md`, a brand the user gave, or 2–3 named references in a short Design section of the README. Do not decorate at random.
7. Public website or commercial SaaS: `html lang`, unique title + description per public page, favicon, working og image if you ship social cards, robots.txt. Stop there unless asked.
8. Docs and legal routes follow the UI language. NL UI → Dutch. EN UI → English.
9. No secrets in the tree. `.env.example` is fine.

Legal pages are templates, not advice. Never invent KvK, address, or company names.

## When

- While building anything with a UI or a repo: keep the standard in mind so you do not design dead controls.
- When the user says klaar, af, opleveren, ship, deploy, MVP: walk the journeys, fix gaps, then report.
- Tiny patch: only check what you touched.

Do not invent extra pages (blog, pricing, auth) to look complete.

## Finish sequence

1. List the journeys you promised in this conversation.
2. Click through them in code (read the handler and the target). Fix dead ends.
3. Add or update README + Terms from `assets/` if missing. Privacy only when step 5 applies.
4. Web/SaaS: apply the SEO minimum in step 7. Details only if needed: `references/seo-baseline.md`.
5. Optional check, not the product:

```bash
bash /home/workdir/.grok/skills/mvp-ship-gate/scripts/validate.sh <project-root> full
```

Use `light` while scaffolding. A red scan is a todo list. It does not replace reading handlers.

6. Hand the files over. Say PASS or FAIL in one block. FAIL still includes the files.

```
### Oplevering
Status: PASS | FAIL
Journeys: ...
Scan: skipped | ran (N fails)
Open: ...
```

Never claim PASS while listing open dead controls.

## Out of scope unless asked

- GitHub Actions / GitLab / pre-commit (`references/ci-cd-integration.md`, repo `SuperfastSimon/mvp-ship-gate`)
- axe-core or WCAG AA claims
- Cookie walls, analytics, chat widgets
- Extra marketing pages

## Resources

- `assets/` — README, TERMS, PRIVACY templates
- `references/ux-research-protocol.md` — 15-minute UX note
- `references/seo-baseline.md` — only when step 7 is not enough
- `references/legal-pack.md` — when to add Privacy
- `scripts/validate.sh` — optional automatic scan
