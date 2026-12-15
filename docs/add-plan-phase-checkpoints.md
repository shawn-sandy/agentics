# Phase checkpoints and a Decisions ledger for plan specs

> Add optional `### Phase: <name>` groupings and a `## Decisions` section to the plan spec format, turning `build`'s resume behaviour into a designed checkpoint loop for long sequential plans.

<!-- generated:start -->

**Status:** Shipped 2026-08-05 **Plan:** [add-plan-phase-checkpoints](plans/add-plan-phase-checkpoints.md)
**Type:** feature

## What shipped

- Made `parseSpecMarkdown` in `scripts/lib/plan-spec.mjs` phase-aware: splits the Steps chunk on `### Phase:` lines before the numbered-item split, returning `sections.phases` as an ordered array.
- Extended `buildDigest` to re-emit `### Phase:` headings above the first step of each phase, keeping flat numbering intact.
- Added `extractSections` support for reading phase names back from rendered HTML via `data-phase` attributes.
- Added a `phaseHeader` helper and phase-group wrappers in `scripts/lib/plan-shell.mjs` and `scripts/build-plan-html.mjs`; progress-bar counting still uses flat `.step-card` selectors.
- Added the `## Decisions` section end-to-end: parse, `buildDigest`, extract, `SECTION_CHROME` entry, rendered card after Context.
- Re-copied all three renderer sources into `kit/plugins/plan-agent/scripts/` to maintain byte-identical parity.
- Rewrote `skills/build/SKILL.md` Step 2 as a phase checkpoint loop with a `--continue` flag; added the boundary offer (Compact and continue / Stop here / Continue without compacting).
- Updated `skills/finalize-plan/SKILL.md` to refuse `status: completed` while any phase holds unmarked steps.
- Updated `guidelines/section-catalog.md` and `guidelines/right-sizing.md` with phase syntax and a phase depth profile.
- Added `tests/plugins/test-plan-phases.mjs`; extended `test-build-plan-html.mjs` and `test-extract-plan-spec.mjs`.
- Bumped plan-agent to 8.6.0 in marketplace.json with a matching CHANGELOG entry.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-spec.mjs` | Phase-aware step splitting, Decisions parsing, digest re-emission | Modified |
| `scripts/build-plan-html.mjs` | Phase group rendering, Decisions section | Modified |
| `scripts/lib/plan-shell.mjs` | Phase header helper, Decisions chrome | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Phase checkpoint loop, `--continue` flag | Modified |
| `kit/plugins/plan-agent/skills/build/references/phase-checkpoints.md` | Checkpoint loop detail | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Phase-aware completion gate | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Phases and Decisions in renderer-derives list | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | Phase and Decisions syntax entries | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/right-sizing.md` | Phase depth profile | Modified |
| `tests/plugins/test-plan-phases.mjs` | Render-extract-re-render smoke test | Created |
| `tests/plugins/test-build-plan-html.mjs` | Phase and Decisions cases | Modified |
| `tests/plugins/test-extract-plan-spec.mjs` | Phase and Decisions extraction cases | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |

## How it works

Before this change, `parseSpecMarkdown` split the Steps chunk with `split(/\n(?=\d+\.\s)/)` and folded each piece to a single line. A `### Phase:` heading placed between two steps would have been silently appended to the preceding step's `Verify:` text — corrupting content with no parse error. The first step in this plan makes phase headings safe by splitting the Steps chunk on `^###\s+Phase:` lines before the numbered-item split, returning named phase metadata alongside the flat step array.

The format is bidirectional: `buildDigest` is documented as the exact inverse of `parseSpecMarkdown`, so phases must be re-emitted into the digest; `extractSections` must read them back from rendered HTML for legacy HTML-only plan workflows. A new grouping level therefore had to be carried at four sites — parse, render, extract-from-DOM, re-emit — with tests guarding fidelity at each. The renderer emits `<div class="phase-group" data-phase="…"><h3>…</h3>` wrappers; steps cards sit inside them in flat document order so the existing `querySelectorAll('.step-card')` progress-bar counting is unaffected.

`build`'s Step 2 is now a checkpoint loop: implement one phase, run its verify gate, append decisions to `## Decisions`, then reach the boundary offer. The offer uses `AskUserQuestion` to present three choices: `Compact and continue` (recommended), `Stop here — resume later`, and `Continue without compacting`. The compact branch prints the `/compact` command with the spec path and finished phase named, then stops — compaction is a user-typed CLI built-in and cannot be called as a tool. This is safe because all durable state (step markers, `status:`, the Decisions ledger) already lives in the spec.

`finalize-plan` now reads phase headings and refuses to set `status: completed` while any phase still holds unmarked steps, naming each unfinished phase as a `## Completion Report` bullet. This keeps the two skills' completion rules consistent, as `build/SKILL.md` requires.

The checkpoint loop detail lives in `skills/build/references/phase-checkpoints.md` rather than inline in SKILL.md because the core was at the 600-word ceiling enforced by `test-progressive-disclosure.sh`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-plan-phase-checkpoints](plans/add-plan-phase-checkpoints.md)
