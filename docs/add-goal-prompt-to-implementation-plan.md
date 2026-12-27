# Add outcome-driven goal prompt to implementation plans

> `plan-agent:implementation-plan` renders an implement prompt and a conditional workflow prompt; a third, outcome-driven goal prompt was missing.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-goal-prompt-to-implementation-plan.md](plans/add-goal-prompt-to-implementation-plan.md)
**Type:** feature

## What shipped

- An always-present goal prompt on every generated HTML plan ("pursue the outcome, use the plan as reference"), giving the implementer latitude to deviate when a better path to the same result exists.
- Wiring through the same three surfaces as its siblings: a `plan-goal` `<meta>` tag, a collapsible `.plan-goal` row (between implement and workflow) with a `copyGoal()` helper, and a Step 2 placeholder in the skill.
- No flag or heuristic gates it.
- README bullet, `2.6.0` bump, and a 6-assertion smoke test.

> See the `2.6.0` entry in [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.html` | HTML skeleton: meta tag, `.plan-goal` block, `copyGoal()` | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill contract (Step 2/3, HTML output requirements) | Modified |
| `tests/plugins/test-goal-prompt.sh` | Smoke test | Created |
| `kit/plugins/plan-agent/CHANGELOG.md` | `2.6.0` entry | Modified |
| `kit/plugins/plan-agent/README.md` | "Goal prompt" bullet | Modified |
| `.claude-plugin/marketplace.json` | Version bump | Modified |

## How it works

`SKELETON.html` holds the single markup source: the `plan-goal` meta tag, the `.plan-goal` disclosure (id `goal-cmd`, `onclick="copyGoal(this)"`), and `function copyGoal(btn)`. `SKILL.md` computes and fills the goal prompt, always emits the `plan-goal` meta tag, and lists it with the other always-present tags.

Divergence: the prompt wording has changed since the plan. The skill now describes the prompt as `/goal <condition>...` (it hands back after repeated failed fix attempts), following later fix commits (see history below). The plan's "Achieve this goal:" wording is superseded.

## How to use it

Nothing to invoke: every plan produced by `/plan-agent:implementation-plan` carries a "Pursue as goal" drawer row with a copy button.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Shallow checkout; the original feature commit is not in the available history._

<!-- generated:end -->

## References

- Plan: [add-goal-prompt-to-implementation-plan.md](plans/add-goal-prompt-to-implementation-plan.md)
- Related docs: [plan-agent how-to](guides/how-to/plan-agent.md)
- Changelog: [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md) (2.6.0)
