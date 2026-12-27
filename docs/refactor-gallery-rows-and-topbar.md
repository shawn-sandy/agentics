# Give the galleries the row layout and shell the prototype specified

> Replace the plans gallery's card grid with the row list, in-flight band, and sticky topbar specified by `docs/prototypes/plans-site-redesign.html`, across all four galleries.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [refactor-gallery-rows-and-topbar.md](plans/refactor-gallery-rows-and-topbar.md)
**Type:** refactor

## What shipped

- The plans gallery's card grid became the prototype's dense row list (glyph, title, `type · effort` meta, date). The view toggle was deleted, and the `<a class="gallery-card">` splice unit that `scripts/merge-plans-index.mjs` depends on stayed unchanged.
- In-flight plans got a step-progress bar. The step counts are read from the plan HTML's `step-card` markup into `data-steps-done` and `data-steps-total` (_Why:_ this avoided adding a new spec field or parser).
- One sticky topbar with Home, Plans, Prototypes, Artifacts, and Social tabs, each with a count, now spans the galleries. The two stale templates (prototypes and social) adopted the shared token set and theme toggle, which removed the retired low-contrast `--subtle` token.
- A parity test now guards the three byte-identical build-script copies, and an end-to-end layout test guards the splice-unit and step-count constraints.
- Releases: plan-agent 7.7.0 (not the planned 7.6.0, because PR #505 took 7.6.0 first) and social-media-tools 2.21.0.

> See [CHANGELOG plan-agent 7.7.0](../kit/plugins/plan-agent/CHANGELOG.md#770--the-galleries-get-the-row-layout-and-one-shell-2026-08-01) and
> [social-media-tools v2.21.0](../kit/plugins/social-media-tools/CHANGELOG.md#v2210--2026-08-01--the-media-library-joins-the-shared-site-shell) for the authoritative feature lists.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/templates/plans-gallery.html` | Plans gallery template (rows, in-flight band, topbar) | Modified |
| `kit/plugins/plan-agent/templates/prototypes-gallery.html` | Prototypes gallery template | Modified |
| `kit/plugins/social-media-tools/templates/gallery.html` | Media gallery template | Modified |
| `docs/plans/build-index.sh` | Plans index builder (row markup, step counts) | Modified |
| `scripts/build-plans-index.sh` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/hooks/build-index.sh` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/hooks/build-artifacts-index.sh` | Artifacts index builder | Modified |
| `kit/plugins/plan-agent/hooks/build-prototypes-index.sh` | Prototypes index builder | Modified |
| `kit/plugins/plan-agent/skills/plans-library/SKILL.md` | Card heredoc kept in step | Modified |
| `kit/plugins/social-media-tools/skills/media-library/SKILL.md` | Topbar variables for the media generator | Modified |
| `docs/plans/index.html`, `docs/artifacts/index.html`, `docs/prototypes/index.html`, `docs/media/social/index.html` | Generated gallery indexes | Modified (regenerated) |
| `tests/plugins/test-gallery-row-layout.mjs` | Objective-verification test | Created |
| `tests/plugins/test-build-index-parity.mjs` | Checksum guard for the three build-script copies | Created |
| `kit/plugins/plan-agent/CHANGELOG.md`, `kit/plugins/social-media-tools/CHANGELOG.md`, `.claude-plugin/marketplace.json` | Release notes, versions | Modified |

All planned paths exist in the current tree.

## How it works

`kit/plugins/plan-agent/templates/plans-gallery.html` applies a row grid to `.gallery-card` itself and no longer carries `view-btn` or `list-view`. The three build scripts (`docs/plans/build-index.sh`, `scripts/build-plans-index.sh`, `kit/plugins/plan-agent/hooks/build-index.sh`) emit the row markup and `data-steps-done`/`data-steps-total` attributes. They currently hash identically (md5 `83eb92e4…`), which is what `tests/plugins/test-build-index-parity.mjs` enforces.

`kit/plugins/plan-agent/skills/plans-library/SKILL.md` carries a sixth copy of the card heredoc, because `tests/plugins/test-index-card-count.mjs` executes it. The artifacts and prototypes builders emit the row shape without a status glyph.

The topbar was added to the plans and prototypes templates. The media template `kit/plugins/social-media-tools/templates/gallery.html` was brought onto the shared tokens and topbar, and `media-library/SKILL.md` substitutes the count variables.

The plan's Completion Report records divergences. Status is selected off `[data-status]` rather than status classes, because a second class would hide cards from the merge driver's `CARD_RE`. The queued glyph dropped `opacity: .5` for contrast. The media gallery lost its colour transitions and its eight per-type badge hues. The topbar reads the resolved `plansDirectory` and computes tab hrefs relative to the output directory. Two verification steps were done by proxy.

Later work changed the tabs. Commit `5764be80` (plan-agent 9.22.1) dropped gallery tabs whose page does not exist, so the five-tab description reflects the plan's intent at ship time.

## How to use it

No new commands. The galleries are regenerated by the existing index builders and the `plans-library` skill:

```bash
bash docs/plans/build-index.sh
node tests/plugins/test-gallery-row-layout.mjs
node tests/plugins/test-build-index-parity.mjs
```

## Commit history

The repository history available here is shallow, so the original implementation commit is not visible.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `5764be80` | 2026-11-05 | fix(plan-agent): drop gallery tabs whose page does not exist (9.22.1) (#670) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [refactor-gallery-rows-and-topbar.md](plans/refactor-gallery-rows-and-topbar.md)
- Related docs: [refactor-plan-and-gallery-design.md](refactor-plan-and-gallery-design.md), [prototype](prototypes/plans-site-redesign.html)
- Changelog: [plan-agent 7.7.0](../kit/plugins/plan-agent/CHANGELOG.md#770--the-galleries-get-the-row-layout-and-one-shell-2026-08-01)
