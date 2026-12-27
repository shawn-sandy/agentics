# Fix post-merge-cleanup App Worktree

> Fixes `post-merge-cleanup` to complete a full cleanup from inside a Claude desktop app session's own worktree, instead of stopping and handing the user a command they cannot paste.

<!-- generated:start -->

**Status:** Shipped 2026-10-26  **Plan:** [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
**Type:** fix

## What shipped

- Updated `git-agent/skills/post-merge-cleanup/SKILL.md` to detect when the session is running inside the worktree being cleaned up (via `get_session("self")` checking `worktreePath` against the target).
- When inside an app session's own worktree: delete the remote branch first, then archive the session via `mcp__ccd_session_mgmt__archive_session` with `"self"` — the app takes the clean worktree back automatically.
- Removed the previous dead-end that printed `cd <repo-root> && /git-agent:post-merge-cleanup <branch>` in a bash block (unreachable from a Desktop app shell).
- Bumped git-agent to 4.23.1.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` | App worktree detection and archive path | Modified |
| `.claude-plugin/marketplace.json` | Version bump to git-agent 4.23.1 | Modified |

## How it works

A Claude desktop app session runs inside a managed worktree. `git worktree remove` on a worktree the app owns breaks the app's reuse pool — the worktree is not the user's to delete. The correct cleanup path is to archive the session: `mcp__ccd_session_mgmt__archive_session("self")` ends the conversation and hands the clean worktree back to the app, which can then reuse or reap it.

The skill detects the app-worktree case by calling `get_session("self")` and comparing `session.worktreePath` against the worktree being cleaned. If they match, the skill takes the archive path rather than the standard `git worktree remove` path. The remote branch is deleted first so nothing is left for the user to finish after the archive.

A usage-insights review of session transcripts found this dead end in at least two `513`-category sessions — the skill had been silently failing on the Desktop app for all users since the worktree support shipped.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `86412c3` | 2026-10-26 | fix(git-agent): finish post-merge-cleanup inside an app session's worktree (4.23.1) (#657) |

<!-- generated:end -->

## References

- Plan: [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
