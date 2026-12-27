# Split Remaining Plugin Skills

> Split the six remaining monolithic SKILL.md files across skill-reviewer, artifact-tools, memory-tools, content-tools, and code-testing-agent into cores plus reference files, cutting 10,681 always-loaded words to 3,392 — shipped as five minor/minor version bumps.

<!-- generated:start -->

**Status:** Shipped 2026-07-27  **Plan:** [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
**Type:** refactor

## What shipped

- Six SKILL.md files split into small cores (566–583 words each, all under 600) plus 17 new reference files:
  - `skill-reviewer/skills/optimizing-skill-frontmatter/` → 4 reference files
  - `memory-tools/skills/path-rules-advisor/` → 3 reference files
  - `code-testing-agent/skills/tdd-fix/` → 2 reference files
  - `content-tools/skills/artifact-to-post/` → 2 plugin-level reference files
  - `artifact-tools/skills/diff-artifact/` → 3 plugin-level reference files
  - `artifact-tools/skills/prompt-artifact/` → 3 plugin-level reference files
- Security-scrub gates kept in both artifact-tools cores (not moved to references) — a gate behind a lazy reference is a gate that might not load.
- Four existing tests updated to follow moved content; one new objective test (`test-remaining-skill-splits.sh`) wired into CI.
- Shipped as `skill-reviewer` 2.3.0, `memory-tools` 4.1.0, `code-testing-agent` 3.5.0, `content-tools` 1.1.0, `artifact-tools` 1.9.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/SKILL.md` | Core, 579 words | Modified |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/description-rules.md` | Rules 1–5 and worked examples | Created |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/invocation-control.md` | Classification table and apply rules | Created |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/measurement.md` | Bash measuring loops | Created |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/budget-advisory.md` | Budget advisory and `/doctor` guidance | Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/SKILL.md` | Core, 522 words | Modified |
| `kit/plugins/memory-tools/skills/path-rules-advisor/references/rule-modes.md` | Mode A and Mode B steps | Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/references/rule-file-format.md` | File template and brace expansion | Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/references/write-verification.md` | Diff-back bash and Python parse check | Created |
| `kit/plugins/code-testing-agent/skills/tdd-fix/SKILL.md` | Core, 571 words | Modified |
| `kit/plugins/code-testing-agent/skills/tdd-fix/references/fix-loop.md` | Red phase, iteration log, hard cap | Created |
| `kit/plugins/code-testing-agent/skills/tdd-fix/references/handoff.md` | Regression sweep, summary block, handoffs | Created |
| `kit/plugins/content-tools/skills/artifact-to-post/SKILL.md` | Core, 571 words | Modified |
| `kit/plugins/content-tools/references/source-resolution.md` | Phase 1 source table | Created |
| `kit/plugins/content-tools/references/post-assembly.md` | Phase 4–10 assembly and publish | Created |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Core, 566 words | Modified |
| `kit/plugins/artifact-tools/references/diff-sources.md` | Mode table and default-branch resolution | Created |
| `kit/plugins/artifact-tools/references/diff-page.md` | Severity table and cap-and-summarize | Created |
| `kit/plugins/artifact-tools/references/diff-publishing.md` | Durable-copy keying and publish | Created |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` | Core, 583 words | Modified |
| `kit/plugins/artifact-tools/references/prompt-resolution.md` | Mode table and PROMPTS_DIR resolver | Created |
| `kit/plugins/artifact-tools/references/prompt-page.md` | Page requirements and escaping table | Created |
| `kit/plugins/artifact-tools/references/prompt-publishing.md` | URL record and render verification | Created |
| `tests/plugins/test-remaining-skill-splits.sh` | Objective verification test | Created |
| `tests/plugins/test-artifact-tools.sh` | Literals follow moved content | Modified |
| `tests/plugins/test-artifact-to-post.sh` | Config-key assertions follow moves | Modified |
| `tests/plugins/test-memory-doctor-guard.sh` | Extracts parse check from core + refs | Modified |
| `.github/workflows/check-plugin-versions.yml` | New CI step for objective test | Modified |
| `.claude-plugin/marketplace.json` | Five version bumps | Modified |

## How it works

The six target skills ranged from 1,202 (`tdd-fix`) to 3,153 words (`optimizing-skill-frontmatter`) — a combined 10,681 words loaded every time any of these skills activated. The progressive-disclosure split reduced the cores to 522–583 words each (3,392 total), a 68% cut in always-loaded context.

Each plugin already had a layout convention for references. `artifact-tools` and `content-tools` place references at the plugin level (`kit/plugins/<name>/references/`), accessed via `${CLAUDE_PLUGIN_ROOT}/references/`. `skill-reviewer`, `memory-tools`, and `code-testing-agent` place them per-skill (`skills/<name>/references/`). This plan matched the existing convention in each plugin rather than imposing a single layout.

The security-scrub gate in both artifact-tools skills (`diff-artifact` and `prompt-artifact`) stayed in the core. The gate (`Skill(security-scrub)` followed by a hard stop on `GATE RESULT: BLOCKED`) must load unconditionally — a gate that only loads when a reference is read is a gate the model might skip.

The word-count ceiling is enforced by Python in the objective test (`test-remaining-skill-splits.sh`), not `wc -w`. The shell tool is locale-dependent on files containing multibyte characters (em dashes, arrows, ≤), producing counts that vary by container locale by up to 23 words per file — which is how three cores initially appeared compliant locally but failed CI.

Four tests were updated to follow moved content. One previously untested condition (`test-generator-skills-verify-output.sh`'s `path-rules-advisor` wiring) was left unmodified: the core retained the three `run [Verify the write]` call sites the existing regex matches, so no test change was needed.

## How to use it

The split skills activate normally. No invocation changes are required; the reference files are loaded by the core when it reaches the step that needs them.

```
/skill-reviewer:optimizing-skill-frontmatter   # reviews a SKILL.md description
/memory-tools:path-rules-advisor               # advises on path-scoped rules
/code-testing-agent:tdd-fix                    # fixes a failing test via TDD loop
/content-tools:artifact-to-post               # converts an artifact to a social post
/artifact-tools:diff-artifact                 # diffs two artifacts and publishes the result
/artifact-tools:prompt-artifact               # publishes prompts as a browseable artifact
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
- Related: [split-plan-agent-skills.md](split-plan-agent-skills.md)
- Changelog: [skill-reviewer CHANGELOG](../kit/plugins/skill-reviewer/CHANGELOG.md)
- Changelog: [artifact-tools CHANGELOG](../kit/plugins/artifact-tools/CHANGELOG.md)
