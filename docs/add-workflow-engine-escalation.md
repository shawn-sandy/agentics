# Ship the Workflow-engine escalation as the lane pilot

> Add `implement-workflow.mjs` — a Workflow script running one worktree-isolated worker per lane with promise-ordered pipeline stages — and wire its selection into `build` behind `workflow: always`, `--workflow`, or six or more lanes.

<!-- generated:start -->

**Status:** Shipped 2026-09-09 **Plan:** [add-workflow-engine-escalation.md](plans/add-workflow-engine-escalation.md)
**Type:** feature

## What shipped

- Added `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs` — a Workflow script with promise-ordered wave execution, `LANE_REPORT` schema, worktree isolation, and hard-stop on tool absence
- Added `tests/implement-workflow.test.mjs` asserting parse, schema, wave ordering, selection gate, and hard-stop message
- Extended `dispatch-lanes.md` with the `## Workflow engine (escalation)` section documenting selection rules and inline invocation
- Updated `build/SKILL.md` with `[--workflow]` in the argument hint and the selection clause under 600 words
- Updated `invocation.md` with `--workflow` in the Rule 0 strip list and a flag bullet beside `--sequential`
- Bumped plan-agent to 9.17.0 with the pilot's measured dispatch-versus-sequential figures in CHANGELOG; ran `docs-sync` for README.md, `docs/guides/how-to/plan-agent.md`, and root CHANGELOG.md

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs` | Workflow-engine script | Created |
| `tests/implement-workflow.test.mjs` | Parse, schema, wave ordering, selection gate, hard-stop assertions | Created |
| `kit/plugins/plan-agent/skills/build/references/dispatch-lanes.md` | Workflow engine escalation section | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Selection clause and `--workflow` in argument hint | Modified |
| `kit/plugins/plan-agent/skills/build/references/invocation.md` | `--workflow` flag documentation | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 9.17.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.17.0 entry with pilot numbers | Modified |
| `README.md` | Regenerated Plugin Reference Table | Modified |
| `docs/guides/how-to/plan-agent.md` | Build entry command and flags | Modified |
| `CHANGELOG.md` | Root Unreleased bullets | Modified |

## How it works

Phase 3 of `add-lane-orchestration.md` made `build` a lane dispatcher using the `Agent` tool. This plan ships the Workflow-engine escalation for larger plans, mirroring the shape already proven by `review-plan/references/review-workflow.mjs`. The plan was itself authored with `### Lane:` headings and built with the new dispatcher — the `script`, `wiring`, and `tests` lanes owning disjoint files, `wiring` and `tests` both waiting on `script`, and `lead` holding the version bump and docs.

`implement-workflow.mjs` is a hybrid module: `export const meta` is a pure literal, the body is implicitly async (uses `await`), and the top-level `return` makes it a Workflow script body passed inline as the `script` input rather than executed by path. Wave ordering is a `Map` from lane name to a `Promise` — each lane's promise first awaits the promises of every lane its `after:` names, then calls `agent()` with `isolation: 'worktree'` and `schema: LANE_REPORT`. A dead worker resolves to `null` instead of rejecting the run.

The `LANE_REPORT` schema requires `lane`, `branch`, `steps_done`, `verify`, `files_changed`, and `blocked`, giving each worker a typed return contract. The script skips any lane named `lead` (the lead runs the script, never a worker), returns `{ reports, mergeOrder }` where `mergeOrder` is the worker lanes topologically sorted by `after:`, and never runs git itself — the lead merges in `mergeOrder` using the same section-6 audit the `Agent` path uses.

The selection gate is probed at runtime (`ToolSearch` for the `Workflow` tool), never version-asserted, mirroring `review-plan` Step 3's pattern. When the tool is absent, the skill prints the exact hard-stop message: `This laned build asked for the Workflow engine, which is not available in this session; re-run without --workflow (or with workflow: auto) to use the Agent dispatcher.` Fewer than 2 lanes always runs sequentially regardless of flags or frontmatter.

`tests/implement-workflow.test.mjs` reuses the `check()` helper and `AsyncFunction parsesAsWorkflowBody()` trick from `tests/review-plan-workflow.test.mjs` verbatim, asserting parse, schema shape, wave-ordering derivation from `after:` edges, the selection gate documentation, and the absence of `Date.now`/`Math.random`/`require()`.

## How to use it

```text
/plan-agent:build docs/plans/<slug>.md --workflow
```

Or set `workflow: always` in plan frontmatter. The Workflow engine is selected automatically on plans with 6 or more lanes. Use `--sequential` to force Agent-tool dispatch regardless of lane count.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `c3514b7` | 2026-09-09 | docs(plan-agent): publish the pilot's --sequential figures and complete the lane plan (9.17.1) (#629) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |

<!-- generated:end -->

## References

- Plan: [add-workflow-engine-escalation.md](plans/add-workflow-engine-escalation.md)
