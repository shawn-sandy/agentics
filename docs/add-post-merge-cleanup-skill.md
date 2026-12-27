# Look inside the worktree before deleting it

> Add a `post-merge-cleanup` skill to git-agent that removes merged branches and their worktrees only after inspecting each worktree for uncommitted work.

<!-- generated:start -->

**Status:** Shipped 2026-08-15 **Plan:** [add-post-merge-cleanup-skill.md](plans/add-post-merge-cleanup-skill.md)
**Type:** feature

## What shipped

- A new `post-merge-cleanup` skill in git-agent with a Safety Contract of four absolutes: never `git worktree remove --force`, never remove a worktree whose `git status --porcelain` is non-empty, never `git branch -D` without a confirmed merged PR, and never `rm` a path outside the worktrees root. (The existing external tool, `commit-commands:clean_gone`, force-removes worktrees unattended; an unforced `git worktree remove` already refuses a dirty tree, so checking first delegates the safety property to git.)
- Dual-signal branch selection: a branch is cleanable if `git branch --merged origin/<default>` lists it **or** a merged PR exists for it (ancestry alone cannot see squash-merged branches, which are most of the real backlog). Without `gh` it degrades to ancestry only and says the list is incomplete.
- A default single-branch flow with a cwd self-deletion guard, plus `--all` for a repo-wide sweep (one report table, blocked dirty worktrees listed with their files, per-item approval) and `--dirs` for unregistered leftover directories (evidence printout, per-directory confirmation, containment check).
- A fixture-repo test, `tests/plugins/test-post-merge-cleanup.sh`, wired into CI, plus README, CHANGELOG, and version bump (git-agent 4.19.0 at the time).

> See [CHANGELOG v4.19.0](../kit/plugins/git-agent/CHANGELOG.md) (heading "v4.19.0 — 2026-08-15 — post-merge cleanup that looks before it deletes") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` | Skill instructions: scope, safety contract, single-branch flow | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/detection.md` | Dual-signal selection and degraded mode | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/sweep.md` | Repo-wide sweep report and gates | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/stale-directories.md` | Unregistered-directory rules and removal rails | Created |
| `tests/plugins/test-post-merge-cleanup.sh` | Fixture-repo objective test and contract greps | Created |
| `.github/workflows/check-plugin-versions.yml` | CI step running the new test | Modified |
| `kit/plugins/git-agent/README.md` | Skills table | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Release notes (v4.19.0) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (4.18.0 → 4.19.0; value has since moved on) | Modified |
| `README.md` | Generated Plugin Reference Table | Modified |
| `docs/prompts/proposal-add-post-merge-cleanup.md` | Grounding proposal cited by the plan | Created (pre-existing input) |

## How it works

`kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` first exits plan mode, then Step 1 resolves scope from `/git-agent:post-merge-cleanup [<branch>|<worktree-path>] [--all] [--dirs]`. A named target resolves to a branch or a worktree path; matching neither is an error rather than a silent fall-back to the current branch.

The single-branch flow confirms the branch is cleanable by either signal (defined in `references/detection.md`), refuses when the working directory is inside the target worktree, inspects with `git status --porcelain`, and stops with the file list when output is non-empty. Only on approval does it run an unforced `git worktree remove` from outside, then delete the branch with `-d`, or `-D` only where a merged PR is confirmed.

`references/sweep.md` and `references/stale-directories.md` carry the `--all` and `--dirs` passes. The directory pass removes only paths that are absent from `git worktree list`, have no admin directory under `.git/worktrees/`, and have a dangling or missing `.git` file, after printing size, file count, and recent files.

The test builds a throwaway fixture repo, leaves one worktree dirty, and asserts it survives intact. It also contains contract greps that forbid `worktree remove --force` and bare `branch -D` inside fenced code blocks, and a portability check added after a GNU-only `find` form failed in end-to-end verification.

Since this plan shipped, the skill's `allowed-tools` has gained `mcp__ccd_session_mgmt__get_session`, from a later fix (commit `86412c3a`, "finish post-merge-cleanup inside an app session's worktree", 4.23.1), which is not part of this plan.

## How to use it

Activation (from the `description` field): "Removes merged branches and worktrees after checking for uncommitted work. Detects squash-merged branches and stale directories. Use when clearing up after a merge."

```text
/git-agent:post-merge-cleanup                  # current branch and its worktree
/git-agent:post-merge-cleanup my-feature       # a named branch or worktree path
/git-agent:post-merge-cleanup --all            # repo-wide sweep
/git-agent:post-merge-cleanup --dirs           # unregistered leftover directories only
```

## Commit history

The plan's window (2026-08-15 to today, since there is no `modified` date) returned 3 commits; the repository's history begins on 2026-08-30, so none is the original implementing commit.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `86412c3a` | 2026-10-26 | fix(git-agent): finish post-merge-cleanup inside an app session's worktree (4.23.1) (#657) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-post-merge-cleanup-skill.md](plans/add-post-merge-cleanup-skill.md)
- Related docs: [proposal-add-post-merge-cleanup.md](prompts/proposal-add-post-merge-cleanup.md)
- Changelog: [git-agent CHANGELOG v4.19.0](../kit/plugins/git-agent/CHANGELOG.md)
