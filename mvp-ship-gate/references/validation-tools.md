# Automatic validation tools

Deterministic checks. They do not replace the manual journey walk.

## Commands

Full gate (ship / opleveren):

```bash
bash /home/workdir/.grok/skills/mvp-ship-gate/scripts/validate.sh <project-root> full
```

Lightweight preflight (new scaffold, pin 1B):

```bash
bash /home/workdir/.grok/skills/mvp-ship-gate/scripts/validate.sh <project-root> light
```

Machine-readable:

```bash
python3 /home/workdir/.grok/skills/mvp-ship-gate/scripts/mvp_validate.py <project-root> --mode full --json
MVP_GATE_FORMAT=github MVP_GATE_REPORT=artifacts/mvp-ship-gate.json bash /home/workdir/.grok/skills/mvp-ship-gate/scripts/validate.sh <project-root> full
```

CI vendor step:

```bash
bash /home/workdir/.grok/skills/mvp-ship-gate/scripts/install-ci.sh <project-root> --github
```

See `references/ci-cd-integration.md`.

Self-test of the harness (golden fixtures, fail-first):

```bash
bash /home/workdir/.grok/skills/mvp-ship-gate/scripts/validate.sh --selftest
```

Legacy grep scanner (subset only):

```bash
bash /home/workdir/.grok/skills/mvp-ship-gate/scripts/preflight-scan.sh <project-root>
```

Prefer `validate.sh`. Exit `0` = no FAIL findings. Exit `1` = FAIL findings exist. INFO never fails the process.

## Check map

| Check | Mode | Maps to |
|---|---|---|
| docs.readme / docs.terms / docs.ux_notes | light+full | invariants 4–6 |
| docs.privacy_if_pii | light+full | pin 2A |
| copy.lorem / copy.todo / copy.coming_soon / copy.dummy_identity | light+full | no placeholders |
| ui.dead_href / ui.empty_handler | light+full | no dead controls |
| a11y.img_alt | light+full | pin 4A floor |
| secrets.committed / secrets.env_file | light+full | no secrets |
| privacy.cookie_banner_without_trackers | light+full | pin 2A |
| routes.missing_internal | light+full | dead internal links |
| seo.robots / seo.favicon / seo.lang / seo.title / seo.description | full + web only | SEO baseline |
| seo.sitemap / seo.og_image | full + web, INFO | SEO baseline |

## What the tools cannot prove

- A button with a real-looking handler that navigates to the wrong place
- A form that "succeeds" after `setTimeout` without a backend
- Contrast ratios, focus rings, 360px overflow (need eyes or a browser)
- That Terms/Privacy text is legally correct
- That an external URL exists on the live internet
- That a Next.js dynamic route `[slug]` has data

Those stay in the manual journey section of the gate report.

## When a check is wrong

Dismiss a hit in the gate report with one line (false positive + why). Do not edit the scanner to silence one project unless the same miss/false-positive happens twice — then encode it here and in `mvp_validate.py`.
