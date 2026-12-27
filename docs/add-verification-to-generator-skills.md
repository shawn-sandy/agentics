# Give the HTML-generating and publishing skills a check they can run

> Add a runnable output check to the nine skills that generate or publish HTML without one, so each closes its own verification loop instead of reporting success on "looks done".

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-verification-to-generator-skills.md](plans/add-verification-to-generator-skills.md)
**Type:** feature

## What shipped

- **artifact-tools:** `plan-artifact`, `diff-artifact`, `session-artifact` and `prompt-artifact` declare `WebFetch` in `allowed-tools`. `plan-artifact` has a step that runs only after a successful publish and fetches the artifact back. The other three were not read in detail, so the fetch-back is confirmed only by `WebFetch` being declared. (They publish to an outward-facing URL, so a blank page was indistinguishable from a good one inside the session.)
- **plans-library and media-library:** the plan added a card-count assertion against the source count, because the failure mode is silent card loss. `plans-library` now carries a card-count check, with an HTML-parsing snippet that counts `gallery-card` anchors. `media-library` was not inspected.
- **plans-open:** left functionally alone, with a note that its output check lives in `plans-library`. It was exempted rather than given a check that could not fail.
- **memory-tools:** the changelog records a diff-back and parse check on the write (v3.2.0, 2026-07-19). The skill `agentic-memory-doctor` was later renamed `agentic-memory-management`, and its `path-rules-advisor` sibling carries the same check.
- Four new suites under `tests/plugins/`, each meant to prove its check fails on bad output, and MINOR version bumps for the four plugins touched.

The plan's acceptance criteria are all unchecked (`- [ ]`) in the plan file. Treat the per-skill claims above as read from current files, not as a verified run of those criteria.

> See the per-plugin changelogs for the authoritative lists, for example [memory-tools v3.2.0](../kit/plugins/memory-tools/CHANGELOG.md) and the [artifact-tools CHANGELOG](../kit/plugins/artifact-tools/CHANGELOG.md).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/skills/plan-artifact/SKILL.md` | Skill; post-publish fetch-back | Modified |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Skill; declares `WebFetch` | Modified |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Skill; declares `WebFetch` | Modified |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` | Skill; declares `WebFetch` | Modified |
| `kit/plugins/plan-agent/skills/plans-library/SKILL.md` | Card-count assertion | Modified |
| `kit/plugins/plan-agent/skills/plans-open/SKILL.md` | Note that its check lives in `plans-library` | Modified |
| `kit/plugins/social-media-tools/skills/media-library/SKILL.md` | Planned card-count assertion | Modified (not inspected in detail) |
| `kit/plugins/memory-tools/skills/agentic-memory-doctor/SKILL.md` | Diff-back and parse check | Relocated to `kit/plugins/memory-tools/skills/agentic-memory-management/SKILL.md` (renamed in v4.0.0) |
| `kit/plugins/memory-tools/skills/path-rules-advisor/SKILL.md` | Diff-back and parse check | Modified |
| `tests/plugins/test-generator-skills-verify-output.sh` | Objective test | Created |
| `tests/plugins/test-index-card-count.mjs` | Card-count unit test | Created |
| `tests/plugins/test-memory-doctor-guard.sh` | Memory guard integration test | Created |
| `tests/plugins/test-artifact-render-check.sh` | Publish and fetch-back E2E test | Created |
| `.claude-plugin/marketplace.json` | MINOR bumps for four plugins | Modified (not re-verified) |

## How it works

In `plan-artifact/SKILL.md`, the check "runs only after a successful publish" and notes that `WebFetch` is a deferred tool. The skill loads it via `ToolSearch` with `select:WebFetch`, and the plan required `WebFetch` in `allowed-tools` so the check would not stall on a permission prompt when the skill runs unattended.

`plans-library/SKILL.md` delegates the scan and card markup to a build script, then confirms the file is complete and carries one card per plan the script counted. The count is of cards the script actually wrote, not files it found. That differs from the plan's wording (compare the card count to the number of source files scanned).

The memory-tools check differs from the plan in where it lives. `path-rules-advisor/SKILL.md` points to `references/write-verification.md` for the diff-back and parse check. A later change made the runnable guard `scripts/verify_write.py`, called from `agentic-memory-management` and `path-rules-advisor`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `7a4214ff` | 2026-09-26 | feat(memory-tools): implementing-insights publishes a live record per item (4.4.0) (#638) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_The windowed query returned nothing, so this is the unwindowed history for a subset of the touched paths. It does not include the commit that introduced the checks._

<!-- generated:end -->

## References

- Plan: [add-verification-to-generator-skills.md](plans/add-verification-to-generator-skills.md)
- Related docs: [add-verification-gates](add-verification-gates.md), [add-verification-standards](add-verification-standards.md)
- Changelog: [memory-tools v3.2.0](../kit/plugins/memory-tools/CHANGELOG.md)
