# Take plan review off the experimental flag

> Replace `review-plan`'s Agent Teams engine with a Workflow-tool script and add an adversarial verify pass so high-severity findings are refuted before they become plan edits.

<!-- generated:start -->

**Status:** Shipped 2026-09-01 **Plan:** [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
**Type:** refactor

## What shipped

- `review-plan` now runs on the Workflow tool; the `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` hard stop is gone (zero matches in `SKILL.md`). Step 3 became a Workflow-availability probe rather than a version check.
- `references/review-workflow.mjs`: reviewers return schema-validated findings, so the lead no longer re-parses prose. Reviewers reuse the shipped `plan-reviewer-*` agents via `agentType`.
- A Verify stage: a generic skeptic (no `agentType`, so it does not share the claimant's lens) tries to refute high and critical findings; `--deep` (`args.deep`) verifies everything. Log lines report how many findings were refuted, verified, or unverified, and when reviewers or verifiers failed.
- A `Verdict` column in the synthesis table (`verified`, `unverified — below verify threshold`, `unverified — verifier failed`).
- `references/role-prompts.md` deleted as orphaned; `Workflow` added to the skill's `allowed-tools` and to `agent-review-plan`'s `tools:`.
- `tests/review-plan-workflow.test.mjs` added, written first so it went red before the engine change.

> See [CHANGELOG 9.12.0](../kit/plugins/plan-agent/CHANGELOG.md#9120--review-plan-runs-on-the-workflow-tool-off-the-experimental-flag-2026-09-01) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/review-plan/references/review-workflow.mjs` | Workflow script: schemas, reviewer pipeline, refutation stage | Created |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md` | Skill instructions; `allowed-tools` includes `Workflow` | Modified |
| `kit/plugins/plan-agent/skills/review-plan/references/role-prompts.md` | Reviewer prompts, orphaned by `agentType` reuse | Deleted (confirmed absent) |
| `kit/plugins/plan-agent/skills/review-plan/references/output-template.md` | Findings table with Verdict column | Modified |
| `kit/plugins/plan-agent/agents/agent-review-plan.md` | Background agent; `tools:` includes `Workflow` | Modified |
| `kit/plugins/plan-agent/README.md` | Reference-file listing | Modified (`role-prompts` appears only in CHANGELOG now) |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.12.0 entry | Modified |
| `.claude-plugin/marketplace.json` | Version bump | Modified |
| `tests/review-plan-workflow.test.mjs` | Static assertions plus parse of the script | Created |

## How it works

The test comes first: `tests/review-plan-workflow.test.mjs` asserts no flag token in `SKILL.md`, a documented `Workflow` call, a parseable script, and no `role-prompts.md`. A workflow script cannot be checked with `node --check` (module `export`s plus a top-level `return`), so the test strips exports and parses the body with the `AsyncFunction` constructor.

`references/review-workflow.mjs` declares `meta`, the findings and verdict schemas, and a pipeline over the reviewer list. Review-stage agents use the shipped `plan-reviewer-*` agent types; the second stage sends findings that need checking (`deep || MUST_VERIFY.includes(finding.severity)`) to independent skeptics. A failed agent resolves to null and is filtered, replacing the old respawn logic.

`SKILL.md` reads the script and passes it inline to Workflow with the plan path and reviewer list, avoiding `${CLAUDE_PLUGIN_ROOT}` expansion. The `## Team Review` timestamp stays in the main session because `Date.now()` throws inside a workflow script.

Divergence noted in the plan's Completion Report: live verification was a 2-reviewer smoke run, not the full ten, and the edited skill was not run end to end in that session. Two verify-gate stages reported SKIP rather than pass.

## How to use it

Activation text from `SKILL.md`: "Plan review reviewer panel. Reviews implementation plans in parallel, refutes weak findings, and applies improvements in place. Use when the user asks to review or improve an implementation plan."

```text
/plan-agent:review-plan docs/plans/<plan>.md
/plan-agent:review-plan docs/plans/<plan>.md --deep
```

`SKILL.md` detects a `--deep` token and passes it to the workflow as `args.deep`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `3056b570` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `43a7fd92` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |

<!-- generated:end -->

## References

- Plan: [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
- Related docs: none found
- Changelog: [plan-agent 9.12.0](../kit/plugins/plan-agent/CHANGELOG.md)
