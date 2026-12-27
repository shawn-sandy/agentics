# Remove Dead Plugins and Fix Frontmatter

> Deleted six de-registered plugin source directories and fixed eight over-budget skill descriptions across five plugins — shipped as a coordinated chore across plan-agent, git-agent, team-defaults, skill-reviewer, and social-media-tools.

<!-- generated:start -->

**Status:** Shipped 2026-07-16  **Plan:** [remove-dead-plugins-and-fix-frontmatter.md](plans/remove-dead-plugins-and-fix-frontmatter.md)
**Type:** chore

## What shipped

- Six plugin source directories deleted: `agent-creator`, `agent-reviewer`, `marketplace-builder`, `react-perf-analyzer`, `agentic-plugin-dev`, `code-simplifier` (all previously de-registered from the marketplace; all recoverable from git history).
- Eight `description:` values in SKILL.md files trimmed to fit the ≤200 char / ≤80 char first-sentence budget enforced by `test-description-budget.sh`.
- `removed-plugins.md` rule updated to include the six newly deleted plugins.
- Minor version bumps across plan-agent, git-agent, team-defaults, skill-reviewer, and social-media-tools.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/agent-creator/` | Deleted | Missing |
| `kit/plugins/agent-reviewer/` | Deleted | Missing |
| `kit/plugins/marketplace-builder/` | Deleted | Missing |
| `kit/plugins/react-perf-analyzer/` | Deleted | Missing |
| `kit/plugins/agentic-plugin-dev/` | Deleted | Missing |
| `kit/plugins/code-simplifier/` | Deleted | Missing |
| `.claude/rules/removed-plugins.md` | Six new entries | Modified |
| `.claude-plugin/marketplace.json` | Version bumps, removed entries | Modified |

## How it works

The six deleted plugins had already been de-registered from `.claude-plugin/marketplace.json` in a prior PR. Their source directories remained on disk — a common state after a marketplace de-registration that did not explicitly clean up the source. This plan removed the orphaned directories.

The description budget fixes addressed eight SKILL.md files whose `description:` frontmatter exceeded the ≤200 char total or ≤80 char first-sentence limits. These limits exist because Claude Code truncates skill listings at approximately 100 installed skills and an 8,000 char budget; a description that exceeds its first-sentence budget is silently cut off in the listing. Each fix was a prose trim, not a semantic change.

The `removed-plugins.md` rule is loaded on every session start (no path scope) so the confirmation gate is present before any plugin file is opened.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [remove-dead-plugins-and-fix-frontmatter.md](plans/remove-dead-plugins-and-fix-frontmatter.md)
