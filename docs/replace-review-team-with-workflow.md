# Replace Review Team with Workflow

> Replaced the experimental Agent Teams flag in `review-plan` with a Workflow-tool script that runs the same review and adversarial verify pass deterministically — shipped as plan-agent 9.12.0.

<!-- generated:start -->

**Status:** Shipped 2026-09-01  **Plan:** [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
**Type:** refactor

## What shipped

- `review-plan` no longer uses the `Agent Teams` experimental flag; the multi-reviewer orchestration is now a Workflow-tool script.
- The Workflow script runs the same review dimensions (correctness, security, frontend, product, etc.) in parallel, then fans out an adversarial verify pass against each finding.
- Findings are ranked by severity and returned as a structured table.
- Shipped as `plan-agent` 9.12.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md` | Workflow invocation replacing Agent Teams | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | v9.12.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent version bump | Modified |

## How it works

Agent Teams was an experimental orchestration mechanism that required a feature flag and had non-deterministic scheduling behaviour — the number of reviewers and the order of their outputs varied by run. The Workflow tool provides a stable, documented API for the same fan-out pattern.

The replacement Workflow script uses `pipeline()` to run each review dimension as an `agent()` call, then fans out a parallel verify pass for each finding using `parallel()`. The pipeline structure means dimension `bugs` findings verify while dimension `security` is still reviewing — no wasted wall-clock time.

The script's `export const meta` block names the phases (`Review`, `Verify`) so they appear as labelled sections in the `/workflows` progress view. The Workflow tool is invoked via the `Workflow` tool in the skill, which means it requires explicit opt-in by the user (the `Workflow` tool call surfaces a permission dialog).

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |

<!-- generated:end -->

## References

- Plan: [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
