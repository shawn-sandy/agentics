# Fix Security Scrub Gaps

> Close four Tier 1 scrub-coverage holes found by an agent-prompting audit across the sharing and backup pipelines.

<!-- generated:start -->

**Status:** Shipped 2026-08-17 **Plan:** [fix-security-scrub-gaps.md](plans/fix-security-scrub-gaps.md)
**Type:** fix

## What shipped

- `share-code` gained a Phase 1d security scrub and cannot reach Phase 2 without `GATE RESULT: APPROVED` (it was the one code-sharing skill with no scrub).
- The `sk-` HIGH pattern is now `sk-[A-Za-z0-9-]{20,}` so `sk-ant-api03-…` keys match; new HIGH rows cover `gho_`, `github_pat_`, `glpat-`, `sk_live_`, `AIza`, and Slack webhooks, plus a LOW email-PII row.
- `share-project` Phase 4 uses the standard `GATE RESULT` block, so a user's Cancel at the WARN gate stops it.
- `settings-backup` runs its secret scan on every backup (Step 4 heading "every backup") and logs matched pattern and file to `.sync-log` in routine mode.
- Versions: social-media-tools 2.23.2, settings-sync 1.1.2.
- `tests/plugins/test-scrub-patterns.sh` checks the patterns, a regression canary, drift between the two instruction files, and the two gates.

> See [social-media-tools CHANGELOG v2.23.2](../kit/plugins/social-media-tools/CHANGELOG.md) and [settings-sync CHANGELOG v1.1.2](../kit/plugins/settings-sync/CHANGELOG.md) for the authoritative feature lists.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/social-media-tools/skills/share-code/SKILL.md` | Skill instructions (scrub phase, `Skill` tool) | Modified |
| `kit/plugins/social-media-tools/skills/security-scrub/references/scrub-rules.md` | Pattern table | Modified |
| `kit/plugins/social-media-tools/skills/security-scrub/SKILL.md` | Step 2 mirror list | Modified |
| `kit/plugins/social-media-tools/skills/share-project/SKILL.md` | Phase 4 gate | Modified |
| `kit/plugins/settings-sync/skills/settings-backup/SKILL.md` | Step 4 secret scan | Modified |
| `tests/plugins/test-scrub-patterns.sh` | Pattern and gate test | Created |

## How it works

The scrub is a shared contract: `security-scrub` returns a `GATE RESULT` line, and callers STOP on BLOCKED, CANCELLED, or missing. `share-code` mirrors `share-selection`'s phase; `share-project` previously branched on `SCRUB RESULT` alone, which ignored Cancel. The pattern fix lives in two places (`scrub-rules.md` and the Step 2 mirror list in `security-scrub/SKILL.md`), and the test checks both stay verbatim-identical.

`settings-backup` previously scanned only when no prior commits existed, so secrets added after a first backup were pushed unattended; the scan now covers every Step 3 source on every run. The plan's version note (2.23.1 on a separate in-flight branch) explains the jump from 2.23.0 to 2.23.2.

## How to use it

Internal hardening of existing skills; no new user-facing surface. Run `bash tests/plugins/test-scrub-patterns.sh` (the plan cites 29 checks).

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `2f8b101` | 2026-10-28 | fix(settings-sync): back up each machine to its own branch (1.3.0) (#662) |
| `a63d015` | 2026-09-04 | feat(settings-sync): back up what a restore needs and commit only on real change (1.2.0) (#624) |
| `28c3d70` | 2026-09-03 | fix(settings-sync): add marketplace step to install docs and stop false exec-bit failures (1.1.5) (#618) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [fix-security-scrub-gaps.md](plans/fix-security-scrub-gaps.md)
- Related docs: [fix-settings-sync-coverage-gaps.md](fix-settings-sync-coverage-gaps.md)
- Changelog: [social-media-tools](../kit/plugins/social-media-tools/CHANGELOG.md), [settings-sync](../kit/plugins/settings-sync/CHANGELOG.md)
