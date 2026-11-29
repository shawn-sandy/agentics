# Create the artifact-tools plugin — publish diffs, sessions, and plans as claude.ai artifacts

> Ships a new `artifact-tools` plugin with three skills — `diff-artifact`, `session-artifact`, `plan-artifact` — that turn branch diffs, session recaps, and plans into live claude.ai pages.

<!-- generated:start -->

**Status:** Shipped 2026-08-27 **Plan:** [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
**Type:** feature

## What shipped

- Created `kit/plugins/artifact-tools/` with `.claude-plugin/plugin.json` (name, description, keywords, homepage, repository; no version key), `README.md`, and `CHANGELOG.md` at 1.0.0.
- Shipped `skills/diff-artifact/SKILL.md`: resolves a diff source (current branch vs. default, a commit range, or `gh pr diff <n>`), runs the security-scrub gate (blocking, no override), builds a self-contained annotated-diff HTML page with a sticky changed-files sidebar, per-hunk margin annotations, severity coding with text labels (critical/warn/note), adaptive light/dark palettes, and a cap-and-summarize policy for large diffs. Publishes via the Artifact tool, saves the returned URL as `artifact-url:`, falls back to local HTML on failure.
- Shipped `skills/session-artifact/SKILL.md` plus a bundled `scripts/export_session.py` (copied from social-media-tools so the plugin has no install-order dependency): extracts session turns, writes a reviewer-first recap (Summary, Decisions, Learnings, Files touched), scrubs, saves under `{plansDirectory}/sessions/`, and publishes Markdown directly as an artifact.
- Shipped `skills/plan-artifact/SKILL.md`: accepts a plan `.html` path, reads `artifact-url:` from the sibling `.md` spec's frontmatter to republish to the same URL, writes the new URL back on first publish. Documents the live-update loop.
- Registered `artifact-tools` at 1.0.0 in `.claude-plugin/marketplace.json` under the `development` category with tags `artifacts`, `diff-review`, `session-recap`, `plan-publishing`.
- Added `tests/plugins/test-artifact-tools.sh`: asserts plugin.json is valid JSON without a version key, all three skills have `name`, `description`, and `allowed-tools` frontmatter, the bundled `export_session.py` exists, the marketplace entry is at 1.0.0, and the diff and session skills document the scrub gate, cap-and-summarize, and fallback.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/artifact-tools/.claude-plugin/plugin.json` | Plugin manifest | Created |
| `kit/plugins/artifact-tools/README.md` | Plugin overview, features, installation | Created |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.0.0 entry | Created |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Skill — annotated diff artifact | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Skill — session recap artifact | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/scripts/export_session.py` | Bundled script — transcript extractor | Created |
| `kit/plugins/artifact-tools/skills/plan-artifact/SKILL.md` | Skill — plan HTML publish/republish | Created |
| `.claude-plugin/marketplace.json` | artifact-tools 1.0.0 registration | Modified |
| `tests/plugins/test-artifact-tools.sh` | Structural smoke test | Created |

## How it works

The plugin fills the missing publish endpoints — the kit already owned most of the generation work in `social-media-tools`. The key mechanic is the `artifact-url:` frontmatter field: each skill writes the returned artifact URL into the source file so any future session can republish to the same link without minting a new page.

`diff-artifact` is the one genuinely new generator: an annotated diff walkthrough. The skill enforces a cap-and-summarize policy for large diffs (files beyond the per-file annotation budget render as one-line summary rows) to stay under the 16 MiB artifact cap. The scrub gate is blocking and has no override — a diff published to claude.ai is external sharing.

`session-artifact` bundles its own `export_session.py` rather than depending on `social-media-tools`'s export-session skill, so the plugin works standalone with no install-order constraint. The recap is ordered for reviewers (Summary first, Decisions with rationale, Learnings with gotchas, Files touched) and saved under `{plansDirectory}/sessions/` so the `artifact-url:` record is committed and survives for future sessions.

`plan-artifact` is a thin publish wrapper. Plan HTML is already self-contained and CSP-compliant (plan-agent output). The skill's whole value is stable URLs: it reads `artifact-url:` from the spec's frontmatter when present, so republishing sends updates to the same link rather than minting a new one each session.

## How to use it

```
/artifact-tools:diff-artifact           # publish annotated diff for current branch
/artifact-tools:diff-artifact 42        # publish diff for PR #42
/artifact-tools:session-artifact        # publish session recap as a teaching artifact
/artifact-tools:plan-artifact path/to/plan.html   # publish or republish a plan
```

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
- Changelog: [kit/plugins/artifact-tools/CHANGELOG.md](../kit/plugins/artifact-tools/CHANGELOG.md) — 1.0.0 entry
