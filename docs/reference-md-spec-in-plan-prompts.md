# Reference the markdown spec in plan prompts and render Next Steps again

> Point the derived implement/goal/workflow prompts at the plan's markdown spec instead of the rendered HTML, and render the `## Next Steps` section into the HTML plan again.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [reference-md-spec-in-plan-prompts.md](plans/reference-md-spec-in-plan-prompts.md)
**Type:** feature

## What shipped

- `parseSpecMarkdown` parses `## Next Steps` into a `nextSteps` key beside `sections` (items of summary / description / prompt, or prose), keeping the extract → digest → parse round trip byte-stable.
- The renderer emits Next Steps as collapsible cards with Copy-prompt buttons and a filtered sidebar nav entry.
- The implement, goal and workflow prompts now name the `.md` spec path (new `mdPath` render option, `.html` → `.md` fallback), exposed as a `plan-md` meta tag and a Spec drawer row.
- The copy-button `buildImplementPrompt()` walks the markdown-first loop (edit the spec — `[x]` markers, `- [x]` criteria, `status: completed` — then re-render) and forbids hand-editing the HTML.
- `SKELETON.html`, `SKELETON.md`, `section-catalog.md` and `SKILL.md` were updated; bundled copies synced; plan-agent shipped 2.21.0.


> See [CHANGELOG v2.21.0](../kit/plugins/plan-agent/CHANGELOG.md#2210--prompts-reference-the-markdown-spec-next-steps-renders-again-2026-07-13) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `scripts/build-plan-html.mjs` | Renderer: spec-path prompts, plan-md meta, Next Steps card | Modified |
| `scripts/lib/plan-spec.mjs` | Parser: `nextSteps` key | Modified |
| `scripts/lib/plan-shell.mjs` | Shell: next-steps chrome, `nextStepsBlock`, markdown-first prompt | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Bundled copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled copy | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.html` | Versioned HTML template | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | Markdown skeleton (Next Steps syntax) | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | Section catalog | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 2.21.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 2.20.0 → 2.21.0 | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Prompt, meta and Next Steps coverage | Modified |
| `tests/plugins/test-extractor-wiring.sh` | Pins self-contained copy-button JS | Modified |

## How it works

**Parsing.** `scripts/lib/plan-spec.mjs` returns `nextSteps` outside `sections` (as `progress` does), so committed plans still round-trip. Its doc comment describes the shape `{ items: [{ summary, desc, prompt }], prose }`.

**Rendering.** `scripts/lib/plan-shell.mjs` reuses the CSS, icon and `copyPrompt()` JS that the shell never dropped; the new wiring is the `nextStepsBlock` template plus a nav filter, so specs without the section render neither card nor nav entry.

**Prompts.** `renderPlanHtml(..., { fileName, planPath, mdPath, today, repo })` in `scripts/build-plan-html.mjs` computes `specPath = mdPath || planPath with .html→.md`, used by the `plan-implement`, `plan-goal` and `plan-workflow` metas. The workflow prompt briefed every subagent with the file, so the saving multiplies there.

**Copy-button prompt.** The browser-side `buildImplementPrompt()` is in `reference/SKELETON.html` and the shell, pinned by `tests/plugins/test-extractor-wiring.sh`.

**Follow-ups.** The plan's Next Steps (extracting Next Steps from legacy HTML plans; rendering Unresolved Questions and Resources) are listed in the plan itself.
## How to use it

Run the renderer on a spec containing `## Next Steps`:

```text
node scripts/build-plan-html.mjs <spec>.md
```
The drawer then shows File / Path / Spec rows and the Next Steps card expands to a paste-ready prompt with a Copy button.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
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

- Plan: [reference-md-spec-in-plan-prompts.md](plans/reference-md-spec-in-plan-prompts.md)
- Related docs: [`make-plan-status-flows-md-first`](make-plan-status-flows-md-first.md)
- Changelog: [CHANGELOG v2.21.0](../kit/plugins/plan-agent/CHANGELOG.md#2210--prompts-reference-the-markdown-spec-next-steps-renders-again-2026-07-13)
