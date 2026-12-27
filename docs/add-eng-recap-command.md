# Give engineers a recap written for them

> Adds `/artifact-tools:eng-recap`, a third recap command over the session-artifact pipeline written for engineers, with technical-first framing and a diff-read budget.

<!-- generated:start -->

**Status:** Shipped 2026-07-27 **Plan:** [add-eng-recap-command](plans/add-eng-recap-command.md)
**Type:** feature

## What shipped

- Created `kit/plugins/artifact-tools/commands/eng-recap.md` with engineering-first framing (inverts `team-recap`'s plain-language-first rule)
- Added eight agreed sections: At a glance, Architecture and code paths, Decisions with rationale, Tradeoffs and rejected options, Learnings, Tests and verification, Review follow-ups and tech debt, Files touched
- Declared `eng-artifact-url:` republish key with a never-write warning naming all three sibling keys
- Added a diff-read budget: full hunks for up to 20 files, `--name-only` fallback for the remainder
- Extended `tests/plugins/test-artifact-tools.sh` with collision-safe key checks and diff-cap assertions
- Bumped `artifact-tools` to `1.7.0` in `marketplace.json` with CHANGELOG entry
- Updated README (Commands table, Usage block, Structure tree, component subsection) and root `CLAUDE.md`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/commands/eng-recap.md` | New recap command file | Created |
| `tests/plugins/test-artifact-tools.sh` | Smoke test — extended with eng-recap checks | Modified |
| `.claude-plugin/marketplace.json` | Version bump to 1.7.0 | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.7.0 entry | Modified |
| `kit/plugins/artifact-tools/README.md` | Commands table, usage, structure, subsection | Modified |
| `CLAUDE.md` | artifact-tools row in reference-implementations table | Modified |

## How it works

`artifact-tools` ships a shared pipeline (`session-artifact`) for turning a Claude Code session into a publishable artifact. The existing `product-doc` and `team-recap` commands both apply a translate-for-non-engineers framing rule — leading with plain language before technical detail. `eng-recap` overrides only that framing contract; the extraction, scrubbing, and publishing pipeline is unchanged.

The audience section explicitly inverts the sibling rule: an engineer reader is assumed to understand the vocabulary, so the command leads with the technical fact and places the plain-language context second. The eight section headings drive toward the information a code maintainer needs: architecture decisions with rationale, rejected options (distinct from decisions), learnings (dead ends walked, not choices weighed), and test coverage.

PR mode is guarded by the same `gh auth status` + `git remote get-url origin | grep -qi 'github\.com'` preflight that siblings use, emitting `PR_MODE_OK` or `PR_MODE_UNAVAILABLE` before any `gh pr view` call. When in PR mode the command reads diff hunks for at most 20 files using `gh pr diff`, falling back to `--name-only` for the remainder and reporting how many files were summarized rather than read in full — this prevents the context blowout the pipeline already avoids by refusing to read session JSONL directly.

The republish key `eng-artifact-url:` is unique across all four writers in the shared session record (the skill itself, `product-doc`, `team-recap`, and `eng-recap`). The command carries a never-write warning naming the three sibling keys, and the smoke test's check 7 enforces this by asserting every command in an `owners` map declares its own key — a command absent from the map or one whose key matches a sibling's fails the check.

## How to use it

```text
/artifact-tools:eng-recap
/artifact-tools:eng-recap #<PR-number>
/artifact-tools:eng-recap --pr <number>
```

Generates an engineering-focused artifact from the current session or a specified PR. The artifact is handed off to `save-artifact` and stored under `eng-artifact-url:` in the session record.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-eng-recap-command](plans/add-eng-recap-command.md)
