# Add Worked Examples

> Ship one worked example everywhere a skill emits structured output from placeholders alone, and close the remaining medium verification gaps across seven plugins.

<!-- generated:start -->

**Status:** Shipped 2026-08-17 **Plan:** [add-worked-examples.md](plans/add-worked-examples.md)
**Type:** chore

## What shipped

- Added a canonical worked PR body to `git-agent/ship/references/pr-body.md` and a filled bug-issue example to `create-issue/references/bug-report.md`; create-issue fallback carries the approved draft
- Added one worked post per platform in `social-media-tools/references/platforms.md`; `save-artifact` now verifies the published copy exists before reporting success
- Added a filled `parseDuration` Vitest snippet to `code-testing-agent/references/output-guide.md`
- Added a worked finished-MDX-post example to `content-tools/references/post-assembly.md` Phase 8
- Fixed plan-agent: `markdown-to-html` Step 5b parser gate, `build-fleet` PR verification via `gh pr view`, `prototype` DOM+console assertion, `plan-status` runs spec's `Run:` command and drops invalid `draft` status
- Replaced `memory-tools`' unrunnable inline write gate with `bin/memory-verify-write` + `scripts/verify_write.py`; deleted broken ledger entries
- Added `team-defaults` sync-rules `diff -q` post-copy verification and resolve-plugin-root-first instruction
- Bumped seven plugin versions with changelog entries

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/ship/references/pr-body.md` | Canonical worked PR body | Modified |
| `kit/plugins/git-agent/skills/create-issue/references/bug-report.md` | Filled bug-issue example | Modified |
| `kit/plugins/memory-tools/bin/memory-verify-write` | Runnable write-gate wrapper replacing inline gate | Missing |
| `kit/plugins/memory-tools/scripts/verify_write.py` | Write verification script | Missing |
| `.claude-plugin/marketplace.json` | Seven plugin version bumps | Modified |

## How it works

Tier 4 of the agent-prompting audit delivered the Composition principle's worked examples. The finding was that a filled instance beats a bracket-placeholder schema: skills emitting structured output had placeholder templates with no concrete examples, so the model had no reference for what good output looked like.

For `git-agent`, the PR body reference gained a filled example covering title, summary bullets, and test plan. `create-issue` gained a filled bug-report example with all required fields populated. The `create-issue` fallback was also fixed to preserve the approved draft in its result rather than losing it on failure — "no issue exists until you submit it" is now the stated outcome.

For `social-media-tools`, each platform entry in `platforms.md` gained one worked post measured within its character limit. `save-artifact` gained a verification step checking that the published copy exists and that the gallery index checksum changed before reporting success.

For `memory-tools`, the inline write gate was an unrunnable shell-expansion sequence that the Bash tool rejects. It was replaced with a `bin/memory-verify-write` wrapper and a `scripts/verify_write.py` script. The guard test (`test-memory-doctor-guard.sh`) mutation-tests the shipped wrapper in both directions. Known-broken ledger entries that referenced the old expansion were deleted.

For `plan-agent`, four medium-verification gaps were closed: `markdown-to-html` Step 5b gained a Python parser gate with a `Bash(python3 *)` grant; `build-fleet` now verifies subagent-reported PRs via `gh pr view`; `prototype` asserts console + DOM state instead of relying on a screenshot; and `plan-status` executes the spec's objective `Run:` command and drops the invalid `draft` status value.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-worked-examples.md](plans/add-worked-examples.md)
