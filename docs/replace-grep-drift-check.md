# Replace build's grep drift check with a deterministic render check

> Add a `--check` mode to the plan renderer that proves a plan's HTML is current and that a completed spec is consistent, and rewire `build` and `finalize-plan` to use it.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
**Type:** feature

## What shipped

- `--check` mode in `scripts/build-plan-html.mjs`: renders the spec in memory, byte-compares against the on-disk HTML, and reports the first differing line (a missing file is a FAIL naming the render command, not a crash).
- Spec-consistency assertions evaluated on the Markdown only when `status: completed`: every step `[x]` and every acceptance criterion `- [x]`; skipped otherwise.
- A fixed PASS/FAIL table (`html`, `steps`, `criteria`) with exit 0 only when every row passes; `--check` writes nothing.
- The plugin-bundled renderer copy is byte-identical to the root script.
- `build`'s `completion-gates.md` Step 5.3 and `finalize-plan`'s `write-completions.md` now invoke `--check` instead of listing CSS selectors for the model to grep.
- plan-agent bumped to 9.4.0 with README documentation (the plan's 9.3.0 was already taken on `main`).

> See [plan-agent CHANGELOG 9.4.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/build-plan-html.mjs` | Canonical renderer; `--check` implemented in `runCheck` | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled copy, byte-identical (`cmp` clean) | Modified |
| `kit/plugins/plan-agent/skills/build/references/completion-gates.md` | Step 5.3 gate | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | Same gate for finalize-plan | Modified |
| `kit/plugins/plan-agent/README.md` | Renderer docs | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.4.0 entry (line 1473) | Modified |
| `.claude-plugin/marketplace.json` | Version bump | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Determinism and check-mode assertions | Modified |

## How it works

The renderer's header documents `--check` ("verifies instead of writing") and the usage line `node scripts/build-plan-html.mjs <spec.md> [-o <plan.html>] [--check] [--lanes]`, exiting non-zero on a failed check and 2 on misuse. The comparison is done at a fixed output path because `plan-file` and `plan-path` are derived from it; the plan deliberately avoided normalizing them away so a copied-in HTML file still fails.

`completion-gates.md` now has Step 5.3 as a single command, `node "${CLAUDE_PLUGIN_ROOT}/scripts/build-plan-html.mjs" "<stem>.md" -o "<stem>.html" --check`, with a variant that points `--check` at a scratchpad render for artifact-delivered plans. The plan originally invoked a bare `plan-agent-render` binary; later the `bin/` wrappers were dropped (commit `02136c1`), so the skills call the script path directly. `write-completions.md` carries the same command (line 90). The `.step-card` selector is gone from `completion-gates.md`; per the plan's completion report, `write-completions.md` keeps two legacy-mode mentions as edit targets rather than drift evidence.

## How to use it

```bash
node scripts/build-plan-html.mjs docs/plans/<slug>.md -o docs/plans/<slug>.html --check
```

Exit 0 prints a PASS row per property; a stale HTML file reports the first differing line; a completed spec with an unchecked item fails with that item quoted. Verify the suite with `node tests/plugins/test-build-plan-html.mjs`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b9` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c31569` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `3263bbc` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `22e2280` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
- Related docs: [split-plan-agent-skills.md](split-plan-agent-skills.md)
- Changelog: [plan-agent 9.4.0](../kit/plugins/plan-agent/CHANGELOG.md)
