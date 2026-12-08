# Fix settings-sync Coverage Gaps

> Widens the settings-sync manifest to include four missing folders, corrects two wrong exclusion notes, and fixes the backup skill to commit only on real changes.

<!-- generated:start -->

**Status:** Shipped 2026-09-04  **Plan:** [fix-settings-sync-coverage-gaps.md](plans/fix-settings-sync-coverage-gaps.md)
**Type:** fix

## What shipped

- Updated `settings-sync/references/file-manifest.md` to add `agents/`, `output-styles/`, `scripts/`, and `reference/` as default backup targets; corrected the exclusion notes that mis-labelled `agents/` as task state.
- Updated `settings-sync/skills/settings-backup/SKILL.md`: Step 2 gains an untrack snippet (`git ls-files -ci --exclude-standard`) to remove already-ignored files from the index; Steps 6–7 collapse into a single commit-only-on-change snippet that writes `.settings-sync-meta.json` only after `git diff --cached --quiet` confirms something is staged.
- Updated `settings-sync/README.md` with the four new rows in the "What gets backed up" table.
- Updated `settings-sync/CHANGELOG.md` with a 1.2.0 entry.
- Bumped `settings-sync` from 1.1.5 to 1.2.0 in `marketplace.json`.
- Added three tests: `test-settings-backup-e2e.sh` (full backup-twice fixture), `test-settings-sync-manifest-targets.sh` (target list consistency), `test-settings-backup-no-change-commit.sh` (commit-only-on-change snippet).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/settings-sync/references/file-manifest.md` | Adds 4 targets, corrects exclusion notes | Modified |
| `kit/plugins/settings-sync/skills/settings-backup/SKILL.md` | Untrack snippet, commit-only-on-change | Modified |
| `kit/plugins/settings-sync/README.md` | 4 new rows in coverage table | Modified |
| `kit/plugins/settings-sync/CHANGELOG.md` | 1.2.0 entry | Modified |
| `.claude-plugin/marketplace.json` | Version bump to settings-sync 1.2.0 | Modified |
| `tests/plugins/test-settings-backup-e2e.sh` | End-to-end backup test | Created |
| `tests/plugins/test-settings-sync-manifest-targets.sh` | Target list consistency test | Created |
| `tests/plugins/test-settings-backup-no-change-commit.sh` | No-change commit prevention test | Created |

## How it works

A coverage audit compared the plugin's file manifest against a real `~/.claude/` directory. Four user-authored folders that captured files point at were never copied: `agents/` (custom subagents), `output-styles/` (the style `settings.json` names), `scripts/` (the SessionEnd hook script), and `reference/` (files `CLAUDE.md` links by path). A restore from the previous backup looked complete but left broken references.

The commit-on-every-run bug was traced to two places: `.settings-sync-meta.json` was written with a fresh timestamp before the change check, and the no-change branch appended a timestamped line to a tracked `.sync-log`. The fix writes the metadata file only inside the real-change branch after `git add -A && git diff --cached --quiet` confirms something is staged, and moves `.sync-log` to gitignored status.

The untrack snippet (`git ls-files -ci --exclude-standard | xargs git rm --cached`) removes files from the index that are covered by `.gitignore` rules — handling `.pyc` files and `.sync-log` entries that were already tracked before the ignore rules were added.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `a63d015` | 2026-09-04 | feat(settings-sync): back up what a restore needs and commit only on real change (1.2.0) (#624) |

<!-- generated:end -->

## References

- Plan: [fix-settings-sync-coverage-gaps.md](plans/fix-settings-sync-coverage-gaps.md)
