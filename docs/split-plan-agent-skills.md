# Stop paying 10,776 words for guidance nobody reads yet

> Split five monolithic plan-agent skills into small cores under 600 words plus on-demand reference files, applying progressive disclosure to 10,776 words of always-loaded context.

<!-- generated:start -->

**Status:** Shipped 2026-08-01 **Plan:** [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
**Type:** refactor

## What shipped

- 5 plan-agent SKILL.md files split into cores under 600 words each, with mechanics moved to `references/` files
- `build` split into core + `invocation.md`, `resolve-plan.md`, `author-plan-chain.md`, `completion-gates.md`
- `finalize-plan` split into core + `resolve-and-modes.md`, `sweep-mode.md`, `evidence-analysis.md`, `write-completions.md`
- `documenting-plans` split into core + `resolve-and-preconditions.md`, `gather-evidence.md`, `doc-template.md`
- `plan-status` split into core + `single-file-flow.md`, `bulk-mode.md`, `type-classification.md`
- `setup-sites` split into core + `preflight.md`, `scaffold.md`, `enable-and-verify.md`
- 3 existing tests updated to resolve assertions across SKILL.md and all references
- New test `tests/plugins/test-progressive-disclosure.sh` with link-integrity checks in both directions
- plan-agent bumped to 7.6.0

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Core — trigger, arguments, step names, re-render subroutine | Modified |
| `kit/plugins/plan-agent/skills/build/references/invocation.md` | Command vs model activation, flag parsing, objective-versus-path grammar | Created |
| `kit/plugins/plan-agent/skills/build/references/resolve-plan.md` | Step 0 guard, pre-flight, discovery offer, preconditions | Created |
| `kit/plugins/plan-agent/skills/build/references/author-plan-chain.md` | Step 1b: proposal-versus-direct gate, delegation paths, return path | Created |
| `kit/plugins/plan-agent/skills/build/references/completion-gates.md` | Steps 3, 4, 5 and spec-is-source-of-truth rules | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Core plus step names | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/resolve-and-modes.md` | Argument parsing, plans-directory precedence, edit modes | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/references/sweep-mode.md` | The --all flow, S1 through S5 | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/references/evidence-analysis.md` | Steps 2–3c and Step 4 findings table | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | Step 5 spec and legacy modes, Step 6 delivery | Created |
| `kit/plugins/plan-agent/skills/documenting-plans/SKILL.md` | Core plus step names | Modified |
| `kit/plugins/plan-agent/skills/documenting-plans/references/resolve-and-preconditions.md` | Steps 0–2: plan resolution, 30-day gate | Created |
| `kit/plugins/plan-agent/skills/documenting-plans/references/gather-evidence.md` | Steps 3–7: parse plan, slug, file inspection, git history | Created |
| `kit/plugins/plan-agent/skills/documenting-plans/references/doc-template.md` | Step 8 document template and Step 9 report table | Created |
| `kit/plugins/plan-agent/skills/plan-status/SKILL.md` | Core plus step names | Modified |
| `kit/plugins/plan-agent/skills/plan-status/references/single-file-flow.md` | Steps 0–4, 6–7: resolution, scoring, write rules | Created |
| `kit/plugins/plan-agent/skills/plan-status/references/bulk-mode.md` | Directory/--all seven-stage flow | Created |
| `kit/plugins/plan-agent/skills/plan-status/references/type-classification.md` | Step 5 signal-to-type table | Created |
| `kit/plugins/plan-agent/skills/setup-sites/SKILL.md` | Core plus step names | Modified |
| `kit/plugins/plan-agent/skills/setup-sites/references/preflight.md` | Steps 1–3: git/remote URL derivation, sanity checks | Created |
| `kit/plugins/plan-agent/skills/setup-sites/references/scaffold.md` | Step 4: four idempotent artifacts, hub placeholder rules | Created |
| `kit/plugins/plan-agent/skills/setup-sites/references/enable-and-verify.md` | Steps 5–7: Pages enablement, verification, delivery | Created |
| `tests/plugins/test-progressive-disclosure.sh` | Objective test — word ceiling, link integrity | Created |
| `tests/plugins/test-build-skill.sh` | Section extractors resolve headings across SKILL.md and references | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | Same treatment for --all sweep assertions | Modified |
| `tests/plugins/test-setup-sites.sh` | Same treatment for scaffold assertions | Modified |
| `.github/workflows/check-plugin-versions.yml` | Wires test-progressive-disclosure.sh into CI | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 7.5.0 → 7.6.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 7.6.0 entry | Modified |

## How it works

A SKILL.md body is loaded in full whenever the skill triggers — there is no partial load, no lazy paragraph. The five target skills totalled 10,776 words, most of which are only relevant for specific invocation paths. For example, `build`'s Step 1b no-plan chain (about 60 lines) fires only when no plan is named, but every invocation of `build` paid for it. The three completion gates (Steps 3–5, about 80 lines) matter only at the end of a run.

The split follows the pattern already proven inside the same plugin: `implementation-plan` ships a core that names guideline files and tells the model to "read the full file when the step calls for it, not all up front." The same linking style was adopted for all five skills.

Each core was reduced to: the trigger description, argument summary, step names with `references/` links, and any section called by every step (the re-render subroutine in `build` is the only example — pulling it out would trade one always-paid block for five per-step fetches). Content was moved verbatim, never trimmed, so behavior is preserved by construction.

The objective test `test-progressive-disclosure.sh` asserts four things for each skill: the SKILL.md core is under 600 words (measured with Python for locale-independence), at least one `references/*.md` exists, every reference file on disk is linked by name from the core (no orphans), and every `references/<name>.md` path mentioned in the core resolves to an existing file (no dangling links). The test fails first, then each split makes it pass for that skill.

Three existing tests that grep these skill bodies by path were updated so their section extractors search SKILL.md and all `references/*.md` together, keeping every original assertion phrase intact. A `git diff` check confirms that none of the five `description:` frontmatter lines changed across the split.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
