# Add team-defaults plugin

> Create `kit/plugins/team-defaults/` carrying shareable agents and global rules, with a `sync-rules` skill that installs the rules into `~/.claude/rules/` with per-file confirmation, and register it in the marketplace at v0.1.0.

<!-- generated:start -->

**Status:** Shipped 2026-07-13 **Plan:** [add-team-defaults-plugin.md](plans/add-team-defaults-plugin.md)
**Type:** feature

## What shipped

- Created `kit/plugins/team-defaults/` with `ts-commenter` and `css-generator` agents and four global rules plus a plan skeleton
- Rewrote the hook reference in the bundled `plan-mode.md` to remove the machine-local path
- Wrote `.claude-plugin/plugin.json`, `skills/sync-rules/SKILL.md`, `README.md`, and `CHANGELOG.md`
- Registered `team-defaults` v0.1.0 in `.claude-plugin/marketplace.json` under the `productivity` category
- Extended `tests/publish/smoke-clean-dist.sh` and updated the CLAUDE.md plugin table

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/team-defaults/` | Full plugin directory (agents, rules, skill, metadata) | Missing |
| `.claude-plugin/marketplace.json` | team-defaults v0.1.0 entry | Modified |
| `tests/publish/smoke-clean-dist.sh` | Extended plugin list | Modified |

## How it works

The plugin addresses the gap in distributing team-wide `~/.claude/` defaults: hand-copying dotfiles does not version or update them, and the repo is already a plugin marketplace, making a plugin the natural distribution channel.

Agents and rules were copied from `~/.claude/` with two exclusions: the `ticket-creator.md` agent was not included because it is specific to a single project (`astro-basics`), and vendored skills were excluded as they already have their own distribution path. The bundled `plan-mode.md` rule had its `~/.claude/hooks/validate-plan-filename.py` path reference rewritten because teammates installing the plugin would not have that hook at that path — the hook ships with `plan-agent` instead.

The `sync-rules` skill installs rules from the plugin into `~/.claude/rules/` with per-file confirmation, letting each team member selectively adopt defaults without overwriting custom rules they have already set.

The plugin is registered via a relative `git-subdir` source in `marketplace.json` with no `version` key inside the plugin's own `plugin.json`, following the repo's convention that version lives only in the marketplace manifest.

Note: this plugin was later retired (2026-08-23) as unused — rule distribution is covered by `settings-sync` and the bundled rule copies had drifted from `~/.claude/rules/`. Source is recoverable from git history.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-team-defaults-plugin.md](plans/add-team-defaults-plugin.md)
