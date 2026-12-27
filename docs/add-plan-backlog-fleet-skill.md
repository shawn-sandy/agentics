# A plan-backlog fleet skill for plan-agent

> Add `plan-agent:build-fleet`, a dispatch-only skill that fans `build` out across a plan backlog — one worktree subagent per `status: todo` plan.

<!-- generated:start -->

**Status:** Shipped 2026-08-14 **Plan:** [add-plan-backlog-fleet-skill.md](plans/add-plan-backlog-fleet-skill.md)
**Type:** feature

## What shipped

- A new `build-fleet` skill that collects `todo` plans and issues one background `Agent` call per selected plan, each with `isolation: "worktree"`, whose prompt chains `plan-agent:build` into `git-agent:ship-autonomous` (delegating by name and restating nothing, so it cannot drift from the solo path).
- Blast-radius guards in the Guardrails section: a confirmation naming how many PRs will open, `--max` defaulting to 3, `status: completed` plans excluded even if named, a dirty-tree stop, and a headless run that cancels rather than defaulting (N agents opening N PRs on a shared remote is outward-facing and not undoable).
- The fleet stops at green PRs; merging is routed to `/git-agent:merge` and the skill contains no `gh pr merge` (a background agent cannot answer `ship-autonomous`'s merge gate, and auto-merging siblings has no cheap undo).
- A real plan picker: one `multiSelect` question over the newest four candidates, stating how many were suppressed; the ticked boxes double as the PR-count confirmation, and an explicit plan list skips the picker.
- Base-branch resolution at runtime via `git symbolic-ref --short refs/remotes/origin/HEAD`, carried into every agent prompt, asking rather than guessing when it is unset (driving the skill against a `master`-only fixture showed a hardcoded `origin/main` would have killed every agent).
- Registration and tests: version bump, CHANGELOG entry, README rows, and the structural smoke test `tests/plugins/test-build-fleet.sh`.

> See [CHANGELOG 9.3.0](../kit/plugins/plan-agent/CHANGELOG.md) (heading "9.3.0 — build-fleet: ship a plan backlog in parallel") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-fleet/SKILL.md` | Dispatcher skill instructions | Created |
| `tests/plugins/test-build-fleet.sh` | Structural smoke test | Created |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (9.3.0 entry) | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin docs (feature row and component section) | Modified |
| `README.md` | Generated Plugin Reference Table (lists `build-fleet`) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (version bump 9.2.0 → 9.3.0 planned; the current value has moved on since) | Modified |

## How it works

`kit/plugins/plan-agent/skills/build-fleet/SKILL.md` is a dispatcher only. Step 1 resolves the base branch with `git symbolic-ref --short refs/remotes/origin/HEAD` and gathers `todo` candidates (discovery is deliberately `todo`-only), reusing `build`'s plans-directory resolution by reference.

Step 2 is the picker: a single `multiSelect` `AskUserQuestion` over the newest four candidates with a suppressed count. A selection larger than `--max` trims to the newest `--max` and says what it dropped. The Guardrails section carries the five blast-radius guards.

Step 3 dispatches each plan as an `Agent` call with `isolation: "worktree"` and `run_in_background: true`. The agent prompt tells it to run `plan-agent:build` with `--sequential` and then `git-agent:ship-autonomous`, follow both skills' own gates, stop at a green PR, and report plan name, branch, PR URL, and any gate it could not clear. `--sequential` is mandatory so a laned plan does not nest worktrees inside worktrees; the skill defers nested dispatch.

The Merging section stops the fleet at green PRs and points to `/git-agent:merge`, noting that the repo's merge drivers (for `marketplace.json` and gallery `index.html`) already resolve the conflicts sibling PRs produce. The `--sequential` requirement is a later addition to the plan's shape (the plan itself predates plan lanes).

## How to use it

Activation text (from the `description` field): "Ships a backlog of plans in parallel, one isolated worktree agent per plan. Each agent builds its plan, opens a PR, and watches CI. Use when asked to implement a plan backlog in parallel."

`argument-hint`: `[<plan.md> ...] [--dir <path>] [--max N]`

```text
/plan-agent:build-fleet                                  # every todo plan, max 3
/plan-agent:build-fleet --max 5
/plan-agent:build-fleet docs/plans/add-foo.md docs/plans/add-bar.md
/plan-agent:build-fleet --dir tmp/plans
```

## Commit history

The repository's available history begins on 2026-08-30, after this plan shipped (2026-08-14), so the plan's window returned no commits. The rows below are the only commits touching the plan, the skill, and its test; neither is the original implementing commit.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-plan-backlog-fleet-skill.md](plans/add-plan-backlog-fleet-skill.md)
- Related docs: none found
- Changelog: [plan-agent CHANGELOG 9.3.0](../kit/plugins/plan-agent/CHANGELOG.md)
