# Reconcile a plan against what actually shipped

> Adds a reconcile step to `finalize-plan` that compares a plan against shipped commits and records unplanned work and changed approaches in the plan spec.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-shipped-scope-reconcile.md](plans/add-shipped-scope-reconcile.md)
**Type:** feature

## What shipped

- Added `### 3d — Reconcile against what shipped` to `finalize-plan/references/evidence-analysis.md`, between 3c and Step 4, so the reconcile runs as part of evidence collection rather than as a separate skill.
- Implemented a commit-range derivation using the plan's own git history with an `...HEAD` fallback when the spec commit has not landed yet.
- Added two output buckets: work shipped but never mentioned in the plan is written as `[x]` steps under a `### Phase: Unplanned` heading, and work built differently is written to `## Decisions` rather than the red-dotted `## Completion Report`.
- Added `5c2` and `5d2` to `references/write-completions.md` and scoped 5d's removal rule so it cannot discard reconcile findings on a clean run.
- Named Step 3d, 5c2, and 5d2 in `finalize-plan/SKILL.md` so the core points at the new steps and the model reaches them.
- Added `tests/plugins/test-plan-reconcile.sh` with 11 checks covering the core pointer, range derivation, both buckets, the phase gate, and the scoped removal rule.
- Documented the reconcile in the plugin README and added the 9.11.0 CHANGELOG entry. Bumped plan-agent to 9.11.0 in `.claude-plugin/marketplace.json`.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/plan-agent/skills/finalize-plan/references/evidence-analysis.md` | Evidence step — Step 3d commit range and bucketing | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | Write step — 5c2, 5d2, and scoped 5d removal | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Core — names 3d and 5c2/5d2 | Modified |
| `kit/plugins/plan-agent/README.md` | User-facing description | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.11.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent version bump to 9.11.0 | Modified |
| `tests/plugins/test-plan-reconcile.sh` | Objective test — 11 checks | Created |

## How it works

Before this change, `finalize-plan` only asked one direction: was each planned step built? A plan whose implementation grew scope was marked completed while its published artifact still described the original plan.

Step 3d runs after 3c (which scores existing steps against codebase evidence). It derives a commit range from the plan file's own git history — `git log --follow` from the plan's creation commit to HEAD, falling back to the default-branch range when the spec commit has not yet merged. Within that range, it identifies commits that touch files not mentioned anywhere in the plan and buckets them: entirely new files or capabilities land in the "Unplanned" bucket; changed approaches (a file was planned but built differently, or a step's approach changed) land in the "Changed approach" bucket.

The write steps 5c2 and 5d2 consume those buckets. Unplanned work is written as already-done `[x]` steps under a trailing `### Phase: Unplanned` heading, which the renderer's phase gate never counts as unfinished. Changed approaches are written to `## Decisions`, not `## Completion Report` — the report section renders each entry with a red dot that reads as a defect, and work that shipped successfully is not a defect.

Step 5d's existing removal rule was scoped so it only fires on the report section itself, not on the plan body. Without that scope, a clean run with extra scope would discard the reconcile findings.

The feature required no change to `build-plan-html.mjs`, `plan-spec.mjs`, or `plan-shell.mjs` — it routed into sections the renderer already handles.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `3263bbc` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-shipped-scope-reconcile.md](plans/add-shipped-scope-reconcile.md)
- Changelog: [kit/plugins/plan-agent/CHANGELOG.md](../kit/plugins/plan-agent/CHANGELOG.md) — 9.11.0 entry
