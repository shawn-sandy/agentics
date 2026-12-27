# Create build-feature Skill

> Adds `build-feature` to plan-agent — a skill that turns a feature idea into a team-readable feature doc and a recommended breakdown into smaller, dependency-ordered plans.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [create-build-feature-skill.md](plans/create-build-feature-skill.md)
**Type:** feature

## What shipped

- Added `kit/plugins/plan-agent/skills/build-feature/SKILL.md` with the full workflow: a Tier 0 scale-down gate, frame-and-confirm step, tiered parallel research fan-out, facts-vs-decisions separation, and dual-deliverable convergence.
- Added `skills/build-feature/references/feature-doc-shape.md` — canonical section order and the sub-feature breakdown format.
- Bumped plan-agent to 9.2.0 (`MINOR` — new skill); updated `marketplace.json`, `CHANGELOG.md`, and `README.md`.
- Added `tests/plugins/test-build-feature.sh` and updated `tests/plugins/test-exitplanmode-guard.sh` to include the new skill.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-feature/SKILL.md` | Skill instructions | Created |
| `kit/plugins/plan-agent/skills/build-feature/references/feature-doc-shape.md` | Feature doc shape reference | Created |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.2.0 entry | Modified |
| `kit/plugins/plan-agent/README.md` | Documents build-feature | Modified |
| `.claude-plugin/marketplace.json` | Version bump to plan-agent 9.2.0 | Modified |
| `tests/plugins/test-build-feature.sh` | Structural smoke test | Created |
| `tests/plugins/test-exitplanmode-guard.sh` | Guard whitelist update | Modified |

## How it works

`build-feature` is a sibling to `build-proposal` — a proposal answers "should we?"; a feature doc answers "what are we building, and how does it split into plans?". Repurposing `build-proposal` was considered and rejected: it is load-bearing for three other skills (`build`, `implementation-plan`, and `prompt`), and a repurpose would have been a MAJOR version bump.

The Tier 0 gate is the key difference from the sibling: a small, already-clear feature routes straight to `/plan-agent:implementation-plan` with no artifact written. For Tier 1/2 features, the skill runs a parallel research fan-out (codebase Agent + web fetch), converges on the feature doc written to `docs/features/<slug>.md`, and produces per-sub-feature saved prompts at convergence — not per round, to avoid stale intermediate files.

Sub-plan generation is recommend-only: the skill writes paste-ready `/plan-agent:implementation-plan` prompts but never invokes planning on the user's behalf. The breakdown stays advisory until the user confirms.

## How to use it

The skill auto-activates when the user describes a feature idea or asks to "break this feature into plans". It can also be invoked directly:

```
/plan-agent:build-feature "add pagination to the user list"
/plan-agent:build-feature "redesign the onboarding flow" --tier 1
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [create-build-feature-skill.md](plans/create-build-feature-skill.md)
