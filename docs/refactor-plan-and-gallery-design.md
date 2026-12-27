# Rebuild the plan document and gallery design

> Rebuild the presentation layer of generated plan pages and the gallery index — design tokens with a persisted dark theme, a mono-and-serif type system, one merged goal panel and a sidebar step rail.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [refactor-plan-and-gallery-design.md](plans/refactor-plan-and-gallery-design.md)
**Type:** refactor

## What shipped

- Replaced the `:root` token block in `plan-shell.mjs` with the prototype palette and font stacks, including a dark palette and a contrast fix for the tertiary text colour (previously ~2.5:1).
- Added a persisted theme toggle (pre-paint `data-theme` script, accessible toggle button beside Save-as-PDF).
- Nested the At-a-glance block inside the objective card (one merged goal panel) and kept the Verify line always visible.
- Added a sidebar step rail (`id="step-N"` on step cards, `nav(ids, steps)`) and fixed the scroll-spy so it clears the active link when nothing intersects.
- Rebuilt the gallery controls (search, status segmented control with counts, type/effort disclosure, client-side In-flight and month grouping) and emitted `data-month` with in-progress plans sorted first in all three build-script copies.
- Added `tests/plugins/test-plan-redesign.mjs`; plan-agent shipped 7.5.0.


> See [CHANGELOG v7.5.0](../kit/plugins/plan-agent/CHANGELOG.md#750--rebuilt-plan-document-and-gallery-design-2026-07-31) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `scripts/lib/plan-shell.mjs` | Presentation shell (tokens, theme, step rail) | Modified |
| `scripts/build-plan-html.mjs` | Renderer (glance nesting, steps to nav) | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled copy | Modified (regenerated) |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled copy | Modified (regenerated) |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Gallery template (controls, grouping) | Modified |
| `kit/plugins/plan-agent/hooks/build-index.sh` | Index build script (copy 1 of 3) | Modified |
| `scripts/build-plans-index.sh` | Index build script (copy 2 of 3) | Modified |
| `docs/plans/build-index.sh` | Index build script (copy 3 of 3) | Modified |
| `docs/plans/index.html` | Generated plans gallery | Modified (regenerated) |
| `docs/artifacts/index.html` | Generated artifacts gallery | Modified (regenerated) |
| `docs/prototypes/index.html` | Generated prototypes gallery | Modified (regenerated) |
| `tests/plugins/test-build-plan-html.mjs` | Back-compat guard narrowed | Modified |
| `tests/plugins/test-plan-redesign.mjs` | Objective-verification smoke test | Created |
| `.claude-plugin/marketplace.json` | plan-agent 7.4.4 → 7.5.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 7.5.0 entry | Modified |

## How it works

**Tokens and theme.** `scripts/lib/plan-shell.mjs` owns the `CSS` export, the page `<head>` theme script in `page()` and the toggle in `header()`; the bundled copy under `kit/plugins/plan-agent/scripts/lib/` is a straight re-copy (the plan sequenced it after all source edits and before any test run because a parity test pins them).

**Plan page.** `scripts/build-plan-html.mjs` now passes the glance HTML into `objectiveCard(objective, glanceHtml)` and the step list into `nav(ids, steps)`, so the rail replaces the progress bar plus table of contents as the single progress device. The plan notes that the `progressBlock` call and `NAV_ENTRIES` ids were deliberately left unchanged.

**Back-compat guard.** The whole-document equality in `tests/plugins/test-build-plan-html.mjs` was narrowed to compare extracted sections, since presentation markup now changes by design.

**Gallery.** `plans-gallery.html` gained the search field, segmented status control and grouping; the three `build-index.sh` copies (kept byte-identical, guarded later by `test-build-index-parity.mjs`) emit `data-month` and sort in-progress first. The follow-up plan [`refactor-gallery-rows-and-topbar`](refactor-gallery-rows-and-topbar.md) replaced the card grid with rows. Later commits continued to polish the output (e.g. "polish the plan-document HTML output", "style header links as chips").

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `4ea52b9` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `5764be8` | 2026-11-05 | fix(plan-agent): drop gallery tabs whose page does not exist (9.22.1) (#670) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c31569` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b8cfa1f` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f10` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `22e2280` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [refactor-plan-and-gallery-design.md](plans/refactor-plan-and-gallery-design.md)
- Related docs: [`refactor-gallery-rows-and-topbar`](refactor-gallery-rows-and-topbar.md)
- Changelog: [CHANGELOG v7.5.0](../kit/plugins/plan-agent/CHANGELOG.md#750--rebuilt-plan-document-and-gallery-design-2026-07-31)
