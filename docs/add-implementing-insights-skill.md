# Add the implementing-insights skill to memory-tools

> The 2026-08-19 usage-insights session established a repeatable workflow for acting on usage-insights reports.

<!-- generated:start -->

**Status:** Shipped 2026-08-19 **Plan:** [add-implementing-insights-skill.md](plans/add-implementing-insights-skill.md)
**Type:** feature

## What shipped

- `implementing-insights` as a third skill in the `memory-tools` plugin: triage every report recommendation against existing config, place each open item at the right config layer (plugin / user-global / repo), implement one item per PR, and clean up. (Workflow-shaped behavior belongs in the versioned plugin.)
- Conformance to repo skill-authoring conventions: three-part description within the 200-char budget, `allowed-tools` including `ToolSearch` and `ExitPlanMode`, the plan-mode guard, and generalized (non-personal) paths. (These are enforced by tests.)
- Removal of the personal-skill copy at `~/.claude/skills/implementing-insights/` so it cannot shadow the plugin skill.
- A `memory-tools` `4.2.0` MINOR bump recorded only in `marketplace.json`, with description and keywords mirrored in `plugin.json` and no `version` there.
- A CHANGELOG entry and README documentation of the skill.

> See [CHANGELOG v4.2.0](../kit/plugins/memory-tools/CHANGELOG.md#v420--2026-08-19--usage-insights-follow-through) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md` | Skill instructions | Created (moved from `~/.claude/skills/implementing-insights/`) |
| `kit/plugins/memory-tools/.claude-plugin/plugin.json` | Plugin manifest; contains no `version` | Modified |
| `kit/plugins/memory-tools/CHANGELOG.md` | `v4.2.0` entry | Modified |
| `kit/plugins/memory-tools/README.md` | Skills table and structure docs | Modified |
| `.claude-plugin/marketplace.json` | Version bump to `4.2.0` | Modified |
| `~/.claude/skills/implementing-insights/` | Personal copy to be deleted | Not present on this machine (consistent with removal; not independently verifiable) |

## How it works

The skill lives at `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md`. Its current frontmatter reads: description "Implements usage-insights report findings across local repos. Triages against config; implements open items, each with a live record. Use when the user asks to implement insights findings." and `allowed-tools: Read, Grep, Glob, Bash, Edit, Write, WebFetch, Agent, AskUserQuestion, Artifact, ToolSearch, ExitPlanMode`.

The skill has since evolved well past 4.2.0: the plugin CHANGELOG records `v4.3.0` (repo discovery, see [add-insights-repo-discovery](add-insights-repo-discovery.md)), `v4.3.1` (stricter repo resolution), `v4.4.0` (a live record per item), and `v4.5.0` (drops a `bin/` wrapper). The `Artifact` tool and "live record" wording in today's frontmatter come from 4.4.0, not from this plan.

The plugin's `plugin.json` has no `version` key, matching the repo rule that `version` lives only in `marketplace.json`.

## How to use it

Activation: use when the user asks to implement usage-insights findings. Invoke it as the `memory-tools` plugin's `implementing-insights` skill, for example by asking Claude to implement the findings from an insights report.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `7a4214ff` | 2026-09-26 | feat(memory-tools): implementing-insights publishes a live record per item (4.4.0) (#638) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_This clone's history begins 2026-08-30, so the original 4.2.0 commit is not visible._

<!-- generated:end -->

## References

- Plan: [add-implementing-insights-skill.md](plans/add-implementing-insights-skill.md)
- Related docs: [add-insights-repo-discovery](add-insights-repo-discovery.md), [memory-tools how-to guide](guides/how-to/memory-tools.md)
- Changelog: [memory-tools v4.2.0](../kit/plugins/memory-tools/CHANGELOG.md#v420--2026-08-19--usage-insights-follow-through)
