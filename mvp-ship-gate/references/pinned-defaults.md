# Pinned defaults

Locked by the skill owner on 2026-08-29. Do not treat these as open questions.

| Id | Decision | Meaning | Explicitly rejected |
|---|---|---|---|
| 1B | Dual cadence | Light preflight on new web/SaaS scaffolds. Full gate on ship / opleveren / deploy / "maak het af". | 1C full matrix on every patch. 1A full gate only (too late to stop designed-in dead UI). |
| 2A | Conditional privacy | Privacy page only if personal data is processed. Cookie notice only if non-essential cookies or third-party scripts exist. | 2C privacy + cookie banner on every site. 2B privacy page on a static brochure with no data collection. |
| 3A | UI language | Legal and README language follow the primary UI. NL UI → Dutch docs and Dutch slugs. EN UI → English. | 3C always English. 3B always Dutch. |
| 4A | A11y floor | Contrast, focus, labels, alt, 360px layout. | 4B unaudited WCAG 2.2 AA claim. 4C no a11y checks. |
| 5A | Report and still deliver | FAIL forbids calling the work done. Files and a visible FAIL report still go to the user. | 5C hide FAIL. 5B withhold every artifact until green. |

## How to change a pin

The user must name the id and the new letter (example: "pin 5B"). Update this table, the Pinned defaults section in `SKILL.md`, and bump `metadata.version`. Do not silently flip a pin because a single project is awkward.
