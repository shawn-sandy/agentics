# Add Pre-PR Adversarial Review

> Every git-agent flow that opens a PR runs a single-pass adversarial review of `git diff <base>...HEAD` before `gh pr create`.

<!-- generated:start -->

**Status:** Shipped 2026-08-19 **Plan:** [add-pre-pr-adversarial-review.md](plans/add-pre-pr-adversarial-review.md)
**Type:** feature

## What shipped

- `pr-agent` gained a Step 4.7 "Adversarial Pre-PR Review" that spawns a fresh-context review subagent (`code-review:agent-code-reviewer` when available, otherwise `general-purpose`). Confirmed findings become a `fix:` commit plus re-push (post-push, so never an amend); unconfirmed findings go into the PR body's `## Review Notes`. `Agent` was added to its `allowed-tools`. (The author of a diff is the worst-placed reviewer of it, so the review runs in a context with no memory of the implementation.)
- The `ship` skill's Step 4.5 was upgraded from a four-check inline list to the subagent dispatch and a six-point checklist, in `references/self-review.md`, keeping the amend-before-push procedure and the `--no-review` opt-out.
- `ship-autonomous` opens its PR through `pr-agent`, so it inherits Step 4.7 and names the review rather than duplicating it.
- The background agents `agent-pr` and `agent-ship` got an inline, report-only cold re-read with the same checklist; findings go in `## Review Notes` and the final report, and a proven secret stops the flow and is never named in a PR body.
- Single pass everywhere; no flow loops the review. Other flows (commit-agent, branch-agent, merge, post-merge-cleanup, agent-commit, agent-merge, agent-ship-ci) were left untouched.
- git-agent was bumped to 4.19.3 with a CHANGELOG entry.

> See [CHANGELOG v4.19.3](../kit/plugins/git-agent/CHANGELOG.md) (heading "v4.19.3 — 2026-08-19 — adversarial pre-PR review in every PR-opening flow") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | Skill instructions (Step 4.7, `Agent` tool) | Modified |
| `kit/plugins/git-agent/skills/ship/SKILL.md` | Skill instructions for `ship` | Relocated to `kit/plugins/git-agent/skills/ship-pr/SKILL.md` (rename in commit `00d46215`) |
| `kit/plugins/git-agent/skills/ship/references/self-review.md` | Six-point checklist and dispatch | Relocated to `kit/plugins/git-agent/skills/ship-pr/references/self-review.md` |
| `kit/plugins/git-agent/skills/ship-autonomous/SKILL.md` | Skill instructions (names Step 4.7 review) | Modified |
| `kit/plugins/git-agent/agents/agent-pr.md` | Background agent (Step 4.7, inline report-only) | Modified |
| `kit/plugins/git-agent/agents/agent-ship.md` | Background agent (Step 4.5 adversarial self-review) | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Release notes (v4.19.3) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (4.19.2 → 4.19.3; value has since moved on) | Modified |
| `docs/plans/add-pre-pr-adversarial-review.md` | The plan file itself | Created |

## How it works

In `kit/plugins/git-agent/skills/pr-agent/SKILL.md`, Step 4.7 sits after Step 4.5 and before PR creation. It dispatches the reviewer against `git diff <base>...HEAD`. A later `## Review Notes` section in the PR body is written only when Step 4.7 left unconfirmed findings.

`ship-autonomous` does not repeat the review: its Step 4 invokes `git-agent:pr-agent` and notes that Step 4.7 runs the review. The plan gave the reason: the core skill was already at the split test's 600-word ceiling, and one review per PR is the point.

The interactive `ship` skill (now `ship-pr`) keeps the checklist in `references/self-review.md`, which `ship-pr/SKILL.md` references for "six adversarial checks, and the amend procedure". Because `ship` commits before pushing, its fixes use the amend-before-push procedure.

The background agents cannot dispatch subagents, so `agents/agent-pr.md` (Step 4.7, inline, report-only) and `agents/agent-ship.md` (Step 4.5) do the same checklist as a cold re-read, with no Agent tool and edits denied.

Later fixes have touched this review path, including a stall fix (`eab35454`, 4.20.2) and the `ship` to `ship-pr` rename (`00d46215`, 5.0.0); those are not part of this plan.

## How to use it

No new command; the review runs automatically inside existing flows (`/git-agent:pr-agent`, `ship-pr`, `ship-autonomous`, and the `agent-pr` and `agent-ship` agents). The `ship-pr` flow keeps its `--no-review` opt-out.

## Commit history

The plan's window (2026-08-19 to 2026-08-19) returned no commits because the repository's history begins on 2026-08-30. The rows below are the most recent commits touching the plan and the touched flows (10 in total); none is the original implementing commit.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `00d46215` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678) |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `052d88c2` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646) |
| `3056b570` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `5e1b3c2a` | 2026-09-26 | feat(git-agent): sync with the base branch before pushing (4.22.0) (#639) |
| `9277c9f4` | 2026-09-18 | feat(git-agent): commit and ship paths handle lint-gate blocks (4.21.0) (#635) |
| `56a2ea36` | 2026-09-11 | fix(git-agent): close a completed plan's ticket when its PR merges (#630) |
| `eab35454` | 2026-09-03 | fix(git-agent,code-review): stop the pre-PR reviewer from stalling the ship (4.20.2, 3.3.6) (#619) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-pre-pr-adversarial-review.md](plans/add-pre-pr-adversarial-review.md)
- Related docs: none found
- Changelog: [git-agent CHANGELOG v4.19.3](../kit/plugins/git-agent/CHANGELOG.md)
