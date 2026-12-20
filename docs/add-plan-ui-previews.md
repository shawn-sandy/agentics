# Put live UI previews inside every plan that changes UI

> Plans get an optional `## Previews` section of self-contained HTML blocks that render as isolated, interactive previews; `build` treats them as the structure target.

<!-- generated:start -->

**Status:** Shipped 2026-10-13 **Plan:** [add-plan-ui-previews.md](plans/add-plan-ui-previews.md) **Type:** feature

## What shipped

- Added `## Previews` parsing to `scripts/lib/plan-spec.mjs` (shared splitter with Next Steps; `extractPreviews()`, `previewsMarkdown()`, extended `buildDigest`).
- Rendered previews as sandboxed iframes with step chips, a nav entry and theme sync.
- Routed `extract-plan-spec`, `rerender-plans` and `backfill-plan-digests` through the new argument and synced the bundled copies.
- Added a golden fixture (`no-previews.md`/`.html`) proving preview-less plans render unchanged, plus `test-plan-previews.mjs` and a hub-bundling case.
- Wrote the `ui-previews.md` authoring guideline, catalog and writing-style entries, and `implementation-plan` Step 2 authoring when UI signals are present.
- Added `build/references/ui-previews.md` and the `build` hook that loads it when a spec has `## Previews`.
- Bumped plan-agent to 9.20.0.

> See [CHANGELOG plan-agent v9.20.0](../kit/plugins/plan-agent/CHANGELOG.md#9200--plans-that-change-ui-carry-live-previews-2026-10-13) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-spec.mjs` | parse `## Previews` through a splitter shared with Next Steps; `extractPreviews()`, `previewsMarkdown()`, `buildDigest(sections, nextSteps, previews) | Modified |
| `scripts/build-plan-html.mjs` | render the Previews section, step chips, nav entry, theme-sync script | Modified |
| `scripts/lib/plan-shell.mjs` | previews` chrome and nav entry, `previewsBlock()`, preview chip in `stepCard() | Modified |
| `scripts/extract-plan-spec.mjs` | derive the spec with `specMarkdown(…, extractPreviews(html))`, and skip a legacy embedded digest on a page with previews | Modified |
| `scripts/rerender-plans.mjs` | carry previews through a re-render | Modified |
| `scripts/backfill-plan-digests.mjs` | carry previews into the digest | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | byte-identical copy | Modified |
| `kit/plugins/plan-agent/scripts/extract-plan-spec.mjs` | byte-identical copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | byte-identical copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | byte-identical copy | Modified |
| `tests/fixtures/plan-previews/no-previews.md` | preview-less spec for the golden render | Created |
| `tests/fixtures/plan-previews/no-previews.html` | golden captured before the renderer changes | Created |
| `tests/plugins/test-plan-previews.mjs` | parse, render, round-trip, and golden cases | Created |
| `tests/plugins/test-build-plan-hub.mjs` | a preview survives hub bundling | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/ui-previews.md` | authoring contract and one worked example | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | ## Previews` entry | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/writing-style.md` | Previews blocks are the one place HTML belongs in a spec | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | author previews in Step 2 when UI signals are present | Modified |
| `kit/plugins/plan-agent/skills/build/references/ui-previews.md` | the structure-target rule | Created |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | load the reference when the spec has `## Previews | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 9.19.1 → 9.20.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.20.0 entry | Modified |
| `kit/plugins/plan-agent/README.md` | Previews in Features | Modified |
| `README.md` | plan-agent row of the Plugin Reference Table, by scripts/build-readme-table.mjs | Modified |

## How it works

The plan was organised in lanes (renderer, skills, lead) and phases (RED, GREEN, VERIFY). In RED the golden `tests/fixtures/plan-previews/no-previews.html` was captured from the unmodified renderer, so GREEN could prove byte-identical output for preview-less specs.

The renderer changes live in `scripts/lib/plan-spec.mjs`, `scripts/lib/plan-shell.mjs` (`previewsBlock()`, preview chip in `stepCard()`) and `scripts/build-plan-html.mjs`, with byte-identical copies under `kit/plugins/plan-agent/scripts/`. A preview is embedded as a `data:` URL in an iframe, which keeps it in an opaque origin.

On the skills lane, `implementation-plan/guidelines/ui-previews.md` defines when previews are authored and the authoring contract, while `build/references/ui-previews.md` tells `build` to build tagged steps to the preview's structure, states and copy without editing the preview. The VERIFY phase steps (running `bash scripts/verify.sh`, a browser check of sandboxing, and an artifact republish) are runtime activities with no file evidence here; this doc does not claim their results.

## How to use it

Add to a spec:

```markdown
## Previews
- Label (step 3)
  ```html
  <!doctype html><html>...</html>
  ```
```
Authoring is automatic in `/plan-agent:implementation-plan` when the plan carries UI signals; `/plan-agent:build` loads `references/ui-previews.md` when the spec has `## Previews`.

## Commit history

Commits touching the plan file and the shipped source paths (shared files such as `marketplace.json`, READMEs and CHANGELOGs excluded because every release touches them).

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b9` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c31569` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `417a957` | 2026-09-26 | feat(plan-agent): offer prototype and design canvas together in Step 8 (9.19.0) (#640) |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b8cfa1f` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f10` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `22e2280` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-plan-ui-previews.md](plans/add-plan-ui-previews.md)
- Related docs: None found.
- Changelog: [CHANGELOG plan-agent v9.20.0](../kit/plugins/plan-agent/CHANGELOG.md#9200--plans-that-change-ui-carry-live-previews-2026-10-13)
