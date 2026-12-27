# Add team-defaults plugin

> Distribute the user's shareable agents and global rules to the team as a plugin, with a `sync-rules` skill that installs the rules into `~/.claude/rules/`.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-team-defaults-plugin.md](plans/add-team-defaults-plugin.md)
**Type:** feature

> **This plugin has since been removed.** The root `CHANGELOG.md` and `README.md` record `team-defaults` v0.2.3 as retired and de-registered on 2026-08-23, with its source deleted and recoverable from git history. Every file the plan named is therefore absent from the working tree. This doc describes what the plan intended and what the repository records about it.

## What shipped

The plan intended these deliverables. Only the retirement notice could be confirmed from current files, because the source was deleted.

- A `kit/plugins/team-defaults/` plugin carrying two shareable agents (`ts-commenter`, `css-generator`) and four global rules plus a plan skeleton. The project-specific `ticket-creator.md` agent and vendored skills were to be left out (only team-wide defaults belong in the plugin).
- A rewrite of the hook reference in the bundled `plan-mode.md`, so it names the `validate-plan-filename` hook shipped with `plan-agent` instead of a machine-local path.
- A `sync-rules` skill that installs the rules into `~/.claude/rules/` with per-file confirmation.
- Registration in `.claude-plugin/marketplace.json` at v0.1.0 (category `productivity`), and an updated plugin roster in `tests/publish/smoke-clean-dist.sh`.

The plan's acceptance criteria are all unchecked, and its status was set to `completed` without a completion report.

> See the root [CHANGELOG](../CHANGELOG.md) entry "team-defaults v0.2.3" for the authoritative record of the retirement. No `kit/plugins/team-defaults/CHANGELOG.md` remains.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/team-defaults/` (plugin.json, 2 agents, 4 rules + `reference/SKELETON.md`, `skills/sync-rules/SKILL.md`, README, CHANGELOG) | The plugin itself | Missing (directory deleted when the plugin was retired) |
| `.claude-plugin/marketplace.json` | `team-defaults` registration | Modified at ship time; entry since removed (not re-verified here) |
| `tests/publish/smoke-clean-dist.sh` | Plugin roster in the dist smoke test | Present, but contains no `team-defaults` reference now |
| CLAUDE.md plugin table | Plugin roster | Not inspected; the current `CLAUDE.md` points to the generated README table instead |

## How it works

The plugin's source no longer exists, so there is no code path to walk through. According to the plan, the rules and agents were copied from `~/.claude/` into the plugin and `sync-rules` installed the rules into `~/.claude/rules/` with confirmation for each file.

The retirement record explains why it was removed. Session logs showed zero invocations of `sync-rules` or either bundled agent, and three of the four bundled rule copies had drifted from `~/.claude/rules/`. `settings-sync` already backs up `~/.claude/rules/` and `CLAUDE.md`, which covers the distribution job. The retirement also removed section 5 of `tests/review-gates.test.mjs`, which asserted on the deleted bundled `review-bot-loops.md`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_Only one commit touches the plan file in this repository's available history, and its subject does not describe this feature. No commit touching `kit/plugins/team-defaults/` was found._

<!-- generated:end -->

## References

- Plan: [add-team-defaults-plugin.md](plans/add-team-defaults-plugin.md)
- Related docs: none found
- Changelog: root [CHANGELOG.md](../CHANGELOG.md) (team-defaults v0.2.3 retirement entry)
