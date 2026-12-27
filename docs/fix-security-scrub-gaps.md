# Fix Security Scrub Gaps

> Close the four Tier 1 scrub-coverage holes in the sharing and backup pipelines found by a repo-wide agent-prompting audit.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [fix-security-scrub-gaps.md](plans/fix-security-scrub-gaps.md)
**Type:** fix

> The shipped date is the last commit touching the plan file in this checkout's (truncated) git history. The plan is dated 2026-08-17, matching the CHANGELOG entries.

## What shipped

- `share-code` gained a scrub phase (Phase 1d) that invokes `social-media-tools:security-scrub` and stops unless `GATE RESULT` is approved (it was the one code-sharing skill with no scrub).
- The `sk-` secret pattern now reads `sk-[A-Za-z0-9-]{20,}` so Anthropic `sk-ant-api03-…` keys match; the plan also added HIGH rows for other token families and a LOW email-PII row.
- `share-project` now gates on the `GATE RESULT` line instead of `SCRUB RESULT`, so the user's Cancel at the WARN gate is honoured.
- `settings-backup` runs its secret scan on every backup rather than only the first, and logs the matched pattern and file to `.sync-log` in routine mode.
- A new `tests/plugins/test-scrub-patterns.sh` pins the patterns, a legacy-pattern regression canary, drift between the instruction files, and the two gates.
- Versions bumped: social-media-tools 2.23.0 to 2.23.2, settings-sync 1.1.1 to 1.1.2.

> See [CHANGELOG v2.23.2](../kit/plugins/social-media-tools/CHANGELOG.md) (entry "v2.23.2 — 2026-08-17") and
> [CHANGELOG v1.1.2](../kit/plugins/settings-sync/CHANGELOG.md) (entry "v1.1.2 — 2026-08-17") for the authoritative feature lists.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/social-media-tools/skills/share-code/SKILL.md` | Skill instructions; Phase 1d scrub | Modified |
| `kit/plugins/social-media-tools/skills/security-scrub/references/scrub-rules.md` | Scrub pattern table | Modified |
| `kit/plugins/social-media-tools/skills/security-scrub/SKILL.md` | Mirror pattern list | Modified |
| `kit/plugins/social-media-tools/skills/share-project/SKILL.md` | `GATE RESULT` gate | Modified |
| `kit/plugins/settings-sync/skills/settings-backup/SKILL.md` | Secret scan on every backup | Modified |
| `tests/plugins/test-scrub-patterns.sh` | Pattern and gate test | Created |
| `.claude-plugin/marketplace.json`, both CHANGELOGs | Version bumps and entries | Modified |

## How it works

`share-code/SKILL.md` calls `Skill(skill: "social-media-tools:security-scrub", …)` on the extracted git content and stops on `GATE RESULT: BLOCKED` or `CANCELLED`; the plan modelled it on `share-selection`. `share-project/SKILL.md` Phase 4 uses the same standard block, stopping on blocked, cancelled, or missing results (the gate runs inside `security-scrub`, so branching on `SCRUB RESULT` alone ignored Cancel).

The pattern fix lives in `security-scrub/references/scrub-rules.md`, mirrored in the skill's Step 2 list; the test checks both copies for drift.

For `settings-backup`, the scan was formerly gated on "no prior commits", so secrets added after a first backup could be pushed unattended. Divergence since release: the scan is now "Step 5 — Secret scan (every backup)" rather than Step 4, and `settings-backup` has been reworked several times since (most recently 2026-12-26 commits holding back files with possible secrets).

## Commit history

Only commits visible in this checkout (history appears truncated); the settings-backup skill's later changes dominate:

| SHA | Date | Subject |
| --- | ---- | ------- |
| `6b00b25a` | 2026-12-26 | fix(settings-sync): stop on scan errors and keep neighbouring and newline-named files |
| `81f231f9` | 2026-12-26 | fix(settings-sync): honor re-approval and keep a file that sits where a folder belongs |
| `e8a3b71b` | 2026-12-26 | fix(settings-sync): scan unpushed files whose names git would quote |
| `1713689e` | 2026-12-26 | fix(settings-sync): scope push approval and stop on restore name clashes |
| `1fa298e3` | 2026-12-26 | fix(settings-sync): close review gaps in the secret hold-back |
| `2539d874` | 2026-12-26 | fix(settings-sync): keep files with possible secrets out of unattended backups (1.3.2) |
| `2f8b101b` | 2026-10-28 | fix(settings-sync): back up each machine to its own branch (1.3.0) (#662) |
| `a63d0156` | 2026-09-04 | feat(settings-sync): back up what a restore needs and commit only on real change (1.2.0) (#624) |
| `28c3d704` | 2026-09-03 | fix(settings-sync): add marketplace step to install docs and stop false exec-bit failures (1.1.5) (#618) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [fix-security-scrub-gaps.md](plans/fix-security-scrub-gaps.md)
- Related docs: none found
- Changelog: [social-media-tools](../kit/plugins/social-media-tools/CHANGELOG.md), [settings-sync](../kit/plugins/settings-sync/CHANGELOG.md)
