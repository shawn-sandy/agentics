# Look inside the worktree before deleting it

> Add a `post-merge-cleanup` skill to git-agent that inspects each worktree for uncommitted work before removal, detects squash-merged branches, and reports unregistered leftover directories.

<!-- generated:start -->

**Status:** Shipped 2026-08-15 **Plan:** [add-post-merge-cleanup-skill](plans/add-post-merge-cleanup-skill.md)
**Type:** feature

## What shipped

- Created `git-agent:post-merge-cleanup` with a Safety Contract (four absolutes: no `--force` removal, no removal on non-empty porcelain, no `-D` without confirmed merged PR, no `rm` outside the worktrees root).
- Authored `references/detection.md` with dual-signal selection: a branch is cleanable when `git branch --merged origin/<default>` lists it **or** `gh pr list --head <branch> --state merged` returns a PR; degrades gracefully to ancestry-only when `gh` is unavailable, with an explicit incompleteness warning.
- Authored `references/sweep.md` for the repo-wide sweep: one pre-action table with qualifying signal, worktree path, and dirty-file count; per-item approval with batch approval as a deliberate separate answer.
- Authored `references/stale-directories.md` with evidence rules and removal rails for unregistered directories.
- Added `tests/plugins/test-post-merge-cleanup.sh` with fixture-repo tests and forbidden-flag contract greps.
- Wired the test into `.github/workflows/check-plugin-versions.yml`, updated README and CHANGELOG, bumped git-agent to 4.19.0.
- Regenerated root README Plugin Reference Table via `scripts/build-readme-table.mjs`.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` | Skill definition — activation, safety contract, single-branch flow | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/detection.md` | Dual-signal selection and degraded mode | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/sweep.md` | Repo-wide sweep report and gates | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/stale-directories.md` | Unregistered-directory evidence rules | Created |
| `tests/plugins/test-post-merge-cleanup.sh` | Fixture-repo smoke test | Created |
| `.github/workflows/check-plugin-versions.yml` | CI workflow | Modified |
| `kit/plugins/git-agent/README.md` | Plugin documentation | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |
| `README.md` | Root Plugin Reference Table | Modified |

## How it works

The design hinge is git's default refusal: an unforced `git worktree remove` already fails on a dirty tree. By checking `git status --porcelain` first and delegating removal to the unforced command, the skill inherits that safety property from git rather than reimplementing it. No `git worktree remove --force` appears in any fenced code block.

Branch selection cannot rely on commit ancestry alone because git-agent squash-merges. A squash merge replays the branch as one new commit with a different SHA, so the branch's own commits never become ancestors of `main`. Measured against this repo, `git branch --merged origin/main` found 84 of 380 cleanable branches — the remaining 296 (78%) are invisible to the ancestry test. The skill therefore takes either signal: ancestry **or** a merged PR via `gh pr list`. `-D` is permitted only when a merged PR supplies positive evidence; ancestry-qualified branches use `-d` and accept git's refusal.

The single-branch flow in SKILL.md: confirm the branch is cleanable, refuse if the current working directory is inside the target worktree (self-deletion guard), inspect with `git status --porcelain` and stop with the file list when output is non-empty for any reason (untracked, staged, or unstaged), then on approval run `git worktree remove <path>` from outside the worktree followed by `git branch -d` or `-D`.

For unregistered directories — absent from `git worktree list`, with no `.git/worktrees/<name>` admin directory, and whose `.git` file is dangling or missing — `git status` cannot inspect them. Removal therefore requires printing size, file count, and most recently modified files, then a per-directory confirmation, a check that the resolved path is inside the worktrees root, and a refusal of any path the detection step did not itself produce.

## How to use it

```text
# Clean up a specific merged branch
/git-agent:post-merge-cleanup my-feature-branch

# Repo-wide sweep (--sweep flag, requires confirmation)
/git-agent:post-merge-cleanup --sweep
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-post-merge-cleanup-skill](plans/add-post-merge-cleanup-skill.md)
