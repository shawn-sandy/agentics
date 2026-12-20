# Add export-session skill to social-media-tools

> Session transcripts hold useful reference material but are unreadable raw JSONL mixed with harness records.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-export-session-skill.md](plans/add-export-session-skill.md)
**Type:** feature

## What shipped

- An `export-session` skill in `social-media-tools` that converts a session JSONL transcript into readable Markdown under `{plansDirectory}/sessions/`.
- A bundled Python converter, `scripts/export_session.py`, so huge transcripts stay out of Claude's context.
- Plugin bump to `2.14.0`, with the skill listed in the plugin README. The skill was folded into `social-media-tools` after first shipping as a standalone `session-tools` plugin; no `session-tools` directory remains.

> See the `v2.14.0` entry in [social-media-tools CHANGELOG](../kit/plugins/social-media-tools/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/social-media-tools/skills/export-session/SKILL.md` | Skill instructions (`allowed-tools: Bash, Read`) | Created |
| `kit/plugins/social-media-tools/skills/export-session/scripts/export_session.py` | JSONL-to-Markdown converter | Created |
| `kit/plugins/social-media-tools/CHANGELOG.md` | `v2.14.0` entry | Modified |
| `kit/plugins/social-media-tools/README.md` | Skill listing | Modified |
| `.claude-plugin/marketplace.json` | Version bump | Modified |

## How it works

`SKILL.md` runs four steps: resolve the output directory (`plansDirectory` from `.claude/settings.json`, falling back to `docs/plans`, plus `/sessions`), locate the transcript, run the bundled script (explicitly not reading the JSONL into context), and report the written path.

Per the plan, `export_session.py` keeps user and assistant turns, skips sidechains, tool results and harness-injected messages (`<system-reminder>`, `<local-command-*>`, `<command-*>`), and writes `<date>-<slug>.md` with YAML frontmatter (`type: session-export`). I did not execute the script while writing this doc; its behavior here is taken from the plan and `SKILL.md`.

## How to use it

Skill description: "Exports a Claude Code session transcript to Markdown. Converts session JSONL into readable reference material in the plans directory. Use when asked to export or archive a session."

```
/export-session
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Shallow checkout; the original feature commit is not in the available history._

<!-- generated:end -->

## References

- Plan: [add-export-session-skill.md](plans/add-export-session-skill.md)
- Related docs: [social-media-tools how-to](guides/how-to/social-media-tools.md)
- Changelog: [social-media-tools CHANGELOG](../kit/plugins/social-media-tools/CHANGELOG.md) (v2.14.0)
