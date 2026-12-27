# Add team-defaults plugin

> Create `kit/plugins/team-defaults/` carrying shareable agents and global rules, with a `sync-rules` skill, registered in the marketplace at v0.1.0.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 (plugin later retired, 2026-08-23 per marketplace record) **Plan:** [add-team-defaults-plugin.md](plans/add-team-defaults-plugin.md)
**Type:** feature

> **Retired:** `team-defaults` is no longer in the marketplace or the source tree. `.claude-plugin/marketplace.json` records it under removed plugins (version `0.2.3`, `removedDate` 2026-08-23). The reason given there: zero invocations of `sync-rules` or either agent across all sessions, the bundled rule copies had drifted from `~/.claude/rules/`, and rule distribution is covered by `settings-sync`. Source is recoverable from git history. Per the repo's removed-plugins rule, do not re-add it without explicit confirmation.

## What shipped

The plan intended the following; none of the plugin files exist in the current tree:

- A `team-defaults` plugin bundling the shareable agents (`ts-commenter`, `css-generator`) and four global rules plus a plan skeleton, excluding project-specific `ticket-creator.md` (only team-wide defaults belong).
- A rewrite of the bundled `plan-mode.md` hook reference so teammates do not need a machine-local `~/.claude/hooks/` path.
- A `sync-rules` skill that installs the rules into `~/.claude/rules/` with per-file confirmation.
- A marketplace registration at v0.1.0 (category `productivity`), with no `version` in `plugin.json`.
- Updates to `tests/publish/smoke-clean-dist.sh` and the CLAUDE.md plugin table for the new roster.

The marketplace entry shows the plugin reached at least `0.2.3` before removal.

## Files changed

| Path                                                       | Role                                    | Status  |
| ---------------------------------------------------------- | --------------------------------------- | ------- |
| `kit/plugins/team-defaults/.claude-plugin/plugin.json`     | Plugin manifest                         | Missing |
| `kit/plugins/team-defaults/skills/sync-rules/SKILL.md`     | Skill instructions for rule install     | Missing |
| `kit/plugins/team-defaults/README.md`                      | Plugin README                           | Missing |
| `kit/plugins/team-defaults/CHANGELOG.md`                   | Plugin changelog                        | Missing |
| `tests/publish/smoke-clean-dist.sh`                        | Publish smoke test (now reads the roster from the manifest rather than a hardcoded list) | Modified |
| `.claude-plugin/marketplace.json`                          | Now holds a removed-plugin record for `team-defaults` | Modified |

`kit/plugins/team-defaults/` as a whole is Missing; the agents (`agents/ts-commenter`, `agents/css-generator`) and rules were never inspectable. `CLAUDE.md` no longer mentions the plugin.

## How it works

Because the source is gone, this section describes the plan's design, not inspected code. The plugin copied agents and rules from `~/.claude/` into the plugin directory, and the `sync-rules` skill copied the rules into the user's `~/.claude/rules/`, asking per file. The plan also recorded a divergence-prone design: the rule copies were snapshots, which is the drift the removal reason later cites.

Today `tests/publish/smoke-clean-dist.sh` builds its `PLUGINS` list from the dist manifest and compares its count to the repo manifest, so it no longer hardcodes `team-defaults`.

## Commit history

| SHA       | Date       | Subject                                                                                            |
| --------- | ---------- | -------------------------------------------------------------------------------------------------- |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-07-13 to 2026-07-13) returned nothing. This checkout's history has no commits touching `kit/plugins/team-defaults/`, so only the plan file's commit is shown.

<!-- generated:end -->

## References

- Plan: [add-team-defaults-plugin.md](plans/add-team-defaults-plugin.md)
- Related docs: [team-defaults-session-review-2026-07-13.html](artifacts/team-defaults-session-review-2026-07-13.html)
- Changelog: none (plugin removed; its `CHANGELOG.md` is Missing)
