# Review instructions

The worst failure here is an elderly person missing, doubling or mistiming a dose. Always mark these Important:
- Schedule, reminder, "taken" or snooze changes without a test for lost, duplicated or shifted doses.
- Sync that can overwrite the NAS copy or drop edits made during a sync.
- A string missing in pt-PT or zh-Hans, or UI that breaks at the largest text size.
- `ANTHROPIC_API_KEY` reachable from the browser or written to logs; AI text not labelled machine-translated.
- Any automated request to INFOMED (extranet.infarmed.pt).

Every finding needs a file and line as evidence. When a bug pattern appears, list every place it occurs.
Skip `package-lock.json`, generated icons and anything `scripts/check.sh` already checks.
Style issues are Nits, at most 5.
