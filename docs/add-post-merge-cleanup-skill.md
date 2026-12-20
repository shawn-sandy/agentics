# Look inside the worktree before deleting it

> Adds git-agent `post-merge-cleanup`, which removes merged branches and worktrees only after checking for uncommitted work, and detects squash-merged branches.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-post-merge-cleanup-skill.md](plans/add-post-merge-cleanup-skill.md) **Type:** feature

## What shipped

- Added the `post-merge-cleanup` skill with a Safety Contract (never `git worktree remove --force`, never remove a dirty worktree).
- Added `references/detection.md`: dual-signal selection (`git branch --merged` or a merged PR) and a read-only inventory.
- Added the default single-branch flow, refusing when the cwd is inside the target worktree.
- Added `references/sweep.md` for the repo-wide, per-item-approved sweep and `references/stale-directories.md` for unregistered leftover directories.
- Added `tests/plugins/test-post-merge-cleanup.sh` (fixture repo) and wired it into `.github/workflows/check-plugin-versions.yml`.
- Updated the git-agent README, CHANGELOG, marketplace version (4.18.0 → 4.19.0) and regenerated the root Plugin Reference Table.

> See [CHANGELOG git-agent v4.19.0](../kit/plugins/git-agent/CHANGELOG.md#v4190--2026-08-15--post-merge-cleanup-that-looks-before-it-deletes) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` | activation, the safety contract, and the default single-branch flow | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/detection.md` | dual-signal selection, the degraded mode, and the read-only inventory | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/sweep.md` | the repo-wide sweep report and its gates | Created |
| `kit/plugins/git-agent/skills/post-merge-cleanup/references/stale-directories.md` | unregistered-directory evidence rules and removal rails | Created |
| `tests/plugins/test-post-merge-cleanup.sh` | fixture-repo objective test plus contract greps | Created |
| `.github/workflows/check-plugin-versions.yml` | run the new test in CI | Modified |
| `kit/plugins/git-agent/README.md` | add the skill to the Skills table | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.19.0 entry | Modified |
| `.claude-plugin/marketplace.json` | bump git-agent 4.18.0 to 4.19.0 | Modified |
| `README.md` | Plugin Reference Table, regenerated via the canonical generator, never hand-edited | Modified |

## How it works

`kit/plugins/git-agent/skills/post-merge-cleanup/SKILL.md` states the safety contract and the default flow: confirm the branch is cleanable by either signal, inspect `git status --porcelain`, and stop with the file list if anything is dirty. The three reference files hold the detection rules, the sweep report and its gates, and the evidence rules for stale directories.

The fixture test creates an ancestry-merged and a squash-merged branch, each with a worktree, and leaves one worktree dirty to assert it survives. Later commits touched the skill: `86412c3` (4.23.1) made it finish inside an app session's worktree (the current `allowed-tools` includes `mcp__ccd_session_mgmt__get_session`) and `8a8a392` (4.25.0) removed model pins.

## How to use it

Frontmatter description: "Removes merged branches and worktrees after checking for uncommitted work. Detects squash-merged branches and stale directories. Use when clearing up after a merge."

Invoke as `/git-agent:post-merge-cleanup` (single branch by default; the repo-wide sweep sits behind an explicit flag described in `references/sweep.md`).

## Commit history

Commits touching the plan file and the shipped source paths (shared files such as `marketplace.json`, READMEs and CHANGELOGs excluded because every release touches them).

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8a8a392` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `86412c3` | 2026-10-26 | fix(git-agent): finish post-merge-cleanup inside an app session's worktree (4.23.1) (#657) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-post-merge-cleanup-skill.md](plans/add-post-merge-cleanup-skill.md)
- Related docs: None found.
- Changelog: [CHANGELOG git-agent v4.19.0](../kit/plugins/git-agent/CHANGELOG.md#v4190--2026-08-15--post-merge-cleanup-that-looks-before-it-deletes)
