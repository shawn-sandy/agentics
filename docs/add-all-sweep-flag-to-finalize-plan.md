# Add `--all` sweep flag to finalize-plan

> Adds a batch sweep mode to `/plan-agent:finalize-plan` that discovers, scores, and finalizes all done-but-unmarked plans in one pass.

<!-- generated:start -->

**Status:** Shipped 2026-07-02 **Plan:** [add-all-sweep-flag-to-finalize-plan](plans/add-all-sweep-flag-to-finalize-plan.md)
**Type:** feature

## What shipped

- Added `--all` routing clause and a `## Sweep mode (--all)` section to the `finalize-plan` skill
- Implemented sweep discovery using `grep -lE` to find plans tagged `todo` or `in-progress`, excluding `index.html` and `archive/`
- Added non-interactive cheap token-evidence scoring for each candidate (token-less plans score 0%)
- Added batch confirmation via a single `AskUserQuestion` multi-select prompt rather than one prompt per plan
- Bumped `plan-agent` to `2.13.0` in `marketplace.json` with CHANGELOG entry
- Added `tests/plugins/test-finalize-all-flag.sh` pinning the flag contract

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Skill contract — routing clause and sweep section | Modified |
| `kit/plugins/plan-agent/README.md` | User-facing docs — feature table row and usage examples | Modified |
| `.claude-plugin/marketplace.json` | Marketplace version bump to 2.13.0 | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | Smoke test pinning the sweep contract | Created |

## How it works

The existing `finalize-plan` skill resolves a single plan file (or the most recently modified one) and walks through token-evidence checks to mark it complete. The `--all` flag adds a discovery phase before that pipeline: Step 1 now checks whether the invocation string contains `--all` and, if so, branches into sweep mode instead of single-plan mode.

Sweep mode runs `grep -lE` across the plans directory looking for files with a `plan-status` meta tag valued `todo` or `in-progress`, explicitly excluding `index.html` (the gallery page) and the `archive/` subdirectory. This yields a candidate list of plans that have been implemented but never formally marked complete.

Each candidate is scored with the same cheap token-evidence pass that Steps 2 and 3a of the existing pipeline use — checking for key implementation tokens without reading every file. Plans lacking any evidence tokens score 0% rather than triggering an interactive prompt; the expensive per-criterion verification and objective tests remain deferred to the user-selected set.

Confirmation is collapsed to a single two-question `AskUserQuestion` with `multiSelect`: one for which candidate plans to finalize and one for the criteria mode (batch vs. interactive). Only the selected plans proceed through the full finalization pipeline (Steps 3b/3c/5), and delivery is a single `SendUserFile` at the end.

## How to use it

```text
/plan-agent:finalize-plan --all
```

Discovers every non-completed plan in the plans directory, presents scored candidates in a multi-select prompt, and finalizes only the selected plans.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-all-sweep-flag-to-finalize-plan](plans/add-all-sweep-flag-to-finalize-plan.md)
