# Refactor Build Proposal to Emit Prompt

> Rewired the plan-agent `build-proposal` pipeline to emit a structured prompt instead of a rendered HTML document, introducing the `proposal` prompt type and dual-write behaviour — shipped as plan-agent 6.0.0.

<!-- generated:start -->

**Status:** Shipped 2026-07-29  **Plan:** [refactor-build-proposal-to-emit-prompt.md](plans/refactor-build-proposal-to-emit-prompt.md)
**Type:** refactor

## What shipped

- `build-proposal` now emits a `write-prompt` pipeline output rather than directly rendering HTML, decoupling content generation from presentation.
- Introduced the `proposal` prompt type, which carries the structured proposal fields (objective, context, steps, rationale) in a stable schema.
- Dual-write behaviour: on a `write-prompt` run the prompt is written to the prompts directory and the HTML is rendered from that file, making the prompt the source of truth.
- Shipped as `plan-agent` 6.0.0 (major bump for pipeline interface change).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/plan-agent/skills/build-proposal/SKILL.md` | Pipeline refactor | Modified |
| `kit/plugins/plan-agent/skills/write-prompt/SKILL.md` | New downstream consumer | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | v6.0.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent major bump | Modified |

## How it works

Before this change, `build-proposal` wrote HTML directly. That meant the proposal content was embedded in the render output with no machine-readable intermediate form. If a user wanted to edit the proposal before rendering, they had to edit HTML.

The refactored pipeline runs `build-proposal` to collect and structure the proposal content, then hands it to `write-prompt` as a `proposal`-typed prompt file. `write-prompt` renders HTML from the prompt file. The dual-write path means both the `.prompt.md` file and the rendered HTML are always in sync: regenerating the HTML requires only re-running `write-prompt` on the existing prompt file.

The major version bump reflects the interface change: downstream callers that expected `build-proposal` to produce HTML needed to update to call `write-prompt` explicitly.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [refactor-build-proposal-to-emit-prompt.md](plans/refactor-build-proposal-to-emit-prompt.md)
