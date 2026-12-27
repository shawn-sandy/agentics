# Let `build` author a plan when none is specified

> `plan-agent:build` no longer dead-ends when no plan is named: it offers what discovery found, or chains proposal → plan → review → implementation.

<!-- generated:start -->

**Status:** Shipped 2026-07-27 **Plan:** [add-plan-authoring-to-build.md](plans/add-plan-authoring-to-build.md)
**Type:** feature

## What shipped

- A no-plan chain (Step 1b) in `build`: with no plan resolved, `/plan-agent:build` asks for an objective, then asks whether to start with a proposal or go straight to plan authoring, and delegates to `build-proposal` and `implementation-plan` through `Skill()` calls (the head of the pipeline already existed, so this is a second entry point rather than a new pipeline).
- Discovery changed from a silent pickup to an offer: when no objective is supplied, `build` ranks `todo` candidates newest-first, shows the top three plus `None of these — author a new plan`, and says how many were suppressed. When an objective is supplied, discovery is skipped (unrelated specs are noise).
- Two Step 1 branches still stop rather than chain: a named-but-missing path (so a typo does not author a plan) and an HTML plan with no sibling spec.
- A widened argument grammar, `[<plan path>] [<objective>] [--dir <path>]`, where only the leading token decides objective versus path; the stop message names the misparse when an objective's first token contains a slash.
- The chain is reachable only from the slash command; ambient (model) activation still requires an existing plan (the verb "build" is too overloaded for an ambient trigger).
- The dirty-working-tree precondition was hoisted so it runs before any chain stage (and excludes plan artifacts the chain itself writes).
- Every non-implementing Step 8 choice (`Exit`, `Run as workflow`) terminates the outer chain without implementing.
- A stated fallback for when `AskUserQuestion` is unavailable: gates stop and report the choice they would have offered instead of self-resolving.
- Documentation, tests, and a MAJOR version bump (argument format and discovery behaviour changed); README rows, the root `CLAUDE.md` plugin table, and new numbered checks in `tests/plugins/test-build-skill.sh` were updated.

> See [CHANGELOG v5.0.0](../kit/plugins/plan-agent/CHANGELOG.md) (heading "5.0.0 — `build` can author the plan it implements") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Skill instructions; Step 1b now a pointer | Modified |
| `kit/plugins/plan-agent/skills/build/references/author-plan-chain.md` | Step 1b chain body (planned inline in `SKILL.md`) | Relocated |
| `kit/plugins/plan-agent/README.md` | Plugin docs (`build` row and section) | Modified |
| `tests/plugins/test-build-skill.sh` | Shell checks for the `build` skill | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (version bump) | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (5.0.0 entry) | Modified |
| `CLAUDE.md` | Root plugin table clause for `build` | Modified |
| `docs/proposals/chain-plan-authoring-into-build.md` | Design proposal the plan cites | Created (pre-existing input) |

## How it works

The plan's first move was to hoist the dirty-working-tree precondition above the chain so it fires before any proposal or interview, matching the pre-flight-first pattern of `git-agent:ship-autonomous`. The completion report records a later fix: plan artifacts the chain itself writes are excluded, because `implementation-plan` writes the spec and HTML before calling back into `build`.

Step 1 resolution in `kit/plugins/plan-agent/skills/build/SKILL.md` and `references/resolve-plan.md` was split so that only the empty-discovery branch reaches Step 1b. A missing named path stops (`never implement a different plan, and do not enter Step 1b`), as does an HTML plan with no sibling spec.

Discovery is now an offer. It runs only when no objective was supplied; with an objective, it is skipped and control goes to Step 1b. The argument grammar (`argument-hint`) gained an `<objective>` slot, and `Skill` was added to `allowed-tools`.

Step 1b now lives in `references/author-plan-chain.md`, loaded only when Step 1's no-path branch routes there (the plan had it inline in `SKILL.md`). It asks for an objective if needed, asks the proposal-versus-direct question, and invokes `build-proposal` then `implementation-plan` (or just `implementation-plan`). Per the completion report, a Tier 0 idea that produces no proposal document falls through to the direct path, and `Implement now` reports the nested result instead of re-entering preconditions.

The plan's step 8 added `model: opus` to the `build` frontmatter so a chained run would not inherit a planning skill's model. That pin is **no longer present**: `SKILL.md` has no `model:` line, since commit `43d18eec` ("remove model pins from skills", 9.22.0) removed it.

Tests were extended in `tests/plugins/test-build-skill.sh` with numbered checks (the completion report cites 18 passing at completion) following the file's `FAILURES` counter convention. The completion report says the skill was also driven headless through the `claude` CLI in isolated scratch repos; criteria needing an interactive session were verified by construction.

## How to use it

Command form (the chain is reachable only this way):

```text
/plan-agent:build a todo app                     # objective, no plan -> chain entry
/plan-agent:build                                # no argument -> discovery offer, or chain if none found
/plan-agent:build docs/plans/my-plan.md          # existing plan, unchanged behaviour
```

`argument-hint` currently reads `[<plan.md|plan.html>] [<objective>] [--type feature|fix|refactor|docs|chore] [--dir <path>] [--sequential] [--workflow] [--max <n>] [--worker-model <alias>]` (extended by later plans). The skill's `description` still reads "Implements a plan file that already exists…", so ambient activation keeps its existing contract.

## Commit history

The repository's available history begins on 2026-08-30, after this plan shipped (2026-07-27), so the plan's window returned no commits. The rows below are the most recent commits touching the plan, `build` skill directory, and its test file; none is the original implementing commit.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-plan-authoring-to-build.md](plans/add-plan-authoring-to-build.md)
- Related docs: [chain-plan-authoring-into-build.md](proposals/chain-plan-authoring-into-build.md)
- Changelog: [plan-agent CHANGELOG 5.0.0](../kit/plugins/plan-agent/CHANGELOG.md)
