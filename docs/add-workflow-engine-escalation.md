# Ship the Workflow-engine escalation as the lane pilot

> Add `implement-workflow.mjs`, a Workflow script that runs one worktree-isolated worker per lane, and wire its selection into `build`.

<!-- generated:start -->

**Status:** Shipped 2026-09-09 **Plan:** [add-workflow-engine-escalation.md](plans/add-workflow-engine-escalation.md)
**Type:** feature

## What shipped

- `implement-workflow.mjs`, a Workflow script (`meta.name` `plan-implement-lanes`, phases `Implement` and `Report`). It runs one `agent()` per non-`lead` lane, with each lane awaiting the promises of the lanes its `after:` names, so a lane starts as soon as its dependencies finish. The plan chose this over a barrier because a dead worker then resolves to null instead of rejecting the run. The script never runs git. It returns the reports and a topological `mergeOrder`, so the Agent path and the Workflow path share one merge procedure.
- A `## Workflow engine (escalation)` section in `dispatch-lanes.md`. It is selected only on a spec with 2 or more lanes, and only by `workflow: always`, the `--workflow` flag, or 6 or more lanes. The tool is probed for availability, never version-asserted, with a hard stop and message if it is absent.
- `--workflow` in the `build` skill's argument hint, and in `references/invocation.md`.
- `tests/implement-workflow.test.mjs`, a static suite pinning the script's parse, schema, wave ordering, selection gate and hard stop.
- plan-agent 9.17.0, with the CHANGELOG entry. The plan states that the entry publishes the pilot's measured dispatch-versus-sequential figures. A later commit (`c3514b71`) records publishing the pilot's `--sequential` figures.
- The plan was also the repository's first plan authored with `### Lane:` headings (`script`, `wiring`, `tests`, `lead`), so building it served as the lane feature's pilot run.

> See [CHANGELOG 9.17.0](../kit/plugins/plan-agent/CHANGELOG.md) (2026-09-09) for the authoritative feature list and the pilot figures.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs` | Workflow-engine script | Created |
| `tests/implement-workflow.test.mjs` | Static suite for the script | Created |
| `kit/plugins/plan-agent/skills/build/references/dispatch-lanes.md` | Workflow engine section | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Selection clause and `--workflow` argument hint | Modified |
| `kit/plugins/plan-agent/skills/build/references/invocation.md` | `--workflow` flag | Modified |
| `.claude-plugin/marketplace.json` | Version 9.17.0 | Modified (not re-verified) |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.17.0 entry | Modified |
| `README.md` | Regenerated Plugin Reference Table | Modified (not re-verified) |
| `docs/guides/how-to/plan-agent.md` | Build entry's command and flags | Modified (not re-verified) |
| `CHANGELOG.md` | Root Unreleased bullets | Modified (not re-verified) |

The files marked "not re-verified" exist, but their specific edits were not inspected. Later commits (e.g. `43d18eec`, which removed model pins from skills) have since touched `build`, so current text can differ from the 9.17.0 state.

## How it works

The script mirrors `review-plan`'s `review-workflow.mjs`. It starts with a header comment and an `export const meta` literal, then reads `args.planPath`, `args.planBranch`, `args.workerModel` and `args.lanes`, throwing an error that names any missing key. Each lane's brief is fully substituted by the caller. The plan's constraints shaped the files: `build/SKILL.md` had to stay under 600 words (`test-progressive-disclosure.sh`), so the selection rule lives in `dispatch-lanes.md` and the core carries only a pointer clause. A Workflow script is a hybrid that `node --check` rejects, so the test parses it as a workflow body.

The `tests` lane depends only on `script`, not on `wiring`. The selection rule is stated in the script's own header comment, so the suite asserts it without waiting for the skill text and `wiring` and `tests` can run in the same wave.

The `lead` lane held the version bump, changelog and docs, and ran the merge gate.

## How to use it

`/plan-agent:build` selects the engine itself on a laned spec. Force it with the new flag:

```text
/plan-agent:build docs/plans/<plan>.md --workflow
```

`--workflow` is ignored below 2 lanes, and `--sequential` together with `--workflow` is an error naming both (per the plan). Argument hint (from `SKILL.md`): `[<plan.md|plan.html>] [<objective>] [--type ...] [--dir <path>] [--sequential] [--workflow] [--max <n>] [--worker-model <alias>]`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `c3514b71` | 2026-09-09 | docs(plan-agent): publish the pilot's --sequential figures and complete the lane plan (9.17.1) (#629) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-workflow-engine-escalation.md](plans/add-workflow-engine-escalation.md)
- Related plan: `docs/plans/add-lane-orchestration.md` (named in the plan's Context as the lane dispatcher this builds on)
- Changelog: [plan-agent CHANGELOG 9.17.0](../kit/plugins/plan-agent/CHANGELOG.md)
