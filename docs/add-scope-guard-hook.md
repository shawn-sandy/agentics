# Add a scope-guard hook for repo-wide formatters and bare stash pops

> Ship `git-agent/hooks/scope-guard.py`, a PreToolUse hook that blocks repo-wide formatter runs and index-less `git stash pop` before they execute, with package-script resolution for npm/pnpm/yarn/bun.

<!-- generated:start -->

**Status:** Shipped 2026-08-14 **Plan:** [add-scope-guard-hook.md](plans/add-scope-guard-hook.md)
**Type:** feature

## What shipped

- Added `scope-guard.py` PreToolUse hook with package-script resolution, formatter rule, and stash rule
- Registered the hook as a second command in the existing `Bash` matcher in `hooks.json`
- Added `test-scope-guard.sh` covering block, pass, script resolution, opt-out, and fast-bail assertions
- Documented both rules, the `.claude/no-scope-guard` opt-out, the desktop-app caveat, and a test-command lint-gate example in the git-agent README
- Bumped git-agent version and added a CHANGELOG entry

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/hooks/scope-guard.py` | PreToolUse guard: formatter and stash rules | Created |
| `kit/plugins/git-agent/hooks.json` | Second command in the existing Bash matcher | Modified |
| `kit/plugins/git-agent/README.md` | Guard docs, opt-out, desktop caveat, lint-gate test example | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Version entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent version bump | Modified |
| `tests/plugins/test-scope-guard.sh` | Block, pass, and fast-bail assertions | Created |

## How it works

The hook reads the PreToolUse payload from stdin and exits 0 immediately for any non-Bash tool call, for commands with no trigger tokens (`--write`, `--fix`, `stash`, or a package-runner prefix), and for commands whose first token is not itself a runner, formatter, or `git`. This first-token check prevents a commit message describing a blocked pattern from being refused — a false positive observed while authoring the plan.

For commands starting with `npm`, `pnpm`, `yarn`, or `bun`, the hook strips an optional `run` token and treats the next token as a script name. It walks up from the payload's cwd to the git root looking for the nearest `package.json` declaring that script, then matches against the script's resolved value rather than the typed command. This is what makes `npm run fix:all` catchable when `fix:all` expands to `prettier --write .` in `package.json` — a literal-text match would miss the actual incident command.

The formatter rule blocks when the resolved command invokes a formatter or linter with `--write` or `--fix` and either no path operand or `.` as the path. Commands naming any explicit path — `prettier --write src/` — pass through. The stash rule blocks `git stash pop` and `git stash apply` with no stash reference, and quotes `git stash list` in the block message so the user immediately knows the safe path.

Blocks exit 2 with a stderr message naming the command, the rule, and the safe alternative — exit 2 is the PreToolUse contract that returns the message to the model as actionable feedback. A `.claude/no-scope-guard` file at the repo root disables every rule silently.

The hook is registered as a second command in the existing `PreToolUse` Bash matcher in `hooks.json`, inheriting the manifest's `hooks` key added in 4.14.0. The existing `lint-before-commit.py` and its 480s timeout are unchanged.

## How to use it

The hook fires automatically when git-agent is installed in a CLI session. To disable in a specific repository, create `.claude/no-scope-guard` at its root.

```json
// .claude/lint-gate.json — also run tests before committing
{ "commands": ["npm run lint", "npm test"] }
```

Note: plugin hooks do not register in Claude Code desktop sessions; the guard is CLI-only enforcement.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-scope-guard-hook.md](plans/add-scope-guard-hook.md)
