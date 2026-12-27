# Ship the Workflow-engine escalation as the lane pilot

> Adds `implement-workflow.mjs` — a Workflow script for plan-agent's `build` skill — wired behind `workflow: always`, `--workflow`, or six or more lanes, with the pilot's wall-clock and token numbers in the 9.17.0 changelog.

<!-- generated:start -->

**Status:** Shipped 2026-09-09 **Plan:** [add-workflow-engine-escalation.md](plans/add-workflow-engine-escalation.md)
**Type:** feature

## What shipped

- Added `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs`: a Workflow script that runs one worktree-isolated Sonnet worker per lane, with `after:` edges expressed as promise-ordered pipeline stages. The script skips any lane named `lead`, returns `{ reports, mergeOrder }`, and uses no git.
- Appended a `## Workflow engine (escalation)` section to `references/dispatch-lanes.md` documenting the selection gate (`workflow: always`, `--workflow`, or 6+ lanes), the probe-not-assert availability check, the inline-script invocation, and the fallback message when the Workflow tool is absent.
- Updated `kit/plugins/plan-agent/skills/build/SKILL.md` to add `[--workflow]` to the argument hint and extend the "2 or more lanes" bullet to reference the escalation section. Word count kept under the 600-word test limit.
- Added `--workflow` to `references/invocation.md`'s Rule 0 strip list and documented it alongside `--sequential`, noting `--workflow` is ignored below 2 lanes and that combining both flags is an error.
- Added `tests/implement-workflow.test.mjs` mirroring `tests/review-plan-workflow.test.mjs` in structure, asserting on the script's parse, `meta` fields, `LANE_REPORT` schema, wave-ordering promise logic, `lead`-skip, `mergeOrder` return, selection gate documentation, and absence of `Date.now`/`Math.random`/`require`.
- Bumped plan-agent to 9.17.0 in `.claude-plugin/marketplace.json` and ran docs-sync to update `README.md`, `docs/guides/how-to/plan-agent.md`, and the root `CHANGELOG.md`.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs` | Workflow script — lane worker orchestration | Created |
| `tests/implement-workflow.test.mjs` | Test suite — parse, schema, wave ordering, selection gate | Created |
| `kit/plugins/plan-agent/skills/build/references/dispatch-lanes.md` | Reference — Workflow engine section | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Skill — `--workflow` flag, escalation pointer | Modified |
| `kit/plugins/plan-agent/skills/build/references/invocation.md` | Reference — `--workflow` flag documentation | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 9.17.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.17.0 entry with pilot numbers | Modified |
| `README.md` | Generated Plugin Reference Table (docs-sync) | Modified |
| `docs/guides/how-to/plan-agent.md` | Build entry — `--workflow` flag | Modified |
| `CHANGELOG.md` | Root changelog — 9.14.0–9.17.0 bullets | Modified |

## How it works

Phase 3 of `add-lane-orchestration.md` made `build` a lane dispatcher using the `Agent` tool. The Workflow escalation handles plans with 6 or more lanes or an explicit `workflow: always` flag, where the wall-clock gain from true parallelism outweighs the Workflow tool's setup cost.

`implement-workflow.mjs` is passed inline as the Workflow tool's `script` input — never by path, since `node --check` rejects the hybrid module-plus-top-level-return syntax. The script maps `after:` edges to promise chains: each lane's promise awaits its dependencies' promises before calling `agent()`, so a lane starts the moment its dependencies finish, and a dead worker resolves to null rather than rejecting the run.

The selection gate is probed at runtime, not version-asserted, exactly as `review-plan` Step 3 does. When the Workflow tool is absent, the skill prints a specific message and stops; the user can re-run with `--sequential` or `workflow: auto` to fall back to the Agent dispatcher.

This plan was itself built as three worker lanes plus `lead` — the `script`, `wiring`, and `tests` lanes owned disjoint files, `wiring` and `tests` both waited on `script`, and `lead` held the version bump and docs. The pilot's wall-clock and token numbers from that run were published in the 9.17.0 CHANGELOG entry.

## How to use it

```
/plan-agent:build --workflow          # force Workflow engine on a laned plan
/plan-agent:build --sequential        # force sequential (baseline)
```

A plan with `workflow: always` in its frontmatter always routes to the Workflow engine when the tool is available. `workflow: auto` (the default) uses Agent for under 6 lanes, Workflow for 6+.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `c3514b7` | 2026-09-09 | docs(plan-agent): publish the pilot's --sequential figures and complete the lane plan (9.17.1) (#629) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |

<!-- generated:end -->

## References

- Plan: [add-workflow-engine-escalation.md](plans/add-workflow-engine-escalation.md)
- Changelog: [kit/plugins/plan-agent/CHANGELOG.md](../kit/plugins/plan-agent/CHANGELOG.md) — 9.17.0 entry
