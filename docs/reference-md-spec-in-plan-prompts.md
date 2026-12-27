# Reference the markdown spec in plan prompts and render Next Steps again

> Point the derived implement/goal/workflow prompts at the plan's markdown spec instead of the rendered HTML, and render the `## Next Steps` section into the HTML plan again.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [reference-md-spec-in-plan-prompts.md](plans/reference-md-spec-in-plan-prompts.md)
**Type:** feature

## What shipped

- `parseSpecMarkdown` parses `## Next Steps` into a `nextSteps` key beside `sections` (_Why:_ the extract → digest → parse round trip must stay byte-stable, so the section travels outside `sections`, as `progress` does).
- The renderer emits Next Steps as collapsible cards with Copy-prompt buttons and a filtered sidebar nav entry (_Why:_ legacy hand-written plans had this section, and the shell still shipped its CSS and JS; only the wiring was missing).
- The implement, goal, and workflow prompts point at the markdown spec path through a new `mdPath` option, a `plan-md` meta tag, and a Spec row in the drawer (_Why:_ the spec is 10–20× smaller than the rendered HTML, and the workflow prompt briefs every subagent with the file).
- The copy-button `buildImplementPrompt()` walks the markdown-first loop: edit the spec (`[x]` markers, `- [x]` criteria, `status: completed`), then re-render. It never hand-edits the HTML.
- `SKELETON.html`, `SKELETON.md`, `section-catalog.md`, and `SKILL.md` were updated, with tests, and plan-agent was bumped to 2.21.0.

> See [CHANGELOG 2.21.0](../kit/plugins/plan-agent/CHANGELOG.md#2210--prompts-reference-the-markdown-spec-next-steps-renders-again-2026-07-13) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/build-plan-html.mjs` | Renderer: prompts, `plan-md` meta, Next Steps card | Modified |
| `scripts/lib/plan-spec.mjs` | Spec parser (`nextSteps` key) | Modified |
| `scripts/lib/plan-shell.mjs` | Shell: Next Steps chrome, Spec row, implement prompt | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs`, `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs`, `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled copies | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.html` | Versioned HTML template | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | Markdown skeleton | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | Section catalog | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md`, `.claude-plugin/marketplace.json` | Release notes, version | Modified |
| `tests/plugins/test-build-plan-html.mjs`, `tests/plugins/test-extractor-wiring.sh` | Tests | Modified |
| `tests/plugins/test-humanized-skeleton.sh`, `tests/plugins/test-goal-prompt.sh` | Referenced verification tests | Found |

All planned paths exist in the current tree.

## How it works

`scripts/lib/plan-spec.mjs` returns `nextSteps` from `parseSpecMarkdown` (bullets become summary/description/prompt items; bullet-less content becomes prose). `scripts/lib/plan-shell.mjs` has the `plan-md` meta tag handling, the next-steps block, and the markdown-first implement prompt. `scripts/build-plan-html.mjs` passes the real spec path from the CLI, with a `.html` → `.md` fallback, and filters the nav entry when a spec has no Next Steps.

The bundled copies under `kit/plugins/plan-agent/scripts/` mirror the root sources, as a test enforces. `SKELETON.html` carries the same copy-button JS, which reads the spec by path with no repo-local script references. The implementation-plan docs describe the new behaviour.

Later releases built on this. Commits `f3be0249` (9.14.0–9.17.0) and `4ea52b92` (9.23.0) changed the same renderer and skeleton files, so the current code goes beyond what this plan shipped.

## How to use it

No new commands. Render a spec that contains `## Next Steps` and open the HTML:

```bash
node scripts/build-plan-html.mjs
node tests/plugins/test-build-plan-html.mjs
```

The Implement row and drawer prompts name the `.md` spec, and the drawer shows File/Path/Spec rows.

## Commit history

The repository history available here is shallow, so the original implementation commit is not visible.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b92` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [reference-md-spec-in-plan-prompts.md](plans/reference-md-spec-in-plan-prompts.md)
- Related docs: [make-plan-status-flows-md-first.md](make-plan-status-flows-md-first.md)
- Changelog: [plan-agent 2.21.0](../kit/plugins/plan-agent/CHANGELOG.md#2210--prompts-reference-the-markdown-spec-next-steps-renders-again-2026-07-13)
