# Give the HTML-generating and publishing skills a check they can run

> Add a runnable output check to nine skills that generate or publish HTML without one, and cover them with suites in `tests/plugins/`.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 (plan modified 2026-07-19) **Plan:** [add-verification-to-generator-skills.md](plans/add-verification-to-generator-skills.md)
**Type:** feature

## What shipped

- The four `artifact-tools` skills (`plan-artifact`, `diff-artifact`, `session-artifact`, `prompt-artifact`) fetch the published artifact URL back with `WebFetch` and assert a marker before reporting success, and each declares `WebFetch` in `allowed-tools` (publishing is outward-facing and hard to reverse, and a blank artifact looks identical to a good one from inside the session).
- `plans-library` and `social-media-tools:media-library` assert that the written index's card count matches the number of source files scanned (their failure mode is silent card loss).
- `plans-open` carries a note that its check lives in `plans-library`, so a future audit does not re-flag it (it generates nothing; a check there would be theater).
- Both `memory-tools` skills show a diff and parse-check the rewritten file before reporting success, via a verification script (a corrupted CLAUDE.md degrades every later session).
- Four new suites in `tests/plugins/`, each exercising the check on bad output as well as good.
- MINOR version bumps and CHANGELOG entries for `artifact-tools` (1.3.0), `plan-agent` (4.2.0), `social-media-tools` (2.18.0), and `memory-tools` (3.2.0).

The plan's Acceptance Criteria checkboxes were left unchecked in the plan file despite its `completed` status.

> See [artifact-tools CHANGELOG 1.3.0](../kit/plugins/artifact-tools/CHANGELOG.md#130---2026-07-19), [plan-agent 4.2.0](../kit/plugins/plan-agent/CHANGELOG.md#420--card-count-check-on-the-plans-gallery-2026-07-19), [social-media-tools v2.18.0](../kit/plugins/social-media-tools/CHANGELOG.md#v2180--2026-07-19--media-library-assert-card-count-against-source-count), and [memory-tools v3.2.0](../kit/plugins/memory-tools/CHANGELOG.md#v320--2026-07-19--verify-the-write-before-reporting-success) for the authoritative feature lists.

## Files changed

| Path                                                                       | Role                                         | Status    |
| -------------------------------------------------------------------------- | -------------------------------------------- | --------- |
| `kit/plugins/artifact-tools/skills/plan-artifact/SKILL.md`                 | Fetch-back render assertion                  | Modified  |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md`                 | Fetch-back render assertion                  | Modified  |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md`              | Fetch-back render assertion                  | Modified  |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md`               | Fetch-back render assertion                  | Modified  |
| `kit/plugins/plan-agent/skills/plans-library/SKILL.md`                     | Card-count assertion                         | Modified  |
| `kit/plugins/plan-agent/skills/plans-open/SKILL.md`                        | Note: check lives in plans-library           | Modified  |
| `kit/plugins/social-media-tools/skills/media-library/SKILL.md`             | Card-count assertion                         | Modified  |
| `kit/plugins/memory-tools/skills/agentic-memory-doctor/SKILL.md`           | Diff-back and parse check                    | Relocated to `kit/plugins/memory-tools/skills/agentic-memory-management/SKILL.md` (renamed in memory-tools v4.0.0) |
| `kit/plugins/memory-tools/skills/path-rules-advisor/SKILL.md`              | Diff-back and parse check                    | Modified  |
| `tests/plugins/test-generator-skills-verify-output.sh`                     | Objective-verification smoke test            | Created   |
| `tests/plugins/test-index-card-count.mjs`                                  | Card-count unit test                         | Created   |
| `tests/plugins/test-memory-doctor-guard.sh`                                | Memory guard integration test                | Created   |
| `tests/plugins/test-artifact-render-check.sh`                              | Publish and fetch-back test                  | Created   |
| `.claude-plugin/marketplace.json`                                          | Version bumps for four plugins               | Modified  |

## How it works

Each artifact-tools skill adds a step after publishing that fetches the returned URL and checks for a marker: the plan title for `plan-artifact`, the diff's first changed filename for `diff-artifact`, the recap `<title>` for the recap skills. A mismatch reports failure with the URL instead of success. All four skills now list `WebFetch` in `allowed-tools`, so the check does not stall on a permission prompt.

`plans-library/SKILL.md` requires the reported card count to be the number of cards the script actually wrote rather than the number of files found, and `media-library` does the same for `docs/media/social/`. `plans-open/SKILL.md` carries the explicit "generates no output" note.

For memory-tools, the rule stays in the skill text (show the resulting diff, confirm the file still parses with valid frontmatter and a non-empty body) while the executable part lives in a script: `agentic-memory-management/SKILL.md` runs `scripts/verify_write.py`, and `path-rules-advisor/SKILL.md` points at `references/write-verification.md`. That layout differs from the plan's per-skill inline check and reflects later refactoring, including the skill rename.

## Commit history

| SHA       | Date       | Subject                                                                                            |
| --------- | ---------- | -------------------------------------------------------------------------------------------------- |
| `d164013` | 2026-12-14 | Fix stale paths and blocked shell patterns in project Claude config (#680)                        |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658)                     |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-07-16 to 2026-07-19) returned nothing, so this is the unwindowed history of the plan file and resolved paths.

<!-- generated:end -->

## References

- Plan: [add-verification-to-generator-skills.md](plans/add-verification-to-generator-skills.md)
- Related docs: [add-verification-gates.md](plans/add-verification-gates.md), [add-verification-standards.md](plans/add-verification-standards.md)
- Changelog: see the four CHANGELOG links above
