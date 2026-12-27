# Reference the markdown spec in plan prompts and render Next Steps again

> Point derived prompts at the plan's markdown spec instead of the rendered HTML, cutting ~90% of token cost, and restore Next Steps card rendering.

<!-- generated:start -->

**Status:** Shipped 2026-07-13 **Plan:** [reference-md-spec-in-plan-prompts.md](plans/reference-md-spec-in-plan-prompts.md)
**Type:** feature

## What shipped

- Derived implement, goal, and workflow prompts now reference the plan's `.md` spec path instead of the larger rendered HTML file
- A `plan-md` meta tag and a Spec drawer row expose the spec path in every rendered plan
- The copy-button `buildImplementPrompt()` was rewritten to follow the markdown-first loop (edit spec, insert `[x]` markers, re-render HTML) instead of hand-editing HTML
- `## Next Steps` sections in plan specs now parse into collapsible cards with paste-ready prompts and Copy-prompt buttons in the rendered HTML
- A sidebar nav entry appears for Next Steps sections; specs without the section render neither card nor nav entry
- Bundled script copies under `kit/plugins/plan-agent/scripts/` were kept byte-identical to the canonical `scripts/` sources
- plan-agent bumped to 2.21.0

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/build-plan-html.mjs` | Main renderer — prompts use spec path, CLI passes real spec path | Modified |
| `scripts/lib/plan-spec.mjs` | Spec parser — parses Next Steps into a `nextSteps` key | Modified |
| `scripts/lib/plan-shell.mjs` | HTML shell — Next Steps chrome, nav entry, `plan-md` meta tag | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Byte-identical bundled copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Byte-identical bundled copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Byte-identical bundled copy | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.html` | Reference skeleton — plan-md meta, Spec row, markdown-first JS | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | Skeleton markdown — Next Steps bullet/fence syntax | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | Section docs — Next Steps catalog entry | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill docs — spec-path prompts, plan-md meta, Next Steps documented | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 2.21.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 2.20.0 → 2.21.0 | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Unit tests — spec-path prompt pins, Next Steps parse/render coverage | Modified |
| `tests/plugins/test-extractor-wiring.sh` | Smoke test — pins new self-contained copy-button JS | Modified |

## How it works

Before this change, the three derived prompts (implement, goal, workflow) all pointed at the plan's rendered `.html` file. Because the HTML includes CSS, JavaScript, and SVG chrome, it is 10–20× larger than the `.md` spec that actually encodes all progress state. The workflow prompt multiplied this cost by briefing every subagent with the full HTML.

The fix threads the spec path through the render pipeline as an `mdPath` option. The CLI reads the real spec path and passes it to the renderer; the renderer emits it as three `plan-implement`, `plan-goal`, and `plan-workflow` meta tags whose values end in `.md`, plus a `plan-md` meta tag and a Spec row in the More-ways drawer. Agents reading those prompts now load the smaller, authoritative spec rather than the derived HTML.

The copy-button `buildImplementPrompt()` was rewritten around the markdown-first loop: read the spec by path, insert `[x]` step markers, flip criteria to `- [x]`, set `status: completed`, then re-render the sibling HTML. The old instructions invited `checked`-attribute edits directly to the HTML, which contradicts the architecture's rule that the spec is the only source of truth.

The `## Next Steps` section parsing was added to `parseSpecMarkdown` as a `nextSteps` key returned beside `sections`, mirroring how `progress` is handled. Bullet items are parsed into summary/description/prompt triples; bullet-less content becomes prose. The extract → digest → parse → render round-trip over committed plans remains byte-stable because Next Steps travels outside `sections`.

The HTML shell and navigation were wired to render the Next Steps key as collapsible `<details>` items with Copy-prompt buttons, plus a filtered sidebar nav entry — using CSS, an icon, and a `copyPrompt()` function that were already present in the shell but never connected to this section. Specs that lack the section render neither card nor nav entry.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [reference-md-spec-in-plan-prompts.md](plans/reference-md-spec-in-plan-prompts.md)
