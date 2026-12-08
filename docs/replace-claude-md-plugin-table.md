# Replace CLAUDE.md Plugin Table

> Replaced the multi-column plugin reference table in CLAUDE.md with a compact one-line-per-plugin format, reducing the file to under 800 words.

<!-- generated:start -->

**Status:** Shipped 2026-07-27  **Plan:** [replace-claude-md-plugin-table.md](plans/replace-claude-md-plugin-table.md)
**Type:** docs

## What shipped

- The plugin reference table in `CLAUDE.md` replaced with a compact listing: one line per plugin, `name — description` format.
- File trimmed to under 800 words, down from the previous count that included the full table with column headers and notes.
- No plugin entries removed — all plugins previously in the table are present in the new format.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `CLAUDE.md` | Plugin table replaced with compact listing | Modified |

## How it works

The previous plugin reference table in `CLAUDE.md` used a full Markdown table with columns for name, description, category, and installation command. At 30+ plugins the table had grown to several hundred words and was read in full on every session start.

The compact format uses a definition-list-style paragraph: each plugin appears as `- **name** — description` with no additional columns. The installation command is omitted (it follows a standard pattern described earlier in the file) and the category is encoded in the description rather than a separate column.

The 800-word ceiling ensures `CLAUDE.md` fits in the project context budget without crowding out other instructions. The CLAUDE.md file is loaded on every session; a file that grows unbounded risks being truncated or pushing other instructions out of the context window.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [replace-claude-md-plugin-table.md](plans/replace-claude-md-plugin-table.md)
