# Put live UI previews inside every plan that changes UI

> Give the plan spec an optional `## Previews` section of self-contained HTML blocks that render as isolated, interactive previews inside the plan page.

<!-- generated:start -->

**Status:** Shipped 2026-10-13 **Plan:** [add-plan-ui-previews.md](plans/add-plan-ui-previews.md)
**Type:** feature

## What shipped

- A `## Previews` spec section: each bullet is a label with an optional `(step N)` / `(steps N, M)` tag, indented description lines, and a fenced `html` block holding a full self-contained document. The Next Steps bullet-and-fence splitter was lifted into one shared helper used by both sections.
- Rendering as a `<figure class="plan-preview">` holding an `<iframe>` whose `src` is the HTML's `data:` URL (opaque origin, so it cannot read the plan page; no `sandbox` attribute, because sandboxed frames did not paint in the claude.ai desktop artifact viewer), fixed 320px tall, `resize: vertical`, eager-loaded so Save as PDF prints every preview.
- A `preview` chip on each tagged step (at least 24×24px), a nav entry, and theme sync that mirrors the plan's `data-theme` onto each preview's `<html>`.
- Parse-time errors naming the item for a missing html block, a block with no `<html` tag, an empty label, or an out-of-range step.
- Round-tripping through `extractPreviews`, `previewsMarkdown`, and `buildDigest`; callers `extract-plan-spec.mjs`, `rerender-plans.mjs`, and `backfill-plan-digests.mjs` carry previews through. Preview-less plans render byte-identical (guarded by a golden fixture).
- Authoring: `implementation-plan` writes previews automatically when UI signals are present (not under `--quick`), following `guidelines/ui-previews.md`, including a contrast check. `build` loads `references/ui-previews.md` and treats a preview as the structure target (structure, states, and copy come from it; the project's real tokens and components win on visual detail).
- plan-agent bumped to 9.20.0 with CHANGELOG and README entries.

> See [CHANGELOG 9.20.0](../kit/plugins/plan-agent/CHANGELOG.md) (heading "9.20.0 — plans that change UI carry live previews") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-spec.mjs` | Spec parser; `extractPreviews`, `PREVIEW_HTML_TAG`, digest emission | Modified |
| `scripts/build-plan-html.mjs` | Plan renderer (Previews section, chips, nav, theme sync) | Modified |
| `scripts/lib/plan-shell.mjs` | Renderer shell (`previewsBlock`, preview chip in `stepCard`) | Modified |
| `scripts/extract-plan-spec.mjs` | Spec extractor from rendered HTML | Modified |
| `scripts/rerender-plans.mjs` | Bulk re-render script | Modified |
| `scripts/backfill-plan-digests.mjs` | Digest backfill script | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled renderer copy | Modified (copy) |
| `kit/plugins/plan-agent/scripts/extract-plan-spec.mjs` | Bundled extractor copy | Modified (copy) |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Bundled parser copy | Modified (copy) |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled shell copy | Modified (copy) |
| `tests/fixtures/plan-previews/no-previews.md` | Preview-less golden source | Created |
| `tests/fixtures/plan-previews/no-previews.html` | Golden render captured before the change | Created |
| `tests/plugins/test-plan-previews.mjs` | Parse, render, round-trip, and golden tests | Created |
| `tests/plugins/test-build-plan-hub.mjs` | Hub-bundling case | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/ui-previews.md` | Authoring contract | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | `## Previews` entry | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/writing-style.md` | HTML carve-out for Previews blocks | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Step 2 "Author previews" sub-step | Modified |
| `kit/plugins/plan-agent/skills/build/references/ui-previews.md` | Structure-target rule | Created |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Loads the reference when the spec has `## Previews` | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (9.20.0) | Modified |
| `kit/plugins/plan-agent/README.md` | Previews in Features | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (9.19.1 → 9.20.0; value has since moved on) | Modified |
| `README.md` | Generated Plugin Reference Table row | Modified |

## How it works

The plan was laned. The renderer lane ran red-green-verify: a preview-less golden fixture was rendered with the unmodified renderer first, then `tests/plugins/test-plan-previews.mjs` and a hub case were written, then the implementation followed. The skills lane was docs-only and ran in parallel, and a `lead` lane did the version bump and the full gate.

In `scripts/lib/plan-spec.mjs`, `parseSpecMarkdown` reads `## Previews` through the shared splitter and returns `previews: { items: [{ label, steps, desc, html }] }` beside `nextSteps`. It rejects any block whose `<html` tag is not the first tag after an optional doctype and comments (`PREVIEW_HTML_TAG`), because theme sync works by rewriting that tag. `extractPreviews(html)` reads the figcaption, `data-steps`, description, and decoded `data:` URL back out of rendered pages.

`scripts/lib/plan-shell.mjs` provides `previewsBlock()` and the `preview` chip, and `scripts/build-plan-html.mjs` wires the section, nav entry, and theme-sync script (a MutationObserver that reloads each frame's `data:` URL with `data-theme` set on the preview's `<html>`). Everything preview-specific is emitted only when previews exist, so unchanged plans stay byte-identical. `escSrcdoc` stayed in `build-plan-hub.mjs`: `data:` URLs are made attribute-safe by `encodeURIComponent`.

The decisions log records one deliberate departure during the work: the first acceptance criterion originally specified `<iframe sandbox="allow-scripts">` with a `srcdoc`, and was amended (with the user's approval) to `data:` URL frames with no `sandbox` attribute, because sandboxed frames painted and then went blank in the Claude desktop app's artifact viewer.

On the skill side, `implementation-plan/SKILL.md` Step 2 authors previews when `ui_signals_present` (the rule in `skills/review-plan/SKILL.md` Step 3b, referenced, not copied), and `build/SKILL.md` points to `references/ui-previews.md` when the spec carries `## Previews`.

## How to use it

Add a Previews section to a plan spec:

````markdown
## Previews

- Settings toggle, both states (step 3)
  Shows the toggle on and off.
  ```html
  <!doctype html>
  <html>…a full self-contained document…</html>
  ```
````

`implementation-plan` authors these automatically for plans with UI signals (skipped under `--quick`); render with `node kit/plugins/plan-agent/scripts/build-plan-html.mjs <plan>.md -o <plan>.html`. Run `node tests/plugins/test-plan-previews.mjs` to exercise the feature. Syntax details live in `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` and `guidelines/ui-previews.md`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |

<!-- generated:end -->

## References

- Plan: [add-plan-ui-previews.md](plans/add-plan-ui-previews.md)
- Related docs: none found
- Changelog: [plan-agent CHANGELOG 9.20.0](../kit/plugins/plan-agent/CHANGELOG.md)
