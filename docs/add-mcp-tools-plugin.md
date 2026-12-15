# Add the mcp-tools plugin

> Ships `mcp-tools` 0.1.0 with a `fix-playwright-mcp` command skill that detects and fixes `@playwright/mcp@latest` version drift against the system Chrome.

<!-- generated:start -->

**Status:** Shipped 2026-10-20 **Plan:** [add-mcp-tools-plugin](plans/add-mcp-tools-plugin.md)
**Type:** feature

## What shipped

- Created `kit/plugins/mcp-tools/` with `plugin.json`, `README.md`, `CHANGELOG.md`, and `skills/fix-playwright-mcp/SKILL.md`
- Skill is command-only (`disable-model-invocation: true`) with the plan-mode guard and a backup-and-restore verification path
- Registered `mcp-tools` at `0.1.0` in `.claude-plugin/marketplace.json` (no `version` in `plugin.json`)
- Added `tests/plugins/test-mcp-tools.mjs` covering marketplace wiring, missing manifest version, command-only activation, and the guard
- Registered `fix-playwright-mcp` in `test-exitplanmode-guard.sh` under `WRITE_HEAVY`
- Updated root `README.md` counts, tree, install list, and Plugin Reference Table
- Added `docs/guides/how-to/mcp-tools.md` and row in `docs/guides/how-to/README.md`
- Added `mcp-tools` to `.claude/settings.json` `enabledPlugins`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/mcp-tools/.claude-plugin/plugin.json` | Plugin manifest (no version field) | Created |
| `kit/plugins/mcp-tools/skills/fix-playwright-mcp/SKILL.md` | Command skill — diagnose and fix Playwright MCP drift | Created |
| `kit/plugins/mcp-tools/README.md` | Plugin documentation | Created |
| `kit/plugins/mcp-tools/CHANGELOG.md` | 0.1.0 entry | Created |
| `.claude-plugin/marketplace.json` | Plugin registered at 0.1.0 | Modified |
| `tests/plugins/test-mcp-tools.mjs` | Smoke test | Created |

## How it works

The official `@playwright/mcp` package uses `npx @playwright/mcp@latest` to start its MCP server. Each release pins a different Playwright version, which requires a matching Chromium build. When a new release ships, the server prompts to download Chromium; `~/.npm/_npx` accumulates one cached copy per release (around 30 copies spanning builds 1155–1247 on the affected machine), and mismatches can prevent the server from connecting at session start.

The `fix-playwright-mcp` skill diagnoses this drift at run time: it checks the currently configured user-scope Playwright MCP server entry, reads the installed `@playwright/mcp` version, and compares the browser build it expects against what is installed. Because the skill mutates `~/.claude/settings.json` and user-scope MCP config, it carries the repo's plan-mode guard as its first step and a backup-and-restore verification path so changes can be undone cleanly.

The fix pins the user-scope server to a specific version and points it at the system Chrome binary, which updates itself independently of npm packages. The skill resolves the current release at run time rather than hardcoding a pin version, so the fix remains valid when the user manually runs it again after a new release.

Command-only activation (`disable-model-invocation: true`) ensures the skill never runs implicitly — it fires only when explicitly invoked as `/mcp-tools:fix-playwright-mcp`. The description budget (≤200 chars, first sentence ≤80) is verified by `test-mcp-tools.mjs` and by the repo-wide `test-description-budget.sh` sweep.

## How to use it

```text
/mcp-tools:fix-playwright-mcp
```

Diagnoses `@playwright/mcp@latest` version drift, recommends a pinned user-scope server configuration driving system Chrome, applies the fix after confirmation, and verifies every change by re-reading it.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `82227d6` | 2026-10-20 | feat(mcp-tools): add plugin with fix-playwright-mcp skill (0.1.0) (#655) |

<!-- generated:end -->

## References

- Plan: [add-mcp-tools-plugin](plans/add-mcp-tools-plugin.md)
