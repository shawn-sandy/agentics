# Refactor build-proposal to emit a saved prompt

> Refactor `build-proposal` so its decision-complete output is a saved, copy-pasteable prompt under docs/prompts/, authored by delegating to write-prompt, with the legacy proposal dual-written for one release.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [refactor-build-proposal-to-emit-prompt.md](plans/refactor-build-proposal-to-emit-prompt.md)
**Type:** refactor

## What shipped

- Added a thin command wrapper so `write-prompt` can be invoked programmatically, and a fifth `proposal` prompt type with its own template (`proposal-prompt-template.md`).
- Wired the `proposal` type through the prompt skill's phases and added a pre-gathered-answers bypass so `build-proposal` (which has already interviewed the user) does not re-interview.
- `build-proposal` Step 6 dual-writes: a prompt at `{prompts-dir}/proposal-{slug}.md` (date-free, slug is the identity) plus the legacy `docs/proposals/` document; Tier 0 writes nothing and Tier 1 emits a short-slot prompt.
- `artifact-shape.md` gained the section-to-slot mapping; `build` Step 1b now consumes a prompt path; `prompt-artifact` gained a fifth `proposal` filter chip and tolerates `status:`/`modified:` frontmatter.
- Tests added/updated for the pipeline and the fifth type; plan-agent shipped 6.0.0 and artifact-tools 1.8.0.


> See [CHANGELOG v6.0.0](../kit/plugins/plan-agent/CHANGELOG.md#600--build-proposal-converges-on-a-saved-prompt-2026-07-28) and [CHANGELOG v1.8.0](../kit/plugins/artifact-tools/CHANGELOG.md#180---2026-07-29) for the authoritative feature lists.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/plan-agent/commands/write-prompt.md` | Command wrapper | Relocated → `kit/plugins/plan-agent/commands/prompt.md` |
| `kit/plugins/plan-agent/skills/write-prompt/references/proposal-prompt-template.md` | Fifth prompt template | Relocated → `kit/plugins/plan-agent/skills/prompt/references/proposal-prompt-template.md` |
| `kit/plugins/plan-agent/skills/write-prompt/SKILL.md` | Skill instructions | Relocated → `kit/plugins/plan-agent/skills/prompt/SKILL.md` |
| `kit/plugins/plan-agent/skills/build-proposal/SKILL.md` | Skill instructions (dual-write) | Modified |
| `kit/plugins/plan-agent/skills/build-proposal/references/artifact-shape.md` | Slot mapping reference | Modified |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Step 1b prompt path | Modified |
| `kit/plugins/artifact-tools/skills/prompt-artifact/SKILL.md` | Fifth filter chip | Modified |
| `tests/plugins/test-proposal-prompt-pipeline.sh` | Objective-verification test | Created |
| `tests/plugins/test-write-prompt-proposal-type.sh` | Unit coverage for the fifth type | Created |
| `tests/plugins/test-build-proposal.sh` | Dual-write contract checks | Modified |
| `tests/plugins/test-build-skill.sh` | Step 1b assertions | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin README | Modified |
| `kit/plugins/artifact-tools/README.md` | Plugin README | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 6.0.0 entry | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | Fifth-chip entry (1.8.0) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace versions | Modified |
| `CLAUDE.md` | Plugin table rows | Modified |
| `README.md` | build-proposal artifact path | Modified |

## How it works

**Rename divergence.** The plan names `write-prompt`; the shipped skill is now `kit/plugins/plan-agent/skills/prompt/` with `commands/prompt.md`, and its `argument-hint` is `[system|task|creative|analytical] <intent or topic description>`. The three `write-prompt/*` paths in the plan therefore resolve to the new `prompt` locations (Relocated). `proposal-prompt-template.md` sits beside the other templates (`task-`, `system-`, `creative-`, `analytical-`) in `skills/prompt/references/`.

**Dual-write.** `build-proposal/SKILL.md` Step 6 delegates authoring to the prompt skill with the Step 5 bypass token and writes the legacy `docs/proposals/` artifact alongside it. `references/artifact-shape.md` maps proposal sections to the template's slots.

**Consumers.** `build/SKILL.md` Step 1b treats the returned artifact as a prompt path. `prompt-artifact/SKILL.md` renders the new `proposal` chip; `kit/plugins/artifact-tools/CHANGELOG.md` records it under a "fifth `proposal` filter chip" entry in 1.8.0.

**Tests.** `tests/plugins/test-proposal-prompt-pipeline.sh` and `tests/plugins/test-write-prompt-proposal-type.sh` exist; the existing build-proposal and build-skill tests were rewritten to the dual-write contract. Later history shows `build-proposal` was reworked again (e.g. "build-proposal chooses an approach before it authors", 9.18.0).
## How to use it

```text
/plan-agent:build-proposal <idea> [--dir <path>] [--tier 0|1|2]   # saves docs/prompts/proposal-<slug>.md
```

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `d164013` | 2026-12-14 | Fix stale paths and blocked shell patterns in project Claude config (#680) |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `3056b57` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `a2b4016` | 2026-09-13 | feat(plan-agent): build-proposal chooses an approach before it authors (9.18.0) (#634) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [refactor-build-proposal-to-emit-prompt.md](plans/refactor-build-proposal-to-emit-prompt.md)
- Related docs: [`merge-plan-interview-into-plan-agent`](merge-plan-interview-into-plan-agent.md)
- Changelog: [CHANGELOG v6.0.0](../kit/plugins/plan-agent/CHANGELOG.md#600--build-proposal-converges-on-a-saved-prompt-2026-07-28)
