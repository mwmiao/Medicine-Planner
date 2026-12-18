#!/usr/bin/env bash
# Every check that must pass before work is done. Runs all of them, lists failures at the end.
# Used by the Claude Stop hook. Keep it under two minutes; slow suites stay in CI.
cd "$(dirname "$0")/.." || exit 1
failed=()
run() { echo "== $*"; "$@" || failed+=("$*"); }

run npm run typecheck
run npm test

if [ ${#failed[@]} -gt 0 ]; then
  printf 'FAILED: %s\n' "${failed[@]}" >&2
  exit 1
fi
echo "all checks passed"
