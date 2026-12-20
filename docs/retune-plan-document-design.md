# Retune the plan document design

> Reduce the plan document's presentation to one accent plus two semantic states, cool neutrals and two type roles, without changing what `extractSections()` reads.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [retune-plan-document-design.md](plans/retune-plan-document-design.md)
**Type:** refactor

## What shipped

- Contrast-checked the proposed palette against the redesign test's WCAG maths before editing CSS, then retuned the light, dark and `prefers-color-scheme` token blocks in `scripts/lib/plan-shell.mjs` (token names unchanged; only values moved).
- Demoted monospace to code and data: sans for title and headings, `--prose` redefined to `var(--ui)`, and `code.md` reduced to a tint with no border.
- Retuned exposed components (lead-statement objective, neutral Implement row, header state ordered via CSS `order`) and fixed three defects (mid-token `word-break`, inherited weight on nested file-tree entries, hardcoded mono stacks).
- Re-copied the shell to the plugin bundle and applied the same palette to the plans and prototypes gallery templates.
- Re-rendered the committed plans (87 per the plan) and rebuilt the gallery index; 12 review documents could not be re-rendered and were left unchanged.
- plan-agent bumped to 9.1.0.

> See [plan-agent CHANGELOG 9.1.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-shell.mjs` | Renderer shell: palette, type roles, components | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled copy, byte-identical (`cmp` clean) | Modified |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Gallery palette (`--paper: #fbfbfd`) | Modified |
| `kit/plugins/plan-agent/templates/prototypes-gallery.html` | Gallery palette | Modified |
| `docs/plans/index.html` | Rebuilt gallery index | Modified |
| `.claude-plugin/marketplace.json` | Version bump | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.1.0 entry (line 1617) | Modified |
| `tests/plugins/test-plan-redesign.mjs` | Contrast and token-parity test (the objective check) | Existing (verification tool, not in plan file list) |
| `scripts/rerender-plans.mjs` | Re-render script used in step 8 | Existing (verification tool, not in plan file list) |

## How it works

The shell carries three token blocks: the light `:root` (`--paper: #fbfbfd`), the explicit dark theme and the media-query dark block (`--paper: #0f0f16` in both). The redesign test asserts the two dark blocks define identical tokens, which is why they are edited together. The gallery template carries the same `--paper` values so the index matches the plans behind it.

The plan decided against a webfont (the CSP blocks font CDNs and inlining would bloat about 100 committed plans), so character comes from scale, weight and tracking on the system stack. `SKELETON.html` was deliberately left alone as a legacy template. The plan's completion report notes two sibling galleries (`docs/artifacts/index.html` and `docs/media/social/index.html`) still use the old cream palette and the galleries keep monospaced headings.

Evidence of later drift: `scripts/lib/plan-shell.mjs` was edited several times afterwards (see history), so current values may differ from the plan's description in places.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b8cfa1f` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f10` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [retune-plan-document-design.md](plans/retune-plan-document-design.md)
- Related docs: [replace-grep-drift-check.md](replace-grep-drift-check.md)
- Changelog: [plan-agent 9.1.0](../kit/plugins/plan-agent/CHANGELOG.md)
