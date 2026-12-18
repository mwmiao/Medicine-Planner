---
name: verify
description: Check a change in Medicine Planner in a real browser before calling it done. Use after any UI, schedule, reminder or sync change.
---

1. `bash scripts/check.sh` must pass. Paste its last lines in the report.
2. Start `npm run dev` in the background and open the printed local URL in the built-in browser. Use only data you create in this session; never connect to the real NAS.
3. Open the changed screen at 375 px (iPhone) and at desktop width, in pt-PT and in 中文, and at the largest text size.
4. Exercise the change, then one input that should fail (an empty name, an impossible time, a malformed backup JSON on import) and confirm it fails safely.
5. For schedule or dose changes: add a medicine with two daily times, mark one "Já tomei", snooze the other, reload, and confirm both states persist and nothing is duplicated.
6. Report what you did with screenshots and any console errors. Stop the dev server when done.

If a step can't run, say which one and why instead of skipping it silently.
