# Make plan status and checkbox flows Markdown-first

> Point `finalize-plan` and the implementation-plan status/checkbox gates at the Markdown spec — checkbox flips plus frontmatter edits plus a re-render via `build-plan-html.mjs`.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [make-plan-status-flows-md-first.md](plans/make-plan-status-flows-md-first.md)
**Type:** refactor

## What shipped

- `parseSpecMarkdown` reads `- [x]` criteria bullets, `[x]` step markers, and a `## Completion Report` section into a separate `progress` return key, leaving the content sections untouched (_Why:_ the extract-digest-parse round-trip compares content sections).
- The renderer (`plan-shell.mjs`, `build-plan-html.mjs`) derives checked inputs, completed step cards, the initial progress bar, the completion checklist, and the report list from that progress state.
- The bundled renderer copies under `kit/plugins/plan-agent/scripts/` were kept in sync with the repo-root sources.
- `finalize-plan` works in spec mode (edit the Markdown, then re-render) when a sibling spec exists, with a legacy HTML fallback for plans without one.
- `implementation-plan` Step 6 and Step 8 gates flip state in the spec, and `section-catalog.md` and `SKELETON.md` document the checkbox syntax.
- The byte-for-byte frozen-string test was replaced by behavioural progress assertions, and the plugin docs and version were updated.

> See [CHANGELOG 2.20.0](../kit/plugins/plan-agent/CHANGELOG.md#220--markdown-first-status-and-checkbox-flows-phase-3-2026-07-12) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/lib/plan-spec.mjs` | Spec parser, including progress state | Modified |
| `scripts/lib/plan-shell.mjs` | HTML shell/blocks renderer | Modified |
| `scripts/build-plan-html.mjs` | Renderer entry point | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled renderer copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-spec.mjs` | Bundled parser copy | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled shell copy | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md` | Section syntax catalog | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md` | Plan skeleton | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin docs | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes | Modified |
| `.claude-plugin/marketplace.json` | Marketplace version entry | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Progress-state tests | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | `finalize-plan` contract test | Modified |

All planned paths exist in the current tree.

## How it works

`scripts/lib/plan-spec.mjs` exposes `parseSpecMarkdown`, which returns `{ metadata, sections, progress, nextSteps, previews }`. The `progress` key carries checkbox and report state, so the content sections are unchanged. Later plans have added keys such as `previews` and phase handling.

`scripts/lib/plan-shell.mjs` and `scripts/build-plan-html.mjs` turn `progress` into the HTML state that `finalize-plan` used to write by hand. Because marketplace installs run the bundled copy, the three renderer files are mirrored under `kit/plugins/plan-agent/scripts/`.

`kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` is a `disable-model-invocation` skill with `argument-hint: "[plan-file.md|.html] [--all] [--dir <path>]"`. In spec mode it edits frontmatter `status`, flips checkboxes, adds a Completion Report, and re-renders. Legacy plans with no sibling spec keep direct HTML edits. The plan's Completion Report records that this legacy path was kept deliberately, to be retired by a later backfill phase.

The `implementation-plan` gates and its `section-catalog.md` and `SKELETON.md` were updated so authoring no longer touches HTML attributes. Several later commits have since modified the renderer and skills, for example 9.14.0–9.17.0 and 9.23.0, so the present code goes beyond this plan.

## How to use it

```
/plan-agent:finalize-plan docs/plans/my-plan.md      # spec mode: edits the .md, re-renders
/plan-agent:finalize-plan docs/plans/my-plan.html    # accepts the HTML path too
/plan-agent:finalize-plan --all --dir docs/plans     # sweep unmarked plans
```

To render a spec by hand: `node scripts/build-plan-html.mjs`.

## Commit history

Showing the 12 commits in the available (shallow) history that touch the plan or its main resolved files.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b92` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c315692` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `19a9ae83` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e8` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b8cfa1fd` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f101` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `3263bbc9` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [make-plan-status-flows-md-first.md](plans/make-plan-status-flows-md-first.md)
- Related docs: none found
- Changelog: [plan-agent 2.20.0](../kit/plugins/plan-agent/CHANGELOG.md#220--markdown-first-status-and-checkbox-flows-phase-3-2026-07-12)
