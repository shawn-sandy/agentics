# Make the commit lint gate trustworthy in every repo it lands in

> Fix four defects in git-agent's `lint-before-commit.py` gate: blocking on pre-existing failures, linting the wrong package, ignoring non-Node projects, and never registering its hook.

<!-- generated:start -->

**Status:** Shipped 2026-08-10 **Plan:** [fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md)
**Type:** fix

## What shipped

- Baseline comparison: the gate now blocks only on failures a commit introduces, comparing HEAD against the staged index in two detached worktrees (an unusable baseline falls back to whole-project blocking, never to skipping).
- Nearest-package resolution: the walk from the commit's cwd up to the git root uses the first manifest declaring a matching script, so monorepo subpackages lint themselves.
- Ecosystem detection for `pyproject.toml` (ruff, then flake8), `go.mod` (`go vet`), and `Cargo.toml` (`cargo clippy`).
- `.claude/lint-gate.json` config override, which replaces built-in detection outright; `.claude/no-lint-gate` still disables everything.
- Hook registration fix: probing showed a root-level `hooks.json` is never read unless the manifest declares it, so `"hooks": "./hooks.json"` was added to the manifests of git-agent, plan-agent, and skill-reviewer (the gate had never run for installed users on any surface). The hook timeout was raised to cover the baseline run.
- Test file extended past the original 38 checks.

> See [git-agent CHANGELOG v4.14.0](../kit/plugins/git-agent/CHANGELOG.md) (and plan-agent 9.1.1, "the plugin's hooks actually register") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/hooks/lint-before-commit.py` | PreToolUse lint gate | Modified |
| `kit/plugins/git-agent/hooks.json` | Hook registration (480 s timeout on the gate) | Modified |
| `kit/plugins/git-agent/.claude-plugin/plugin.json` | Manifest with explicit `hooks` key | Modified |
| `kit/plugins/plan-agent/.claude-plugin/plugin.json` | Manifest with explicit `hooks` key | Modified |
| `kit/plugins/skill-reviewer/.claude-plugin/plugin.json` | Manifest with explicit `hooks` key | Modified |
| `.claude-plugin/marketplace.json` | Version bumps | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Hook-registration entry (9.1.1) | Modified |
| `kit/plugins/skill-reviewer/CHANGELOG.md` | Hook-registration entry | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Gate rewrite entry (v4.14.0) | Modified |
| `kit/plugins/git-agent/README.md` | Ecosystems, config, baseline docs | Modified |
| `tests/plugins/test-lint-before-commit.sh` | Gate test | Modified |

## How it works

The hook fires on `Bash` and bails on a non-commit command before touching the filesystem. For a commit it resolves the check (config file first, then nearest Node/Python/Go/Rust manifest), runs it against a worktree at the staged index, and on failure runs it again at HEAD, normalising output to `file:line:message` sets; only records new in the index block. Dependency directories are symlinked into both worktrees, with the accepted limitation that a staged dependency change is not reflected on the HEAD side.

Divergence: the plan listed `plan-interview` among the manifests to edit, but that plugin has since been removed from the marketplace (its source is absent), so only three manifests carry the key. The plan's desktop-app probe was superseded by `claude plugin details`, which showed `Hooks (0)` before and `Hooks (2)` after.

## How to use it

The gate runs automatically as a `PreToolUse` hook once git-agent is installed. To override it:

```text
.claude/lint-gate.json   # name your own check commands
.claude/no-lint-gate     # disable the gate
```

Test with `bash tests/plugins/test-lint-before-commit.sh`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `e77d957` | 2026-09-02 | test(git-agent): stop a real ruff shadowing the flake8 fallback case (#616) |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md)
- Changelog: [git-agent CHANGELOG](../kit/plugins/git-agent/CHANGELOG.md), [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md)
