# Merge plan-interview into plan-agent

> Fold the `plan-interview` plugin into `plan-agent` v4.0.0, carrying over only capabilities plan-agent lacked and dropping every redundant overlap, then de-register and delete `plan-interview`.

<!-- generated:start -->

**Status:** Shipped 2026-07-17 **Plan:** [merge-plan-interview-into-plan-agent](plans/merge-plan-interview-into-plan-agent.md)
**Type:** refactor

## What shipped

- Copied `documenting-plans`, `markdown-to-html`, `plan-status`, and `deep-grill` skills (plus assets, references, scripts) from `plan-interview` into `plan-agent`
- Copied `plan-documenter` agent and six commands (`documenting-plans`, `plan-maintenance`, `markdown-to-html`, `plan-status`, `update-plan-status`, `deep-grill`) into `plan-agent`
- Rewrote all `plan-interview:` namespace references and intra-plugin paths in copied files to `plan-agent:`
- Folded `update-plan-status`'s bulk mode into `plan-status` as a directory/all flag; deleted the standalone command
- Merged the ExitPlanMode nudge hook from `plan-interview/hooks.json` into `plan-agent/hooks.json` as a new `PostToolUse` matcher
- Repointed `finalize-plan/SKILL.md` and `review-plan/SKILL.md` internal handoffs to the now-local skills
- De-registered `plan-interview` from `marketplace.json`; bumped `plan-agent` to 4.0.0
- Deleted `kit/plugins/plan-interview/` directory in full (recoverable from git history)
- Added `plan-interview` Removed Plugins row to `.claude/rules/marketplace.md`
- Updated `CLAUDE.md` plugin table from 13 to 12 rows; removed `plan-interview` from `.claude/settings.json` `enabledPlugins`
- Updated three test files: `smoke-clean-dist.sh`, `test-dist-transforms.mjs`, `test-save-pdf.sh`
- Added `4.0.0` CHANGELOG entry with plan-interview-to-plan-agent migration mapping table

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/documenting-plans/SKILL.md` | Carried over from plan-interview | Created |
| `kit/plugins/plan-agent/skills/markdown-to-html/SKILL.md` | Carried over from plan-interview | Created |
| `kit/plugins/plan-agent/skills/plan-status/SKILL.md` | Carried over from plan-interview | Created |
| `kit/plugins/plan-agent/skills/deep-grill/SKILL.md` | Carried over from plan-interview | Created |
| `kit/plugins/plan-agent/agents/plan-documenter.md` | Carried over from plan-interview | Created |
| `kit/plugins/plan-agent/commands/documenting-plans.md` | Carried over from plan-interview | Created |
| `kit/plugins/plan-agent/commands/plan-status.md` | Carried over from plan-interview | Created |
| `.claude-plugin/marketplace.json` | plan-agent 3.x → 4.0.0; plan-interview de-registered | Modified |
| `.claude/rules/marketplace.md` | Removed Plugins row for plan-interview | Modified |
| `.claude/settings.json` | plan-interview removed from enabledPlugins | Modified |
| `CLAUDE.md` | Plugin table 13 → 12 rows | Modified |

## How it works

The marketplace shipped two planning plugins that operated as one system split by file format: `plan-agent` handled HTML plans, `plan-interview` handled Markdown plans. The proposal at `docs/proposals/merge-plan-interview-into-plan-agent.md` locked three decisions before this plan ran: (1) full merge into `plan-agent` v4.0.0, (2) de-register plus delete `plan-interview`, and (3) `plan-agent` wins every overlap — carry over only what plan-agent lacks entirely.

The carry-over list was determined by the overlap-vs-unique analysis in the proposal. `documenting-plans`, `markdown-to-html`, `plan-status`, `deep-grill`, and the `plan-documenter` agent had no plan-agent counterpart and were ported directly. The dropped components (`plan-interview`, `plan-to-html`, `plan-hygiene`, `review-rename-plans`) were redundant: plan-agent's built-in Step 5b interview, the `review-plan` team, and the `validate-plan-filename` hook cover them.

The namespace rewrite was a comprehensive find-and-replace: all `plan-interview:` invocations in skill bodies, command bodies, the agent, and cross-links were updated to `plan-agent:`. The only intentional remaining mentions are the CHANGELOG 4.0.0 migration note and the README migration map, which document the rename rather than invoking it.

The ExitPlanMode nudge was a unique hook in `plan-interview/hooks.json` that fired after exiting plan mode and prompted the user to continue with the built-in interview. It was merged into `plan-agent/hooks.json` as a `PostToolUse` matcher referencing plan-agent's Step 5b interview, preserving the behavior under the new plugin.

Repointing the internal handoffs in `finalize-plan/SKILL.md` and `review-plan/SKILL.md` was the final step to make the merge self-contained: the old cross-plugin calls now resolve in-plugin.

Two deviations from the reference plan were recorded: `test-command-delegation.sh` required updates that the plan did not list, and the `test-dist-transforms.mjs` assertion was repointed rather than deleted.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [merge-plan-interview-into-plan-agent](plans/merge-plan-interview-into-plan-agent.md)
