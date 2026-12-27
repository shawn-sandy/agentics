# Fix the artifact title mechanism

> Replace the false frontmatter-title claim in `references/titles.md`, switch `session-artifact` to publish HTML instead of Markdown, and pin both invariants with a test.

<!-- generated:start -->

**Status:** Shipped 2026-07-15 **Plan:** [fix-artifact-title-mechanism.md](plans/fix-artifact-title-mechanism.md)
**Type:** fix

## What shipped

- `references/titles.md` corrected: an HTML `<title>` is the only mechanism; Markdown sources cannot set their own title and fall back to the filename
- `session-artifact/SKILL.md` updated to publish an HTML render instead of the Markdown source directly; the `.md` remains the committed record and holder of `artifact-url:`
- Republish note corrected to require `url` on every republish, not only across sessions (a new scratchpad path always claims a new URL)
- `tests/plugins/test-artifact-titles.mjs` — 10-assertion smoke test, all pass on this branch and all fail against `origin/main`
- artifact-tools bumped to 1.2.1 in `.claude-plugin/marketplace.json`
- `publish-dist.yml` updated to run the new test

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/titles.md` | Authoritative artifact title rules | Modified |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Session recap publish logic | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.2.1 entry | Modified |
| `.claude-plugin/marketplace.json` | artifact-tools bumped to 1.2.1 | Modified |
| `tests/plugins/test-artifact-titles.mjs` | 10-assertion title invariant test | Created |
| `.github/workflows/publish-dist.yml` | New test wired in | Modified |

## How it works

**Root cause.** `artifact-tools` 1.1.0 added `references/titles.md` as the single source of artifact title rules and stated that Markdown sources could set their title via frontmatter `title:`. This is false: the Artifact renderer does not parse YAML frontmatter — publishing a Markdown source renders the opening `---` as an `<hr>` and the YAML as visible body text, with the artifact title falling back to the source filename (extension included). The defect surfaced when a `session-artifact` recap published as `add-plugin-version-guard-session.md` with its YAML on the page.

**`titles.md` correction.** The file was rewritten to state: an HTML `<title>` is the only way to control the artifact title; a Markdown source cannot set its own title and falls back to its filename; a `title:` frontmatter key is a value to carry into a `<title>`, not a mechanism that works on its own. This fixes the root cause so future Markdown-publishing skills cannot rediscover the bug.

**`session-artifact` switch to HTML.** The Overview premise ("publishes the Markdown directly at the lowest token cost") was rewritten. The skill now produces a self-contained HTML file with the `<title>` taken from the frontmatter `title:` key and the frontmatter block dropped from the rendered body. The `.md` file remains the committed record and the holder of `artifact-url:`.

**Republish note fix.** The old note said a later session mints a new page. The corrected note says `url` is required on every republish, same session or not, because the HTML render lands on a new scratchpad path each run and a differing `file_path` always mints a new URL.

**Test.** `tests/plugins/test-artifact-titles.mjs` asserts ten invariants: `titles.md` names HTML `<title>` as the only mechanism, `titles.md` contains no frontmatter instruction, every artifact skill references the shared rules, `session-artifact` publishes HTML, and `session-artifact` requires `url` on every republish. All ten pass on this branch and all ten fail against `origin/main`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [fix-artifact-title-mechanism.md](plans/fix-artifact-title-mechanism.md)
