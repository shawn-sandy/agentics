# Make the commit lint gate trustworthy in every repo it lands in

> Fix the four defects in git-agent's `lint-before-commit.py` gate: baseline comparison, nearest-package resolution, non-Node ecosystems, and hook registration.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md)
**Type:** fix

> The shipped date is the last commit touching the plan file in this checkout's (truncated) git history. The plan is dated 2026-08-10, matching the git-agent v4.14.0 CHANGELOG entry.

## What shipped

- Hook registration fixed: git-agent, plan-agent and skill-reviewer now carry `"hooks": "./hooks.json"` in their `plugin.json`. The plan's probe found the root `hooks.json` was never read (`Hooks (0)` versus `Hooks (2)` under `claude plugin details`), so the gate had never run for installed users on any surface.
- Index-versus-HEAD comparison: the gate blocks only on failures that the staged index introduces, using detached worktrees at HEAD and at the index. Unstaged edits are not linted. An unusable baseline falls back to whole-project blocking rather than skipping the gate.
- Nearest-package resolution that walks up from the commit's cwd, capped at the git root, so a monorepo commit lints its own package.
- Built-in detection for Python (ruff, then flake8), Go (`go vet`) and Rust (`cargo clippy`), each with could-not-run guards.
- A `.claude/lint-gate.json` override that replaces built-in detection outright; `.claude/no-lint-gate` still disables the gate.
- A budget rework: 120s primary, 60s baseline and 30s materialization checks inside a hook timeout raised to 480s (the plan's Completion Report says it was raised from 200s).
- `plan-interview` was not edited (it had been folded into `plan-agent`), so three plugins were bumped rather than four.

> See [CHANGELOG v4.14.0](../kit/plugins/git-agent/CHANGELOG.md) (entry "v4.14.0 — 2026-08-10") for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/hooks/lint-before-commit.py` | The `PreToolUse` lint gate | Modified |
| `kit/plugins/git-agent/hooks.json` | Hook registration; `PreToolUse` timeout now 480 | Modified |
| `kit/plugins/git-agent/.claude-plugin/plugin.json` | Explicit `hooks` key | Modified |
| `kit/plugins/plan-agent/.claude-plugin/plugin.json` | Explicit `hooks` key | Modified |
| `kit/plugins/skill-reviewer/.claude-plugin/plugin.json` | Explicit `hooks` key | Modified |
| `.claude-plugin/marketplace.json` | Version bumps | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.14.0 entry | Modified |
| `kit/plugins/git-agent/README.md` | Documents the config file (around line 306) | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md`, `kit/plugins/skill-reviewer/CHANGELOG.md` | Registration-fix entries | Modified (not individually re-inspected) |
| `tests/plugins/test-lint-before-commit.sh` | Test sections for the four fixes | Modified |

## How it works

The probe came first: identical corrupt JSON at `hooks/hooks.json` is rejected by `claude plugin validate`, while at the root `hooks.json` it passes without comment, so the root file is never opened. Adding the manifest key moved `claude plugin details` from `Hooks (0)` to `Hooks (2)`. The plan's desktop-restart probe was replaced by this stronger check.

In `hooks/lint-before-commit.py`, the module docstring lists the resolution order, starting with `.claude/lint-gate.json` (`CONFIG`), which replaces detection outright. Otherwise it walks up to the nearest manifest, bounded by the git root, and picks a Node, Python, Go or Rust check. The check runs in worktrees materialized at the staged index and at HEAD (`index_root`, `head_root`), with the host dependency directory symlinked in. Output is normalized as digit-masked, path-stripped lines compared as a multiset, so a record counts as new only when its count rises (this answered the plan's open normalization question without per-tool JSON formats). The constants `PER_CHECK_TIMEOUT = 120`, `BASELINE_TIMEOUT = 60` and `TOTAL_BUDGET` fit inside the 480s hook timeout in `hooks.json`.

Known accepted limitation from the plan: a dependency change staged in the commit is not reflected on the HEAD side, so a failure caused purely by a dependency bump reads as pre-existing.

## Commit history

Only commits visible in this checkout (history appears truncated):

| SHA | Date | Subject |
| --- | ---- | ------- |
| `e77d957a` | 2026-09-02 | test(git-agent): stop a real ruff shadowing the flake8 fallback case (#616) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md)
- Related docs: none found
- Changelog: [kit/plugins/git-agent/CHANGELOG.md](../kit/plugins/git-agent/CHANGELOG.md)
