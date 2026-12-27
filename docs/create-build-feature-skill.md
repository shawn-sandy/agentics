# Create the build-feature skill — feature docs that split into plans

> Add a new `build-feature` skill to plan-agent that turns a feature idea into a feature doc ending in a recommended breakdown into smaller plans.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [create-build-feature-skill.md](plans/create-build-feature-skill.md)
**Type:** feature

> The shipped date is the last commit touching the plan file in this checkout's (truncated) git history. The plan was created 2026-08-12 and the CHANGELOG entry is dated 2026-08-12.

## What shipped

- A new `build-feature` skill in `plan-agent` (9.2.0): a sibling of `build-proposal` that answers "what are we building, and how does it split into plans?" rather than "should we?" (`build-proposal` was deliberately left untouched because other skills depend on it).
- Dual deliverable: a feature doc at `docs/features/<slug>.md` (or the configured features directory) and, only at convergence, one saved prompt per sub-feature written via `plan-agent:prompt`.
- A recommend-only sub-feature breakdown with sizes, dependency order and paste-ready `/plan-agent:implementation-plan` prompts; plan generation stays user-initiated.
- A Tier 0 scale-down gate that routes small, already-clear features straight to `implementation-plan` with no artifact written.
- `references/feature-doc-shape.md` for the canonical doc shape, keeping `SKILL.md` under the line budget.
- Smoke test `tests/plugins/test-build-feature.sh` and the guard whitelist update in `tests/plugins/test-exitplanmode-guard.sh`.

> See [CHANGELOG v9.2.0](../kit/plugins/plan-agent/CHANGELOG.md#920--build-feature-feature-docs-that-split-into-plans-2026-08-12) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-feature/SKILL.md` | Skill instructions | Created |
| `kit/plugins/plan-agent/skills/build-feature/references/feature-doc-shape.md` | Feature-doc section order and breakdown format | Created |
| `.claude-plugin/marketplace.json` | plan-agent version bump and description | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.2.0 entry | Modified |
| `kit/plugins/plan-agent/README.md` | Components row and section | Modified |
| `tests/plugins/test-build-feature.sh` | Structural smoke test | Created |
| `tests/plugins/test-exitplanmode-guard.sh` | Guard whitelist | Modified |

The README and whitelist edits were not individually diffed here; the files exist.

## How it works

`SKILL.md` carries the frontmatter contract, opens with the plan-mode `ExitPlanMode` guard, then runs a right-sizing triage with the Tier 0 gate, a frame-and-confirm step, parallel research, and convergence on the feature doc, mirroring `build-proposal`'s loop shape.

At convergence the doc ends with the sub-feature breakdown, and each sub-feature gets a saved prompt at `<prompts-dir>/feature-<slug>-<sub-slug>.md` through `plan-agent:prompt`, with no edits to the prompt skill.

Divergences since release: the current `SKILL.md` frontmatter no longer has a `model` pin (removed in plan-agent 9.22.0, commit `43d18eec`), its `argument-hint` now includes `[--publish|--no-publish]`, and its description now speaks of user stories, acceptance criteria, metrics and rollout. The skill has evolved beyond the plan's original shape.

## How to use it

```text
/plan-agent:build-feature <feature idea> [--dir <path>] [--tier 0|1|2] [--publish|--no-publish]
```

Current description: "Turns a feature idea into a product feature doc for the team. Adds stories, acceptance criteria, metrics, rollout, and a sized sub-feature breakdown. Use when scoping a feature to build."

## Commit history

Only commits visible in this checkout (history appears truncated):

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [create-build-feature-skill.md](plans/create-build-feature-skill.md)
- Related docs: none found
- Changelog: [kit/plugins/plan-agent/CHANGELOG.md](../kit/plugins/plan-agent/CHANGELOG.md)
