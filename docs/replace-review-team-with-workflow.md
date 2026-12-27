# Take plan review off the experimental flag

> Replace `review-plan`'s Agent Teams engine with a Workflow-tool script, removing the experimental-flag hard stop and adding an adversarial verify pass.

<!-- generated:start -->

**Status:** Shipped 2026-09-01 **Plan:** [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
**Type:** refactor

## What shipped

- `review-plan` now runs its reviewers through a Workflow script, `references/review-workflow.mjs`, instead of Agent Teams; the `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` gate is gone from `SKILL.md` (zero matches).
- Findings come back as typed objects (severity, action, target, rationale) validated by a schema, instead of prose the lead re-parses.
- A refutation stage: high and critical findings get an independent skeptic (no `agentType`, so it is not the claimant's persona); `--deep` verifies everything, and a `log()` line states how many passed unverified.
- Step 3 probes for the `Workflow` tool rather than checking a version number.
- The orphaned `references/role-prompts.md` was deleted; the shipped `plan-reviewer-*` agents supply the lenses via `agentType`.
- The synthesis table gained a Verdict column (`verified`, `unverified — below verify threshold`, `unverified — verifier failed`).
- plan-agent bumped 9.11.0 to 9.12.0.

> See [plan-agent CHANGELOG 9.12.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/review-plan/references/review-workflow.mjs` | Workflow script: reviewer pipeline, schemas, refutation | Created |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md` | Skill instructions; `allowed-tools` includes `Workflow` | Modified |
| `kit/plugins/plan-agent/skills/review-plan/references/role-prompts.md` | Reviewer prompts | Deleted (absent) |
| `kit/plugins/plan-agent/skills/review-plan/references/output-template.md` | Synthesis template with Verdict column | Modified |
| `kit/plugins/plan-agent/agents/agent-review-plan.md` | Background agent; `tools:` includes `Workflow` | Modified |
| `kit/plugins/plan-agent/README.md` | Reference listing | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.12.0 entry (line 748) | Modified |
| `.claude-plugin/marketplace.json` | Version bump | Modified |
| `tests/review-plan-workflow.test.mjs` | Static assertions plus a parse of the script body | Created |

## How it works

`review-workflow.mjs` reads `args.deep` (`const deep = args?.deep === true`) and decides per finding whether to verify it: `deep || MUST_VERIFY.includes(finding.severity)`. Reviewer agents run as a `pipeline()`, so verification of one reviewer's findings starts while others are still reviewing. Failed agents resolve to null and are filtered, replacing the old respawn logic. A comment near line 177 explains that a failed verifier is not fixed by `--deep`.

`SKILL.md` now lists `Workflow` in `allowed-tools`, and `agents/agent-review-plan.md` lists it in `tools:`, so the background path keeps working. `references/output-template.md` carries the Verdict column and explains what each value means, plus that refuted findings never reach the table. The `## Team Review` timestamp stays in the main session, since `Date.now()` is not allowed inside a workflow script. The plan's completion report notes the live verification was a 2-reviewer smoke test and the edited skill was not run end to end, and that `scripts/verify.sh` skipped the e2e stage.

## How to use it

```text
/plan-agent:review-plan docs/plans/<slug>.md
/plan-agent:review-plan docs/plans/<slug>.md --deep
```

No experimental flag is needed; the skill requires the `Workflow` tool to be available. Test with `node tests/review-plan-workflow.test.mjs`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `3056b57` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [replace-review-team-with-workflow.md](plans/replace-review-team-with-workflow.md)
- Related docs: none found
- Changelog: [plan-agent 9.12.0](../kit/plugins/plan-agent/CHANGELOG.md)
