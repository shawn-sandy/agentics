# Add Verification Standards

> Make verification self-enforcing: authoring rules require it, the reviewer scores it, CI runs every test, and the dist build fails loudly.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 (plan dated 2026-08-17) **Plan:** [add-verification-standards.md](plans/add-verification-standards.md)
**Type:** chore

## What shipped

- A "The verification gate" section in `.claude/rules/plugin-patterns.md`: mutating skills define done as artifact plus check, and structured output ships one worked example (the standard had existed only as folklore in the good skills).
- A Warning-level verification-gate check in the skill-reviewer rubric (`audit-steps.md` Dimension 3), plus a gate-per-mutation-type table in `best-practices.md` (a file-mutating skill with no gate could otherwise score 10/10).
- A retention test, `tests/plugins/test-verification-gate-rule.sh`, that holds the rule text, rubric row, and best-practices section together with a positive canary.
- `tests/run-all.sh`, a single runner that globs every `test-*.sh`, `test-*.mjs`, and `*.test.mjs` under `tests/`, with a documented skip list; CI now calls it instead of hand-enumerating steps (49 of 77 test files previously ran in no workflow).
- A re-derived `BASELINE_SHA256` in `tests/plugins/test-plan-phases.mjs` for the deliberate 9.1.0 design retune, so the runner is not red on day one.
- `scripts/build-dist.mjs` now sets `process.exitCode = 1` when a registered plugin fails to build.
- skill-reviewer 2.5.2 with a CHANGELOG entry.

> See [skill-reviewer CHANGELOG v2.5.2](../kit/plugins/skill-reviewer/CHANGELOG.md#v252--2026-08-17--the-rubric-scores-verification-gates) for the authoritative feature list.

## Files changed

| Path                                                                                          | Role                                         | Status   |
| --------------------------------------------------------------------------------------------- | -------------------------------------------- | -------- |
| `.claude/rules/plugin-patterns.md`                                                            | Authoring rule: "The verification gate"       | Modified |
| `kit/plugins/skill-reviewer/skills/reviewing-skills/references/audit-steps.md`                | Rubric Dimension 3 check                     | Modified |
| `kit/plugins/skill-reviewer/skills/reviewing-skills/references/best-practices.md`             | Gate-per-mutation-type table                 | Modified |
| `tests/plugins/test-verification-gate-rule.sh`                                                | Retention test                               | Created  |
| `tests/run-all.sh`                                                                            | Test runner with documented skip list        | Created  |
| `.github/workflows/check-plugin-versions.yml`                                                 | CI calls `bash tests/run-all.sh`             | Modified |
| `.claude/rules/testing.md`                                                                    | Testing rule updated for the runner          | Modified |
| `tests/plugins/test-plan-phases.mjs`                                                          | Render baseline re-derived                   | Modified |
| `scripts/build-dist.mjs`                                                                      | Non-zero exit on plugin build error          | Modified |
| `kit/plugins/skill-reviewer/CHANGELOG.md`                                                     | 2.5.2 entry                                  | Modified |

## How it works

The rule lives in `.claude/rules/plugin-patterns.md` under `## The verification gate`. The rubric side lives in the skill-reviewer references, and `tests/plugins/test-verification-gate-rule.sh` keeps all three phrases from being silently deleted (the same retention pattern as `test-exitplanmode-guard.sh`).

`tests/run-all.sh` is the single entry point; its header documents the skip list, each entry with a reason (for example the `claude`-CLI-driven baselines harness and the deployed-URL smoke test). `.github/workflows/check-plugin-versions.yml` runs it with `run: bash tests/run-all.sh`, so a new test file needs no workflow edit.

`scripts/build-dist.mjs` sets `process.exitCode = 1` on the error path (around line 298) rather than printing an ERROR row and exiting 0. The plan's reported counts (74 passed, 0 failed, 4 skipped) were not re-run for this doc.

## How to use it

```text
bash tests/run-all.sh                                  # run every test
bash tests/plugins/test-verification-gate-rule.sh      # check the rule's retention
```

## Commit history

| SHA       | Date       | Subject                                                                                     |
| --------- | ---------- | ------------------------------------------------------------------------------------------- |
| `4ea52b9` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676)          |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658)               |
| `1c31569` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652)                           |
| `d9fdb0b` | 2026-10-10 | feat(git-agent-launcher): add the kit's first mod (0.1.0) (#648)                            |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637)                          |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631)                          |
| `b8cfa1f` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f10` | 2026-09-02 | feat: polish the plan-document HTML output (#617)                                           |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-08-17 to 2026-08-17) returned nothing, so this is the unwindowed history of the plan file and resolved paths. Most of these commits touched shared files such as `tests/plugins/test-plan-phases.mjs` and `scripts/build-dist.mjs` for unrelated reasons.

<!-- generated:end -->

## References

- Plan: [add-verification-standards.md](plans/add-verification-standards.md)
- Related docs: [add-verification-gates.md](plans/add-verification-gates.md), [add-worked-examples.md](plans/add-worked-examples.md)
- Changelog: [skill-reviewer v2.5.2](../kit/plugins/skill-reviewer/CHANGELOG.md#v252--2026-08-17--the-rubric-scores-verification-gates)
