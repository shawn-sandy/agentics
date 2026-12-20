# Fix the artifact title mechanism

> artifact-tools 1.1.0 told authors to set Markdown titles via frontmatter `title:`, but the Artifact renderer ignores frontmatter; an HTML `<title>` is the only working mechanism.

<!-- generated:start -->

**Status:** Shipped 2026-07-15 **Plan:** [fix-artifact-title-mechanism.md](plans/fix-artifact-title-mechanism.md)
**Type:** fix

## What shipped

- `references/titles.md` now states the truth: an HTML `<title>` is the only title mechanism; a Markdown source falls back to its filename (the root cause, so the next Markdown-publishing skill won't rediscover it).
- `session-artifact` publishes an HTML render with `<title>` taken from the `.md` frontmatter `title:`; the `.md` stays the committed record and home of `artifact-url:`.
- The republish note requires `url` on every republish, since a render at a new scratch path otherwise claims a new URL.
- `tests/plugins/test-artifact-titles.mjs` pins these invariants and is run from `publish-dist.yml`.
- artifact-tools bumped to 1.2.1.

> See [CHANGELOG 1.2.1](../kit/plugins/artifact-tools/CHANGELOG.md#121---2026-07-15) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/titles.md` | Title rules reference | Modified |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.2.1 entry | Modified |
| `.claude-plugin/marketplace.json` | Version bump (now 1.13.1) | Modified |
| `tests/plugins/test-artifact-titles.mjs` | Invariant test | Created |
| `.github/workflows/publish-dist.yml` | CI wiring | Modified |

## How it works

`diff-artifact`, `plan-artifact`, and `prompt-artifact` already publish HTML with a real `<title>`; only `session-artifact` published Markdown directly, so it alone showed frontmatter as body text and a filename title. The fix rewrites its overview premise, adds a render step, and points the publish step at the HTML path, mirroring how `plan-artifact` keeps a `.md` spec beside published HTML.

The test is grep-level: it asserts fixed strings are present (HTML publishing, required-on-every-republish) or absent (the Markdown-direct and frontmatter-title claims). The plan's stated check was that each assertion fails against `origin/main`.

## How to use it

Internal fix to existing skills; no new user-facing surface. Run `node tests/plugins/test-artifact-titles.mjs` (plan expected "10 passed, 0 failed").

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [fix-artifact-title-mechanism.md](plans/fix-artifact-title-mechanism.md)
- Related docs: [create-artifact-tools-plugin.md](create-artifact-tools-plugin.md)
- Changelog: [artifact-tools CHANGELOG](../kit/plugins/artifact-tools/CHANGELOG.md)
