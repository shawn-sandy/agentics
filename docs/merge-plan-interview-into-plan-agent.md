# Merge Plan Interview into Plan Agent

> Folded the `plan-interview` plugin into `plan-agent` v4.0.0, carrying over documenting-plans, markdown-to-html, plan-status, plan-maintenance, deep-grill, and the ExitPlanMode nudge, then deleted the source plugin.

<!-- generated:start -->

**Status:** Shipped 2026-07-17  **Plan:** [merge-plan-interview-into-plan-agent.md](plans/merge-plan-interview-into-plan-agent.md)
**Type:** refactor

## What shipped

- All skills from `plan-interview` moved into `plan-agent`: `documenting-plans`, `markdown-to-html`, `plan-status`, `plan-maintenance`, and `deep-grill`.
- The ExitPlanMode nudge carried over verbatim and kept its plan-mode guard.
- `plan-interview` removed from the marketplace and its source directory deleted (recoverable from git history).
- Shipped as `plan-agent` 4.0.0 (major bump for the removal of a registered plugin).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/plan-agent/skills/documenting-plans/` | Moved from plan-interview | Created |
| `kit/plugins/plan-agent/skills/markdown-to-html/` | Moved from plan-interview | Created |
| `kit/plugins/plan-agent/skills/plan-status/` | Moved from plan-interview | Created |
| `kit/plugins/plan-agent/skills/plan-maintenance/` | Moved from plan-interview | Created |
| `kit/plugins/plan-agent/skills/deep-grill/` | Moved from plan-interview | Created |
| `kit/plugins/plan-agent/CHANGELOG.md` | v4.0.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent major bump, plan-interview removed | Modified |
| `kit/plugins/plan-interview/` | Source deleted | Missing |

## How it works

`plan-interview` had grown to cover the full lifecycle of a plan — not just the interview phase but documentation, rendering, status, and maintenance. That made it a near-complete duplicate of `plan-agent` from a user perspective: both plugins appeared in the marketplace, both needed to be installed, and their skills overlapped in confusing ways.

The merge made `plan-agent` the single destination for all plan lifecycle work. Each skill was copied without behavioural changes — the merge was purely structural. The ExitPlanMode nudge, a one-line guard present in every mutating skill, was confirmed identical in both plugins and carried over verbatim.

The major version bump (3.x → 4.0.0) reflects the marketplace rule: removing or renaming a component earns a MAJOR bump. Users who had `plan-interview` installed needed to switch to `plan-agent` and remove the old plugin.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [merge-plan-interview-into-plan-agent.md](plans/merge-plan-interview-into-plan-agent.md)
