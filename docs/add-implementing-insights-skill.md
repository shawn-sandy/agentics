# Add implementing-insights Skill

> Promotes the `implementing-insights` skill from a personal skill file into the published `memory-tools` plugin, making it available to all plugin users.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-implementing-insights-skill.md](plans/add-implementing-insights-skill.md)
**Type:** feature

## What shipped

- Added `skills/implementing-insights/SKILL.md` to the `memory-tools` plugin; the skill surfaces implementation insights from memory files and past sessions to inform current work.
- Bumped `memory-tools` to 4.2.0; updated `marketplace.json`, `CHANGELOG.md`, and `README.md`.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md` | Skill instructions | Created |
| `kit/plugins/memory-tools/CHANGELOG.md` | 4.2.0 release entry | Modified |
| `kit/plugins/memory-tools/README.md` | Documents new skill | Modified |
| `.claude-plugin/marketplace.json` | Version bump to memory-tools 4.2.0 | Modified |

## How it works

`implementing-insights` reads the project's memory files (`~/.claude/memory/` and `CLAUDE.md`) along with any relevant past session notes to surface patterns, prior decisions, and lessons learned that apply to the current task. It presents them as a compact advisory before implementation begins.

The skill had been living as a personal, non-distributed skill file. Moving it into `memory-tools` packages it with the plugin's existing memory-read infrastructure and makes it installable by any team using the marketplace.

## How to use it

The skill is auto-activated by its description when the user asks Claude to recall implementation insights, review prior decisions, or surface lessons from memory before starting a task. It can also be invoked directly:

```
/memory-tools:implementing-insights
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-implementing-insights-skill.md](plans/add-implementing-insights-skill.md)
