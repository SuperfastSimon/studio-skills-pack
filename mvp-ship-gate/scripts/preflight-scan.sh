#!/usr/bin/env bash
# Deterministic MVP ship-gate preflight.
# Usage: preflight-scan.sh <project-root>
# Exit 1 when any finding is printed. The agent must classify hits.

set -euo pipefail

ROOT="${1:-.}"
if [[ ! -d "$ROOT" ]]; then
  echo "FAIL: not a directory: $ROOT" >&2
  exit 2
fi

ROOT="$(cd "$ROOT" && pwd)"

exclude_args=(
  --exclude-dir=.git
  --exclude-dir=node_modules
  --exclude-dir=.next
  --exclude-dir=dist
  --exclude-dir=build
  --exclude-dir=coverage
  --exclude-dir=vendor
  --exclude-dir=__pycache__
  --exclude-dir=.venv
  --exclude-dir=venv
  --exclude-dir=.grok
)

# Portable grep -R
g() {
  grep -RIn --binary-files=without-match "${exclude_args[@]}" "$@" "$ROOT" 2>/dev/null || true
}

findings=0
section() { printf '\n== %s ==\n' "$1"; }

bump() {
  local n
  n="$(printf '%s\n' "$1" | sed '/^$/d' | wc -l | tr -d ' ')"
  if [[ "$n" -gt 0 ]]; then
    printf '%s\n' "$1"
    findings=$((findings + n))
  else
    echo "(none)"
  fi
}

echo "MVP ship-gate preflight"
echo "root: $ROOT"
echo "cwd scan time: $(date -u +%Y-%m-%dT%H:%M:%SZ)"

section "required files"
for f in README.md TERMS.md; do
  if [[ -f "$ROOT/$f" ]] || [[ -f "$ROOT/docs/$f" ]]; then
    echo "OK   $f"
  else
    echo "MISS $f"
    findings=$((findings + 1))
  fi
done
if [[ -f "$ROOT/PRIVACY.md" ]] || [[ -f "$ROOT/docs/PRIVACY.md" ]]; then
  echo "OK   PRIVACY.md"
else
  echo "INFO PRIVACY.md absent (required only if the product processes personal data)"
fi
if [[ -f "$ROOT/UX_NOTES.md" ]] || grep -qiE '^#+ (ux|design)' "$ROOT/README.md" 2>/dev/null; then
  echo "OK   UX notes or README design section"
else
  echo "MISS UX_NOTES.md and no Design/UX heading in README.md"
  findings=$((findings + 1))
fi

section "placeholder copy"
bump "$(g -E -i 'lorem ipsum|dolor sit amet|consectetur adipiscing')"

section "todo markers"
bump "$(g -E '\b(TODO|FIXME|XXX|HACK)\b')"

section "coming-soon / TBD copy"
bump "$(g -E -i 'coming soon|binnenkort beschikbaar|\bTBD\b|under construction')"

section "dead href shapes"
bump "$(g -E 'href="#"|href=""|href='\'\''|javascript:void\(0\))')"

section "empty handlers"
bump "$(g -E 'onClick=\{\(\) => \{\s*\}\}|onClick=\{\(\) => undefined\}|@click="\s*"')"

section "dummy identities in source"
bump "$(g -E -i 'john doe|jane doe|test@test\.com|youremail@|naam@bedrijf\.nl')"

section "possible committed secrets"
secret_hits="$(g -E -i 'api[_-]?key\s*[:=]\s*["'\''][a-zA-Z0-9]{16,}|secret[_-]?key\s*[:=]|BEGIN (RSA |OPENSSH |EC )?PRIVATE KEY')"
bump "$secret_hits"

section "web chrome (informational if not a site)"
for f in robots.txt public/robots.txt src/app/robots.ts src/app/robots.js app/robots.ts; do
  if [[ -e "$ROOT/$f" ]]; then echo "OK   $f"; fi
done
if ! find "$ROOT" -maxdepth 3 \( -iname 'robots.txt' -o -iname 'robots.ts' -o -iname 'robots.js' -o -iname 'robots.toml' \) ! -path '*/node_modules/*' | grep -q .; then
  echo "INFO no robots.txt/ts found (required for public websites)"
fi
if ! find "$ROOT" -maxdepth 4 \( -iname 'favicon.ico' -o -iname 'favicon.svg' -o -iname 'favicon.png' -o -iname 'icon.png' -o -iname 'icon.svg' \) ! -path '*/node_modules/*' | grep -q .; then
  echo "INFO no favicon/icon found (required for public websites)"
fi

echo
echo "== summary =="
echo "finding_lines: $findings"
if [[ "$findings" -gt 0 ]]; then
  echo "RESULT: FAIL"
  exit 1
fi
echo "RESULT: PASS"
exit 0
