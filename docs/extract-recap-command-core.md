# Say the recap workflow once, not three times

> Extract the shared recap workflow from `eng-recap`, `team-recap`, and `product-doc` into one `references/recap-core.md`, leaving each command with only its own framing.

<!-- generated:start -->

**Status:** Shipped 2026-08-01 **Plan:** [extract-recap-command-core.md](plans/extract-recap-command-core.md)
**Type:** refactor

## What shipped

- `references/recap-core.md` now owns gathering (PR and session, including the 20-file diff cap), the blocking `security-scrub` gate, page build, publish, local-HTML fallback, and the republish-record protocol parameterised by key name.
- Each of the three commands reduced to audience, section list, plain-language posture, and its own republish key (`eng-artifact-url:`, `team-artifact-url:`, `product-artifact-url:`). All three retain the prohibition on writing `artifact-url:`, which belongs to `session-artifact` (collapsing keys would silently overwrite other artifacts).
- `tests/plugins/test-recap-command-dedupe.sh` asserts fewer than 50 shared lines, each command under 500 words, and per-file key assignments; wired into `check-plugin-versions.yml`.
- Outside the plan's list: `test-artifact-tools.sh` and `test-remaining-skill-splits.sh` were adjusted, and `product-doc` gained page-build requirements and a favicon it previously lacked (per the plan's Completion Report). The cross-command behavioural run was not performed.

> See [CHANGELOG 1.10.0](../kit/plugins/artifact-tools/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/recap-core.md` | Shared recap workflow | Created |
| `kit/plugins/artifact-tools/commands/eng-recap.md` | Engineer-audience command | Modified |
| `kit/plugins/artifact-tools/commands/team-recap.md` | Whole-team-audience command | Modified |
| `kit/plugins/artifact-tools/commands/product-doc.md` | Product-audience command | Modified |
| `.claude-plugin/marketplace.json` | Version bump (now 1.13.1) | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | Refactor entry | Modified |
| `tests/plugins/test-recap-command-dedupe.sh` | Dedupe and key-ownership test | Created |
| `.github/workflows/check-plugin-versions.yml` | CI wiring | Modified |
| `tests/plugins/test-remaining-skill-splits.sh` | Orphan check widened to commands (unplanned) | Modified |

## How it works

Each command file states who it is for, which sections it produces, and which republish key it writes, then delegates the rest to `references/recap-core.md`. The core parameterises the republish step by key name, so the same procedure writes a different frontmatter key per command on the shared session record.

The dedupe test checks assignments per file rather than counting key names across files, because every command mentions `artifact-url:` inside its prohibition. Because `recap-core.md` is the first reference read by commands rather than skills, the orphan-reference check in `test-remaining-skill-splits.sh` had to glob commands as linkers.

## How to use it

```text
/artifact-tools:eng-recap
/artifact-tools:team-recap
/artifact-tools:product-doc
```

Run `bash tests/plugins/test-recap-command-dedupe.sh` to check the invariants.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [extract-recap-command-core.md](plans/extract-recap-command-core.md)
- Related docs: [create-artifact-tools-plugin.md](create-artifact-tools-plugin.md)
- Changelog: [artifact-tools CHANGELOG](../kit/plugins/artifact-tools/CHANGELOG.md)
