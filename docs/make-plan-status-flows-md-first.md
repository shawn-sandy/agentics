# Make Plan Status and Checkbox Flows Markdown-First

> Completing a plan is now a one-line Markdown edit and a re-render, replacing byte-for-byte frozen-string surgery on 84 KB of HTML.

<!-- generated:start -->

**Status:** Shipped 2026-07-12 **Plan:** [make-plan-status-flows-md-first](plans/make-plan-status-flows-md-first.md)
**Type:** refactor

## What shipped

- Extended `parseSpecMarkdown` in `scripts/lib/plan-spec.mjs` to read `- [x]` criteria bullets, `[x]` step markers, and `## Completion Report` sections into a separate `progress` return key
- Updated `scripts/lib/plan-shell.mjs` and `scripts/build-plan-html.mjs` to render progress state from the spec: checked inputs, completed step cards, initial progress bar, derived `cc1–cc3`, `all-complete`, and report list
- Synced both changes byte-for-byte into the bundled renderer copies under `kit/plugins/plan-agent/scripts/`
- Rewrote `finalize-plan/SKILL.md` around spec mode — frontmatter status, checkbox flips, step markers, Completion Report, explicit re-render — with a legacy HTML fallback for plans without a sibling spec
- Updated `implementation-plan/SKILL.md` Steps 6 and 8 to flip state in the spec and re-render, removing HTML attribute-editing instructions
- Updated `section-catalog.md` and `SKELETON.md` with checkbox syntax and Completion Report section documentation
- Replaced frozen-string test assertions with behavioral progress assertions; bumped plan-agent to 2.20.0

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-spec.mjs` | Parse checkbox state and Completion Report into progress key | Modified |
| `scripts/lib/plan-shell.mjs` | Progress-aware criteria/progress/completion blocks | Modified |
| `scripts/build-plan-html.mjs` | Wire progress through rendering | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Byte-identical bundled copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Byte-identical bundled copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Byte-identical bundled copy | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Spec mode edits the md and re-renders; legacy HTML fallback | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Steps 6 and 8 flip state in the spec | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Progress-state tests replace frozen-string pin | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | Pins md/html argument hint and spec-mode contract | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 2.19.0 → 2.20.0 | Modified |

## How it works

Phases 1–2 of the plan-generation-from-markdown proposal made the Markdown spec the authored source of truth and shipped a deterministic renderer. This plan is Phase 3: carrying completion state in the Markdown spec rather than in the HTML only.

Before this change, `finalize-plan` did literal find/replace on the `todo` step chip and the report-empty sentence in the HTML. This required three frozen strings to be pinned byte-for-byte, and re-rendering a spec reset all progress because the renderer had no way to know which steps were done. Any status edit was an attribute-surgery exercise prone to silent failure on whitespace variation.

The fix carries state in the spec's checkbox syntax — `- [x]` for completed criteria bullets, `[x]` for completed step markers — which the renderer can read mechanically. `parseSpecMarkdown` now returns a `progress` key alongside the existing content sections, containing step completion flags, criteria states, and Completion Report entries. Because progress is a separate key, it does not affect the content sections that the extract-digest-parse round-trip compares, keeping round-tripping lossless.

`plan-shell.mjs` and `build-plan-html.mjs` were updated to consume the `progress` key and emit every completion representation that `finalize-plan` previously wrote by hand: checked `<input>` elements, `completed` class on step cards, the `cc1–cc3` completion checklist, `all-complete` on the document, and the report list items. Re-rendering a spec now preserves all progress state.

`finalize-plan/SKILL.md` was rewritten around spec mode: when a sibling `.md` spec exists, it edits the Markdown and re-renders. The legacy HTML-edit path is kept as a fallback for plans without a spec. `implementation-plan/SKILL.md` Steps 6 and 8 were updated to flip checkbox state in the spec rather than writing HTML attributes.

The frozen-string test was replaced with behavioral assertions: given a spec with known checkbox states, the rendered HTML must reflect them. The old test was the last reader of the frozen strings, so retiring it retires the contracts.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [make-plan-status-flows-md-first](plans/make-plan-status-flows-md-first.md)
