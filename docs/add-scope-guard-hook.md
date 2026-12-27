# Add a scope-guard hook for repo-wide formatters and bare stash pops

> Ship `git-agent/hooks/scope-guard.py`, a PreToolUse hook that blocks repo-wide formatter runs and index-less `git stash pop` before they execute.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-scope-guard-hook.md](plans/add-scope-guard-hook.md)
**Type:** feature

## What shipped

- `hooks/scope-guard.py`, a second `PreToolUse` hook on `Bash` in git-agent that blocks a formatter or linter run with `--write`/`--fix` and no path (or `.` as the path), and a `git stash pop`/`apply` with no stash reference (a hook is a gate the model cannot pass, unlike a rule in a personal `CLAUDE.md`).
- Package-script resolution for `npm`/`pnpm`/`yarn`/`bun`: an optional `run` token is stripped and the script is resolved against the nearest `package.json`, so `npm run fix:all` is judged by what it expands to.
- A cheap fast bail: non-Bash payloads, commands with no trigger token, and commands whose first token is not a runner, formatter, or `git` exit 0, so a blocked pattern inside a `git commit -m` message, `echo`, or `grep` is never refused.
- Exit-2 blocks with the rule and safe alternative on stderr (the stash message points at `git stash list`), plus a `.claude/no-scope-guard` opt-out mirroring `.claude/no-lint-gate`.
- Registration as a second command in the existing `Bash` matcher in `hooks.json` with a 10 s timeout, leaving the 480 s lint gate untouched.
- `tests/plugins/test-scope-guard.sh` and README documentation covering both rules, the opt-out, the desktop-app caveat (plugin hooks do not register there), and a `.claude/lint-gate.json` test-command example.
- git-agent 4.18.0 (the plan's "4.18.0 if 4.17.0 has landed" branch).

> See [CHANGELOG v4.18.0](../kit/plugins/git-agent/CHANGELOG.md#v4180--2026-08-14--a-scope-guard-for-repo-wide-formatters-and-bare-stash-pops) for the authoritative feature list.

## Files changed

| Path                                          | Role                                              | Status   |
| --------------------------------------------- | ------------------------------------------------- | -------- |
| `kit/plugins/git-agent/hooks/scope-guard.py`  | PreToolUse guard (Python)                         | Created  |
| `kit/plugins/git-agent/hooks.json`            | Hook registration: second command in Bash matcher | Modified |
| `kit/plugins/git-agent/README.md`             | Guard docs, opt-out, desktop caveat, lint-gate example | Modified |
| `kit/plugins/git-agent/CHANGELOG.md`          | v4.18.0 entry                                     | Modified |
| `tests/plugins/test-scope-guard.sh`           | Block, pass, and fast-bail assertions             | Created  |
| `.claude-plugin/marketplace.json`             | git-agent version bump                            | Modified |

## How it works

`hooks/scope-guard.py` reads the PreToolUse payload from stdin. `triggered()` and `is_candidate()` do the cheap pre-checks against `TRIGGERS` (`--write`, `--fix`, `stash`) and the first token, so the common path opens no file. `segments()` and `normalize()` split compound commands on `&&`, `||`, `;`, and pipes.

For `RUNNERS` (`npm`, `pnpm`, `yarn`, `bun`), `resolve_script()` drops an optional `run`/`run-script` word, then walks up from the payload's cwd (`walk_up`, bounded by the git root from `repo_root`) to find the first `package.json` declaring the script, and evaluates the script's value instead of the typed text. Missing manifests or unreadable JSON fall back to the typed text and never block. `evaluate()` recurses with a depth cap (`MAX_DEPTH = 3`). The code goes beyond the plan with `EXECUTORS` (`npx`, `pnpx`, `bunx`) and `dlx`/`exec` handling.

`formatter_violation()` blocks `FORMATTERS` (`prettier`, `biome`, `eslint`) with a `FIX_FLAGS` flag and no path or a `REPO_WIDE` path; `stash_violation()` blocks `STASH_VERBS` (`pop`, `apply`) without a reference. `message()` renders the block text and `main()` exits 2. The `.claude/no-scope-guard` file (`OPT_OUT`) disables every rule.

## How to use it

The hook runs automatically for every Bash call once git-agent is installed (CLI sessions only). To disable it in a repo, create `.claude/no-scope-guard`. To gate tests as well as lint, set `.claude/lint-gate.json`:

```json
{"commands": ["npm run lint", "npm test"]}
```

Test it with `bash tests/plugins/test-scope-guard.sh`.

## Commit history

| SHA       | Date       | Subject                                                                                      |
| --------- | ---------- | -------------------------------------------------------------------------------------------- |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-08-14 to 2026-08-14) returned nothing, so this is the unwindowed history for the plan file and shipped files; only one commit touches them in this checkout.

<!-- generated:end -->

## References

- Plan: [add-scope-guard-hook.md](plans/add-scope-guard-hook.md)
- Related docs: [fix-lint-gate-defects.md](plans/fix-lint-gate-defects.md)
- Changelog: [git-agent v4.18.0](../kit/plugins/git-agent/CHANGELOG.md#v4180--2026-08-14--a-scope-guard-for-repo-wide-formatters-and-bare-stash-pops)
