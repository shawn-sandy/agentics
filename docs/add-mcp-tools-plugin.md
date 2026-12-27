# Add the mcp-tools plugin

> The official Playwright plugin starts its MCP server with `npx @playwright/mcp@latest`, which drifts to a Chromium build that is not installed.

<!-- generated:start -->

**Status:** Shipped 2026-10-20 **Plan:** [add-mcp-tools-plugin.md](plans/add-mcp-tools-plugin.md)
**Type:** feature

## What shipped

- A new `mcp-tools` plugin at `0.1.0` with one command-only skill, `fix-playwright-mcp`, which diagnoses the `@latest` drift and recommends a user-scope Playwright server pinned to one version and pointed at system Chrome (the durable fix for repeated browser-download prompts and cache buildup).
- Marketplace registration with the version only in `marketplace.json`, and `mcp-tools@agentics-kit` enabled in `.claude/settings.json`.
- A smoke test (`tests/plugins/test-mcp-tools.mjs`) covering marketplace wiring, the missing manifest version, command-only activation and the plan-mode guard.
- Root README counts and table, a how-to guide and its index row.

> See [mcp-tools CHANGELOG 0.1.0](../kit/plugins/mcp-tools/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/mcp-tools/.claude-plugin/plugin.json` | Plugin manifest | Created |
| `kit/plugins/mcp-tools/skills/fix-playwright-mcp/SKILL.md` | Skill instructions | Created |
| `kit/plugins/mcp-tools/README.md` | Plugin reference | Created |
| `kit/plugins/mcp-tools/CHANGELOG.md` | `0.1.0` entry | Created |
| `tests/plugins/test-mcp-tools.mjs` | Smoke test | Created |
| `docs/guides/how-to/mcp-tools.md` | How-to guide | Created |
| `docs/guides/how-to/README.md` | Guide index | Modified |
| `.claude-plugin/marketplace.json` | Registration at 0.1.0 | Modified |
| `.claude/settings.json` | `enabledPlugins` entry | Modified |

## How it works

`kit/plugins/mcp-tools/skills/fix-playwright-mcp/SKILL.md` sets `disable-model-invocation: true` (command-only), with `allowed-tools: Bash, Read, Edit, AskUserQuestion, ToolSearch, ExitPlanMode`. Because the skill changes `~/.claude/settings.json` and user-scope MCP config, it carries the repo's plan-mode guard and a backup-and-restore verification path. Per the plan acceptance criteria it never edits the plugin cache's `.mcp.json` and resolves the current release at run time rather than hardcoding a pin.

`plugin.json` carries no `version`, so the marketplace value governs. The plan also added the skill to `WRITE_HEAVY` in `tests/plugins/test-exitplanmode-guard.sh` and regenerated the README table via `node scripts/build-readme-table.mjs`; I did not open those files while writing this doc.

## How to use it

```
/mcp-tools:fix-playwright-mcp
```

Skill description: "Fixes Playwright MCP Chromium build mismatches from an unpinned @latest server. Pins the server and points it at system Chrome. Use when the user runs /mcp-tools:fix-playwright-mcp." See also the [how-to guide](guides/how-to/mcp-tools.md).

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `82227d6` | 2026-10-20 | feat(mcp-tools): add plugin with fix-playwright-mcp skill (0.1.0) (#655) |

<!-- generated:end -->

## References

- Plan: [add-mcp-tools-plugin.md](plans/add-mcp-tools-plugin.md)
- Related docs: [mcp-tools how-to](guides/how-to/mcp-tools.md)
- Changelog: [mcp-tools CHANGELOG](../kit/plugins/mcp-tools/CHANGELOG.md) (0.1.0)
