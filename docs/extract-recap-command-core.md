# Extract Recap Command Core

> Extracts the shared recap workflow from three `artifact-tools` commands into a single `references/recap-core.md`, reducing 1,568 duplicated words to one source of truth.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [extract-recap-command-core.md](plans/extract-recap-command-core.md)
**Type:** refactor

## What shipped

- Added `kit/plugins/artifact-tools/references/recap-core.md` — the shared gather/scrub/build/publish workflow that all three recap commands follow.
- Reduced `commands/eng-recap.md`, `commands/team-recap.md`, and `commands/product-doc.md` to their framing differentiators: audience, section list, plain-language rule, and republish frontmatter key.
- Each command's own republish key is explicit and unchanged (`eng-artifact-url:`, `team-artifact-url:`, `product-artifact-url:`) — no key consolidation, since two commands writing the same key would silently overwrite each other's published artifact.
- Bumped `artifact-tools` to a minor version; updated `CHANGELOG.md`.
- Added `tests/plugins/test-recap-command-dedupe.sh` — asserts that the three commands share fewer than 50 identical lines while each still references its own republish key.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/recap-core.md` | Shared recap workflow | Created |
| `kit/plugins/artifact-tools/commands/eng-recap.md` | Reduced to engineer framing | Modified |
| `kit/plugins/artifact-tools/commands/team-recap.md` | Reduced to whole-team framing | Modified |
| `kit/plugins/artifact-tools/commands/product-doc.md` | Reduced to product framing | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | Refactor entry | Modified |
| `.claude-plugin/marketplace.json` | Minor version bump | Modified |
| `tests/plugins/test-recap-command-dedupe.sh` | Deduplication test | Created |

## How it works

The three recap commands (`eng-recap`, `team-recap`, `product-doc`) shared 168 identical lines between `eng-recap` and `team-recap` alone, and 68 lines across all three. The shared core — gather the session or PR, scrub it, build the page, publish, record the republish URL — is the same workflow for all three audiences.

`recap-core.md` captures this shared workflow once. Each command file is reduced to a brief framing section: who the audience is, which sections the artifact must contain, any plain-language or terminology rules for that audience, and the one frontmatter key it writes.

The republish key distinction was the sharp edge: `artifact-url:` belongs to `session-artifact`, not to any recap command. `product-doc.md` already carried a "Never write `artifact-url:`" prohibition. This refactor preserves each command's own key assignment explicitly to prevent future key collisions.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [extract-recap-command-core.md](plans/extract-recap-command-core.md)
