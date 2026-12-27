# Add export-session skill to social-media-tools

> Session transcripts (`~/.claude/projects/<slug>/<id>.jsonl`) hold useful reference and educational material but are unreadable raw JSONL mixed with harness records.

<!-- generated:start -->

**Status:** Shipped 2026-07-02 **Plan:** [add-export-session-skill.md](plans/add-export-session-skill.md)
**Type:** feature

## What shipped

- An `export-session` skill in the `social-media-tools` plugin (plan target v2.14.0). (Skills live one directory per skill under the owning plugin.)
- A bundled Python converter, `export_session.py`, that parses a session JSONL transcript and writes `<date>-<slug>.md` with YAML frontmatter under `{plansDirectory}/sessions/`. (A script keeps huge transcripts out of Claude's context.)
- Filtering of sidechains, tool results, and harness-injected messages (`<system-reminder>`, `<local-command-*>`, `<command-*>`).
- Folding of the earlier standalone `session-tools` plugin into `social-media-tools`; no `session-tools` directory exists in `kit/plugins/`.
- Version, CHANGELOG, and README updates for the new skill.

> See [CHANGELOG v2.14.0](../kit/plugins/social-media-tools/CHANGELOG.md#v2140--2026-07-02--export-session-session-transcripts-to-markdown) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/social-media-tools/skills/export-session/SKILL.md` | Skill instructions (`allowed-tools: Bash, Read`) | Created |
| `kit/plugins/social-media-tools/skills/export-session/scripts/export_session.py` | JSONL-to-Markdown converter | Created |
| `kit/plugins/social-media-tools/CHANGELOG.md` | `v2.14.0` entry | Modified |
| `kit/plugins/social-media-tools/README.md` | Lists `export-session` | Modified |
| `.claude-plugin/marketplace.json` | `social-media-tools` version bump | Modified |
| `CLAUDE.md` | Plan said to list the skill in the root table | Missing — no `export-session` mention; the root `README.md` Plugin Reference table lists it instead |

## How it works

`kit/plugins/social-media-tools/skills/export-session/SKILL.md` declares `name: export-session` and the description "Exports a Claude Code session transcript to Markdown. Converts session JSONL into readable reference material in the plans directory. Use when asked to export or archive a session."

The skill delegates to `scripts/export_session.py`, which does the parsing outside Claude's context. Per the plan it keeps user and assistant turns and drops harness noise, then writes a dated Markdown file with `type: session-export` frontmatter. This doc did not execute the script, so output behavior is taken from the plan and README rather than re-verified.

The plan's acceptance criterion that no standalone `session-tools` plugin remains holds: no matching directory exists under `kit/plugins/`. Later commits (including the removal of model pins from skills, 2.25.0) have modified this skill since 2.14.0.

## How to use it

The skill is automatic: it activates on requests to export, save, or archive a session as Markdown. The plan's smoke run was:

```
python3 kit/plugins/social-media-tools/skills/export-session/scripts/export_session.py <transcript.jsonl> <outdir>
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_This clone's history begins 2026-08-30, so the original skill commit is not visible._

<!-- generated:end -->

## References

- Plan: [add-export-session-skill.md](plans/add-export-session-skill.md)
- Related docs: [social-media-tools how-to guide](guides/how-to/social-media-tools.md)
- Changelog: [social-media-tools v2.14.0](../kit/plugins/social-media-tools/CHANGELOG.md#v2140--2026-07-02--export-session-session-transcripts-to-markdown)
