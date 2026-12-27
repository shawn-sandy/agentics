# Make settings-sync back up what a restore actually needs

> Widen the settings-sync manifest to agents, output-styles, scripts, and reference; fix the two wrong exclusion notes; and rework the backup skill to commit only on real changes, dropping 97% timestamp-only commit noise.

<!-- generated:start -->

**Status:** Shipped 2026-09-04 **Plan:** [fix-settings-sync-coverage-gaps.md](plans/fix-settings-sync-coverage-gaps.md)
**Type:** fix

## What shipped

- `references/file-manifest.md` updated: four new default targets (`agents/`, `output-styles/`, `scripts/`, `reference/`); `agents/` removed from the task-state exclusion; corrected `projects/` and `docs/` notes; symlink flattening note added
- `settings-backup/SKILL.md` updated: Step 2 gains an untrack snippet for already-ignored files (`git ls-files -ci --exclude-standard`); Step 3 and Step 5 name the four new folders; Steps 6 and 7 collapsed into one "Commit only real changes" block that writes `.settings-sync-meta.json` only after a real `git diff --cached` shows staged content
- `.sync-log` made gitignored: the no-change line is now appended locally and never committed, eliminating the remaining source of timestamp-only commits
- `kit/plugins/settings-sync/README.md` updated: four rows in the What gets backed up table; Components section updated for no-change behavior
- settings-sync bumped to 1.2.0 in `.claude-plugin/marketplace.json`
- `tests/plugins/test-settings-backup-e2e.sh` — full end-to-end test with a fake home and scratch repo
- `tests/plugins/test-settings-sync-manifest-targets.sh` — pins the four copies of the target list to each other
- `tests/plugins/test-settings-backup-no-change-commit.sh` — commit-only-on-change snippet in both branches

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/settings-sync/references/file-manifest.md` | Four new targets, corrected exclusion notes, symlink note | Modified |
| `kit/plugins/settings-sync/skills/settings-backup/SKILL.md` | Untrack snippet, four folders, commit-only-on-change block | Modified |
| `kit/plugins/settings-sync/README.md` | Four rows, no-change wording | Modified |
| `kit/plugins/settings-sync/CHANGELOG.md` | 1.2.0 entry | Modified |
| `.claude-plugin/marketplace.json` | settings-sync 1.1.5 → 1.2.0 | Modified |
| `tests/plugins/test-settings-backup-e2e.sh` | End-to-end backup smoke test | Created |
| `tests/plugins/test-settings-sync-manifest-targets.sh` | Four-copies-of-target-list consistency test | Created |
| `tests/plugins/test-settings-backup-no-change-commit.sh` | Commit-only-on-change unit test | Created |

## How it works

**Coverage gap.** A coverage audit on 2026-09-04 compared the file manifest against a real `~/.claude/` and found four folders that captured files referenced but were never backed up: `agents/` (custom subagents), `output-styles/` (the style named by `settings.json outputStyle`), `scripts/` (the script the SessionEnd hook runs), and `reference/` (files linked from `CLAUDE.md`). The manifest's exclusion list even labelled `agents/` as task state, which it is not. A fresh-machine restore from the old backup looked complete but left the restored `outputStyle` pointing at a style that did not exist.

**Four new default targets.** `references/file-manifest.md` gained four Default targets rows with one-clause reasons each. The same four names were added to: the Step 3 always-included list in `settings-backup/SKILL.md`, the `**Copy the targets.**` bash block, and the `case` list of the stray-entries snippet. `tests/plugins/test-settings-sync-manifest-targets.sh` asserts all four appear in every copy so they cannot drift apart again.

**Untrack snippet.** Step 2 gained a snippet that runs `git ls-files -ci --exclude-standard` and pipes non-empty output to `git rm --cached`. This handles the four tracked `.pyc` files found in the real repo (added before the ignore rule existed) and handles any file that a later rule covers. The working files are not deleted; only the index entries go.

**Commit only on real changes.** The old Steps 6 and 7 wrote `.settings-sync-meta.json` with a fresh timestamp before checking whether anything had changed, turning every run into a commit. 4,477 of the real repo's 4,601 commits changed only that file. The rewrite uses a single bash block: `git add -A`, then `git diff --cached --quiet`. On no change it appends a timestamped line to `.sync-log` (gitignored, never committed) and prints `no-change`. On change it writes the metadata, stages it, commits, and prints `committed`. The restore skill needed no edit because it restores every entry it finds in the repo root.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `a63d015` | 2026-09-04 | feat(settings-sync): back up what a restore needs and commit only on real change (1.2.0) (#624) |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [fix-settings-sync-coverage-gaps.md](plans/fix-settings-sync-coverage-gaps.md)
