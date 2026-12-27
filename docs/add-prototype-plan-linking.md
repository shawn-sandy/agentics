# Make a plan and its prototype aware of each other

> A plan and its prototype now link to each other and share a persisted data model, and a PostToolUse hook flags when a prototype drifts from it.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-prototype-plan-linking.md](plans/add-prototype-plan-linking.md) **Type:** feature

## What shipped

- Added a `#proto-model` JSON block to `PROTOTYPE-SKELETON.html`.
- Pinned the `{{SOURCE_PLAN}}` contract and serialized the derived model into the prototype in `prototype/SKILL.md`.
- Wrote `prototype:` and `proto-model:` back into the source plan's frontmatter before the prototype is written.
- Threaded `prototype` through the renderer (`plan-prototype` meta tag and header link) and added a prototype chip to the plans gallery card.
- Added `hooks/check-prototype-drift.py` and registered it in `hooks/dispatch.py`.
- Added three tests and documented the keys and hook; bumped plan-agent to 4.4.0.

> See [CHANGELOG plan-agent v4.4.0](../kit/plugins/plan-agent/CHANGELOG.md#440--a-plan-and-its-prototype-know-about-each-other-2026-07-26) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/prototype/reference/PROTOTYPE-SKELETON.html` | add the `#proto-model` JSON block | Modified |
| `kit/plugins/plan-agent/skills/prototype/SKILL.md` | pin the `proto-source` format, serialize the model, write the link back into the source plan spec | Modified |
| `scripts/lib/plan-shell.mjs` | optional `plan-prototype` meta tag and the header link (repo-root source) | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | byte-identical re-copy of the above | Modified |
| `scripts/build-plan-html.mjs` | thread the `prototype` frontmatter key into both `metaTags()` and `header()` (repo-root source) | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | byte-identical re-copy of the above | Modified |
| `kit/plugins/plan-agent/hooks/build-index.sh` | prototype chip on the plans gallery card | Modified |
| `scripts/build-plans-index.sh` | byte-identical re-copy of the above | Modified |
| `docs/plans/build-index.sh` | byte-identical re-copy of the above | Modified |
| `kit/plugins/plan-agent/hooks/check-prototype-drift.py` | the drift comparison | Created |
| `kit/plugins/plan-agent/hooks/dispatch.py` | fan out to the drift check on prototype writes | Modified |
| `kit/plugins/plan-agent/README.md` | document the new hook and the `prototype:` / `plan-prototype` keys | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 4.4.0 entry | Modified |
| `.claude-plugin/marketplace.json` | bump plan-agent 4.3.1 to 4.4.0 | Modified |
| `tests/plugins/test-prototype-plan-link.mjs` | objective test | Created |
| `tests/plugins/test-prototype-drift.sh` | drift-hook cases | Created |
| `tests/plugins/test-build-plan-html.mjs` | back-compat case for specs with no `prototype:` key | Modified |

## How it works

`kit/plugins/plan-agent/skills/prototype/SKILL.md` and `reference/PROTOTYPE-SKELETON.html` hold the prototype-side contract. On the plan side, `scripts/lib/plan-shell.mjs` and `scripts/build-plan-html.mjs` (with byte-identical copies under `kit/plugins/plan-agent/scripts/`) emit the optional `plan-prototype` meta tag and header link; `hooks/build-index.sh` adds the gallery chip, with its copies at `scripts/build-plans-index.sh` and `docs/plans/build-index.sh`.

The drift hook `kit/plugins/plan-agent/hooks/check-prototype-drift.py` runs two comparisons: the prototype's `#proto-model` against the table headers and form field names in the same file, and against the plan's `proto-model:` frontmatter. `hooks/dispatch.py` fans out to it on prototype writes, sharing the existing time budget, so no `hooks.json` change was needed. Tests: `test-prototype-plan-link.mjs`, `test-prototype-drift.sh`, and a back-compat case in `test-build-plan-html.mjs`.

## How to use it

Run `/plan-agent:prototype <plan.html|plan.md | image | figma-url | one-line idea>`. For a plan input, the skill writes `prototype:` and `proto-model:` into the plan's frontmatter; the plan page then shows a link to the prototype, and editing either side triggers the drift check.

## Commit history

Commits touching the plan file and the shipped source paths (shared files such as `marketplace.json`, READMEs and CHANGELOGs excluded because every release touches them).

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b9` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `5764be8` | 2026-11-05 | fix(plan-agent): drop gallery tabs whose page does not exist (9.22.1) (#670) |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c31569` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `b208ab0` | 2026-09-04 | fix(plan-agent): stop the prototype store handing render() shapes it cannot walk (9.13.2) (#620) |
| `b8cfa1f` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `d2e9f10` | 2026-09-02 | feat: polish the plan-document HTML output (#617) |
| `37cc607` | 2026-08-30 | docs(plan-agent): reconcile skill total and dispatch hook count (9.10.2) (#612) |
| `22e2280` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-prototype-plan-linking.md](plans/add-prototype-plan-linking.md)
- Related docs: None found.
- Changelog: [CHANGELOG plan-agent v4.4.0](../kit/plugins/plan-agent/CHANGELOG.md#440--a-plan-and-its-prototype-know-about-each-other-2026-07-26)
