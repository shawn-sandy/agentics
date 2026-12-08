# Ship the guidelines library and markdown-first authoring for implementation-plan

> Replace the implementation-plan skill's prescriptive HTML rulebook with a four-document guidelines library so the agent authors a Markdown spec rendered by the bundled build-plan-html.mjs.

<!-- generated:start -->

**Status:** Shipped 2026-07-12 **Plan:** [add-plan-guidelines-library](plans/add-plan-guidelines-library.md)
**Type:** feature

## What shipped

- Created four guideline documents under `skills/implementation-plan/guidelines/`: `planning-principles.md`, `section-catalog.md`, `right-sizing.md`, and `writing-style.md`.
- Rewrote `implementation-plan/SKILL.md` around the markdown-spec pipeline: explore, read guidelines, author spec, render with `build-plan-html.mjs`, deliver.
- Rewrote `reference/SKELETON.md` as the copyable spec starter in the parser's exact section format.
- Updated `tests/plugins/test-goal-prompt.sh` and `tests/plugins/test-resources-section.sh` to match the new spec-driven contract.
- Bumped plan-agent to 2.19.0 in marketplace.json with a matching CHANGELOG entry.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/planning-principles.md` | Falsifiable-done rules, what/why/verify structure | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | Section menu with purpose, triggers, and spec syntax | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/right-sizing.md` | Depth profiles and calibration table | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/writing-style.md` | Tone and plain-language rules | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill definition — rewritten for markdown pipeline | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | Copyable spec starter | Modified |
| `tests/plugins/test-goal-prompt.sh` | Smoke test for goal-prompt contract | Modified |
| `tests/plugins/test-resources-section.sh` | Smoke test for Resources guidance | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin documentation | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |

## How it works

Before this change, `implementation-plan/SKILL.md` instructed the agent to copy a 2,015-line HTML skeleton and fill placeholders by hand — roughly 60k tokens of pure mechanics per plan run. The guidelines library inverts this: guidelines carry judgment, the spec carries content, and the renderer (`build-plan-html.mjs`, shipped in plan-agent 2.18.0) carries presentation.

The four guideline documents form a progressive-disclosure library. `planning-principles.md` defines what a good plan looks like — falsifiable done criteria, what/why/verify structure for each step, scope discipline. `section-catalog.md` is the syntax reference: every section the renderer understands, when each earns its place, and the exact heading format. `right-sizing.md` provides three depth profiles (minimal, standard, deep) and a calibration table so the author picks the right one. `writing-style.md` holds tone rules moved out of the workflow document.

`SKILL.md` now follows a five-stage pipeline: explore the codebase, read the relevant guidelines, author the markdown spec, render it with `node kit/plugins/plan-agent/scripts/build-plan-html.mjs`, and deliver the rendered HTML. The workflow steps (issue ingestion, clarify, align, interview, tests, status gates, Step 8 menu) are unchanged — only the authoring medium changed.

`reference/SKELETON.md` was rewritten because the old skeleton used headings the renderer's `parseSpecMarkdown` parser rejects. The new skeleton uses the exact section headings and step markers from `section-catalog.md`, so copying it produces a parseable spec immediately.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-plan-guidelines-library](plans/add-plan-guidelines-library.md)
