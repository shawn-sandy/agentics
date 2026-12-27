# Formalize the merge? shorthand as a git-agent skill + prompt hook

> Promotes the `merge?` shorthand from a private memory note into a `git-agent` skill with a deterministic `UserPromptSubmit` hook, making PR-readiness checking and merging reliable across all machines.

<!-- generated:start -->

**Status:** Shipped 2026-07-20 **Plan:** [add-merge-shorthand-skill](plans/add-merge-shorthand-skill.md)
**Type:** feature

## What shipped

- Created `kit/plugins/git-agent/skills/merge/SKILL.md` — PR readiness check → lint gate → explicit approval → merge with `--match-head-commit`
- Created `kit/plugins/git-agent/hooks/merge-shorthand.py` — `UserPromptSubmit` hook with anchored regex matching only `merge?`
- Created `kit/plugins/git-agent/hooks.json` — wires the hook script via `${CLAUDE_PLUGIN_ROOT}`
- Added `tests/plugins/test-merge-shorthand.sh` — 15 trigger/near-miss cases plus contract assertions
- Bumped `git-agent` to `4.4.0` in `marketplace.json` with CHANGELOG entry
- Updated `kit/plugins/git-agent/README.md` and CLAUDE.md plugin table row
- Retired the `feedback_merge_behavior` memory note body to a one-line pointer at `git-agent:merge`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/merge/SKILL.md` | Merge-readiness skill | Created |
| `kit/plugins/git-agent/hooks/merge-shorthand.py` | UserPromptSubmit hook script | Created |
| `kit/plugins/git-agent/hooks.json` | Hook wiring | Created |
| `tests/plugins/test-merge-shorthand.sh` | Smoke test | Created |
| `.claude-plugin/marketplace.json` | Version bump to 4.4.0 | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.4.0 entry | Modified |
| `kit/plugins/git-agent/README.md` | Merge skill and shorthand documentation | Modified |

## How it works

Typing `merge?` previously relied on a 50-day-old memory note (`feedback-merge-behavior`) for routing — model-discretion recall, invisible to other machines and unverifiable. The shipped approach separates the routing mechanism from the logic: the hook makes `merge?` deterministic, and the skill holds the reviewable, testable readiness contract.

The `UserPromptSubmit` hook script reads the incoming prompt JSON from stdin. It matches only the literal prompt `^\s*merge\?\s*$` (case-insensitive anchored regex) and emits `additionalContext` instructing Claude to run `git-agent:merge`. Every other prompt exits silently with code 0. The near-miss set — `merge` (no `?`), `please merge?`, `merge? now`, and prose containing "merge?" mid-sentence — is exercised by `test-merge-shorthand.sh` to confirm the regex does not over-fire.

The skill's readiness check runs `gh pr view --json state,mergeable,statusCheckRollup` (falling back to `gh pr list` when no PR exists for the branch). If the PR is `MERGEABLE` and all required checks pass, the skill runs the project's first non-`fix`, non-`watch` lint script before merging — skipping with a note when none exists, and stopping without auto-fixing when lint fails. Even with a clean lint result the skill presents the check summary and unresolved-thread count and asks for explicit merge approval via `AskUserQuestion`; green checks alone never authorize a merge.

Merge is performed with `gh pr merge --squash --match-head-commit <headRefOid>` — non-interactive and pinned to the commit that was verified, so commits that arrive after verification do not land silently. `--delete-branch` is never passed; branch deletion is a separate decision. The `hooks.json` file mirrors the `kit/plugins/plan-agent/hooks.json` wiring precedent, using `${CLAUDE_PLUGIN_ROOT}` and a short timeout.

## How to use it

```text
merge?
```

Or explicitly:

```text
/git-agent:merge
```

Checks PR readiness (MERGEABLE status, required checks, lint), presents a summary, and merges on explicit approval.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-merge-shorthand-skill](plans/add-merge-shorthand-skill.md)
