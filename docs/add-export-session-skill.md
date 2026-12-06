# Add export-session skill to social-media-tools

> Ships an `export-session` skill in `social-media-tools` v2.14.0 that converts raw session JSONL transcripts into clean Markdown files under `{plansDirectory}/sessions/`.

<!-- generated:start -->

**Status:** Shipped 2026-07-02 **Plan:** [add-export-session-skill](plans/add-export-session-skill.md)
**Type:** feature

## What shipped

- Created `kit/plugins/social-media-tools/skills/export-session/` with `SKILL.md` and a bundled Python converter script
- Script parses JSONL, keeps user/assistant turns, skips sidechains, tool results, and harness-injected messages
- Outputs `<date>-<slug>.md` files with YAML frontmatter under `{plansDirectory}/sessions/`
- Bumped `social-media-tools` to `2.14.0` in `marketplace.json` with CHANGELOG entry and README/CLAUDE.md updates
- Removed the standalone `session-tools` plugin; functionality consolidated into `social-media-tools`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/social-media-tools/skills/export-session/SKILL.md` | Skill contract | Created |
| `kit/plugins/social-media-tools/skills/export-session/scripts/export_session.py` | JSONL-to-Markdown converter | Created |
| `.claude-plugin/marketplace.json` | Version bump to 2.14.0 | Modified |

## How it works

Session transcripts live at `~/.claude/projects/<slug>/<id>.jsonl` and mix conversation turns with harness records (tool calls, system reminders, local command injections) that are unreadable as prose. A Python script keeps the approach tractable: rather than piping the raw JSONL through Claude's context, the script reads and filters it outside Claude entirely.

The converter opens the JSONL file line by line, parses each record as JSON, and selects only records with a `role` of `user` or `assistant`. Within those records it strips harness-injected content — `<system-reminder>`, `<local-command-*>`, and `<command-*>` blocks — leaving only the human-authored and model-generated text. Sidechains and tool result records are discarded in full.

The filtered turns are written to `<date>-<slug>.md` with YAML frontmatter carrying `type: session-export` plus the session date and source path. The output directory is `{plansDirectory}/sessions/`, making exported sessions discoverable alongside plans in the same directory tree.

The `SKILL.md` uses `${CLAUDE_PLUGIN_ROOT}` to reference the script path so the skill works wherever the plugin is installed, and declares `allowed-tools` covering only the Bash invocation of the script.

## How to use it

```text
/social-media-tools:export-session
```

Locates the most recent session JSONL, runs the converter, and writes a Markdown file to `docs/plans/sessions/`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-export-session-skill](plans/add-export-session-skill.md)
