# Add Verification Standards

> Make verification self-enforcing: the authoring rules require it, the reviewer scores it, CI runs every test automatically, and the dist build fails loudly.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-verification-standards.md](plans/add-verification-standards.md)
**Type:** chore

## What shipped

This was Tier 3 of an agent-prompting audit. Tiers 1 and 2 had fixed individual skills that could declare success on broken output. This tier addressed why they shipped that way. Seven steps, all confirmed present in the tree:

- A "The verification gate" section in `.claude/rules/plugin-patterns.md`. Mutating skills must define done as artifact plus check, and skills with structured output must ship one worked example (the standard had existed only as folklore in the good skills).
- A Warning-level Verification gate check in the skill-reviewer rubric (`audit-steps.md`, Dimension 3), plus a gate-per-mutation-type section in `best-practices.md`. Per the plan, a mutating skill without a gate is capped at 1 point in Dimension 3 (previously it could score 10/10).
- A retention test, `tests/plugins/test-verification-gate-rule.sh`, that holds the rule text, the rubric row and the best-practices section together, with a positive canary against vacuous passes.
- `tests/run-all.sh`, a runner that globs every test file under `tests/`, with four documented skips. CI now invokes it (replacing about 20 hand-enumerated steps), and `.claude/rules/testing.md` documents it. The plan cited 49 of 77 test files running in no workflow.
- A re-derived `BASELINE_SHA256` in `tests/plugins/test-plan-phases.mjs`, because a deliberate design retune (#537) had left the baseline stale and the runner would have been red on day one.
- `scripts/build-dist.mjs` now sets `process.exitCode = 1` when a registered plugin fails to build, instead of exiting 0.
- skill-reviewer bumped 2.5.1 to 2.5.2.

> See [skill-reviewer CHANGELOG v2.5.2](../kit/plugins/skill-reviewer/CHANGELOG.md) (2026-08-17) for the authoritative feature list. The other changes are repository-level and have no plugin changelog.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `.claude/rules/plugin-patterns.md` | Authoring rule, "The verification gate" section | Modified |
| `kit/plugins/skill-reviewer/skills/reviewing-skills/references/audit-steps.md` | Rubric, Dimension 3 gate check | Modified |
| `kit/plugins/skill-reviewer/skills/reviewing-skills/references/best-practices.md` | Gate-per-mutation-type table | Modified |
| `tests/plugins/test-verification-gate-rule.sh` | Retention test | Created |
| `tests/run-all.sh` | Run-every-test runner | Created |
| `.github/workflows/check-plugin-versions.yml` | CI runs the runner (the plan said `check-plugin-versions.yml`) | Modified |
| `.claude/rules/testing.md` | Documents the runner and skip list | Modified |
| `tests/plugins/test-plan-phases.mjs` | Re-derived render baseline | Modified |
| `scripts/build-dist.mjs` | Non-zero exit on a missing plugin | Modified |
| `kit/plugins/skill-reviewer/CHANGELOG.md` | v2.5.2 entry | Modified |

All planned paths exist. The 74-pass / 4-skip run counts recorded in the plan were not re-run for this doc.

## How it works

The enforcement is layered. The rule in `plugin-patterns.md` states the requirement and names the canonical implementations: `memory-tools`, `plan-agent/skills/build/references/completion-gates.md`, and `settings-sync/skills/settings-restore` Step 7. The reviewer rubric scores the requirement, so a skill that ignores the rule loses points in `/skill-reviewer:reviewing-skills`. `test-verification-gate-rule.sh` guards both from silent deletion, using the same pattern as `test-exitplanmode-guard.sh`.

`tests/run-all.sh` closes the gap that let tests go unrun: a new test file needs no workflow edit. The workflow file contains a step running `bash tests/run-all.sh`. `build-dist.mjs` sets `process.exitCode = 1` on the error path, so a dist can no longer ship silently without a plugin.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `d9fdb0ba` | 2026-10-10 | feat(git-agent-launcher): add the kit's first mod (0.1.0) (#648) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_The windowed query returned nothing, so this is the unwindowed history for the touched paths. It shows later changes to those files and does not include the commit that introduced them. The plan itself names PR #569 in a related plan's follow-up notes (see [add-verification-gates](add-verification-gates.md))._

<!-- generated:end -->

## References

- Plan: [add-verification-standards.md](plans/add-verification-standards.md)
- Related docs: [add-verification-gates](add-verification-gates.md)
- Changelog: [skill-reviewer CHANGELOG v2.5.2](../kit/plugins/skill-reviewer/CHANGELOG.md)
