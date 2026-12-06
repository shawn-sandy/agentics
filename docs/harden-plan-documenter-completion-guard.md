# Harden Plan-Documenter Completion Guard

> Tighten the status-checking gates in the plan-documenter agent and documenting-plans skill to reject non-completed plans in all edge cases, with no behavioral regressions.

<!-- generated:start -->

**Status:** Shipped 2026-08-27 **Plan:** [harden-plan-documenter-completion-guard](plans/harden-plan-documenter-completion-guard.md)
**Type:** feature

## What shipped

- Switched the plan-documenter agent from a fixed-line read to delimiter-based frontmatter reading (read until closing `---` rather than the first 10 lines)
- Added explicit frontmatter-boundary and casing rules: parse only between `---` delimiters, require lowercase `status: completed`, skip files without frontmatter delimiters
- Added edge-case documentation to the agent: no YAML frontmatter → skip, non-standard casing → skip, `status:` in body text → ignore
- Added a frontmatter-boundary clarification to the documenting-plans skill: extract the YAML block between `---` delimiters; treat status as absent when no delimiters exist
- Removed the undocumented `--overwrite` flag from the agent's Step 5 skill invocation

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/agents/plan-documenter.md` | Batch agent with Steps 1–3 and Edge Cases hardened | Modified |
| `kit/plugins/plan-agent/skills/documenting-plans/SKILL.md` | Single-plan skill with Step 2 clarified | Modified |

## How it works

Both components already gated on `status: completed` before this change. The double-gate design — the batch agent filters first, the skill double-checks — was sound. What was missing was precision around *how* that gate was evaluated, leaving three ambiguous edge cases.

The first ambiguity was the read window. The plan-documenter agent's Step 2 originally read "the first 10 lines." A plan with a long frontmatter block (more than 10 lines) would have its `status:` line outside the read window, causing the agent to silently treat it as absent and skip the plan. The fix switches to reading until the closing `---` delimiter regardless of how many lines that takes.

The second ambiguity was boundary detection. Reading between delimiters stops a false positive: a `status: completed` sentence in the body text of a plan — say, in a "Completion Report" section — would no longer be mistaken for the frontmatter field. The rule is now explicit: parse only the YAML block between the opening and closing `---` markers.

The third ambiguity was casing. The documented format is `status: completed` in lowercase, but nothing prevented a plan authored with `Status: Completed` from slipping through on a case-insensitive string match. The fix documents the canonical lowercase form as the only accepted form, which also covers `status: Completed` and `STATUS: completed`.

The `--overwrite` flag removal is a cleanup. The agent pre-filters already-documented plans in Step 3, so the flag did nothing. Its presence was misleading because the skill has no such argument.

Plans without frontmatter delimiters are silently skipped by the batch agent with no fallback to `plan-status`. This is the documented and accepted trade-off: batch runs are fast and unambiguous; a plan without frontmatter that is actually complete remains undocumented until someone runs `plan-status` on it manually.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [harden-plan-documenter-completion-guard](plans/harden-plan-documenter-completion-guard.md)
