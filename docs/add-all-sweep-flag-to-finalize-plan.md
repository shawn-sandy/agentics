# Add `--all` sweep flag to finalize-plan

> `/plan-agent:finalize-plan` is strictly single-plan: it resolves one filename (or the most recently modified plan) and finalizes it.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-all-sweep-flag-to-finalize-plan.md](plans/add-all-sweep-flag-to-finalize-plan.md)
**Type:** feature

## What shipped

- A `--all` sweep mode on `finalize-plan` that discovers every non-completed plan in the plans directory (so plans that are done but never marked completed no longer accumulate silently).
- Discovery by `grep -lE` for a `plan-status` meta tag valued `todo` or `in-progress`, which keeps non-plan HTML out of the candidate set; `index.html` and `archive/` are excluded.
- Cheap, non-interactive scoring with the existing token-evidence pass; expensive per-criterion verification and the objective test run only on plans the user selects.
- One batched `AskUserQuestion` with a multi-select plan picker plus a batch criteria mode, instead of one prompt per plan.
- Documentation in the plugin README and a `2.13.0` version bump, plus a smoke test pinning the contract.

> See the `2.13.0` entry in [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Skill instructions; `argument-hint` carries `[--all]` and Step 1 routes `--all` elsewhere | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/sweep-mode.md` | The sweep procedure (S1–S5) | Relocated (plan put the sweep section inside `SKILL.md`) |
| `kit/plugins/plan-agent/README.md` | User-facing invocation docs | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | Smoke test for the `--all` contract | Created |
| `kit/plugins/plan-agent/CHANGELOG.md` | `2.13.0` entry | Modified |
| `.claude-plugin/marketplace.json` | Version bump and description | Modified |

## How it works

`kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` checks `$ARGUMENTS` for `--all`; when present it skips single-file resolution and follows `references/sweep-mode.md`. The plan placed a `## Sweep mode (--all)` section inside `SKILL.md`; the shipped skill moved that body into the reference file and keeps only a routing clause and a references-list entry.

Discovery (S1) in `references/sweep-mode.md` runs `grep -lE 'name="plan-status" content="(todo|in-progress)"'` over the plans directory's HTML files, so only real plans with an unfinished status are candidates. Scoring reuses the token-evidence checks without prompting. Confirmation uses a single `AskUserQuestion` with a `multiSelect: true` plan picker, and only selected plans are finalized.

The README documents the flag, and `tests/plugins/test-finalize-all-flag.sh` pins it to the SKILL contract, README and version.

## How to use it

```
/plan-agent:finalize-plan --all
```

`argument-hint`: `[plan-file.md|.html] [--all] [--dir <path>]`. Skill description: "Marks a plan as completed. Verifies codebase evidence, ticks acceptance criteria, and re-renders the HTML; --all sweeps unmarked plans."

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `3263bbc` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_The windowed query (2026-07-02) returned nothing, so this is the unwindowed fallback. The checkout is shallow (`git rev-parse --is-shallow-repository` is true), so the original feature commit is not in the available history._

<!-- generated:end -->

## References

- Plan: [add-all-sweep-flag-to-finalize-plan.md](plans/add-all-sweep-flag-to-finalize-plan.md)
- Related docs: [plan-agent how-to](guides/how-to/plan-agent.md)
- Changelog: [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md) (2.13.0)
