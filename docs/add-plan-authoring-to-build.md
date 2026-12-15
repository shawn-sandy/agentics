# Let `build` author a plan when none is specified

> Replace `plan-agent:build`'s no-plan dead end with a chain into the proposal → plan → review → implement pipeline, triggered only from the slash command.

<!-- generated:start -->

**Status:** Shipped 2026-07-27 **Plan:** [add-plan-authoring-to-build](plans/add-plan-authoring-to-build.md)
**Type:** feature

## What shipped

- Added a Step 1b chain entry to `plan-agent:build` that enters the proposal pipeline when no plan is found and an objective is supplied via the slash command.
- Changed discovery from a silent pickup to an explicit offer capped at three candidates with a suppressed-count message, gated on the absence of an explicit objective.
- Hoisted the dirty-working-tree precondition above all chain stages so it fires before any planning loop starts.
- Widened the argument grammar to `[<plan path>] [<objective>] [--dir <path>]`, added `Skill` to `allowed-tools`, and added `model: opus` to frontmatter.
- Scoped the chain to the slash command only — ambient activation still requires an existing plan and routes away when none is found.
- Defined the abandonment contract (proposal file left in place if the chain is abandoned between stages).
- Updated `plan-agent` README, CHANGELOG, and CLAUDE.md; bumped plan-agent version to 5.0.0 (MAJOR).
- Extended `tests/plugins/test-build-skill.sh` with 18 checks covering all new behaviour.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Skill definition — chain entry, discovery offer, hoisted guard, model pin | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin documentation | Modified |
| `tests/plugins/test-build-skill.sh` | Smoke test suite | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `CLAUDE.md` | Root project instructions | Modified |

## How it works

The `build` skill resolves a plan via three branches: explicit path, discovery of `todo` specs, and new-chain entry. The dirty-tree guard now fires before all branches, so uncommitted files are caught before any planning loop is started — matching the precedent set by `git-agent:ship-autonomous`.

When no explicit path is given and an objective is present (supplied as a command parameter via `$ARGUMENTS`), discovery is skipped entirely and the chain enters Step 1b directly. When no objective is present, discovery runs and offers at most three `todo` candidates ranked by newest `created:` date, plus a "None of these — author a new plan" option. This keeps the AskUserQuestion four-option ceiling and avoids presenting irrelevant specs in busy repos.

Step 1b carries the full chain: an optional `AskUserQuestion` for the objective (on the bare-build path), a proposal-versus-direct gate, delegation to `build-proposal` then `implementation-plan` (proposal path) or directly to `implementation-plan` (direct path), and a return path that re-resolves the produced spec by path. The `--continue` and `Exit` / `Run as workflow` outcomes from `implementation-plan`'s Step 8 all terminate the outer chain rather than re-entering it.

The chain is intentionally scoped to the slash command. The `$ARGUMENTS` token is empty on the model-invocation path, so there is no way to supply an objective without a command parameter. This keeps `build` from competing with CI and compile usage of the word in ambient routing, and the existing "stop and route to `/plan-agent:implementation-plan`" contract on the model path survives unchanged.

`model: opus` is pinned in the frontmatter because a skill's model override applies for the rest of the turn and does not unwind when the skill ends — without the pin a chained run would inherit whatever model the last planning skill set, leaving the source-writing stage on an unpredictable model.

## How to use it

```text
# Enter the planning pipeline with an objective
/plan-agent:build add a health check endpoint

# Resume interrupted work from a known spec
/plan-agent:build docs/plans/add-health-check.md

# Bare build in a repo with todo specs — shows a discovery offer
/plan-agent:build
```

The chain is reachable **only** from the slash command. Plain-text `build a todo app` does not enter the chain.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-plan-authoring-to-build](plans/add-plan-authoring-to-build.md)
