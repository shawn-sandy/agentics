# Make settings-sync back up what a restore actually needs, and stop committing when nothing changed

> Widen the settings-sync manifest to four more folders and commit (and write metadata) only when a real change is staged.

<!-- generated:start -->

**Status:** Shipped 2026-09-04 **Plan:** [fix-settings-sync-coverage-gaps.md](plans/fix-settings-sync-coverage-gaps.md)
**Type:** fix

## What shipped

- The backup manifest now includes `agents/`, `output-styles/`, `scripts/` and `reference/`, the folders that captured files (`settings.json`, `CLAUDE.md`, hooks) already point at. The two wrong exclusion notes in `references/file-manifest.md` were corrected.
- `settings-backup` writes `.settings-sync-meta.json` only after a real change is staged, and a no-change run logs to a local, gitignored `.sync-log` instead of committing (the plan measured 4,477 of 4,601 commits in the real backup repo as metadata-only).
- A Step 2 snippet untracks files that ignore rules already cover, using `git ls-files -ci --exclude-standard`, so previously tracked `.pyc` and `.sync-log` files leave the index without being deleted.
- Three shell tests extract the skill's own bash blocks and run them against fixtures, pinning both behaviours.
- `settings-restore` was intentionally not edited; it restores every root entry it finds.
- Deliberately not done, and recorded as Next Steps in the plan: MCP-server export, auto-memory backup, preserving skill symlinks, and the cutover of the audited Mac.

> See [CHANGELOG v1.2.0](../kit/plugins/settings-sync/CHANGELOG.md) (entry "v1.2.0 — 2026-09-04") for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/settings-sync/references/file-manifest.md` | Manifest of default targets and exclusions | Modified |
| `kit/plugins/settings-sync/skills/settings-backup/SKILL.md` | Backup skill: ignore/untrack, copy, commit-only-on-change blocks | Modified |
| `kit/plugins/settings-sync/README.md` | What gets backed up table | Modified |
| `kit/plugins/settings-sync/CHANGELOG.md` | 1.2.0 entry | Modified |
| `.claude-plugin/marketplace.json` | 1.1.5 to 1.2.0 (since superseded) | Modified |
| `tests/plugins/test-settings-backup-e2e.sh` | Backup twice into a scratch repo | Created |
| `tests/plugins/test-settings-sync-manifest-targets.sh` | Pins the copies of the target list together | Created |
| `tests/plugins/test-settings-backup-no-change-commit.sh` | The commit block, both branches | Created |

## How it works

The plan was built red-green-verify. First the three tests were written and failed, because the existing settings-sync tests already extract bash blocks from `SKILL.md` by marker. Then `references/file-manifest.md` gained four default-target rows, and `SKILL.md` was edited so that the four names appear in the Step 3 list, the `**Copy the targets.**` block and the stray-entries `case` list. The manifest, the copy block and the stray detector are three copies of one list, which is why a test pins them together.

`SKILL.md` carries the `**Ignore rules and already-tracked files.**` block (Step 2), `**Copy the targets.**` and the `**Commit only real changes.**` block (now "Step 6 — Commit only real changes"). The commit block runs `git add -A`, tests `git diff --cached --quiet`, and only on a real change writes the metadata file and commits.

Divergence since release: `settings-backup` and the manifest were reworked heavily after this plan (1.3.0 per-machine branches, 1.3.2 secret hold-back, plus further December 2026 fixes), so current behaviour exceeds what is described here.

## Commit history

Only commits visible in this checkout (history appears truncated); the first row onward are later changes to the same files:

| SHA | Date | Subject |
| --- | ---- | ------- |
| `6b00b25a` | 2026-12-26 | fix(settings-sync): stop on scan errors and keep neighbouring and newline-named files |
| `81f231f9` | 2026-12-26 | fix(settings-sync): honor re-approval and keep a file that sits where a folder belongs |
| `e8a3b71b` | 2026-12-26 | fix(settings-sync): scan unpushed files whose names git would quote |
| `1713689e` | 2026-12-26 | fix(settings-sync): scope push approval and stop on restore name clashes |
| `1fa298e3` | 2026-12-26 | fix(settings-sync): close review gaps in the secret hold-back |
| `df9337b8` | 2026-12-26 | fix(settings-sync): restore no longer overwrites a local file with a possible secret |
| `2f8b101b` | 2026-10-28 | fix(settings-sync): back up each machine to its own branch (1.3.0) (#662) |
| `a63d0156` | 2026-09-04 | feat(settings-sync): back up what a restore needs and commit only on real change (1.2.0) (#624) |

_Showing a subset of commits (the window covers many later changes) — run `git log` for the full history._

<!-- generated:end -->

## References

- Plan: [fix-settings-sync-coverage-gaps.md](plans/fix-settings-sync-coverage-gaps.md)
- Related docs: none found
- Changelog: [kit/plugins/settings-sync/CHANGELOG.md](../kit/plugins/settings-sync/CHANGELOG.md)
