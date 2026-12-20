# Add Pre-PR Adversarial Review

> Every git-agent flow that opens a PR now runs a single-pass adversarial review of the branch diff before `gh pr create`, using one shared six-point checklist.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-pre-pr-adversarial-review.md](plans/add-pre-pr-adversarial-review.md) **Type:** feature

## What shipped

- Added Step 4.7 "Adversarial Pre-PR Review" to `skills/pr-agent/SKILL.md` (fresh-context subagent; confirmed findings become a `fix:` commit, unconfirmed ones go to `## Review Notes`).
- Upgraded the `ship` skill's self-review (Step 4.5 and `references/self-review.md`) to subagent dispatch plus the six-point checklist.
- Made `ship-autonomous` inherit the review by invoking `pr-agent`.
- Added an inline, report-only variant to `agents/agent-pr.md` and `agents/agent-ship.md`.
- Housekeeping: git-agent 4.19.2 → 4.19.3, CHANGELOG v4.19.3.

> See [CHANGELOG git-agent v4.19.3](../kit/plugins/git-agent/CHANGELOG.md#v4193--2026-08-19--adversarial-pre-pr-review-in-every-pr-opening-flow) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | Skill instructions — new Step 4.7 review | Modified |
| `kit/plugins/git-agent/skills/ship/SKILL.md` | Skill instructions — Step 4.5 self-review upgrade (now `kit/plugins/git-agent/skills/ship-pr/SKILL.md`) | Relocated |
| `kit/plugins/git-agent/skills/ship/references/self-review.md` | Six-point checklist reference (now `kit/plugins/git-agent/skills/ship-pr/references/self-review.md`) | Relocated |
| `kit/plugins/git-agent/skills/ship-autonomous/SKILL.md` | Names the inherited review in Step 4 | Modified |
| `kit/plugins/git-agent/agents/agent-pr.md` | Inline report-only review variant | Modified |
| `kit/plugins/git-agent/agents/agent-ship.md` | Inline report-only review variant (Step 4.5) | Modified |

## How it works

`kit/plugins/git-agent/skills/pr-agent/SKILL.md` has "Step 4.7: Adversarial Pre-PR Review" and a `## Review Notes` PR-body section emitted only when that step has findings. `skills/ship-autonomous/SKILL.md` names the review at its PR step rather than duplicating it. `agents/agent-pr.md` has "Step 4.7: Adversarial Pre-PR Review (inline, report-only)".

**Divergences:** the `ship` skill was renamed to `ship-pr` in git-agent 5.0.0 (commit `00d4621`), so the planned `skills/ship/SKILL.md` and `skills/ship/references/self-review.md` now live at `skills/ship-pr/` (the `self-review.md` reference exists there). `agents/agent-ship.md` carries the inline report-only review as "Step 4.5: Adversarial Self-Review Before Push" (no opt-out, single pass, no Agent tool) with `## Review Notes` in the PR body, rather than as a Step 4.7; its Step 4.7 is now "Sync With Base" (a later 4.22.0 change).

## Commit history

Commits touching the plan file and the shipped source paths (shared files such as `marketplace.json`, READMEs and CHANGELOGs excluded because every release touches them).

| SHA | Date | Subject |
| --- | ---- | ------- |
| `00d4621` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678) |
| `8a8a392` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `3056b57` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `5e1b3c2` | 2026-09-26 | feat(git-agent): sync with the base branch before pushing (4.22.0) (#639) |
| `9277c9f` | 2026-09-18 | feat(git-agent): commit and ship paths handle lint-gate blocks (4.21.0) (#635) |
| `56a2ea3` | 2026-09-11 | fix(git-agent): close a completed plan's ticket when its PR merges (#630) |
| `eab3545` | 2026-09-03 | fix(git-agent,code-review): stop the pre-PR reviewer from stalling the ship (4.20.2, 3.3.6) (#619) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-pre-pr-adversarial-review.md](plans/add-pre-pr-adversarial-review.md)
- Related docs: None found.
- Changelog: [CHANGELOG git-agent v4.19.3](../kit/plugins/git-agent/CHANGELOG.md#v4193--2026-08-19--adversarial-pre-pr-review-in-every-pr-opening-flow)
