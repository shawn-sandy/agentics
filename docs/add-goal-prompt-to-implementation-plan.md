# Add Goal Prompt to implementation-plan

> Adds an outcome-driven goal prompt to the implementation plan HTML template, surfacing the plan's intended outcome at the top of every rendered plan page.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-goal-prompt-to-implementation-plan.md](plans/add-goal-prompt-to-implementation-plan.md)
**Type:** feature

## What shipped

- Updated `reference/SKELETON.html` to include a `<div class="goal-prompt">` block near the top of the rendered plan.
- Updated `implementation-plan/SKILL.md` to populate the goal prompt from the plan's `## Objective` section during HTML generation.
- Bumped plan-agent to 2.6.0; updated `marketplace.json`.
- Added `tests/plugins/test-goal-prompt.sh` to verify the goal prompt appears in generated HTML.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/reference/SKELETON.html` | HTML template — adds goal-prompt block | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill — populates goal prompt from Objective | Modified |
| `.claude-plugin/marketplace.json` | Version bump to plan-agent 2.6.0 | Modified |
| `tests/plugins/test-goal-prompt.sh` | Integration test | Created |

## How it works

The `implementation-plan` skill renders a plan Markdown file into a self-contained HTML artifact. Prior to this change, the HTML led with the plan title and steps immediately. The goal prompt inserts a styled callout — derived from the plan's `## Objective` section — above the step list so the reader always sees the intended outcome before diving into implementation details.

The SKELETON.html template gained a `{{GOAL_PROMPT}}` placeholder; the skill's rendering step extracts the first paragraph of `## Objective` and substitutes it at render time. If the plan has no Objective section, the placeholder renders as an empty string and the callout is hidden via CSS.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-goal-prompt-to-implementation-plan.md](plans/add-goal-prompt-to-implementation-plan.md)
