# Developer Guide: The `implementation-plan` Skill

> A reference guide to how plan-agent's `implementation-plan` skill turns an objective, an issue, or a markdown draft into a single self-contained HTML plan — and optionally drives the implementation to "completed."

<!-- generated:start -->

**Status:** Shipped 2026-09-20 **Plan:** [document-implementation-plan-skill](plans/guides/document-implementation-plan-skill.md)
**Type:** docs

## What shipped

- Authored a developer reference guide documenting the `implementation-plan` skill sourced from `plan-agent` v2.8.3
- Documented the three input modes (issue ref, `.html` revision, `.md` conversion, plain objective) and how they are classified
- Documented the full 12-step workflow including the Self-bootstrap, Clarify, Create, Rename, Align, Interview, Tests, Status, Open, and Implement/Exit steps
- Documented the three machine-readable prompts (`implement`, `goal`, `workflow`) generated per plan
- Documented the status triple (`html[data-status]`, `<meta name="plan-status">`, visible badge) and how it is kept in sync
- Documented the two test tiers (Tier 1 code-touching, Tier 2 non-code) and how tier is determined
- Documented the Step 8 Implement-now gates: acceptance-criteria, end-to-end verification (max 3 attempts), and completion-checklist
- Documented the Scope Constraint — the skill writes plan documents, never source code, except through explicit user consent at Step 8
- Added a 12-step verification protocol for auditing the guide's claims against the live tree
- Added a Quick Reference summary block and cross-reference table

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `docs/plans/guides/document-implementation-plan-skill.md` | Source guide document | Created |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Primary reference (read, not modified) | Modified |
| `kit/plugins/plan-agent/hooks/validate-plan-filename.py` | Filename-enforcement hook described in §9 | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.html` | HTML starter described in §4 | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |

## How it works

The guide was authored by reading the SKILL.md source at plan-agent 2.8.3 and cross-checking every claim — paths, frontmatter fields, workflow steps, flags — against the working tree rather than from memory. This distinguishes it from a summary: each table row, code block, and decision criterion is confirmed against an actual file.

The guide opens with the core guarantee in one sentence: the skill produces a single `.html` plan file and never writes source code until the user explicitly says so. Everything else unpacks that sentence. The "What it is" section quotes the SKILL.md frontmatter verbatim because two facts in that frontmatter (`model: opus` and `ExitPlanMode` in `allowed-tools`) carry operational weight that prose would lose.

The "Why it exists" section reads the git history of SKILL.md as a feature ledger: each commit added structure to the HTML file or made the resolution rules (save location, filename) more deterministic. The throughline explains why the design looks the way it does: plan mode forces markdown output, so the skill bootstraps itself out of plan mode first; and plans are not implementations, so the Scope Constraint is absolute by default.

The "How it works structurally" section maps the workflow as a fixed-order step sequence, distinguishing numbered steps (always run) from lettered conditional inserts (Step 0.5 for issue ingestion, Steps 0b/5b for explore and interview). The three machine-readable prompts and the status triple are covered here because they are the outputs downstream tooling — the gallery, the hook, the implement prompt — depends on.

The decision-criteria section covers the four decision points that shape any given run: which input mode applies, which flags apply, which test tier (Tier 1 code-touching vs Tier 2 non-code), and which interview depth (1–3 rounds based on plan scope and UI signals). The "Operational script" section then walks the one place the Scope Constraint lifts — Step 8's Implement-now branch — including the three mandatory gates and the specific do-not-do list.

The guide closes with a maintenance section that names which parts of SKILL.md should trigger an update to the guide, and a 7-step verification protocol with concrete commands.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [document-implementation-plan-skill](plans/guides/document-implementation-plan-skill.md)
