# Fix Lint Gate Defects

> Fixes four defects in git-agent's `lint-before-commit.py` gate: pre-existing failures blocking unrelated commits, monorepo package resolution, non-Node project support, and hook non-registration.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md)
**Type:** fix

## What shipped

- Fixed `git-agent/hooks/lint-before-commit.py` to compare the current lint output against a baseline rather than failing on any output — so pre-existing errors do not block commits that introduce no new failures.
- Fixed monorepo package resolution to find the nearest `package.json` to the committed paths, not always the repo root.
- Added Python, Go, and Rust project detection (looking for `pyproject.toml`/`setup.py`, `go.mod`, and `Cargo.toml` respectively) with per-ecosystem lint commands.
- Fixed hook registration: moved the `hooks.json` to the path Claude Code actually discovers, and confirmed `hooks` key registration in `plugin.json`.
- Bumped `git-agent` to include the fix.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/hooks/lint-before-commit.py` | Four defect fixes | Modified |
| `kit/plugins/git-agent/hooks/hooks.json` | Corrected hook registration path | Modified |

## How it works

**Pre-existing failures**: the hook now runs lint twice — once to capture a baseline at the start of the session and once before each commit. It diffs the two outputs; only lines that appear in the commit-time output but not the baseline are treated as new failures and block the commit. This is the only approach that works correctly across all linters regardless of output format.

**Monorepo resolution**: `repo_root()` now walks up from each staged file path to find the nearest `package.json` with a `scripts.lint` entry, instead of always reading the top-level `package.json`. This means a commit in `packages/api/` runs `packages/api/`'s lint script.

**Non-Node projects**: the hook gains a detection chain: `package.json` → Node (`npm run lint`); `pyproject.toml` or `setup.py` → Python (`ruff check` or `flake8`); `go.mod` → Go (`go vet ./...`); `Cargo.toml` → Rust (`cargo clippy`). Projects with none of these configured are logged as "no linter detected" and pass through cleanly.

**Hook non-registration**: Claude Code plugins discover `hooks.json` only at a path specified by `hooks` in `plugin.json`. Moving `hooks.json` and adding the `hooks` key to the manifest fixed silent no-op behaviour in every session that had `git-agent` installed.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md)
