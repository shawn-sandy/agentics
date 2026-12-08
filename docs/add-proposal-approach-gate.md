# Add the approach gate to build-proposal

> Insert a `Step 4b — Choose the approach` gate into `build-proposal` so the skill presents candidate solutions for selection and writes the proposal around the chosen one.

<!-- generated:start -->

**Status:** Shipped 2026-09-13 **Plan:** [add-proposal-approach-gate](plans/add-proposal-approach-gate.md)
**Type:** feature

## What shipped

- Inserted `### Step 4b — Choose the approach (the second gate)` into `build-proposal/SKILL.md` after Step 4: one recommendation-first `AskUserQuestion` with two to four candidates including the baseline, pick recorded as the first Locked decision, rejected alternatives kept in the Side-by-side, Steps 5 and 6 scoped to the pick.
- Updated Step 3 to draft candidate solutions alongside the core finding; updated Step 5 to ask only questions the chosen approach raises; updated the tier table to fire Step 4b at Tier 1 and Tier 2; updated the guardrail count to eleven.
- Updated `references/artifact-shape.md`: Side-by-side now compares candidates by dimension with the baseline column; Locked decisions opens with the pick.
- Updated `references/operating-principles.md`: principle 11 "Choose the approach before authoring"; AskUserQuestion row names Step 4b.
- Updated plugin README build-proposal section, root README build-proposal row, and `docs/guides/how-to/plan-agent.md`.
- Added check 16 to `tests/plugins/test-build-proposal.sh` pinning the gate.
- Bumped plan-agent to 9.18.0; added CHANGELOG entry; regenerated root README Plugin Reference Table.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-proposal/SKILL.md` | Skill definition — Step 4b, Step 3/5/tier adjustments | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/references/artifact-shape.md` | Side-by-side and Locked decisions format | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/references/operating-principles.md` | Principle 11, AskUserQuestion row | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin documentation | Modified |
| `README.md` | Root Plugin Reference Table | Modified |
| `docs/guides/how-to/plan-agent.md` | How-to guide | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |
| `tests/plugins/test-build-proposal.sh` | Check 16 — gate contract | Modified |

## How it works

Before this change, `build-proposal` ran an 8-step loop (Frame, Confirm, Research, Synthesize, Separate facts from decisions, Resolve decisions, Author, Deepen, Converge). Step 3 collapsed research into a single core finding; Step 5 then asked per-decision questions. The human never picked between whole approaches — the proposal was written around whichever solution the synthesis happened to favour.

The gate is a lettered sub-step following the `Step 1b` precedent, not a ninth numbered step, because `tests/plugins/test-build-proposal.sh` check 6 asserts exactly eight `### Step [1-8] —` headings.

The pick rides in the existing `{{LOCKED_DECISIONS}}` and `{{COMPARISON_TABLE}}` slots of the saved prompt template, adding no new slot. At Tier 1 (which omits both slots) the pick is recorded as the closing line of `{{CONTEXT}}`. This design was chosen over a dedicated `OPTIONS_CONSIDERED` slot (which would have touched the prompt skill and two slot tests) and over folding the menu into Step 5 (which would have buried the approach choice among per-decision questions).

The *keep the current approach* baseline is always one candidate, so the menu never collapses to a single option and needs no escape hatch. Step 3 now drafts candidates alongside the core finding; Step 5 asks only questions the chosen approach raises, so rejected candidates do not generate irrelevant follow-up questions. The Side-by-side table in `artifact-shape.md` now compares candidates dimension by dimension with the baseline column, and Locked decisions opens with the pick and names what it was chosen over.

## How to use it

```text
# Run build-proposal — Step 4b now presents candidate approaches
/plan-agent:build-proposal
```

At Tier 1 or Tier 2, after research is complete, the skill presents two to four candidate solutions in a recommendation-first question. The selected approach becomes the first Locked decision; the proposal is authored only for that approach.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `a2b4016` | 2026-09-13 | feat(plan-agent): build-proposal chooses an approach before it authors (9.18.0) (#634) |

<!-- generated:end -->

## References

- Plan: [add-proposal-approach-gate](plans/add-proposal-approach-gate.md)
