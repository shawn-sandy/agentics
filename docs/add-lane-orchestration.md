# Make the plan the dispatch contract

> Delivers four phases of lane-based parallel plan execution: lane parsing in the renderer, lane authoring in implementation-plan, a lane dispatcher in build, and a measured Workflow-engine pilot (plan-agent 9.14.0–9.17.0).

<!-- generated:start -->

**Status:** Shipped 2026-09-09 **Plan:** [add-lane-orchestration](plans/add-lane-orchestration.md)
**Type:** feature

## What shipped

- Added `### Lane: <name> (owns: ...; after: ...)` grammar to the plan spec parser and HTML renderer
- Implemented `--check` ownership validation rules (overlap, nested globs, unknown after, cyclic dependencies, unlaned steps)
- Added `--lanes` JSON output flag for the dispatcher to consume without hand-parsing Markdown
- Added lane chips, Lanes panel, per-lane worker briefs, and `plan-lanes` meta tag to the rendered HTML
- Rewrote `implementation-plan` SKILL.md with a lane-split pass, five authoring rules, and Align confirmation
- Updated section catalog, skeleton example, right-sizing, and planning principles guidelines
- Shipped `dispatch-lanes.md` reference and `implement-workflow.mjs` Workflow-engine escalation
- Branched `build` Step 2 on lane count: 2+ lanes dispatches one worktree Agent per lane
- Passed `--sequential` through `build-fleet` to prevent nested worktree dispatch
- Measured pilot: dispatch 466,207 worker tokens / 651 s vs. sequential 12,423,454 tokens / 411 s for the same three lanes
- Bumped plan-agent through 9.14.0, 9.15.0, 9.16.0, 9.17.0 as four release commits in one PR (#628)

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Lane heading parser and digest round-trip | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | `--check` rules, `--lanes` flag, workflow gate | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Lane chips, Lanes panel, per-lane briefs, meta tag | Missing |
| `tests/plan-lanes.test.mjs` | Parse, round-trip, check rules, JSON shape, no-lanes byte-stability | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Lane-split pass, Align question, Step 8 wording | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Lane-count branch, dispatcher, flags, warning | Modified |
| `kit/plugins/plan-agent/skills/build/references/dispatch-lanes.md` | Dispatch sequence, worker brief, conflict handling | Created |
| `kit/plugins/plan-agent/skills/build/references/implement-workflow.mjs` | Workflow-engine escalation | Created |
| `tests/implement-workflow.test.mjs` | Wave ordering, LANE REPORT schema, selection gate | Created |
| `.claude-plugin/marketplace.json` | Four minor bumps (9.14.0–9.17.0) | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Four entries with Phase 4 pilot numbers | Modified |

## How it works

A plan spec is a list of steps with no ownership or dependency information — build runs every step in order, in one session. Lane orchestration adds a new grouping syntax that makes the plan itself the dispatch contract the build skill reads without re-deriving it.

The `### Lane: <name> (owns: <glob>[, ...][; after: <lane>[, ...]])` heading, placed inside `## Steps`, groups subsequent steps into a named lane. The spec parser (`plan-spec.mjs`) recognises the heading, extracts `owns`, `after`, and step boundaries into `sections.lanes`, and re-emits the headings verbatim in `buildDigest()` — preserving byte-identical round-trips for all pre-lane plans, proven by the no-lanes fixture test.

`build-plan-html.mjs` enforces ownership rules at authoring time under `--check`: each `## Files` path matches at most one lane's `owns:` glob (using Node 22's `matchesGlob`), no two lanes' globs nest, every `after:` names an existing lane and never `lead`, the `after:` graph is acyclic, and every step in a laned spec sits under a lane heading. An `owns:` glob matching no listed file warns without failing, since lanes may own paths created during implementation. `--lanes` prints every lane with its owns, after, and steps as JSON for the dispatcher to consume.

The HTML renderer adds three user-facing surfaces per lane: a text-labeled chip on each step card using the existing chip palette, a Lanes panel card between Files and Steps with real list semantics, and a "Copy worker brief — lane `<name>`" row in the More-ways drawer. A `plan-lanes` meta tag carries the JSON. Plans with no `### Lane:` headings render byte-for-byte identically to pre-9.14.0 output.

The build dispatcher (Step 2 of `build` SKILL.md) branches on lane count: fewer than 2 lanes, `workflow: never`, or `--sequential` takes the existing sequential path unchanged; 2+ lanes follows `references/dispatch-lanes.md`. The dispatcher commits the spec on the plan branch before forking, runs one worktree Agent per lane (Sonnet, `run_in_background: true`, up to `--max` concurrent, default 3), merges lane branches `--no-ff` in `after:` order, audits each merge against `owns:` globs, and runs the completion gates once on the merged tree. `build-fleet` passes `--sequential` so fleet agents never nest lane dispatch inside their own worktrees.

## How to use it

```bash
# Check a laned spec before authoring
plan-agent-render <spec> --check

# Print lanes as JSON
plan-agent-render <spec> --lanes

# Build with dispatch (auto on 2+ lanes)
/plan-agent:build

# Force sequential even on a laned spec
/plan-agent:build --sequential
```

Author lanes by adding `### Lane: <name> (owns: <glob>; after: <lane>)` groupings inside `## Steps`. The `implementation-plan` skill adds a lane-split pass to its Step 2 that follows five rules: disjoint path ownership, chain-within-lane, same-file steps stay together, shared files go to `lead`, and 2–5 lanes maximum.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `c3514b7` | 2026-09-09 | docs(plan-agent): publish the pilot's --sequential figures and complete the lane plan (9.17.1) (#629) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `e6cc179` | 2026-09-09 | docs: add plan-agent lane orchestration proposal, plan, and design canvas (#627) |

<!-- generated:end -->

## References

- Plan: [add-lane-orchestration](plans/add-lane-orchestration.md)
