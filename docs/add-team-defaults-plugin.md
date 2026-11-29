# Add team-defaults plugin

> Creates `kit/plugins/team-defaults/` to distribute shareable agents and global rules to teammates via the plugin marketplace at v0.1.0.

<!-- generated:start -->

**Status:** Shipped 2026-08-27 **Plan:** [add-team-defaults-plugin.md](plans/add-team-defaults-plugin.md)
**Type:** feature

## What shipped

- Created `kit/plugins/team-defaults/` with two agents (`ts-commenter`, `css-generator`), four rules (`plan-mode.md`, `component-driven-ui.md`, `typescript-jsdoc.md`, `review-bot-loops.md`) and a plan skeleton reference at `rules/reference/SKELETON.md`.
- Rewrote the hook reference in the bundled `plan-mode.md` — the original referenced a machine-local `~/.claude/hooks/validate-plan-filename.py` that teammates would not have; the bundled copy points at the plugin's own hook shipped with `plan-agent`.
- Wrote `.claude-plugin/plugin.json` (name only, no version key), `skills/sync-rules/SKILL.md` with `allowed-tools`, `README.md`, and `CHANGELOG.md` following repo plugin-structure conventions.
- Registered `team-defaults` at v0.1.0 in `.claude-plugin/marketplace.json` under the `productivity` category.
- Extended `tests/publish/smoke-clean-dist.sh` to include the new plugin in its roster check; updated the CLAUDE.md plugin table.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/team-defaults/.claude-plugin/plugin.json` | Plugin manifest — name, no version | Created |
| `kit/plugins/team-defaults/agents/ts-commenter.md` | Bundled agent | Created |
| `kit/plugins/team-defaults/agents/css-generator.md` | Bundled agent | Created |
| `kit/plugins/team-defaults/rules/plan-mode.md` | Bundled rule — hook reference rewritten | Created |
| `kit/plugins/team-defaults/rules/component-driven-ui.md` | Bundled rule | Created |
| `kit/plugins/team-defaults/rules/typescript-jsdoc.md` | Bundled rule | Created |
| `kit/plugins/team-defaults/rules/review-bot-loops.md` | Bundled rule | Created |
| `kit/plugins/team-defaults/rules/reference/SKELETON.md` | Bundled plan skeleton | Created |
| `kit/plugins/team-defaults/skills/sync-rules/SKILL.md` | Skill — installs rules into `~/.claude/rules/` with per-file confirmation | Created |
| `kit/plugins/team-defaults/README.md` | Plugin overview, installation, usage | Created |
| `kit/plugins/team-defaults/CHANGELOG.md` | 0.1.0 entry | Created |
| `.claude-plugin/marketplace.json` | team-defaults registration at 0.1.0 | Modified |
| `tests/publish/smoke-clean-dist.sh` | Publish smoke test — plugin roster extended | Modified |

## How it works

The plugin bundles two categories of shared content: agents (reusable task-focused instruction sets) and rules (persistent guidelines that load with every session). The `sync-rules` skill installs the bundled rules into `~/.claude/rules/` with per-file confirmation so teammates can selectively adopt the ones they want without overwriting their own customizations.

The bundled `plan-mode.md` rule was edited before bundling to remove the reference to `~/.claude/hooks/validate-plan-filename.py`. The user's global rule had grown that reference organically; for teammates who install the plugin, the equivalent is the hook shipped with `plan-agent`, so the bundled copy points there instead.

The plugin follows standard marketplace registration: the version lives only in `.claude-plugin/marketplace.json` at 0.1.0 — no `version` key in `plugin.json`, which would silently override the marketplace value.

## How to use it

Install from the marketplace:
```
/plugin marketplace add shawn-sandy/agentics
/plugin install team-defaults@agentics-kit
```

After installation, run `sync team rules` to invoke the `sync-rules` skill, which prompts for confirmation on each rule before installing it to `~/.claude/rules/`.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-team-defaults-plugin.md](plans/add-team-defaults-plugin.md)
