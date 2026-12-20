# Add the approach gate to build-proposal

> `build-proposal` now presents candidate approaches for the human to choose (Step 4b) before authoring, so the proposal is written around the chosen one.

<!-- generated:start -->

**Status:** Shipped 2026-09-13 **Plan:** [add-proposal-approach-gate.md](plans/add-proposal-approach-gate.md) **Type:** feature

## What shipped

- Inserted `Step 4b — Choose the approach (the second gate)` into `build-proposal/SKILL.md`: one recommendation-first `AskUserQuestion` with two to four candidates including a keep-the-current-approach baseline.
- Adjusted Step 3 (draft candidates), Step 5 (ask only what the chosen approach raises), the tier note (gate fires at Tier 1 and 2) and the guardrail count.
- Updated `artifact-shape.md` (side-by-side by candidate; Locked decisions opens with the pick) and `operating-principles.md` (eleventh principle).
- Documented the gate in the plugin README, root README and how-to guide.
- Added check 16 to `tests/plugins/test-build-proposal.sh`; bumped plan-agent to 9.18.0.

> See [CHANGELOG plan-agent v9.18.0](../kit/plugins/plan-agent/CHANGELOG.md#9180--build-proposal-chooses-an-approach-before-it-authors-2026-09-13) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-proposal/SKILL.md` | Step 4b inserted; Step 3, Step 5, the tier table note, and the guardrail count adjusted | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/references/artifact-shape.md` | Side-by-side compares candidates; Locked decisions opens with the pick; Tier 1 note | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/references/operating-principles.md` | eleventh principle; AskUserQuestion row names Step 4b | Modified |
| `kit/plugins/plan-agent/README.md` | build-proposal section: loop bullet and a Step 4b bullet | Modified |
| `README.md` | build-proposal row in the plan-agent skill table; generated Plugin Reference Table regenerated for the version | Modified |
| `docs/guides/how-to/plan-agent.md` | build-proposal "What happens" bullet | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.18.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 9.17.2 to 9.18.0 | Modified |
| `tests/plugins/test-build-proposal.sh` | check 16 pins the gate | Modified |

## How it works

The test was written first (check 16 asserts a `### Step 4b —` heading between Steps 4 and 5 naming `AskUserQuestion`, `(Recommended)`, the baseline and Locked decisions). `kit/plugins/plan-agent/skills/build-proposal/SKILL.md` now has `### Step 4b — Choose the approach (the second gate)` at line 242, and line 92 states both artifact-writing tiers pass it. The pick is recorded as the first Locked decision naming what it was chosen over, while rejected candidates stay in the Side-by-side.

The reference files `references/artifact-shape.md` and `references/operating-principles.md` carry the matching shape and principle changes. The plan's final step (rendering the plan HTML and rebuilding the index) is a generated-output step and is not checked here.

## How to use it

Frontmatter description: "Turns a vague idea into a decision-complete proposal. Researches web and codebase, separating established facts from open decisions. Use when the user floats an idea or asks should-we."

```
/plan-agent:build-proposal <idea> [--dir <path>] [--tier 0|1|2]
```
After research, expect one question choosing among candidate approaches before any further decision questions.

## Commit history

Commits touching the plan file and the shipped source paths (shared files such as `marketplace.json`, READMEs and CHANGELOGs excluded because every release touches them).

| SHA | Date | Subject |
| --- | ---- | ------- |
| `d164013` | 2026-12-14 | Fix stale paths and blocked shell patterns in project Claude config (#680) |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `daeaf31` | 2026-09-29 | docs: sync quick docs and changelog with eleven releases (#644) |
| `a2b4016` | 2026-09-13 | feat(plan-agent): build-proposal chooses an approach before it authors (9.18.0) (#634) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `28c3d70` | 2026-09-03 | fix(settings-sync): add marketplace step to install docs and stop false exec-bit failures (1.1.5) (#618) |
| `9f979d3` | 2026-09-02 | docs: sync README, quick docs, and changelog with the last seven releases (#615) |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-proposal-approach-gate.md](plans/add-proposal-approach-gate.md)
- Related docs: None found.
- Changelog: [CHANGELOG plan-agent v9.18.0](../kit/plugins/plan-agent/CHANGELOG.md#9180--build-proposal-chooses-an-approach-before-it-authors-2026-09-13)
