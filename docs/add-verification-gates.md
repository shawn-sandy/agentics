# Add Verification Gates

> Redefine "done" as artifact + verification in the five highest-blast-radius skills: settings-restore, code-review, ship, code-testing-agent, and review-plan.

<!-- generated:start -->

**Status:** Shipped 2026-08-17 **Plan:** [add-verification-gates.md](plans/add-verification-gates.md)
**Type:** fix

## What shipped

- Added Step 7 re-verification gate to `settings-restore/SKILL.md` — re-runs the Step 4 comparison for every restored entry and leads with `Restore INCOMPLETE` on any failure
- Added a Verify Findings step to both `code-review` skill files that re-reads each cited file and drops or labels `Unconfirmed` anything unsubstantiated
- Fixed ship/agent-ship PR state check to stop only on `"state":"OPEN"` and proceed on merged, closed, or no-PR
- Added bounded 3-iteration fix loops to both `code-testing-agent` skills requiring tests be executed via Bash before reporting done
- Added spec/legacy mode detection to `review-plan` with spec mode mapping selector targets to spec sections, re-rendering via `plan-agent-render`, and a tally-verified Step 7
- Bumped code-review 3.3.4, code-testing-agent 3.5.1, git-agent 4.19.1, settings-sync 1.1.3, plan-agent 9.4.3

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/settings-sync/skills/settings-restore/SKILL.md` | New Step 7 re-verification gate | Modified |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md` | Spec/legacy detection, Step 7 tally verification | Modified |
| `tests/review-plan-skill.test.mjs` | 12 assertions over review-plan workflow text | Modified |
| `.claude-plugin/marketplace.json` | Five plugin version bumps | Modified |

## How it works

The audit's central finding was that agents produce plausible-looking work and confidently declare completion — five high-impact skills could reach their final report step without the output having been verified. Each fix closes one specific gap.

`settings-restore` previously reported planned counts from the restore step rather than verified counts. The new Step 7 re-runs the comparison for every restored settings entry and checks execute bits on hooks in `~/.claude/hooks`, making the final Step 9 report reachable only through that gate.

Both `code-review` skill files previously let checklists generate findings with no evidence requirement. The new Verify Findings step re-reads each cited file at its named line, pastes the verbatim snippet into the finding, and labels anything that cannot be substantiated as `Unconfirmed` rather than dropping it silently.

The ship/agent-ship PR state check was broken because `gh pr view` on a merged or closed PR returns a non-OPEN state — the skill was stopping on these legitimate states. The fix passes only when `state` is `"OPEN"` or `"opened"` and proceeds to create a PR on merged, closed, or no-PR.

Both `code-testing-agent` skills previously handed verification to the user despite having access to the Bash tool. Each now executes the tests it writes or edits in a bounded 3-iteration fix loop and treats behavior-gap failures as findings rather than leaving them for the user to discover.

`review-plan` was editing generated HTML that the pipeline's own rebuild hook would immediately regenerate away. Step 1 now detects whether the plan is spec-backed or legacy, and in spec mode maps selector targets to spec sections, edits the markdown, re-renders with `plan-agent-render`, and verifies each edit landed with an applied/skipped tally.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-verification-gates.md](plans/add-verification-gates.md)
