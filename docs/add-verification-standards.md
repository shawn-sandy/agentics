# Add Verification Standards

> Makes verification self-enforcing: the authoring rules require it, the reviewer scores it, CI runs every test automatically, and the dist build fails loudly when a plugin is missing.

<!-- generated:start -->

**Status:** Shipped 2026-08-27 **Plan:** [add-verification-standards.md](plans/add-verification-standards.md)
**Type:** chore

## What shipped

- Added a "The verification gate" section to `.claude/rules/plugin-patterns.md` requiring that any skill that mutates files, git state, or a remote defines done as artifact + check, and that any skill with structured output ships one worked example. Names `memory-tools`, `completion-gates.md`, and `settings-restore` Step 7 as canonical implementations.
- Added a Warning-level Verification gate rubric check to `skill-reviewer/references/audit-steps.md` Dimension 3 and an accompanying gate-per-mutation-type table to `references/best-practices.md`. Absence in a mutating skill caps Dimension 3 at 1 pt.
- Added `tests/plugins/test-verification-gate-rule.sh`: eight retention checks over the rule text, the rubric row, and best-practices, with a positive canary, using the same pattern as `test-exitplanmode-guard.sh`.
- Added `tests/run-all.sh` globbing every `test-*.{sh,mjs}` and `*.test.mjs` under `tests/`, with four documented skips (claude CLI harness ×2, deployed-URL smoke, needs-built-dist). CI's 20 hand-enumerated steps replaced by the runner plus one explicit claude-CLI-gated step.
- Updated `.claude/rules/testing.md` to document the runner.
- Fixed the stale render baseline in `tests/plugins/test-plan-phases.mjs`: re-derived `BASELINE_SHA256` for the 9.1.0 design retune (#537), which had left the check failing on main since that PR. With the runner in place, this would have blocked CI on day one.
- Updated `scripts/build-dist.mjs` so a manifest-registered plugin whose source directory is missing now sets `process.exitCode = 1` instead of printing an ERROR row and exiting 0.
- Bumped skill-reviewer from 2.5.1 to 2.5.2 with a CHANGELOG entry.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `.claude/rules/plugin-patterns.md` | Authoring rule — verification gate and worked-example requirements | Modified |
| `kit/plugins/skill-reviewer/references/audit-steps.md` | Reviewer rubric — Dimension 3 Warning check | Modified |
| `kit/plugins/skill-reviewer/references/best-practices.md` | Reference — gate-per-mutation-type table | Modified |
| `tests/plugins/test-verification-gate-rule.sh` | Retention test — holds rule, rubric, and best-practices together | Created |
| `tests/run-all.sh` | Test runner — auto-discovers all test files, four documented skips | Created |
| `.github/workflows/check-plugin-versions.yml` | CI — replaces 20 hand-enumerated steps with the runner | Modified |
| `.claude/rules/testing.md` | Rule — documents the runner | Modified |
| `tests/plugins/test-plan-phases.mjs` | Baseline fix — BASELINE_SHA256 re-derived for 9.1.0 design retune | Modified |
| `scripts/build-dist.mjs` | Build tool — exits non-zero when a registered plugin fails to build | Modified |
| `kit/plugins/skill-reviewer/CHANGELOG.md` | 2.5.2 entry | Modified |
| `.claude-plugin/marketplace.json` | skill-reviewer version bump | Modified |

## How it works

Tiers 1–2 of the agent-prompting audit fixed nine shipped skills that could declare success on broken output. This tier — Tier 3, the leverage point — fixed why they shipped that way: the authoring rules never required a verification gate, the reviewer never scored one, 49 of 77 test files ran in no CI workflow, and the dist builder exited 0 on a missing plugin.

The authoring rule change means every new skill reviewed by `/skill-reviewer:reviewing-skills` will be scored against the gate requirement. Dimension 3 caps at 1 point for a mutating skill that ships no gate, making the absence visible in the audit report rather than invisible in the diff.

The retention test `test-verification-gate-rule.sh` holds the three artifacts — rule text, rubric row, and best-practices section — together in a single grep-based check. Deleting any of the three phrases fails the test; a positive canary prevents vacuous passes.

`tests/run-all.sh` changed the CI burden for new test files from "edit a workflow YAML and name the file explicitly" to "nothing — the runner finds it." The four documented skips cover tests that require a live `claude` CLI, a deployed URL, or a built dist; the skip list lives in the runner itself.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-verification-standards.md](plans/add-verification-standards.md)
- Related docs: [docs/plans/add-verification-gates.md](plans/add-verification-gates.md) — Tier 2: fixes the five highest-impact skills
- Related docs: [docs/plans/add-worked-examples.md](plans/add-worked-examples.md) — Tier 4: worked examples and remaining medium gaps
