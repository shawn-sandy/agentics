# Add Pre-PR Adversarial Review

> Adds an adversarial self-review step to five git-agent flows so changes are stress-tested before a pull request is opened.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-pre-pr-adversarial-review.md](plans/add-pre-pr-adversarial-review.md)
**Type:** feature

## What shipped

- Updated `git-agent/skills/pr-agent/SKILL.md` to add Step 4.7 — adversarial diff review before the PR is created.
- Updated `git-agent/skills/ship/SKILL.md` with a `references/self-review.md` step that runs the same adversarial review in the ship flow.
- Updated `git-agent/skills/ship-autonomous/SKILL.md` to include the adversarial review step in the autonomous ship path.
- Updated `git-agent/agents/agent-pr.md` and `git-agent/agents/agent-ship.md` to surface review findings in the agent report.
- Bumped `git-agent` to 4.19.3 (patch — added a step without changing argument contracts).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | Adds Step 4.7 adversarial review | Modified |
| `kit/plugins/git-agent/skills/ship/SKILL.md` | Adversarial review step | Modified |
| `kit/plugins/git-agent/skills/ship/references/self-review.md` | Self-review reference doc | Created |
| `kit/plugins/git-agent/skills/ship-autonomous/SKILL.md` | Adversarial review in autonomous path | Modified |
| `kit/plugins/git-agent/agents/agent-pr.md` | Surfaces review findings | Modified |
| `kit/plugins/git-agent/agents/agent-ship.md` | Surfaces review findings | Modified |
| `.claude-plugin/marketplace.json` | Version bump to git-agent 4.19.3 | Modified |

## How it works

The adversarial review step runs after all pre-PR checks pass but before the PR is created. It asks the model to assume the role of a skeptical reviewer and argue against the diff: identifying edge cases, missing tests, naming issues, and logic errors that the author's perspective might have missed. Any finding rated HIGH or CRITICAL blocks the PR creation and prompts the author to address it; lower-severity findings are reported but do not block.

`references/self-review.md` encodes the review rubric — a checklist drawn from the most common review findings on this repo — so the adversarial pass has a consistent evaluation frame rather than generating open-ended critique.

The rationale: the most expensive review comments are the ones that require significant rework after a reviewer reads the PR. Catching these before the PR opens reduces round-trips and keeps the merge queue moving.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-pre-pr-adversarial-review.md](plans/add-pre-pr-adversarial-review.md)
