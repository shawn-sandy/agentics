# Add Plan Source to create-issue

> Adds a `plan` source to the `create-issue` skill and an optional tracking-issue step to `implementation-plan`, so a GitHub issue can be opened directly from a plan file.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-plan-source-to-create-issue.md](plans/add-plan-source-to-create-issue.md)
**Type:** feature

## What shipped

- Updated `git-agent/skills/create-issue/SKILL.md` to accept `--source plan:<path>` — extracts the issue title and body from a plan file's frontmatter and `## Objective` section.
- Added `git-agent/skills/create-issue/references/plan-issue.md` — reference doc covering the plan-to-issue field mapping and body template.
- Updated `plan-agent/skills/implementation-plan/SKILL.md` Step 8 to offer an optional tracking-issue creation via `create-issue --source plan:<path>`.
- Added `tests/plugins/test-create-issue-plan-source.sh` covering the new source option.
- Bumped `git-agent` to 3.12.0 and `plan-agent` to 2.22.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/create-issue/SKILL.md` | Adds `--source plan:` option | Modified |
| `kit/plugins/git-agent/skills/create-issue/references/plan-issue.md` | Plan-to-issue field mapping | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Adds tracking-issue step | Modified |
| `tests/plugins/test-create-issue-plan-source.sh` | Integration test | Created |
| `.claude-plugin/marketplace.json` | Version bumps for both plugins | Modified |

## How it works

`create-issue` previously required the user to specify a title and body manually or via `--source git-diff`. The `plan` source adds a third path: given a plan file, it reads the YAML frontmatter for `title` and `type`, reads `## Objective` for the issue body opener, and reads `## Steps` for a task-list block. These fields populate a standard issue template defined in `references/plan-issue.md`.

The integration with `implementation-plan` is opt-in: at the end of plan authoring (Step 8), the skill asks whether a tracking issue should be created. If the user confirms, it calls `create-issue --source plan:<resolved-path>` and includes the resulting issue URL in the plan frontmatter as `tracking-issue`.

This creates a lightweight link between the planning artifact (the `.md` file) and the issue-tracking artifact (the GitHub issue) without requiring a full GitHub Projects integration.

## How to use it

```
/git-agent:create-issue --source plan:docs/plans/my-plan.md
```

Or let `implementation-plan` offer it automatically at the end of a plan-authoring session. The created issue URL is recorded in the plan's frontmatter.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-plan-source-to-create-issue.md](plans/add-plan-source-to-create-issue.md)
