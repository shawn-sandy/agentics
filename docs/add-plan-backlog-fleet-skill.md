# A plan-backlog fleet skill for plan-agent

> Adds `plan-agent:build-fleet`, a dispatch-only skill that fans `build` out across a plan backlog — one worktree subagent per `todo` plan, each shipping to a green PR.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-plan-backlog-fleet-skill.md](plans/add-plan-backlog-fleet-skill.md) **Type:** feature

## What shipped

- Added `build-fleet`, a dispatcher that issues one `Agent` call per plan with `isolation: "worktree"` and `run_in_background: true`, chaining `plan-agent:build` into `git-agent:ship-autonomous` (restating no gate logic, so it cannot drift).
- Added blast-radius guards: mandatory confirmation naming the PR count, `--max` defaulting to 3, completed plans excluded, dirty-tree stop, and headless runs that cancel.
- Ended the fleet at green PRs and routed merging to `/git-agent:merge`.
- Replaced the vague subset prompt with a `multiSelect` picker over the newest four candidates.
- Resolved the base branch from `origin/HEAD` instead of assuming `origin/main`.
- Registered the skill (version bump, CHANGELOG, README row, regenerated root table) and added `tests/plugins/test-build-fleet.sh`.

> See [CHANGELOG plan-agent v9.3.0](../kit/plugins/plan-agent/CHANGELOG.md#930--build-fleet-ship-a-plan-backlog-in-parallel-2026-08-14) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-fleet/SKILL.md` | the dispatcher | Created |
| `.claude-plugin/marketplace.json` | plan-agent 9.2.0 to 9.3.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.3.0 entry | Modified |
| `kit/plugins/plan-agent/README.md` | Features table row and component section | Modified |
| `README.md` | regenerated Plugin Reference Table | Modified |
| `tests/plugins/test-build-fleet.sh` | structural smoke test | Created |

## How it works

The skill file `kit/plugins/plan-agent/skills/build-fleet/SKILL.md` is organised as Overview, Guardrails, Step 0 (exit plan mode), Step 1 (collect candidates, reusing `build`'s plans-directory resolution and resolving the base branch), Step 2 (pick the fleet, mandatory), Step 3 (dispatch), Step 4 (report) and a Merging section.

Dispatch is deliberately thin: each background worktree agent is told to run `plan-agent:build` and then `git-agent:ship-autonomous`, so every gate, verification and autofix stays in those skills. Merging is out of scope because a background agent cannot answer `ship-autonomous`'s merge gate; the Merging section sends the user to `/git-agent:merge`, noting the repo's two merge drivers resolve the conflicts sibling PRs produce.

Steps 6 and 7 of the plan were added after driving the skill against a fixture (picker and `origin/HEAD` resolution); both are present in the shipped file. `tests/plugins/test-build-fleet.sh` checks the frontmatter contract, `allowed-tools`, the guards and README/CHANGELOG registration.

## How to use it

Frontmatter description: "Ships a backlog of plans in parallel, one isolated worktree agent per plan. Each agent builds its plan, opens a PR, and watches CI. Use when asked to implement a plan backlog in parallel."

Argument hint: `[<plan.md> ...] [--dir <path>] [--max N]`

```
/plan-agent:build-fleet                       # pick from the newest todo plans
/plan-agent:build-fleet a.md b.md --max 2
/plan-agent:build-fleet --dir docs/plans
```

## Commit history

Commits touching the plan file and the shipped source paths (shared files such as `marketplace.json`, READMEs and CHANGELOGs excluded because every release touches them).

| SHA | Date | Subject |
| --- | ---- | ------- |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-plan-backlog-fleet-skill.md](plans/add-plan-backlog-fleet-skill.md)
- Related docs: None found.
- Changelog: [CHANGELOG plan-agent v9.3.0](../kit/plugins/plan-agent/CHANGELOG.md#930--build-fleet-ship-a-plan-backlog-in-parallel-2026-08-14)
