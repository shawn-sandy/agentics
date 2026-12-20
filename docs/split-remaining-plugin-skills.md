# Stop paying 10,545 words every time these six skills fire

> Split the six remaining monolithic SKILL.md files across five plugins into cores under 600 words plus per-topic references, leaving behavior and descriptions unchanged.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
**Type:** refactor

## What shipped

- `optimizing-skill-frontmatter` (skill-reviewer) split into a core plus `description-rules`, `invocation-control`, `measurement` and `budget-advisory` references.
- `path-rules-advisor` (memory-tools) split into `rule-modes`, `rule-file-format` and `write-verification`, keeping the write-verification rule.
- `tdd-fix` (code-testing-agent) split into `fix-loop` and `handoff`.
- `artifact-to-post` (content-tools) split into plugin-level `source-resolution` and `post-assembly`, keeping the Phase 2 scrub gate in the core.
- `diff-artifact` and `prompt-artifact` (artifact-tools) split into plugin-level `diff-*` and `prompt-*` references, with the security-scrub gates kept in both cores.
- Added `tests/plugins/test-remaining-skill-splits.sh` and updated four existing tests to follow moved content.
- Minor bumps planned for five plugins: skill-reviewer 2.3.0, memory-tools 4.1.0, code-testing-agent 3.5.0, content-tools 1.1.0, artifact-tools 1.8.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/SKILL.md` (559 words) and `references/{description-rules,invocation-control,measurement,budget-advisory}.md` | Skill core and references | Modified / Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/SKILL.md` (541) and `references/{rule-modes,rule-file-format,write-verification}.md` | Skill core and references | Modified / Created |
| `kit/plugins/code-testing-agent/skills/tdd-fix/SKILL.md` (563) and `references/{fix-loop,handoff}.md` | Skill core and references | Modified / Created |
| `kit/plugins/content-tools/skills/artifact-to-post/SKILL.md` (555) and `kit/plugins/content-tools/references/{source-resolution,post-assembly}.md` | Skill core and plugin-level references | Modified / Created |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` (554) and `kit/plugins/artifact-tools/references/{diff-sources,diff-page,diff-publishing}.md` | Skill core and plugin-level references | Modified / Created |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` (569) and `kit/plugins/artifact-tools/references/{prompt-resolution,prompt-page,prompt-publishing}.md` | Skill core and plugin-level references | Modified / Created |
| `tests/plugins/test-remaining-skill-splits.sh` | Objective test for all six splits | Created |
| `tests/plugins/test-artifact-tools.sh`, `test-artifact-to-post.sh`, `test-memory-doctor-guard.sh`, `test-generator-skills-verify-output.sh` | Existing tests updated to follow moved content | Modified |
| `.github/workflows/check-plugin-versions.yml` | Planned named step for the objective test | Missing (not named; the workflow runs `bash tests/run-all.sh`) |
| `.claude-plugin/marketplace.json` | Version bumps | Modified |
| `kit/plugins/{skill-reviewer,memory-tools,code-testing-agent,content-tools,artifact-tools}/CHANGELOG.md` | Release notes | Modified (content-tools `1.1.0` and artifact-tools `[1.8.0]` headings found; the other three carry later versions at the top and no 2.3.0 / 4.1.0 / 3.5.0 heading was found) |

## How it works

Every skill core keeps its trigger, argument handling, step names and its non-negotiable gate, and links each reference at the step that needs it. The two `artifact-tools` skills and `artifact-to-post` keep their security-scrub gates literally in the core so the model cannot skip loading them. `artifact-tools` and `content-tools` use plugin-level `references/` directories, matching the layout they already had, while the other three use per-skill ones.

Per the plan's recorded outcome, the objective test, five named unit tests and the full `tests/plugins/` suite passed (43 files, 0 failures), four deliberate breakages each made the objective test fail, and all six skills were run through `claude -p` with their references read and gates holding. `tests/plugins/test-remaining-skill-splits.sh` is mentioned in the skill-reviewer CHANGELOG as pinning the core budgets.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `e460fcc` | 2026-10-26 | test: drop the stale path-rules-advisor drift-ledger entry (#659) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `052d88c` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
- Related docs: [split-plan-agent-skills.md](split-plan-agent-skills.md), [remove-skill-process-imperatives.md](remove-skill-process-imperatives.md)
- Changelog: [content-tools 1.1.0](../kit/plugins/content-tools/CHANGELOG.md), [artifact-tools 1.8.0](../kit/plugins/artifact-tools/CHANGELOG.md), [skill-reviewer](../kit/plugins/skill-reviewer/CHANGELOG.md)
