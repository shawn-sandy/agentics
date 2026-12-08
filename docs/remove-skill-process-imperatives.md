# Earn every NEVER — baseline first, then prune

> Remove process-reminder imperatives from five over-constrained SKILL.md files after capturing behavioral baselines, keeping every safety guard literally intact.

<!-- generated:start -->

**Status:** Shipped 2026-07-30 **Plan:** [remove-skill-process-imperatives.md](plans/remove-skill-process-imperatives.md)
**Type:** refactor

## What shipped

- Behavioral baseline harness (`tests/plugins/test-skill-behavior-baselines.sh`) added with fixed scenario inputs for all 5 target skills
- Structural objective test (`tests/plugins/test-imperative-pruning.sh`) wired into CI — asserts every KEEP-classified guard is literally present, descriptions are byte-identical, and the harness passes
- KEEP/DROP classification of 118 imperatives recorded in `tests/fixtures/imperative-baselines/keep-phrases.txt`
- DROP-classified process reminders pruned from 5 SKILL.md files across 3 plugins
- Safety guards preserved verbatim: merge-on-green, `--delete-branch`, review-dismissal, stash/pop, Scope Constraint, `disable-model-invocation: false` prohibition
- plan-agent bumped to 7.2.0, git-agent to 4.9.0, skill-reviewer to 2.4.0

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `tests/fixtures/imperative-baselines/keep-phrases.txt` | KEEP classification — one guard phrase per skill path | Created |
| `tests/fixtures/imperative-baselines/scenarios/` | Fixed scenario inputs per skill | Created |
| `tests/fixtures/imperative-baselines/*.expected` | Recorded structural manifests (5 files) | Created |
| `tests/plugins/test-skill-behavior-baselines.sh` | Local-only behavioral harness | Created |
| `tests/plugins/test-imperative-pruning.sh` | CI-wired structural gate | Created |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Process reminders pruned, gates kept | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Process reminders pruned, Scope Constraint kept | Modified |
| `kit/plugins/git-agent/skills/ship-autonomous/SKILL.md` | Process reminders pruned, merge/branch-deletion guards kept | Modified |
| `kit/plugins/git-agent/skills/branch-agent/SKILL.md` | Duplicate ordering text pruned, stash guards kept | Modified |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/SKILL.md` | Process reminders pruned, disable-model-invocation prohibition kept | Modified |
| `.claude-plugin/marketplace.json` | plan-agent, git-agent, skill-reviewer version bumps | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 7.2.0 entry | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | 4.9.0 entry | Modified |
| `kit/plugins/skill-reviewer/CHANGELOG.md` | 2.4.0 entry | Modified |
| `.github/workflows/check-plugin-versions.yml` | Wires test-imperative-pruning.sh into CI | Modified |

## How it works

The plan applies Anthropic's Rule 1 (judgment over rules) to the five most imperative-heavy skills, but only after proving the prune is safe. The central discriminator is: keep an imperative only if violating it fails silently and expensively. `ship-autonomous`'s merge-on-green guard and `branch-agent`'s stash/pop contract both qualify; "Run Steps 0–5 in strict order" does not.

Before any SKILL.md was edited, the baseline harness was built and the KEEP/DROP classification was committed as machine-checkable data. The harness runs each skill headless against a fixed scenario via `claude -p` and records only structural facts — files written and their paths, gates that fired, refusals emitted — never prose wording. Prose is nondeterministic; the artifact set is not.

The baselines were recorded against the unmodified skills, independently reproduced 5/5, committed in a single commit that touches zero files under `kit/plugins/`, and reproduced 5/5 again after the prune. This ordering is what makes a later divergence a regression rather than model nondeterminism.

The actual prune turned out smaller than the plan's premise suggested. By the time it ran, three of five targets had already shrunk ~80% from earlier work (PRs #487/#489 had split these skills into cores plus references). The real remaining DROP set was five items rather than 118, producing 7 insertions and 14 deletions across five files.

The objective test `test-imperative-pruning.sh` asserts four things: every keep-phrases entry is literally present in its named file by `grep -F`, each description line is byte-identical to a golden file, all five `.expected` manifests exist and are non-empty, and the behavioral harness passes when the `claude` CLI is available. The test was proven non-tautological by deleting the merge-on-green guard and appending a character to a description line, each triggering the respective failure.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [remove-skill-process-imperatives.md](plans/remove-skill-process-imperatives.md)
