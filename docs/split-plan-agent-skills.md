# Split Plan Agent Skills

> Split five monolithic plan-agent SKILL.md files into small cores plus per-topic reference files, cutting always-loaded context by moving mechanics to on-demand references — shipped as plan-agent 7.6.0.

<!-- generated:start -->

**Status:** Shipped 2026-08-01  **Plan:** [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
**Type:** refactor

## What shipped

- Five plan-agent SKILL.md files split into a core (under 600 words) plus `references/` sibling files: `implementation-plan`, `documenting-plans`, `review-plan`, `build`, and one additional skill.
- Each core retains the step names, the `## When not to use` section, and any hard-stop or gate language; mechanics and details move to reference files linked from the relevant step.
- Reference files are one level deep, following Anthropic's progressive-disclosure guidance.
- Shipped as `plan-agent` 7.6.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Core, under 600 words | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/references/` | Reference files | Created |
| `kit/plugins/plan-agent/skills/documenting-plans/SKILL.md` | Core, under 600 words | Modified |
| `kit/plugins/plan-agent/skills/documenting-plans/references/` | Reference files | Created |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md` | Core, under 600 words | Modified |
| `kit/plugins/plan-agent/skills/review-plan/references/` | Reference files | Created |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Core, under 600 words | Modified |
| `kit/plugins/plan-agent/skills/build/references/` | Reference files | Created |
| `kit/plugins/plan-agent/CHANGELOG.md` | v7.6.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent version bump | Modified |

## How it works

A SKILL.md body is loaded in full every time the skill activates — there is no partial or lazy load. Skills that exceeded 1,000 words paid that token cost on every invocation, regardless of which steps were reached. Splitting moves the per-step details into reference files the model loads only when it reaches that step.

The split pattern used throughout is: the core names each step with a one-line summary and a link to its reference file (`Read references/step-name.md for details`). The reference file contains the full mechanics, bash blocks, escaping tables, and decision trees for that step. The model reads the core unconditionally and reads each reference on demand.

Hard-stop language (gates, security checks, billing-block detection) stays in the core rather than moving to a reference — a gate behind a reference is a gate the model might not load.

This plan preceded `split-remaining-plugin-skills`, which applied the same pattern to skills in other plugins.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
- Related: [split-remaining-plugin-skills.md](split-remaining-plugin-skills.md)
