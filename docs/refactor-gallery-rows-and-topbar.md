# Give the galleries the row layout and shell the prototype specified

> Replace the plans gallery card grid with the row list, in-flight band and sticky topbar from `docs/prototypes/plans-site-redesign.html`, and bring the other galleries onto the same shell.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [refactor-gallery-rows-and-topbar.md](plans/refactor-gallery-rows-and-topbar.md)
**Type:** refactor

## What shipped

- The plans gallery renders one dense row per plan (status glyph, title, `type · effort`, date) with the card grid and view toggle removed.
- In-flight plans get a left-border band, bold title and a step-progress bar derived from the plan's own rendered HTML (`data-steps-done` / `data-steps-total`).
- One sticky topbar (Home, Plans, Prototypes, Artifacts, Social, with counts read from disk) is shared by all four galleries.
- The prototypes and social (media library) galleries moved onto the shared token set, theme toggle and pre-paint theme script; artifacts and prototypes emit the row shape (artifacts without a status glyph).
- The three byte-identical build-index scripts, the `plans-library` and `media-library` skills were kept in step; all four indexes were regenerated.
- Added `test-gallery-row-layout.mjs` and `test-build-index-parity.mjs`.


> See [CHANGELOG v7.7.0](../kit/plugins/plan-agent/CHANGELOG.md#770--the-galleries-get-the-row-layout-and-one-shell-2026-08-01) for the authoritative feature list (the plan targeted 7.6.0; the shipped heading is 7.7.0, since 7.6.0 was taken by another change).

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Gallery template (rows, band, topbar) | Modified |
| `kit/plugins/plan-agent/templates/prototypes-gallery.html` | Prototypes gallery template | Modified |
| `kit/plugins/social-media-tools/templates/gallery.html` | Media library template | Modified |
| `docs/plans/build-index.sh` | Index build script (copy 1 of 3) | Modified |
| `scripts/build-plans-index.sh` | Index build script (copy 2 of 3) | Modified |
| `kit/plugins/plan-agent/hooks/build-index.sh` | Index build script (copy 3 of 3) | Modified |
| `kit/plugins/plan-agent/hooks/build-artifacts-index.sh` | Artifacts gallery builder | Modified |
| `kit/plugins/plan-agent/hooks/build-prototypes-index.sh` | Prototypes gallery builder | Modified |
| `kit/plugins/plan-agent/skills/plans-library/SKILL.md` | Card heredoc mirror | Modified |
| `kit/plugins/social-media-tools/skills/media-library/SKILL.md` | Topbar variables in gallery generator | Modified |
| `docs/plans/index.html` | Generated plans gallery | Modified (regenerated) |
| `docs/artifacts/index.html` | Generated artifacts gallery | Modified (regenerated) |
| `docs/prototypes/index.html` | Generated prototypes gallery | Modified (regenerated) |
| `docs/media/social/index.html` | Generated social gallery | Modified (regenerated) |
| `tests/plugins/test-gallery-row-layout.mjs` | Objective-verification test | Created |
| `tests/plugins/test-build-index-parity.mjs` | Checksum guard for the three build-script copies | Created |
| `.claude-plugin/marketplace.json` | Marketplace versions | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes | Modified |
| `kit/plugins/social-media-tools/CHANGELOG.md` | 2.21.0 entry | Modified |

## How it works

**Parity first.** `tests/plugins/test-build-index-parity.mjs` hashes the three build-script copies so the row-shape edit cannot diverge between them.

**Rows.** Per the CHANGELOG, each plan is a bare anchor directly inside `#galleryGrid` — no `<li>` or wrapper — because the merge driver splices over everything between the first and last card; status is selected off `[data-status]` rather than `.s-*` classes for the same reason. Step counts come from the `step-card` markup in each plan's rendered HTML, with the `N / M steps` text server-rendered and the bar drawn at load time.

**Topbar.** Each gallery declares an opaque `background` before the `color-mix` value, marks the current tab with `aria-current="page"`, and counts come from disk. A later fix (`fix(plan-agent): drop gallery tabs whose page does not exist (9.22.1)`) made the topbar omit tabs whose page is missing.

**Other galleries.** The prototypes gallery and the media library adopted the shared tokens (the prototypes gallery had still used a `--subtle` colour measuring 2.5:1). Artifacts rows omit the status glyph because their cards carry `data-status=""`.

**Versions.** The plan called for plan-agent 7.5.0 → 7.6.0 and social-media-tools 2.20.1 → 2.21.0; the plan-agent changelog entry that shipped the gallery work is 7.7.0, while social-media-tools matches `v2.21.0 — 2026-08-01 — The media library joins the shared site shell`.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `d164013` | 2026-12-14 | Fix stale paths and blocked shell patterns in project Claude config (#680) |
| `5764be8` | 2026-11-05 | fix(plan-agent): drop gallery tabs whose page does not exist (9.22.1) (#670) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [refactor-gallery-rows-and-topbar.md](plans/refactor-gallery-rows-and-topbar.md)
- Related docs: [`refactor-plan-and-gallery-design`](refactor-plan-and-gallery-design.md)
- Changelog: [CHANGELOG v7.7.0](../kit/plugins/plan-agent/CHANGELOG.md#770--the-galleries-get-the-row-layout-and-one-shell-2026-08-01); [CHANGELOG v2.21.0](../kit/plugins/social-media-tools/CHANGELOG.md#v2210--2026-08-01--the-media-library-joins-the-shared-site-shell)
