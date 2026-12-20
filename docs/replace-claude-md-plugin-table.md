# Stop paying for a plugin catalog in every session

> Replace CLAUDE.md's paragraph-length plugin table with a compact table and a pointer to README.md's generated one, cutting always-loaded context from 1,656 words to under 800.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [replace-claude-md-plugin-table.md](plans/replace-claude-md-plugin-table.md)
**Type:** docs

## What shipped

- Audited each plugin row of CLAUDE.md against its plugin README and ported any orphaned detail into the owning README (with a patch bump only where a README changed).
- Cut CLAUDE.md's plugin table down and pointed readers at README.md's generated Plugin Reference Table and the per-plugin READMEs (one line per plugin is enough to pick the right plugin).
- Added `tests/plugins/test-claude-md-budget.sh` to hold CLAUDE.md to an 800-word budget.
- Divergence: the shipped CLAUDE.md has no plugin table at all, and the test no longer asserts that every plugin is named or that rows stay under 25 words. The test's own header says the table was removed deliberately and the two table checks went with it.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `CLAUDE.md` | Always-loaded project instructions (now about 449 words) | Modified |
| `kit/plugins/*/README.md` | Receive orphaned detail, if any | Unverified (no orphans evidenced) |
| `tests/plugins/test-claude-md-budget.sh` | Word-budget test for CLAUDE.md | Created |
| `.github/workflows/check-plugin-versions.yml` | Planned explicit step for the new test | Missing (no step names the test; the suite runs via `bash tests/run-all.sh`) |

## How it works

`tests/plugins/test-claude-md-budget.sh` counts CLAUDE.md words with the locale pinned to C, because GNU `wc` counts a standalone em dash or arrow differently under UTF-8 and the budget would otherwise depend on the runner. It fails above `WORD_BUDGET=800`, and exits early if CLAUDE.md is missing.

The header comment records the later change: the per-plugin catalog now lives only in README.md's generated Plugin Reference Table, so duplicating it in CLAUDE.md was dropped along with the checks that policed it. `CLAUDE.md` now carries gotchas, the merge gate, git conventions and a pointer to README.md's table and `kit/plugins/<name>/README.md`.

`.github/workflows/check-plugin-versions.yml` runs `bash tests/run-all.sh` (line 33) rather than naming this test; the plan's step 5 asked for a named step, and none exists today.

## How to use it

```bash
bash tests/plugins/test-claude-md-budget.sh
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `d9fdb0b` | 2026-10-10 | feat(git-agent-launcher): add the kit's first mod (0.1.0) (#648) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [replace-claude-md-plugin-table.md](plans/replace-claude-md-plugin-table.md)
- Related docs: none found
- Changelog: none (CLAUDE.md lives at the repo root and never triggers a plugin bump)
