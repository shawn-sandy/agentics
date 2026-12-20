# Merge plan-interview into plan-agent

> Fold the `plan-interview` plugin into `plan-agent` (bumped to v4.0.0), carrying over only the capabilities plan-agent lacks, then de-register and delete `plan-interview`.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [merge-plan-interview-into-plan-agent.md](plans/merge-plan-interview-into-plan-agent.md)
**Type:** refactor

## What shipped

- Carried over the documenting, markdown-to-html, plan-status, plan-maintenance and deep-grill capabilities into `plan-agent` (skills `documenting-plans`, `markdown-to-html`, `plan-status`, `deep-grill`; commands `documenting-plans`, `plan-maintenance`, `markdown-to-html`, `plan-status`, `deep-grill`).
- Rewrote `plan-interview:` namespace references to `plan-agent:`; folded `update-plan-status` bulk mode into `plan-status` (directory / `--all` argument).
- Merged the `ExitPlanMode` nudge into `kit/plugins/plan-agent/hooks.json`, reworded to point at plan-agent's built-in Step 5b interview.
- De-registered `plan-interview` (it now sits under `removed` in `.claude-plugin/marketplace.json`, version 3.0.0, removed 2026-07-17) and deleted `kit/plugins/plan-interview/`.
- Updated the removed-plugins record, `enabledPlugins`, plugin tables, README/CHANGELOG (with a migration map) and the three test references.


> See [CHANGELOG v4.0.0](../kit/plugins/plan-agent/CHANGELOG.md#400--merge-plan-interview-into-plan-agent-2026-07-17) for the authoritative feature list and migration map.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/plan-agent/` | Destination plugin for carried-over components | Modified |
| `kit/plugins/plan-interview/` | Source plugin, removed after porting | Missing (deleted by design) |
| `.claude-plugin/marketplace.json` | De-register plan-interview; plan-agent bump | Modified |
| `.claude/rules/marketplace.md` | Removed Plugins row (the table now also lives in `.claude/rules/removed-plugins.md`) | Modified |
| `.claude/settings.json` | enabledPlugins entry dropped | Modified |
| `CLAUDE.md` | Plugin table | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin README | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 4.0.0 entry with migration map | Modified |
| `tests/publish/smoke-clean-dist.sh` | Dist roster | Modified |
| `tests/publish/test-dist-transforms.mjs` | Dist transform tests | Modified |
| `tests/plugins/test-save-pdf.sh` | Origin comment | Modified |

## How it works

**Port.** `kit/plugins/plan-agent/` now contains `skills/documenting-plans`, `skills/markdown-to-html`, `skills/plan-status`, `skills/deep-grill` and `commands/{documenting-plans,plan-maintenance,markdown-to-html,plan-status,deep-grill}.md`; the plan's step 3 deleted the standalone `update-plan-status` command after merging its bulk mode, which matches the current `plan-status` argument hint (`[plan-file-path | directory] [--all] [--force]`).

**Hook.** `kit/plugins/plan-agent/hooks.json` has a hook entry with `"matcher": "ExitPlanMode"` whose message says to run "the plan-agent built-in Step 5b interview (or the review-plan team)".

**Registration.** `.claude-plugin/marketplace.json` no longer lists `plan-interview` as an installable plugin; its `removed` array records `removedDate` 2026-07-17 and the merge reason. `kit/plugins/plan-interview/` does not exist (Missing, as intended).

**Docs and tests.** The 4.0.0 changelog heading is "Merge `plan-interview` into `plan-agent` (2026-07-17)". The always-loaded `.claude/rules/removed-plugins.md` now carries the removal row that the plan placed in `.claude/rules/marketplace.md` — a divergence from the plan's location.
## How to use it

Absorbed skills are invoked under the plan-agent namespace, e.g. `/plan-agent:plan-status [plan-file-path | directory] [--all] [--force]` and `/plan-agent:documenting-plans [plan-file-path]`. Old `plan-interview:` names no longer resolve.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [merge-plan-interview-into-plan-agent.md](plans/merge-plan-interview-into-plan-agent.md)
- Related docs: [`refactor-build-proposal-to-emit-prompt`](refactor-build-proposal-to-emit-prompt.md)
- Changelog: [CHANGELOG v4.0.0](../kit/plugins/plan-agent/CHANGELOG.md#400--merge-plan-interview-into-plan-agent-2026-07-17)
