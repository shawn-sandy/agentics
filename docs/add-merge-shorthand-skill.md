# Formalize the merge? shorthand as a git-agent skill + prompt hook

> Add a `merge` skill to the `git-agent` plugin and a `UserPromptSubmit` hook that deterministically routes the literal prompt `merge?` to it.

<!-- generated:start -->

**Status:** Shipped 2026-07-20 **Plan:** [add-merge-shorthand-skill.md](plans/add-merge-shorthand-skill.md)
**Type:** feature

## What shipped

- A `git-agent:merge` skill that checks the branch's PR for merge readiness, merges only when it is `MERGEABLE` with passing checks and the user approves, and otherwise reports status and asks. (Replaces model-discretion recall from a private memory note.)
- Safety rules pinned in the skill: a local lint gate before merge with no auto-`--fix`, merging with `--match-head-commit <headRefOid>`, and never `--delete-branch`.
- A `UserPromptSubmit` hook script, `merge-shorthand.py`, matching only an anchored, case-insensitive `merge?` and staying silent on other prompts. (An over-broad regex would fire on ordinary prompts mentioning "merge".)
- `hooks.json` wiring via `${CLAUDE_PLUGIN_ROOT}`, mirroring the `plan-agent` precedent.
- `tests/plugins/test-merge-shorthand.sh` pinning the trigger boundaries and the skill's contract, plus a `4.4.0` bump, CHANGELOG entry, and README docs.

> See [CHANGELOG v4.4.0](../kit/plugins/git-agent/CHANGELOG.md#v440--2026-07-20--merge-shorthand-as-a-skill--prompt-hook) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/merge/SKILL.md` | Skill instructions: readiness check, lint gate, approval, merge | Created |
| `kit/plugins/git-agent/hooks/merge-shorthand.py` | `UserPromptSubmit` routing script | Created |
| `kit/plugins/git-agent/hooks.json` | Hook wiring | Created (now also wires other hooks) |
| `tests/plugins/test-merge-shorthand.sh` | Smoke test for hook and skill contract | Created |
| `kit/plugins/git-agent/CHANGELOG.md` | `v4.4.0` entry | Modified |
| `kit/plugins/git-agent/README.md` | Documents the skill and shorthand | Modified |
| `.claude-plugin/marketplace.json` | `git-agent` `4.3.0` → `4.4.0` | Modified |
| `CLAUDE.md` | Plan said to update a plugin-table row | Missing — no `git-agent` plugin table in the current file |
| `~/.claude/projects/.../memory/feedback_merge_behavior.md` | Memory note to reduce to a pointer | Outside the repo; not verifiable here |

## How it works

`kit/plugins/git-agent/skills/merge/SKILL.md` has `allowed-tools: Bash(git *), Bash(gh *), Bash(glab *), Read, Grep, Glob, AskUserQuestion, ToolSearch, ExitPlanMode` and the description "Checks whether the branch's PR is ready and merges it when green. Runs the readiness gate and an approval prompt. Use when the user asks "merge?" or if a PR is ready to merge." Its body requires `mergeable` to be `MERGEABLE`, and the final command uses `gh pr merge <pr-url> --squash --match-head-commit <headRefOid>`, with text explaining that the flag makes the merge fail rather than land commits that arrived after the check.

`kit/plugins/git-agent/hooks.json` registers the script under `UserPromptSubmit` with a 5-second timeout and `python3 "${CLAUDE_PLUGIN_ROOT}/hooks/merge-shorthand.py"`. It has since gained a `PreToolUse` Bash entry for `lint-before-commit.py`, and `kit/plugins/git-agent/hooks/` also holds `scope-guard.py`; those arrived after this plan.

The test file exercises the positive and near-miss prompts described in the plan; this doc did not re-run it.

## How to use it

Type `merge?` as the entire prompt, or invoke the skill directly:

```
merge?
/git-agent:merge
```

The skill also activates on "is this ready to merge"-style requests per its description.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_This clone's history begins 2026-08-30, so the original 4.4.0 commit is not visible._

<!-- generated:end -->

## References

- Plan: [add-merge-shorthand-skill.md](plans/add-merge-shorthand-skill.md)
- Related docs: [git-agent how-to guide](guides/how-to/git-agent.md); [proposal](proposals/formalize-merge-shorthand.md) (named in the plan; not checked for existence)
- Changelog: [git-agent v4.4.0](../kit/plugins/git-agent/CHANGELOG.md#v440--2026-07-20--merge-shorthand-as-a-skill--prompt-hook)
