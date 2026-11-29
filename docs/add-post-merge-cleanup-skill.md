# Add Post-Merge Cleanup Skill

> Adds the `post-merge-cleanup` skill to git-agent for sweeping stale branches, deleted-plan artifact directories, and leftover worktrees after a merge.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-post-merge-cleanup-skill.md](plans/add-post-merge-cleanup-skill.md)
**Type:** feature

## What shipped

- Added `git-agent/skills/post-merge-cleanup/SKILL.md` — the cleanup skill with three reference docs: `references/detection.md`, `references/sweep.md`, and `references/stale-directories.md`.
- Added `.github/workflows/check-plugin-versions.yml` CI workflow that enforces the CLAUDE.md version-bump rule on every PR.
- Added `tests/plugins/test-post-merge-cleanup.sh` integration test.
- Bumped `git-agent` to 4.19.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` | Skill instructions | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/detection.md` | Stale-artifact detection logic | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/sweep.md` | Branch and worktree sweep rules | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/stale-directories.md` | Stale directory patterns | Created |
| `.github/workflows/check-plugin-versions.yml` | CI version-bump enforcement | Created |
| `tests/plugins/test-post-merge-cleanup.sh` | Integration test | Created |
| `.claude-plugin/marketplace.json` | Version bump to git-agent 4.19.0 | Modified |

## How it works

After a PR merges, several artifacts accumulate: the merged branch itself, any local worktrees that were checked out during review, and sometimes build-output directories tied to the branch name. `post-merge-cleanup` runs a three-pass sweep: (1) detection — identifies which artifacts are stale relative to the merged branch; (2) sweep — deletes stale remote and local branch refs and pruned worktrees after user confirmation; (3) stale-directory scan — reports (but does not auto-delete) directories matching patterns in `references/stale-directories.md`, leaving the final delete decision to the user.

The `.github/workflows/check-plugin-versions.yml` workflow was included in this plan because the same PR added version-enforcement infrastructure; it runs `node scripts/check-plugin-versions.mjs` on every PR to catch missing version bumps before they reach `main`.

## How to use it

```
/git-agent:post-merge-cleanup                    # clean up after the most recent merge
/git-agent:post-merge-cleanup my-feature-branch  # specify the merged branch explicitly
```

The skill asks for confirmation before deleting any branch or worktree. Directory cleanup is reported but not automated.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-post-merge-cleanup-skill.md](plans/add-post-merge-cleanup-skill.md)
