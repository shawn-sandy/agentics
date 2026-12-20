# Create the build-feature skill — feature docs that split into plans

> Add a `build-feature` skill to plan-agent that turns a feature idea into a feature doc plus a recommended, dependency-ordered split into smaller plans.

<!-- generated:start -->

**Status:** Shipped 2026-08-12 **Plan:** [create-build-feature-skill.md](plans/create-build-feature-skill.md)
**Type:** feature

## What shipped

- New sibling skill `build-feature` (plan-agent 9.2.0), leaving `build-proposal` untouched because other skills depend on its no-artifact contract.
- Right-sizing triage with a Tier 0 gate: a small, clear feature routes straight to `/plan-agent:implementation-plan` with nothing written.
- Frame-and-confirm gate, tiered parallel research, and recommendation-first questions, reusing build-proposal's loop shape.
- Dual deliverable: a feature doc at `docs/features/<slug>.md` ending in a sub-feature breakdown (rationale, S/M/L size, dependency order, paste-ready prompt), plus per-sub-feature saved prompts written only at convergence.
- Recommend-only: no plans are generated on the user's behalf.
- `references/feature-doc-shape.md` fixes the doc's section order (build-proposal keeps its shape in a reference file for the same reason).
- Smoke test and plan-mode guard whitelist entry.

> See [CHANGELOG 9.2.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build-feature/SKILL.md` | Skill instructions | Created |
| `kit/plugins/plan-agent/skills/build-feature/references/feature-doc-shape.md` | Doc section-order reference | Created |
| `.claude-plugin/marketplace.json` | Marketplace entry (plan-agent now 9.23.1) | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.2.0 entry | Modified |
| `kit/plugins/plan-agent/README.md` | Components row and section | Modified |
| `tests/plugins/test-build-feature.sh` | Structural smoke test | Created |
| `tests/plugins/test-exitplanmode-guard.sh` | Guard whitelist | Modified |

## How it works

The skill opens with the verbatim plan-mode guard, triages the idea by tier, confirms a one-line framing via `AskUserQuestion`, then fans out research. At convergence it writes the feature doc in the shape defined by `references/feature-doc-shape.md` and authors one saved prompt per sub-feature through the existing `plan-agent:prompt` skill (that skill is unchanged).

Because the breakdown is recommend-only, each sub-feature carries a paste-ready `/plan-agent:implementation-plan` prompt rather than triggering plan generation. The plan chose a new skill over adapting `build-proposal` so `build` Step 1b's fall-through behaviour keeps working.

Divergence: model pins were later removed from skills (commit `43d18ee`, plan-agent 9.22.0), so the plan's `model:` frontmatter line no longer applies.

## How to use it

```text
/plan-agent:build-feature <feature idea>
```

Trigger phrases per the plan: "feature doc", "break this feature into plans". Verify with `bash tests/plugins/test-build-feature.sh`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [create-build-feature-skill.md](plans/create-build-feature-skill.md)
- Changelog: [plan-agent CHANGELOG 9.2.0](../kit/plugins/plan-agent/CHANGELOG.md)
