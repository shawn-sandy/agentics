# Formalize the merge? shorthand as a git-agent skill + prompt hook

> Add a `merge` skill to `git-agent` (check PR readiness, merge if green, otherwise surface status and ask) plus a `UserPromptSubmit` hook that routes the literal prompt `merge?` to it.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-merge-shorthand-skill.md](plans/add-merge-shorthand-skill.md)
**Type:** feature

## What shipped

- `git-agent:merge`, a skill that checks the current branch's PR and merges only when it is `MERGEABLE` with passing checks and the user approves (previously the behavior lived in a private, model-discretion memory note).
- A `UserPromptSubmit` hook, `hooks/merge-shorthand.py`, that matches `^\s*merge\?\s*$` case-insensitively and emits routing context; every other prompt is a silent no-op (an over-broad regex was the main risk).
- Safety rules: merges with `--match-head-commit <headRefOid>`, never passes `--delete-branch`.
- Hook wiring in `hooks.json`, a smoke test, and a `4.4.0` bump with CHANGELOG and README entries.
- The plan also retired the memory note to a pointer; that note is a machine-local file outside the repo, so it is not verified here.

> See the `v4.4.0` entry in [git-agent CHANGELOG](../kit/plugins/git-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/merge/SKILL.md` | Skill instructions | Created |
| `kit/plugins/git-agent/hooks/merge-shorthand.py` | UserPromptSubmit hook script | Created |
| `kit/plugins/git-agent/hooks.json` | Hook wiring (now also lists `PreToolUse` lint and scope guards) | Created |
| `tests/plugins/test-merge-shorthand.sh` | Smoke test | Created |
| `kit/plugins/git-agent/CHANGELOG.md` | `v4.4.0` entry | Modified |
| `kit/plugins/git-agent/README.md` | Skill and shorthand docs | Modified |
| `.claude-plugin/marketplace.json` | Version bump to 4.4.0 | Modified |

## How it works

`hooks/merge-shorthand.py` reads the hook JSON from stdin, matches the anchored regex, and prints an instruction to run the `git-agent:merge` skill. Any exception or missing/non-string `prompt` exits silently. `hooks.json` registers it under `UserPromptSubmit` via `${CLAUDE_PLUGIN_ROOT}` with a 5-second timeout.

`skills/merge/SKILL.md` has `allowed-tools: Bash(git *), Bash(gh *), Bash(glab *), Read, Grep, Glob, AskUserQuestion, ToolSearch, ExitPlanMode`. It requires `mergeable` to be `MERGEABLE`, asks for explicit approval even when green, merges with `gh pr merge <pr-url> --squash --match-head-commit <headRefOid>`, and states "Never pass `--delete-branch`".

Divergence: `hooks.json` has since gained `PreToolUse` entries (`lint-before-commit.py`, `scope-guard.py`) from later git-agent work.

## How to use it

Type `merge?` as the entire prompt, or invoke `/git-agent:merge`. Skill description: "Checks whether the branch's PR is ready and merges it when green. Runs the readiness gate and an approval prompt."

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8a8a392` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Shallow checkout; the original feature commit is not in the available history._

<!-- generated:end -->

## References

- Plan: [add-merge-shorthand-skill.md](plans/add-merge-shorthand-skill.md)
- Related docs: [git-agent how-to](guides/how-to/git-agent.md)
- Changelog: [git-agent CHANGELOG](../kit/plugins/git-agent/CHANGELOG.md) (v4.4.0)
