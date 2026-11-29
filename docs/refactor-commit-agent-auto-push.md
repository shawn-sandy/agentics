# Refactor Commit Agent Auto-Push

> Made `commit-agent` push without asking after a successful commit, with a default-branch guard preventing force-pushes to main — shipped as git-agent 4.23.0.

<!-- generated:start -->

**Status:** Shipped 2026-10-08  **Plan:** [refactor-commit-agent-auto-push.md](plans/refactor-commit-agent-auto-push.md)
**Type:** refactor

## What shipped

- `commit-agent` now pushes automatically after a successful commit without prompting the user.
- A default-branch guard checks whether the current branch is `main` or `master` before pushing; if it is, the push is blocked and the user is warned.
- The push uses `-u origin <branch-name>` to set the tracking reference, retrying network errors up to 4 times with backoff.
- Shipped as `git-agent` 4.23.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/git-agent/skills/commit-agent/SKILL.md` | Auto-push and default-branch guard | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.23.0 entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent version bump | Modified |

## How it works

Before this change, `commit-agent` required an explicit confirmation before pushing. In practice the confirmation was always accepted; the extra step added friction without preventing mistakes because users had already reviewed the staged diff before running the skill.

The auto-push path runs immediately after the `git commit` exits 0. The default-branch guard (`git rev-parse --abbrev-ref HEAD` compared against `main` and `master`) catches the most common accidental-push scenario: a user running `commit-agent` on a detached or misnamed branch that happens to track the default. When the guard fires, `commit-agent` stops with an explicit warning and the commit is left local.

Network retry follows the pattern used by other git-agent push paths: exponential backoff (1s, 2s, 4s, 8s) up to 4 attempts, logging each failure.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `052d88c` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646) |

<!-- generated:end -->

## References

- Plan: [refactor-commit-agent-auto-push.md](plans/refactor-commit-agent-auto-push.md)
