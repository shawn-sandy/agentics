# Earn every NEVER — baseline first, then prune

> Remove process-reminder imperatives from the five most over-constrained SKILL.md files, but only after each skill's behavior is captured as a committed, passing baseline.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [remove-skill-process-imperatives.md](plans/remove-skill-process-imperatives.md)
**Type:** refactor

## What shipped

- A KEEP/DROP classification of the imperatives in five skills, committed as machine-checkable data in `tests/fixtures/imperative-baselines/keep-phrases.txt` (the plan counted 118 imperatives; its Completion Report records that only five real DROP items remained, because earlier splits had already shrunk three of the five skills). Why: the KEEP list is the contract the test enforces, so it had to exist before anything was deleted.
- A local-only behavioral harness, `tests/plugins/test-skill-behavior-baselines.sh`, that runs each skill headless against a fixed scenario and diffs structural facts only (files written, gates fired, refusals) against recorded `.expected` manifests. It exits 1 rather than skipping when the `claude` CLI is absent.
- A CI-wired structural gate, `tests/plugins/test-imperative-pruning.sh`, asserting every KEEP phrase is still present, descriptions have not drifted, and manifests exist.
- The prune itself: a handful of process-reminder sentences removed from `build`, `implementation-plan`, `ship-autonomous`, `branch-agent`, and `optimizing-skill-frontmatter`, leaving the irreversibility and scope guards intact (the plan's report says 7 insertions and 14 deletions).
- Version bumps shipped higher than the plan specified (plan-agent 7.2.0, git-agent 4.9.0, skill-reviewer 2.4.0) because `main` had already passed the planned targets.
- Review-driven harness fixes recorded in the plan: stdin redirected from `/dev/null`, a watchdog that no longer holds the manifest pipe, description drift compared against a golden `descriptions.expected` instead of `origin/main`, `gh_mutating_invoked` replacing `gh_invoked`, and unknown `BASELINE_ONLY` names rejected.

> See [plan-agent CHANGELOG 7.2.0](../kit/plugins/plan-agent/CHANGELOG.md), [git-agent CHANGELOG v4.9.0](../kit/plugins/git-agent/CHANGELOG.md), and [skill-reviewer CHANGELOG v2.4.0](../kit/plugins/skill-reviewer/CHANGELOG.md) for the authoritative feature lists.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `tests/fixtures/imperative-baselines/keep-phrases.txt` | KEEP-phrase contract, one guard per line | Created |
| `tests/fixtures/imperative-baselines/scenarios/` | Fixed scenario inputs per skill | Created |
| `tests/fixtures/imperative-baselines/*.expected` | Recorded structural manifests, one per target skill (5 present) | Created |
| `tests/fixtures/imperative-baselines/descriptions.expected` | Golden `description:` lines (added after review; not in plan's file list) | Created |
| `tests/plugins/test-skill-behavior-baselines.sh` | Local-only behavioral harness | Created |
| `tests/plugins/test-imperative-pruning.sh` | CI-wired structural gate | Created |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Skill instructions, pruned | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill instructions, pruned | Modified |
| `kit/plugins/git-agent/skills/ship-autonomous/SKILL.md` | Skill instructions, pruned | Modified |
| `kit/plugins/git-agent/skills/branch-agent/SKILL.md` | Skill instructions, pruned | Modified |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/SKILL.md` | Skill instructions, pruned | Modified |
| `.github/workflows/check-plugin-versions.yml` | Step running `test-imperative-pruning.sh` (line 40) | Modified |
| `.claude-plugin/marketplace.json`, plugin `CHANGELOG.md` files | Version bumps and entries | Modified |

All planned paths resolved; none are missing. The shipped-date and commit rows come from this checkout's history, whose earliest entry for these paths is the 2026-08-30 commit `22e22800`.

## How it works

The refactor is sequenced so the safety evidence exists before any edit. `tests/fixtures/imperative-baselines/keep-phrases.txt` lists literal guard phrases prefixed with the skill path they must remain in; each phrase is a substring of a single source line because the SKILL.md files are hard-wrapped.

`tests/plugins/test-skill-behavior-baselines.sh` runs each skill headless via `claude -p --plugin-dir kit/plugins/<plugin>` in a throwaway sandbox and records only structural facts. `--record` writes the `.expected` manifests; a plain run diffs against them. The plan's Completion Report says the baselines were committed before any SKILL.md was touched (commit `ed6b854`, which is not present in this checkout's history) and reproduced 5/5 before and after the prune.

`tests/plugins/test-imperative-pruning.sh` is the single command a reviewer runs: KEEP phrases present, description lines unchanged, manifests present, and the behavioral harness invoked when `claude` exists. The plan diverged from its Step 4 by comparing descriptions to `descriptions.expected` rather than `git show origin/main:<path>`, since the latter would block every future legitimate description edit.

The prune diverged from the plan's premise: by implementation time PRs #487/#489 had already split three of the skills, so most named DROP targets were gone, and one KEEP guard had moved to `branch-agent/references/stash-and-recovery.md`. The shipped prune was small by design.

The CI wiring has since changed shape: `.github/workflows/check-plugin-versions.yml` now runs `bash tests/run-all.sh` and keeps `test-imperative-pruning.sh` as an explicit step (the runner skips it, per the workflow comment).

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b92` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `174d0efc` | 2026-10-27 | fix(marketplace): resolve claude.ai plugin validation issues (#660) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c315692` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `3056b570` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `417a9579` | 2026-09-26 | feat(plan-agent): offer prototype and design canvas together in Step 8 (9.19.0) (#640) |
| `19a9ae83` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `9277c9f4` | 2026-09-18 | feat(git-agent): commit and ship paths handle lint-gate blocks (4.21.0) (#635) |
| `77aa33e8` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `43a7fd92` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [remove-skill-process-imperatives.md](plans/remove-skill-process-imperatives.md)
- Related docs: [split-plan-agent-skills](split-plan-agent-skills.md), [split-remaining-plugin-skills](split-remaining-plugin-skills.md)
- Changelog: [plan-agent 7.2.0](../kit/plugins/plan-agent/CHANGELOG.md), [git-agent v4.9.0](../kit/plugins/git-agent/CHANGELOG.md), [skill-reviewer v2.4.0](../kit/plugins/skill-reviewer/CHANGELOG.md)
