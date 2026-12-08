# Create the artifact-tools plugin

> Ship `artifact-tools` with three skills that turn branch diffs, session recaps, and plans into live claude.ai artifact pages with a scrub gate and local-HTML fallback.

<!-- generated:start -->

**Status:** Shipped 2026-07-14 **Plan:** [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
**Type:** feature

## What shipped

- Added `kit/plugins/artifact-tools` 1.0.0 — a new plugin with three publishing skills
- `diff-artifact` skill produces an annotated diff walkthrough as a self-contained HTML page with a sticky file sidebar, severity legend, adaptive light/dark theme, and a cap-and-summarize policy for large diffs
- `session-artifact` skill exports a session transcript into a reviewer-first recap (Summary, Decisions, Learnings, Files touched) and publishes it as a Markdown artifact
- `plan-artifact` skill publishes existing plan HTML to a stable claude.ai URL, reading and writing `artifact-url:` frontmatter for cross-session republish
- All three skills run `social-media-tools:security-scrub` as a blocking gate before any publish
- Bundled `export_session.py` in `session-artifact/scripts/` removes the cross-plugin dependency on `social-media-tools`
- Registered in `.claude-plugin/marketplace.json` at 1.0.0
- `tests/plugins/test-artifact-tools.sh` — structural smoke test

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/.claude-plugin/plugin.json` | Plugin manifest (no version key) | Created |
| `kit/plugins/artifact-tools/README.md` | Overview, features, install, usage | Created |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.0.0 entry | Created |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Annotated diff walkthrough skill | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Session recap artifact skill | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/scripts/export_session.py` | Bundled transcript extractor | Created |
| `kit/plugins/artifact-tools/skills/plan-artifact/SKILL.md` | Plan HTML publish/republish skill | Created |
| `.claude-plugin/marketplace.json` | Plugin registered at 1.0.0 | Modified |
| `tests/plugins/test-artifact-tools.sh` | Structural smoke test | Created |

## How it works

**Plugin scaffold.** The manifest at `kit/plugins/artifact-tools/.claude-plugin/plugin.json` declares the plugin without a `version` key, which lives only in `marketplace.json`. The plugin is installable via `/plugin install artifact-tools@agentics-kit`.

**`diff-artifact`.** The skill accepts a branch name, commit range, or PR number (`gh pr diff <n>`) as the diff source, falling back to branch-vs-default-branch when `gh` is unavailable. It runs `social-media-tools:security-scrub` as a hard-stop gate before generating output. The HTML page includes a sticky changed-files sidebar with add/del counts, per-hunk margin annotations, and severity coding (critical/warn/note) with a text-label legend. Files beyond a per-file annotation budget render as one-line summary rows to keep the page under the 16 MiB artifact cap. After publish the returned URL is recorded as `artifact-url:` in the source file; on failure the local HTML is kept and `social-media-tools:save-artifact` is offered.

**`session-artifact`.** The skill locates the session transcript via JSONL lookup (explicit path, session ID, or newest for the project), delegates parsing to the bundled `export_session.py` to avoid loading raw JSONL into context, and writes the recap in reviewer-first order under `{plansDirectory}/sessions/`. The `artifact-url:` frontmatter key on the saved `.md` file enables republish to the same URL from any future session.

**`plan-artifact`.** Since plan HTML from `plan-agent` is already self-contained and CSP-compliant, this skill is a thin publish wrapper. It reads `artifact-url:` from the sibling `.md` spec's frontmatter and passes it to the `Artifact` tool's `url` parameter when present, so republishing hits the same page. When no URL exists it publishes fresh and writes the new URL back into the spec frontmatter.

## How to use it

Install the plugin:

```text
/plugin install artifact-tools@agentics-kit
```

Publish an annotated diff artifact:

```text
/artifact-tools:diff-artifact
/artifact-tools:diff-artifact --pr 42
```

Publish a session recap artifact:

```text
/artifact-tools:session-artifact
```

Publish or republish a plan artifact:

```text
/artifact-tools:plan-artifact docs/plans/my-plan.html
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
