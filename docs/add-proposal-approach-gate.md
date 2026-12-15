# Add Proposal Approach Gate

> Adds `Step 4b — Choose the approach` to `build-proposal`, requiring a structured approach decision before the proposal body is authored.

<!-- generated:start -->

**Status:** Shipped 2026-09-13  **Plan:** [add-proposal-approach-gate.md](plans/add-proposal-approach-gate.md)
**Type:** feature

## What shipped

- Updated `build-proposal/SKILL.md` to insert Step 4b between problem framing and proposal authoring — the step presents two to four candidate approaches, asks the user to select one, and records the choice before proceeding.
- Added `build-proposal/references/artifact-shape.md` — describes the visual shape each approach type produces (feature list, comparison table, decision matrix, etc.).
- Updated `build-proposal/references/operating-principles.md` to include the approach-selection rationale.
- Updated `kit/plugins/plan-agent/README.md` and `docs/guides/how-to/plan-agent.md` to document the new step.
- Added check 16 to `tests/plugins/test-build-proposal.sh` to verify Step 4b fires.
- Bumped plan-agent to 9.18.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-proposal/SKILL.md` | Adds Step 4b | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/references/artifact-shape.md` | Approach-shape reference | Created |
| `kit/plugins/plan-agent/skills/build-proposal/references/operating-principles.md` | Principles update | Modified |
| `kit/plugins/plan-agent/README.md` | Documents new step | Modified |
| `docs/guides/how-to/plan-agent.md` | How-to guide update | Modified |
| `tests/plugins/test-build-proposal.sh` | Check 16 | Modified |
| `.claude-plugin/marketplace.json` | Version bump to plan-agent 9.18.0 | Modified |

## How it works

Before this change, `build-proposal` moved from problem framing directly into writing a proposal body. This produced proposals that felt predetermined — the approach was baked into the framing rather than surfaced as a choice. Step 4b makes the approach decision explicit: the skill generates two to four distinct approaches (e.g., "build from scratch", "extend existing component X", "adopt third-party library Y"), presents them with a one-paragraph trade-off summary each, and waits for the user to choose.

`references/artifact-shape.md` ties each approach type to a visual artifact shape — a feature-list artifact looks different from a comparison-table artifact — so the model can begin laying out the proposal body as soon as the approach is selected.

The step is a gate, not a suggestion: the skill does not proceed to authoring until an approach is confirmed, preventing the common failure mode of a proposal that implicitly commits to one approach without acknowledging the alternatives.

## How to use it

The gate fires automatically during any `build-proposal` run. No configuration is needed. After Step 4a (problem framing), the skill pauses and presents the candidate approaches for selection.

```
/plan-agent:build-proposal "migrate auth to Clerk"
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `a2b4016` | 2026-09-13 | feat(plan-agent): build-proposal chooses an approach before it authors (9.18.0) (#634) |

<!-- generated:end -->

## References

- Plan: [add-proposal-approach-gate.md](plans/add-proposal-approach-gate.md)
