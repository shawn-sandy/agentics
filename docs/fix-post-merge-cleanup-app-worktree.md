# Let post-merge-cleanup finish when the session stands in the worktree

> `post-merge-cleanup` blocked when the Claude desktop app session was inside the target worktree; it now detaches the branch, deletes it, and archives the session instead.

<!-- generated:start -->

**Status:** Shipped 2026-10-26 **Plan:** [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
**Type:** fix

## What shipped

- Detected app-session worktrees via `get_session("self")` checking `worktreePath` against the target, letting the skill distinguish app worktrees from hand-made ones.
- Changed the cleanup path for app sessions: detach the worktree to `origin/<default>`, delete the merged branch from inside the worktree (where `-d` judges against `origin/<default>`), then archive the session rather than trying to remove the worktree directly.
- Added two new test sections (11 and 12) to `tests/plugins/test-post-merge-cleanup.sh` covering the app-session path, requiring all 45 checks to pass.
- Updated the `--all` sweep in `references/sweep.md` to skip the session's own worktree so a sweep doesn't self-terminate mid-run.
- Intentionally excluded `archive_session` from `allowed-tools` so the app's own approval card remains the gate.
- Bumped git-agent from 4.23.0 to 4.23.1 and added the CHANGELOG entry.

> See [CHANGELOG v4.23.1](../kit/plugins/git-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/sweep.md` | Sweep reference | Modified |
| `tests/plugins/test-post-merge-cleanup.sh` | Skill test | Modified |
| `kit/plugins/git-agent/README.md` | Plugin readme | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry | Modified |

## How it works

The skill previously assumed all worktrees were hand-made and tried to call `git worktree remove` on the target. For a Claude desktop app session, this was always the wrong move: the worktree belongs to the app, removing it out from under a running session leaves the conversation with no working directory, and the app has its own reuse pool for clean worktrees.

The fix introduces an app-session detection step in `SKILL.md` Step 2. It calls `get_session("self")` and checks whether the returned `worktreePath` equals the target branch's worktree path. Using `worktreePath` (not just the `.claude/worktrees/` prefix) is important because hand-made worktrees also live there.

When an app session is detected, the cleanup sequence changes. The worktree is first detached onto `origin/<default>` — the same parking position the app uses for reusable worktrees. The branch delete then runs from inside that detached worktree, where `-d` judges reachability against `origin/<default>` rather than a potentially stale local `main`. A refused delete (the branch was not fully merged) stops before archiving.

The archive call itself is not in `allowed-tools`. The app's own approval card is what authorises archiving an open session, and pre-approving the tool would bypass that card. The handoff to the user is a slash command inline in the response, not inside a shell block that zsh cannot paste.

The `--all` sweep path in `references/sweep.md` now skips any worktree that matches the current session's own `worktreePath`, preventing a sweep from archiving the conversation that is running it.

## How to use it

The fix is transparent — `/git-agent:post-merge-cleanup` or `/git-agent:post-merge-cleanup --all` behaves the same as before for non-app sessions. For an app session standing in a merged-branch worktree, the skill now completes the cleanup rather than stopping with a paste-command.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `86412c3a` | 2026-10-26 | fix(git-agent): finish post-merge-cleanup inside an app session's worktree (4.23.1) (#657) |
| `8a8a392f` | 2026-11-14 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |

<!-- generated:end -->

## References

- Plan: [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
- Changelog: [git-agent CHANGELOG](../kit/plugins/git-agent/CHANGELOG.md)
