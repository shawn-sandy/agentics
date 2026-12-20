# Add the implementing-insights skill to memory-tools

> The 2026-08-19 usage-insights session established a repeatable workflow for acting on usage-insights reports.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-implementing-insights-skill.md](plans/add-implementing-insights-skill.md)
**Type:** feature

## What shipped

- `implementing-insights` as a third skill in the `memory-tools` plugin: triage every report recommendation against existing config, place each open item at the right config layer (plugin / user-global / repo), implement one item per PR, then clean up.
- The personal copy at `~/.claude/skills/implementing-insights/` was retired so it cannot shadow the plugin skill (workflow-shaped behavior belongs in the versioned plugin). I could not check that machine-local path from this repo, so that item is taken from the plan.
- Skill conformance: three-part description within the 200-char budget, `allowed-tools` including `ToolSearch` and `ExitPlanMode`, and the plan-mode guard.
- `memory-tools` `4.2.0` in `marketplace.json` only (no `version` in `plugin.json`), with CHANGELOG and README entries.

> See the `v4.2.0` entry in [memory-tools CHANGELOG](../kit/plugins/memory-tools/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md` | Skill instructions | Created |
| `kit/plugins/memory-tools/.claude-plugin/plugin.json` | Description/keywords mirror, no `version` | Modified |
| `kit/plugins/memory-tools/CHANGELOG.md` | `v4.2.0` entry | Modified |
| `kit/plugins/memory-tools/README.md` | Skills table, section, tree | Modified |
| `.claude-plugin/marketplace.json` | Version bump to 4.2.0 | Modified |

## How it works

The skill's overview says insights reports repeat themselves, so triage-before-implement is the core: diff each recommendation against the existing config, implement only genuinely open items, each as its own reviewable change. Step 3 ("Place each open item at the right config layer") routes workflow-shaped behavior to the user's plugins, user-global config to `~/.claude/`, and repo conventions to that repo's `CLAUDE.md` or settings via branch and PR.

Divergence: the shipped `allowed-tools` also includes `Agent`, `Artifact`, `WebFetch`, and the skill now publishes a live record per item, from later changes (see history; `memory-tools` is now past 4.2.0).

## How to use it

Skill description: "Implements usage-insights report findings across local repos. Triages against config; implements open items, each with a live record. Use when the user asks to implement insights findings."

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `7a4214f` | 2026-09-26 | feat(memory-tools): implementing-insights publishes a live record per item (4.4.0) (#638) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Shallow checkout; the original feature commit is not in the available history._

<!-- generated:end -->

## References

- Plan: [add-implementing-insights-skill.md](plans/add-implementing-insights-skill.md)
- Related docs: [memory-tools how-to](guides/how-to/memory-tools.md), [add-insights-repo-discovery.md](add-insights-repo-discovery.md)
- Changelog: [memory-tools CHANGELOG](../kit/plugins/memory-tools/CHANGELOG.md) (v4.2.0)
