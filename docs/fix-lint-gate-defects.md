# Make the commit lint gate trustworthy in every repo

> Fix four defects in git-agent's `lint-before-commit.py`: baseline comparison so pre-existing failures don't block unrelated commits, nearest-package resolution, non-Node ecosystem detection, and correct hook registration.

<!-- generated:start -->

**Status:** Shipped 2026-08-10 **Plan:** [fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md)
**Type:** fix

## What shipped

- `lint-before-commit.py` rewritten with index-vs-HEAD baseline comparison, nearest-package walk, Python/Go/Rust ecosystem detection, and `.claude/lint-gate.json` config override
- `hooks.json` timeout raised from 200s to 480s to cover two lint runs plus two baselines
- `plugin.json` for git-agent, plan-agent, and skill-reviewer each gained an explicit `"hooks"` key — the gate had never registered for any installed user since the conventional `hooks/hooks.json` path was never auto-discovered
- git-agent bumped to 4.14.0; plan-agent and skill-reviewer bumped by a patch level
- `tests/plugins/test-lint-before-commit.sh` extended with new sections covering all four fixes (total check count above 38)
- git-agent README updated with ecosystems, config file, and baseline behavior

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/hooks/lint-before-commit.py` | Lint gate: baseline comparison, nearest-package, ecosystems, config override | Modified |
| `kit/plugins/git-agent/hooks.json` | Hook timeout raised to 480s | Modified |
| `kit/plugins/git-agent/.claude-plugin/plugin.json` | Explicit `hooks` key added | Modified |
| `kit/plugins/plan-agent/.claude-plugin/plugin.json` | Explicit `hooks` key added | Modified |
| `kit/plugins/skill-reviewer/.claude-plugin/plugin.json` | Explicit `hooks` key added | Modified |
| `.claude-plugin/marketplace.json` | Version bumps for three plugins | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | 4.14.0 entry | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Hook-registration fix entry | Modified |
| `kit/plugins/skill-reviewer/CHANGELOG.md` | Hook-registration fix entry | Modified |
| `kit/plugins/git-agent/README.md` | Ecosystems, config file, baseline behavior | Modified |
| `tests/plugins/test-lint-before-commit.sh` | Extended with four new fix sections | Modified |

## How it works

**Hook registration fix.** A controlled A/B on the installed git-agent confirmed the root cause: `hooks/hooks.json` at the plugin root is never auto-discovered — the only auto-discovered path is `hooks/hooks.json` under the plugin root, but `plugin.json` must also carry `"hooks": "./hooks.json"` for the runtime to register it. Without this key, `claude plugin details git-agent` reported `Hooks (0)`, meaning the lint gate had never run for any installed user on any surface. Adding the key brought the count to `Hooks (2)  UserPromptSubmit, PreToolUse`.

**Index-vs-HEAD baseline comparison.** The gate now materializes two detached worktrees — one at HEAD, one at the staged index — symlinks the host repo's dependency directory into both, runs the resolved check in each, and blocks only on `file:line:message` records present in the index run but absent at HEAD. If the worktrees cannot be created the gate falls back to whole-project blocking with a message, never to silent pass.

**Nearest-package resolution.** The package lookup now walks up from the payload's cwd to the git root, using the first directory whose manifest declares a matching script. This ensures a commit from `sub/pkg/` lints `sub/pkg/`, not the repo root.

**Ecosystem detection.** Built-in detection covers `pyproject.toml` (ruff, then flake8), `go.mod` (`go vet`), and `Cargo.toml` (`cargo clippy`), all using the same nearest-manifest walk and the same exit-127 and missing-toolchain guards as the Node path. A `.claude/lint-gate.json` config override replaces built-in detection entirely when present, so a project with a non-standard stack can name its own check commands.

**Timeout budget.** `PER_CHECK_TIMEOUT` was set to 120s for the primary run and 60s for the baseline, inside a hook timeout of 480s (up from 200s). A baseline timeout degrades to whole-project blocking, never to silent pass.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md)
