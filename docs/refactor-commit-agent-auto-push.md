# Refactor commit-agent to push without asking

> `commit-agent` Step 6 asked "Push / Don't push" via `AskUserQuestion` after every direct-invocation commit (added in git-agent 4.10.0).

<!-- generated:start -->

**Status:** Shipped 2026-10-08 **Plan:** [refactor-commit-agent-auto-push.md](plans/refactor-commit-agent-auto-push.md)
**Type:** refactor

## What shipped

- A direct `commit-agent` run now commits and pushes with no prompt (_Why:_ the developer wanted the push to be automatic).
- The push always names the branch (`git push -u origin <current-branch>`), so a branch cut from `origin/main` pushes to its own name rather than following an upstream that points at the base.
- On the default branch the commit stays local and the skill says so. The default is read live, not from the cached `origin/HEAD`.
- A failed push is reported with no retry, force, or reconciliation.
- Every skill that calls `commit-agent` as a sub-step is marked as delegating, so it still stops before the push (_Why:_ otherwise `tdd-loop` would push its failing-test commit).
- A regression test, docs updates, CHANGELOG entries, and the git-agent 4.23.0 release.

> See [CHANGELOG v4.23.0](../kit/plugins/git-agent/CHANGELOG.md#v4230--2026-10-08--commit-agent-pushes-without-asking) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/commit-agent/SKILL.md` | Skill instructions, new Step 5: Push | Modified |
| `tests/plugins/test-commit-agent-auto-push.sh` | Regression test for the push step and caller marking | Created |
| `kit/plugins/code-testing-agent/skills/tdd-loop/SKILL.md` | Caller marked as delegating | Modified |
| `kit/plugins/code-testing-agent/skills/tdd-fix/SKILL.md` | Caller marked as delegating | Modified |
| `kit/plugins/code-testing-agent/skills/tdd-fix/references/handoff.md` | Handoff reference | Modified |
| `kit/plugins/git-agent/skills/ship-autonomous/references/pr-events.md` | Described the removed prompt | Modified |
| `kit/plugins/git-agent/README.md`, `docs/guides/how-to/git-agent.md` | Docs | Modified |
| `kit/plugins/git-agent/CHANGELOG.md`, `.claude-plugin/marketplace.json` | Release notes, version | Modified |

I did not check the `agent-commit` README or the `code-testing-agent` 3.6.1 bump file by file.

## How it works

Steps 5 and 6 of `commit-agent/SKILL.md` collapsed into a single `## Step 5: Push`, which opens "Do not ask — push as soon as the commit lands". It stops with the commit left local when the current branch is the default branch. Otherwise it runs `git push -u origin <current-branch>`. The plan names `git ls-remote --symref origin HEAD`, plus `main` and `master`, as the live default-branch read. The sentence I saw is truncated, so I did not confirm every detail of the guard.

The skill's frontmatter description now says it "pushes", and the file explains that a delegating caller owns the push (`ship-autonomous` delegates to `pr-agent` and pushes directly in its Step 6d). The `tdd-loop` call sites (Steps 3 and 6) now read "Invoke the `commit-agent` skill as a delegated sub-step, so it commits and does not push".

`tests/plugins/test-commit-agent-auto-push.sh` was written first and, per the plan, checked against seven mutants. It asserts the push follows the commit, that there is no `AskUserQuestion` and no bare `git push`, that the default-branch guard comes before the push, and that every `Invoke ... commit-agent` line in any plugin says it is delegating.

## How to use it

```
/git-agent:commit-agent
```

The skill is `disable-model-invocation: true`. Run directly, it commits and pushes. Delegated from another skill, it commits only.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `052d88c2` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646) |
| `9277c9f4` | 2026-09-18 | feat(git-agent): commit and ship paths handle lint-gate blocks (4.21.0) (#635) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [refactor-commit-agent-auto-push.md](plans/refactor-commit-agent-auto-push.md)
- Related docs: [docs/guides/how-to/git-agent.md](guides/how-to/git-agent.md)
- Changelog: [git-agent v4.23.0](../kit/plugins/git-agent/CHANGELOG.md#v4230--2026-10-08--commit-agent-pushes-without-asking)
