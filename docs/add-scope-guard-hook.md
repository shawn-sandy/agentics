# Add a scope-guard hook for repo-wide formatters and bare stash pops

> Ship `git-agent/hooks/scope-guard.py`, a PreToolUse hook that blocks repo-wide formatter runs and index-less `git stash pop` before they execute.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-scope-guard-hook.md](plans/add-scope-guard-hook.md)
**Type:** feature

## What shipped

- `hooks/scope-guard.py`, a second `PreToolUse` command on the `Bash` matcher in git-agent. It blocks a formatter or linter run with `--write` or `--fix` and no path (or a repo-wide path such as `.`), and blocks `git stash pop` / `git stash apply` with no explicit stash reference. Only these two patterns have a recorded incident, so no others are blocked (the plan deliberately excluded `rm`, `curl`, `git reset --hard` and `git checkout -- .`).
- Package-script resolution: `npm`/`pnpm`/`yarn`/`bun` invocations, with or without `run`, are resolved against the nearest `package.json` so that `npm run fix:all` is judged by what the script runs, not by its typed name.
- A fast bail for non-Bash payloads, commands with no trigger token, and commands whose first token is not a runner, formatter or `git`. A `git commit -m` message that merely mentions a blocked command is therefore not refused.
- Blocks exit 2 with the rule and the safe alternative on stderr, and `.claude/no-scope-guard` at the repo root disables the guard.
- A second `hooks.json` entry with a 10-second timeout, leaving the lint gate's 480-second budget unchanged.
- README documentation of both rules, the opt-out, the desktop-app caveat (plugin hooks are not registered in desktop sessions) and a `.claude/lint-gate.json` example naming a test command.
- `tests/plugins/test-scope-guard.sh` covering blocks, passes, resolution, opt-out and fast bail.

> See [CHANGELOG v4.18.0](../kit/plugins/git-agent/CHANGELOG.md) (2026-08-14) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/hooks/scope-guard.py` | PreToolUse guard | Created |
| `kit/plugins/git-agent/hooks.json` | Hook registration (second command on the `Bash` matcher) | Modified |
| `kit/plugins/git-agent/README.md` | Guard rules, opt-out, desktop caveat, lint-gate test example | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.18.0 entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent version bump | Modified |
| `tests/plugins/test-scope-guard.sh` | Block, pass and fast-bail assertions | Created |

All six paths exist at their planned locations. The `marketplace.json` bump was not re-checked beyond the CHANGELOG heading naming v4.18.0.

## How it works

`scope-guard.py` reads the PreToolUse payload from stdin. Module-level constants define the surface: `RUNNERS` (`npm`, `pnpm`, `yarn`, `bun`), `EXECUTORS` (`npx`, `pnpx`, `bunx`), `FORMATTERS` (`prettier`, `biome`, `eslint`), `FIX_FLAGS` (`--write`, `--fix`), `REPO_WIDE` (`.`, `./`, `..`, `../`), `STASH_VERBS` (`pop`, `apply`) and `TRIGGERS`. A `triggered()` pre-check does the cheap bail, because the hook runs on every Bash call in every repo that installs git-agent.

For runner commands it strips an optional `run` token (the code also accepts `run-script`) and looks up the script in the nearest manifest. A missing manifest or script never blocks on its own. The code walks at most `MAX_DEPTH = 3` levels. The plan did not specify this bound. It also splits compound commands on `SEPARATORS` and skips git's value-taking options such as `-C`.

The opt-out file is `.claude/no-scope-guard`, which mirrors the lint gate's own `.claude/no-lint-gate`. In `hooks.json` the guard is registered after `lint-before-commit.py` in the same matcher, so a `git commit` still reaches the lint gate.

## How to use it

No invocation is needed. The hook runs automatically on Bash tool calls in the CLI once git-agent is installed. It does not run in desktop sessions.

```text
npm run fix:all            # blocked when the script resolves to `prettier --write .`
prettier --write src/      # allowed
git stash pop              # blocked; run `git stash list` first
git stash pop stash@{2}    # allowed
```

To disable it for a repo, create `.claude/no-scope-guard`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_Only one commit touches the plan file and the shipped paths in this repository's available history, and its subject does not describe this feature._

<!-- generated:end -->

## References

- Plan: [add-scope-guard-hook.md](plans/add-scope-guard-hook.md)
- Changelog: [git-agent CHANGELOG v4.18.0](../kit/plugins/git-agent/CHANGELOG.md)
