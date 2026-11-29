# Add Worked Examples

> Delivers the Composition principle's worked examples across seven plugins and closes the remaining medium verification gaps from the agent-prompting audit.

<!-- generated:start -->

**Status:** Shipped 2026-08-27 **Plan:** [add-worked-examples.md](plans/add-worked-examples.md)
**Type:** chore

## What shipped

- **git-agent 4.19.2** — added a canonical filled PR body to `ship/references/pr-body.md`, a filled bug-issue example to `create-issue/references/bug-report.md`, and gave the create-issue fallback the approved draft and the "no issue exists until you submit it" outcome clause.
- **social-media-tools 2.23.3** — added one worked post per platform to `references/platforms.md` (all measured within character limits); `save-artifact` now verifies the published copy exists and the gallery index checksum changed before reporting success.
- **code-testing-agent 3.5.2** — added a filled `parseDuration` Vitest snippet to `references/output-guide.md`, referenced from Step 5.
- **content-tools 1.1.1** — added a worked finished-MDX-post example to `references/post-assembly.md` Phase 8.
- **plan-agent 9.4.4** — added `markdown-to-html` Step 5b parser gate with `Bash(python3 *)` grant; `build-fleet` now verifies subagent-reported PRs via `gh pr view`; `prototype` asserts console + DOM state instead of a screenshot; `plan-status` executes the spec's objective `Run:` command and drops the invalid `draft` status.
- **memory-tools 4.1.1** — replaced the unrunnable inline gate with `bin/memory-verify-write` + `scripts/verify_write.py`; deleted ledger entries; guard test mutation-tests the shipped wrapper both directions; narrowed `allowed-tools` to the wrapper.
- **settings-sync 1.2.0** — `sync-rules` gained a post-copy diff before reporting success (the remaining medium gap from Tier 2).

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/git-agent/skills/ship/references/pr-body.md` | Reference — filled PR body example | Modified |
| `kit/plugins/git-agent/skills/create-issue/references/bug-report.md` | Reference — filled bug-issue example | Modified |
| `kit/plugins/social-media-tools/references/platforms.md` | Reference — one worked post per platform | Modified |
| `kit/plugins/social-media-tools/skills/save-artifact/SKILL.md` | Skill — verify published copy and index checksum | Modified |
| `kit/plugins/code-testing-agent/references/output-guide.md` | Reference — filled parseDuration Vitest snippet | Modified |
| `kit/plugins/content-tools/references/post-assembly.md` | Reference — worked finished-MDX-post example | Modified |
| `kit/plugins/plan-agent/skills/markdown-to-html/SKILL.md` | Skill — Step 5b parser gate | Modified |
| `kit/plugins/plan-agent/skills/build-fleet/SKILL.md` | Skill — gh pr view verification | Modified |
| `kit/plugins/plan-agent/skills/prototype/SKILL.md` | Skill — console + DOM assertion | Modified |
| `kit/plugins/plan-agent/skills/plan-status/SKILL.md` | Skill — executes Run: command, drops draft status | Modified |
| `kit/plugins/memory-tools/bin/memory-verify-write` | Wrapper — runnable gate for the write guard | Created |
| `kit/plugins/memory-tools/scripts/verify_write.py` | Script — write verification | Created |
| `.claude-plugin/marketplace.json` | Seven plugin version bumps | Modified |

## How it works

Tier 4 of the audit closed two categories of gap: skills that emitted structured output from bracket-placeholder schemas (a filled instance was needed), and medium-impact skills that lacked any verification step.

The worked-example principle: a filled instance beats a placeholder schema. Reviewers reading a skills file can reason about whether the described output format will work by looking at an example of a correctly-shaped result. `pr-body.md` already had a template; this added a filled PR body for a real-looking feature addition alongside it.

The memory-tools gate was listed as a medium gap because it was technically present but unrunnable: the original gate was an inline Bash command whose expansion the runtime refuses. The fix ships the check as a wrapper script (`bin/memory-verify-write`) that the skill calls by path, so the guard test can mutation-test it in both directions.

`plan-status` dropping the `draft` status was a correctness fix discovered during the medium-gap sweep: the skill declared four valid statuses in its frontmatter but accepted `draft` as a fifth in its logic, leaving plans in an undocumented state that no other skill handled.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-worked-examples.md](plans/add-worked-examples.md)
- Related docs: [docs/plans/add-verification-gates.md](plans/add-verification-gates.md) — Tier 2
- Related docs: [docs/plans/add-verification-standards.md](plans/add-verification-standards.md) — Tier 3
