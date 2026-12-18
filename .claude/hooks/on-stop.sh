#!/usr/bin/env bash
# Claude Stop hook: run scripts/check.sh when the tree changed since the last passing run.
# Exit 2 sends the failure back to Claude; after 3 failed tries it lets Claude stop and report.
cd "${CLAUDE_PROJECT_DIR:-.}" || { echo "check skipped: no project dir"; exit 0; }
gd=$(git rev-parse --git-dir 2>/dev/null) || { echo "check skipped: not a git repo"; exit 0; }
st="$gd/claude-check"
sig=$( { git rev-parse HEAD; git status --porcelain; git diff; } 2>/dev/null | git hash-object --stdin )
if [ "$(cat "$st.pass" 2>/dev/null)" = "$sig" ]; then echo "check: no changes since last pass"; exit 0; fi

if out=$(bash scripts/check.sh 2>&1); then
  echo "$sig" > "$st.pass"; rm -f "$st.tries"; echo "check passed"; exit 0
fi
n=$(( $(cat "$st.tries" 2>/dev/null || echo 0) + 1 )); echo "$n" > "$st.tries"
if [ "$n" -ge 3 ]; then rm -f "$st.tries"; echo "check failed 3 times; stopping so Claude can report it"; exit 0; fi
echo "$out" | tail -60 >&2
echo "scripts/check.sh failed (try $n/3). Fix the cause; don't edit or skip the check." >&2
exit 2
