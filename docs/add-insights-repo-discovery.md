# Add Repo Discovery to implementing-insights

> Extends `implementing-insights` with automatic repository discovery via `~/.claude/projects/` slug resolution, so the skill can find memory files for any project without a full path.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-insights-repo-discovery.md](plans/add-insights-repo-discovery.md)
**Type:** feature

## What shipped

- Rewrote Step 3 of `memory-tools/skills/implementing-insights/SKILL.md` to discover the active project's memory directory by resolving the working-directory path to its `~/.claude/projects/` slug.
- Bumped `memory-tools` to 4.3.0; updated `marketplace.json`.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md` | Step 3 rewrite — adds repo discovery | Modified |
| `.claude-plugin/marketplace.json` | Version bump to memory-tools 4.3.0 | Modified |

## How it works

Claude Code stores per-project memory under `~/.claude/projects/<slug>/` where the slug is derived from the absolute project path. Previously, `implementing-insights` required the user to have already set a `memoryDirectory` setting pointing at their project memory folder.

The updated Step 3 derives the slug automatically: it hashes the working directory path the same way Claude Code does, then globs `~/.claude/projects/<slug>/` for memory files. If the slug directory exists, those files are loaded alongside global memory. If it does not (new project, or the user has never saved project-scoped memory), the skill falls back to global memory only — no error, no prompt.

This made `implementing-insights` hands-free for the common case where project memory exists but no explicit config has been set.

## How to use it

No configuration required. The skill auto-discovers project memory when invoked from within a git repository or any directory that has a corresponding `~/.claude/projects/` slug.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-insights-repo-discovery.md](plans/add-insights-repo-discovery.md)
