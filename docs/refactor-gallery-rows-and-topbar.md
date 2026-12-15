# Give the Galleries the Row Layout and Shell the Prototype Specified

> Replace the plans gallery's card grid with the prototype's row list, in-flight step-progress band, and sticky topbar, and bring all four galleries onto the same shell and token set.

<!-- generated:start -->

**Status:** Shipped 2026-08-01 **Plan:** [refactor-gallery-rows-and-topbar](plans/refactor-gallery-rows-and-topbar.md)
**Type:** refactor

## What shipped

- Replaced the plans gallery's `.gallery-grid` card grid with the prototype's row layout (`grid-template-columns: 1.25rem minmax(0,1fr) 9rem 3.5rem`); deleted `.view-toggle`, `.view-btn`, both toggle buttons, and view-switching JavaScript
- Added in-flight band styling to `[data-status="in-progress"]` rows: left border, bold title, and a client-side `<i>`-segment step-progress bar drawn from `data-steps-done` / `data-steps-total` attributes, with server-rendered `N / M steps` text as the no-JS fallback
- Changed the card emitter in all three byte-identical build scripts to the row shape: `aria-hidden` status glyph with `sr-only` text sibling, `.r-title`, `.r-meta`, `.r-date`; added `data-steps-done` / `data-steps-total` counted from each plan's rendered HTML
- Mirrored the new card heredoc into `plans-library/SKILL.md` to stay in step with the build scripts
- Updated `build-artifacts-index.sh` and `build-prototypes-index.sh` to the row shape; updated `prototypes-gallery.html` to the shared token set, theme toggle, and row CSS (retiring the `--subtle: #9ca3af` WCAG AA failure)
- Added the sticky topbar to `plans-gallery.html` and `prototypes-gallery.html`: five tabs (Home, Plans, Prototypes, Artifacts, Social) with per-collection counts from disk and `aria-current="page"` on the active tab; topbar reads the resolved `plansDirectory`
- Updated `social-media-tools/templates/gallery.html` to the shared token set, theme toggle, and topbar; updated `media-library/SKILL.md` to substitute the count variables
- Added `tests/plugins/test-gallery-row-layout.mjs` (objective test) and `tests/plugins/test-build-index-parity.mjs` (checksum guard for the three build-script copies)
- Regenerated all four gallery indexes; bumped plan-agent to 7.7.0, social-media-tools to 2.21.0

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Row layout, in-flight band, topbar; view toggle deleted | Modified |
| `kit/plugins/plan-agent/templates/prototypes-gallery.html` | Shared token set, theme toggle, row layout, topbar | Modified |
| `kit/plugins/social-media-tools/templates/gallery.html` | Shared token set, theme toggle, topbar | Modified |
| `docs/plans/build-index.sh` | Row card markup, step counts, cross-gallery counts | Modified |
| `scripts/build-plans-index.sh` | Same edit, kept byte-identical | Modified |
| `kit/plugins/plan-agent/hooks/build-index.sh` | Same edit, kept byte-identical | Modified |
| `kit/plugins/plan-agent/hooks/build-artifacts-index.sh` | Row card markup without status glyph | Modified |
| `kit/plugins/plan-agent/hooks/build-prototypes-index.sh` | Row card markup, cross-gallery counts | Modified |
| `kit/plugins/plan-agent/skills/plans-library/SKILL.md` | Card heredoc kept in step with build scripts | Modified |
| `tests/plugins/test-gallery-row-layout.mjs` | Objective-verification test | Created |
| `tests/plugins/test-build-index-parity.mjs` | Checksum guard for three build-script copies | Created |
| `.claude-plugin/marketplace.json` | plan-agent 7.5.0 → 7.7.0, social-media-tools 2.20.1 → 2.21.0 | Modified |

## How it works

PR #503 (the previous plan) gave the plans gallery the prototype's design tokens but kept the card grid. This plan closes that gap by replacing the grid with the prototype's row list and extending the same shell to all four galleries.

The row layout change was straightforward: replace `repeat(auto-fill, minmax(...))` grid rules with a four-column row grid applied to `.gallery-card` itself, using `attribute selectors` on `[data-status]` for styling. The merge driver constraint — `<a class="gallery-card"` must be the leading attribute pair, no nested anchors, no `<li>` wrappers — was respected throughout; the driver's `CARD_RE` regex matches row cards without modification.

The in-flight step bar uses a client-side approach to avoid introducing non-card elements between cards (which the merge driver would destroy on first concurrent merge). The bar draws `<i>` segments in JavaScript from `data-steps-done` and `data-steps-total` attributes. Those attributes are populated by the build scripts, which already read each plan's full rendered HTML to pull meta tags and can count `class="step-card"` (total) and `class="step-card completed"` (done) with two greps. Server-rendered `N / M steps` text serves as the no-JavaScript fallback.

The topbar counts are read from the filesystem at generator time (counting `*.html` minus `index.html` in each collection directory) rather than parsed from sibling index files, because generators run in arbitrary order and a stale index would produce a wrong count. Tab hrefs use `os.path.relpath` between target and output directory. The plans tab reads the resolved `plansDirectory` from settings rather than a fixed `docs/plans`, so a project that moves it gets correct counts and links.

The `prototypes-gallery.html` and `social-media-tools/templates/gallery.html` updates were scope growth once the topbar was confirmed: navigating to pages on the old pre-503 palette from the new topbar is a defect, and `prototypes-gallery.html` still declared `--subtle: #9ca3af` (2.5:1 contrast, a live WCAG AA failure). Both templates moved to the shared token set in the same PR.

The parity test for the three byte-identical build-script copies was written first (Step 1) and confirmed green before any edits, proving it tests for the right reason. The test names the offending path on failure.

Shipped as plan-agent 7.7.0 (not 7.6.0 as planned — PR #505 took 7.6.0 on main while this branch was open).

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [refactor-gallery-rows-and-topbar](plans/refactor-gallery-rows-and-topbar.md)
