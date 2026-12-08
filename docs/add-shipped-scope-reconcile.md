# Reconcile a plan against what actually shipped

> Add a reconcile step to `finalize-plan` that compares a plan against its actual commits and records unplanned work and changed approaches in the spec, so a published plan artifact describes what was built rather than only what was imagined.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-shipped-scope-reconcile.md](plans/add-shipped-scope-reconcile.md)
**Type:** feature

## What shipped

- Added `### 3d — Reconcile against what shipped` to `finalize-plan/references/evidence-analysis.md`
- Added `5c2` and `5d2` write steps to `references/write-completions.md` and scoped 5d's removal rule to prevent it discarding reconcile output
- Named Step 3d and 5c2/5d2 in `finalize-plan/SKILL.md` so the model reaches the reference steps
- Added `test-plan-reconcile.sh` with 11 checks verifying every reconcile bucket
- Bumped plan-agent to 9.11.0 and updated the README and CHANGELOG

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/finalize-plan/references/evidence-analysis.md` | Step 3d: commit range and bucketing table | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | 5c2, 5d2, and scoped 5d removal | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Names 3d and 5c2/5d2 so the model reaches them | Modified |
| `kit/plugins/plan-agent/README.md` | User-facing description | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.11.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 9.10.1 → 9.11.0 | Modified |
| `tests/plugins/test-plan-reconcile.sh` | Objective test: 11 checks | Created |

## How it works

Before this change, `finalize-plan` only answered whether each planned thing was built. A plan whose implementation grew new files, new flags, or a different approach was marked completed while its published claude.ai page still described the original scope. The under-reporting was silent and public.

The new Step 3d runs after the existing evidence steps (3a–3c) and before the user-facing Step 4 confirmation. It derives the shipped commit range from `git log --follow` on the spec file, with an `...HEAD` fallback when the spec commit has not landed yet. It then buckets all commits into four groups: planned and built, planned and skipped, unplanned but built, and built differently than described.

Work from the "unplanned but built" bucket is written into `## Steps` as already-done `Unplanned:` entries via the new `5c2` write step. In phased specs these entries land under a trailing `### Phase: Unplanned` heading so the phase gate does not count them as unfinished work. Work from the "built differently" bucket is written to `## Decisions` via `5d2`, never to the red-dotted `## Completion Report` section which signals defects.

The existing 5d removal rule was scoped to prevent it from discarding reconcile output on a fully-verified plan. Without that scope, 5d's "remove the report and add nothing" logic would erase the unplanned work entries on the happy path.

No change to `build-plan-html.mjs`, `plan-spec.mjs`, or `plan-shell.mjs` was required because all four output buckets route into sections the renderer already handles.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `3263bbc` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |

<!-- generated:end -->

## References

- Plan: [add-shipped-scope-reconcile.md](plans/add-shipped-scope-reconcile.md)
