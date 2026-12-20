# Phase checkpoints and a Decisions ledger for plan specs

> Plan specs gain optional `### Phase:` grouping and a `## Decisions` section, and `build` gets a checkpoint loop so long plans can span several context windows.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-plan-phase-checkpoints.md](plans/add-plan-phase-checkpoints.md) **Type:** feature

## What shipped

- Made `parseSpecMarkdown` phase-aware (`sections.phases`) and had `buildDigest` re-emit phase headings so reconstructed specs keep them.
- Read phases back out of rendered HTML via the `data-phase` wrapper.
- Rendered phase groups (`phaseHeader` helper) with step cards still in flat document order.
- Added `## Decisions` end to end (parse, digest, extract, render after Context).
- Re-copied the three renderer sources into `kit/plugins/plan-agent/scripts/`.
- Rewrote `build` Step 2 as a phase checkpoint loop with a boundary offer and a `--continue` override.
- Made `finalize-plan` refuse completion while any phase has unmarked steps.
- Documented both sections and replaced the "split it" advice in `right-sizing.md`.
- Added `tests/plugins/test-plan-phases.mjs` plus phase/Decisions cases in two existing tests.

> See [CHANGELOG plan-agent v8.6.0](../kit/plugins/plan-agent/CHANGELOG.md#860--phase-checkpoints-and-a-decisions-ledger-2026-08-05) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-spec.mjs` | phase-aware step splitting, Decisions parsing, digest re-emission, DOM extraction | Modified |
| `scripts/build-plan-html.mjs` | group step cards by phase, render the Decisions section | Modified |
| `scripts/lib/plan-shell.mjs` | phase header helper, SECTION_CHROME entry for decisions, phase CSS | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | re-copied from the repo-root source | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | re-copied from the repo-root source | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | re-copied from the repo-root source | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | phase checkpoint loop and the --continue override | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | refuse to complete a plan with unfinished phases | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | note phases and Decisions in the renderer-derives list | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | syntax entries for both new sections | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/right-sizing.md` | replace the dead-end split advice with the phase profile | Modified |
| `tests/plugins/test-plan-phases.mjs` | objective-verification smoke test | Created |
| `tests/plugins/test-build-plan-html.mjs` | phase and Decisions render cases | Modified |
| `tests/plugins/test-extract-plan-spec.mjs` | phase and Decisions extraction cases | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 8.5.1 to 8.6.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 8.6.0 entry | Modified |

## How it works

The renderer side lives in `scripts/lib/plan-spec.mjs` (phase splitting on `### Phase:` lines, Decisions parsing, digest re-emission, DOM extraction), `scripts/build-plan-html.mjs` (grouping step cards, the Decisions card) and `scripts/lib/plan-shell.mjs` (phase header helper, `SECTION_CHROME` entry, CSS). The bundled copies under `kit/plugins/plan-agent/scripts/` are byte-identical copies, enforced by `test-build-plan-html.mjs`.

On the skill side, the checkpoint loop is now documented in `kit/plugins/plan-agent/skills/build/references/phase-checkpoints.md`: implement the phase's steps, run their `Verify:` lines, append what the phase settled to `## Decisions`, then offer a boundary (compact and continue, stop and resume later, or continue without compacting). `finalize-plan/SKILL.md` carries the matching completion rule.

`tests/plugins/test-plan-phases.mjs` asserts the render → extract → re-render cycle preserves phases and Decisions and that an unphased spec renders unchanged. The plan's Files list names `build/SKILL.md` for the loop; the detail has since moved into the `phase-checkpoints.md` reference.

## How to use it

In a plan spec:

```markdown
## Steps
### Phase: RED
1. [ ] ...
### Phase: GREEN
2. [ ] ...

## Decisions
- Settled choice and why
```
`/plan-agent:build <plan> --continue` pushes straight through phase boundaries.

## Commit history

Commits touching the plan file and the shipped source paths (shared files such as `marketplace.json`, READMEs and CHANGELOGs excluded because every release touches them).

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b9` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c31569` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `417a957` | 2026-09-26 | feat(plan-agent): offer prototype and design canvas together in Step 8 (9.19.0) (#640) |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b8cfa1f` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f10` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `3263bbc` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `22e2280` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-plan-phase-checkpoints.md](plans/add-plan-phase-checkpoints.md)
- Related docs: None found.
- Changelog: [CHANGELOG plan-agent v8.6.0](../kit/plugins/plan-agent/CHANGELOG.md#860--phase-checkpoints-and-a-decisions-ledger-2026-08-05)
