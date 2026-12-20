# Let post-merge-cleanup finish when the session stands in the worktree

> Make `/git-agent:post-merge-cleanup` complete from inside a Claude desktop app session's own worktree instead of refusing and handing the job back.

<!-- generated:start -->

**Status:** Shipped 2026-10-26 **Plan:** [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
**Type:** fix

## What shipped

- The skill recognises an app session when `get_session("self")` reports a `worktreePath` equal to the target (the `.claude/worktrees/` path alone is not enough, since hand-made worktrees live there too).
- In that case it detaches the worktree onto `origin/<default>`, deletes the merged branch from inside the worktree (so `-d` judges against `origin`, not a possibly stale local default), then hands the clean worktree back to the app by archiving the session.
- A refused delete stops before the archive; no `-D` is used.
- `archive_session` is deliberately left out of `allowed-tools` so the app's approval card still appears.
- A `--all` sweep skips the session's own worktree.
- Outside an app session it still stops, but the handoff is a slash command given inline rather than a shell block.
- Shipped as git-agent 4.23.1 with test sections 11 and 12.

> See [git-agent CHANGELOG v4.23.1](../kit/plugins/git-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` | Skill instructions (steps 2, 4, 5; `get_session` in `allowed-tools`) | Modified |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/sweep.md` | Sweep reference | Modified |
| `README.md` | Regenerated plugin table | Modified |
| `tests/plugins/test-post-merge-cleanup.sh` | Test sections 11 and 12 | Modified |
| `kit/plugins/git-agent/README.md` | One-sentence doc update | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.23.1 entry | Modified |
| `.claude-plugin/marketplace.json` | Version bump (git-agent now 5.0.0) | Modified |

## How it works

Step 2 of the skill branches on the `worktreePath` from `mcp__ccd_session_mgmt__get_session`. In an app session, steps 4 and 5 detach, delete the branch, and archive; the app then reuses or reaps the clean worktree. Removing the worktree out from under the app was rejected because it would leave the session with no working directory.

`ExitWorktree` support for CLI `EnterWorktree` sessions was intentionally not added, since no reported failure came from one.

## How to use it

```text
/git-agent:post-merge-cleanup <branch>
```

Run `bash tests/plugins/test-post-merge-cleanup.sh`; the plan recorded 45 of 45 checks passing.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8a8a392` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `86412c3` | 2026-10-26 | fix(git-agent): finish post-merge-cleanup inside an app session's worktree (4.23.1) (#657) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
- Changelog: [git-agent CHANGELOG](../kit/plugins/git-agent/CHANGELOG.md)
