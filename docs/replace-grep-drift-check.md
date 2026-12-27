# Replace build's grep drift check with a deterministic render check

> Add a --check mode to plan-agent-render that byte-compares the rendered HTML against a fresh in-memory render and asserts a completed spec is internally consistent.

<!-- generated:start -->

**Status:** Shipped 2026-08-14 **Plan:** [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
**Type:** feature

## What shipped

- `--check` mode added to `scripts/build-plan-html.mjs` and its bundled plugin copy
- Freshness check: byte-compares the on-disk HTML against a fresh in-memory render; reports first differing line number on failure
- Consistency check: for `status: completed` specs, asserts every step has `[x]` and every acceptance criterion has `- [x]`; skipped for `status: in-progress`
- Fixed PASS/FAIL table printed per property (`html`, `steps`, `criteria`) with a summary line; exits 0 only when all pass
- `build` Step 5.3 and `finalize-plan` write-completions rewritten to run `plan-agent-render --check` instead of describing DOM selectors
- plan-agent bumped to 9.4.0

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/build-plan-html.mjs` | Canonical renderer — `--check` mode implemented | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Byte-identical bundled copy | Modified |
| `kit/plugins/plan-agent/skills/build/references/completion-gates.md` | Step 5.3 replaced with `--check` command; selector list deleted | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | Same gate replacement for consistency | Modified |
| `kit/plugins/plan-agent/README.md` | Documents `--check` in renderer section | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.4.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 9.3.0 → 9.4.0 | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Determinism, check-mode, and consistency assertion cases | Modified |

## How it works

The old `build` Step 5.3 instructed the model to confirm the plan HTML matched the spec by checking five CSS selectors (`.step-card`, criteria inputs `checked`, three status representations). A model handed selector names and no DOM evaluation tool reaches for `Grep`, which searches source markup rather than evaluating computed state. Both false-positive and false-negative matches were observed in practice.

The underlying issue is that two separate properties were conflated into one DOM inspection. Freshness — whether the HTML was produced from this spec — is a byte comparison between the on-disk file and a fresh render. Internal consistency — whether a `completed` spec has all steps and criteria marked done — is a Markdown question that does not require reading the HTML at all.

The `--check` mode composes existing, tested pieces. `parseSpecMarkdown` and `extractSections` from `scripts/lib/plan-spec.mjs` were already proven correct by the round-trip assertion in `test-build-plan-html.mjs`. The check renders the spec to a string in memory, diffs it against the on-disk file at the same output path, and reports the first differing line. It then evaluates Markdown consistency only when `status: completed`, since an in-progress spec cannot be expected to have all items checked.

Determinism was verified before implementing the check: rendering the same spec twice over the same output path produces byte-identical output. The two fields that vary with the output path (`plan-file` and `plan-path`) are semantic, not noise, and are intentionally not normalized out of the comparison — doing so would let `--check` pass an HTML file copied from another location, one of the stale states it exists to catch.

The print format is a fixed table: one row per property with PASS/FAIL, a summary line, exit code 0 only on all-pass. A fixed table is what makes `test-build-plan-html.mjs` assertions stable and what gives an implementing agent a clear signal about which property broke.

## How to use it

```bash
plan-agent-render "<stem>.md" -o "<stem>.html" --check
```

A non-zero exit names the failing property (`html`, `steps`, or `criteria`). The fix is always in the spec, never in the HTML: re-render after fixing the spec to bring the HTML current, or add missing `[x]` markers and `-  [x]` criteria before re-rendering.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
