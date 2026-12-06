# Let post-merge-cleanup finish when the session stands in the worktree

> Make `/git-agent:post-merge-cleanup` complete a cleanup from inside a Claude desktop app session's own worktree by deleting the branch and handing the worktree back to the app, instead of refusing and printing an unpasteable shell command.

<!-- generated:start -->

**Status:** Shipped 2026-10-26 **Plan:** [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
**Type:** fix

## What shipped

- `post-merge-cleanup/SKILL.md` updated: step 2 branches on whether `get_session("self")` reports a `worktreePath` equal to the target; steps 4 and 5 extended with the app path; `get_session` added to `allowed-tools`
- `references/sweep.md` updated to skip the session's own worktree in a `--all` sweep
- Branch is deleted before the archive: worktree is first detached onto `origin/<default>` (from inside the worktree, so `-d` judges against `origin/<default>` rather than a potentially stale local default branch)
- `archive_session` deliberately kept out of `allowed-tools` so the app's own approval card is what authorizes archiving a session open on screen
- Non-app sessions still stop, but the handoff is now a slash command inline rather than inside a shell block
- git-agent bumped to 4.23.1
- `tests/plugins/test-post-merge-cleanup.sh` extended with sections 11 and 12 (45 checks total)
- `README.md` regenerated (plugin table version cell)

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` | Steps 2, 4, 5; `get_session` in `allowed-tools` | Modified |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/sweep.md` | Skip session's own worktree in app sweeps | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.23.1 entry | Modified |
| `kit/plugins/git-agent/README.md` | One sentence about app-session support | Modified |
| `tests/plugins/test-post-merge-cleanup.sh` | Sections 11 and 12 (5 new checks pinning app path) | Modified |
| `.claude-plugin/marketplace.json` | git-agent 4.23.0 → 4.23.1 | Modified |
| `README.md` | Plugin table regenerated | Modified |

## How it works

**Root cause.** When the merged PR's branch is checked out in a desktop app session's worktree, `post-merge-cleanup` previously stopped because it assumed the worktree needed `git worktree remove`. Removing an app worktree from under the app leaves the session with no working directory and works against the app's reuse pool. The correct action for an app session is to hand the worktree back to the app via `archive_session`, which lets the app park it detached on the default branch for reuse (or reap it).

**App-session detection.** The skill identifies an app session by calling `get_session("self")` and checking whether the reported `worktreePath` equals the target worktree. The `.claude/worktrees/` path alone is insufficient because hand-made worktrees live there too.

**Detach-then-delete.** The branch delete happens before the archive because the archive ends the conversation. `git` will not delete a branch checked out in any worktree, so the worktree is first detached onto `origin/<default>`. The detach runs inside the worktree (not the main checkout) so `-d` judges merge status against `origin/<default>` rather than a local default branch that may be stale. A refused delete stops before the archive.

**Sweep safety.** The `--all` sweep was updated to skip a worktree that belongs to the running app session, because archiving it would end the conversation mid-sweep.

**Tests.** Sections 11 and 12 of `test-post-merge-cleanup.sh` extract the skill's app-path block and run it from inside a fixture worktree shaped like an app session. The checks fail if the block stops deleting the branch, parks the worktree anywhere but `origin/main`, removes the worktree itself, or touches the main checkout. Adversarial mutants were also checked: dropping the detach target, deleting from the repo root, and using `-D` instead of `-d` each turn at least one check red.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `86412c3` | 2026-10-26 | fix(git-agent): finish post-merge-cleanup inside an app session's worktree (4.23.1) (#657) |

<!-- generated:end -->

## References

- Plan: [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
