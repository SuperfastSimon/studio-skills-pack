# CI/CD integration for mvp-ship-gate

Research snapshot 2026-08-29. Encode new facts here if the same miss happens twice.

## Decision

The gate is a **blocking quality gate**, not a linter badge.

- PR / merge request → `light` (pin 1B)
- default branch and tags → `full`
- Deploy / promote job `needs` this job and must not start on red
- `allow_failure: false` / no `continue-on-error`
- Local git hooks are feedback only. `--no-verify` exists. CI is the authority.

Vendor the scripts into the repo (`tools/mvp-ship-gate/`). CI runners do not have `/home/workdir/.grok/skills/`.

```bash
bash /home/workdir/.grok/skills/mvp-ship-gate/scripts/install-ci.sh <project-root> --github
# add --gitlab and/or --pre-commit
```

Then make the check required on the protected branch.

## Exit-code contract

| Code | Meaning | Pipeline |
|---|---|---|
| 0 | No FAIL findings | Continue / promote |
| 1 | Product checks failed | Block promote. This is a real gate miss. |
| 2 | Harness or IO error | Block promote. Treat as infra, retry once, do not call it a product PASS. |

Never swallow a non-zero exit. `set -euo pipefail` in wrappers. Upload artifacts with `if: always()` / `when: always` so a red gate still leaves a report.

## What belongs where

| Layer | Mode | Why |
|---|---|---|
| pre-commit / husky | light, path-filtered | Fast local loop. Not enforceable. |
| PR / MR pipeline | light | Catches dead hrefs, placeholders, missing docs without full SEO chrome. |
| main / tag / release | full | SEO, robots, favicon, lang, title. |
| Preview / smoke after deploy | out of scope of `validate.sh` | Needs a live URL. Separate job if you add axe or synthetics later. |

Do not run the full matrix on every one-line patch in CI either — path filters or `light` on PRs keep cost down.

## Platform notes (2026)

**GitHub Actions**

- Non-zero step exit fails the job and skips dependents. That is the gate.
- `::error file=,line=::` annotations land on the PR files. `--format github` emits them.
- Upload `artifacts/mvp-ship-gate.json` even on failure.
- From 1 Oct 2026, checks / workflow runs / statuses follow the Actions retention setting (default 90 days), same as artifacts and logs. Do not assume year-long check history.
- Required status check name must match the workflow job so protected branches cannot merge on skip.

**GitLab CI**

- Merge-request pipelines need `rules: if: $CI_PIPELINE_SOURCE == "merge_request_event"` or `workflow: rules`.
- `allow_failure: false` on the gate job. Orange warning is not a block.
- JUnit via `artifacts:reports:junit` plus `--format junit`.
- Avoid duplicate branch + MR pipelines; prefer MR pipelines for `light` and default-branch pipelines for `full`.

**Branch protection**

- Require the gate check.
- Disallow push to default branch without it.
- Do not mark the job optional “to keep velocity”. That is pin 5C (silent FAIL) in CI form.

## What CI still cannot do

Same non-goals as `references/validation-tools.md`. A green pipeline is not a WCAG AA certificate (pin 4A), not a lawyer review, and not a proof that every handler is correct. The orchestrator still walks journeys before calling a human “opgeleverd”.

## Templates

- `assets/ci/github-actions.mvp-ship-gate.yml`
- `assets/ci/gitlab-ci.mvp-ship-gate.yml`
- `assets/ci/pre-commit.mvp-ship-gate.yaml`
- `scripts/install-ci.sh`
