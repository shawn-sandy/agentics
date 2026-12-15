# Make Plan Status Flows Markdown-First

> Replaced frozen-string status contracts with Markdown checkbox flows throughout plan-agent, making status transitions human-readable and editable — shipped as plan-agent 2.20.0.

<!-- generated:start -->

**Status:** Shipped 2026-07-12  **Plan:** [make-plan-status-flows-md-first.md](plans/make-plan-status-flows-md-first.md)
**Type:** refactor

## What shipped

- Plan status transitions (`in-progress` → `completed`, etc.) are now expressed as Markdown checkbox flows in the plan file itself, rather than frozen string patterns matched by the skill.
- Retired the frozen-string contract style that required exact string matching; skills now read and update checkboxes in YAML frontmatter.
- `plan-status` skill updated to write `status: completed` by ticking off the final checkpoint in the plan body, making the status change traceable in the diff.
- Shipped as `plan-agent` 2.20.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/plan-agent/skills/plan-status/SKILL.md` | Markdown-first status update flow | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | v2.20.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent version bump | Modified |

## How it works

The previous status model relied on `plan-status` writing a fixed `status: <value>` string to frontmatter and matching the same string on the next read. This was fragile: a plan editor who reformatted the frontmatter or changed the casing could break the match.

The Markdown-first approach moves status semantics into the plan body. Each plan's `## Steps` section uses `- [x]` checkboxes; `plan-status` reads the ratio of checked to total steps and uses that to derive the status. When all steps are checked, it writes `status: completed` to frontmatter and records the date. This means a human editor can also mark a plan complete by ticking the final checkbox, and the skill will confirm it on the next run.

The frozen-string contracts (internal documentation of the expected string patterns) were removed since they had drifted from the actual skill code and provided no enforcement.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [make-plan-status-flows-md-first.md](plans/make-plan-status-flows-md-first.md)
