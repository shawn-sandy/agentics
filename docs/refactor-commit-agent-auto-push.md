# Refactor commit-agent to push without asking

> `commit-agent` Step 6 asked "Push / Don't push" via `AskUserQuestion` after every direct-invocation commit; the developer wanted the push to happen automatically.

<!-- generated:start -->

**Status:** Shipped 2026-10-08 **Plan:** [refactor-commit-agent-auto-push.md](plans/refactor-commit-agent-auto-push.md)
**Type:** refactor

## What shipped

- A direct `/git-agent:commit-agent` run now commits and pushes with no prompt, always to `git push -u origin <current-branch>` (never a bare `git push`, so a branch tracking `origin/main` pushes to its own name).
- The default branch is guarded: it is read live with `git ls-remote --symref origin HEAD` (plus `main` and `master`); on the default branch, or if it cannot be read, the commit stays local and the skill says so.
- A failed push is reported verbatim — no retry, force or reconciliation.
- Every skill that invokes `commit-agent` as a sub-step is marked as delegating, so it still stops before the push (an undelegated call would have pushed tdd-loop's failing-test commit).
- Docs were updated and `tests/plugins/test-commit-agent-auto-push.sh` was added (git-agent 4.23.0).


> See [CHANGELOG v4.23.0](../kit/plugins/git-agent/CHANGELOG.md#v4230--2026-10-08--commit-agent-pushes-without-asking) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `tests/plugins/test-commit-agent-auto-push.sh` | Regression test for the push step and delegation markers | Created |
| `kit/plugins/git-agent/skills/commit-agent/SKILL.md` | Skill instructions (push step) | Modified |
| `kit/plugins/git-agent/skills/tdd-loop/SKILL.md` | Delegated call site (Steps 3 and 6) | Relocated → `kit/plugins/code-testing-agent/skills/tdd-loop/SKILL.md` |
| `kit/plugins/git-agent/skills/tdd-fix/SKILL.md` | Delegated call site (Step 7) | Relocated → `kit/plugins/code-testing-agent/skills/tdd-fix/SKILL.md` |
| `kit/plugins/git-agent/skills/tdd-fix/references/handoff.md` | Handoff reference | Relocated → `kit/plugins/code-testing-agent/skills/tdd-fix/references/handoff.md` |
| `kit/plugins/git-agent/README.md` | Plugin README | Modified |
| `docs/guides/how-to/git-agent.md` | How-to guide | Modified |
| `kit/plugins/agent-commit/README.md` | `agent-commit` README rationale | Missing (no `agent-commit` plugin directory in `kit/plugins/`) |
| `kit/plugins/git-agent/skills/ship-autonomous/references/pr-events.md` | Reference doc | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | 4.23.0 entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent 4.23.0, code-testing-agent 3.6.1 | Modified |

## How it works

The paths for `tdd-loop` and `tdd-fix` in the plan point at the git-agent plugin; those skills now live in `code-testing-agent`. `agent-commit` is not a plugin in `kit/plugins/` today. The plan listed `kit/plugins/git-agent/skills/commit-agent/SKILL.md` as the main edit, and the git-agent skill list no longer includes `ship` (it was renamed `ship-pr` in a later release).

**Push step.** `commit-agent/SKILL.md` has a single push step after the commit. It first checks for the default branch (live `git ls-remote --symref origin HEAD`, not the cached `origin/HEAD`; `main` and `master` always count; stop with "Could not read origin's default branch — commit left local." if unreadable), then runs `git push -u origin <current-branch>`. The frontmatter description now reads "...creates a conventional commit message... then pushes it". The skill still uses `AskUserQuestion` for the lint-gate retry, but not for the push.

**Delegation.** The plan's step 3 marks each `Invoke ... commit-agent` call site as delegated, and `tests/plugins/test-commit-agent-auto-push.sh` checks that every such line in any plugin says so, plus that the delegated stop remains after Step 4.

**Docs and version.** `kit/plugins/git-agent/CHANGELOG.md` has `v4.23.0 — 2026-10-08 — commit-agent pushes without asking`.
## How to use it

```text
/git-agent:commit-agent    # stage, commit, then push to origin/<current-branch>
```
On the default branch the commit is left local and the skill says so.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `00d4621` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678) |
| `8a8a392` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `052d88c` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646) |

<!-- generated:end -->

## References

- Plan: [refactor-commit-agent-auto-push.md](plans/refactor-commit-agent-auto-push.md)
- Related docs: [`humanize-branch-agent-generated-names`](humanize-branch-agent-generated-names.md)
- Changelog: [CHANGELOG v4.23.0](../kit/plugins/git-agent/CHANGELOG.md#v4230--2026-10-08--commit-agent-pushes-without-asking)
