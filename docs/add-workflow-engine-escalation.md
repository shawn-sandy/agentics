# Ship the Workflow-engine escalation as the lane pilot

> Add `implement-workflow.mjs`, a Workflow script that runs one worktree-isolated worker per lane, and wire its selection into `build`.

<!-- generated:start -->

**Status:** Shipped 2026-09-09 **Plan:** [add-workflow-engine-escalation.md](plans/add-workflow-engine-escalation.md)
**Type:** feature

## What shipped

- `implement-workflow.mjs`, a Workflow script that runs one `agent()` per non-`lead` lane with `isolation: 'worktree'` and a `LANE_REPORT` schema, ordering lanes by `after:` edges as promise-ordered stages (a lane starts the moment its dependencies finish, and a dead worker resolves to null instead of rejecting the run).
- Selection wired into `build`: the Workflow engine is used only on a spec with 2 or more lanes, and only for `workflow: always`, the new `--workflow` flag, or 6+ lanes; it is probed for availability, never version-asserted, and hard-stops with a named message if absent.
- A `## Workflow engine (escalation)` section in `dispatch-lanes.md` and the `--workflow` flag in `invocation.md` and `SKILL.md`'s argument hint (the core stays a pointer under its 600-word ceiling).
- `tests/implement-workflow.test.mjs`, a static suite pinning the parse, schema, wave ordering, selection gate, and lead-skip.
- plan-agent 9.17.0 with the pilot's measured dispatch-versus-`--sequential` figures, plus quick-doc updates. The plan was the first laned plan in the repo, with `script`, `wiring`, `tests`, and `lead` lanes, so building it was the pilot run.
- The script never runs git: it returns `reports` and a topological `mergeOrder`, so one merge procedure serves both engines.

> See [CHANGELOG 9.17.0](../kit/plugins/plan-agent/CHANGELOG.md#9170--the-workflow-engine-escalation-ships-as-the-first-laned-plan-2026-09-09) for the authoritative feature list and the pilot numbers.

## Files changed

| Path                                                                          | Role                                       | Status   |
| ----------------------------------------------------------------------------- | ------------------------------------------ | -------- |
| `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs`       | Workflow-engine script                     | Created  |
| `tests/implement-workflow.test.mjs`                                           | Static suite for the script                | Created  |
| `kit/plugins/plan-agent/skills/build/references/dispatch-lanes.md`            | Workflow engine (escalation) section       | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md`                                | Selection clause and `[--workflow]` hint   | Modified |
| `kit/plugins/plan-agent/skills/build/references/invocation.md`                | `--workflow` flag                          | Modified |
| `.claude-plugin/marketplace.json`                                             | plan-agent 9.17.0 (since superseded)       | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md`                                         | 9.17.0 entry with pilot numbers            | Modified |
| `README.md`                                                                   | Regenerated Plugin Reference Table         | Modified |
| `docs/guides/how-to/plan-agent.md`                                            | Build entry's command and flags            | Modified |
| `CHANGELOG.md`                                                                | Root Unreleased bullets                    | Modified |

## How it works

`implement-workflow.mjs` mirrors `review-plan`'s `review-workflow.mjs`: an `export const meta` literal, a `const LANE_REPORT` JSON schema, and a body that reads `args.planPath`, `args.planBranch`, `args.workerModel`, and `args.lanes`. It builds a `Map` of lane-name to promise; each lane awaits the promises named in its `after:` and then calls `agent()` with `isolation: 'worktree'`. When all settle it logs a count and returns `{ reports, mergeOrder }`.

In `dispatch-lanes.md`, the new section tells the lead to probe for the `Workflow` tool, read the script, pass it inline as the tool's `script` input (never by path), then merge each lane in `mergeOrder` with the same section-6 audit the Agent path uses, and finally run `lead` and the gates. `SKILL.md` Step 2 gains one clause on the selectors, and `invocation.md` documents `--workflow` as a valueless flag beside `--sequential`.

`tests/implement-workflow.test.mjs` parses the script the way `tests/review-plan-workflow.test.mjs` parses its target (a hybrid body that `node --check` rejects) and asserts the contract. No divergence from the plan was found in the files inspected.

## How to use it

```text
/plan-agent:build docs/plans/<laned-plan>.md --workflow
```

`argument-hint`: `[<plan.md|plan.html>] [<objective>] [--type feature|fix|refactor|docs|chore] [--dir <path>] [--sequential] [--workflow] [--max <n>] [--worker-model <alias>]`. Passing `--sequential` and `--workflow` together is an error. Verify with `node tests/implement-workflow.test.mjs`.

## Commit history

| SHA       | Date       | Subject                                                                                            |
| --------- | ---------- | -------------------------------------------------------------------------------------------------- |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668)         |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658)                      |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651)                               |
| `c3514b7` | 2026-09-09 | docs(plan-agent): publish the pilot's --sequential figures and complete the lane plan (9.17.1) (#629) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

History is limited to the plan file and the script, test, and build reference files; shared files (README, CHANGELOGs, marketplace) are omitted as noise.

<!-- generated:end -->

## References

- Plan: [add-workflow-engine-escalation.md](plans/add-workflow-engine-escalation.md)
- Related docs: [add-lane-orchestration.md](plans/add-lane-orchestration.md)
- Changelog: [plan-agent 9.17.0](../kit/plugins/plan-agent/CHANGELOG.md#9170--the-workflow-engine-escalation-ships-as-the-first-laned-plan-2026-09-09)
