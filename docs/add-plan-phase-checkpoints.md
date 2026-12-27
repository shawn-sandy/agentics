# Add Plan Phase Checkpoints

> Adds `### Phase:` grouping and a Decisions ledger to implementation plans, enabling structured multi-phase tracking with explicit decision records.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-plan-phase-checkpoints.md](plans/add-plan-phase-checkpoints.md)
**Type:** feature

## What shipped

- Updated `plan-spec.mjs` to parse `### Phase:` headings within `## Steps`, grouping child steps into named phases with explicit ordering.
- Updated `build-plan-html.mjs` to render phases as collapsible sections in the plan HTML, with a progress indicator showing completed vs total steps per phase.
- Updated `plan-shell.mjs` to include phase metadata in the execution manifest.
- Updated `build/SKILL.md` and `finalize-plan/SKILL.md` to document the phase syntax and checkpoint semantics.
- Added `references/phase-checkpoints.md` — the authoritative reference for how phases are authored, rendered, and tracked.
- Updated guideline files to describe phase usage patterns.
- Added `tests/plugins/test-plan-phases.mjs` covering phase parsing, rendering, and checkpoint detection.
- Shipped as plan-agent 8.6.0 (also released to both scripts/ and plugin copies of the three mjs files).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/scripts/plan-spec.mjs` | Phase parsing | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Phase HTML rendering | Modified |
| `kit/plugins/plan-agent/scripts/plan-shell.mjs` | Phase manifest output | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Phase authoring guidance | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Phase checkpoint semantics | Modified |
| `kit/plugins/plan-agent/skills/build/references/phase-checkpoints.md` | Phase reference doc | Created |
| `tests/plugins/test-plan-phases.mjs` | Phase tests | Created |
| `.claude-plugin/marketplace.json` | Version bump to plan-agent 8.6.0 | Modified |

## How it works

A multi-phase plan groups its steps under `### Phase: <name>` headings. `plan-spec.mjs` treats these as first-class grouping nodes in the spec AST, sitting between the `## Steps` section and individual numbered steps. Each phase has an explicit sequence position and an independent completion state.

`build-plan-html.mjs` renders phases as collapsible `<details>` blocks in the HTML, each with a header showing the phase name and a `completed/total` badge. This allows long plans with many phases to be navigated without scrolling through every step.

`plan-shell.mjs` gains a `--checkpoint <phase-name>` flag that marks a phase complete in the plan frontmatter when all its steps are done. This integrates with `finalize-plan`, which now understands phases and updates the plan's status per-phase rather than all-or-nothing.

The Decisions ledger (a `## Decisions` section in the plan) records choices made during implementation. `build/SKILL.md` now prompts the model to add a Decisions entry whenever a step produces a non-obvious technical choice, keeping the rationale attached to the plan.

## How to use it

```markdown
## Steps

### Phase: design
1. Draft the data model
2. Review with team

### Phase: implementation
1. Write migrations
2. Add API endpoints
3. Update frontend
```

The phase header is optional — plans without phase headings continue to work exactly as before.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-plan-phase-checkpoints.md](plans/add-plan-phase-checkpoints.md)
