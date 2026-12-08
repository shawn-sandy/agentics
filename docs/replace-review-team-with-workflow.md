# Take plan review off the experimental flag

> Replace review-plan's Agent Teams engine with a Workflow-tool script, removing the CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS hard stop and adding an adversarial verify pass.

<!-- generated:start -->

**Status:** Shipped 2026-09-01 **Plan:** [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
**Type:** refactor

## What shipped

- `review-plan` SKILL.md Step 3 rewritten from an `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` gate to a Workflow-availability probe
- New `references/review-workflow.mjs` Workflow script with a two-phase pipeline: Review (10 reviewer agents in parallel) and Verify (refutes high/critical findings via a generic skeptic agent)
- Findings returned as typed objects with `severity` and `verdict` fields; no prose re-parsing
- `references/role-prompts.md` deleted (orphaned by `agentType` reuse)
- `references/output-template.md` updated with a verdict column in the findings table
- `--deep` flag lifts severity filter so every finding is refuted; default refutes only `high` and `critical`
- Unverified finding count logged via `log()` so coverage is explicit
- plan-agent bumped to 9.12.0
- New test `tests/review-plan-workflow.test.mjs`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/review-plan/references/review-workflow.mjs` | Workflow script — reviewer pipeline, findings schema, refutation stage | Created |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md` | Step 3 becomes availability check; Steps 4–5 collapse; allowed-tools gains Workflow | Modified |
| `kit/plugins/plan-agent/skills/review-plan/references/role-prompts.md` | Orphaned by agentType reuse | Missing |
| `kit/plugins/plan-agent/skills/review-plan/references/output-template.md` | Findings table gains verdict column | Modified |
| `kit/plugins/plan-agent/agents/agent-review-plan.md` | tools: gains Workflow | Modified |
| `kit/plugins/plan-agent/README.md` | Removes role-prompts.md reference listing | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.12.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 9.11.0 → 9.12.0 | Modified |
| `tests/review-plan-workflow.test.mjs` | Static assertions plus workflow body parse | Created |

## How it works

The `review-plan` skill runs a ten-reviewer panel that improves plans in place. Before this change, Step 3 was an unconditional hard stop unless `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` was set and Claude Code 2.1.32+ was in use — a flag most users never saw.

The Workflow tool addresses all four problems at once. It needs no feature flag; availability is checked at runtime with a capability probe. Its `schema` option forces subagents through a `StructuredOutput` tool so findings arrive validated (`target`, `action`, `content`, `rationale`, `severity`) rather than as free text the lead must re-parse. Its `parallel()` resolves a failed agent to `null` and `.filter(Boolean)` replaces the hand-rolled respawn-once-then-mark-unavailable logic. Its `pipeline()` runs the two phases — Review and Verify — sequentially, starting the second as soon as a reviewer finishes rather than waiting for all ten.

The ten `plan-reviewer-*` agents the plugin already ships are reused via `agentType` without rewriting any prompts. The verify-stage agent deliberately omits `agentType` to avoid a reviewer checking its own work: an independent generic skeptic evaluates whether each finding's evidence actually supports the claim.

The severity filter defaults to refuting only `high` and `critical` findings, keeping the typical run near 18 agents total (10 reviewers + up to ~8 verifiers). Verifying all ~40 findings from ten reviewers would run ~50 agents. `--deep` lifts the filter for exhaustive reviews. The unverified-count `log()` line makes coverage explicit rather than silent.

The script ships as `.mjs` and is passed to Workflow as an inline `script` string read with the `Read` tool at skill invocation. This avoids the `${CLAUDE_PLUGIN_ROOT}` expansion trap that makes path-based invocations unrunnable from plugin skills.

## How to use it

The skill is invoked as before:
```text
/plan-agent:review-plan docs/plans/<plan>.md
```

No environment variable is needed. The skill probes for Workflow availability at Step 3 and stops with an explanation if the tool is unavailable. Use `--deep` to refute every finding rather than just high/critical severity.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |

<!-- generated:end -->

## References

- Plan: [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
