# Make plan status and checkbox flows Markdown-first

> Point `finalize-plan` and the implementation-plan status/checkbox gates at the Markdown spec and retire the byte-for-byte frozen-string contracts that HTML surgery depended on.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [make-plan-status-flows-md-first.md](plans/make-plan-status-flows-md-first.md)
**Type:** refactor

## What shipped

- `parseSpecMarkdown` reads `- [x]` criteria bullets, `[x]` step markers and a `## Completion Report` section into a separate `progress` return key, leaving the content `sections` object untouched (so the extract → digest → parse round trip stays comparable).
- The renderer (`plan-shell.mjs`, `build-plan-html.mjs`) emits checked inputs, completed step cards, the initial progress bar, a derived completion checklist and the report list from that state, so tools never edit the HTML.
- The plugin-bundled renderer copies under `kit/plugins/plan-agent/scripts/` were synced byte-identically (marketplace installs run the bundled copy).
- `finalize-plan` was rewritten around spec mode (frontmatter status, checkbox flips, step markers, Completion Report, explicit re-render) with a legacy HTML fallback for plans with no sibling spec.
- The `implementation-plan` Step 6 and Step 8 gates now flip state in the spec and re-render; `section-catalog.md` and `SKELETON.md` document the syntax.
- The frozen-string test was replaced with behavioural progress assertions, and plan-agent shipped as 2.20.0.


> See [CHANGELOG v2.20.0](../kit/plugins/plan-agent/CHANGELOG.md#2200--markdown-first-status-and-checkbox-flows-phase-3-2026-07-12) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `scripts/lib/plan-spec.mjs` | Spec parser (progress key) | Modified |
| `scripts/lib/plan-shell.mjs` | Presentation shell, progress-aware blocks | Modified |
| `scripts/build-plan-html.mjs` | Renderer CLI, wires progress through | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled copy of the renderer | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Bundled copy of the parser | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled copy of the shell | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Skill instructions (spec mode + legacy mode) | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill instructions (Step 6/8 gates) | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | Section syntax catalog | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | Plan skeleton with unchecked criteria bullets | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin README | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (2.20.0 entry) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Progress-state tests | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | Pins md/html argument hint and spec-mode contract | Modified |

## How it works

**Parsing.** `parseSpecMarkdown` in `scripts/lib/plan-spec.mjs` returns `{ metadata, sections, progress, nextSteps, previews }` today; `progress` carries steps, criteria and report state separately from `sections`, which is what the plan's step 1 asked for (`nextSteps` and `previews` were added by later work).

**Rendering.** `scripts/lib/plan-shell.mjs` and `scripts/build-plan-html.mjs` derive every completion representation — checkbox `checked` state, completed step cards, progress bar, the `cc1–cc3` checklist, all-complete state and the report list — from the parsed progress, replacing the frozen strings that `finalize-plan` used to find-and-replace.

**Bundled copies.** The same three files exist under `kit/plugins/plan-agent/scripts/`; a parity test keeps them byte-identical.

**Skills.** `finalize-plan/SKILL.md` edits the Markdown spec and re-renders when a sibling spec exists, falling back to HTML edits only for legacy plans. `implementation-plan/SKILL.md` Step 6 and Step 8 flip spec state instead of editing HTML attributes.

**Known leftover.** The plan's Completion Report notes that legacy plans without a sibling spec are still finalized via direct HTML edits by design.
## How to use it

`finalize-plan` accepts an md or html plan path (the argument hint is pinned by `tests/plugins/test-finalize-all-flag.sh`). To see the flow end to end: flip a `- [ ]` criterion to `- [x]` in a spec, then run `node scripts/build-plan-html.mjs <spec>.md` and confirm the HTML checkbox, progress bar and completion checklist follow.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `4ea52b9` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c31569` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `417a957` | 2026-09-26 | feat(plan-agent): offer prototype and design canvas together in Step 8 (9.19.0) (#640) |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b8cfa1f` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f10` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `3263bbc` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `22e2280` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [make-plan-status-flows-md-first.md](plans/make-plan-status-flows-md-first.md)
- Related docs: [`reference-md-spec-in-plan-prompts`](reference-md-spec-in-plan-prompts.md)
- Changelog: [CHANGELOG v2.20.0](../kit/plugins/plan-agent/CHANGELOG.md#2200--markdown-first-status-and-checkbox-flows-phase-3-2026-07-12)
