# Add Plan Backlog Fleet Skill

> Adds the `build-fleet` dispatch skill to plan-agent, enabling a single command to fan out all pending plans to fleet agents for parallel execution.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-plan-backlog-fleet-skill.md](plans/add-plan-backlog-fleet-skill.md)
**Type:** feature

## What shipped

- Added `plan-agent/skills/build-fleet/SKILL.md` — the dispatch skill that reads the plans directory, selects pending plans, and launches one fleet agent per plan.
- Updated `marketplace.json` to bump plan-agent to 9.3.0.
- Updated `CHANGELOG.md` and `README.md` with the new skill entry.
- Updated root `README.md` with a reference to `build-fleet`.
- Added `tests/plugins/test-build-fleet.sh` integration test.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-fleet/SKILL.md` | Dispatch skill instructions | Created |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.3.0 release entry | Modified |
| `kit/plugins/plan-agent/README.md` | Documents build-fleet | Modified |
| `README.md` | Root reference | Modified |
| `.claude-plugin/marketplace.json` | Version bump to plan-agent 9.3.0 | Modified |
| `tests/plugins/test-build-fleet.sh` | Integration test | Created |

## How it works

`build-fleet` reads the configured plans directory (defaulting to `docs/plans/`), filters for plans with `status: in-progress` or `status: pending`, and builds a dispatch manifest — one entry per plan. It then calls `parallel()` over the manifest, launching one `agent()` per plan with the plan file as the sole argument.

Each fleet agent receives the plan-agent context and runs `build` against its assigned plan file independently. The orchestrating session collects results and surfaces a summary table showing which plans completed, which failed, and which are still running.

This complements the lane orchestration feature (which parallelises within a single plan) by parallelising across the entire plan backlog.

## How to use it

```
/plan-agent:build-fleet               # dispatch all pending plans
/plan-agent:build-fleet docs/plans/   # explicit plans directory
```

Requires at least two pending plans to be useful; works best with a fleet-enabled Claude Code session.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-plan-backlog-fleet-skill.md](plans/add-plan-backlog-fleet-skill.md)
