# Add Verification Gates

> Redefines "done" as artifact + verification in the five highest-blast-radius skills: settings-restore, code-review, ship/agent-ship, code-testing-agent, and review-plan.

<!-- generated:start -->

**Status:** Shipped 2026-08-27 **Plan:** [add-verification-gates.md](plans/add-verification-gates.md)
**Type:** fix

## What shipped

- Added Step 7 to `settings-restore` that re-runs the Step 4 comparison for every restored entry and checks hook execute bits; Step 9's report uses verified results only and leads with `Restore INCOMPLETE` on any failure. (Previously reported planned counts, not verified ones.)
- Added a Verify Findings step to `code-review-agent/SKILL.md` and `agents/agent-code-reviewer.md` that re-reads each cited file:line, pastes the verbatim snippet, and drops or labels `[Unconfirmed]` anything unsubstantiated. Added a filled example finding.
- Fixed `ship` and `agent-ship` to query PR `state` and proceed to PR creation when the existing PR is merged or closed — previously `gh pr view` resolving a dead PR would halt the skill.
- Added a bounded 3-iteration execute loop to both `code-testing-agent` skills: written/edited tests are now executed via Bash with an honest hard stop, and stale-mock findings require paired mock+source quotes.
- Added spec/legacy mode detection to `review-plan`: spec mode maps selector targets to spec sections and re-renders with `plan-agent-render`; Team Review is appended to the spec; Step 7 verifies each edit landed and announces an applied/skipped tally, with `REVIEW INCOMPLETE` in background mode on any skip.
- Bumped five plugins: code-review 3.3.4, code-testing-agent 3.5.1, git-agent 4.19.1, settings-sync 1.1.3, plan-agent 9.4.3.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/settings-sync/skills/settings-restore/SKILL.md` | Skill — Step 7 verification gate, Step 9 verified-only report | Modified |
| `kit/plugins/code-review/skills/code-review-agent/SKILL.md` | Skill — Verify Findings step, filled example finding | Modified |
| `kit/plugins/code-review/agents/agent-code-reviewer.md` | Agent — Verify Findings step | Modified |
| `kit/plugins/git-agent/skills/ship/references/pr-body.md` | Reference — PR state check | Modified |
| `kit/plugins/git-agent/agents/agent-ship.md` | Agent — PR state check | Modified |
| `kit/plugins/git-agent/skills/ship/SKILL.md` | Skill — PR state check | Modified |
| `kit/plugins/code-testing-agent/skills/code-testing-agent/SKILL.md` | Skill — execute loop Step 6a, 3-iteration bounded fix | Modified |
| `kit/plugins/code-testing-agent/skills/reviewing-tests/SKILL.md` | Skill — execute verification Step 7 | Modified |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md` | Skill — spec mode detection, Step 7 edit tally | Modified |
| `kit/plugins/plan-agent/skills/review-plan/references/output-template.md` | Reference — spec mode mapping | Modified |
| `kit/plugins/plan-agent/agents/agent-review-plan.md` | Agent — REVIEW INCOMPLETE gate | Modified |
| `kit/plugins/plan-agent/commands/review-plan-bg.md` | Command — REVIEW INCOMPLETE gate | Modified |
| `.claude-plugin/marketplace.json` | Five plugin version bumps | Modified |

## How it works

Tier 2 of an agent-prompting audit identified five skills that could declare success on broken output because "done" was defined as producing the artifact, not verifying it. Each fix closes the verification loop specific to that skill's output type.

`settings-restore` performs a destructive copy (`rsync --delete`). The new Step 7 reruns the same diff comparison Step 4 used to plan the restore, so the report is based on what the filesystem shows after the write, not what was planned before it.

`code-review` produced a findings list with no evidence requirement. The Verify Findings step forces a re-read of each cited location before reporting, dropping or flagging anything that cannot be substantiated with a verbatim current-file quote.

`ship` and `agent-ship` stalled when `gh pr view` resolved a closed or merged PR, because the state check only looked for open PRs. The fix stops only on `state: OPEN`; merged or closed proceeds to create a new PR.

Both `code-testing-agent` skills previously handed verification back to the user despite having Bash access. The bounded loop runs the written/edited tests immediately, retries up to 3 times on failure, and reports honestly rather than declaring success on a file that was never executed.

`review-plan` edited HTML that the plan pipeline's own rebuild hook regenerated away. Spec mode detects whether a plan has a `.md` spec backing it and, if so, edits the spec directly and re-renders through `plan-agent-render`. The applied/skipped tally gives a verifiable count instead of a confident prose declaration.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-verification-gates.md](plans/add-verification-gates.md)
- Related docs: [docs/plans/add-verification-standards.md](plans/add-verification-standards.md) — Tier 3: makes the gate an authoring standard
