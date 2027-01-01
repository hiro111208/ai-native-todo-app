#!/usr/bin/env bash
# Single gate for CI, the Stop hook and the verify skill.
# Runs every check it can find, prints a list of failures, and exits non-zero if any failed.
# Keep it under ~2 minutes; slower checks belong in CI only.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

failures=()
ran=0

run() {
  local name="$1"; shift
  ran=$((ran + 1))
  echo "==> $name"
  if ! "$@"; then
    failures+=("$name")
  fi
}

has_npm_script() {
  [ -f package.json ] && jq -e --arg s "$1" '.scripts[$s] // empty' package.json >/dev/null 2>&1
}

# --- Repo hygiene -----------------------------------------------------------
run "hook and script syntax" bash -n scripts/check.sh .claude/hooks/*.sh
run "settings.json parses" jq empty .claude/settings.json

# --- Node / TypeScript ------------------------------------------------------
if [ -f package.json ]; then
  if [ -f pnpm-lock.yaml ]; then pm=pnpm
  elif [ -f yarn.lock ]; then pm=yarn
  else pm=npm; fi
  for s in lint typecheck test; do
    if has_npm_script "$s"; then run "$pm run $s" "$pm" run "$s"; fi
  done
fi

# --- Python -----------------------------------------------------------------
if [ -f pyproject.toml ]; then
  if command -v ruff >/dev/null; then run "ruff" ruff check .; fi
  if command -v pytest >/dev/null; then run "pytest" pytest -q; fi
fi

echo
if [ ${#failures[@]} -gt 0 ]; then
  echo "FAILED (${#failures[@]} of $ran):"
  printf '  - %s\n' "${failures[@]}"
  exit 1
fi
echo "All $ran checks passed."
