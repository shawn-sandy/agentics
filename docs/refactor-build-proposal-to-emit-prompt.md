# Make build-proposal Converge on a Saved Prompt Authored by write-prompt

> Refactor `build-proposal` so its decision-complete output is a saved, copy-pasteable prompt under `docs/prompts/`, authored by delegating to `write-prompt`, while dual-writing the legacy `docs/proposals/` document for one deprecation release.

<!-- generated:start -->

**Status:** Shipped 2026-07-29 **Plan:** [refactor-build-proposal-to-emit-prompt](plans/refactor-build-proposal-to-emit-prompt.md)
**Type:** refactor

## What shipped

- Created `kit/plugins/plan-agent/commands/write-prompt.md` — a thin command wrapper that loads the skill by path (working around a same-name shadowing issue) to unblock programmatic invocation while keeping `disable-model-invocation: true` in the skill frontmatter
- Added a fifth `proposal` prompt type to `write-prompt/SKILL.md` across all five phases (type table, technique matrix, XML layer mapping, template selection, Phase 7 `--out` path contract)
- Created `references/proposal-prompt-template.md` with 11 placeholder slots and an Assembled Example
- Added a caller-supplied `--out <path>` contract to `write-prompt` Phase 7 so callers dictate the path rather than both sides deriving one independently
- Added `status:`, `modified:`, and `generated-sha:` frontmatter keys to proposal prompts; in-place rewrite rule with drift detection via `generated-sha:`
- Added a pre-gathered-answers bypass to `write-prompt` Phase 2 (token-based, skips the interview when invoked from `build-proposal`)
- Updated `build-proposal/SKILL.md` to dual-write: invoke `write-prompt` with the proposal content, write `docs/prompts/proposal-{slug}.md`, and write a legacy `docs/proposals/` copy carrying a deprecation banner
- Updated `build/SKILL.md` Step 1b to reference the prompt path as the returned artifact
- Added a fifth `proposal` filter chip to `artifact-tools/skills/prompt-artifact/SKILL.md` with `<details>` collapse for long bodies
- Added `tests/plugins/test-proposal-prompt-pipeline.sh` and `tests/plugins/test-write-prompt-proposal-type.sh`; updated `test-build-proposal.sh` and `test-build-skill.sh`
- Bumped plan-agent to 6.0.0, artifact-tools minor bump

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/write-prompt/SKILL.md` | Fifth `proposal` type wired through all phases | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/SKILL.md` | Dual-write in Step 6, prompt handoff in Step 8, `--dir` retarget | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Step 1b prompt path, dirty-tree exclusion, abandonment contract | Modified |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` | Fifth filter chip and tolerance for new frontmatter keys | Modified |
| `tests/plugins/test-proposal-prompt-pipeline.sh` | Objective-verification test for the whole wiring | Created |
| `tests/plugins/test-write-prompt-proposal-type.sh` | Unit coverage for the fifth type | Created |
| `.claude-plugin/marketplace.json` | plan-agent 5.0.0 → 6.0.0 | Modified |

## How it works

Before this change, `build-proposal` ended by hand-writing a one-line `implementation-plan` invocation string — a string whose grammar had to be exact to avoid triggering conversion mode. The same warning appeared in triplicate across three files. `write-prompt` existed to author prompts properly, but `disable-model-invocation: true` blocked programmatic `Skill` invocation, and there was no command wrapper.

The command wrapper fix was mechanical: a thin `commands/write-prompt.md` file that loads the skill by path. The twist found during implementation was that a command whose body calls `Skill(skill: "plan-agent:write-prompt", ...)` would shadow the skill of the same name and return itself rather than loading SKILL.md. The shipped wrapper loads the skill file by path with a `Glob` fallback instead, and both new test files assert the by-path contract.

The `--out <path>` contract solves the path-agreement problem. `write-prompt`'s Phase 7 would otherwise derive its own directory and intent slug independently from the caller, naming a file that was never written. By passing the computed path explicitly, both sides agree by construction. The filename is `proposal-{slug}.md` with no date, so a multi-day loop resolves to the same file and `created:` / `modified:` frontmatter carry the dates instead.

The `generated-sha:` field makes the in-place rewrite rule safe. Without a durable record of the last write, an uncommitted previous round is indistinguishable from a hand edit. The skill records the hash of what it wrote; on a re-run it compares the current body hash against the recorded value and asks before overwriting only if they differ.

The dual-write in `build-proposal` Step 6 is the cutover mechanism. For this release (6.0.0), both the prompt (`docs/prompts/`) and the legacy document (`docs/proposals/`) are written, with the legacy copy carrying a deprecation banner naming the prompt as authoritative. The `docs/proposals/` path is planned for removal in 6.1.0.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [refactor-build-proposal-to-emit-prompt](plans/refactor-build-proposal-to-emit-prompt.md)
