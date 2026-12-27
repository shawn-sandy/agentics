# Reconcile a plan against what actually shipped

> Add a reconcile step to `finalize-plan` that compares a plan against the commits that shipped it and records unplanned and differently-built work.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-shipped-scope-reconcile.md](plans/add-shipped-scope-reconcile.md)
**Type:** feature

## What shipped

- Step 3d in `finalize-plan`, "Reconcile against what shipped". It derives the shipped commit range from the spec's own git history, with a fallback to the default-branch range when the spec commit has not landed yet. It sorts changed paths into two new buckets, *shipped but unplanned* and *built differently* (placed ahead of the Step 4 confirmation so the user sees added scope before confirming).
- Step 5c2 writes unplanned work into `## Steps` as an already-done `Unplanned:` step. In a phased spec it goes under a trailing `### Phase: Unplanned`, so the phase gate does not count it as unfinished.
- Step 5d2 writes a changed approach to `## Decisions`. It does not use `## Completion Report`, whose entries render with a red dot and would read as defects.
- Step 5d's removal rule is scoped so a fully verified plan cannot discard the reconcile output.
- Reconcile extends `finalize-plan` rather than becoming a separate skill (it already resolves, scores, writes, re-renders and republishes), and needs no renderer change.
- A test, `tests/plugins/test-plan-reconcile.sh`, written first so it initially failed. README and CHANGELOG updates and a plan-agent bump to 9.11.0.

> See [CHANGELOG 9.11.0](../kit/plugins/plan-agent/CHANGELOG.md) (2026-08-30) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/finalize-plan/references/evidence-analysis.md` | Step 3d, commit range and bucketing table | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | 5c2, 5d2 and the scoped 5d removal | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Names Step 3d and 5c2/5d2 so the model reaches them | Modified |
| `kit/plugins/plan-agent/README.md` | User-facing description of the reconcile | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.11.0 entry | Modified |
| `.claude-plugin/marketplace.json` | Version 9.10.1 to 9.11.0 | Modified |
| `tests/plugins/test-plan-reconcile.sh` | Objective test for the reconcile rules | Created |

All paths exist where planned. Later commits (for example `43d18eec`, which removed model pins from skills) also touched the finalize-plan files, so their current text may differ from the 9.11.0 state.

## How it works

The plan's premise is that `finalize-plan` only asked whether each planned thing was built. Step 3d in `references/evidence-analysis.md` asks the reverse. It diffs the changed paths from the spec's commits against the `## Files` entries and step tokens. A changed path no step or `## Files` entry mentions is "shipped but unplanned". A planned path that is absent while a sibling in the same area shipped is "built differently". 3d only observes: it reports both buckets in Step 4 next to the criteria table, and 5c2 and 5d2 do the writing.

The plan rejected a new `## What Shipped` section because the spec parser silently drops unrecognised headings on rebuild. Routing into `## Steps` and `## Decisions` therefore needed no change to `build-plan-html.mjs`, `plan-spec.mjs` or `plan-shell.mjs`.

In `references/write-completions.md`, 5c2 appends the done step with the `Unplanned:` prefix, continuing the section's numbering. 5d2 adds a bullet to `## Decisions`, creating it after `## Context` if absent. 5d now says its removal "never removes the 5c2 or 5d2 writes", because a clean run with extra scope is exactly where the old unscoped rule would have discarded them. `SKILL.md` names Step 3d and 5c2/5d2 explicitly, since a reference step the core never names is never reached.

## How to use it

No new command. The reconcile runs as part of the existing `finalize-plan` skill (`/plan-agent:finalize-plan`) when it finalizes a plan; consult that skill's `SKILL.md` for its argument form.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `3263bbc9` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-shipped-scope-reconcile.md](plans/add-shipped-scope-reconcile.md)
- Changelog: [plan-agent CHANGELOG 9.11.0](../kit/plugins/plan-agent/CHANGELOG.md)
