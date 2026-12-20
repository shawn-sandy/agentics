# Reconcile a plan against what actually shipped

> Add a reconcile step to `finalize-plan` that records work shipped but unplanned, and work built differently, into the plan spec.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-shipped-scope-reconcile.md](plans/add-shipped-scope-reconcile.md)
**Type:** feature

## What shipped

- A new Step 3d in `finalize-plan` that asks the reverse of the existing checks: what got built that the plan never mentions (a plan marked completed otherwise leaves its published artifact describing only the original scope).
- Commit-range derivation from the spec's own git history, falling back to the default-branch range (`...HEAD`) when the spec commit has not landed (git is used instead of `gh`: precise and needs no auth).
- Two buckets: *shipped but unplanned* (written as an already-done `Unplanned:` step, under a trailing `### Phase: Unplanned` in phased specs) and *built differently* (written to `## Decisions`, never the red-dotted `## Completion Report`).
- A scoped 5d removal rule so a fully verified plan keeps its reconcile findings.
- No renderer change: the four buckets route into sections the renderer already handles (a new `## What Shipped` section was rejected because the parser drops unknown headings).
- An 11-check objective test, written first, README documentation, and plan-agent 9.11.0.

> See [CHANGELOG v9.11.0](../kit/plugins/plan-agent/CHANGELOG.md#9110--finalize-plan-reconciles-the-plan-against-what-shipped-2026-08-30) for the authoritative feature list.

## Files changed

| Path                                                                    | Role                                           | Status   |
| ----------------------------------------------------------------------- | ---------------------------------------------- | -------- |
| `kit/plugins/plan-agent/skills/finalize-plan/references/evidence-analysis.md` | Step 3d: commit range and bucketing table | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | 5c2, 5d2, and the scoped 5d removal       | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md`                  | Names 3d and 5c2/5d2 so the model reaches them | Modified |
| `kit/plugins/plan-agent/README.md`                                      | User-facing description                        | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md`                                   | 9.11.0 entry                                   | Modified |
| `.claude-plugin/marketplace.json`                                       | Version 9.10.1 to 9.11.0                       | Modified |
| `tests/plugins/test-plan-reconcile.sh`                                  | Objective test (grep-based rule checks)        | Created  |

## How it works

The test `tests/plugins/test-plan-reconcile.sh` was written first, because the new rules are prose and only a test that greps for each one can hold them in place.

`references/evidence-analysis.md` gains `### 3d — Reconcile against what shipped` between 3c and Step 4, so the user sees the added scope before confirming. It establishes the commit range, diffs changed paths against `## Files` and the step tokens, and sorts the remainder via a table: a changed path no step or `## Files` entry mentions is *shipped but unplanned* (routed to 5c2); a planned path absent while a sibling in the same area shipped is *built differently* (routed to 5d2).

`references/write-completions.md` adds `5c2` (append a done step continuing the numbering, prefixed `Unplanned:`) and `5d2` (add a bullet to `## Decisions`, creating it after `## Context` if absent). Step 5d's removal of a clean `## Completion Report` is now scoped to its own section and never removes the 5c2/5d2 writes. `SKILL.md` names Step 3d and 5c2/5d2 so the references are actually fetched.

## How to use it

The reconcile runs as part of `/plan-agent:finalize-plan`; there is no separate command. Run `bash tests/plugins/test-plan-reconcile.sh` to check the rules are present.

## Commit history

| SHA       | Date       | Subject                                                                    |
| --------- | ---------- | -------------------------------------------------------------------------- |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `3263bbc` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-08-30 to 2026-08-30) returned nothing, so this is the unwindowed history of the plan file and primary shipped files.

<!-- generated:end -->

## References

- Plan: [add-shipped-scope-reconcile.md](plans/add-shipped-scope-reconcile.md)
- Related docs: none found
- Changelog: [plan-agent 9.11.0](../kit/plugins/plan-agent/CHANGELOG.md#9110--finalize-plan-reconciles-the-plan-against-what-shipped-2026-08-30)
