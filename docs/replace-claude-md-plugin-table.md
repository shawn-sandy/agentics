# Stop paying for a plugin catalog in every session

> Replace CLAUDE.md's paragraph-length plugin table with a one-line-per-plugin table plus a pointer to README.md's generated table, cutting always-loaded context under 800 words.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [replace-claude-md-plugin-table.md](plans/replace-claude-md-plugin-table.md)
**Type:** docs

## What shipped

- CLAUDE.md was cut from 1,656 words toward the 800-word budget; the plan's per-plugin table was reduced and the detail pointed at README.md's generated Plugin Reference Table and per-plugin READMEs (progressive disclosure over an always-loaded catalog).
- `tests/plugins/test-claude-md-budget.sh` was added to hold CLAUDE.md under 800 words. Why: 800 is the objective's own threshold, so the test fails whenever the objective fails.
- The test was later narrowed: its header says the plugin-catalog table in CLAUDE.md was removed deliberately, and the two checks that policed the table (every plugin named; row length) went with it. Only the word budget remains.

No plugin CHANGELOG entry is cited: the plan's Step 2b (README migration with version bumps) was conditional, and nothing in the repo I could inspect shows which plugins, if any, it applied to.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `CLAUDE.md` | Always-loaded project instructions | Modified — now 449 words; the plugin table is gone entirely (line 79 points at README.md's generated table) rather than a one-line-per-plugin table |
| `tests/plugins/test-claude-md-budget.sh` | Context-budget smoke test | Created — now asserts only the 800-word budget |
| `kit/plugins/*/README.md` | Receive orphaned CLAUDE.md detail | Not verifiable — conditional on the Step 1 audit; no audit record exists in the repo |
| `.github/workflows/check-plugin-versions.yml` | CI wiring for the new test | Relocated — the workflow now runs `bash tests/run-all.sh`, and no step names `test-claude-md-budget.sh` |

## How it works

Step 1's audit compared each CLAUDE.md plugin row against its plugin README so that real gotchas were preserved before cutting; the scratch audit file is not in the repo. Step 3 shrank the table and replaced the prose with a pointer to README.md's generated table and `kit/plugins/<name>/README.md`.

`tests/plugins/test-claude-md-budget.sh` sets `WORD_BUDGET=800` and counts CLAUDE.md words. Its header documents that the catalog-table assertions were removed because the catalog is generated into README.md. This is a divergence from the plan, which wanted every plugin name and a 25-word row cap asserted.

The plan's CI wiring (Step 5) was superseded: the workflow now runs the whole suite via `tests/run-all.sh`, which picks the test up without a named step.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `d9fdb0ba` | 2026-10-10 | feat(git-agent-launcher): add the kit's first mod (0.1.0) (#648) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [replace-claude-md-plugin-table.md](plans/replace-claude-md-plugin-table.md)
- Related docs: none found
- Changelog: none applicable
