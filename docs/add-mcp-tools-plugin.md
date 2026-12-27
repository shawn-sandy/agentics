# Add mcp-tools Plugin

> Introduces the `mcp-tools` plugin with the `fix-playwright-mcp` skill for diagnosing and recovering from Playwright MCP server failures.

<!-- generated:start -->

**Status:** Shipped 2026-10-20  **Plan:** [add-mcp-tools-plugin.md](plans/add-mcp-tools-plugin.md)
**Type:** feature

## What shipped

- Created `kit/plugins/mcp-tools/` as a new plugin with `plugin.json`, `README.md`, and `CHANGELOG.md`.
- Added `skills/fix-playwright-mcp/SKILL.md` — a command-only skill that diagnoses stalled or crashed Playwright MCP server processes and recovers them.
- Registered `mcp-tools` 0.1.0 in `.claude-plugin/marketplace.json`.
- Added `tests/plugins/test-mcp-tools.mjs` integration test.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/mcp-tools/plugin.json` | Plugin manifest | Created |
| `kit/plugins/mcp-tools/README.md` | Plugin readme | Created |
| `kit/plugins/mcp-tools/CHANGELOG.md` | Changelog | Created |
| `kit/plugins/mcp-tools/skills/fix-playwright-mcp/SKILL.md` | Skill instructions | Created |
| `.claude-plugin/marketplace.json` | Registers mcp-tools 0.1.0 | Modified |
| `tests/plugins/test-mcp-tools.mjs` | Integration test | Created |

## How it works

Playwright's MCP server runs as a long-lived subprocess. When the server stalls, crashes, or gets into an inconsistent state, Claude Code sessions that depend on it receive opaque errors with no clear recovery path. The `fix-playwright-mcp` skill encodes the standard recovery sequence: it checks whether the MCP server process is running, kills any zombie instances, confirms the Chromium binary is present at `/opt/pw-browsers/chromium`, and restarts the server with the correct flags.

Because this is a command-only skill (`disable-model-invocation: true` is not set, but it has no auto-activation description), it runs only when explicitly invoked — avoiding false positives on unrelated Playwright errors.

The plugin was seeded as a minimal 0.1.0 release; the design anticipates adding more MCP server diagnostic skills over time.

## How to use it

```
/mcp-tools:fix-playwright-mcp    # diagnose and recover the Playwright MCP server
```

Run this when Playwright-dependent tools return connection errors or the MCP server appears unresponsive.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `82227d6` | 2026-10-20 | feat(mcp-tools): add plugin with fix-playwright-mcp skill (0.1.0) (#655) |

<!-- generated:end -->

## References

- Plan: [add-mcp-tools-plugin.md](plans/add-mcp-tools-plugin.md)
