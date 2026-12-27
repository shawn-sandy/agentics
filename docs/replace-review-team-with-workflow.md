# Take plan review off the experimental flag

> Replaces `review-plan`'s Agent Teams engine with a Workflow-tool script, removing the `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` gate and adding an adversarial verify pass for high-severity findings.

<!-- generated:start -->

**Status:** Shipped 2026-09-01 **Plan:** [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
**Type:** refactor

## What shipped

- Created `kit/plugins/plan-agent/skills/review-plan/references/review-workflow.mjs`: a Workflow script with `Review` and `Verify` phases, a typed `FINDINGS` schema, a `VERDICT` schema, and a `pipeline()` that starts verifying `high`/`critical` findings while other reviewers are still running.
- Rewrote SKILL.md Step 3 as a Workflow-availability probe, removing the unconditional `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` hard stop.
- Collapsed Steps 4–5 into one step that `Read`s `review-workflow.mjs` and passes its contents as Workflow's inline `script`, avoiding the `${CLAUDE_PLUGIN_ROOT}` expansion that makes path-based invocations fail.
- Rewrote Step 6 so synthesis consumes the workflow's typed objects directly into the findings table, eliminating the prose re-parse that was silently dropping findings.
- Added a `verdict` column to `references/output-template.md` and introduced an unverified-count `log()` line in the script.
- Added `--deep` flag that lifts the severity filter so every finding is refuted.
- Deleted `references/role-prompts.md` (orphaned because `agentType` now points at the shipped `plan-reviewer-*` agents directly) and updated the README listing.
- Added `Workflow` to both the SKILL.md `allowed-tools` and the `agents/agent-review-plan.md` `tools:` frontmatter.
- Bumped plan-agent from 9.11.0 to 9.12.0.

> See [CHANGELOG v9.12.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/plan-agent/skills/review-plan/references/review-workflow.mjs` | Workflow script | Created |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/plan-agent/skills/review-plan/references/role-prompts.md` | Reviewer role prompts | Deleted |
| `kit/plugins/plan-agent/skills/review-plan/references/output-template.md` | Synthesis template | Modified |
| `kit/plugins/plan-agent/agents/agent-review-plan.md` | Background agent | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin readme | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry | Modified |
| `tests/review-plan-workflow.test.mjs` | Workflow static tests | Created |

## How it works

The old `review-plan` skill used Claude Code's experimental Agent Teams engine, which required `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` and Claude Code 2.1.32+. Step 3 stopped unconditionally if neither was set, making the plugin's most expensive feature dark by default.

The Workflow tool addresses all four problems at once: it needs no feature flag; its `schema` option forces subagents through a `StructuredOutput` tool so findings arrive as typed objects rather than prose to re-parse; its `parallel()` resolves a failed agent to `null` (replacing hand-rolled respawn logic with `.filter(Boolean)`); and its `pipeline()` enables the verify stage to start as soon as the first reviewer finishes rather than waiting for all ten.

The ten `plan-reviewer-*` agents the plugin already ships are reused via `agentType` on each `agent()` call. The verify stage runs a generic `agent()` without `agentType` so the verifier is independent of the reviewer — a verifier wearing the same persona would be checking its own work.

The script is `Read` by the skill at runtime and passed as Workflow's inline `script`, sidestepping the `${CLAUDE_PLUGIN_ROOT}` expansion that blocks documented path-based invocations in this repo. The script opens with a pure-literal `export const meta = { name, description, phases }` as required by the Workflow tool.

By default only `high` and `critical` findings are refuted, keeping the verify stage at roughly 18 agents rather than ~50. The `--deep` token in `args` lifts the filter. Either way, the script emits a `log()` line naming how many findings passed through unverified so the user knows the coverage.

The `## Team Review` timestamp stays in the main session's Step 7 because `Date.now()` and `new Date()` throw inside a workflow script.

## How to use it

The skill auto-activates when the user asks to review a plan. No flag is required.

```
/plan-agent:review-plan docs/plans/my-plan.md
/plan-agent:review-plan docs/plans/my-plan.md --deep   # refute every finding
```

Findings are returned with `severity` and `verdict` fields. The unverified-count line appears in the narrator output.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `43a7fd92` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |

<!-- generated:end -->

## References

- Plan: [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
- Changelog: [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md)
