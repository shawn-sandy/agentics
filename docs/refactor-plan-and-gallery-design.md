# Rebuild the plan document and gallery design

> Rebuild the presentation layer of generated plan pages and the gallery index — design tokens with a persisted dark theme, a type system, one merged goal panel, an always-visible Verify line, a step rail, and gallery controls.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [refactor-plan-and-gallery-design.md](plans/refactor-plan-and-gallery-design.md)
**Type:** refactor

## What shipped

- A new design-token set (light and dark palettes, mono/UI/prose font stacks) in the `CSS` export of `scripts/lib/plan-shell.mjs`. The retired low-contrast `--subtle` token is gone from that file.
- A persisted theme toggle. A `data-theme` pre-paint script sits in `<head>`, there is a labelled button in the header, and a handler stores the choice. A first visit follows `prefers-color-scheme`.
- The At-a-glance block nests inside the objective card, so there is one goal panel rather than two stacked abstracts.
- Step `Verify:` text is always visible, and each step card has an `id="step-N"`. The sidebar gained a step rail (`rail-steps`).
- The scroll-spy now clears the active link when nothing intersects, and the superseded CSS rules were removed.
- Gallery controls: a search field, a status segmented control with counts, a type/effort disclosure, and an "In flight" separator with month grouping. Cards carry `data-month`, and in-progress plans sort first.
- `tests/plugins/test-plan-redesign.mjs` was added, the back-compat guard in `test-build-plan-html.mjs` was narrowed, and plan-agent went from 7.4.4 to 7.5.0.

> See [CHANGELOG 7.5.0](../kit/plugins/plan-agent/CHANGELOG.md#750--rebuilt-plan-document-and-gallery-design-2026-07-31) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-shell.mjs` | Plan-page shell: tokens, theme, markup, nav, script | Modified |
| `scripts/build-plan-html.mjs` | Renderer entry point | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled copy | Modified (currently identical to the root source) |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled copy | Modified |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Gallery template | Modified |
| `kit/plugins/plan-agent/hooks/build-index.sh`, `scripts/build-plans-index.sh`, `docs/plans/build-index.sh` | Byte-identical index builders | Modified |
| `docs/plans/index.html`, `docs/artifacts/index.html`, `docs/prototypes/index.html` | Generated gallery indexes | Modified (regenerated) |
| `tests/plugins/test-build-plan-html.mjs` | Renderer tests | Modified |
| `tests/plugins/test-plan-redesign.mjs` | Objective-verification smoke test | Created |
| `kit/plugins/plan-agent/CHANGELOG.md`, `.claude-plugin/marketplace.json` | Release notes, version | Modified |

All planned paths exist in the current tree. The plan has no Completion Report section.

## How it works

`scripts/lib/plan-shell.mjs` holds the stylesheet, the theme script, and the markup helpers. It currently contains `data-theme` handling and the `rail-steps` list. The plan tied the step order to three test gates: a nav regex that requires bare-`href` section anchors, a back-compat guard, and a byte-identical mirror test between `scripts/` and `kit/plugins/plan-agent/scripts/`. Step links therefore carry a leading `class` and digit-bearing ids so the nav regex skips them.

`scripts/build-plan-html.mjs` nests the glance block in the objective card and passes the step list to `nav()`. The plan deliberately left `progressBlock` and `NAV_ENTRIES` alone, to avoid invalidating the nav `deepEqual` arrays for a cosmetic gain.

On the gallery side, the three `build-index.sh` copies emit `data-month` and sort in-progress cards first, and `plans-gallery.html` groups client-side. The three copies are still byte-identical. The plan avoided anything between cards, since `scripts/merge-plans-index.mjs` splices the union of `<a class="gallery-card">` blocks.

Phases were out of scope. The plan points to `docs/plans/add-plan-phase-checkpoints.md` for that. A follow-up plan, `refactor-gallery-rows-and-topbar`, replaced this plan's card grid with rows and a topbar.

## How to use it

No new commands. Plan pages are rendered by `node scripts/build-plan-html.mjs`, and the gallery by the index build scripts. Check the result with:

```bash
node tests/plugins/test-plan-redesign.mjs
node tests/plugins/test-build-plan-html.mjs
```

## Commit history

The repository history available here is shallow, so the original implementation commit is not visible.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b8cfa1fd` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f101` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [refactor-plan-and-gallery-design.md](plans/refactor-plan-and-gallery-design.md)
- Related docs: [refactor-gallery-rows-and-topbar.md](refactor-gallery-rows-and-topbar.md), [add-plan-phase-checkpoints.md](plans/add-plan-phase-checkpoints.md)
- Changelog: [plan-agent 7.5.0](../kit/plugins/plan-agent/CHANGELOG.md#750--rebuilt-plan-document-and-gallery-design-2026-07-31)
