# Delete the six de-registered plugin directories and fix survivor frontmatter

> Remove the six plugin directories that v4.0.0 de-registered from the marketplace but left on disk, correct the docs that say they are retained, and bring survivor SKILL.md descriptions within budget.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [remove-dead-plugins-and-fix-frontmatter.md](plans/remove-dead-plugins-and-fix-frontmatter.md)
**Type:** chore

## What shipped

- `code-review`'s `fix-branch` command and README were migrated off the dead `agent-reviewer` to `skill-reviewer`, before anything was deleted (_Why:_ a live plugin was invoking a dead one).
- The six directories `agent-creator`, `agent-reviewer`, `agentic-plugin-dev`, `code-simplifier`, `marketplace-builder`, and `react-perf-analyzer` were deleted from `kit/plugins/` (_Why:_ de-registered plugins still load through `--plugin-dir` and collide by name with live plugins; git history keeps the source).
- The README breaking-change note and tree diagram, and the Removed Plugins notes in the rules file, no longer claim the directories are retained, while the do-not-re-add table was kept.
- Eight over-budget skill descriptions were rewritten through `skill-reviewer`'s frontmatter tooling rather than by hand, `check-description` now states a single 200-character budget, and the affected plugins got PATCH bumps and CHANGELOG entries.
- Two tests were added: `test-no-orphan-plugin-dirs.sh` and `test-description-budget.sh`.

> See [code-review v3.3.3](../kit/plugins/code-review/CHANGELOG.md), [skill-reviewer v2.2.7](../kit/plugins/skill-reviewer/CHANGELOG.md), [git-agent v4.1.1](../kit/plugins/git-agent/CHANGELOG.md), [plan-agent 3.1.1](../kit/plugins/plan-agent/CHANGELOG.md), and [social-media-tools v2.17.2](../kit/plugins/social-media-tools/CHANGELOG.md) for the
> authoritative per-plugin entries (all dated 2026-07-16).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/code-review/commands/fix-branch.md` | Command; line 119 now invokes `skill-reviewer:reviewing-skills` for changed `**/agents/*.md` | Modified |
| `kit/plugins/code-review/README.md` | Plugin docs | Modified |
| `kit/plugins/agent-creator/`, `agent-reviewer/`, `agentic-plugin-dev/`, `code-simplifier/`, `marketplace-builder/`, `react-perf-analyzer/` | Dead plugin sources | Deleted (confirmed absent) |
| `README.md` | Breaking-change note, tree, migration table | Modified |
| `.claude/rules/marketplace.md` | Marketplace authoring rules | Modified |
| `.claude/rules/removed-plugins.md` | Where the Removed Plugins table now lives (not named in the plan) | Relocated (table moved out of `marketplace.md`) |
| `CLAUDE.local.md` | Gitignored local loader note | Missing (gitignored, not in the repository; not verified) |
| `kit/plugins/skill-reviewer/commands/check-description.md` | Description-budget command | Modified |
| `.claude-plugin/marketplace.json` | PATCH bumps | Modified |
| `tests/plugins/test-no-orphan-plugin-dirs.sh` | Directory/manifest invariant test | Created |
| `tests/plugins/test-description-budget.sh` | 200/80 description rule test | Created |

## How it works

`kit/plugins/code-review/commands/fix-branch.md` now says that changed agent files are reviewed with `skill-reviewer:reviewing-skills` and the findings merged. The plan ordered this migration first, so deleting `agent-reviewer` never left a dangling caller.

The six directories are gone from `kit/plugins/` (`ls` shows only live plugins plus `README.md`). Their entries live on as rows in the Removed Plugins table in `.claude/rules/removed-plugins.md`, which now also records `agentic-plugin-dev` and `code-simplifier` as "source deleted 2026-07-16, recoverable from git history".

`kit/plugins/skill-reviewer/commands/check-description.md` now describes a single 200-character budget. The plan's step 6 ran the frontmatter-optimizing skill over eight files across `team-defaults`, `plan-agent`, `social-media-tools`, and `git-agent`. I did not re-measure every description in this run.

`tests/plugins/test-no-orphan-plugin-dirs.sh` asserts the set of directories equals the set of manifest names. The plan names this as the invariant guarding against a re-added dead directory. The plan has no Completion Report, so there are no recorded divergences.

## Commit history

The repository history available here is shallow, so the original implementation commit is not visible.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [remove-dead-plugins-and-fix-frontmatter.md](plans/remove-dead-plugins-and-fix-frontmatter.md)
- Related docs: [merge-plan-interview-into-plan-agent.md](merge-plan-interview-into-plan-agent.md)
- Changelog: [code-review v3.3.3](../kit/plugins/code-review/CHANGELOG.md), [skill-reviewer v2.2.7](../kit/plugins/skill-reviewer/CHANGELOG.md)
