# Refactor commit-agent to Push Without Asking

> A direct `/git-agent:commit-agent` run now commits and pushes with no prompt, always to the branch's own name, never to the default branch; every caller skill that delegates to commit-agent still stops before the push.

<!-- generated:start -->

**Status:** Shipped 2026-10-08 **Plan:** [refactor-commit-agent-auto-push](plans/refactor-commit-agent-auto-push.md)
**Type:** refactor

## What shipped

- Replaced Steps 5–6 in `commit-agent/SKILL.md` with one Step 5: guard the default branch (read live from `git ls-remote --symref origin HEAD`, plus `main` and `master`; stop if it cannot be read), then run `git push -u origin <current-branch>`
- Removed the `AskUserQuestion` push prompt; direct invocations now push automatically
- Marked every `Invoke ... commit-agent` call site (tdd-loop Steps 3 and 6, tdd-fix Step 7, `references/handoff.md`) as delegated, so those callers still stop before the push
- Updated `kit/plugins/git-agent/README.md`, `docs/guides/how-to/git-agent.md`, the `agent-commit` README rationale, and `ship-autonomous/references/pr-events.md` to remove references to the removed prompt
- Added `tests/plugins/test-commit-agent-auto-push.sh` asserting push-step presence, no `AskUserQuestion`, named-branch push, default-branch guard, and delegated-call markers
- Bumped git-agent to 4.23.0, code-testing-agent to 3.6.1; regenerated root README table

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/commit-agent/SKILL.md` | Steps 5–6 replaced with auto-push Step 5 | Modified |
| `tests/plugins/test-commit-agent-auto-push.sh` | Objective-verification test | Created |
| `kit/plugins/git-agent/README.md` | Removed push-prompt documentation | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | 4.23.0 entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent 4.22.x → 4.23.0 | Modified |

## How it works

The `AskUserQuestion` push gate was added in git-agent 4.10.0. Removing it requires guarding the default branch explicitly, because the prompt was the only gate. A branch cut from `origin/main` with `git checkout -b <branch> origin/main` tracks `origin/main`, so a bare `git push` or a push derived from the `@{u}` upstream probe would push to the base branch. The fix reads the default branch live from `git ls-remote --symref origin HEAD` and falls back to `main`/`master`; if the default branch cannot be read, the skill stops rather than guessing.

The named-branch push (`git push -u origin <current-branch>`) is the core behavior: it always names the branch explicitly, so a branch tracking `origin/main` pushes to its own name instead of following the upstream. The `-u` flag sets tracking going forward so subsequent plain `git push` calls work as expected.

The delegation markers are the companion change. Skills that call commit-agent as a sub-step — `tdd-loop`, `tdd-fix` — were previously protected by the now-removed prompt. Without explicit delegation markers, those callers would push every intermediate failing-test commit. The fix adds "this call is delegated — stop before the push" language to each `Invoke ... commit-agent` callsite, which the test verifies by grepping for the marker text.

The test was written first (Step 1) to watch it fail, confirming it actually tests the behavior rather than the new state. Seven mutants were verified: renamed step, prose ask, inverted guard, guard after push, bare push, missing description, and dropped default lookup each fail exactly one assertion.

`agent-commit` behavior is unchanged; it is a separate command with its own push logic.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `052d88c` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646) |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [refactor-commit-agent-auto-push](plans/refactor-commit-agent-auto-push.md)
