# Planeador de Medicação (Medicine Planner)

A bilingual PWA (European Portuguese and Simplified Chinese) that helps an elderly person take their
medicines on time, from an iPhone home-screen shortcut. Next.js static export; data lives in IndexedDB
(Dexie) on the phone, with optional sync and Web Push reminders from the family NAS (`server/`, port 1380).
Next.js here is newer than your training data: read `node_modules/next/dist/docs/` before using its APIs.

A push to `main` builds and smoke-tests `eazyeight/medicine-planner:latest`; Watchtower deploys it to the
NAS. So work on a branch and open a PR.

## Done
`bash scripts/check.sh` passes (typecheck and tests; the Stop hook runs it too).
For UI changes, follow `.claude/skills/verify/SKILL.md`.

## Rules that the code doesn't show
- Dose times and "taken" records are health data for someone who relies on them. Any change to schedules,
  "Já tomei" / "Adiar 15 min", reminders or sync needs a test showing no dose is lost, duplicated or moved.
- Sync merges the Safari copy and the home-screen copy. First connect must never overwrite the NAS copy,
  and edits made during a sync must survive it.
- Every string exists in pt-PT and zh-Hans, and all three text sizes must stay usable: the main user reads
  Chinese and needs large text and big buttons.
- INFARMED's INFOMED forbids automated access (robots.txt `Disallow: /`, checked 2026-11-15), so never
  crawl it. Leaflet text comes from what the family supplies.
- Claude on the NAS translates leaflets into Chinese and reads box photos (owner-approved 2026-11-15).
  The key stays in the NAS env (`ANTHROPIC_API_KEY`), never in the browser or logs. AI output is labelled
  machine-translated, keeps the Portuguese original, and never adds medical advice beyond the leaflet.
- Medicine information is reference only; keep the "follow your doctor or pharmacist" notice.
