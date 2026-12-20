# Stop paying 10,776 words for guidance nobody reads yet

> Split five monolithic `plan-agent` skills into SKILL.md cores under 600 words, with the mechanics moved to `references/` files loaded on demand.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
**Type:** refactor

## What shipped

- `build`, `finalize-plan`, `documenting-plans`, `plan-status` and `setup-sites` each now have a core under 600 words (current counts: 573, 554, 432, 529, 444) plus `references/*.md` files linked from the core.
- `build`'s no-plan Step 1b contract moved to `references/author-plan-chain.md`, and the three completion gates to `references/completion-gates.md`.
- `finalize-plan`'s `--all` sweep, `plan-status`'s bulk mode and `setup-sites`' scaffold blocks each moved into their own reference file.
- Redundant Tables of Contents were dropped in favour of the linked step list.
- Added `tests/plugins/test-progressive-disclosure.sh` (word ceiling plus link integrity in both directions) and taught `test-build-skill.sh`, `test-finalize-all-flag.sh` and `test-setup-sites.sh` to resolve headings across the split.
- plan-agent bumped from 7.5.0 to 7.6.0.

> See [plan-agent CHANGELOG 7.6.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Skill core | Modified |
| `kit/plugins/plan-agent/skills/build/references/{invocation,resolve-plan,author-plan-chain,completion-gates}.md` | Skill references | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Skill core | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/{resolve-and-modes,sweep-mode,evidence-analysis,write-completions}.md` | Skill references | Created |
| `kit/plugins/plan-agent/skills/documenting-plans/SKILL.md` | Skill core | Modified |
| `kit/plugins/plan-agent/skills/documenting-plans/references/{resolve-and-preconditions,gather-evidence,doc-template}.md` | Skill references | Created |
| `kit/plugins/plan-agent/skills/plan-status/SKILL.md` | Skill core | Modified |
| `kit/plugins/plan-agent/skills/plan-status/references/{single-file-flow,bulk-mode,type-classification}.md` | Skill references | Created |
| `kit/plugins/plan-agent/skills/setup-sites/SKILL.md` | Skill core | Modified |
| `kit/plugins/plan-agent/skills/setup-sites/references/{preflight,scaffold,enable-and-verify}.md` | Skill references | Created |
| `tests/plugins/test-progressive-disclosure.sh` | Objective test | Created |
| `tests/plugins/test-build-skill.sh` | Behavior-preservation test | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | Behavior-preservation test | Modified |
| `tests/plugins/test-setup-sites.sh` | Behavior-preservation test | Modified |
| `.github/workflows/check-plugin-versions.yml` | Planned named CI step for the new test | Missing (no step names `test-progressive-disclosure.sh`; suite runs via `bash tests/run-all.sh`) |
| `.claude-plugin/marketplace.json` | Version bump | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 7.6.0 entry (line 2594) | Modified |

All planned reference files exist. `build/references/` has since grown (`design-spec.md`, `dispatch-lanes.md`, `implement-workflow.mjs`, `phase-checkpoints.md`, `re-render.md`, `ui-previews.md`) through later releases.

## How it works

Each core now holds the trigger, arguments and step names, and each step links to its reference file. The pattern copies the existing `implementation-plan` skill, which reads guideline files only when a step calls for them. `build`'s Step 1b alone was about 60 lines paid on every invocation but used only when no plan is named; it now lives in `author-plan-chain.md`.

The objective test counts words with Python rather than `wc -w` because locale changes how GNU `wc` counts em dashes and arrows. It also checks every reference file on disk is linked from its core and every referenced path resolves. The three behavioral tests keep their phrase assertions but search `SKILL.md` and `references/` for the owning heading. Descriptions were left byte-identical to guard triggering.

The `documenting-plans` skill used to produce this very document is one of the five: its core links `resolve-and-preconditions.md`, `gather-evidence.md` and `doc-template.md`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `3263bbc` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
- Related docs: [split-remaining-plugin-skills.md](split-remaining-plugin-skills.md), [remove-skill-process-imperatives.md](remove-skill-process-imperatives.md)
- Changelog: [plan-agent 7.6.0](../kit/plugins/plan-agent/CHANGELOG.md)
