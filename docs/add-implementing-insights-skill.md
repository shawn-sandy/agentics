# Add the implementing-insights skill to memory-tools

> Ships `implementing-insights` as a third skill in `memory-tools` (v4.2.0), moving it from a personal `~/.claude/skills/` copy into the versioned plugin for portability and machine-sync.

<!-- generated:start -->

**Status:** Shipped 2026-08-19 **Plan:** [add-implementing-insights-skill](plans/add-implementing-insights-skill.md)
**Type:** feature

## What shipped

- Moved `implementing-insights` from `~/.claude/skills/implementing-insights/` to `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md`
- Rewrote `SKILL.md` frontmatter and body to repo conventions: three-part description ≤200 chars, `allowed-tools` including `ToolSearch` and `ExitPlanMode`, verbatim plan-mode guard as first step
- Generalized personal absolute paths in the skill body to relative references
- Bumped `memory-tools` to `4.2.0` in `marketplace.json` only (no version in `plugin.json`)
- Added `v4.2.0` CHANGELOG entry and updated plugin README (skills table, section, structure tree)
- Removed the personal `~/.claude/skills/implementing-insights/` copy

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md` | Skill — triage and implement usage-insights recommendations | Created |
| `kit/plugins/memory-tools/CHANGELOG.md` | v4.2.0 entry | Modified |
| `kit/plugins/memory-tools/README.md` | Skills table and structure tree | Modified |
| `.claude-plugin/marketplace.json` | Version bump to 4.2.0 | Modified |

## How it works

The 2026-08-19 usage-insights session established a repeatable workflow for acting on usage-insights reports: triage every recommendation against existing config, place each open item at the correct config layer (plugin / user-global / repo), implement one item per PR with worktree isolation for parallel agents, and clean up afterward.

The personal skill copy at `~/.claude/skills/implementing-insights/` worked on one machine but was invisible to others and unversioned. The repo's config-layer placement rule — workflow-shaped behavior belongs in a user plugin, not a personal skill — calls for moving it into `memory-tools`, the plugin that already owns Claude Code configuration quality via `agentic-memory-management` and `path-rules-advisor`.

The SKILL.md rewrite applies three repo conventions that the personal copy lacked: the `plugin-patterns.md` plan-mode guard as the literal first step, a three-part description within the 200-char budget (checked by `test-description-budget.sh`), and generalized file paths replacing any machine-specific absolutes. The `allowed-tools` list covers every tool the skill invokes, including `ToolSearch` for dynamic tool loading and `ExitPlanMode` for the plan-mode guard.

The marketplace version lives only in `.claude-plugin/marketplace.json` at `4.2.0`; no `version` key is added to the plugin's `plugin.json`, which would silently override the marketplace value per the repo's CLAUDE.md gotcha. The auto-discovering test suite (`tests/run-all.sh`) sweeps every `kit/plugins/**/skills/**/SKILL.md`, so the new skill's guard and description are covered without any CI wiring changes.

## How to use it

```text
/memory-tools:implementing-insights
```

Triages a usage-insights report, places recommendations at the correct config layer, and guides worktree-isolated implementation one item at a time.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-implementing-insights-skill](plans/add-implementing-insights-skill.md)
