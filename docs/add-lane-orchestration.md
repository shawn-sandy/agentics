# Make the plan the dispatch contract

> Deliver the four phases of the orchestrate-plan-implementation proposal: lane parsing, lane authoring, a lane dispatcher in build, and a measured Workflow-engine pilot.

<!-- generated:start -->

**Status:** Shipped 2026-09-09 **Plan:** [add-lane-orchestration.md](plans/add-lane-orchestration.md)
**Type:** feature

## What shipped

- **Renderer (9.14.0):** `### Lane: <name> (owns: ...; after: ...)` headings are parsed into `sections.lanes`, re-emitted verbatim in the digest, and checked (a path may match at most one lane's `owns:`, nested `owns:` globs are rejected, every step belongs to a lane or `lead`). Laned specs render a chip per step, a Lanes panel and one copyable worker brief per lane. Lane-free specs keep the old file-count workflow gate and render unchanged.
- **Authoring (9.15.0):** `implementation-plan` gains a lane-split pass and a batched lane question in Align; the grammar is documented beside `### Phase:`; sizing guidance became a chain-versus-lanes case split; two reviewers check one-owner-per-file and lane independence.
- **Dispatch (9.16.0):** `build` Step 2 dispatches one worktree-isolated worker per lane, merging lane branches with `git merge --no-ff` in dependency order. Flags: `--sequential`, `--max` (default 3, cap 5), `--worker-model`. `build-fleet` passes `--sequential` to avoid nested worktrees.
- **Pilot (9.17.0, 9.17.1):** the Workflow-engine escalation `implement-workflow.mjs`, built as the first laned plan, with measured pilot figures (sequential comparison added in 9.17.1).
- Delivery changed from four PRs to one branch with four release commits, merged as PR #628, per the plan's decisions.

> See CHANGELOG entries 9.14.0 through 9.17.1 in [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Spec parser (lane grammar, digest) | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Renderer: `--check` lane rules, `--lanes` JSON | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Lane chips, Lanes panel, worker briefs | Modified |
| `tests/plan-lanes.test.mjs` | Parse, round-trip, check rules, byte-stability | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Lane-split pass, Align question | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | `### Lane:` grammar | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/right-sizing.md` | Chain-vs-lanes case split | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/planning-principles.md` | "A lane is a deliverable" | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | Two-lane example | Modified |
| `kit/plugins/plan-agent/skills/build/references/phase-checkpoints.md` | Case split | Modified |
| `kit/plugins/plan-agent/agents/plan-reviewer-completeness.md` | One-owner check | Modified |
| `kit/plugins/plan-agent/agents/plan-reviewer-risk.md` | Lane-independence check | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Dispatcher branch, `Agent` tool, flags | Modified |
| `kit/plugins/plan-agent/skills/build/references/dispatch-lanes.md` | Dispatch sequence, worker brief, failure handling | Created |
| `kit/plugins/plan-agent/commands/fix.md` | allowed-tools lockstep | Modified |
| `kit/plugins/plan-agent/commands/refactor.md` | allowed-tools lockstep | Modified |
| `kit/plugins/plan-agent/skills/build-fleet/SKILL.md` | Passes `--sequential` | Modified |
| `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs` | Workflow-engine escalation | Created |
| `tests/implement-workflow.test.mjs` | Wave ordering, report schema, selection gate | Created |
| `kit/plugins/plan-agent/CHANGELOG.md` | Four entries (plus 9.17.1) | Modified |
| `.claude-plugin/marketplace.json` | Four minor bumps | Modified |

## How it works

`plan-spec.mjs` is the single parser every consumer reads: lanes come back as `{ name, owns, after, firstStep, lastStep }` and the digest re-emits the headings verbatim. `build-plan-html.mjs` layers three ownership rules on `--check` and a `--lanes` JSON mode, and scopes the old four-files/two-directories workflow gate to lane-free specs; `plan-shell.mjs` renders the lane surfaces. Zero lanes means no lane markup, so existing plans are unaffected.

On the authoring side, `implementation-plan/SKILL.md` has the lane-split pass and the guideline files carry the grammar and sizing rules. Per the plan's decisions, lane splits are human-confirmed in Align and never re-split by build.

`build/SKILL.md` (with `Agent` in `allowed-tools`) takes the sequential path with fewer than 2 lanes, `workflow: never` or `--sequential`; otherwise it follows `references/dispatch-lanes.md`. Workers run on `<plan-branch>--<lane>`, never push, and never edit the spec; the lead audits each branch's `git diff --name-only` against `owns:` before merging. `workflow: always`, `--workflow` or 6+ lanes selects `implement-workflow.mjs`, a Workflow script with one worktree-isolated `agent()` per lane and a `LANE_REPORT` schema. Later commits (see history) touched these areas again.

## How to use it

```
/plan-agent:build <plan.md> [--sequential] [--max <n>] [--worker-model <alias>] [--workflow]
```

Author lanes in a plan with `### Lane: <name> (owns: <glob>[, ...][; after: <lane>[, ...]])` under `## Steps`; validate with the renderer's `--check`. A lane named `lead` runs last in the main session.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `c3514b7` | 2026-09-09 | docs(plan-agent): publish the pilot's --sequential figures and complete the lane plan (9.17.1) (#629) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `e6cc179` | 2026-09-09 | docs: add plan-agent lane orchestration proposal, plan, and design canvas (#627) |

<!-- generated:end -->

## References

- Plan: [add-lane-orchestration.md](plans/add-lane-orchestration.md)
- Related docs: [plan-agent how-to](guides/how-to/plan-agent.md), [proposal](prompts/proposal-orchestrate-plan-implementation.md)
- Changelog: [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md) (9.14.0–9.17.1)
