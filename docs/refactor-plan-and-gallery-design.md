# Rebuild the plan document and gallery design

> Rebuilds the plan page presentation shell with a type system, dark mode, merged goal panel, always-visible Verify line, sidebar step rail, and gallery controls that surface in-flight work first.

<!-- generated:start -->

**Status:** Shipped 2026-07-31 **Plan:** [refactor-plan-and-gallery-design.md](plans/refactor-plan-and-gallery-design.md)
**Type:** refactor

## What shipped

- Replaced the design token block in `plan-shell.mjs` with a mono-and-serif type system (`--mono`, `--ui`, `--prose`), a new palette (`--paper`, `--ink`, `--accent`, etc.), and full dark-mode support via `data-theme` attribute and `prefers-color-scheme` media query.
- Added a theme toggle button in the page header with `aria-pressed`, a 44×44px hit area, and an inline `<head>` script that reads `localStorage` before first paint to avoid a flash of the wrong theme.
- Narrowed the back-compat guard in `test-build-plan-html.mjs` from a whole-document byte-diff to an `extractSections` deep-equal, so intentional markup changes no longer fail the same assertion that protects the DOM contract.
- Merged the At-a-glance block inside the objective card (`objectiveCard` now accepts a `glanceHtml` parameter) and removed the separate `glanceBlock` push; replaced the `<details class="step-verify-toggle">` wrapper on each step's Verify text with a plain labelled block so the Verify line is always visible.
- Added a sidebar step rail — `nav()` now accepts a `steps` array and emits `<ul class="rail-steps">` with one `<a class="rail-step">` per step, each carrying a visually-hidden state span; each step card gained `id="step-N"` while the existing `NAV_ENTRIES` list and `progressBlock` remain in place.
- Fixed the scroll-spy observer to clear the active link when no section intersects; deleted superseded rules (`.steps-list::before`, `.step-verify-toggle`, `.plan-glance` sibling margin) and retired token aliases after all selectors were repointed.
- Re-copied `scripts/build-plan-html.mjs` and `scripts/lib/plan-shell.mjs` to their counterparts under `kit/plugins/plan-agent/scripts/` to satisfy the byte-identical mirror test.
- Rebuilt the gallery controls in `plans-gallery.html`: search field, status segmented control with per-status counts, and a `<details>` for type/effort chips; `applyFilters()` now inserts an "In flight" separator before in-progress cards and month separators between `data-month` groups, rebuilt on every filter change.
- Added `data-month` to each gallery card and sorted in-progress plans first in all three byte-identical copies of `build-index.sh`; regenerated `docs/plans/index.html`, `docs/artifacts/index.html`, and `docs/prototypes/index.html`.
- Added `tests/plugins/test-plan-redesign.mjs` as a runnable smoke test covering contrast, the merged goal panel, the step rail, and the extractor round-trip.
- Bumped plan-agent from 7.4.4 to 7.5.0 in `.claude-plugin/marketplace.json` with a matching CHANGELOG entry.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-shell.mjs` | Presentation shell — tokens, dark palette, type roles, theme toggle, objective/step markup, step rail, scroll-spy | Modified |
| `scripts/build-plan-html.mjs` | Plan HTML builder — nests glance in objective card, passes step list to `nav()` | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Plugin copy of plan-shell.mjs | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Plugin copy of build-plan-html.mjs | Modified |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Gallery template — search, status segmented control, type/effort disclosure, client-side grouping | Modified |
| `kit/plugins/plan-agent/hooks/build-index.sh` | Index builder — `data-month` attribute, in-progress-first sort | Modified |
| `scripts/build-plans-index.sh` | Repo-root index builder — same edits, byte-identical to hook | Modified |
| `docs/plans/build-index.sh` | docs/ index builder — same edits, byte-identical | Modified |
| `docs/plans/index.html` | Generated plans gallery | Modified |
| `docs/artifacts/index.html` | Generated artifacts gallery | Modified |
| `docs/prototypes/index.html` | Generated prototypes gallery | Modified |
| `tests/plugins/test-build-plan-html.mjs` | HTML build tests — back-compat guard narrowed | Modified |
| `tests/plugins/test-plan-redesign.mjs` | Redesign smoke test | Created |
| `.claude-plugin/marketplace.json` | Marketplace — plan-agent 7.4.4 → 7.5.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 7.5.0 entry | Modified |

## How it works

The token replacement in Step 1 is the foundation. `plan-shell.mjs`'s `CSS` export had accumulated a generic default palette (`system-ui` at 15px, `#2563eb` blue, `#9ca3af` subtle text that measures 2.5:1 on white). The new block defines semantic roles (`--paper`, `--ink`, `--ink-2`, `--ink-3`, `--accent`, `--rule`, etc.) plus three typographic stacks (`--mono`, `--ui`, `--prose`), with a full dark counterpart under both `:root[data-theme="dark"]` and the `prefers-color-scheme` media query. Every existing token name was kept as an alias pointing at its replacement so no downstream selector broke before Step 6's cleanup pass.

Steps 2 and 3 de-risked the visible changes. Narrowing the back-compat guard from a whole-document byte-diff to `extractSections` deep-equal meant Steps 3–6 could ship markup edits without failing an assertion designed to catch extractor regressions. The theme toggle then became safe to add: a `data-theme`-reading inline script in `<head>` reads `localStorage` before first paint (critical for `file://` plans, which have no server to stamp the attribute), and the toggle button flips `documentElement.dataset.theme` and writes the choice back.

Steps 4 and 5 addressed the two most disruptive structural problems. Nesting the At-a-glance block inside the objective card eliminated the two-abstract problem — the reader no longer hits a goal summary followed immediately by a second one — and `extractSections` already stripped `.plan-glance` from the objective, so the DOM contract was unchanged. Replacing the `<details class="step-verify-toggle">` wrapper with a plain block made every Verify line unconditionally visible; `class="verify-body"` was preserved so the extractor could still locate it by class rather than by wrapper tag.

The step rail in Step 5 gave each step card `id="step-N"` and extended `nav()` to emit a `<ul class="rail-steps">` alongside the existing section links. Each `<a class="rail-step">` carries a visually-hidden state span (`"step N of M, done"` or `"step N of M"`), and below 900px the step list moves inside a `<details>` rather than being hidden, keeping jump targets reachable on mobile. The `NAV_ENTRIES` list and `progressBlock` were left untouched to avoid invalidating the two nav `deepEqual` arrays in the test suite.

Step 6 cleaned up. The scroll-spy observer gained a branch for non-intersecting entries so the last active link clears when the reader scrolls past the page. The superseded selectors (`.steps-list::before`, `.step-verify-toggle`, `.plan-glance` negative margin) and Step 1's token aliases were removed in a single sweep after all selectors had been repointed to the new names.

The gallery work in Steps 7–9 was kept client-side deliberately. The merge driver (`scripts/merge-plans-index.mjs`) splices the union of `<a class="gallery-card">` blocks by regex; any non-card content between cards — a static month heading, an "In flight" separator — would be destroyed by a merge and stay destroyed until the next regeneration. Month grouping and the In-flight separator are therefore rendered by `applyFilters()` from a `data-month` attribute on each card, so the driver never sees group headers and `CARD_RE` needed no change.

## How to use it

The theme toggle appears in the page header of every rendered plan. Clicking it flips between light and dark; the choice persists across reloads via `localStorage`. A first visit with no stored preference follows the OS `prefers-color-scheme`.

The gallery search, status segmented control, and type/effort filter are on the plans index at `docs/plans/index.html`. The status control hides itself on `docs/artifacts/index.html`, whose cards carry no status.

To rebuild the gallery indexes locally:

```bash
bash docs/plans/build-index.sh
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [refactor-plan-and-gallery-design.md](plans/refactor-plan-and-gallery-design.md)
- Prototypes: `docs/prototypes/plan-document-redesign.html`, `docs/prototypes/plans-site-redesign.html`
- Presentation shell: `scripts/lib/plan-shell.mjs`
- Tests: `tests/plugins/test-build-plan-html.mjs`, `tests/plugins/test-plan-redesign.mjs`
