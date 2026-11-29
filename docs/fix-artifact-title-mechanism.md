# Fix Artifact Title Mechanism

> Fixes a false claim in `artifact-tools` that said Markdown frontmatter sets an artifact's title, and switches `session-artifact` to publish HTML instead of Markdown so titles render correctly.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [fix-artifact-title-mechanism.md](plans/fix-artifact-title-mechanism.md)
**Type:** fix

## What shipped

- Updated `kit/plugins/artifact-tools/references/titles.md` to remove the false frontmatter claim and state the truth: an HTML `<title>` is the only mechanism; a Markdown source cannot set its own title and falls back to the filename (extension included).
- Updated `skills/session-artifact/SKILL.md` to publish an HTML render (with a proper `<title>`) rather than the raw Markdown file.
- Bumped `artifact-tools` to 1.2.1; updated `CHANGELOG.md` and `marketplace.json`.
- Added `tests/plugins/test-artifact-titles.mjs` to pin the invariant.
- Updated `.github/workflows/publish-dist.yml` to run the new test.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/titles.md` | Removes false frontmatter claim | Modified |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Publishes HTML instead of Markdown | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.2.1 fix entry | Modified |
| `.claude-plugin/marketplace.json` | Version bump to artifact-tools 1.2.1 | Modified |
| `tests/plugins/test-artifact-titles.mjs` | Title mechanism test | Created |
| `.github/workflows/publish-dist.yml` | Runs new test | Modified |

## How it works

The Artifact renderer does not parse YAML frontmatter. Publishing a Markdown source treats the opening `---` as `<hr>` and the YAML as a setext heading, rendering the frontmatter block as visible body text. With no `<title>` in the document, the artifact title falls back to the source's filename — extension included — so a session recap published as `add-plugin-version-guard-session.md` showed that filename as its title.

The root cause lived in `references/titles.md`, which told authors that setting `title:` in Markdown frontmatter would work. The fix corrects the documentation first (so the false claim cannot be re-introduced) and then updates `session-artifact` to generate a self-contained HTML artifact with a proper `<title>` tag, matching the approach the other three skills already used.

`diff-artifact`, `plan-artifact`, and `prompt-artifact` were unaffected — all three already published HTML.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [fix-artifact-title-mechanism.md](plans/fix-artifact-title-mechanism.md)
