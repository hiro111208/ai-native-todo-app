#!/bin/bash
# Stop hook: Claude may not finish while scripts/check.sh fails.
# Exit 0 = pass (Claude stops). Exit 2 = fail (Claude reads stderr and keeps working).
# Any other exit code counts as a broken hook and lets Claude stop, so failures must map to 2.
#
# Runs in cloud sessions by default, because hooks run outside the sandbox.
# Set CLAUDE_STOP_CHECKS=1 to run it locally too.
[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] || [ "${CLAUDE_STOP_CHECKS:-}" = "1" ] || exit 0
cd "$CLAUDE_PROJECT_DIR" || exit 2

# Give up after 3 consecutive failures so an impossible check can't hang the session.
# Checks are re-run in CI before merge, so nothing gets past that gate.
tries_file="/tmp/claude-check-tries-$(printf '%s' "$CLAUDE_PROJECT_DIR" | cksum | cut -d' ' -f1)"
if bash scripts/check.sh >&2; then
  rm -f "$tries_file"
  exit 0
fi
tries=$(( $(cat "$tries_file" 2>/dev/null || echo 0) + 1 ))
echo "$tries" > "$tries_file"
if [ "$tries" -ge 3 ]; then
  rm -f "$tries_file"
  echo "Checks still failing after 3 attempts; stopping. Report the failures to the user." >&2
  exit 0
fi
echo "Checks failed (attempt $tries of 3). Fix the code, not the checks." >&2
exit 2
