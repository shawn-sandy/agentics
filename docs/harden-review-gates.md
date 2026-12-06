# Harden Review Gates

> Close four gaps in the marketplace review gates so they catch the defect classes that actually escape, and so CI and checkout state are never silently assumed.

<!-- generated:start -->

**Status:** Shipped 2026-08-21 **Plan:** [harden-review-gates](plans/harden-review-gates.md)
**Type:** feature

## What shipped

- Added five report-identified defect classes (pagination tie-breakers, unvalidated `parseInt`, stale derived state, timezone-dependent dates, scripts that do not abort) to the adversarial review checklist in both live copies
- Mirrored the same five defect classes into the code-review plugin's review checklist under "Potential Bugs"
- Added a billing-block / dispatch check to `git-agent/skills/merge/SKILL.md` Step 2: when no CI job dispatched or every job produced no log, report the block rather than marking checks green
- Added a stale-checkout guard to `plan-agent:build`'s pre-flight in `resolve-plan.md`, beside the existing dirty-tree guard, without pushing the core past the progressive-disclosure word ceiling
- Synced the bundled `review-bot-loops.md` rule in `team-defaults` to the maintainer's current version, adding the Hard default, the full Triage section, and the replies-are-for-humans rule
- Bumped `git-agent`, `code-review`, `plan-agent`, and `team-defaults` versions with CHANGELOG entries
- Added `tests/review-gates.test.mjs` asserting all five changes against the real shipped files

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | Adversarial review checklist (checks g–k added) | Modified |
| `kit/plugins/git-agent/skills/ship/references/self-review.md` | Mirror of adversarial review checklist | Modified |
| `kit/plugins/git-agent/skills/merge/SKILL.md` | Dispatch check added to Step 2 | Modified |
| `kit/plugins/plan-agent/skills/build/references/resolve-plan.md` | Stale-checkout guard added | Modified |
| `tests/review-gates.test.mjs` | Objective-verification test | Missing |

## How it works

The 2026-08-21 usage report provided evidence that review sessions were failing for predictable, repeatable reasons. Rather than adding general guidance, this change added targeted guards at exactly the points where defects were escaping.

The adversarial pre-PR review in `git-agent` already ran six checks. The five new defect classes — pagination tie-breakers, unvalidated `parseInt`, stale derived state, timezone-dependent dates, and scripts lacking `set -e` — were added as explicit items in the checklist. Both copies of the checklist (`pr-agent/SKILL.md` Step 4.7 and `ship/references/self-review.md`) were updated and a test asserts they remain byte-identical to each other, preventing future drift.

The billing-block detection gap was closed in the `merge` skill. Previously, `merge` checked each job's pass/fail status but never asked whether any jobs had dispatched at all. A quota-blocked run fails all jobs with no log output in seconds. The new rule makes the empty-log condition load-bearing: when `gh run view --json jobs` shows all jobs failed with no `--log-failed` output, the run is classified as an external blocker rather than a code defect.

The stale-checkout guard landed in `resolve-plan.md` rather than in `build/SKILL.md` itself because `build/SKILL.md` was already at the 600-word progressive-disclosure ceiling enforced by `tests/plugins/test-progressive-disclosure.sh`. The core delegates Steps 0–1 to `resolve-plan.md`, so the guard is read at the right moment with zero core cost.

The bundled `review-bot-loops.md` in `team-defaults` had drifted from the maintainer's own copy. The sync added the Hard default, the Triage section (including the "drop findings already fixed" rule), and the replies-are-for-humans rule — exactly the guidance the usage report identified as already-applied but not yet distributed.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [harden-review-gates](plans/harden-review-gates.md)
