# Stop paying 10,776 words for guidance nobody reads yet

> Split five monolithic `plan-agent` skills into SKILL.md cores under 600 words, with mechanics moved to `references/` files loaded on demand.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
**Type:** refactor

## What shipped

- `build`, `finalize-plan`, `documenting-plans`, `plan-status`, and `setup-sites` were each split into a core plus `references/*.md` (16 reference files). Why: a SKILL.md body is paid in full on every trigger, and an ordinary run reads a fraction of it.
- Current core word counts (Python count of each `SKILL.md`): `build` 597, `finalize-plan` 573, `plan-status` 555, `setup-sites` 461, `documenting-plans` 447 — all under the 600 ceiling.
- `build`'s re-render subroutine deliberately stayed in the core because every step calls it.
- `tests/plugins/test-progressive-disclosure.sh` added as the objective gate: word ceiling plus link integrity in both directions (no orphan references, no dangling links).
- Existing contract tests (`test-build-skill.sh`, `test-finalize-all-flag.sh`, `test-setup-sites.sh`) had their section extractors taught to resolve headings across the core and `references/`.
- Redundant hand-maintained Tables of Contents removed from `documenting-plans` and `plan-status`; no frontmatter `description` changed.
- Shipped as plan-agent 7.6.0.

> See [CHANGELOG 7.6.0](../kit/plugins/plan-agent/CHANGELOG.md#760--five-skills-split-into-cores-plus-references-2026-08-01) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Core: trigger, step names, re-render subroutine | Modified |
| `kit/plugins/plan-agent/skills/build/references/{invocation,resolve-plan,author-plan-chain,completion-gates}.md` | On-demand mechanics | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Core | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/{resolve-and-modes,sweep-mode,evidence-analysis,write-completions}.md` | On-demand mechanics | Created |
| `kit/plugins/plan-agent/skills/documenting-plans/SKILL.md` | Core | Modified |
| `kit/plugins/plan-agent/skills/documenting-plans/references/{resolve-and-preconditions,gather-evidence,doc-template}.md` | On-demand mechanics | Created |
| `kit/plugins/plan-agent/skills/plan-status/SKILL.md` | Core | Modified |
| `kit/plugins/plan-agent/skills/plan-status/references/{single-file-flow,bulk-mode,type-classification}.md` | On-demand mechanics | Created |
| `kit/plugins/plan-agent/skills/setup-sites/SKILL.md` | Core | Modified |
| `kit/plugins/plan-agent/skills/setup-sites/references/{preflight,scaffold,enable-and-verify}.md` | On-demand mechanics | Created |
| `tests/plugins/test-progressive-disclosure.sh` | Objective gate | Created |
| `tests/plugins/test-build-skill.sh`, `test-finalize-all-flag.sh`, `test-setup-sites.sh` | Behavior-preservation tests | Modified |
| `.github/workflows/check-plugin-versions.yml` | Planned named step | Relocated — the workflow now runs `bash tests/run-all.sh`; no step names `test-progressive-disclosure.sh` |
| `kit/plugins/plan-agent/CHANGELOG.md`, `.claude-plugin/marketplace.json` | 7.6.0 entry and bump | Modified |

All 24 planned file paths that exist as files were found. Later work (e.g. `completion-gates.md` and `write-completions.md` in 9.4.0) has modified some of these files since.

## How it works

The test came first (Step 1): `tests/plugins/test-progressive-disclosure.sh` counts words in Python (not `wc -w`, which drifts with locale), requires at least one reference file per skill, and checks links in both directions.

Each split moved section text out of the core and replaced it with a named step linking its reference. For `build`, `references/author-plan-chain.md` carries the no-plan chain (Step 1b), which only fires when no plan is named, and `references/completion-gates.md` carries the completion gates. `finalize-plan` moved its `--all` sweep and legacy HTML path out; `plan-status` moved bulk mode and type classification; `setup-sites` moved preflight, scaffold, and enable-and-verify blocks.

For `documenting-plans`, the three references are the ones this very doc follows: `resolve-and-preconditions.md` (Steps 0–2), `gather-evidence.md` (Steps 3–7), and `doc-template.md` (Steps 8–9).

The extractors in the existing tests were taught the new layout rather than relaxing their assertions, so a dropped rule still fails. The plan's CI-wiring step has since been superseded by the suite runner.

## How to use it

The skills' activation text is unchanged by the split (descriptions byte-identical). Examples from current frontmatter:

- `build`: "Implements a plan file that already exists. Walks its steps, ticks the spec, re-renders, and runs the completion gates." Arguments: `[<plan.md|plan.html>] [<objective>] [--type ...] [--dir <path>] [--sequential] [--workflow] [--max <n>] [--worker-model <alias>]`
- `finalize-plan`: `[plan-file.md|.html] [--all] [--dir <path>]`
- `plan-status`: `[plan-file-path | directory] [--all] [--force]`
- `documenting-plans`: `[plan-file-path]`
- `setup-sites`: scaffolds GitHub Pages publishing.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `3263bbc9` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
- Related docs: [split-remaining-plugin-skills](split-remaining-plugin-skills.md), [remove-skill-process-imperatives](remove-skill-process-imperatives.md)
- Changelog: [plan-agent 7.6.0](../kit/plugins/plan-agent/CHANGELOG.md)
