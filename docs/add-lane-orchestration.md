# Make the plan the dispatch contract

> Deliver the four phases of the orchestrate-plan-implementation proposal in roadmap order — lane parsing, lane authoring, a lane dispatcher in build, and a measured Workflow-engine pilot.

<!-- generated:start -->

**Status:** Shipped 2026-09-09 **Plan:** [add-lane-orchestration.md](plans/add-lane-orchestration.md)
**Type:** feature

## What shipped

Four phases, one minor release each (`plan-agent` 9.14.0–9.17.0):

- **Renderer (9.14.0):** a `### Lane: <name> (owns: <glob>[, ...][; after: <lane>[, ...]])` grouping under `## Steps`, parsed into `sections.lanes`; `--check` ownership rules; a `--lanes` JSON output; lane chips, a Lanes panel, and copyable worker briefs in the rendered plan; lane-free plans render as before. (Backward compatibility was a hard requirement.)
- **Authoring (9.15.0):** a lane-split pass in `implementation-plan`, the lane grammar in the section catalog, a SKELETON example, and reviewer paragraphs checking one-file-one-owner and lane independence. Right-sizing and phase-checkpoint guidance was rewritten as a chain-versus-lanes case split.
- **Dispatch (9.16.0):** `build` Step 2 branches on lane count and runs one worktree-isolated worker per lane via `references/dispatch-lanes.md`, with `--sequential`, `--max`, and `--worker-model` flags; `Agent` added to the allowed tools of `build`, `fix`, and `refactor` in lockstep; `build-fleet` passes `--sequential`. (Prevents nested worktrees and multiplied concurrency.)
- **Pilot (9.17.0):** `implement-workflow.mjs`, a Workflow-engine escalation, built as the first laned plan, with measured dispatch-vs-sequential numbers recorded in the CHANGELOG.

> See [CHANGELOG 9.14.0](../kit/plugins/plan-agent/CHANGELOG.md#9140--the-plan-spec-declares-lanes-parsed-checked-and-rendered-2026-09-09), [9.15.0](../kit/plugins/plan-agent/CHANGELOG.md#9150--implementation-plan-authors-lanes-and-the-guidance-stops-arguing-against-fan-out-2026-09-09), [9.16.0](../kit/plugins/plan-agent/CHANGELOG.md#9160--build-dispatches-one-worktree-worker-per-lane-2026-09-09), and [9.17.0](../kit/plugins/plan-agent/CHANGELOG.md#9170--the-workflow-engine-escalation-ships-as-the-first-laned-plan-2026-09-09) for the authoritative feature list and the measured pilot numbers.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Spec parser; lane headings | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | `--check` rules, `--lanes`, workflow gate | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Lane chips, Lanes panel, worker briefs | Modified |
| `tests/plan-lanes.test.mjs` | Renderer lane tests | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Lane-split pass, Align question | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | `### Lane:` grammar | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/right-sizing.md` | Chain-vs-lanes split | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/planning-principles.md` | "A lane is a deliverable" | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | Two-lane example | Modified |
| `kit/plugins/plan-agent/skills/build/references/phase-checkpoints.md` | Case split | Modified |
| `kit/plugins/plan-agent/agents/plan-reviewer-completeness.md` | Ownership check | Modified |
| `kit/plugins/plan-agent/agents/plan-reviewer-risk.md` | Independence check | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Dispatcher branch and flags | Modified |
| `kit/plugins/plan-agent/skills/build/references/dispatch-lanes.md` | Dispatch sequence | Created |
| `kit/plugins/plan-agent/commands/fix.md` | Allowed-tools lockstep | Modified |
| `kit/plugins/plan-agent/commands/refactor.md` | Allowed-tools lockstep | Modified |
| `kit/plugins/plan-agent/skills/build-fleet/SKILL.md` | Passes `--sequential` | Modified |
| `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs` | Workflow-engine escalation | Created |
| `tests/implement-workflow.test.mjs` | Wave ordering / report schema / selection tests | Created |
| `.claude-plugin/marketplace.json`, `kit/plugins/plan-agent/CHANGELOG.md` | Four version bumps and entries | Modified |

All 19 file paths named in the plan exist; none are missing or relocated.

## How it works

Phase 1 teaches `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` to recognise `### Lane:` headings (it contains six references to the grammar), and `kit/plugins/plan-agent/scripts/build-plan-html.mjs` to enforce ownership rules and emit lane data; `plan-shell.mjs` renders the surfaces. Lane-free specs keep today's behavior, guarded by `tests/plan-lanes.test.mjs`.

Phase 2 moves the knowledge into authoring: `implementation-plan/SKILL.md` gains the split pass and the guidelines files document the grammar, and the two reviewer agents audit the split.

Phase 3 makes `kit/plugins/plan-agent/skills/build/SKILL.md` a dispatcher. Its `argument-hint` now includes `[--sequential] [--workflow] [--max <n>] [--worker-model <alias>]`, and `allowed-tools` includes `Agent`. With two or more lanes it follows `references/dispatch-lanes.md`; fewer lanes, `workflow: never`, or `--sequential` takes the sequential path. `kit/plugins/plan-agent/skills/build-fleet/SKILL.md` dispatches `plan-agent:build` with `--sequential` and explains why it is not optional.

Phase 4 delivered `references/implement-workflow.mjs`. The plan's Completion Report states that steps 11 and 16 live-session checks were not run as written (the dispatch branch is evidenced by the pilot build; lane authoring by tests and greps), and that step 19's measurement used headless CLI JSON `usage` rather than an interactive `/usage` reading. The measured figures are in the 9.17.0 CHANGELOG entry and are not reproduced here.

## How to use it

Author lanes in a plan with the grammar from `guidelines/section-catalog.md`, then build:

```
/plan-agent:build docs/plans/my-laned-plan.md              # 2+ lanes dispatch workers
/plan-agent:build docs/plans/my-laned-plan.md --sequential # force the sequential path
/plan-agent:build docs/plans/my-laned-plan.md --max 3 --worker-model sonnet
```

(`--max` defaults to 3 with a cap of 5 per the plan; the flag list is from `build/SKILL.md`'s `argument-hint`.)

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `c3514b71` | 2026-09-09 | docs(plan-agent): publish the pilot's --sequential figures and complete the lane plan (9.17.1) (#629) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `e6cc1796` | 2026-09-09 | docs: add plan-agent lane orchestration proposal, plan, and design canvas (#627) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-lane-orchestration.md](plans/add-lane-orchestration.md)
- Related docs: [plan-agent how-to guide](guides/how-to/plan-agent.md)
- Changelog: plan-agent 9.14.0–9.17.0, linked above
