# Put live UI previews inside every plan that changes UI

> Give the plan spec an optional `## Previews` section of self-contained HTML blocks that the renderer turns into isolated, interactive previews inside the plan page.

<!-- generated:start -->

**Status:** Shipped 2026-10-13 **Plan:** [add-plan-ui-previews](plans/add-plan-ui-previews.md)
**Type:** feature

## What shipped

- Added `## Previews` section parsing to `scripts/lib/plan-spec.mjs`: shared splitter with Next Steps, returns `previews: { items: [{ label, steps, desc, html }] }`, rejects blocks missing an `<html` tag.
- Added `extractPreviews()` and `previewsMarkdown()` functions; extended `buildDigest` to accept previews as a third argument.
- Rendered previews in `scripts/build-plan-html.mjs` and `scripts/lib/plan-shell.mjs` as `<figure class="plan-preview">` holding an `<iframe>` with a `data:` URL source (opaque origin, no `sandbox` attribute), 320px height, `resize: vertical`, eager loading.
- Added `preview` chips on tagged steps (minimum 24×24px hit area per WCAG 2.2), a Previews nav entry, and a theme-sync script that reloads each frame's `data:` URL with `data-theme` on the preview's `<html>` when the plan toggle changes.
- All preview-only bytes are emitted only when previews exist — preview-less plans render byte-identically to their pre-change output.
- Routed `extract-plan-spec.mjs`, `rerender-plans.mjs`, and `backfill-plan-digests.mjs` through `extractPreviews`; re-copied all four shared scripts into `kit/plugins/plan-agent/scripts/`.
- Authored `guidelines/ui-previews.md` with the full authoring contract and a worked example; updated `section-catalog.md` and `writing-style.md`.
- Added `kit/plugins/plan-agent/skills/build/references/ui-previews.md` making previews the structure target for `build`.
- Updated `implementation-plan/SKILL.md` Step 2 to author previews when `ui_signals_present` and `--quick` is not set.
- Added `tests/plugins/test-plan-previews.mjs`; extended `tests/plugins/test-build-plan-hub.mjs`.
- Bumped plan-agent to 9.20.0; updated README and CHANGELOG.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-spec.mjs` | Previews parsing, extraction, buildDigest | Modified |
| `scripts/build-plan-html.mjs` | Previews rendering, step chips, nav entry, theme-sync | Modified |
| `scripts/lib/plan-shell.mjs` | Previews chrome, `previewsBlock()`, preview chip | Modified |
| `scripts/extract-plan-spec.mjs` | Carry previews through extraction | Modified |
| `scripts/rerender-plans.mjs` | Carry previews through re-render | Modified |
| `scripts/backfill-plan-digests.mjs` | Carry previews into digest | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/scripts/extract-plan-spec.mjs` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Byte-identical copy | Modified |
| `tests/fixtures/plan-previews/no-previews.md` | Golden spec fixture | Created |
| `tests/fixtures/plan-previews/no-previews.html` | Golden render baseline | Created |
| `tests/plugins/test-plan-previews.mjs` | Smoke test — parse, render, round-trip, golden | Created |
| `tests/plugins/test-build-plan-hub.mjs` | Hub bundling with previews | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/ui-previews.md` | Authoring contract and worked example | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | `## Previews` entry | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/writing-style.md` | Previews carve-out from no-HTML rule | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Author previews in Step 2 | Modified |
| `kit/plugins/plan-agent/skills/build/references/ui-previews.md` | Structure-target rule | Created |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Load ui-previews reference when spec has Previews | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `kit/plugins/plan-agent/README.md` | Previews in Features | Modified |
| `README.md` | Root Plugin Reference Table | Modified |

## How it works

The `## Previews` section uses a bullet-and-fence structure that mirrors `## Next Steps`. Each item has a label line (optionally with a `(step N)` or `(steps N, M)` tag), optional description lines, and one fenced `html` block. The parser lifts the Next Steps splitter into a shared helper rather than duplicating it, so both sections track the same fence-nesting logic.

Each preview renders as a `<figure class="plan-preview">` containing an `<iframe>` whose `src` is the item's HTML encoded as a `data:` URL. The `data:` scheme gives the frame an opaque origin (`window.origin === "null"`), preventing it from reading the plan page, its storage, or the artifact around it. No `sandbox` attribute is used because sandboxed frames painted, then went blank after any scroll in the Claude desktop app's artifact viewer, while `data:` frames paint correctly. The artifact viewer's own sandbox still blocks top navigation.

Theme sync is handled by a `MutationObserver` on the plan page's `data-theme` attribute. When the toggle changes, the script replaces each frame's `src` with a rewritten `data:` URL that injects `data-theme` onto the preview's `<html>` element. This avoids `postMessage` injection into author HTML and survives the round-trip through `extractPreviews` and `buildDigest`.

Preview iframes load eagerly (no `loading="lazy"`) so Save-as-PDF prints every preview rather than leaving never-scrolled frames blank. Every preview-only byte — the step chip, nav entry, theme-sync script, and section chrome — is guarded by an `if (previews)` condition, so preview-less plans render byte-identically, proven by the golden fixture in `tests/fixtures/plan-previews/`.

`implementation-plan` authors previews automatically in Step 2 when `ui_signals_present` (defined in `review-plan` Step 3b, referenced by name). Each preview is one full self-contained HTML document with an `<html>` tag, all tokens on `:root` with the dark-mode override in both the media query and `[data-theme="dark"]`, every state shown side by side, and contrast measured at 4.5:1 for body text and 3:1 for large text in both themes. `build` treats a preview as the structure target: structure, states, and copy come from it; the project's real tokens and components win on visual detail.

## How to use it

Add a `## Previews` section to any plan spec:

```markdown
## Previews

- Save button states (step 5)
  Tokens copied from project stylesheet.
  ```html
  <!doctype html>
  <html lang="en">
  <head><meta charset="utf-8"><style>/* ... */</style></head>
  <body><!-- states here --></body>
  </html>
  ```
```

The renderer turns this into an isolated iframe beside the plan. `implementation-plan` authors previews automatically when the plan carries UI signals.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |

<!-- generated:end -->

## References

- Plan: [add-plan-ui-previews](plans/add-plan-ui-previews.md)
