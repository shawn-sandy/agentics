# Say the recap workflow once, not three times

> Extract the shared gather/scrub/build/publish workflow from three artifact-tools recap commands into `references/recap-core.md`, reducing duplication from 1,568 shared words to under 50 identical lines.

<!-- generated:start -->

**Status:** Shipped 2026-08-01 **Plan:** [extract-recap-command-core.md](plans/extract-recap-command-core.md)
**Type:** refactor

## What shipped

- Added `kit/plugins/artifact-tools/references/recap-core.md` — shared gather/scrub/build/publish workflow used by all three recap commands
- `eng-recap.md` reduced to engineer framing, section list, and `eng-artifact-url:` republish key
- `team-recap.md` reduced to whole-team framing, section list, and `team-artifact-url:` republish key
- `product-doc.md` reduced to product framing, section list, and `product-artifact-url:` republish key
- Each command still carries the `artifact-url:` prohibition (that key belongs to `session-artifact`)
- `product-doc` gained the page-build requirements and SVG-inlining destination it previously lacked
- `tests/plugins/test-recap-command-dedupe.sh` — asserts pairwise identical lines < 50, each command under 500 words, correct key assignments
- `tests/plugins/test-artifact-tools.sh` retargeted: check and gather assertions moved from `commands/*.md` to `references/recap-core.md`
- `tests/plugins/test-remaining-skill-splits.sh` widened to include commands as linkers (not just skills)
- artifact-tools bumped to next minor version in `.claude-plugin/marketplace.json`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/recap-core.md` | Shared workflow (gather, scrub, build, publish, republish URL) | Created |
| `kit/plugins/artifact-tools/commands/eng-recap.md` | Engineer framing + `eng-artifact-url:` key | Modified |
| `kit/plugins/artifact-tools/commands/team-recap.md` | Whole-team framing + `team-artifact-url:` key | Modified |
| `kit/plugins/artifact-tools/commands/product-doc.md` | Product framing + `product-artifact-url:` key | Modified |
| `.claude-plugin/marketplace.json` | artifact-tools minor version bump | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | Refactor entry | Modified |
| `tests/plugins/test-recap-command-dedupe.sh` | Deduplication objective test | Created |
| `.github/workflows/check-plugin-versions.yml` | New test wired in | Modified |

## How it works

**Inventory pass.** The three command files were diffed pairwise and all 68 all-three identical lines were classified as either "shared workflow" (the gather/scrub/build/publish steps) or "coincidental match" (section headings whose content varies per audience). Only the former went into the shared file.

**`recap-core.md`.** The file owns the PR and session gathering logic (including the 20-file diff cap and `--name-only` fallback), the blocking `security-scrub` gate, page build, publish, local-HTML fallback, and the republish-record protocol parameterised by key name. It contains no audience-specific words (`engineer`, `stakeholder`, `glossary`).

**Three-way key separation.** The plan identified the sharpest edge of the refactor: four distinct `artifact-url`-family keys live on the same session record. Each command owns exactly one key (`eng-artifact-url:`, `team-artifact-url:`, `product-artifact-url:`), and each still explicitly prohibits writing `artifact-url:` — the key that belongs to `session-artifact`. Verification was done per-file with grep rather than across files, because the prohibition text names keys the command must not write.

**Downstream test fixes.** `test-artifact-tools.sh` checks 8, 8b, and 9 previously asserted that the PR-gather block and diff cap lived inside `commands/*.md`. After extraction those checks were retargeted to `recap-core.md`, plus new assertions that each command loads the core and that none keeps a second gather block. `test-remaining-skill-splits.sh` was widened to glob commands alongside skills when checking for orphaned references.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [extract-recap-command-core.md](plans/extract-recap-command-core.md)
