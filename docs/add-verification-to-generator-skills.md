# Give the HTML-generating and publishing skills a check they can run

> Add a runnable output check to nine skills that generate or publish HTML without one, so each closes its own verification loop instead of reporting success on "looks done".

<!-- generated:start -->

**Status:** Shipped 2026-07-19 **Plan:** [add-verification-to-generator-skills.md](plans/add-verification-to-generator-skills.md)
**Type:** feature

## What shipped

- Added WebFetch render assertions to four `artifact-tools` skills (`plan-artifact`, `diff-artifact`, `session-artifact`, `prompt-artifact`) and declared `WebFetch` in each skill's `allowed-tools:`
- Added card-count assertions to `plans-library` and `media-library` comparing generated index card count to source file count
- Added an intentional-exemption note to `plans-open` explaining that its check lives in `plans-library`
- Added diff-back and parse checks to both `memory-tools` skills (`agentic-memory-doctor`, `path-rules-advisor`) before they report success
- Added four test suites to `tests/plugins/` covering the new checks
- Bumped `artifact-tools`, `plan-agent`, `social-media-tools`, and `memory-tools` versions

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/skills/plan-artifact/SKILL.md` | Fetch-back render assertion after publish | Modified |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Fetch-back render assertion after publish | Modified |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Fetch-back render assertion after publish | Modified |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` | Fetch-back render assertion after publish | Modified |
| `kit/plugins/plan-agent/skills/plans-library/SKILL.md` | Card-count assertion against source count | Modified |
| `kit/plugins/plan-agent/skills/plans-open/SKILL.md` | Exemption note pointing to plans-library | Modified |
| `kit/plugins/social-media-tools/skills/media-library/SKILL.md` | Card-count assertion against source count | Modified |
| `kit/plugins/memory-tools/skills/agentic-memory-doctor/SKILL.md` | Diff-back and parse check before reporting success | Modified |
| `kit/plugins/memory-tools/skills/path-rules-advisor/SKILL.md` | Diff-back and parse check before reporting success | Modified |
| `tests/plugins/test-generator-skills-verify-output.sh` | Objective smoke test: post-write assertions and WebFetch declarations | Created |
| `tests/plugins/test-index-card-count.mjs` | Unit test for the card-count assertion logic | Created |
| `tests/plugins/test-memory-doctor-guard.sh` | Integration test for the memory guard | Created |
| `tests/plugins/test-artifact-render-check.sh` | E2E test for publish and fetch-back flow | Created |
| `.claude-plugin/marketplace.json` | MINOR bumps for four touched plugins | Modified |

## How it works

A survey of 59 SKILL.md files across 13 marketplace plugins identified nine that write a file or publish a URL and then assert success without opening the result. The four `artifact-tools` skills are the sharpest case: they publish to outward-facing, hard-to-reverse URLs and none fetched the result back.

For the `artifact-tools` skills, each now appends a step after publish that fetches the returned URL with WebFetch and asserts the page contains an expected marker — the plan title, the diff's first filename, or the session date. `WebFetch` is added to each skill's `allowed-tools:` frontmatter because `plugin-patterns.md` requires every tool a skill uses to be declared there, and an undeclared `WebFetch` would stall the new check on a permission prompt.

For `plans-library` and `media-library`, after writing `index.html` the skill confirms the file parses and counts gallery cards against the number of source files scanned. These skills' failure mode is silent card loss — an index that writes successfully with half the plans missing — which is what the `merge-plans-index.mjs` driver prevents at merge time but nothing previously checked at build time.

For `agentic-memory-doctor` and `path-rules-advisor`, after rewriting CLAUDE.md or a rules file the skill shows the resulting diff and asserts the file still parses with valid frontmatter (where applicable) and a non-empty body. These rewrite the file that configures every future session, making a corrupted CLAUDE.md the highest blast-radius write in the repo.

Each new test suite in `tests/plugins/` asserts that the skill's check fires on bad output rather than merely passing on good output — the negative case is the test worth having, since a check that never fails is indistinguishable from no check.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-verification-to-generator-skills.md](plans/add-verification-to-generator-skills.md)
