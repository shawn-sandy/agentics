# Add Merge Shorthand Skill

> Formalizes the `merge?` conversational shorthand as a git-agent skill with a hook that intercepts the phrase and dispatches the full merge workflow.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-merge-shorthand-skill.md](plans/add-merge-shorthand-skill.md)
**Type:** feature

## What shipped

- Added `git-agent/skills/merge/SKILL.md` — the merge skill that runs the full pre-merge checklist, opens the PR, and reports status.
- Added `hooks/merge-shorthand.py` — a session hook that intercepts user messages containing `merge?` (case-insensitive, with optional punctuation) and dispatches to the merge skill.
- Updated `hooks.json` to register `merge-shorthand.py` on the `UserPromptSubmit` event.
- Added `tests/plugins/test-merge-shorthand.sh` to verify the hook fires and the skill runs end-to-end.
- Bumped `git-agent` to 4.4.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/merge/SKILL.md` | Merge skill instructions | Created |
| `kit/plugins/git-agent/hooks/merge-shorthand.py` | UserPromptSubmit hook | Created |
| `kit/plugins/git-agent/hooks/hooks.json` | Hook registration | Modified |
| `tests/plugins/test-merge-shorthand.sh` | Integration test | Created |
| `.claude-plugin/marketplace.json` | Version bump to git-agent 4.4.0 | Modified |

## How it works

Typing `merge?` at the end of any user message is a natural shorthand that many developers use when they want Claude to propose a merge. Without a registered hook, the assistant would interpret this as a question and potentially explain how to merge rather than actually doing it.

`merge-shorthand.py` intercepts the message on `UserPromptSubmit`, detects the pattern, and rewrites the prompt to invoke `git-agent:merge` with the current branch as argument. The merge skill then runs the standard git-agent merge checklist: verifying CI status, checking for unresolved review threads, confirming the branch is up to date, and finally creating or updating the PR.

## How to use it

Type `merge?` in any Claude Code session where `git-agent` is installed. The hook fires automatically and runs the merge workflow. The explicit command is also available:

```
/git-agent:merge                     # run the merge workflow explicitly
/git-agent:merge my-feature-branch   # specify a branch
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-merge-shorthand-skill.md](plans/add-merge-shorthand-skill.md)
