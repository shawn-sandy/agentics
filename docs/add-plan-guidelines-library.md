# Ship the guidelines library and markdown-first authoring for implementation-plan

> Replace the implementation-plan skill's prescriptive HTML rulebook with a guidelines library and a markdown-spec pipeline rendered by `build-plan-html.mjs`.

<!-- generated:start -->

**Status:** Shipped 2026-07-12 **Plan:** [add-plan-guidelines-library.md](plans/add-plan-guidelines-library.md)
**Type:** feature

## What shipped

- A guidelines library under `skills/implementation-plan/guidelines/` — `planning-principles.md`, `section-catalog.md`, `right-sizing.md`, and `writing-style.md` — replacing the prescriptive "Required Structure" rulebook with advisory judgment loaded by progressive disclosure (guidelines carry the judgment, the spec carries the content, the renderer carries the presentation).
- `implementation-plan/SKILL.md` rewritten around the markdown-spec pipeline: explore, read guidelines, author a small markdown spec, render with `build-plan-html.mjs`, deliver. Workflow Steps 0–8 were kept, since issue ingestion, clarify, align, interview, tests, status gates, and the next-action menu orchestrate unchanged content.
- `reference/SKELETON.md` rewritten as the copyable spec starter in the parser's exact format (the old skeleton used headings the parser rejects).
- Two smoke tests repointed (`tests/plugins/test-goal-prompt.sh`, `tests/plugins/test-resources-section.sh`) because they had pinned placeholder prose the renderer now owns.
- README structure tree and component section updated, a CHANGELOG entry added, and plan-agent bumped to 2.19.0 in the marketplace.

> See [CHANGELOG 2.19.0](../kit/plugins/plan-agent/CHANGELOG.md) (heading "2.19.0 — Guideline-driven plan authoring (Phase 2)") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/planning-principles.md` | Guideline: falsifiable done, what/why/verify, scope | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | Guideline: section menu and exact spec syntax | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/right-sizing.md` | Guideline: depth profiles and calibration | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/writing-style.md` | Guideline: tone and plain-language rules | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | Spec starter | Modified |
| `tests/plugins/test-goal-prompt.sh` | Goal-prompt contract smoke test | Modified |
| `tests/plugins/test-resources-section.sh` | Resources-guidance smoke test | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin docs | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (2.19.0 entry) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (2.19.0 bump; version has since moved on) | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Renderer round-trip smoke test named in Tests | Modified (existing) |
| `tests/plugins/test-step8-review-option.sh` | Step 8 menu contract test named in Tests | Modified (existing) |

The `guidelines/` directory has since gained `red-green-verify.md` and `ui-previews.md` from later plans; they are not part of this plan.

## How it works

Four guideline documents were authored first. `section-catalog.md` states the exact syntax `parseSpecMarkdown()` accepts: an optional YAML frontmatter block, then `# Plan: <title>`, then `##` section blocks matched literally. The other three carry planning principles, right-sizing profiles, and writing style.

`kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` now instructs the agent to author a markdown spec and render it with `node "${CLAUDE_PLUGIN_ROOT}/scripts/build-plan-html.mjs" <plan>.md -o <plan>.html`; the renderer computes everything derivable from the spec. The workflow steps and Step 8 menu were left intact (the plan's Step 8 contract tests still cover them).

`reference/SKELETON.md` is the spec starter with frontmatter keys, the `# Plan:` title, and `Why:`/`Verify:` step markers in the parser's format. It has since gained later keys (for example a `glance:` line), so it reflects later plans too.

The test updates were mechanical: the two shell tests grepped the old SKILL for placeholders such as `{goal-prompt}`, which the renderer now owns, so they were repointed at the derived goal-prompt contract and the guidelines/skeleton.

## How to use it

`argument-hint` of the current skill: `<issue-url|#n> | <plan.md> | <objective> [--quick] [--no-clarify] [--no-align] [--no-interview] [--workflow] [--tdd|--no-tdd] [--from-prompt <path>] [--type feature|fix|refactor|docs|chore] [--template default] [--dir <path>] [--priority low|medium|high|critical]`

Activation (from the `description` field): "Generates HTML implementation-plan documents. Produces a self-contained .html plan file with steps, acceptance criteria, and metadata. Use when the user asks to create or generate an HTML plan file."

Render a spec by hand:

```bash
node kit/plugins/plan-agent/scripts/build-plan-html.mjs docs/plans/<plan>.md -o docs/plans/<plan>.html
```

## Commit history

The plan's window (2026-07-12 to today, since the plan has no `modified` date) returned 14 commits, all after the repository's history begins (2026-08-30); none is the original implementing commit. Several touch these paths for later, unrelated plans.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b92` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c315692` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `417a9579` | 2026-09-26 | feat(plan-agent): offer prototype and design canvas together in Step 8 (9.19.0) (#640) |
| `19a9ae83` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `a2b40163` | 2026-09-13 | feat(plan-agent): build-proposal chooses an approach before it authors (9.18.0) (#634) |
| `77aa33e8` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `43a7fd92` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `3263bbc9` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `37cc6073` | 2026-08-30 | docs(plan-agent): reconcile skill total and dispatch hook count (9.10.2) (#612) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-plan-guidelines-library.md](plans/add-plan-guidelines-library.md)
- Related docs: [plan-generation-from-markdown-guidelines.md](proposals/plan-generation-from-markdown-guidelines.md)
- Changelog: [plan-agent CHANGELOG 2.19.0](../kit/plugins/plan-agent/CHANGELOG.md)
