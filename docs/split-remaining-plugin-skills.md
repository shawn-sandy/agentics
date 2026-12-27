# Stop paying 10,545 words every time these six skills fire

> Split the six remaining monolithic SKILL.md files across five plugins into cores under 600 words plus per-topic references, with behavior and descriptions unchanged.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
**Type:** refactor

## What shipped

- Six skills split into a core plus references: `optimizing-skill-frontmatter` (skill-reviewer), `path-rules-advisor` (memory-tools), `tdd-fix` (code-testing-agent), `artifact-to-post` (content-tools), `diff-artifact` and `prompt-artifact` (artifact-tools). Why: a SKILL.md body is paid in full on every trigger.
- Current core word counts: 575, 550, 575, 571, 566, 583 — all under 600. The plan's report puts the canonical pre-split total at 10,681 and post-split at 3,392; the figure in the plan title (10,545) was a C-locale undercount.
- 17 reference files created, placed per the plugin's existing convention: per-skill under `skill-reviewer`, `memory-tools`, `code-testing-agent`; plugin-level `references/` under `artifact-tools` and `content-tools`.
- Blocking `security-scrub` gates kept in the cores of `diff-artifact` and `prompt-artifact`, and the Phase 2 scrub gate kept in `artifact-to-post`.
- `tests/plugins/test-remaining-skill-splits.sh` added as the objective gate; four existing tests were retargeted to follow moved content (`test-generator-skills-verify-output.sh` was intentionally left unmodified).
- Two test defects caught in review were fixed: a locale-dependent word counter, and a SIGPIPE abort in `test-memory-doctor-guard.sh`.
- Versions shipped: skill-reviewer 2.3.0, memory-tools 4.1.0, code-testing-agent 3.5.0, content-tools 1.1.0, artifact-tools 1.9.0 (not the planned 1.8.0, which `main` already had).

> See the CHANGELOG entries: [skill-reviewer v2.3.0](../kit/plugins/skill-reviewer/CHANGELOG.md), [memory-tools v4.1.0](../kit/plugins/memory-tools/CHANGELOG.md), [code-testing-agent v3.5.0](../kit/plugins/code-testing-agent/CHANGELOG.md), [content-tools 1.1.0](../kit/plugins/content-tools/CHANGELOG.md), [artifact-tools 1.9.0](../kit/plugins/artifact-tools/CHANGELOG.md).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/SKILL.md` + `references/{description-rules,invocation-control,measurement,budget-advisory}.md` | Core and references | Modified / Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/SKILL.md` + `references/{rule-modes,rule-file-format,write-verification}.md` | Core and references | Modified / Created |
| `kit/plugins/code-testing-agent/skills/tdd-fix/SKILL.md` + `references/{fix-loop,handoff}.md` | Core and references | Modified / Created |
| `kit/plugins/content-tools/skills/artifact-to-post/SKILL.md` + `references/{source-resolution,post-assembly}.md` | Core and plugin-level references | Modified / Created |
| `kit/plugins/artifact-tools/skills/{diff-artifact,prompt-artifact}/SKILL.md` | Cores | Modified |
| `kit/plugins/artifact-tools/references/{diff-sources,diff-page,diff-publishing,prompt-resolution,prompt-page,prompt-publishing}.md` | Plugin-level references | Created |
| `tests/plugins/test-remaining-skill-splits.sh` | Objective gate | Created |
| `tests/plugins/test-artifact-tools.sh`, `test-artifact-to-post.sh`, `test-memory-doctor-guard.sh` | Retargeted contract tests | Modified |
| `tests/plugins/test-generator-skills-verify-output.sh` | Planned repoint | Exists; plan's report says it was left unmodified |
| `.github/workflows/check-plugin-versions.yml` | Planned named step | Relocated — the workflow now runs `bash tests/run-all.sh`; no step names `test-remaining-skill-splits.sh` |
| Five plugin `CHANGELOG.md` files, `.claude-plugin/marketplace.json` | Entries and bumps | Modified |

All planned paths exist; none are missing. The plan also changed `tests/plugins/test-proposal-prompt-pipeline.sh`, which it had not anticipated (per its Completion Report); I did not inspect that file.

## How it works

Step 1 recorded a pre-split baseline of word counts and `description:` lines. Each following step split one skill and, in the same step, updated any test that reads its body: `test-memory-doctor-guard.sh` extracts the parse check from `path-rules-advisor`'s `references/write-verification.md` and runs it, while the "run after every write, STOP on non-zero" rule stays in the core.

The layouts follow each plugin's existing convention: references at `kit/plugins/artifact-tools/references/` and `kit/plugins/content-tools/references/`, per-skill `references/` in the other three. The `security-scrub` gate stays in both artifact-tools cores so it is loaded on every run, and `test-artifact-tools.sh` still checks scrub-before-publish ordering against the cores.

`tests/plugins/test-remaining-skill-splits.sh` asserts the word ceiling (counted in Python), reference links resolving and non-orphaned, the gate language in the cores, and whole-frontmatter-block equality against `origin/main`. The plan's Completion Report also records that five related tests were not in CI and were added; the workflow has since moved to `tests/run-all.sh`. Review declined four findings, each with a stated reason in the plan.

## How to use it

Activation text is unchanged by the split. For example, run `optimizing-skill-frontmatter` via `/skill-reviewer:optimizing-skill-frontmatter`, and `diff-artifact` / `prompt-artifact` via their `artifact-tools` skills; each core links the references it needs at the step that uses them.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `e460fcc5` | 2026-10-26 | test: drop the stale path-rules-advisor drift-ledger entry (#659) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `052d88c2` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
- Related docs: [split-plan-agent-skills](split-plan-agent-skills.md), [remove-skill-process-imperatives](remove-skill-process-imperatives.md)
- Changelog: see the five plugin CHANGELOG links above
