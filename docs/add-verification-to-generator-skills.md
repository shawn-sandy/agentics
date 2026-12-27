# Give the HTML-generating and publishing skills a check they can run

> Adds a runnable output check to nine skills that generate or publish HTML without one, so each closes its own verification loop instead of reporting success on "looks done."

<!-- generated:start -->

**Status:** Shipped 2026-08-27 **Plan:** [add-verification-to-generator-skills.md](plans/add-verification-to-generator-skills.md)
**Type:** feature

## What shipped

- Added render assertions to the four `artifact-tools` skills (`plan-artifact`, `diff-artifact`, `session-artifact`, `prompt-artifact`): each now fetches the returned artifact URL with `WebFetch` and asserts the page contains an expected marker — the plan title, the diff's first filename, or the session date — reporting failure with the URL on mismatch. Added `WebFetch` to each skill's `allowed-tools` frontmatter.
- Added an index assertion to `plan-agent:plans-library` and `social-media-tools:media-library`: after writing `index.html`, each confirms the file parses and its card count matches the number of source files scanned.
- Added a one-line note to `plan-agent:plans-open` recording that its output check lives in `plans-library` (it opens an existing gallery and generates nothing, so it has no output to verify — the note stops future audits from re-flagging it).
- Added diff-back and parse checks to `memory-tools:agentic-memory-doctor` and `path-rules-advisor`: after rewriting CLAUDE.md or a rules file, each shows the resulting diff and asserts the file still parses with valid frontmatter where applicable and a non-empty body.
- Added four test suites: `test-generator-skills-verify-output.sh`, `test-index-card-count.mjs`, `test-memory-doctor-guard.sh`, `test-artifact-render-check.sh`.
- Bumped `artifact-tools`, `plan-agent`, `social-media-tools`, and `memory-tools` with CHANGELOG entries, treating an added verification step as a MINOR bump.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/artifact-tools/skills/plan-artifact/SKILL.md` | Skill — fetch-back render assertion | Modified |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Skill — fetch-back render assertion | Modified |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Skill — fetch-back render assertion | Modified |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` | Skill — fetch-back render assertion | Modified |
| `kit/plugins/plan-agent/skills/plans-library/SKILL.md` | Skill — card-count assertion | Modified |
| `kit/plugins/plan-agent/skills/plans-open/SKILL.md` | Skill — intentionally-exempt note | Modified |
| `kit/plugins/social-media-tools/skills/media-library/SKILL.md` | Skill — card-count assertion | Modified |
| `kit/plugins/memory-tools/skills/agentic-memory-doctor/SKILL.md` | Skill — diff-back and parse check | Modified |
| `kit/plugins/memory-tools/skills/path-rules-advisor/SKILL.md` | Skill — diff-back and parse check | Modified |
| `tests/plugins/test-generator-skills-verify-output.sh` | Objective test — asserts each skill documents its own check | Created |
| `tests/plugins/test-index-card-count.mjs` | Unit test — card-count assertion logic | Created |
| `tests/plugins/test-memory-doctor-guard.sh` | Integration test — memory guard fires on bad output | Created |
| `tests/plugins/test-artifact-render-check.sh` | E2E test — publish and fetch-back flow | Created |
| `.claude-plugin/marketplace.json` | Four plugin MINOR version bumps | Modified |

## How it works

The gap was skills that wrote a file or published to a URL and then asserted success without looking at the output. A published artifact that renders blank is indistinguishable from a good one from inside the session that published it. The four `artifact-tools` skills are the sharpest case — they publish to an outward-facing URL and are the only skills whose output the user cannot see locally.

For the artifact-tools skills, the fix fetches the returned URL with `WebFetch` immediately after publish and asserts the page contains a known marker. `WebFetch` can already read `claude.ai/code/artifact/{uuid}` URLs via the user's login, so the check needs no new dependency. `WebFetch` was added to each skill's `allowed-tools` to prevent a permission prompt during unattended runs.

For the index-generating skills (`plans-library` and `media-library`), the fix counts the cards in the generated HTML and compares against the number of source files scanned. Silent card loss — an index that writes successfully with half the plans missing — is exactly what the merge driver prevents at merge time but nothing was checking at build time.

For the memory-tools skills, the fix shows the resulting diff and asserts the file still parses. CLAUDE.md is what configures every future session; a corrupted file degrades every subsequent conversation silently and the damage outlives the session that caused it.

Each new test suite exercises the negative case — the skill's check fires on bad output — rather than only the positive case. A check that never fails is indistinguishable from no check.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-verification-to-generator-skills.md](plans/add-verification-to-generator-skills.md)
- Related docs: [docs/plans/add-verification-standards.md](plans/add-verification-standards.md) — Tier 3: authoring rule that required these checks
