# Add the approach gate to build-proposal

> Insert a `Step 4b — Choose the approach` gate into `build-proposal` so the proposal is written around an approach the human selected.

<!-- generated:start -->

**Status:** Shipped 2026-09-13 **Plan:** [add-proposal-approach-gate.md](plans/add-proposal-approach-gate.md)
**Type:** feature

## What shipped

- A `### Step 4b — Choose the approach (the second gate)` in `build-proposal`: once research converges (Tier 1 and 2 only), one recommendation-first `AskUserQuestion` presents two to four candidate solutions, always including *keep the current approach*, and the proposal is authored around the pick. It is a lettered sub-step rather than a ninth step because a test pins exactly eight numbered steps.
- The pick is recorded as the first entry in Locked & resolved decisions, naming what it was chosen over, with rejected candidates kept in the Side-by-side table; at Tier 1, which omits those slots, it closes the Context section as one line. No new prompt slot was added (a dedicated slot would have touched the `prompt` skill and two slot tests).
- Step 3 now drafts candidate solutions beside the core finding, and Step 5 asks only the decisions the chosen approach raises.
- A new eleventh operating principle, *Choose the approach before authoring*, and a matching update to the guardrail count.
- Documentation and a structural check (check 16 in `tests/plugins/test-build-proposal.sh`), a README update, and a 9.18.0 version bump. `build-feature` was left untouched.

> See [CHANGELOG 9.18.0](../kit/plugins/plan-agent/CHANGELOG.md) (heading "9.18.0 — build-proposal chooses an approach before it authors") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-proposal/SKILL.md` | Skill instructions (Step 4b; Steps 3, 5, tier note, guardrails adjusted) | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/references/artifact-shape.md` | Artifact shape (candidate comparison, pick placement, Tier 1 note) | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/references/operating-principles.md` | Principles list (eleventh principle) | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin docs (`build-proposal` section) | Modified |
| `README.md` | `build-proposal` row and generated reference table | Modified |
| `docs/guides/how-to/plan-agent.md` | How-to guide "What happens" bullet | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (9.18.0) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (9.17.2 → 9.18.0; value has since moved on) | Modified |
| `tests/plugins/test-build-proposal.sh` | Check 16 pins the gate | Modified |
| `docs/plans/add-proposal-approach-gate.html` | Rendered plan HTML | Created |

## How it works

The plan was test-first: check 16 was added to `tests/plugins/test-build-proposal.sh` and expected to fail alone before the skill was edited. It asserts a `### Step 4b —` heading between Steps 4 and 5 whose body names `AskUserQuestion`, `(Recommended)`, the *keep the current approach* baseline, and Locked decisions, and that the two reference files carry the candidate comparison and the new principle.

In `kit/plugins/plan-agent/skills/build-proposal/SKILL.md`, Step 4b fires only after Step 4 signals convergence. The candidates come from Step 3, and the answer narrows Steps 5 and 6: Workstreams, Risks, and the Roadmap describe the pick alone, because a proposal that describes three approaches is a comparison the planning layer cannot execute.

`references/artifact-shape.md` makes the Side-by-side table dimension-by-candidate with a baseline column and has Locked decisions open with the pick. `references/operating-principles.md` now reads "The eleven operating principles", with principle 11 as the new one, and the SKILL's guardrail sentence counts eleven.

Documentation updates and the version bump followed. The plan's last step rendered the plan to HTML and rebuilt the plans index; `docs/plans/add-proposal-approach-gate.html` exists. `docs/guides/how-to/plan-agent.md` mentions the candidates but does not name "Step 4b".

## How to use it

Activation (from the `description` field): "Turns a vague idea into a decision-complete proposal. Researches web and codebase, separating established facts from open decisions. Use when the user floats an idea or asks should-we."

`argument-hint`: `<idea> [--dir <path>] [--tier 0|1|2]`

```text
/plan-agent:build-proposal add offline mode to the sync client
/plan-agent:build-proposal --tier 2 replace the queue backend
```

At Tier 1 and 2, expect one approach-selection question before any proposal content is authored.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `a2b40163` | 2026-09-13 | feat(plan-agent): build-proposal chooses an approach before it authors (9.18.0) (#634) |

<!-- generated:end -->

## References

- Plan: [add-proposal-approach-gate.md](plans/add-proposal-approach-gate.md)
- Related docs: [plan-agent how-to guide](guides/how-to/plan-agent.md)
- Changelog: [plan-agent CHANGELOG 9.18.0](../kit/plugins/plan-agent/CHANGELOG.md)
