# Add repo discovery and global-dir fallback to implementing-insights

> The `implementing-insights` skill (memory-tools 4.2.0) resolved target repos passively: it took repo names from the insights report and asked the user for a path as soon as one was not immediately found.

<!-- generated:start -->

**Status:** Shipped 2026-08-20 **Plan:** [add-insights-repo-discovery.md](plans/add-insights-repo-discovery.md)
**Type:** feature

## What shipped

- Discover-first repo resolution in Step 3 of the skill: build an inventory from `~/.claude/projects/`, match against it, and only then ask the user. (`~/.claude/projects/` exists on every install and is the same usage data the report is generated from.)
- A heuristic for recommendations that name no repo (match by cited identifiers).
- A plugin-layer fallback: with no personal plugin repo, workflow-shaped items route to `~/.claude/`. (Generic plugin users have no plugin repo, so those items would otherwise stall.)
- No machine-specific paths, so the skill is portable to any install including Windows.
- A `memory-tools` `4.3.0` bump with a CHANGELOG entry and README sync.

> See [CHANGELOG v4.3.0](../kit/plugins/memory-tools/CHANGELOG.md#v430--2026-08-20--implementing-insights-discovers-repos-on-its-own) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md` | Skill instructions; Step 3 repo resolution | Modified |
| `kit/plugins/memory-tools/CHANGELOG.md` | `v4.3.0` entry | Modified |
| `kit/plugins/memory-tools/README.md` | Version line and step list | Modified |
| `.claude-plugin/marketplace.json` | Version bump to `4.3.0` | Modified |

## How it works

Step 3 of `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md` now reads "discover first, ask last" and runs a three-part sequence. First, it builds a repo inventory once per run from `~/.claude/projects/`; the shipped text takes the real path from the first `"cwd"` value in a session `*.jsonl` file, falling back to decoding the directory name only when no session files exist, and keeps only paths containing `.git` while dropping temp directories and `/.claude/worktrees/`. Second, it matches by exact basename equality (a suffix match is explicitly not enough) and, for recommendations that name no repo, by cited identifiers via `git log --all --grep` and `package.json`. Third, if still unresolved it asks the user to point at the directory holding their repos and scans one level deep for `.git`.

This diverges from the plan's description: the plan specified slug decoding with name-suffix matching; the `v4.3.1` follow-up (stricter repo resolution) replaced that with the `cwd`-based, exact-basename approach. The plan's `~/.claude/` fallback for workflow-shaped items is covered by the skill's layer-placement text.

## How to use it

No new invocation surface: the behavior is part of the existing `implementing-insights` skill (description: "Implements usage-insights report findings across local repos. … Use when the user asks to implement insights findings."). Repo resolution now happens automatically before any path prompt.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `7a4214ff` | 2026-09-26 | feat(memory-tools): implementing-insights publishes a live record per item (4.4.0) (#638) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_This clone's history begins 2026-08-30, so the original 4.3.0 commit is not visible._

<!-- generated:end -->

## References

- Plan: [add-insights-repo-discovery.md](plans/add-insights-repo-discovery.md)
- Related docs: [add-implementing-insights-skill](add-implementing-insights-skill.md), [memory-tools how-to guide](guides/how-to/memory-tools.md)
- Changelog: [memory-tools v4.3.0](../kit/plugins/memory-tools/CHANGELOG.md#v430--2026-08-20--implementing-insights-discovers-repos-on-its-own)
