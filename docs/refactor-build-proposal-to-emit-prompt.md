# Make build-proposal converge on a saved prompt authored by write-prompt

> Refactor build-proposal so its decision-complete output is a saved, copy-pasteable prompt under docs/prompts/, authored by delegating to write-prompt, while dual-writing the legacy docs/proposals/ document.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [refactor-build-proposal-to-emit-prompt.md](plans/refactor-build-proposal-to-emit-prompt.md)
**Type:** refactor

## What shipped

- A command wrapper so the `disable-model-invocation` `write-prompt` skill could be invoked programmatically. The plan's Completion Report notes the first pass shipped a self-delegating wrapper that never loaded `SKILL.md`, and it was corrected to load the skill file by path.
- A fifth `proposal` prompt type in `write-prompt`, with its own template, `status:` (`gathering`/`converged`) and `modified:` frontmatter, an in-place rewrite rule, a caller-supplied `--out <path>` contract, and a pre-gathered-answers bypass (`--answers-gathered`) so a caller that already interviewed the user does not trigger a second interview.
- `build-proposal` Step 6 dual-writes the authoritative `docs/prompts/proposal-<slug>.md` (date-free, slug as identity) and a deprecated `docs/proposals/<slug>.md` copy. Step 8 hands off the prompt path with objective text first. Tier 0 writes nothing, and Tier 1 fills only a short subset of slots.
- `build` Step 1b, `artifact-shape.md`, and `prompt-artifact` (a fifth `proposal` filter chip) were updated to the prompt artifact.
- Two new tests (a pipeline smoke test and a fifth-type unit test) plus rewritten `build-proposal` and `build` tests, docs, and a plan-agent 6.0.0 release (major, because an artifact contract was removed).

> See [CHANGELOG 6.0.0](../kit/plugins/plan-agent/CHANGELOG.md#600--build-proposal-converges-on-a-saved-prompt-2026-07-28) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/commands/prompt.md` | Command wrapper (planned as `commands/write-prompt.md`) | Relocated (`write-prompt` renamed to `prompt` in plan-agent 8.0.0) |
| `kit/plugins/plan-agent/skills/prompt/SKILL.md` | Prompt-authoring skill (planned as `skills/write-prompt/SKILL.md`) | Relocated |
| `kit/plugins/plan-agent/skills/prompt/references/proposal-prompt-template.md` | Fifth template with proposal slots (planned under `skills/write-prompt/references/`) | Relocated |
| `kit/plugins/plan-agent/skills/build-proposal/SKILL.md` | Dual-write, prompt handoff, `--dir` retarget | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/references/artifact-shape.md` | Slot mapping, handoff fix | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Step 1b prompt path | Modified |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` | Gallery skill, fifth chip | Modified |
| `tests/plugins/test-proposal-prompt-pipeline.sh` | Pipeline smoke test | Created |
| `tests/plugins/test-write-prompt-proposal-type.sh` | Fifth-type unit test | Created |
| `tests/plugins/test-build-proposal.sh`, `tests/plugins/test-build-skill.sh` | Contract tests | Modified |
| `kit/plugins/artifact-tools/README.md`, `kit/plugins/artifact-tools/CHANGELOG.md` | artifact-tools docs | Modified |
| `docs/proposals/replace-proposal-doc-with-prompt.md` | Decision record cited by the plan | Found |

The paths `commands/write-prompt.md`, `skills/write-prompt/SKILL.md`, and `skills/write-prompt/references/proposal-prompt-template.md` no longer exist under those names. I could not verify the plugin-level README, CHANGELOG, `CLAUDE.md`, or `marketplace.json` edits file by file. The plan-agent 6.0.0 CHANGELOG entry exists.

## How it works

`build-proposal`'s `SKILL.md` now treats the saved prompt as authoritative. Its artifact table lists the legacy proposal doc at `<proposals-dir>/<slug>.md` as "deprecated, removed in 6.1.0". Step 6 writes the prompt by delegating to the prompt-authoring skill, passing the target path through `--out` so both sides agree on it. It also writes the deprecated legacy copy with a banner naming the prompt as authoritative.

The prompt skill, now `skills/prompt/SKILL.md`, documents `--out` and `--answers-gathered` in its `argument-hint` (`[system|task|creative|analytical] <intent or topic description>`) and treats a leading `proposal` token as the fifth type only alongside `--answers-gathered`. The proposal template lives in `skills/prompt/references/proposal-prompt-template.md`.

`kit/plugins/plan-agent/skills/build/SKILL.md` Step 1b interpolates whatever `build-proposal` reports, so it was updated to treat the artifact as a prompt path.

`prompt-artifact` gained a fifth filter chip. The artifact-tools CHANGELOG has an entry for it.

Divergence from the plan, recorded in its Completion Report: the wrapper could not simply mirror `deep-grill.md`. A command shadows a skill of the same name in the `Skill` namespace, so a self-delegating wrapper returns itself. The wrapper therefore loads the skill by path. The same defect was presumed in `commands/deep-grill.md` and `commands/documenting-plans.md`, left out of scope. The gallery was verified structurally, not visually or published.

## How to use it

```
/plan-agent:build-proposal <idea> [--dir <path>]
/plan-agent:prompt proposal --out docs/prompts/proposal-<slug>.md --answers-gathered
```

The second form is the unattended caller convention that `build-proposal` uses. Interactive users run `/plan-agent:prompt [system|task|creative|analytical] <intent>`.

## Commit history

The repository history available here is shallow, so the original implementation commit is not visible.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `d1640139` | 2026-12-14 | Fix stale paths and blocked shell patterns in project Claude config (#680) |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `a2b40163` | 2026-09-13 | feat(plan-agent): build-proposal chooses an approach before it authors (9.18.0) (#634) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [refactor-build-proposal-to-emit-prompt.md](plans/refactor-build-proposal-to-emit-prompt.md)
- Related docs: [replace-proposal-doc-with-prompt.md](proposals/replace-proposal-doc-with-prompt.md)
- Changelog: [plan-agent 6.0.0](../kit/plugins/plan-agent/CHANGELOG.md#600--build-proposal-converges-on-a-saved-prompt-2026-07-28)
