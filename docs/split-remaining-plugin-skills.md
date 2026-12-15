# Stop paying 10,545 words every time these six skills fire

> Split the six remaining monolithic SKILL.md files across five plugins into small cores plus per-topic reference files, with security-scrub gates kept in cores.

<!-- generated:start -->

**Status:** Shipped 2026-07-27 **Plan:** [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
**Type:** refactor

## What shipped

- 6 SKILL.md files split into cores under 600 words each, with mechanics moved to 17 new reference files
- `optimizing-skill-frontmatter` (skill-reviewer) split into core + `description-rules.md`, `invocation-control.md`, `measurement.md`, `budget-advisory.md`
- `path-rules-advisor` (memory-tools) split into core + `rule-modes.md`, `rule-file-format.md`, `write-verification.md`
- `tdd-fix` (code-testing-agent) split into core + `fix-loop.md`, `handoff.md`
- `artifact-to-post` (content-tools) split into core + `source-resolution.md`, `post-assembly.md` at plugin level
- `diff-artifact` and `prompt-artifact` (artifact-tools) split with security-scrub gates kept in cores; references at plugin level
- 4 existing tests updated to follow moved content; 5 existing tests wired into CI
- New test `tests/plugins/test-remaining-skill-splits.sh`
- skill-reviewer 2.3.0, memory-tools 4.1.0, code-testing-agent 3.5.0, content-tools 1.1.0, artifact-tools 1.9.0

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/SKILL.md` | Core — overview, When not to use, step names | Modified |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/description-rules.md` | Rules 1–5 and worked examples | Created |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/invocation-control.md` | Classification table, confirmation options, apply rules | Created |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/measurement.md` | Bash measuring loops for Steps 2, 5, 6 | Created |
| `kit/plugins/skill-reviewer/skills/optimizing-skill-frontmatter/references/budget-advisory.md` | Budget fraction advisory and /doctor guidance | Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/SKILL.md` | Core — mode selection, hard-stop confirmations, write-verification rule | Modified |
| `kit/plugins/memory-tools/skills/path-rules-advisor/references/rule-modes.md` | Mode A and Mode B steps in full | Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/references/rule-file-format.md` | Generated-file template, brace expansion, Notes section | Created |
| `kit/plugins/memory-tools/skills/path-rules-advisor/references/write-verification.md` | Diff-back bash, Python frontmatter parse check, pre-write gate | Created |
| `kit/plugins/code-testing-agent/skills/tdd-fix/SKILL.md` | Core — freedom-level marker, When not to use, step names | Modified |
| `kit/plugins/code-testing-agent/skills/tdd-fix/references/fix-loop.md` | Step 2 red phase, Step 3 iteration log, Step 4 hard cap | Created |
| `kit/plugins/code-testing-agent/skills/tdd-fix/references/handoff.md` | Steps 5–8: regression sweep, summary, commit/PR handoffs | Created |
| `kit/plugins/content-tools/skills/artifact-to-post/SKILL.md` | Core — Phase 0, Phase 2 scrub gate verbatim, phase names | Modified |
| `kit/plugins/content-tools/references/source-resolution.md` | Phase 1 source table, claude.ai refusal text | Created |
| `kit/plugins/content-tools/references/post-assembly.md` | Phases 4, 5, 7, 8, 10 | Created |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Core — Step 2 scrub gate, Step 5 rescan, step headings | Modified |
| `kit/plugins/artifact-tools/references/diff-sources.md` | Mode table, default-branch resolution, PR-mode degradation | Created |
| `kit/plugins/artifact-tools/references/diff-page.md` | Severity table, cap-and-summarize budget, 16 MiB shrink loop | Created |
| `kit/plugins/artifact-tools/references/diff-publishing.md` | Durable-copy keying, publish/URL recording, failure fallback | Created |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` | Core — Step 4 scrub gate, empty-library stop, step headings | Modified |
| `kit/plugins/artifact-tools/references/prompt-resolution.md` | Mode table, PROMPTS_DIR resolver, single/library resolution | Created |
| `kit/plugins/artifact-tools/references/prompt-page.md` | Page requirements, six-value escaping table, copy-button script | Created |
| `kit/plugins/artifact-tools/references/prompt-publishing.md` | URL-record table, .artifact-url sidecar, render verification | Created |
| `tests/plugins/test-remaining-skill-splits.sh` | Objective test — word ceiling, link integrity, gate presence | Created |
| `tests/plugins/test-artifact-tools.sh` | Literals follow content into references | Modified |
| `tests/plugins/test-artifact-to-post.sh` | Config-key and ladder assertions follow moved content | Modified |
| `tests/plugins/test-memory-doctor-guard.sh` | Extracts parse check from core plus references | Modified |
| `tests/plugins/test-proposal-prompt-pipeline.sh` | Filter chip and frontmatter assertions follow references | Modified |
| `.github/workflows/check-plugin-versions.yml` | Wires 5 previously-unwired tests and new objective test | Modified |
| `.claude-plugin/marketplace.json` | 5 minor version bumps | Modified |
| `kit/plugins/*/CHANGELOG.md` | One entry per touched plugin | Modified |

## How it works

The six target skills totalled 10,681 words (canonical Python counter; `wc -w` undercount by 9–23 words per file on UTF-8-heavy content in C locale). Post-split the six cores total 3,392 words, a 68% reduction. Each skill's trigger cost — the words loaded on every invocation — drops to the core; the mechanics pay only when the relevant step is reached.

The critical constraint on `diff-artifact` and `prompt-artifact` was keeping the `security-scrub` gate in the core, not behind a reference. Publishing is irreversible. A gate behind a reference is a gate the model might not load. Both cores retain the scrub invocation, the `GATE RESULT: BLOCKED/CANCELLED/APPROVED` verdicts, and hard-stop language. The objective test asserts their presence by path in the core files, not merely somewhere under the plugin.

Each plugin's existing reference layout was matched rather than overridden. `artifact-tools` and `content-tools` already used plugin-level `references/` read via `${CLAUDE_PLUGIN_ROOT}/references/`; `skill-reviewer`, `memory-tools`, and `code-testing-agent` used per-skill `references/` directories. Mixing conventions inside one plugin was avoided.

The word ceiling is measured with Python rather than `wc -w` because the files contain multibyte characters (`—`, `≤`, `→`, `…`). `wc -w` is locale-dependent on these inputs: a standalone `—` is not a word in the C locale but is in C.UTF-8, a ~20-word swing per file. Three cores had shipped over the ceiling under C-locale counting and were trimmed after the CI runner reported failures.

Four existing tests that read these skill bodies as literal data were updated to follow the content to its new location. Five more tests that were passing locally but had never been wired into CI were added as named steps in the workflow, since a test not in a workflow stops running.

Behavioral verification ran all six skills through `claude -p` with the plugins loaded in throwaway temp directories. Every skill reached and read the references it needed, and every gate held: `artifact-to-post` stopped at the Phase 2 scrub gate and wrote nothing; `diff-artifact` stopped at the Step 2 gate before building a page; `prompt-artifact` stopped at the Step 4 gate with no URL recorded; `tdd-fix` wrote a failing test, iterated, and fixed the bug in one pass; `path-rules-advisor` refused to write without explicit confirmation; `optimizing-skill-frontmatter` read all four references and rewrote a fixture description to three-part form.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [split-remaining-plugin-skills.md](plans/split-remaining-plugin-skills.md)
