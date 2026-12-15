# Stop paying for a plugin catalog in every session

> Replace CLAUDE.md's paragraph-length plugin table with a one-line-per-plugin table and a pointer to README.md, cutting always-loaded context from 1,656 words to under 800.

<!-- generated:start -->

**Status:** Shipped 2026-07-27 **Plan:** [replace-claude-md-plugin-table.md](plans/replace-claude-md-plugin-table.md)
**Type:** docs

## What shipped

- CLAUDE.md plugin table collapsed to `| Plugin | Type | Purpose |` with one line per plugin (purpose under 15 words)
- Removed prose replaced with a pointer to README.md's generated Plugin Reference Table and per-plugin READMEs
- CLAUDE.md word count reduced from 1,656 to under 800
- Orphaned detail from CLAUDE.md rows migrated to respective plugin READMEs before cutting
- Version bumps applied to plugins whose READMEs received migrated content
- New test `tests/plugins/test-claude-md-budget.sh` asserts word count under 800, all plugin names present, no row over 25 words
- Test wired into `.github/workflows/check-plugin-versions.yml`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `CLAUDE.md` | Collapsed plugin table, added README pointer | Modified |
| `kit/plugins/*/README.md` | Received orphaned detail from CLAUDE.md rows | Modified |
| `tests/plugins/test-claude-md-budget.sh` | Objective test — word count, plugin coverage, row length | Created |
| `.github/workflows/check-plugin-versions.yml` | Wires new test into CI | Modified |

## How it works

CLAUDE.md is loaded in full at the start of every Claude Code session in the repository. Its 1,656-word plugin table was the dominant cost — the `artifact-tools` row alone ran ~250 words describing every skill's internals, information also available in that plugin's own README.

Before cutting, each of the 13 plugin table rows was audited against its `kit/plugins/<name>/README.md` to identify orphaned content — sentences that existed only in CLAUDE.md and nowhere else. Any genuine constraints or gotchas found were ported into the owning plugin's README first, so the information remains discoverable on demand rather than being lost. Plugins whose READMEs were modified received patch-level version bumps, since `changedPlugins()` in the CI script counts any path under `kit/plugins/<name>/` as a plugin change.

The table was then rewritten to a three-column format with a one-line purpose field under 15 words per row, plus a single sentence pointing at README.md's generated Plugin Reference Table and each plugin's own README for deeper detail.

The objective test encodes the stated thresholds: `wc -w CLAUDE.md` under 800, every plugin name from `marketplace.json` present in the table, and no row exceeding 25 words. Temporarily padding a row past 25 words makes the test exit 1, confirming it is not a tautology.

## How to use it

CLAUDE.md's plugin table now serves as a quick index. For detailed information about any plugin's skills, arguments, and constraints, read `kit/plugins/<name>/README.md` directly or consult the generated Plugin Reference Table in `README.md`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [replace-claude-md-plugin-table.md](plans/replace-claude-md-plugin-table.md)
