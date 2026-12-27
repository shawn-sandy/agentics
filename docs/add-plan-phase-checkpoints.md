# Phase checkpoints and a Decisions ledger for plan specs

> Add an optional `### Phase: <name>` grouping over `## Steps` and an optional `## Decisions` section, and turn `build`'s resume behaviour into a checkpoint loop.

<!-- generated:start -->

**Status:** Shipped 2026-08-05 **Plan:** [add-plan-phase-checkpoints.md](plans/add-plan-phase-checkpoints.md)
**Type:** feature

## What shipped

- Phase grouping in the plan spec: `parseSpecMarkdown` splits Steps on `### Phase:` headings and returns `sections.phases` (`null` when absent), so a heading between steps no longer corrupts the previous step's `Verify:` text (the plan called this a latent hazard).
- `buildDigest` re-emits phases and Decisions, and `extractSections` reads both back from rendered HTML, so phases and Decisions survive the render-extract-render cycle (the format is bidirectional, so a grouping carried at fewer than four sites is silent data loss).
- The renderer groups step cards under `<div class="phase-group" data-phase="…"><h3>…</h3>` wrappers while keeping every `.step-card` in flat order (so progress counting still works and phases join the heading outline).
- A `## Decisions` section, parsed as a bullet list and rendered as a card after Context, so a resumed session sees choices already settled.
- `build` gained a phase checkpoint loop: implement one phase, verify, append to Decisions, then offer `Compact and continue`, `Stop here — resume later`, or `Continue without compacting`; `--continue` pushes through. Unphased specs behave as before.
- `finalize-plan` refuses to set `status: completed` while any phase still holds unmarked steps.
- Guidelines and tests updated (`section-catalog.md`, `right-sizing.md`, new `test-plan-phases.mjs`, extra cases in the renderer and extractor tests); plan-agent bumped to 8.6.0.

> See [CHANGELOG 8.6.0](../kit/plugins/plan-agent/CHANGELOG.md) (heading "8.6.0 — phase checkpoints and a Decisions ledger") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-spec.mjs` | Spec parser, digest emitter, DOM extractor | Modified |
| `scripts/build-plan-html.mjs` | Plan renderer entry | Modified |
| `scripts/lib/plan-shell.mjs` | Renderer shell helpers (`phaseHeader`, `SECTION_CHROME`) | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled copy of the renderer | Modified (copy) |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Bundled copy (byte-identical to the root file at inspection) | Modified (copy) |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled copy | Modified (copy) |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/plan-agent/skills/build/references/phase-checkpoints.md` | Checkpoint loop body (planned inline in `SKILL.md`) | Relocated |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Skill instructions (phase gate) | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Renderer-derives list | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | Syntax for both new sections | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/right-sizing.md` | Phase profile replaces the "split it" advice | Modified |
| `tests/plugins/test-plan-phases.mjs` | Objective-verification smoke test | Created |
| `tests/plugins/test-build-plan-html.mjs` | Render cases | Modified |
| `tests/plugins/test-extract-plan-spec.mjs` | Extraction cases | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (8.5.1 → 8.6.0; value has since moved on) | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (8.6.0 entry) | Modified |

## How it works

In `scripts/lib/plan-spec.mjs`, the Steps chunk is split on `^###\s+Phase:` lines before the existing numbered-item split, yielding ordered `{ name, firstStep, lastStep }` entries. `buildDigest` emits a `### Phase: <name>` line above the first step of each phase, keeping flat numbering, and `extractSections` matches the `data-phase` attribute on each phase wrapper.

`phaseHeader` in `scripts/lib/plan-shell.mjs` emits the wrapper and `<h3>`; `scripts/build-plan-html.mjs` nests step cards under it. The `## Decisions` section is parsed, re-emitted, extracted, given a `decisions` entry in `SECTION_CHROME`, and rendered with a `sectionCard` after Context. Edited renderer sources were re-copied into `kit/plugins/plan-agent/scripts/`, which a test asserts must stay byte-identical.

The checkpoint loop lives in `kit/plugins/plan-agent/skills/build/references/phase-checkpoints.md` and is referenced from `build/SKILL.md`. The plan put it inline, but per its Completion Report the core was at 598 of the 600-word ceiling enforced by `test-progressive-disclosure.sh`. `build` prints the `/compact` command rather than running it, since compaction is a user-typed built-in.

`finalize-plan/SKILL.md` carries a "Phase gate" paragraph: a spec with `### Phase:` headings never reaches `completed` while any phase has unmarked steps. Prose contract strings in both skills are guarded by `tests/plugins/test-plan-phases.mjs`.

Divergences recorded in the plan's Completion Report: the version shipped as 8.6.0 (the plan text said 7.1.0, which would fail the version guard); phase and Decisions styling is element-local rather than new shared CSS (to keep unphased output byte-identical); and `stripHeading` still strips only `h2`, because step cards are sliced at their own boundaries so a phase `h3` cannot reach step text.

## How to use it

In a plan spec, group steps and record decisions:

```markdown
## Steps

### Phase: Setup

1. [ ] First step …

### Phase: Build

2. [ ] Second step …

## Decisions

- Chose X over Y because …
```

Run `/plan-agent:build <plan.md>` to implement one phase and stop at the boundary, or add `--continue` to push straight through. Re-running resumes at the first unmarked step. `/plan-agent:finalize-plan <plan.md>` will leave an unfinished-phase plan at `in-progress`.

## Commit history

The repository's available history begins on 2026-08-30, after this plan shipped (2026-08-05), so the plan's window returned no commits. The rows below are the most recent commits touching the plan, renderer, build/finalize skills, and tests (12 in total); none is the original implementing commit.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b92` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c315692` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `19a9ae83` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e8` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b8cfa1fd` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f101` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `3263bbc9` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-plan-phase-checkpoints.md](plans/add-plan-phase-checkpoints.md)
- Related docs: none found
- Changelog: [plan-agent CHANGELOG 8.6.0](../kit/plugins/plan-agent/CHANGELOG.md)
