# Harden Ship Pre-flight Against Environment Blockers

> Make ship and ship-autonomous pre-flight report every blocker at once, add worktree env-parity and browser-availability checks, give each pre-flight prompt a named headless default, and add an `external-blocker` class to CI triage.

<!-- generated:start -->

**Status:** Shipped 2026-08-14 **Plan:** [harden-ship-preflight](plans/harden-ship-preflight.md)
**Type:** fix

## What shipped

- Rewrote `references/preflight-and-verify.md` Step 1 to run every guard before reporting, collecting results into one PASS/FAIL/BLOCKED table with a verbatim remediation command per failing row
- Added worktree env-parity check: when in a linked worktree, compares `.env*` files in the main checkout against the worktree and reports missing files with exact `cp` commands (never copies automatically)
- Added browser-availability probe to Step 2.5: states `UNVERIFIED — no browser` in session output when the MCP is absent, rather than silently skipping
- Added the `UNVERIFIED — no browser` marker line to `pr-agent/SKILL.md` Step 5's body template so it flows through to the PR
- Added named headless defaults to every pre-flight `AskUserQuestion`; the uncommitted-plan-files gate defaults to `abort`
- Applied the run-all-then-report contract and env-parity check to `skills/ship/SKILL.md` Step 1 (ship's own copy)
- Added `external-blocker` classification to `references/ci-autofix.md` for billing, quota, spending-limit, bad-credentials, and all-jobs-failed-with-empty-log conditions; the attempt cap does not advance for this class
- Added `tests/plugins/test-ship-preflight.sh` asserting all changed contracts across the four files
- Added `kit/plugins/git-agent/skills/ship/references/preflight-guards.md` as a reference file for ship's guard commands (ship's core was at the 600-word ceiling)
- Bumped git-agent to 4.17.0

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/ship-autonomous/references/preflight-and-verify.md` | Run-all-then-report, env parity, browser probe, headless defaults | Modified |
| `kit/plugins/git-agent/skills/ship/SKILL.md` | Same run-all contract and env-parity check | Modified |
| `kit/plugins/git-agent/skills/ship/references/preflight-guards.md` | Ship's own copy of guard commands table format | Created |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | `UNVERIFIED — no browser` line in Step 5 body template | Modified |
| `kit/plugins/git-agent/skills/ship-autonomous/references/ci-autofix.md` | `external-blocker` class, ordered first in table | Modified |
| `kit/plugins/git-agent/README.md` | Documents pre-flight table, env check, external-blocker class | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | 4.17.0 entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent 4.16.1 → 4.17.0 | Modified |
| `tests/plugins/test-ship-preflight.sh` | Content assertions across four files | Created |

## How it works

The 2026-08-14 usage report attributed roughly a quarter of all `not_achieved` sessions to pre-flight: five-plus ship-autonomous invocations halted at Step 1 on a failed `gh auth`, each one costing a full session spin-up because nothing else was checked. The guards were correct to halt; the cost was the problem.

The core change is ordering. Every guard now runs before anything is reported. The result is one PASS/FAIL/BLOCKED table — clean tree, uncommitted plan files, detached HEAD, `gh auth status`, worktree env parity, browser availability — with a remediation command on each failing row. The skill still halts on any BLOCKED row; it just halts knowing all of them at once.

The worktree env-parity check closes the second major source of phantom bugs. Linked worktrees do not receive gitignored files from the main checkout, so a `.env` present on main but absent from the worktree causes authentication or configuration failures that present as code defects in whatever was last edited. Detection is two commands (`git rev-parse --git-dir` vs `--git-common-dir`, then a file comparison). The file is never copied automatically because it holds secrets; the `cp` command is surfaced as the user's action.

The browser-availability probe adopts the convention established by `wcag-compliance-reviewer` 1.5.2: rather than silently skipping the preview block when the browser MCP is unavailable, the skill states `UNVERIFIED — no browser` and carries that string forward. The `pr-agent` body template addition ensures the marker reaches the PR where a reviewer would see it.

The headless-default additions follow `plan-agent build`'s wording. Under `claude -p` the `AskUserQuestion` tool is unavailable; without named defaults the skill improvises at exactly the gates designed to stop it.

The `external-blocker` class in `ci-autofix.md` is the CI triage counterpart: an expired token or billing block is not a code defect and should not consume the three-attempt autofix cap. The all-jobs-failed-with-no-log condition is the key signal for quota blocks, where no failure text exists to pattern-match.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [harden-ship-preflight](plans/harden-ship-preflight.md)
