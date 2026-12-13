# Retune the plan document design

> Collapses the plan document from six competing hues and three typefaces to one accent, two semantic states, and two type roles — without changing a byte of what `extractSections()` reads from a rendered plan.

<!-- generated:start -->

**Status:** Shipped 2026-08-09 **Plan:** [retune-plan-document-design.md](plans/retune-plan-document-design.md)
**Type:** refactor

## What shipped

- Retuned the light `:root`, `[data-theme="dark"]`, and `prefers-color-scheme` token blocks in `scripts/lib/plan-shell.mjs`, keeping all 26 token pairs at or above 4.5:1 contrast (verified by the same WCAG maths that `test-plan-redesign.mjs` uses).
- Demoted `--mono` to code and data only: title and section headings now use the sans family, `--prose` is redefined to `var(--ui)`, and `code.md` is a tint with no border.
- Resolved `--purple` and `--wish-*` tokens into the accent family rather than deleting them, removing two hues from the page without breaking any rule that references them.
- Retuned the components exposed by the palette change: objective slab to a lead statement, Implement row off moss and onto a neutral surface, header state before controls via CSS `order`, step actions to emphasised body weight.
- Fixed three pre-existing defects: `word-break: break-all` splitting tokens in prompt rows, nested file-tree entries inheriting their directory's `font-weight: 600`, and six hardcoded mono stacks that could resolve to a different face than `var(--mono)`.
- Re-copied the edited shell to `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` (byte-identical, as asserted by the parity test).
- Applied the same palette values to `kit/plugins/plan-agent/templates/plans-gallery.html` and `prototypes-gallery.html` so the gallery and plans behind it resolve to the same `--paper`.
- Re-rendered all committed plans via `scripts/rerender-plans.mjs` (87 re-rendered; 12 review documents outside the plan DOM contract were left unchanged).
- Bumped plan-agent to 9.1.0.

> See [CHANGELOG v9.1.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `scripts/lib/plan-shell.mjs` | Canonical renderer shell | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled renderer copy | Modified |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Gallery template | Modified |
| `kit/plugins/plan-agent/templates/prototypes-gallery.html` | Prototypes gallery template | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `docs/plans/index.html` | Gallery index | Generated |

## How it works

The 7.5.0 redesign added dark mode, contrast measurement, the step rail, and the Verify line. What it left was a page that read as loud: six hues competed for attention, warm cream under cool violet was a specific mismatch, and monospace did four jobs at once at 2.2rem.

The retune starts from a palette audit. All 26 token-pair contrast ratios are computed with the same WCAG maths that `test-plan-redesign.mjs` uses, before any CSS is touched, so failures surface before the editing starts rather than after. Tokens are revalued — not renamed — so the 2,269 existing rules that reference them continue to work unchanged.

`--mono` doing four jobs was the loudest single thing on the page. Demoting it to code-and-data only (via `--prose: var(--ui)` and updated heading rules) collapses three typefaces to one reading family. The 3,000+ inline code spans that were causing serif/mono collisions become quiet inline objects with a tint fill and no border.

The renderer has two canonical copies. `scripts/lib/plan-shell.mjs` is the source; `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` is a bundle copy asserted byte-identical by `test-plan-redesign.mjs`. Both are edited in the same commit.

Re-rendering all committed plans is load-bearing: plan HTML files are committed output and only receive the new shell when their spec is next written. `scripts/rerender-plans.mjs` batches the update. The plan deliberately leaves `docs/artifacts/index.html` and `docs/media/social/index.html` alone — they carry their own palette copies and belong to `artifact-tools` and `social-media-tools`.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `218bb288` | 2026-08-09 | feat(plan-agent): retune the plan document design (9.1.0) (#537) |
| `d2e9f101` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `b8cfa1fd` | 2026-09-15 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `c16fe83f` | 2026-10-01 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |

<!-- generated:end -->

## References

- Plan: [retune-plan-document-design.md](plans/retune-plan-document-design.md)
- Changelog: [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md)
