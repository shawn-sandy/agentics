# Earn every NEVER — baseline first, then prune

> Remove process-reminder imperatives from five over-constrained SKILL.md files, but only after each skill's behavior is captured as a committed, passing baseline.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [remove-skill-process-imperatives.md](plans/remove-skill-process-imperatives.md)
**Type:** refactor

## What shipped

- Classified every imperative in five target skills as KEEP or DROP, recording the 29 KEEP guards as literal phrases in `tests/fixtures/imperative-baselines/keep-phrases.txt`.
- Built a behavioral baseline harness (`tests/plugins/test-skill-behavior-baselines.sh`) with fixed scenarios and recorded `.expected` manifests for each skill; it exits 1 when the `claude` CLI is absent so it cannot silently skip.
- Added the CI-wired structural gate `tests/plugins/test-imperative-pruning.sh`, which checks KEEP phrases, description lines and manifest presence.
- Recorded baselines in a commit that touched no file under `kit/plugins/`, before pruning (a baseline taken from a pruned skill proves nothing).
- Pruned DROP imperatives from `build`, `implementation-plan`, `ship-autonomous`, `branch-agent` and `optimizing-skill-frontmatter`, keeping the stash, merge, branch-deletion, plans-only and `disable-model-invocation: false` guards.
- Shipped as plan-agent 7.2.0, git-agent 4.9.0 and skill-reviewer 2.4.0 rather than the planned 5.1.0 / 4.8.0 / 2.3.0, because `main` had already moved past those versions.

> See [plan-agent CHANGELOG 7.2.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `tests/fixtures/imperative-baselines/keep-phrases.txt` | KEEP guard classification | Created |
| `tests/fixtures/imperative-baselines/scenarios/` | Fixed inputs per skill | Created |
| `tests/fixtures/imperative-baselines/*.expected` (5 files) | Recorded structural manifests | Created |
| `tests/fixtures/imperative-baselines/descriptions.expected` | Golden description lines (not in the plan) | Created |
| `tests/plugins/test-skill-behavior-baselines.sh` | Local-only behavioral harness | Created |
| `tests/plugins/test-imperative-pruning.sh` | CI-wired structural gate | Created |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/git-agent/skills/ship-autonomous/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/git-agent/skills/branch-agent/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/SKILL.md` | Skill instructions | Modified |
| `.github/workflows/check-plugin-versions.yml` | CI step at line 39–40 runs the pruning gate | Modified |
| `.claude-plugin/marketplace.json` | Version bumps | Modified |
| `kit/plugins/{plan-agent,git-agent,skill-reviewer}/CHANGELOG.md` | Release notes (plan-agent 7.2.0 entry present; git-agent entry present; skill-reviewer entry not located by version heading) | Modified |

## How it works

The classification step used one discriminator: would violating the sentence fail silently and expensively? Phrases that passed are stored verbatim in `keep-phrases.txt`; `test-imperative-pruning.sh` asserts each is still present with `grep -F`, that each target's `description:` still matches `descriptions.expected`, and that all five `.expected` manifests exist.

`test-skill-behavior-baselines.sh` runs each skill headless against its scenario and diffs a structural manifest against the recorded one. Per the plan's completion report, the baselines were reproduced 5/5 before any edit and again after the prune. The report also lists divergences: three of the five targets had already shrunk about 80% through earlier splits; harness fixes (stdin from `/dev/null`, a watchdog that held the manifest pipe, rejecting unknown scenario names); `gh_invoked` became `gh_mutating_invoked`; and description drift is compared against a golden file instead of `origin/main`.

The prune itself only removed process reminders ("Follow these steps in strict order", `branch-agent`'s opening ordering sentence, and similar), leaving the load-bearing guards. The git-agent changelog records the `branch-agent` change and notes the guard test.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b9` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `8a8a392` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `174d0ef` | 2026-10-27 | fix(marketplace): resolve claude.ai plugin validation issues (#660) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c31569` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `3056b57` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `417a957` | 2026-09-26 | feat(plan-agent): offer prototype and design canvas together in Step 8 (9.19.0) (#640) |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `9277c9f` | 2026-09-18 | feat(git-agent): commit and ship paths handle lint-gate blocks (4.21.0) (#635) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Most rows are later edits to the pruned skills. The recorded baseline commit `ed6b854` cited in the plan is not present in this repository's history._

<!-- generated:end -->

## References

- Plan: [remove-skill-process-imperatives.md](plans/remove-skill-process-imperatives.md)
- Related docs: [split-plan-agent-skills.md](split-plan-agent-skills.md), [split-remaining-plugin-skills.md](split-remaining-plugin-skills.md)
- Changelog: [plan-agent](../kit/plugins/plan-agent/CHANGELOG.md), [git-agent](../kit/plugins/git-agent/CHANGELOG.md)
