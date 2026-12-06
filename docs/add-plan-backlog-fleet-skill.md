# A plan-backlog fleet skill for plan-agent

> Add `plan-agent:build-fleet`, a dispatch-only skill that fans `build` out across a plan backlog — one worktree subagent per `status: todo` plan, each running `build` then `ship-autonomous` to a green PR.

<!-- generated:start -->

**Status:** Shipped 2026-08-14 **Plan:** [add-plan-backlog-fleet-skill](plans/add-plan-backlog-fleet-skill.md)
**Type:** feature

## What shipped

- Created `plan-agent:build-fleet` as a pure dispatcher: one `Agent` call per selected plan, each with `isolation: "worktree"` and `run_in_background: true`, chaining `plan-agent:build` into `git-agent:ship-autonomous`.
- Added a multi-select plan picker (up to four candidates, suppressed-count stated) replacing the original block-approval confirmation.
- Added five blast-radius guards: mandatory confirmation, `--max` defaulting to 3, `status: completed` plans excluded, dirty-tree stop, and headless cancellation.
- Resolved the base branch at runtime from `git symbolic-ref --short refs/remotes/origin/HEAD` so the skill works in `master` or `develop` repos.
- Stopped the fleet at green PRs — merging stays a human step routed to `/git-agent:merge`.
- Registered the skill in marketplace.json (plan-agent 9.3.0), CHANGELOG, README, and root Plugin Reference Table.
- Added `tests/plugins/test-build-fleet.sh` with 7 checks.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-fleet/SKILL.md` | Skill definition — dispatcher | Created |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin documentation | Modified |
| `README.md` | Root Plugin Reference Table | Modified |
| `tests/plugins/test-build-fleet.sh` | Smoke test suite | Created |

## How it works

The skill collects candidates by reusing `build`'s plans-directory resolution — specifically the same logic that finds `status: todo` specs — rather than reimplementing it. `status: completed` plans are excluded even when explicitly named, and the dirty-tree check fires before dispatch so uncommitted parent-tree work does not silently fail inside all subagents.

The plan picker presents up to four candidates in a `multiSelect` `AskUserQuestion`, stating how many were suppressed. The checked boxes are themselves the confirmation — no second "confirm the count" question follows, since asking someone to confirm a list they just enumerated by hand adds friction without safety value. An explicit plan list passed on the command line skips the picker entirely.

Each approved plan gets one `Agent` call with `isolation: "worktree"` (the harness creates the worktree and removes it when unchanged) and `run_in_background: true`. The agent prompt chains `plan-agent:build` into `git-agent:ship-autonomous`, which owns every gate: verification, commit, PR, CI subscription, bounded autofix, and review triage. The fleet skill restates none of those steps, so it cannot drift from them.

The skill contains no `gh pr merge` and no `git worktree add`. Merging is documented as a human step via `/git-agent:merge`. The repo's two merge drivers (`scripts/merge-marketplace.mjs` and `scripts/merge-plans-index.mjs`) already auto-resolve the conflicts sibling PRs produce, so concurrent fleet PRs can be merged without manual conflict resolution.

## How to use it

```text
# Pick from the backlog and fan out
/plan-agent:build-fleet

# Cap at five concurrent agents
/plan-agent:build-fleet --max 5

# Target specific plans
/plan-agent:build-fleet docs/plans/add-health-check.md docs/plans/fix-login.md
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-plan-backlog-fleet-skill](plans/add-plan-backlog-fleet-skill.md)
