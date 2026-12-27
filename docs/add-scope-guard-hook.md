# Add a scope-guard hook for repo-wide formatters and bare stash pops

> Ships `scope-guard.py`, a PreToolUse hook for the git-agent plugin that blocks repo-wide formatter runs and index-less `git stash pop` before they execute.

<!-- generated:start -->

**Status:** Shipped 2026-08-27 **Plan:** [add-scope-guard-hook.md](plans/add-scope-guard-hook.md)
**Type:** feature

## What shipped

- Added `kit/plugins/git-agent/hooks/scope-guard.py`, a PreToolUse hook that fires on every Bash call and blocks two patterns with recorded incidents: repo-wide formatter invocations and bare `git stash pop`/`apply`.
- Implemented package-script resolution — before matching, the hook walks up from the payload's cwd to the git root, reads the nearest `package.json`, and resolves `npm run <script>` to its value, so `npm run fix:all` is caught even though the dangerous text is in the manifest, not the command.
- Added the formatter rule: blocks any formatter or linter invoked with `--write` or `--fix` and either no path or `.` as the path; explicit paths like `src/` or `kit/plugins/git-agent` are never blocked.
- Added the stash rule: blocks `git stash pop` and `git stash apply` with no stash reference; `stash@{N}` explicit form passes, and the block message quotes `git stash list` as the first remediation step.
- Added a fast bail path that exits 0 immediately for non-Bash payloads, commands with no trigger tokens, and patterns appearing inside `git commit -m` messages, `echo`, or `grep` arguments — only an actual invocation is blocked.
- Added `.claude/no-scope-guard` opt-out checked at the repo root before any rule runs, mirroring the existing `.claude/no-lint-gate` escape hatch.
- Registered the hook as a second command in the existing `PreToolUse` Bash matcher in `hooks.json`, leaving `lint-before-commit.py` and its 480s timeout unchanged.
- Added `tests/plugins/test-scope-guard.sh` covering block, pass, script resolution, opt-out, non-Bash payload, and no-trigger-token fast bail.
- Documented both rules, both escape hatches, the desktop-app caveat (plugin hooks do not register in Claude Code desktop sessions), and a `.claude/lint-gate.json` test-command example in the README.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/git-agent/hooks/scope-guard.py` | PreToolUse hook — formatter and stash guard | Created |
| `kit/plugins/git-agent/hooks.json` | Hook manifest — adds scope-guard to the Bash matcher | Modified |
| `kit/plugins/git-agent/README.md` | User docs — rules, opt-out, desktop caveat, test-command example | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Version entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent version bump | Modified |
| `tests/plugins/test-scope-guard.sh` | Smoke test — block/pass assertions and script resolution | Created |

## How it works

When any Bash tool call fires in a session that has git-agent loaded, `hooks.json` dispatches `scope-guard.py` as the second command in the PreToolUse matcher alongside the existing `lint-before-commit.py`. The hook reads the PreToolUse JSON payload from stdin and immediately exits 0 for any tool that is not Bash, or for any Bash command whose text carries none of the trigger tokens (`--write`, `--fix`, `stash`, or a package-runner prefix).

For commands that pass the token check, the hook inspects the first token. If it is not a runner (`npm`, `pnpm`, `yarn`, `bun`), a formatter (`prettier`, `biome`, `eslint`, `stylelint`), or `git`, the hook exits 0 — a pattern inside a commit message, a `grep`, or an `echo` never matches because those commands' first tokens are never in the trigger set.

Package-script resolution runs when the first token is a runner. The hook strips an optional `run` token (so `yarn fix:all` and `yarn run fix:all` are treated identically), treats the next token as the script name, and walks up the directory tree from the payload's `cwd` to the git root to find the first `package.json` that declares that script. The resolved value is what the formatter rule matches against, not the original command. A missing manifest, unreadable JSON, or absent script resolves to the typed text and never causes a block on its own.

The formatter rule fires when the resolved command invokes a formatter or linter with `--write` or `--fix` and either no path operand or `.` as the operand. Commands with an explicit path — `prettier --write src/app.ts`, `eslint --fix kit/plugins/git-agent` — always pass. The stash rule fires for `git stash pop` or `git stash apply` with no stash reference argument; `git stash pop stash@{2}` passes.

Blocks exit with code 2 and write the rule name and the safe alternative to stderr. Exit code 2 is the PreToolUse contract that returns the message to the model as actionable feedback rather than a bare failure. The opt-out file `.claude/no-scope-guard` at the repo root is checked before any rule runs; its presence silences all guards for that repo.

The hook runs in every CLI session that has git-agent installed. Plugin `hooks.json` files are not registered in Claude Code desktop sessions, so the desktop fallback remains the CLAUDE.md rules documented in the README.

## How to use it

The hook fires automatically on every Bash call when git-agent is loaded. No invocation is needed.

To disable in a repo: `touch .claude/no-scope-guard`

To verify registration: `claude plugin details git-agent` — the PreToolUse entry should list two commands.

To test with a known-block: in a terminal CLI session with git-agent loaded, run `npm run fix:all` in a repo whose script is `prettier --write .` and confirm the tool call is refused with the guard's message.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-scope-guard-hook.md](plans/add-scope-guard-hook.md)
- Related docs: [docs/plans/fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md) — the A/B that established plugins need an explicit `hooks` manifest key
