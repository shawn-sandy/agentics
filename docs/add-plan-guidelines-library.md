# Add Plan Guidelines Library

> Ships a guidelines library for markdown-first implementation-plan authoring, giving the `implementation-plan` skill a set of reference documents it consults when drafting plans.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-plan-guidelines-library.md](plans/add-plan-guidelines-library.md)
**Type:** feature

## What shipped

- Added four guideline documents under `kit/plugins/plan-agent/guidelines/`: `writing-style.md`, `section-catalog.md`, `step-patterns.md`, and `anti-patterns.md`.
- Rewrote `implementation-plan/SKILL.md` to reference the guidelines library at authoring time, consulting each document when composing plan sections.
- Updated `reference/SKELETON.md` to match the guidelines' section definitions.
- Updated smoke tests to verify the new section structure.
- Bumped plan-agent to 2.19.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/guidelines/writing-style.md` | Writing style guide for plans | Created |
| `kit/plugins/plan-agent/guidelines/section-catalog.md` | Canonical section definitions | Created |
| `kit/plugins/plan-agent/guidelines/step-patterns.md` | Step authoring patterns | Created |
| `kit/plugins/plan-agent/guidelines/anti-patterns.md` | Common anti-patterns to avoid | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Rewrite — references guidelines library | Modified |
| `kit/plugins/plan-agent/reference/SKELETON.md` | Updated to match section catalog | Modified |
| `.claude-plugin/marketplace.json` | Version bump to plan-agent 2.19.0 | Modified |

## How it works

Before this change, `implementation-plan` authoring relied entirely on the model's general knowledge of what a good plan looks like. The guidelines library encodes the opinions that have emerged from real usage in this repo: how steps should be scoped, which sections are required vs optional, what anti-patterns to avoid (e.g., steps that mix authoring and implementation, overly long "Why:" rationales), and a consistent writing style.

At authoring time the skill reads each guideline file from `guidelines/` and uses them as constraints during drafting. Because the files are discrete and named, they can be updated independently without touching the skill itself.

`section-catalog.md` is the canonical reference for which `##` sections are allowed and what they mean. `SKELETON.md` was updated to match it, so plan templates stay in sync.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-plan-guidelines-library.md](plans/add-plan-guidelines-library.md)
