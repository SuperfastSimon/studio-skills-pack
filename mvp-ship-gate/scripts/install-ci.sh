#!/usr/bin/env bash
# Vendor gate scripts + CI templates into a project repo.
# Usage: install-ci.sh <project-root> [--github] [--gitlab] [--pre-commit] [--force]
set -euo pipefail

SKILL="$(cd "$(dirname "$0")/.." && pwd)"
ROOT="${1:-}"
shift || true
[[ -n "$ROOT" && -d "$ROOT" ]] || { echo "Usage: install-ci.sh <project-root> [--github] [--gitlab] [--pre-commit] [--force]" >&2; exit 2; }
ROOT="$(cd "$ROOT" && pwd)"

WANT_GH=0 WANT_GL=0 WANT_PC=0 FORCE=0
if [[ $# -eq 0 ]]; then
  WANT_GH=1
fi
while [[ $# -gt 0 ]]; do
  case "$1" in
    --github) WANT_GH=1 ;;
    --gitlab) WANT_GL=1 ;;
    --pre-commit) WANT_PC=1 ;;
    --force) FORCE=1 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

copy_file() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [[ -f "$dest" && "$FORCE" -ne 1 ]]; then
    echo "SKIP exists: $dest (pass --force to overwrite)"
    return
  fi
  cp "$src" "$dest"
  echo "WROTE $dest"
}

mkdir -p "$ROOT/tools/mvp-ship-gate"
copy_file "$SKILL/scripts/mvp_validate.py" "$ROOT/tools/mvp-ship-gate/mvp_validate.py"
copy_file "$SKILL/scripts/validate.sh" "$ROOT/tools/mvp-ship-gate/validate.sh"
chmod +x "$ROOT/tools/mvp-ship-gate/validate.sh" "$ROOT/tools/mvp-ship-gate/mvp_validate.py"

if [[ "$WANT_GH" -eq 1 ]]; then
  copy_file "$SKILL/assets/ci/github-actions.mvp-ship-gate.yml" "$ROOT/.github/workflows/mvp-ship-gate.yml"
fi
if [[ "$WANT_GL" -eq 1 ]]; then
  copy_file "$SKILL/assets/ci/gitlab-ci.mvp-ship-gate.yml" "$ROOT/.gitlab/mvp-ship-gate.yml"
fi
if [[ "$WANT_PC" -eq 1 ]]; then
  copy_file "$SKILL/assets/ci/pre-commit.mvp-ship-gate.yaml" "$ROOT/.pre-commit-mvp-ship-gate.fragment.yaml"
fi

echo "Installed mvp-ship-gate CI files under $ROOT"
echo "Next: protect main and require the mvp-ship-gate check. Local hooks are not sufficient."
