# Harden Review Gates

> A usage report found four gaps in the marketplace's review gates; this plan closes them so escaped defect classes, silent CI blocks, and stale checkouts are caught.

<!-- generated:start -->

**Status:** Shipped 2026-08-21 **Plan:** [harden-review-gates.md](plans/harden-review-gates.md)
**Type:** feature

## What shipped

- Adversarial review checks (g)–(k) added to git-agent's `pr-agent` Step 4.7 and the ship self-review reference: pagination tie-breakers, unvalidated `parseInt`, stale derived state, timezone-dependent dates, scripts that do not abort.
- The same five classes mirrored into the code-review checklist under "Potential Bugs".
- `merge` Step 2 reports a "never dispatched" CI block instead of calling it green.
- A stale-checkout guard in `plan-agent:build`'s pre-flight, placed in `references/resolve-plan.md` because the core `SKILL.md` was at its word ceiling.
- Plan step 5 (syncing `team-defaults`' `review-bot-loops.md`) targeted a plugin that was later retired; see Files.
- Version bumps with changelog entries: git-agent 4.19.4 and code-review 3.3.5 are confirmed in their changelogs.

> See [git-agent CHANGELOG v4.19.4](../kit/plugins/git-agent/CHANGELOG.md) and [code-review CHANGELOG v3.3.5](../kit/plugins/code-review/CHANGELOG.md) for the authoritative feature lists.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | Step 4.7 adversarial checklist | Modified |
| `kit/plugins/git-agent/skills/ship/references/self-review.md` | Self-review prompt | Relocated (now `kit/plugins/git-agent/skills/ship-pr/references/self-review.md`; `ship` renamed `ship-pr` in 5.0.0) |
| `kit/plugins/code-review/skills/code-review-agent/references/review-checklist.md` | Review checklist | Modified |
| `kit/plugins/git-agent/skills/merge/SKILL.md` | CI dispatch check | Modified |
| `kit/plugins/plan-agent/skills/build/references/resolve-plan.md` | Stale-checkout guard | Modified |
| `kit/plugins/team-defaults/skills/sync-rules/rules/review-bot-loops.md` | Bundled rule copy | Missing (plugin `team-defaults` retired 2026-08-23) |
| `.claude-plugin/marketplace.json` | Version bumps | Modified |

## How it works

The adversarial prompt block exists in two live copies (`pr-agent` and the ship self-review) that the plan required to stay byte-identical; the code-review checklist names the same defects for the `agent-code-reviewer` subagent that Step 4.7 dispatches to. In `merge`, a section "When CI never dispatched" treats an empty run list, or jobs with no logs, as a block. The stale-checkout guard stops and asks rather than building on an outdated checkout, and sits ahead of plans-directory resolution.

Billing-block detection already existed in `ship-autonomous/references/ci-autofix.md`; the plan moves the same question into `merge`.

## How to use it

No new commands; the gates run inside existing skills (`/git-agent:pr-agent`, `/git-agent:merge`, `/plan-agent:build`).

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `00d4621` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678) |
| `8a8a392` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `5e1b3c2` | 2026-09-26 | feat(git-agent): sync with the base branch before pushing (4.22.0) (#639) |
| `56a2ea3` | 2026-09-11 | fix(git-agent): close a completed plan's ticket when its PR merges (#630) |
| `eab3545` | 2026-09-03 | fix(git-agent,code-review): stop the pre-PR reviewer from stalling the ship (4.20.2, 3.3.6) (#619) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [harden-review-gates.md](plans/harden-review-gates.md)
- Related docs: [harden-ship-preflight.md](harden-ship-preflight.md)
- Changelog: [git-agent](../kit/plugins/git-agent/CHANGELOG.md), [code-review](../kit/plugins/code-review/CHANGELOG.md), [plan-agent](../kit/plugins/plan-agent/CHANGELOG.md)
