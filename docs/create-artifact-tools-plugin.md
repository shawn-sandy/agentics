# Create artifact-tools Plugin

> Ships the `artifact-tools` plugin 1.0.0 with three skills — `diff-artifact`, `session-artifact`, and `plan-artifact` — that turn branch diffs, session recaps, and implementation plans into live claude.ai artifact pages.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
**Type:** feature

## What shipped

- Created `kit/plugins/artifact-tools/` with `plugin.json` (no `version` key), `README.md`, and `CHANGELOG.md`.
- Added `skills/diff-artifact/SKILL.md` — annotated diff walkthrough artifact with sticky file sidebar, per-hunk margin annotations, severity coding (critical/warn/note with text labels), adaptive light/dark theme, and a cap-and-summarize policy for large diffs.
- Added `skills/session-artifact/SKILL.md` and bundled `scripts/export_session.py` — session recap artifact in reviewer-first order (Summary, Decisions, Learnings, Files touched), with the JSONL extractor bundled directly so the plugin has no install-order dependency on `social-media-tools`.
- Added `skills/plan-artifact/SKILL.md` — thin publish wrapper that reads `artifact-url:` from the plan spec's frontmatter for stable republish across sessions; writes the URL back on first publish.
- All publish skills run `social-media-tools:security-scrub` as a blocking gate before any publish.
- Registered `artifact-tools` 1.0.0 in `.claude-plugin/marketplace.json`.
- Added `tests/plugins/test-artifact-tools.sh` structural smoke test.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/plugin.json` | Plugin manifest | Created |
| `kit/plugins/artifact-tools/README.md` | Plugin readme | Created |
| `kit/plugins/artifact-tools/CHANGELOG.md` | Changelog | Created |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Annotated diff skill | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Session recap skill | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/scripts/export_session.py` | Bundled JSONL extractor | Created |
| `kit/plugins/artifact-tools/skills/plan-artifact/SKILL.md` | Plan publish skill | Created |
| `.claude-plugin/marketplace.json` | Registers artifact-tools 1.0.0 | Modified |
| `tests/plugins/test-artifact-tools.sh` | Structural smoke test | Created |

## How it works

The plugin assembles three generation paths that the kit was missing. `diff-artifact` resolves a diff source (branch vs default, commit range, or PR number via `gh pr diff`), runs the security scrub as a blocking gate, and produces a self-contained HTML page — sticky sidebar with file stats, hunk-level annotations, severity badges, light/dark theme — staying under the 16 MiB artifact cap by summarising large files rather than annotating them line by line.

`session-artifact` locates the session JSONL, delegates parsing to the bundled `export_session.py`, scrubs the output, and publishes a Markdown recap to `{plansDirectory}/sessions/` with the `artifact-url:` key in its frontmatter for future republish.

`plan-artifact` is intentionally thin: plan HTML from `plan-agent` is already self-contained and CSP-compliant. The skill's only job is to call the Artifact tool with the correct `url` parameter (read from the plan spec's frontmatter) so republishing always hits the same link.

Publishing is external sharing, so every skill treats the security scrub as a hard stop, not a warning.

## How to use it

```
/artifact-tools:diff-artifact                  # current branch vs default
/artifact-tools:diff-artifact --pr 42          # specific PR
/artifact-tools:session-artifact               # most recent session
/artifact-tools:plan-artifact docs/plans/my-plan.html
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
