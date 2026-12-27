# Ship the guidelines library and markdown-first authoring for implementation-plan

> Plan authors stop hand-typing HTML: the agent writes a markdown spec guided by a judgment-based guidelines library, and a bundled script renders the plan.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-plan-guidelines-library.md](plans/add-plan-guidelines-library.md) **Type:** feature

## What shipped

- Authored four guideline documents under `skills/implementation-plan/guidelines/` (planning principles, section catalog, right-sizing, writing style), loaded by progressive disclosure.
- Rewrote `implementation-plan/SKILL.md` around explore → read guidelines → author spec → render → deliver, keeping workflow Steps 0–8.
- Rewrote `reference/SKELETON.md` as a copyable spec starter in the parser's exact format.
- Repointed `test-goal-prompt.sh` and `test-resources-section.sh` away from retired placeholder prose.
- Bumped plan-agent to 2.19.0 with a CHANGELOG entry and README updates.

> See [CHANGELOG plan-agent v2.19.0](../kit/plugins/plan-agent/CHANGELOG.md#2190--guideline-driven-plan-authoring-phase-2-2026-07-12) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/planning-principles.md` | falsifiable done, what/why/verify, scope discipline | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | section menu with purpose, triggers, and exact spec syntax | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/right-sizing.md` | minimal/standard/deep depth profiles and calibration table | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/writing-style.md` | tone and plain-language rules moved out of the workflow doc | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | rewritten around explore, read guidelines, author spec, render, deliver | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | now the copyable spec starter in the parser's exact format | Modified |
| `tests/plugins/test-goal-prompt.sh` | SKILL assertion checks the derived goal-prompt contract, not a placeholder | Modified |
| `tests/plugins/test-resources-section.sh` | Resources guidance assertion repointed to the guidelines and spec skeleton | Modified |
| `kit/plugins/plan-agent/README.md` | structure tree and component section reflect the pipeline | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 2.19.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent bumped to 2.19.0, description updated | Modified |

## How it works

The prescriptive "Required Structure" HTML rulebook was replaced by advisory guidance in `kit/plugins/plan-agent/skills/implementation-plan/guidelines/`: `planning-principles.md`, `section-catalog.md` (section menu with exact spec syntax, kept in line with `parseSpecMarkdown()`), `right-sizing.md` and `writing-style.md`.

`SKILL.md` now has the agent author a markdown spec and render it with the bundled `build-plan-html.mjs`, while the surrounding workflow (issue ingestion, clarify, interview, status gates, Step 8 menu) was preserved. `reference/SKELETON.md` uses headings the renderer's parser accepts, fixing the old skeleton that would have produced unparseable specs.

Later work extended these files in place (phases, previews, lanes, Done-when), so they are a superset of what the plan describes; `section-catalog.md` and `right-sizing.md` in particular carry later entries.

## How to use it

Invoke `/plan-agent:implementation-plan <objective>`; the skill reads the guidelines, writes `docs/plans/<slug>.md` as a markdown spec, and renders it to HTML with `scripts/build-plan-html.mjs`.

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
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-plan-guidelines-library.md](plans/add-plan-guidelines-library.md)
- Related docs: None found.
- Changelog: [CHANGELOG plan-agent v2.19.0](../kit/plugins/plan-agent/CHANGELOG.md#2190--guideline-driven-plan-authoring-phase-2-2026-07-12)
