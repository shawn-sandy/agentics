# Add Plan UI Previews

> Adds a `## Previews` section with live `data:` URL iframes to plan HTML pages, so designs and prototypes can be embedded directly in the plan artifact.

<!-- generated:start -->

**Status:** Shipped 2026-10-13  **Plan:** [add-plan-ui-previews.md](plans/add-plan-ui-previews.md)
**Type:** feature

## What shipped

- Updated `plan-spec.mjs` to parse a `## Previews` section containing preview entries with file paths or inline HTML.
- Updated `build-plan-html.mjs` to embed preview content as `data:` URL iframes in the rendered plan HTML (desktop-app-compatible, no `sandbox` attribute needed).
- Updated `plan-shell.mjs`, `extract-plan-spec.mjs`, `rerender-plans.mjs`, and `backfill-plan-digests.mjs` for the new section — all files updated in both `scripts/` and plugin copies.
- Added `guidelines/ui-previews.md` — reference doc for how to author preview entries.
- Updated `guidelines/section-catalog.md` and `guidelines/writing-style.md` to include `## Previews`.
- Added `skills/build/references/ui-previews.md` — skill-level guidance for the build flow.
- Added `tests/plugins/test-plan-previews.mjs` and updated `tests/plugins/test-build-plan-hub.mjs`.
- Shipped as plan-agent 9.20.0 (PR #651).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/scripts/plan-spec.mjs` | Previews section parsing | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Iframe embedding | Modified |
| `kit/plugins/plan-agent/scripts/plan-shell.mjs` | Previews in manifest | Modified |
| `kit/plugins/plan-agent/scripts/extract-plan-spec.mjs` | Previews extraction | Modified |
| `kit/plugins/plan-agent/scripts/rerender-plans.mjs` | Rerender support | Modified |
| `kit/plugins/plan-agent/scripts/backfill-plan-digests.mjs` | Digest support | Modified |
| `kit/plugins/plan-agent/guidelines/ui-previews.md` | Authoring guide | Created |
| `kit/plugins/plan-agent/guidelines/section-catalog.md` | Section catalog update | Modified |
| `kit/plugins/plan-agent/skills/build/references/ui-previews.md` | Build skill reference | Created |
| `tests/plugins/test-plan-previews.mjs` | Preview tests | Created |
| `.claude-plugin/marketplace.json` | Version bump to plan-agent 9.20.0 | Modified |

## How it works

A `## Previews` section in a plan file contains named preview blocks, each referencing either a file path (HTML, SVG, image) or an inline ```` ```html ```` fenced block. `plan-spec.mjs` parses these into preview objects with `name`, `source`, and `content` fields.

`build-plan-html.mjs` converts each preview to a `data:text/html;base64,...` URL and embeds it as an `<iframe>` inside the rendered plan HTML. The `data:` scheme was chosen explicitly over `sandbox="allow-scripts"` because the Claude desktop app does not support the `sandbox` attribute on iframes — `data:` URLs bypass that constraint while still isolating the embedded content from the page's origin.

This allows designs, prototypes, and screenshots to live inside the plan artifact itself rather than being linked externally. When the plan is shared, the previews travel with it.

## How to use it

Add a `## Previews` section to any plan file:

```markdown
## Previews

### Settings panel
```html
<div class="panel">...</div>
` `` `

### Component screenshot
![screenshot](./designs/settings-v2.png)
```

The section is optional; plans without it render identically to before.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |

<!-- generated:end -->

## References

- Plan: [add-plan-ui-previews.md](plans/add-plan-ui-previews.md)
