# Prove merge readiness locally, without GitHub Actions

> GitHub Actions is frequently billing-blocked on this account, so merge readiness has to be provable on the machine.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-local-merge-gate.md](plans/add-local-merge-gate.md)
**Type:** feature

## What shipped

- A portable, auto-detecting `verify.sh` merge gate: typecheck, lint, unit, then e2e, each printing a real result or `SKIP (not configured)`, failing fast on the first real failure (so one file serves every project and absent tooling is never reported as passing).
- A `verified-change` skill in `code-testing-agent`: write the test first, mutation-check it, restore, implement, then iterate on the gate up to a bound of 8 attempts.
- Two references: a mutation catalogue with a safe break-and-restore protocol (`cmp -s` against a scratchpad copy, not `git stash`), and a worked VERIFICATION example.
- Dogfooding in agentics: `scripts/verify.sh`, a project-local copy at `.claude/skills/verified-change/` (worktrees pin older plugin versions), and the merge-gate rule in `CLAUDE.md`.
- Objective tests with two fixtures (bare project and failing project) and a skill-structure/parity test; `code-testing-agent` bumped to `3.6.0`.

> See the `v3.6.0` entry in [code-testing-agent CHANGELOG](../kit/plugins/code-testing-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `tests/fixtures/verify-gate-bare/` | Toolchain-free fixture exercising every SKIP path | Created |
| `tests/fixtures/verify-gate-failing/` | Fixture whose unit stage fails | Created |
| `tests/test-verify-gate.sh` | Objective gate test | Created |
| `tests/plugins/test-verified-change-skill.sh` | Skill structure, budgets, guard, copy parity | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/assets/verify.sh` | Portable gate template | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/SKILL.md` | The verified-change loop | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/references/mutation-check.md` | Mutation catalogue and restore protocol | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/references/verification-section.md` | Filled VERIFICATION example | Created |
| `kit/plugins/code-testing-agent/bin/install-verify-gate` | Installer wrapper | Missing (relocated to `kit/plugins/code-testing-agent/skills/verified-change/assets/install-verify-gate.sh`; `bin/` wrappers were dropped in #658) |
| `scripts/verify.sh` | Agentics' own copy of the gate | Created |
| `.claude/skills/verified-change/` | Project-local copy (SKILL.md, references, assets) | Created |
| `tests/fixtures/README.md` | Fixture docs | Modified |
| `kit/plugins/code-testing-agent/CHANGELOG.md` | `v3.6.0` entry | Modified |
| `CLAUDE.md` | Merge-gate rule | Modified |

## How it works

`assets/verify.sh` detects each stage's tooling relative to `$PWD`, never `$0`. Its header explains why: resolving from `$0` inside a fixture would find agentics' own marketplace, re-enter `tests/run-all.sh` and recurse. It also warns that it executes whatever tooling the target project declares. `scripts/verify.sh` is a deliberate duplicate of the plugin copy, held together by a parity test rather than generation.

`SKILL.md` (`name: verified-change`) runs the loop with `allowed-tools: Bash, Read, Write, Edit, Glob, Grep, TodoWrite, ToolSearch, ExitPlanMode`. It sits beside `tdd-loop`, which suits new features where red is free, while this skill manufactures red by mutation for already-working code. It emits the VERIFICATION markdown for hand-off, leaving `git-agent:pr-agent` untouched.

Divergence: the plan's `bin/install-verify-gate` wrapper is gone; the skill instead invokes `bash "${CLAUDE_SKILL_DIR}/assets/install-verify-gate.sh"`. The project-local copy includes an `assets/` directory beyond the plan's `SKILL.md` plus references.

## How to use it

Skill description: "Changes working code under a local merge gate. Writes the test first, mutation-checks it, then loops until the gate is green. Use when the user asks to prove a change is merge-ready locally." The gate itself:

```bash
bash scripts/verify.sh
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Shallow checkout; the original feature commit is not in the available history._

<!-- generated:end -->

## References

- Plan: [add-local-merge-gate.md](plans/add-local-merge-gate.md)
- Related docs: [code-testing-agent how-to](guides/how-to/code-testing-agent.md)
- Changelog: [code-testing-agent CHANGELOG](../kit/plugins/code-testing-agent/CHANGELOG.md) (v3.6.0)
