# Replace build's grep drift check with a deterministic render check

> Add a `--check` mode to `plan-agent-render` that proves a plan's HTML is current and that a `completed` spec is internally consistent.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
**Type:** feature

## What shipped

- `--check` mode in the canonical `scripts/build-plan-html.mjs`: renders the spec in memory, byte-compares it with the HTML on disk, and writes nothing (the file header says it "verifies instead of writing"; exit 1 on a failed check, 2 on misuse). Why: the HTML is derived from the spec, so freshness is one comparison and no DOM inspection is needed.
- Spec-consistency assertions evaluated on the Markdown, only for `status: completed` specs: every step `[x]`, every acceptance criterion `- [x]`.
- A fixed PASS/FAIL table (`html`, `steps`, `criteria`) so the failing property is named.
- `build`'s Step 5.3 rewritten as a single `--check` command with the CSS-selector list deleted; `finalize-plan`'s `write-completions.md` given the same gate.
- The plugin-bundled renderer copy kept byte-identical to the root source.
- Shipped as plan-agent 9.4.0, not the planned 9.3.0, because `main` had already reached 9.3.0 (plan Completion Report).

> See [CHANGELOG 9.4.0](../kit/plugins/plan-agent/CHANGELOG.md#940--a-deterministic-render-check-replaces-the-grep-drift-gate-2026-08-14) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/build-plan-html.mjs` | Canonical renderer with `--check` (`runCheck`, around line 776) | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled copy; `cmp` reports it identical to the root file | Modified |
| `kit/plugins/plan-agent/skills/build/references/completion-gates.md` | Step 5.3 invokes `--check`; zero `step-card` mentions | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | Same gate; still has two `step-card` mentions, deliberately (legacy mode) | Modified |
| `kit/plugins/plan-agent/README.md` | Documents `--check` | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.4.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent version bump | Modified |
| `tests/plugins/test-build-plan-html.mjs` | Determinism and check-mode assertions | Modified |

All paths exist; none are missing.

## How it works

Step 1 established that rendering an unchanged spec is byte-deterministic at a fixed output path. The comparison is never done across paths, because `plan-file` and `plan-path` derive from the output path and are meaningful.

Steps 2–4 add `--check` to `scripts/build-plan-html.mjs`: parse the spec, render to a string, compare with the output file, and report the first differing line. A missing file is a FAIL naming the render command. Consistency rows are skipped unless the spec is `completed`. Output is a fixed-order table.

Step 5 re-copied the renderer to the plugin so the byte-identical parity assertion in `tests/plugins/test-build-plan-html.mjs` holds. Steps 6–7 replaced the five-selector paragraph in `completion-gates.md` with one command, which now runs `node "${CLAUDE_PLUGIN_ROOT}/scripts/build-plan-html.mjs" "<stem>.md" -o "<stem>.html" --check` (with a scratchpad variant), and applied the same change to `write-completions.md`.

Divergences recorded in the plan: `write-completions.md` keeps two `.step-card` mentions (an explanation of what the renderer derives, and legacy-mode attribute surgery); and the e2e expectation that the `html` row still passes after flipping a criterion was unachievable, since the progress bar changes.

## How to use it

```bash
node "${CLAUDE_PLUGIN_ROOT}/scripts/build-plan-html.mjs" <spec>.md -o <spec>.html --check
```

Usage line from the script: `node scripts/build-plan-html.mjs <spec.md> [-o <plan.html>] [--check] [--lanes]`. The plan names a bare `plan-agent-render` command; the later commit `02136c1d` ("drop bin/ wrappers") removed `bin/` wrappers, and the skill now calls the script by path.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b92` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c315692` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `19a9ae83` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e8` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be0249` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `3263bbc9` | 2026-08-30 | feat(plan-agent): reconcile a plan against what actually shipped (9.11.0) (#613) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
- Related docs: none found
- Changelog: [plan-agent 9.4.0](../kit/plugins/plan-agent/CHANGELOG.md)
