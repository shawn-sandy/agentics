# Say the recap workflow once, not three times

> Extract the shared recap workflow from `eng-recap`, `team-recap`, and `product-doc` into a single `references/recap-core.md`.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [extract-recap-command-core.md](plans/extract-recap-command-core.md)
**Type:** refactor

> The shipped date is the last commit touching the plan file in this checkout's (truncated) git history. The plan's frontmatter dates are 2026-07-27 to 2026-08-01, and the matching CHANGELOG entry is dated 2026-08-01.

## What shipped

- One shared workflow file, `references/recap-core.md`, owning gathering (PR and session, with the diff budget), the blocking `security-scrub` gate, page build, publish, local fallback and the republish-record protocol (parameterised by key name).
- Three slimmed commands (`eng-recap`, `team-recap`, `product-doc`) that state only audience, sections, favicon, inbox stem and republish key. They currently measure 477, 481 and 406 words, under the 500-word cap.
- Republish keys preserved per command (`eng-artifact-url:`, `team-artifact-url:`, `product-artifact-url:`), with `artifact-url:` left to `session-artifact`, because a shared key would overwrite another command's published artifact.
- A dedupe test, `tests/plugins/test-recap-command-dedupe.sh`.
- Side effects recorded in the plan's Completion Report: `product-doc` inherited the page-build requirements and gained a favicon; two existing tests were retargeted to follow the moved content.
- The plan's integration run (publishing all three commands against one PR) was not performed, per its own Completion Report.

> See [CHANGELOG v1.10.0](../kit/plugins/artifact-tools/CHANGELOG.md#1100---2026-08-01) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/recap-core.md` | Shared recap workflow | Created |
| `kit/plugins/artifact-tools/commands/eng-recap.md` | Engineer-audience framing | Modified |
| `kit/plugins/artifact-tools/commands/team-recap.md` | Whole-team framing | Modified |
| `kit/plugins/artifact-tools/commands/product-doc.md` | Product framing | Modified |
| `tests/plugins/test-recap-command-dedupe.sh` | Dedupe and key-assignment test | Created |
| `.claude-plugin/marketplace.json` | artifact-tools minor bump | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | Refactor entry | Modified |
| `.github/workflows/check-plugin-versions.yml` | Planned wiring of the new test | Relocated — the workflow no longer enumerates tests; `tests/run-all.sh` auto-discovers `tests/**/test-*.sh` |
| `tests/plugins/test-artifact-tools.sh`, `tests/plugins/test-remaining-skill-splits.sh` | Retargeted checks (not in the plan's Files list) | Modified |

## How it works

The plan first inventoried the 68 lines shared by all three commands, separating real shared workflow from coincidental matches such as audience-specific headings. Only the real shared lines moved into `references/recap-core.md`, which should contain no audience-specific words.

Each command then states its audience, section list, plain-language posture and republish key, and delegates the rest to the core. The republish keys are the sharp edge: each command writes exactly one key, and each still carries a prohibition on writing `artifact-url:`. The verification therefore checks assignments per file rather than counting key names.

`tests/plugins/test-recap-command-dedupe.sh` pins the line-overlap, word-count, core-exists and key-assignment invariants. Divergence: the plan wired the test into `check-plugin-versions.yml` by name, but that workflow now runs `bash tests/run-all.sh`, which discovers it automatically.

## How to use it

User-facing commands are unchanged: `/artifact-tools:eng-recap`, `/artifact-tools:team-recap` and `/artifact-tools:product-doc` (files under `kit/plugins/artifact-tools/commands/`). Run `bash tests/plugins/test-recap-command-dedupe.sh` to check the invariants.

## Commit history

Only commits visible in this checkout (history appears truncated):

| SHA | Date | Subject |
| --- | ---- | ------- |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [extract-recap-command-core.md](plans/extract-recap-command-core.md)
- Related docs: none found
- Changelog: [kit/plugins/artifact-tools/CHANGELOG.md](../kit/plugins/artifact-tools/CHANGELOG.md)
