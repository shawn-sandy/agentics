# Retune the plan document design

> Reduce the plan document's presentation to one accent plus two semantic states, cool neutrals, and two type roles, without changing what `extractSections()` reads.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [retune-plan-document-design.md](plans/retune-plan-document-design.md)
**Type:** refactor

## What shipped

- Palette collapsed from six hues to one accent plus two states, with cool neutrals matching the accent, checked against the WCAG contrast gate in `tests/plugins/test-plan-redesign.mjs` before CSS was edited.
- `--mono` demoted to code and data; title and headings are sans, `--prose` redefined to `var(--ui)`, and `code.md` is a tint with no border (no webfont, because the CSP blocks font CDNs).
- Component tuning: objective slab as a lead statement, Implement row on a neutral surface, header state ordered before controls via CSS `order`.
- Three screenshot-found defects fixed: `word-break: break-all` splitting words, inherited `font-weight: 600` on nested file-tree entries, and hardcoded mono stacks.
- The bundled `plan-shell.mjs` re-copied, both gallery templates given the same palette, and committed plans re-rendered with `scripts/rerender-plans.mjs` (the plan says 87 re-rendered).
- Version bump to plan-agent 9.1.0.
- Not done by design (Completion Report): 12 review-document plans stayed on the old shell; `docs/artifacts/index.html` and `docs/media/social/index.html` still use the cream palette; the galleries kept their monospaced heading.

> See [CHANGELOG 9.1.0](../kit/plugins/plan-agent/CHANGELOG.md#910--the-plan-document-reads-as-one-system-2026-08-08) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-shell.mjs` | Canonical shell: palette, type roles, components | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled copy; `cmp` reports it identical to the root file | Modified |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Gallery template with the shared palette | Modified |
| `kit/plugins/plan-agent/templates/prototypes-gallery.html` | Prototypes gallery template | Modified |
| `docs/plans/index.html` | Generated gallery index | Modified (exists) |
| `scripts/rerender-plans.mjs` | Re-render script used in Step 8 | Exists (used, not changed) |
| `tests/plugins/test-plan-redesign.mjs` | Contrast and token-parity test the plan relies on | Exists (used) |
| `kit/plugins/plan-agent/CHANGELOG.md`, `.claude-plugin/marketplace.json` | 9.1.0 entry and bump | Modified |

All paths exist; none are missing. Later commits (9.13.1, 9.14.0–9.17.0, 9.20.0) touched the shell again, so the current files may differ from the 9.1.0 state.

## How it works

Step 1 scripted the contrast maths first so a failing pair would be found before any CSS change. Step 2 retuned the three token blocks in `scripts/lib/plan-shell.mjs` (light `:root`, `[data-theme="dark"]`, and `prefers-color-scheme`), keeping the two dark blocks identical, as the test requires. Token names stay as they were; only values moved, and `--purple` and `--wish-*` resolve to the accent family.

Steps 3–5 changed type roles, components, and the three defects. Header order uses CSS `order` so the extractor and gallery, which walk that markup, are unaffected. `SKELETON.html` was left alone as legacy.

Step 6 re-copied the shell to the plugin directory; Step 7 applied the palette to the two gallery templates so the index matches the plans. Step 8 re-rendered committed plans and checked `extractSections()` equality against each predecessor. Step 9 bumped plan-agent to 9.1.0.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b8cfa1fd` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f101` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [retune-plan-document-design.md](plans/retune-plan-document-design.md)
- Related docs: none found
- Changelog: [plan-agent 9.1.0](../kit/plugins/plan-agent/CHANGELOG.md)
