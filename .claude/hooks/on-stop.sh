#!/usr/bin/env bash
# Stop hook: in a remote session, runs scripts/check.sh before Claude stops.
#
# Local sessions skip it: hooks run outside any sandbox, and a local session
# closes its batch with the check itself (.claude/rules/closing-a-batch.md).
# A failing check exits 2 with its output on stderr, so Claude goes on and
# fixes it; a passing one exits 0. It never exits 1. After three failures in
# a row it lets Claude stop, and says so, so a check that cannot pass in the
# session does not hold it forever.
#
# DOCS_CHECK_SCRIPT names another check, to test this hook with a stub.

[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] || { echo "on-stop: local session, check skipped"; exit 0; }
# The hook's JSON payload arrives on stdin; the check must not read it.
exec < /dev/null

root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
check="${DOCS_CHECK_SCRIPT:-$root/scripts/check.sh}"
key=$(printf '%s' "$root" | cksum | cut -d' ' -f1)
counter="${TMPDIR:-/tmp}/docs-on-stop-failures-$key"

if output=$(bash "$check" 2>&1); then
  rm -f "$counter"
  echo "on-stop: scripts/check.sh passed"
  exit 0
fi

count=$(( $(cat "$counter" 2>/dev/null || echo 0) + 1 ))
if [ "$count" -ge 3 ]; then
  rm -f "$counter"
  printf '%s\n' "$output" >&2
  echo "on-stop: scripts/check.sh failed 3 times in a row; letting Claude stop. Report the failure to the owner." >&2
  echo "on-stop: gave up after 3 failures"
  exit 0
fi

echo "$count" > "$counter"
printf '%s\n' "$output" >&2
echo "on-stop: scripts/check.sh failed (attempt $count of 3); fix what it names before stopping." >&2
echo "on-stop: check failed"
exit 2
