# Add outcome-driven goal prompt to implementation plans

> The `plan-agent:implementation-plan` skill renders two copy-paste prompts on every generated HTML plan: an implement prompt and a conditional workflow prompt.

<!-- generated:start -->

**Status:** Shipped 2026-06-18 **Plan:** [add-goal-prompt-to-implementation-plan.md](plans/add-goal-prompt-to-implementation-plan.md)
**Type:** feature

## What shipped

- A third, always-present execution prompt on every generated HTML plan — the outcome-driven goal prompt ("pursue the plan's outcome rather than mechanically follow its steps"). No flag or heuristic gates it.
- Skeleton changes in `SKELETON.html`: a `plan-goal` meta tag, a collapsible `.plan-goal` block placed between the implement row and the workflow block, and a `copyGoal()` clipboard helper mirroring `copyWorkflow()`. (The skeleton is the single source every plan is filled from.)
- A `SKILL.md` contract update: Step 2 computes the goal prompt, Step 3 always emits the `plan-goal` meta tag, and the HTML output requirements document the element. (The skeleton change is inert unless the contract tells the model to fill it.)
- A "Goal prompt" README bullet, a `2.6.0` CHANGELOG entry and version bump.
- A smoke test, `tests/plugins/test-goal-prompt.sh`, covering meta tag, markup/wiring, print/completed hiding, DOM order, and the SKILL.md contract.

> See [CHANGELOG 2.6.0](../kit/plugins/plan-agent/CHANGELOG.md#260--outcome-driven-goal-prompt-on-every-html-plan-2026-06-18) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.html` | HTML plan template carrying the meta tag, `.plan-goal` block, and `copyGoal()` | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill contract (Steps 2/3 and HTML output requirements) | Modified |
| `kit/plugins/plan-agent/README.md` | Documents the "Goal prompt" feature | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | `2.6.0` entry | Modified |
| `.claude-plugin/marketplace.json` | Version bump (`2.5.1` → `2.6.0` in the plan) | Modified |
| `tests/plugins/test-goal-prompt.sh` | Smoke test | Created |

## How it works

`SKELETON.html` contains `plan-goal` eleven times (meta tag, CSS, markup) and defines `copyGoal(btn)`; the copy button uses `onclick="copyGoal(this)"`. `SKILL.md` references `plan-goal` in its Step 3 and output-requirements text.

The wording of the prompt has changed since the plan. The plan described "Achieve this goal: …"; commits `77aa33e8` (9.17.2, lead with "Goal:") and `19a9ae83` (9.18.1, lead with `/goal`) changed it, and the README now describes a `/goal <condition>` prompt that names both end states (plan completed, or only user-blocked checks remain and the plan stays in-progress). When a workflow prompt is also emitted, the goal section is relabelled "Pursue as goal — optimize for the outcome, in parallel". The structure (meta tag, collapsible row, always present) matches the plan.

## How to use it

No invocation is needed: every plan produced by `/plan-agent:implementation-plan` includes a collapsible "Pursue as goal" row with a Copy button, alongside the implement and (when applicable) workflow prompts. Paste the copied prompt into a session to pursue the outcome with latitude to deviate from the steps.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `19a9ae83` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e8` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_This clone's history begins 2026-08-30, so the original 2.6.0 commit is not visible._

<!-- generated:end -->

## References

- Plan: [add-goal-prompt-to-implementation-plan.md](plans/add-goal-prompt-to-implementation-plan.md)
- Related docs: [plan-agent how-to guide](guides/how-to/plan-agent.md)
- Changelog: [plan-agent 2.6.0](../kit/plugins/plan-agent/CHANGELOG.md#260--outcome-driven-goal-prompt-on-every-html-plan-2026-06-18)
