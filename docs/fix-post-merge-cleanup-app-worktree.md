# Let post-merge-cleanup finish when the session stands in the worktree

> Make `/git-agent:post-merge-cleanup` complete a cleanup from inside a Claude desktop app session's own worktree, instead of refusing and handing the job back.

<!-- generated:start -->

**Status:** Shipped 2026-10-26 **Plan:** [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
**Type:** fix

## What shipped

- App-session detection in `post-merge-cleanup`: the skill calls `mcp__ccd_session_mgmt__get_session` with `session_id: "self"` and treats a `worktreePath` equal to the target as an app worktree. Detection by path alone was rejected because hand-made worktrees live under `.claude/worktrees/` too.
- An app path that hands the worktree back to the app instead of running `git worktree remove`: the worktree is detached onto `origin/<default>`, the merged branch is deleted inside the worktree (so `-d` judges against `origin/<default>`, not a possibly stale local default), and only then is the session archived. A refused delete stops before the archive.
- `archive_session` deliberately kept out of `allowed-tools`, so the app's own approval card still appears.
- `--all` sweeps skip an app session's own worktree (`references/sweep.md`).
- Outside an app session the skill still stops, but gives its handoff as an inline slash command rather than a shell block.
- New test sections 11 and 12 in `tests/plugins/test-post-merge-cleanup.sh` (the plan records 45 of 45 passing and mutants going red).
- Not verified, per the plan: the archive call itself was never run, so the first real cleanup in an app-worktree session is that check.

> See [CHANGELOG v4.23.1](../kit/plugins/git-agent/CHANGELOG.md) (entry "v4.23.1 — 2026-10-26") for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` | Skill instructions (steps 2, 4, 5) | Modified |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/sweep.md` | Sweep rules | Modified |
| `tests/plugins/test-post-merge-cleanup.sh` | Test sections 11 and 12 | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.23.1 entry | Modified |
| `kit/plugins/git-agent/README.md` | One sentence | Modified (not re-inspected) |
| `.claude-plugin/marketplace.json` | git-agent 4.23.0 to 4.23.1 (since superseded) | Modified |
| `README.md` | Regenerated plugin table cell | Modified (not re-inspected) |

## How it works

Root cause per the plan: the skill assumed a hand-made worktree that only `git worktree remove` could clear, whereas an app session's worktree belongs to the app, which reuses or reaps it after the session is archived and never deletes the branch.

`SKILL.md` step 2 branches on the `get_session` result; a different or absent `worktreePath`, or a tool that fails to load, stops with the inline handoff. Steps 4 and 5 add the app path: detach onto `origin/<default>`, delete the branch from inside the worktree, then call `mcp__ccd_session_mgmt__archive_session`, which the app confirms with the user. The plan ran the app path in a scratch repo and recorded the branch gone and the worktree clean and detached.

Divergence since release: `allowed-tools` now lists `mcp__ccd_session_mgmt__get_session` as planned, and a later change (4.25.0) removed the skill's model pin.

## How to use it

Run `/git-agent:post-merge-cleanup <branch>` after a PR merges. From inside a desktop app worktree session it deletes the merged branch and then archives the session; elsewhere behaviour is unchanged apart from the inline handoff. Skill description: "Removes merged branches and worktrees after checking for uncommitted work. Detects squash-merged branches and stale directories. Use when clearing up after a merge."

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `86412c3a` | 2026-10-26 | fix(git-agent): finish post-merge-cleanup inside an app session's worktree (4.23.1) (#657) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [fix-post-merge-cleanup-app-worktree.md](plans/fix-post-merge-cleanup-app-worktree.md)
- Related docs: none found
- Changelog: [kit/plugins/git-agent/CHANGELOG.md](../kit/plugins/git-agent/CHANGELOG.md)
