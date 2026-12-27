# Replace build's grep drift check with a deterministic render check

> Adds `plan-agent-render --check`, which byte-compares a plan's HTML against a fresh in-memory render and asserts a `completed` spec is internally consistent, replacing a grep-based verification that produced false drift signals.

<!-- generated:start -->

**Status:** Shipped 2026-08-14 **Plan:** [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
**Type:** feature

## What shipped

- Added `--check` mode to `scripts/build-plan-html.mjs` (and its byte-identical plugin copy): render to a string, compare against the on-disk HTML byte-for-byte at the same output path, and report the first differing line with line number and context.
- Extended `--check` with spec-consistency assertions evaluated on the Markdown, skipped unless `status: completed`: every step marked `[x]`, every acceptance criterion `- [x]`.
- Made `--check` print a fixed three-row PASS/FAIL table (`html`, `steps`, `criteria`) and exit non-zero if any row fails.
- Replaced the five-CSS-selector paragraph in `skills/build/references/completion-gates.md` Step 5.3 with a single `plan-agent-render "<stem>.md" -o "<stem>.html" --check` invocation.
- Applied the same replacement to `skills/finalize-plan/references/write-completions.md` to keep the two gates consistent.
- Extended `tests/plugins/test-build-plan-html.mjs` with determinism, stale-HTML, missing-HTML, and spec-consistency test cases.
- Bumped plan-agent from 9.3.0 to 9.4.0 (9.3.0 was already shipped by the time this plan ran).

> See [CHANGELOG v9.4.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `scripts/build-plan-html.mjs` | Canonical renderer | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled renderer copy | Modified |
| `kit/plugins/plan-agent/skills/build/references/completion-gates.md` | Build completion gate | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | Finalize completion gate | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin readme | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Renderer tests | Modified |

## How it works

The old Step 5.3 instructed the model to confirm five CSS selectors — `.step-card` elements, `checked` inputs, three status representations — with no way to evaluate them. The model reached for `Grep`, which searches source markup rather than evaluating computed state, producing false drift signals and forcing second verification passes.

The underlying issue was that two separate properties had been conflated into a single DOM inspection: *Is the HTML current?* (a build-freshness question answered by a byte comparison) and *Is the spec internally consistent?* (a Markdown question that never needed the HTML at all).

`--check` addresses both. For freshness it renders the spec to an in-memory string and compares it byte-for-byte against the file at the same output path. The comparison must run at a fixed output path because `plan-file` and `plan-path` are derived from that path — normalizing them away would let a stale file copied from another location pass the check undetected.

For consistency it parses the Markdown spec directly. If `status: completed`, every numbered step must carry `[x]` and every acceptance criterion `- [x]`. If the spec is at any other status these rows are skipped, not failed. The result is a fixed three-row table (`html`, `steps`, `criteria`) with a single-line summary and exit 0 only when all rows pass.

The renderer has two copies in the repo — `scripts/build-plan-html.mjs` (canonical) and `kit/plugins/plan-agent/scripts/build-plan-html.mjs` (bundled). An existing parity assertion in `test-build-plan-html.mjs` fails the moment they diverge. Every change edits the root copy first, then re-copies to the plugin.

## How to use it

```bash
plan-agent-render docs/plans/my-plan.md -o docs/plans/my-plan.html --check
```

Exit 0 prints a PASS row for each of `html`, `steps`, and `criteria`. A non-zero exit names which property failed and what to fix — always in the spec, never the HTML.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `c4860d1c` | 2026-08-14 | feat: add --check mode to plan renderer for verifying HTML consistency (#556) |
| `22e22800` | 2026-08-20 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |
| `02136c1d` | 2026-10-24 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |

<!-- generated:end -->

## References

- Plan: [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
- Changelog: [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md)
