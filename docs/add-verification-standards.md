# Add Verification Standards

> Make verification self-enforcing — the authoring rules require it, the reviewer scores it, CI runs every test automatically, and the dist build fails loudly when a plugin is missing.

<!-- generated:start -->

**Status:** Shipped 2026-08-17 **Plan:** [add-verification-standards.md](plans/add-verification-standards.md)
**Type:** chore

## What shipped

- Added "The verification gate" section to `.claude/rules/plugin-patterns.md` requiring mutating skills to define done as artifact + check and structured output to ship one worked example
- Added a Warning-level Verification gate check to `skill-reviewer`'s rubric, capping Dimension 3 at 1 pt without it
- Added `tests/plugins/test-verification-gate-rule.sh` with 8 retention checks and a positive canary
- Replaced 20 hand-enumerated CI steps with `tests/run-all.sh` globbing all test files, with 4 documented skips
- Fixed the stale render baseline in `tests/plugins/test-plan-phases.mjs` (9.1.0 CSS retune since 8.5.1)
- Made `scripts/build-dist.mjs` exit non-zero when a registered plugin's source directory is missing
- Bumped skill-reviewer 2.5.1 → 2.5.2

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `.claude/rules/plugin-patterns.md` | New "verification gate" section — authoring standard | Modified |
| `tests/plugins/test-verification-gate-rule.sh` | Retention test: rule text, rubric row, best-practices section | Created |
| `tests/run-all.sh` | Universal test runner: globs test-*.{sh,mjs} and *.test.mjs under tests/ | Created |
| `scripts/build-dist.mjs` | Exits non-zero on missing plugin source | Modified |
| `.claude-plugin/marketplace.json` | skill-reviewer 2.5.1 → 2.5.2 | Modified |

## How it works

Tiers 1 and 2 of the prompting audit fixed nine shipped skills that could declare success on broken output. This tier addresses why they shipped that way: neither authoring rule required a verification gate, the skill-quality rubric never scored them, 49 of 77 test files ran in no CI workflow, and the dist builder exited 0 on a missing plugin.

The new section in `plugin-patterns.md` establishes two requirements: any skill that mutates files, git, or a remote must end with a verification step that redefines done as artifact + check; and any skill with structured output must include one worked example. It names `memory-tools`, `completion-gates.md`, and `settings-restore Step 7` as canonical references so the rule points at concrete implementations rather than abstract principles.

The `skill-reviewer` rubric change makes the absence of a verification gate in a mutating or measuring skill a Warning-level finding that caps Dimension 3 at 1 out of 3 points. A file-mutating skill with no gate could previously score 10/10.

`tests/run-all.sh` replaces a 20-step CI workflow with a single glob over `tests/**/test-*.{sh,mjs}` and `tests/**/*.test.mjs`, with four documented skips: two requiring a live `claude` CLI harness, one requiring a deployed URL, and one requiring a built `dist/`. A new test file added anywhere under `tests/` is now picked up by CI automatically without a workflow edit.

The stale baseline in `test-plan-phases.mjs` had been failing on `main` since the 9.1.0 CSS retune (PR #537) changed the shared styles without updating the 8.5.1-era `BASELINE_SHA256`. The runner would have been red on its first day without this fix.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-verification-standards.md](plans/add-verification-standards.md)
