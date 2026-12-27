# Add Worked Examples

> Ship one worked example everywhere a skill emits structured output from placeholders alone, and close the remaining medium verification gaps.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-worked-examples.md](plans/add-worked-examples.md)
**Type:** chore

## What shipped

This was Tier 4, the final batch, of the agent-prompting audit. It delivered "a filled instance beats a bracket-placeholder schema" and closed several remaining verification gaps. Seven plugins were bumped on 2026-08-17:

- **git-agent 4.19.2:** a canonical worked PR body in the ship skill's `pr-body.md` and a filled bug-issue example in `create-issue/references/bug-report.md`. The create-issue fallback now carries the approved draft.
- **social-media-tools 2.23.3:** one worked post per platform in `references/platforms.md`. `save-artifact` verifies the published copy exists and the gallery index checksum changed before reporting success.
- **code-testing-agent 3.5.2:** a filled `parseDuration` suggestion with a runnable Vitest snippet in `references/output-guide.md`.
- **content-tools 1.1.1:** a finished MDX post example in `references/post-assembly.md`.
- **plan-agent 9.4.4:** a parser gate in markdown-to-html Step 5b, `gh pr view` verification of subagent-reported PRs in build-fleet, console and DOM assertions in prototype, and objective `Run:` execution in plan-status.
- **memory-tools 4.1.1:** a runnable wrapper plus `verify_write.py` replaced an inline write gate that the Bash tool refused to expand.
- **team-defaults 0.2.2:** a `sync-rules` post-copy `diff -q` check. This plugin was later retired (see Files changed).

The plan's acceptance criteria are all checked in the plan file.

> See the per-plugin changelogs for the authoritative entries: [git-agent v4.19.2](../kit/plugins/git-agent/CHANGELOG.md), [social-media-tools v2.23.3](../kit/plugins/social-media-tools/CHANGELOG.md), [code-testing-agent v3.5.2](../kit/plugins/code-testing-agent/CHANGELOG.md), [content-tools 1.1.1](../kit/plugins/content-tools/CHANGELOG.md), [plan-agent 9.4.4](../kit/plugins/plan-agent/CHANGELOG.md), [memory-tools v4.1.1](../kit/plugins/memory-tools/CHANGELOG.md).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/ship/references/pr-body.md` | Worked PR body | Relocated to `kit/plugins/git-agent/skills/ship-pr/references/pr-body.md` (skill renamed `ship-pr`) |
| `kit/plugins/git-agent/skills/create-issue/references/bug-report.md` | Filled bug-issue example | Modified |
| `kit/plugins/social-media-tools/references/platforms.md` | Worked post per platform | Modified |
| `kit/plugins/code-testing-agent/skills/code-testing-agent/references/output-guide.md` | Filled suggestion example | Modified |
| `kit/plugins/content-tools/references/post-assembly.md` | Finished MDX post example | Modified |
| `kit/plugins/memory-tools/bin/memory-verify-write` | Runnable write-gate wrapper | Missing (the `bin/` wrappers were dropped in `02136c1d`) |
| `kit/plugins/memory-tools/skills/agentic-memory-management/scripts/verify_write.py` | Write-gate script | Present (the plan placed it under `scripts/`; see the memory-tools changelog) |
| `kit/plugins/team-defaults/skills/sync-rules/SKILL.md` | Post-copy diff check | Missing (the `team-defaults` plugin was retired; see [add-team-defaults-plugin](add-team-defaults-plugin.md)) |
| plan-agent skill files (markdown-to-html, build-fleet, prototype, plan-status) | Verification gates | Not individually inspected |

## How it works

The plan was a set of prose edits plus one script. The worked examples are placed next to the step that reads them (for instance, `pr-body.md` is the PR body that `pr-agent` points to and the background agents embed). The plan's objective test was the full runner sweep, `bash tests/run-all.sh`, plus the guard tests named in each step.

The memory-tools change diverged from the plan's literal paths. Its changelog (v4.1.1) says the write-guard became `python3 "${CLAUDE_SKILL_DIR}/scripts/verify_write.py"` in agentic-memory-management and a plugin-root path in path-rules-advisor, with matching `allowed-tools` rules. The `bin/` wrapper the plan described is gone.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_Only one commit touches the plan file in this repository's available history, and its subject does not describe this feature._

<!-- generated:end -->

## References

- Plan: [add-worked-examples.md](plans/add-worked-examples.md)
- Related docs: [add-verification-standards](add-verification-standards.md), [add-verification-gates](add-verification-gates.md)
- Changelog: see the per-plugin entries above
