# Stop paying 10,545 words every time these six skills fire

> Splits six remaining monolithic SKILL.md files across five plugins into small cores plus per-topic reference files, cutting per-trigger context by 68% while keeping every security gate in the core where the model cannot fail to load it.

<!-- generated:start -->

**Status:** Shipped 2026-07-30 **Plan:** [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
**Type:** refactor

## What shipped

- Split `skill-reviewer/skills/optimizing-skill-frontmatter/SKILL.md` (3,153 words) into a core plus `references/description-rules.md`, `references/invocation-control.md`, `references/measurement.md`, and `references/budget-advisory.md`.
- Split `memory-tools/skills/path-rules-advisor/SKILL.md` (1,546 words) into a core plus `references/rule-modes.md`, `references/rule-file-format.md`, and `references/write-verification.md`, keeping the STOP-on-non-zero rule in the core.
- Split `code-testing-agent/skills/tdd-fix/SKILL.md` (1,202 words) into a core plus `references/fix-loop.md` and `references/handoff.md`, matching the per-skill `references/` layout its four siblings already use.
- Split `content-tools/skills/artifact-to-post/SKILL.md` (1,430 words) into a core plus plugin-level `references/source-resolution.md` and `references/post-assembly.md`, matching the plugin's existing convention.
- Split `artifact-tools/skills/diff-artifact/SKILL.md` (1,549 words) into a core plus plugin-level `references/diff-sources.md`, `references/diff-page.md`, and `references/diff-publishing.md`, keeping the Step 2 scrub gate and Step 5 rescan in the core.
- Split `artifact-tools/skills/prompt-artifact/SKILL.md` (1,665 words) into a core plus plugin-level `references/prompt-resolution.md`, `references/prompt-page.md`, and `references/prompt-publishing.md`, keeping the Step 4 scrub gate in the core.
- Added `tests/plugins/test-remaining-skill-splits.sh` asserting all four objective conditions: ceiling, reference count, no orphans, no dangling links, and presence of `security-scrub` plus hard-stop language in both `artifact-tools` cores.
- Updated `tests/plugins/test-artifact-tools.sh`, `test-artifact-to-post.sh`, `test-memory-doctor-guard.sh`, `test-generator-skills-verify-output.sh` to follow moved content into their new files.
- Wired all five pre-existing tests plus the new objective test into `.github/workflows/check-plugin-versions.yml`.
- Bumped: skill-reviewer → 2.3.0, memory-tools → 4.1.0, code-testing-agent → 3.5.0, content-tools → 1.1.0, artifact-tools → 1.9.0 (1.8.0 was already on main).

> See each plugin's CHANGELOG for the authoritative version entries.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/SKILL.md` | Frontmatter rubric core | Modified |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/description-rules.md` | Description rules | Created |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/invocation-control.md` | Invocation table | Created |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/measurement.md` | Measuring loops | Created |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/budget-advisory.md` | Budget guidance | Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/SKILL.md` | Path-rules core | Modified |
| `kit/plugins/memory-tools/skills/path-rules-advisor/references/rule-modes.md` | Mode A/B steps | Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/references/rule-file-format.md` | File format | Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/references/write-verification.md` | Parse check + pre-write gate | Created |
| `kit/plugins/code-testing-agent/skills/tdd-fix/SKILL.md` | TDD-fix core | Modified |
| `kit/plugins/code-testing-agent/skills/tdd-fix/references/fix-loop.md` | Fix loop steps | Created |
| `kit/plugins/code-testing-agent/skills/tdd-fix/references/handoff.md` | Handoff steps | Created |
| `kit/plugins/content-tools/skills/artifact-to-post/SKILL.md` | Artifact-to-post core | Modified |
| `kit/plugins/content-tools/references/source-resolution.md` | Source resolution | Created |
| `kit/plugins/content-tools/references/post-assembly.md` | Post assembly | Created |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Diff-artifact core | Modified |
| `kit/plugins/artifact-tools/references/diff-sources.md` | Diff source modes | Created |
| `kit/plugins/artifact-tools/references/diff-page.md` | Diff page requirements | Created |
| `kit/plugins/artifact-tools/references/diff-publishing.md` | Diff publishing | Created |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` | Prompt-artifact core | Modified |
| `kit/plugins/artifact-tools/references/prompt-resolution.md` | Prompt resolution | Created |
| `kit/plugins/artifact-tools/references/prompt-page.md` | Page requirements | Created |
| `kit/plugins/artifact-tools/references/prompt-publishing.md` | Publishing | Created |
| `tests/plugins/test-remaining-skill-splits.sh` | Objective test | Created |
| `tests/plugins/test-artifact-tools.sh` | Artifact-tools test | Modified |
| `tests/plugins/test-artifact-to-post.sh` | Artifact-to-post test | Modified |
| `tests/plugins/test-memory-doctor-guard.sh` | Memory guard test | Modified |
| `tests/plugins/test-generator-skills-verify-output.sh` | Generator verify test | Modified |
| `.github/workflows/check-plugin-versions.yml` | CI workflow | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry | Modified |
| `kit/plugins/skill-reviewer/CHANGELOG.md` | Changelog | Modified |
| `kit/plugins/memory-tools/CHANGELOG.md` | Changelog | Modified |
| `kit/plugins/code-testing-agent/CHANGELOG.md` | Changelog | Modified |
| `kit/plugins/content-tools/CHANGELOG.md` | Changelog | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | Changelog | Modified |

## How it works

This plan completes the progressive-disclosure refactor started by [split-plan-agent-skills](split-plan-agent-skills.md). The six targets here had a combined 10,681 words (by locale-independent Python counter) in single files with no sibling references. The post-split total is 3,392 words across six cores — a 68% reduction.

The highest-stakes constraint was the security gate in both `artifact-tools` skills. `diff-artifact` and `prompt-artifact` both run a blocking `security-scrub` before publishing; publishing is outward-facing and irreversible. That gate — the `security-scrub` invocation, the three verdict strings (`BLOCKED`, `CANCELLED`, `APPROVED`), and the hard-stop language — stays in the core of both skills. The objective test, `test-remaining-skill-splits.sh`, asserts its presence in the core (not merely somewhere under the plugin).

Three different layout conventions are respected rather than homogenized. `skill-reviewer`, `memory-tools`, and `code-testing-agent` place references per-skill under `skills/<name>/references/`. `artifact-tools` and `content-tools` place them at plugin level under `references/` and resolve them via `${CLAUDE_PLUGIN_ROOT}/references/` and `$SKILL_DIR/../../references/` respectively. Each plugin keeps its own convention.

`optimizing-skill-frontmatter` is self-referential: it is the rubric that defines the three-part description format and the ≤200-char budget that every other skill is measured against. Its split must satisfy the rubric it teaches, so Step 9 runs `/skill-reviewer:reviewing-skills` against the split core and requires a passing score.

The existing test suite had a subtle hazard: `test-memory-doctor-guard.sh` piped the skill body into an `awk` that exits at the heredoc terminator, leaving the producer to take SIGPIPE. Under `set -o pipefail` this silently skipped checks 3–10. The fix buffers to a file. This was caught during the PR review by noticing that the check passed only because the bytes trailing the heredoc happened to fit the 64 KiB pipe buffer — a property of today's reference sizes, not a guarantee.

A word-ceiling issue was caught when CI failed on the first run: `wc -w` undercounts multibyte characters (`—`, `≤`, `→`) by 9–23 words per file in the C locale. Three cores appeared to pass the 600-word ceiling locally but failed on the CI runner's C.UTF-8 locale. The objective test now counts in Python, which decodes UTF-8 regardless of ambient locale.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `877f82ee` | 2026-07-30 | refactor(plugins): split six monolithic skills into cores plus references (#489) |
| `e460fcc5` | 2026-10-25 | test: drop the stale path-rules-advisor drift-ledger entry (#659) |
| `02136c1d` | 2026-10-24 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |

<!-- generated:end -->

## References

- Plan: [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
- Related: [split-plan-agent-skills.md](split-plan-agent-skills.md)
- Changelogs: [skill-reviewer](../kit/plugins/skill-reviewer/CHANGELOG.md) · [memory-tools](../kit/plugins/memory-tools/CHANGELOG.md) · [code-testing-agent](../kit/plugins/code-testing-agent/CHANGELOG.md) · [content-tools](../kit/plugins/content-tools/CHANGELOG.md) · [artifact-tools](../kit/plugins/artifact-tools/CHANGELOG.md)
