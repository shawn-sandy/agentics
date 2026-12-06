# Retune the plan document design

> Reduce the plan document's presentation to one accent, two semantic states, cool neutrals, and two type roles — without changing a single byte of extracted content.

<!-- generated:start -->

**Status:** Shipped 2026-08-08 **Plan:** [retune-plan-document-design.md](plans/retune-plan-document-design.md)
**Type:** refactor

## What shipped

- Plan document palette collapsed from six competing hues to one accent (indigo) plus two semantic states (success/warning)
- Ground color changed from warm cream `#fcfcfa` to a cool neutral that matches the indigo accent
- `--mono` demoted to code and data only: title and section headings now use the system sans stack
- `--prose` redefined to `var(--ui)` so serif/mono collisions in body text are eliminated
- `code.md` inline spans reduced to a tint with no border (eliminates the "barcode" effect in text with many code spans)
- Three defects fixed: `word-break: break-all` splitting words mid-token, nested file-tree entries inheriting bold weight, and six hardcoded mono stacks replaced with `var(--mono)`
- Gallery index (`plans-gallery.html`, `prototypes-gallery.html`) updated to match new palette so gallery and plans read as one system
- 87 committed plan HTML files re-rendered; `extractSections()` output verified unchanged for all
- plan-agent bumped to 9.1.0

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-shell.mjs` | Canonical renderer shell — palette, type roles, component tuning | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Byte-identical re-copy | Modified |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Gallery index — same palette | Modified |
| `kit/plugins/plan-agent/templates/prototypes-gallery.html` | Prototypes gallery — same palette | Modified |
| `.claude-plugin/marketplace.json` | plan-agent → 9.1.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.1.0 entry | Modified |
| `docs/plans/index.html` | Rebuilt gallery index | Modified |

## How it works

The 7.5.0 redesign added dark-mode support, measured contrast, surfaced the Verify line, and built the step rail. What it left behind was a page with six competing hues (violet accent, moss, burnt-orange signal, red, two purples) over a warm cream ground that matched none of them, and three typeface roles where two would do.

The retune works from first principles. Token names were kept exactly as-is to avoid touching the 2,269 lines of rules and tests that reference them — only values changed. `--purple` and `--wish-*` resolve to the accent family (indigo) rather than being removed, so references to those tokens stop producing the orphan hues without requiring a find-and-replace across the whole codebase.

The palette was validated before any CSS was written: a standalone script ran the same WCAG contrast mathematics that `test-plan-redesign.mjs` uses, checking all 26 measured color pairs against the 4.5:1 threshold in both light and dark palettes. The two dark selectors (`[data-theme="dark"]` and `prefers-color-scheme: dark`) were kept in sync, as the parity assertion in the test requires them to define identical token names and values.

Monospaced headings at 2.2rem were the loudest single element: they made the page read as a terminal dump. With `--mono` limited to code spans and data labels, the title and all section headings render in the system sans stack. The `--prose` alias was redirected to `var(--ui)` to eliminate serif/mono collisions in body text, since the plan corpus carries 3,000+ inline code spans per document. Removing the border from inline code spans reduces visual noise in code-dense paragraphs.

Header element order was fixed with CSS `order` properties rather than moving DOM nodes, because the extractor and gallery both walk that markup in document order.

After the shell changes, all 87 committed plan HTML files under `docs/plans/` were re-rendered via `scripts/rerender-plans.mjs`. The presentation-only constraint was verified by running `extractSections()` over each re-rendered file and deep-comparing the result against the same call on the previous version: zero content differences.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [retune-plan-document-design.md](plans/retune-plan-document-design.md)
