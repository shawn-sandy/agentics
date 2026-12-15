# Create the build-feature skill

> Add `build-feature` to plan-agent (9.2.0): a new skill that turns a feature idea into a team-readable feature doc and a recommended breakdown into dependency-ordered sub-plans.

<!-- generated:start -->

**Status:** Shipped 2026-08-12 **Plan:** [create-build-feature-skill.md](plans/create-build-feature-skill.md)
**Type:** feature

## What shipped

- Added `kit/plugins/plan-agent/skills/build-feature/SKILL.md` — the new skill with frontmatter contract, tier-triage workflow, and dual-deliverable convergence
- `references/feature-doc-shape.md` — canonical section order and sub-feature breakdown format
- Tier 0 scale-down gate: a small, already-clear feature routes directly to `/plan-agent:implementation-plan` with no artifact written
- Dual deliverable: a feature doc at `docs/features/<slug>.md` plus per-sub-feature saved prompts authored via `plan-agent:prompt`
- Sub-plan breakdown is recommend-only — plan generation stays a separate user-initiated step
- `build-proposal` shipped byte-identical (unchanged)
- plan-agent bumped to 9.2.0 in `.claude-plugin/marketplace.json`
- `tests/plugins/test-build-feature.sh` — structural smoke test mirroring `test-build-proposal.sh`
- `tests/plugins/test-exitplanmode-guard.sh` updated to whitelist the new SKILL.md

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-feature/SKILL.md` | Skill: frontmatter, workflow, dual-deliverable convergence | Created |
| `kit/plugins/plan-agent/skills/build-feature/references/feature-doc-shape.md` | Canonical feature-doc section order and sub-feature format | Created |
| `tests/plugins/test-build-feature.sh` | Structural smoke test | Created |
| `.claude-plugin/marketplace.json` | plan-agent bumped to 9.2.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.2.0 entry | Modified |
| `kit/plugins/plan-agent/README.md` | Components table row and build-feature section | Modified |
| `tests/plugins/test-exitplanmode-guard.sh` | New SKILL.md added to guard whitelist | Modified |

## How it works

**Frontmatter contract.** The SKILL.md carries `name: build-feature` with trigger phrases ("feature doc", "break this feature into plans") that share no phrase with `build-proposal`'s should-we trigger, keeping model-invocation activation disjoint between the two siblings. The `argument-hint` is `<feature idea> [--dir <path>] [--tier 0|1|2]`.

**Tier triage.** The workflow opens with a Tier 0 scale-down gate: a single-surface, already-clear feature routes straight to `/plan-agent:implementation-plan` with no feature doc written. Tier 1 and 2 runs proceed through the full loop — frame-and-confirm gate, parallel research fan-out (codebase Agent before first web fetch), and facts-vs-decisions separation with recommendation-first questions — converging on the feature doc.

**Dual-deliverable convergence.** The feature doc ends with a Sub-feature breakdown section where each sub-feature carries rationale, an S/M/L size, dependency order, and a paste-ready `/plan-agent:implementation-plan` prompt. Only at convergence (never per round) does the skill write each sub-feature's saved prompt under `<prompts-dir>/feature-<slug>-<sub-slug>.md` by delegating to `plan-agent:prompt` with explicit `--out` and `--answers-gathered` flags. The skill never invokes `implementation-plan` itself on Tier 1/2 runs.

**Reference file split.** `references/feature-doc-shape.md` holds the canonical section order and the paste-ready prompt template, keeping the SKILL.md body under 500 lines — the same pattern `build-proposal` uses with its `artifact-shape.md` reference.

**Tests.** `test-build-feature.sh` asserts the SKILL.md frontmatter contract (name, model, no `disable-model-invocation`), the allowed-tools set, the three-part ≤200-char description, the reference file, marketplace registration above `origin/main`, and the Tier 0 routing line. `test-exitplanmode-guard.sh` was extended to include the new skill path.

## How to use it

```text
/plan-agent:build-feature <feature idea>
/plan-agent:build-feature "user authentication with OAuth" --tier 1
```

A Tier 0 feature (small and already clear) produces only a prompt to paste into `implementation-plan`. A Tier 1 or 2 feature produces a feature doc at `docs/features/<slug>.md` and per-sub-feature saved prompts.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [create-build-feature-skill.md](plans/create-build-feature-skill.md)
