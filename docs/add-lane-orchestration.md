# Add Lane Orchestration to Plan Agent

> Makes plans the dispatch contract by adding `### Lane:` groupings for parallel task execution, letting fleet agents consume a plan file directly as work assignment.

<!-- generated:start -->

**Status:** Shipped 2026-09-09  **Plan:** [add-lane-orchestration.md](plans/add-lane-orchestration.md)
**Type:** feature

## What shipped

- Added `### Lane:` section syntax to `plan-spec.mjs` — plan steps can now be grouped into named lanes, each representing an independently executable unit of work.
- Updated `build-plan-html.mjs` to render lanes as colour-coded columns in the plan HTML, with parallel-execution indicators between lanes.
- Updated `plan-shell.mjs` to emit a machine-readable dispatch manifest when a plan contains lanes, so orchestrators can assign lanes to fleet agents.
- Added `build/references/dispatch-lanes.md` — reference doc covering the lane authoring syntax and dispatch contract format.
- Added `build/references/implement-workflow.mjs` — reference workflow script that reads a plan's dispatch manifest and fans out lanes to `agent()` calls.
- Added tests: `tests/plan-lanes.test.mjs` (spec parsing and HTML rendering) and `tests/implement-workflow.test.mjs` (workflow dispatch contract).
- Updated guideline files (`plan-spec` authoring, `implementation-plan` SKILL.md) to document the lane syntax.
- Shipped as plan-agent 9.14.0 → 9.17.0 across PR #628; sequential-pilot figures documented in a follow-up (#629).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/scripts/plan-spec.mjs` | Plan spec parser — adds lane parsing | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | HTML renderer — lane columns | Modified |
| `kit/plugins/plan-agent/scripts/plan-shell.mjs` | Shell wrapper — dispatch manifest | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Build skill — lane authoring guidance | Modified |
| `kit/plugins/plan-agent/skills/build/references/dispatch-lanes.md` | Lane syntax and dispatch contract reference | Created |
| `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs` | Reference workflow for lane dispatch | Created |
| `tests/plugins/test-plan-lanes.test.mjs` | Lane spec and rendering tests | Created |
| `tests/plugins/test-implement-workflow.test.mjs` | Dispatch contract tests | Created |

## How it works

A plan with `### Lane: frontend` and `### Lane: backend` sections describes two streams of work that have no sequential dependency. `plan-spec.mjs` parses these headings and groups their child steps into named lane objects in the spec AST.

`build-plan-html.mjs` renders each lane as a visual column in the plan HTML, making the parallel structure visible to human readers. Steps within a lane remain ordered; lanes themselves are unordered with respect to each other.

`plan-shell.mjs` gains a `--dispatch` flag that emits a JSON manifest listing each lane name and its steps. The reference `implement-workflow.mjs` shows how an orchestrating session reads this manifest, calls `parallel()` over the lanes, and launches one `agent()` per lane — giving the plan file itself authority over how work is parallelised.

The rationale: plans already describe what to build and in what order. Making them machine-readable dispatch contracts removes a human coordination step and lets a build fleet consume a plan directly.

## How to use it

Author lanes in a plan's `## Steps` section:

```markdown
## Steps

### Lane: api
1. Add endpoint `/users/:id/settings`
2. Write integration test

### Lane: ui
1. Add settings panel component
2. Wire to new endpoint
```

Run with `--dispatch` to emit the manifest for fleet consumption, or use the reference `implement-workflow.mjs` as a starting point for a custom orchestration script.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `c3514b7` | 2026-09-09 | docs(plan-agent): publish the pilot's --sequential figures and complete the lane plan (9.17.1) (#629) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `e6cc179` | 2026-09-09 | docs: add plan-agent lane orchestration proposal, plan, and design canvas (#627) |

<!-- generated:end -->

## References

- Plan: [add-lane-orchestration.md](plans/add-lane-orchestration.md)
