# Harden Review Gates

> Extended the adversarial review pipeline with new defect classes, a CI billing-block dispatch check, and a stale-checkout guard across git-agent, code-review, plan-agent, and team-defaults.

<!-- generated:start -->

**Status:** Shipped 2026-08-21  **Plan:** [harden-review-gates.md](plans/harden-review-gates.md)
**Type:** feature

## What shipped

- Added new defect classes to the adversarial review pass in `code-review`, catching categories previously outside the rubric.
- Introduced a dispatch check that detects CI billing blocks before treating a failed run as a real defect — preventing false negatives from quota-blocked CI.
- Added a stale-checkout guard so review never runs against an outdated worktree without warning.
- Synced the `team-defaults` review-bot-loops rule to match the updated review behaviour.
- Bumped `git-agent`, `code-review`, `plan-agent`, and `team-defaults` with matching CHANGELOG entries.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/code-review/` | Review rubric and adversarial pass | Modified |
| `kit/plugins/git-agent/` | Stale-checkout guard and dispatch check | Modified |
| `kit/plugins/plan-agent/` | Review pipeline integration | Modified |
| `kit/plugins/team-defaults/` | Review-bot-loops rule | Modified |
| `.claude-plugin/marketplace.json` | Version bumps for all four plugins | Modified |

## How it works

The adversarial review pass in `code-review` previously checked a fixed set of defect classes. This plan extended that set, requiring reviewers to cover additional categories before a review can be submitted. The new classes were chosen by auditing cases that had slipped through on prior PRs.

The billing-block dispatch check addresses a known failure mode in this repo (documented in CLAUDE.md): GitHub Actions billing blocks cause every job to fail in seconds with no test output. The check inspects CI failure metadata and, when it matches the quota-block signature, records it as `SKIP (billing blocked)` rather than a test failure — preventing the adversarial reviewer from treating quota exhaustion as evidence of a defect.

The stale-checkout guard fires before the review runs. It compares the working-tree HEAD against the target branch tip; if they diverge beyond a threshold it warns and optionally re-fetches. This catches the case where a long-running session reviews a commit that has since been superseded.

The `team-defaults` rule update synced the review-bot-loops guidance to reflect the updated review behaviour, ensuring that bots following the defaults rule get consistent instructions.

All four plugins received minor version bumps with CHANGELOG entries, following the marketplace versioning table: a new skill or behaviour change earns a MINOR bump.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [harden-review-gates.md](plans/harden-review-gates.md)
- Related: [harden-ship-preflight.md](harden-ship-preflight.md)
