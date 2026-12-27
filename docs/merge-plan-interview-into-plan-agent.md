# Merge plan-interview into plan-agent

> Fold the `plan-interview` plugin into `plan-agent` (bumped to v4.0.0), carrying over only the capabilities plan-agent lacks, then de-register and delete `plan-interview`.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [merge-plan-interview-into-plan-agent.md](plans/merge-plan-interview-into-plan-agent.md)
**Type:** refactor

## What shipped

- `documenting-plans`, `markdown-to-html`, `plan-status`, and `deep-grill` skills, the matching commands, and the `plan-documenter` agent were carried into `plan-agent` (_Why:_ no plan-agent counterpart existed; `deep-grill` was kept for its node-by-node decision walk).
- `plan-interview:` namespaces and paths in the copied files were rewritten to `plan-agent:`.
- The bulk mode of `update-plan-status` was folded into `plan-status`, and the standalone command was deleted.
- The ExitPlanMode nudge hook was merged into plan-agent's `hooks.json`.
- `plan-interview` was de-registered, plan-agent went to 4.0.0, and `kit/plugins/plan-interview/` was deleted (recoverable from git history).
- A Removed Plugins record, `CLAUDE.md`, `.claude/settings.json`, three test files, the README, and the CHANGELOG were updated. `plan-interview`, `plan-to-html`, `plan-hygiene`, and `review-rename-plans` were dropped rather than ported.

> See [CHANGELOG 4.0.0](../kit/plugins/plan-agent/CHANGELOG.md#400--merge-plan-interview-into-plan-agent-2026-07-17) for the
> authoritative feature list and migration map.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/documenting-plans/SKILL.md` | Skill instructions (carried over) | Created |
| `kit/plugins/plan-agent/skills/markdown-to-html/SKILL.md` | Skill instructions (carried over) | Created |
| `kit/plugins/plan-agent/skills/plan-status/SKILL.md` | Skill instructions, with bulk flag | Created |
| `kit/plugins/plan-agent/skills/deep-grill/SKILL.md` | Skill instructions (carried over) | Created |
| `kit/plugins/plan-agent/commands/{documenting-plans,markdown-to-html,plan-status,plan-maintenance,deep-grill}.md` | Command wrappers | Created |
| `kit/plugins/plan-agent/agents/plan-documenter.md` | Subagent | Created |
| `kit/plugins/plan-agent/commands/update-plan-status.md` | Standalone bulk-status command | Missing (deleted by design, step 3) |
| `kit/plugins/plan-agent/hooks.json` | Hook config with the ExitPlanMode matcher | Modified |
| `kit/plugins/plan-interview/` | Absorbed plugin | Deleted |
| `kit/plugins/plan-agent/{README.md,CHANGELOG.md}`, `.claude-plugin/marketplace.json` | Docs and registry | Modified |
| `tests/publish/smoke-clean-dist.sh`, `tests/publish/test-dist-transforms.mjs`, `tests/plugins/test-save-pdf.sh`, `tests/plugins/test-command-delegation.sh` | Tests that referenced the roster or moved paths | Modified |

## How it works

The carried-over components were copied into `kit/plugins/plan-agent/` and their `plan-interview:` references rewritten, so invocations resolve as `/plan-agent:<name>`. The plan's Finalization notes record that `tests/plugins/test-command-delegation.sh` also referenced the moved paths and that live cross-references in `kit/plugins/README.md`, `product-plans`, and `social-media-tools` (`write-guide`) were repointed. None of those were in the plan's file list.

`plan-status` now carries the bulk flag in place of the separate `update-plan-status` command. In `kit/plugins/plan-agent/hooks.json` an `ExitPlanMode` matcher holds the nudge, reworded to point at plan-agent's built-in interview.

The registry changes are visible in the tree. `kit/plugins/plan-interview/` is gone, and the Removed Plugins table in `.claude/rules/removed-plugins.md` records the 2026-07-17 merge. The plan named `.claude/rules/marketplace.md` for that row, and the table now lives in `removed-plugins.md`.

`test-dist-transforms.mjs` had asserted a plan-interview-only `marketplace add` line. It was repointed to the `/plugin install <name>@agentics-kit` line instead of being dropped.

Since then plan-agent has moved well past 4.0.0 (the plan-agent skill list now also includes `build`, `design`, `review-plan`, and more). Only the merge itself is described here.

## How to use it

```
/plan-agent:documenting-plans [plan-file-path]
/plan-agent:markdown-to-html
/plan-agent:plan-status
/plan-agent:plan-maintenance
/plan-agent:deep-grill
```

Users of the old plugin should uninstall `plan-interview` and use `plan-agent` 4.0.0 or later. The CHANGELOG entry has the command mapping.

## Commit history

The repository history available here is shallow, so the merge commit itself is not visible.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [merge-plan-interview-into-plan-agent.md](plans/merge-plan-interview-into-plan-agent.md)
- Related docs: [docs/proposals/merge-plan-interview-into-plan-agent.md](proposals/merge-plan-interview-into-plan-agent.md) (cited by the plan)
- Changelog: [plan-agent 4.0.0](../kit/plugins/plan-agent/CHANGELOG.md#400--merge-plan-interview-into-plan-agent-2026-07-17)
