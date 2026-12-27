# Harden Review Gates

> Close four gaps so the marketplace's review gates catch the defect classes that actually escape, and CI and checkout state are never silently assumed.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [harden-review-gates.md](plans/harden-review-gates.md)
**Type:** feature

> The shipped date is the last commit touching the plan file in this checkout's (truncated) git history. The plan is dated 2026-08-21, and the CHANGELOG entries are dated 2026-08-21 to 2026-08-23.

## What shipped

- The adversarial pre-PR review checklist gained checks (g)-(k), covering pagination tie-breakers, unvalidated `parseInt`, stale derived state, timezone-dependent dates and scripts that do not abort. They went into both copies of the prompt, which a test keeps identical.
- The same five classes were mirrored into the `code-review` checklist, under its "Potential Bugs" section.
- `merge` gained a "CI never dispatched" rule so it never reports green when no job ran.
- `plan-agent:build` gained a stale-checkout guard in its pre-flight (placed in `references/resolve-plan.md` because the core `SKILL.md` was at its word ceiling).
- The bundled `review-bot-loops.md` in `team-defaults` was synced to the maintainer's current copy.
- `tests/review-gates.test.mjs` asserts these against the shipped files.
- Four plugins were version-bumped (git-agent, code-review, plan-agent, team-defaults).

> See [git-agent v4.19.4](../kit/plugins/git-agent/CHANGELOG.md), [code-review v3.3.5](../kit/plugins/code-review/CHANGELOG.md) and
> [plan-agent 9.6.1](../kit/plugins/plan-agent/CHANGELOG.md) (entries dated 2026-08-21 to 2026-08-23) for the
> authoritative feature lists.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | Adversarial review prompt (Step 4.7) | Modified |
| `kit/plugins/git-agent/skills/ship/references/self-review.md` | Second prompt copy | Relocated to `kit/plugins/git-agent/skills/ship-pr/references/self-review.md` (the `ship` skill was renamed `ship-pr`, commit `00d46215`) |
| `kit/plugins/code-review/skills/code-review-agent/references/review-checklist.md` | Reviewer checklist | Modified |
| `kit/plugins/git-agent/skills/merge/SKILL.md` | CI never-dispatched rule (section "When CI never dispatched") | Modified |
| `kit/plugins/plan-agent/skills/build/references/resolve-plan.md` | Stale-checkout guard | Modified |
| `kit/plugins/team-defaults/skills/sync-rules/rules/review-bot-loops.md` | Bundled review-bot rule | Missing — the `team-defaults` plugin was removed 2026-08-23 and its source deleted; recoverable from git history |
| `tests/review-gates.test.mjs` | Objective-verification test | Created |
| `.claude-plugin/marketplace.json` and per-plugin CHANGELOGs | Version bumps and entries | Modified |

## How it works

The plan was driven by a usage-insights report. A grep for the five defect terms across `git-agent/` and `code-review/` returned no hits before the change. The five checks were added to the `pr-agent` Step 4.7 prompt and its `ship` counterpart (now `ship-pr`), and mirrored in the `code-review` checklist for `agent-code-reviewer`. `tests/review-gates.test.mjs` asserts the two prompts stay identical.

In `merge/SKILL.md`, a section treats CI as never dispatched only when the run list is empty or the jobs produced no log. A later git-agent change refined it so a zero-byte `--log-failed` is not reported as a billing block.

The `build` guard sits in the Step 1 pre-flight of `references/resolve-plan.md` (the plan notes `build/SKILL.md` was 596 of 600 words), noting that in a worktree a fetch alone is not the freshness signal.

The `team-defaults` sync could not be re-verified: the plugin has since been removed from the marketplace (see `.claude/rules/removed-plugins.md`).

## Commit history

Only commits visible in this checkout (history appears truncated):

| SHA | Date | Subject |
| --- | ---- | ------- |
| `00d46215` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678) |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [harden-review-gates.md](plans/harden-review-gates.md)
- Related docs: none found
- Changelog: [git-agent](../kit/plugins/git-agent/CHANGELOG.md), [code-review](../kit/plugins/code-review/CHANGELOG.md), [plan-agent](../kit/plugins/plan-agent/CHANGELOG.md)
