# Prove merge readiness locally, without GitHub Actions

> Ships a portable `verify.sh` merge gate and a `verified-change` skill that enforces test-first, mutation-checked changes — dogfooded into agentics so no change is proposed for merge without local proof.

<!-- generated:start -->

**Status:** Shipped 2026-08-21 **Plan:** [add-local-merge-gate](plans/add-local-merge-gate.md)
**Type:** feature

## What shipped

- Created `scripts/verify.sh` — an auto-detecting portable gate running typecheck, lint, unit, e2e in order, plus marketplace validation stages when `.claude-plugin/marketplace.json` exists
- Created `kit/plugins/code-testing-agent/skills/verified-change/SKILL.md` — a six-step mutation-checked change loop
- Created `references/mutation-check.md` and `references/verification-section.md` alongside the skill
- Created `kit/plugins/code-testing-agent/skills/verified-change/assets/verify.sh` (byte-identical to `scripts/verify.sh`)
- Created `kit/plugins/code-testing-agent/bin/install-verify-gate` — installer wrapper for other repos
- Copied the full skill directory to `.claude/skills/verified-change/` for worktree and Desktop parity
- Added tests: `tests/test-verify-gate.sh` (gate behavior) and `tests/plugins/test-verified-change-skill.sh` (skill structure and parity)
- Created `tests/fixtures/verify-gate-bare/` and `tests/fixtures/verify-gate-failing/` as test fixtures
- Bumped `code-testing-agent` to `3.6.0` in `marketplace.json`
- Added the merge-gate rule to `CLAUDE.md`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/verify.sh` | Portable merge gate | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/SKILL.md` | Six-step verified-change loop | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/assets/verify.sh` | Plugin copy of the gate | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/references/mutation-check.md` | Mutation catalogue and restore protocol | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/references/verification-section.md` | Filled VERIFICATION example | Created |
| `kit/plugins/code-testing-agent/bin/install-verify-gate` | Installer wrapper | Created |
| `.claude/skills/verified-change/SKILL.md` | Project-local copy for worktree/Desktop | Created |
| `tests/test-verify-gate.sh` | Objective test for gate behavior | Created |
| `tests/plugins/test-verified-change-skill.sh` | Skill structure and byte-parity test | Created |
| `tests/fixtures/verify-gate-bare/` | Bare-project fixture (all SKIP) | Created |
| `tests/fixtures/verify-gate-failing/` | Failing-unit fixture (fail-fast) | Created |
| `.claude-plugin/marketplace.json` | Version bump to 3.6.0 | Modified |
| `CLAUDE.md` | Merge-gate rule | Modified |

## How it works

GitHub Actions is frequently billing-blocked on this account, making CI evidence worthless in both directions. Merge readiness is now provable locally via `scripts/verify.sh`.

The gate is a single self-contained shell script with `set -euo pipefail`. It auto-detects four stages in fixed order — typecheck (`tsconfig.json`), lint (`.eslintrc*`, `.shellcheckrc`), unit (`package.json test` script or `tests/run-all.sh`), e2e (Playwright config) — printing either a real result or `SKIP (not configured)` for each. It exits non-zero at the first real failure without running later stages. When `.claude-plugin/marketplace.json` exists, three additional marketplace stages run: JSON validation, `check-plugin-versions.mjs`, and `build-readme-table.mjs --check`. Every stage detects against `$PWD`, not against the script's own directory, so running the gate from inside a fixture terminates cleanly instead of recursing back through `tests/run-all.sh`. A `VERIFY_GATE_ACTIVE` environment marker prevents re-entry.

The `verified-change` skill wraps the gate in a six-step loop: write the test first, mutation-check it (break the implementation, confirm the test goes red, restore), implement against the red test, iterate on `scripts/verify.sh` for up to 8 attempts before stopping and reporting, browser-verify UI changes at 390px and 1280px in both light and dark themes with an axe run recording measured evidence. The mutation-restore protocol uses `cmp -s` against a scratchpad copy (never `git diff --quiet`, which is blind to untracked files) under a `trap` that restores on any exit path including interrupt.

The `scripts/verify.sh` and `kit/plugins/code-testing-agent/skills/verified-change/assets/verify.sh` are a deliberate byte-identical duplicate. The `.claude/skills/verified-change/` project-local copy (including both references files) is a third identical copy. The parity test (`tests/plugins/test-verified-change-skill.sh`) uses `diff -r` to fail loudly if any copy diverges — keeping a fork from silently accumulating in environments (worktrees, Desktop) that cannot reach the plugin root.

## How to use it

```bash
# Run the gate locally
bash scripts/verify.sh

# Install the gate in another repo
kit/plugins/code-testing-agent/bin/install-verify-gate
```

```text
# In a session
/code-testing-agent:verified-change
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-local-merge-gate](plans/add-local-merge-gate.md)
