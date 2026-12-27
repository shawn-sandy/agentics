# Delete the six de-registered plugin directories and fix survivor frontmatter

> Remove the six plugin directories that v4.0.0 de-registered but left on disk, correct the docs that claim they are retained, and bring surviving SKILL.md descriptions inside the 200-char budget.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [remove-dead-plugins-and-fix-frontmatter.md](plans/remove-dead-plugins-and-fix-frontmatter.md)
**Type:** chore

## What shipped

- Migrated `code-review` off `agent-reviewer`: changed agent files are now reviewed by `skill-reviewer:reviewing-skills` (done first, because a live plugin still called a dead one).
- Deleted the six directories `agent-creator`, `agent-reviewer`, `agentic-plugin-dev`, `code-simplifier`, `marketplace-builder` and `react-perf-analyzer` from `kit/plugins/` (de-registered plugins still loaded through `--plugin-dir` and collided by name with live ones; git history preserves them).
- Rewrote the `README.md` breaking-change note to say the source was removed and is recoverable from git history, and unlinked the removed names in the migration table.
- Dropped the "retained for reference" promise from `.claude/rules/marketplace.md`, keeping the do-not-re-add table.
- Changed the local loader in `CLAUDE.local.md` to read the manifest instead of `ls` (local-only, gitignored).
- Ran `skill-reviewer:optimizing-skill-frontmatter` over the eight over-budget descriptions rather than hand-editing them.
- Reconciled `check-description` to a single 200-char budget (it had warned at 160).
- Added `tests/plugins/test-no-orphan-plugin-dirs.sh` and `tests/plugins/test-description-budget.sh`.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/code-review/commands/fix-branch.md` | Command; line 119 delegates agent-file review to `skill-reviewer:reviewing-skills` | Modified |
| `kit/plugins/code-review/README.md` | Plugin docs; line 89 describes the delegation | Modified |
| `kit/plugins/agent-creator/` | Removed plugin | Deleted (absent on disk) |
| `kit/plugins/agent-reviewer/` | Removed plugin | Deleted (absent on disk) |
| `kit/plugins/agentic-plugin-dev/` | Removed plugin | Deleted (absent on disk) |
| `kit/plugins/code-simplifier/` | Removed plugin | Deleted (absent on disk) |
| `kit/plugins/marketplace-builder/` | Removed plugin | Deleted (absent on disk) |
| `kit/plugins/react-perf-analyzer/` | Removed plugin | Deleted (absent on disk) |
| `README.md` | Breaking-change note (line 9) and migration table | Modified |
| `.claude/rules/marketplace.md` | Marketplace authoring rule | Modified |
| `CLAUDE.local.md` | Local loader one-liner (gitignored) | Missing |
| `kit/plugins/skill-reviewer/commands/check-description.md` | Command; now states the 200-char budget | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry/version bumps | Modified |
| `tests/plugins/test-no-orphan-plugin-dirs.sh` | Smoke test: directories match manifest names | Created |
| `tests/plugins/test-description-budget.sh` | Unit test for the 200/80 description rule | Created |

"Deleted" rows are verified by absence: `kit/plugins/` now holds 13 plugin directories plus `README.md`, all of which are in the manifest.

## How it works

The `code-review` migration came first. `kit/plugins/code-review/commands/fix-branch.md` now reads "If `$CHANGED_FILES` contains any `**/agents/*.md`, invoke `skill-reviewer:reviewing-skills` for each and merge findings", and `kit/plugins/code-review/README.md` says it delegates `SKILL.md` and agent definition review to `skill-reviewer`. Without this step, deleting `agent-reviewer` would have left `/code-review:fix-branch` calling a missing skill.

The six plugin directories are gone from `kit/plugins/`. Because the local `--plugin-dir` loader reads directories rather than the manifest, de-registered plugins used to load under duplicate names; removing them closes that. `README.md` line 9 now says the directories "have been removed from the repository and are recoverable from git history at the commit preceding their deletion", and `README.md` around line 904 tells readers to restore one from git history if needed.

`kit/plugins/skill-reviewer/commands/check-description.md` now describes a single 200-char budget (the old 160 warning is gone), so the warning no longer disagrees with the rule `optimizing-skill-frontmatter` enforces. The new tests in `tests/plugins/` pin both the directory/manifest invariant and the 200-total / 80-first-sentence rule. `CLAUDE.local.md` is not present in this checkout (it was gitignored by design), so that step cannot be evidenced here.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_The repository history here is shallow: the deletions themselves are not visible as separate commits, and `88a686a` is the earliest commit touching the plan and the new tests._

<!-- generated:end -->

## References

- Plan: [remove-dead-plugins-and-fix-frontmatter.md](plans/remove-dead-plugins-and-fix-frontmatter.md)
- Related docs: none found
- Changelog: [skill-reviewer CHANGELOG](../kit/plugins/skill-reviewer/CHANGELOG.md), [code-review CHANGELOG](../kit/plugins/code-review/CHANGELOG.md)
