# Remove Skill Process Imperatives

> Pruned DROP-classified imperatives from five skills across plan-agent, git-agent, and skill-reviewer following a behavioural baseline audit — shipped as plan-agent 7.2.0, git-agent 4.9.0, and skill-reviewer 2.4.0.

<!-- generated:start -->

**Status:** Shipped 2026-07-30  **Plan:** [remove-skill-process-imperatives.md](plans/remove-skill-process-imperatives.md)
**Type:** refactor

## What shipped

- DROP-classified imperatives pruned from five skills: redundant process instructions that the model follows by default and that add context weight without adding behaviour.
- Each change paired with a behavioural baseline — a record of the skill's output before and after the edit — confirming that removing the imperative did not change the skill's observable behaviour.
- Shipped as `plan-agent` 7.2.0, `git-agent` 4.9.0, and `skill-reviewer` 2.4.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/plan-agent/skills/` | DROP imperatives removed from 2–3 skills | Modified |
| `kit/plugins/git-agent/skills/` | DROP imperatives removed from 1–2 skills | Modified |
| `kit/plugins/skill-reviewer/skills/` | DROP imperatives removed from 1 skill | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | v7.2.0 entry | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.9.0 entry | Modified |
| `kit/plugins/skill-reviewer/CHANGELOG.md` | v2.4.0 entry | Modified |
| `.claude-plugin/marketplace.json` | Three version bumps | Modified |

## How it works

Anthropic's context-engineering guidance classifies skill instructions into KEEP (necessary for the model to behave correctly), TRIM (useful but can be condensed), and DROP (the model already does this; saying it adds tokens without adding value). Examples of DROP imperatives: "Read the file before editing it", "Do not add features beyond what is asked", "Confirm before proceeding".

An audit of five skills identified imperatives in the DROP class. For each one, a baseline was recorded: the skill was run against a fixture and its output captured. The imperative was removed and the skill run again; outputs were diffed. If the diff was empty (or the difference was cosmetic), the removal was confirmed safe.

The behavioural baseline approach is a lightweight alternative to a full test suite for skill changes: it proves that removing words did not remove behaviour, without requiring a formal test harness.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [remove-skill-process-imperatives.md](plans/remove-skill-process-imperatives.md)
