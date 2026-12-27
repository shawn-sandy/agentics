# Let `build` author a plan when none is specified

> `/plan-agent:build` no longer dead-ends when no plan exists: it offers what it found, or chains proposal → plan → review → implementation.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-plan-authoring-to-build.md](plans/add-plan-authoring-to-build.md) **Type:** feature

## What shipped

- Hoisted the dirty-working-tree precondition so it runs before any chain stage (so the user is not asked about uncommitted files after a full proposal loop).
- Split Step 1's no-plan branches so only the empty-discovery branch enters the chain; a mistyped path and an HTML-only plan still stop.
- Changed discovery from a silent pickup to an offer (newest-first, top three plus "None of these — author a new plan"), skipped entirely when an objective is supplied.
- Widened the argument grammar to `[<plan path>] [<objective>] [--dir <path>]` and added `Skill` to `allowed-tools`.
- Scoped the chain to the slash command only; ambient activation still requires an existing plan.
- Added Step 1b carrying the chain (objective check, proposal-versus-direct gate, delegation to `build-proposal` / `implementation-plan`, return by path).
- Made every non-implementing Step 8 choice terminate the outer chain.
- Documented the change in the plugin README and CLAUDE.md, added a major-version CHANGELOG entry, and extended `tests/plugins/test-build-skill.sh`.

> See [CHANGELOG plan-agent v5.0.0](../kit/plugins/plan-agent/CHANGELOG.md#500--build-can-author-the-plan-it-implements-2026-07-27) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | chain entry, discovery offer, hoisted guard, frontmatter | Modified |
| `kit/plugins/plan-agent/README.md` | the `build` row and section both describe the old no-chain behaviour | Modified |
| `tests/plugins/test-build-skill.sh` | checks covering the new behaviour | Modified |
| `.claude-plugin/marketplace.json` | plan-agent MAJOR version bump | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | entry for the new activation path | Modified |
| `CLAUDE.md` | the `build` clause in the plugin table | Modified |

## How it works

`kit/plugins/plan-agent/skills/build/SKILL.md` now carries a Step 1b ("Author a plan first (the no-plan chain)"). Per the plan, only the empty-discovery branch of Step 1 routes there; the named-but-missing-path and HTML-without-sibling-spec branches still stop, so a typo never authors a whole plan.

Discovery became an offer rather than a pickup, and is skipped when an objective was supplied because unrelated `todo` specs are noise. The argument hint in the current frontmatter reads `[<plan.md|plan.html>] [<objective>] ...`, confirming the widened grammar. The chain is reachable only from the slash command: `$ARGUMENTS` is empty on the model-invocation path, and the `description` still says "Implements a plan file that already exists", keeping ambient activation unchanged.

**Divergences from the plan:** the chain body no longer lives inline in `SKILL.md`. Step 1b now points at `kit/plugins/plan-agent/skills/build/references/author-plan-chain.md` (progressive disclosure). The plan's `model: opus` pin (step 8) is gone: later commit `43d18ee` ("remove model pins from skills", plan-agent 9.22.0) removed it, and `grep '^model' build/SKILL.md` returns nothing today. The `allowed-tools` line now also includes `Artifact` and `Agent` from later work.

Tests in `tests/plugins/test-build-skill.sh` pin the chain entry, discovery offer, hoisted guard, Exit-terminates-chain rule, grammar rule, and command-only scoping. The version bump was a MAJOR (5.0.0) because the argument format and no-argument behaviour changed.

## How to use it

```
/plan-agent:build                                  # offers discovered plans, or "author a new plan"
/plan-agent:build a todo app                       # objective → enters the proposal/plan chain
/plan-agent:build docs/plans/my-plan.md            # implements an existing plan
```
Argument hint (current): `[<plan.md|plan.html>] [<objective>] [--type feature|fix|refactor|docs|chore] [--dir <path>] [--sequential] [--workflow] [--max <n>] [--worker-model <alias>]`.

## Commit history

Commits touching the plan file and the shipped source paths (shared files such as `marketplace.json`, READMEs and CHANGELOGs excluded because every release touches them).

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-plan-authoring-to-build.md](plans/add-plan-authoring-to-build.md)
- Related docs: None found.
- Changelog: [CHANGELOG plan-agent v5.0.0](../kit/plugins/plan-agent/CHANGELOG.md#500--build-can-author-the-plan-it-implements-2026-07-27)
