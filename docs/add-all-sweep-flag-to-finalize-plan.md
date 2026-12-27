# Add `--all` sweep flag to finalize-plan

> `/plan-agent:finalize-plan` is strictly single-plan: it resolves one filename (or the most recently modified plan) and finalizes it.

<!-- generated:start -->

**Status:** Shipped 2026-07-02 **Plan:** [add-all-sweep-flag-to-finalize-plan.md](plans/add-all-sweep-flag-to-finalize-plan.md)
**Type:** feature

## What shipped

- A `--all` sweep mode on the `finalize-plan` skill that discovers every non-completed plan in the plans directory by grepping for a `plan-status` meta tag valued `todo` or `in-progress` (so non-plan HTML is never a candidate, and `index.html` and `archive/` are excluded). (Steps 2–5 were already a reusable per-plan pipeline; only discovery, confirmation, and delivery differ in a sweep.)
- Cheap, non-interactive scoring of each candidate with the existing token-evidence pass; expensive per-criterion verification runs only on plans the user selects.
- One batched `AskUserQuestion` (multi-select plan picker plus one criteria mode) instead of a prompt per plan, then finalization of only the selected plans.
- Documentation of the flag in the plan-agent README, an `argument-hint` update, and a `2.13.0` release.
- A smoke test, `tests/plugins/test-finalize-all-flag.sh`, pinning the flag across SKILL.md, README, and version metadata.

> See [CHANGELOG 2.13.0](../kit/plugins/plan-agent/CHANGELOG.md#2130----all-sweep-flag-on-finalize-plan-2026-07-02) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Skill instructions; routes `--all` to the sweep procedure | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/sweep-mode.md` | The S1–S5 sweep procedure (not named in the plan) | Relocated — sweep section moved out of SKILL.md into a reference file |
| `kit/plugins/plan-agent/README.md` | User-facing invocation docs | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (`2.13.0`) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace version entry | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | Smoke test for the `--all` contract | Created |

## How it works

The plan put the sweep in a `## Sweep mode (--all)` section of `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md`. In the current tree that section lives in `kit/plugins/plan-agent/skills/finalize-plan/references/sweep-mode.md`; SKILL.md keeps a routing clause ("`--all` routes elsewhere") that skips single-file resolution when `$ARGUMENTS` contains `--all` and defers to that reference. Its frontmatter carries `argument-hint: "[plan-file.md|.html] [--all] [--dir <path>]"` and a description that mentions the sweep.

Discovery (S1) uses `grep -lE 'name="plan-status" content="(todo|in-progress)"'` over the rendered HTML, with `|| true` so a no-match case does not abort the sweep, and never descends into `archive/`. Later steps score candidates cheaply, ask one batch question, and finalize only the selection through the same per-plan steps the single-plan path uses.

The plan's S5 described a single `SendUserFile` delivery; `SendUserFile` remains in the skill's `allowed-tools`. Later changes (for example the `9.11.0` reconcile work) have since touched this skill, so the file may differ from the 2.13.0 snapshot in details this doc does not cover.

## How to use it

Skill description: "Marks a plan as completed. Verifies codebase evidence, ticks acceptance criteria, and re-renders the HTML; --all sweeps unmarked plans. Use via /plan-agent:finalize-plan."

```
/plan-agent:finalize-plan                 # finalize the most recent plan
/plan-agent:finalize-plan docs/plans/my-plan.md
/plan-agent:finalize-plan --all           # sweep done-but-unmarked plans
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `3263bbc9` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_This clone's history begins 2026-08-30, so the original 2.13.0 commit is not visible; the rows above are the commits that touched these paths since._

<!-- generated:end -->

## References

- Plan: [add-all-sweep-flag-to-finalize-plan.md](plans/add-all-sweep-flag-to-finalize-plan.md)
- Related docs: [plan-agent how-to guide](guides/how-to/plan-agent.md)
- Changelog: [plan-agent 2.13.0](../kit/plugins/plan-agent/CHANGELOG.md#2130----all-sweep-flag-on-finalize-plan-2026-07-02)
