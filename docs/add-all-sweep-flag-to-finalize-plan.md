# Add --all Sweep Flag to finalize-plan

> Adds an `--all` flag to `finalize-plan` that sweeps every in-progress plan in a directory to completion in one command.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-all-sweep-flag-to-finalize-plan.md](plans/add-all-sweep-flag-to-finalize-plan.md)
**Type:** feature

## What shipped

- Added `--all` flag to `finalize-plan` skill that processes all in-progress `.md` plan files in the target directory sequentially.
- Updated `finalize-plan/SKILL.md` with flag parsing logic and directory sweep loop.
- Bumped plan-agent to 2.13.0 and updated `marketplace.json` and `README.md` accordingly.
- Added `tests/plugins/test-finalize-all-flag.sh` integration test covering the sweep behavior.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Skill instructions — adds `--all` flag handling | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin readme — documents new flag | Modified |
| `.claude-plugin/marketplace.json` | Version bump to plan-agent 2.13.0 | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | Integration test for `--all` sweep | Created |

## How it works

`finalize-plan` previously accepted a single plan file path. The `--all` flag extends the entry point to accept a directory argument; when present, the skill globs all `*.md` files in that directory, filters to those with an in-progress `status`, and calls the finalization loop for each in turn.

The plan's objective was to avoid having to call `finalize-plan` once per file when wrapping up a sprint. The `--all` sweep maintains the same per-file idempotency guarantee — files already marked `completed` are skipped — so it is safe to run repeatedly.

The test script verifies both the single-file path (unchanged) and the new directory sweep against a fixture directory seeded with several stub plan files.

## How to use it

```
/plan-agent:finalize-plan docs/plans/           # sweep all in-progress plans
/plan-agent:finalize-plan docs/plans/my-plan.md # single-file (unchanged)
```

Pass a directory to sweep all in-progress plans it contains. Pass a file path for the original single-plan behavior.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-all-sweep-flag-to-finalize-plan.md](plans/add-all-sweep-flag-to-finalize-plan.md)
