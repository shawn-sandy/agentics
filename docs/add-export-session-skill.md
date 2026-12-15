# Add Export Session Skill

> Adds `export-session` skill to social-media-tools that converts Claude session JSONL transcripts into readable Markdown documents.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-export-session-skill.md](plans/add-export-session-skill.md)
**Type:** feature

## What shipped

- Added `skills/export-session/SKILL.md` to the `social-media-tools` plugin; skill reads a session JSONL file and writes a formatted Markdown transcript.
- Added `scripts/export_session.py` — the Python helper that handles JSONL parsing and Markdown serialisation for the skill to delegate to.
- Bumped `social-media-tools` to 2.14.0; updated `marketplace.json`.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/social-media-tools/skills/export-session/SKILL.md` | Skill instructions | Created |
| `scripts/export_session.py` | JSONL-to-Markdown converter | Created |
| `.claude-plugin/marketplace.json` | Version bump to social-media-tools 2.14.0 | Modified |

## How it works

Claude session transcripts are stored as JSONL files under `~/.claude/projects/`. Each line is a JSON object representing a turn (user, assistant, or tool result). The `export-session` skill locates the target session file — either from `$ARGUMENTS` or by listing the most recent session in the current project — and passes it to `scripts/export_session.py`.

The Python script iterates the JSONL lines, extracts the `role` and `content` fields, strips tool-call noise, and emits a clean Markdown document with `## User` / `## Assistant` headings. The resulting `.md` file is written alongside the JSONL source.

The skill lives in `social-media-tools` because session exports are primarily useful for sharing — blog posts, documentation, and social-media threads drawn from real Claude conversations.

## How to use it

```
/social-media-tools:export-session ~/.claude/projects/my-project/abc123.jsonl
/social-media-tools:export-session   # auto-detects most recent session
```

The exported Markdown file is written to the same directory as the JSONL source.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-export-session-skill.md](plans/add-export-session-skill.md)
