# Add outcome-driven goal prompt to implementation plans

> Adds an always-present goal prompt to every generated HTML plan — a third execution framing alongside implement and workflow — giving implementers latitude to pursue outcomes over mechanical step-following.

<!-- generated:start -->

**Status:** Shipped 2026-06-18 **Plan:** [add-goal-prompt-to-implementation-plan](plans/add-goal-prompt-to-implementation-plan.md)
**Type:** feature

## What shipped

- Added `<meta name="plan-goal">` tag, `.plan-goal` `<details>` block (purple tokens), and `copyGoal()` clipboard helper to `reference/SKELETON.html`
- Updated the `implementation-plan` SKILL.md contract: Step 2 always computes `{goal-prompt}`, Step 3 always emits the meta tag
- DOM order established as `implement → goal → workflow`, with goal row hidden in completed and print views
- Bumped `plan-agent` from `2.5.1` to `2.6.0` in `marketplace.json` with CHANGELOG entry and README mention
- Added `tests/plugins/test-goal-prompt.sh` with 6 assertions covering the full contract

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.html` | HTML skeleton — meta tag, goal block, CSS, helper | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill contract — goal-prompt computation and emission | Modified |
| `.claude-plugin/marketplace.json` | Version bump to 2.6.0 | Modified |
| `tests/plugins/test-goal-prompt.sh` | Smoke test — 6 assertions | Created |

## How it works

The `implementation-plan` skill generates HTML plan files from a skeleton template. Before this change the skeleton rendered two execution framings: an implement prompt (strict, in-session, step-by-step) and a conditional workflow prompt (parallel subagent orchestration). The goal prompt is a third framing — "Achieve this goal: … use the plan as reference, but optimize for the outcome" — that is always present, never gated on a flag or complexity heuristic.

The skeleton change adds three coordinated pieces: a `<meta name="plan-goal" content="{goal-prompt}">` tag in `<head>`, a collapsible `.plan-goal` `<details>` block between the implement row and the workflow block using the existing `--purple*` CSS tokens, and a `copyGoal()` clipboard helper that mirrors the existing `copyWorkflow()` function.

The SKILL.md contract change is what makes the skeleton change active: Step 2 now always computes `{goal-prompt}` from the plan's objective and path, and Step 3 always fills the `plan-goal` meta tag. Without the contract update the skeleton placeholder would remain unfilled in every generated plan.

The HTML Output Requirements section of SKILL.md lists `plan-goal` among the always-present meta tags, documents the `.plan-goal` element, and re-anchors the workflow bullet below it — establishing the canonical DOM order `implement → goal → workflow`. CSS hides the goal row on completed plans and in print mode, matching the existing behavior of the other two rows.

## How to use it

The goal prompt appears automatically in every newly generated HTML plan. Click the purple "Pursue as goal" disclosure to expand it and copy the prompt, then paste it into a new session to work toward the plan's outcome with implementation latitude.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-goal-prompt-to-implementation-plan](plans/add-goal-prompt-to-implementation-plan.md)
