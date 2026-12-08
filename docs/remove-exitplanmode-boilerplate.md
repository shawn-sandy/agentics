# Teach the plan-mode guard once, keep it everywhere

> Reduce the repeated ExitPlanMode preamble across 43 plugin files to a single canonical line, cutting roughly 2,750 words of duplicated explanation while preserving every guard.

<!-- generated:start -->

**Status:** Shipped 2026-07-28 **Plan:** [remove-exitplanmode-boilerplate.md](plans/remove-exitplanmode-boilerplate.md)
**Type:** refactor

## What shipped

- 40 write-heavy skill and command files reduced from a 4-line `ExitPlanMode` tutorial to the canonical one-line guard
- 3 read-only dispatcher files had the block removed entirely (they never mutate state)
- Canonical guard wording documented in `.claude/rules/plugin-patterns.md` under a new `#### The plan-mode guard` heading
- The rule that generated the duplication (instructing authors to "include a note in the step body" about `ToolSearch` mechanics) was fixed in the same edit
- 8 plugins bumped at patch level: `artifact-tools`, `code-testing-agent`, `content-tools`, `git-agent`, `plan-agent`, `product-plans`, `skill-reviewer`, `social-media-tools`
- New test `tests/plugins/test-exitplanmode-guard.sh` with 4 checks (no tutorial text, word budget, guard present in write-heavy files, guard absent from read-only files)
- Two existing tests (`test-build-skill.sh`, `test-setup-sites.sh`) retargeted from tutorial wording to canonical line

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/social-media-tools/**/*.md` | 15 files — largest group, tutorial replaced | Modified |
| `kit/plugins/plan-agent/**/*.md` | 9 files — tutorial replaced | Modified |
| `kit/plugins/git-agent/**/*.md` | 10 files — tutorial replaced | Modified |
| `kit/plugins/artifact-tools/**/*.md` | 4 files — tutorial replaced | Modified |
| `kit/plugins/product-plans/**/*.md` | 2 files — tutorial replaced | Modified |
| `kit/plugins/skill-reviewer/**/*.md` | 1 file — tutorial replaced | Modified |
| `kit/plugins/content-tools/**/*.md` | 1 file — tutorial replaced | Modified |
| `kit/plugins/code-testing-agent/**/*.md` | 1 file — tutorial replaced | Modified |
| `.claude/rules/plugin-patterns.md` | Canonical wording + fix to the rule that caused duplication | Modified |
| `.claude-plugin/marketplace.json` | 8 version bumps | Modified |
| `kit/plugins/*/CHANGELOG.md` | One entry per touched plugin | Modified |
| `tests/plugins/test-exitplanmode-guard.sh` | Objective test — 4 checks | Created |
| `tests/plugins/test-build-skill.sh` | Check 4 retargeted to canonical line | Modified |
| `tests/plugins/test-setup-sites.sh` | Check 5 retargeted to canonical line | Modified |
| `.github/workflows/check-plugin-versions.yml` | Wires new test into CI | Modified |

## How it works

The measurement scope matters for understanding the numbers. `grep -rl ExitPlanMode kit/plugins` returns 52 files, but 9 of these are legitimate (5 CHANGELOG histories, a README, a hooks.json PostToolUse matcher, a code-review lint rule, and a team-defaults copy of the global plan-mode rule). The actual duplication target was 43 files matching the `select:ExitPlanMode` tutorial text in their body.

Of those 43, 40 are write-heavy (the skill or command mutates the filesystem, git state, or a remote) and 3 are read-only dispatchers that only spawn agents or skills carrying their own guards. The classification is recorded as executable arrays in `tests/plugins/test-exitplanmode-guard.sh` rather than in prose.

The canonical guard line — `**If in plan mode**, call ExitPlanMode first — this workflow mutates state.` (12 words) — was chosen and documented in `.claude/rules/plugin-patterns.md` before any files were modified. Critically, the same edit fixed the rule that caused the duplication: the `#### Deferred tools` section had instructed authors to "include a note in the step body" explaining the `ToolSearch` mechanic, which is exactly why 43 files each carried one.

Write-heavy files had the tutorial replaced with the canonical line. Read-only dispatchers had the block removed entirely, and `ExitPlanMode`/`ToolSearch` were also dropped from their `allowed-tools` frontmatter since they no longer call either.

The word budget was rescoped rather than relaxed. The raw `grep -rh 'ExitPlanMode' kit/plugins | wc -w` command has a 1,122-word floor of frontmatter, CHANGELOG history, and legitimate content that can never be deleted. Measured over instruction-file bodies (skills, commands, agents with frontmatter excluded), the sweep took 1,678 words to 553, of which only 73 is non-guard prose.

The test has 4 checks: no long-form tutorial text exists anywhere, non-guard prose is under 200 words in that scope, every write-heavy skill contains the canonical guard line, and every read-only dispatcher contains no guard. The test was proven non-tautological by mutation-testing both directions.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [remove-exitplanmode-boilerplate.md](plans/remove-exitplanmode-boilerplate.md)
