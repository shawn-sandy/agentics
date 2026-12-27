# Fix the artifact title mechanism

> Make every artifact-tools skill produce a meaningful title by stating the one mechanism that works (an HTML `<title>`).

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [fix-artifact-title-mechanism.md](plans/fix-artifact-title-mechanism.md)
**Type:** fix

> The shipped date is the last commit touching the plan file in this checkout's (truncated) git history. The plan is dated 2026-07-15 and the CHANGELOG entry (1.2.1) is dated 2026-07-15.

## What shipped

- `references/titles.md` corrected: the Artifact renderer does not parse YAML frontmatter, a Markdown source cannot set its own title, and the filename is the fallback. The HTML `<title>` is the only mechanism.
- `session-artifact` now renders and publishes an HTML file, while the `.md` stays the committed record holding `artifact-url:` (the root cause for the one skill that published Markdown).
- The republish note now requires `url` on every republish, not only across sessions (a new `file_path` otherwise claims a new URL).
- `tests/plugins/test-artifact-titles.mjs` pins the invariant, run from `.github/workflows/publish-dist.yml`.
- `artifact-tools` bumped to 1.2.1 (patch).

> See [CHANGELOG v1.2.1](../kit/plugins/artifact-tools/CHANGELOG.md#121---2026-07-15) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/titles.md` | Shared title rules | Modified |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Skill now renders HTML (Step 5) | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.2.1 entry | Modified |
| `.claude-plugin/marketplace.json` | artifact-tools version bump (since superseded by later releases) | Modified |
| `tests/plugins/test-artifact-titles.mjs` | Pins the title invariant | Created |
| `.github/workflows/publish-dist.yml` | Runs the new test (line 45) | Modified |

## How it works

`references/titles.md` now says to set the title as the page's `<title>` and that a `title:` key is only a value to carry into one. `skills/session-artifact/SKILL.md` writes the recap `.md` under `{plansDirectory}/sessions/`, then renders one self-contained HTML file with the frontmatter dropped and `<title>` taken from `title:` (its Step 5), and publishes that HTML. The HTML is disposable and re-rendered on each republish, which mirrors how `plan-artifact` keeps a `.md` spec beside published HTML.

The plan chose a grep-level test because the invariant is a fixed string either present or absent. `diff-artifact`, `plan-artifact` and `prompt-artifact` were not modified, as they already publish HTML. The plan's live end-to-end check was recorded as confirmed manually in its Verification section; it was not re-run for this doc.

## Commit history

Only commits visible in this checkout (history appears truncated):

| SHA | Date | Subject |
| --- | ---- | ------- |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [fix-artifact-title-mechanism.md](plans/fix-artifact-title-mechanism.md)
- Related docs: none found
- Changelog: [kit/plugins/artifact-tools/CHANGELOG.md](../kit/plugins/artifact-tools/CHANGELOG.md)
