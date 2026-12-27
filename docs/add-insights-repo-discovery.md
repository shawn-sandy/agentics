# Add repo discovery and global-dir fallback to implementing-insights

> Makes `implementing-insights` resolve target repos discover-first from `~/.claude/projects/` slugs, and routes workflow-shaped items to `~/.claude/` when no personal plugin repo exists.

<!-- generated:start -->

**Status:** Shipped 2026-08-20 **Plan:** [add-insights-repo-discovery](plans/add-insights-repo-discovery.md)
**Type:** feature

## What shipped

- Rewrote Step 3's resolution paragraph in `SKILL.md` as a three-step sequence: `~/.claude/projects/` slug inventory → name-suffix match against real git checkout → ask-for-directory fallback
- Added plugin-layer fallback: no personal plugin repo → route workflow-shaped items to `~/.claude/`
- Removed all machine-specific hardcoded paths from the skill body
- Bumped `memory-tools` to `4.3.0` in `marketplace.json` with CHANGELOG entry and README sync

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md` | Skill — updated resolution logic | Modified |
| `kit/plugins/memory-tools/CHANGELOG.md` | v4.3.0 entry | Modified |
| `kit/plugins/memory-tools/README.md` | Version line and step list | Modified |
| `.claude-plugin/marketplace.json` | Version bump to 4.3.0 | Modified |

## How it works

The `implementing-insights` skill (memory-tools 4.2.0) previously resolved target repos passively: it read repo names from the insights report and immediately asked the user for a path when any name was not found. This made the skill impractical for marketplace users who have no machine-specific knowledge baked in.

The rewritten Step 3 resolution is a three-step sequence. First, it builds a repo inventory from `~/.claude/projects/` slug names — this directory exists on every Claude Code install, and every repo the insights report can name must have a session there, so the slug list covers the full candidate set. Worktree slugs are filtered out by the `-claude-worktrees-` marker; non-alphanumeric characters in real directory paths are encoded as `-` (matching Claude Code's slug encoding), making the approach hold on Windows as well.

Second, each candidate slug is matched against the repo name by suffix: if the slug ends with the target name (allowing for path separators encoded as `-`), the skill verifies the slug actually points at a real git checkout before accepting it. This avoids false positives from name collisions.

Only when neither step produces a confirmed match does the skill fall back to asking the user — but it asks for a projects directory to scan one level deep, not for the specific per-repo path, keeping the prompt generic.

For workflow-shaped items (items that belong in a plugin rather than a project config), the skill previously assumed the user maintains a personal plugin repo. The new fallback routes these items to `~/.claude/` when no such repo is found — the next-best location on any install.

## How to use it

```text
/memory-tools:implementing-insights
```

The resolution improvements are transparent to the user. The skill now finds most repos automatically without prompting.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-insights-repo-discovery](plans/add-insights-repo-discovery.md)
