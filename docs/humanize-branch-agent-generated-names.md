# Humanize Branch Agent Generated Names

> Replaced cryptic auto-generated branch names with verb-led human-readable phrases and raised the length budgets — shipped as git-agent 3.11.1.

<!-- generated:start -->

**Status:** Shipped 2026-07-11  **Plan:** [humanize-branch-agent-generated-names.md](plans/humanize-branch-agent-generated-names.md)
**Type:** fix

## What shipped

- Branch names now follow a `verb-target` kebab-case phrase pattern (e.g. `add-dark-mode-toggle`, `fix-login-redirect`) rather than random adjective-noun slugs.
- Length budgets raised: short names from 49 → 60 chars, medium from 60 → 72 chars, component names from 30 → 60 chars.
- The naming rules are applied by `branch-agent` before creating or suggesting a branch, with the same rules enforced by `plan-hygiene.md` for plan filenames.
- Shipped as `git-agent` 3.11.1.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/git-agent/skills/branch-agent/SKILL.md` | Naming rules and length budgets | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v3.11.1 entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent version bump | Modified |

## How it works

The `branch-agent` skill generates or validates a branch name when creating a new branch. Previously it used a random `adjective-noun-id` pattern (the Claude Code default) for auto-generated names. This plan replaced that with a `verb-target` derivation: the verb comes from the type of change (add, fix, refactor, remove, update) and the target from the primary noun in the task description.

The old length budgets were inherited from an early version of the skill and predated multi-word descriptive names. The new budgets allow names like `add-documenting-plans-skill-to-plan-agent` (45 chars) to fit without truncation.

The same naming convention is enforced in `.claude/rules/plan-hygiene.md` for plan files, so branch names and plan filenames now follow a consistent pattern. The `plan-hygiene` rule was updated in the same PR to reference the new budgets.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [humanize-branch-agent-generated-names.md](plans/humanize-branch-agent-generated-names.md)
