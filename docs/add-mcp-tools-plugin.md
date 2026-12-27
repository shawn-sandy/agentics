# Add the mcp-tools plugin

> The official Playwright plugin starts its MCP server with `npx @playwright/mcp@latest`, and each release wants a Chromium build that may not be installed.

<!-- generated:start -->

**Status:** Shipped 2026-10-20 **Plan:** [add-mcp-tools-plugin.md](plans/add-mcp-tools-plugin.md)
**Type:** feature

## What shipped

- A new `mcp-tools` plugin (0.1.0) with one command-only skill, `fix-playwright-mcp`, which diagnoses the Playwright MCP Chromium build mismatch and pins a user-scope server to one release driving the system Chrome. (The skill mutates user settings and MCP config, so the repo's plan-mode guard and verification-gate rules apply.)
- Marketplace registration at 0.1.0 with no `version` in `plugin.json`. (For relative-path plugins the version lives only in the marketplace.)
- A test, `tests/plugins/test-mcp-tools.mjs`, covering marketplace wiring, the missing manifest version, command-only activation, and the guard; the skill was also added to the guard list in `tests/plugins/test-exitplanmode-guard.sh`.
- Root `README.md` counts, install list, and generated Plugin Reference Table updates, plus an `enabledPlugins` entry in `.claude/settings.json`.
- A how-to guide at `docs/guides/how-to/mcp-tools.md`, its index row, and a root CHANGELOG entry.

> See [CHANGELOG 0.1.0](../kit/plugins/mcp-tools/CHANGELOG.md#010--2026-10-20) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/mcp-tools/.claude-plugin/plugin.json` | Plugin manifest (no `version`) | Created |
| `kit/plugins/mcp-tools/README.md` | Plugin reference | Created |
| `kit/plugins/mcp-tools/CHANGELOG.md` | `0.1.0` release notes | Created |
| `kit/plugins/mcp-tools/skills/fix-playwright-mcp/SKILL.md` | Command-only skill instructions | Created |
| `tests/plugins/test-mcp-tools.mjs` | Smoke test | Created |
| `tests/plugins/test-exitplanmode-guard.sh` | Guard test; lists the skill under its write-heavy set | Modified |
| `.claude-plugin/marketplace.json` | Registers `mcp-tools` (git-subdir source) | Modified |
| `.claude/settings.json` | `mcp-tools@agentics-kit` in `enabledPlugins` | Modified |
| `README.md` | Counts and generated reference table | Modified |
| `docs/guides/how-to/mcp-tools.md` | How-to guide | Created |
| `docs/guides/how-to/README.md` | Guide index | Modified |
| `CHANGELOG.md` | Root changelog entry | Modified |

## How it works

`kit/plugins/mcp-tools/skills/fix-playwright-mcp/SKILL.md` declares `disable-model-invocation: true` (command-only), `allowed-tools: Bash, Read, Edit, AskUserQuestion, ToolSearch, ExitPlanMode`, and the description "Fixes Playwright MCP Chromium build mismatches from an unpinned @latest server. Pins the server and points it at system Chrome. Use when the user runs /mcp-tools:fix-playwright-mcp."

Per the plugin CHANGELOG, the recommended path disables the plugin, adds a user-scope server pinned to the current release with `--browser chrome`, renames the `mcp__plugin_playwright_*` permission rules to `mcp__playwright__*`, and verifies each change by re-reading it. The plan required the skill to resolve the current release at run time rather than hardcode a pin; this doc did not run the skill to confirm that.

The plugin's manifest has no `version`, and `.claude-plugin/marketplace.json` registers the plugin via a `git-subdir` source pointing at the repo. `tests/plugins/test-exitplanmode-guard.sh` lists `mcp-tools/skills/fix-playwright-mcp/SKILL.md`, and `.claude/settings.json` enables `mcp-tools@agentics-kit`.

## How to use it

```
/plugin install mcp-tools@agentics-kit
/mcp-tools:fix-playwright-mcp
```

The skill is command-only; it does not activate automatically. See [the how-to guide](guides/how-to/mcp-tools.md).

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `82227d62` | 2026-10-20 | feat(mcp-tools): add plugin with fix-playwright-mcp skill (0.1.0) (#655) |

<!-- generated:end -->

## References

- Plan: [add-mcp-tools-plugin.md](plans/add-mcp-tools-plugin.md)
- Related docs: [mcp-tools how-to guide](guides/how-to/mcp-tools.md)
- Changelog: [mcp-tools 0.1.0](../kit/plugins/mcp-tools/CHANGELOG.md#010--2026-10-20)
