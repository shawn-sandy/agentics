# Delete the six de-registered plugin directories and fix survivor frontmatter

> Remove six plugin directories that were de-registered but still loading, correct documentation that promised retention, and fix over-budget skill descriptions.

<!-- generated:start -->

**Status:** Shipped 2026-07-16 **Plan:** [remove-dead-plugins-and-fix-frontmatter.md](plans/remove-dead-plugins-and-fix-frontmatter.md)
**Type:** chore

## What shipped

- Six de-registered plugin directories deleted: `agent-creator`, `agent-reviewer`, `agentic-plugin-dev`, `code-simplifier`, `marketplace-builder`, `react-perf-analyzer`
- `code-review` migrated off the deleted `agent-reviewer` skill (now delegates to `skill-reviewer` for agent file review)
- `README.md` corrected to remove tree diagram entries and false retention claim; migration table links removed but names kept
- `.claude/rules/marketplace.md` updated to point to git history instead of promising retained directories
- Eight over-budget SKILL.md descriptions fixed by running `skill-reviewer:optimizing-skill-frontmatter` over them
- `skill-reviewer`'s `check-description.md` threshold reconciled to the real 200-char budget
- New tests: `test-no-orphan-plugin-dirs.sh` and `test-description-budget.sh`
- Version bumps for every plugin whose SKILL.md was touched

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/code-review/commands/fix-branch.md` | Delegates agent review to skill-reviewer | Modified |
| `kit/plugins/code-review/README.md` | Removes agent-reviewer delegation mention | Modified |
| `kit/plugins/agent-creator/` | De-registered plugin directory (5 files) | Missing |
| `kit/plugins/agent-reviewer/` | De-registered plugin directory (6 files) | Missing |
| `kit/plugins/agentic-plugin-dev/` | De-registered plugin directory (10 files) | Missing |
| `kit/plugins/code-simplifier/` | De-registered plugin directory (7 files) | Missing |
| `kit/plugins/marketplace-builder/` | De-registered plugin directory (7 files) | Missing |
| `kit/plugins/react-perf-analyzer/` | De-registered plugin directory (5 files) | Missing |
| `README.md` | Breaking-change note, tree diagram, migration table | Modified |
| `.claude/rules/marketplace.md` | Drop retained-for-reference promise | Modified |
| `kit/plugins/skill-reviewer/commands/check-description.md` | Reconcile 160 against real 200 budget | Modified |
| `.claude-plugin/marketplace.json` | PATCH bumps for touched plugins | Modified |
| `tests/plugins/test-no-orphan-plugin-dirs.sh` | Verifies plugin dirs match manifest | Created |
| `tests/plugins/test-description-budget.sh` | Enforces 200/80 description rule | Created |

## How it works

The local plugin loader (`claude --plugin-dir`) reads directories rather than the marketplace manifest. Because six de-registered plugins had their directories left on disk after the v4.0.0 de-registration, all 19 directories were loading instead of the 13 registered ones. This produced duplicate name collisions (`0.1.0:agent-creator` alongside `plugin-dev:agent-creator`) and consumed description budget in every session.

Before deleting anything, `code-review/commands/fix-branch.md` was migrated off `agent-reviewer`, which was the one live plugin still calling a dead one. The reference to `agent-reviewer:reviewing-agents` on agent-file reviews was replaced with `skill-reviewer`, matching the stated replacement in v4.0.0's own removal note.

The six directories were then deleted with `git rm -r`. Their 5,454 lines across 40 files are recoverable from git history. After deletion, `kit/plugins/` contains exactly 13 plugin directories plus `README.md`, and every directory name appears in the marketplace manifest.

The description budget issue was separate from the deletion. Eight SKILL.md files failed the real 200-char / 80-char-first-sentence rule (not the outdated 160-char threshold). Running `skill-reviewer:optimizing-skill-frontmatter` over all eight fixed the descriptions and set `disable-model-invocation` correctly per file. The `check-description.md` rule was then updated to state one number rather than two, eliminating the discrepancy between 160 and 200.

The two new tests lock in the invariants: `test-no-orphan-plugin-dirs.sh` asserts that the set of directory names equals the set of manifest `name` values, and `test-description-budget.sh` asserts that no SKILL.md description exceeds 200 total or 80 chars in its first sentence.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [remove-dead-plugins-and-fix-frontmatter.md](plans/remove-dead-plugins-and-fix-frontmatter.md)
