# Stop paying 10,776 words for guidance nobody reads yet

> Splits five monolithic `plan-agent` skills into small cores plus on-demand reference files, cutting per-trigger context from 10,776 words to under 600 words per core.

<!-- generated:start -->

**Status:** Shipped 2026-08-01 **Plan:** [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
**Type:** refactor

## What shipped

- Split `build/SKILL.md` (2,907 words) into a core plus `references/invocation.md`, `references/resolve-plan.md`, `references/author-plan-chain.md`, and `references/completion-gates.md`.
- Split `finalize-plan/SKILL.md` (2,764 words) into a core plus `references/resolve-and-modes.md`, `references/sweep-mode.md`, `references/evidence-analysis.md`, and `references/write-completions.md`.
- Split `documenting-plans/SKILL.md` (1,897 words) into a core plus `references/resolve-and-preconditions.md`, `references/gather-evidence.md`, and `references/doc-template.md`.
- Split `plan-status/SKILL.md` (1,681 words) into a core plus `references/single-file-flow.md`, `references/bulk-mode.md`, and `references/type-classification.md`.
- Split `setup-sites/SKILL.md` (1,527 words) into a core plus `references/preflight.md`, `references/scaffold.md`, and `references/enable-and-verify.md`.
- Added `tests/plugins/test-progressive-disclosure.sh`: asserts each core is under 600 words, every `references/*.md` on disk is linked from its core (no orphans), and every `references/<name>.md` in a core resolves to a file (no dangling links).
- Updated `tests/plugins/test-build-skill.sh`, `test-finalize-all-flag.sh`, and `test-setup-sites.sh` so section extractors search both the core and all reference files, keeping all 18+ existing phrase assertions unchanged.
- Wired `test-progressive-disclosure.sh` into `.github/workflows/check-plugin-versions.yml`.
- Bumped plan-agent from 7.5.0 to 7.6.0.

> See [CHANGELOG v7.6.0](../kit/plugins/plan-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/plan-agent/skills/build/SKILL.md` | Build skill core | Modified |
| `kit/plugins/plan-agent/skills/build/references/invocation.md` | Invocation rules | Created |
| `kit/plugins/plan-agent/skills/build/references/resolve-plan.md` | Plan resolution | Created |
| `kit/plugins/plan-agent/skills/build/references/author-plan-chain.md` | No-plan delegation | Created |
| `kit/plugins/plan-agent/skills/build/references/completion-gates.md` | Completion gates | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | Finalize skill core | Modified |
| `kit/plugins/plan-agent/skills/finalize-plan/references/resolve-and-modes.md` | Argument parsing | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/references/sweep-mode.md` | --all sweep flow | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/references/evidence-analysis.md` | Evidence steps | Created |
| `kit/plugins/plan-agent/skills/finalize-plan/references/write-completions.md` | Write step | Created |
| `kit/plugins/plan-agent/skills/documenting-plans/SKILL.md` | Documenting skill core | Modified |
| `kit/plugins/plan-agent/skills/documenting-plans/references/resolve-and-preconditions.md` | Precondition gate | Created |
| `kit/plugins/plan-agent/skills/documenting-plans/references/gather-evidence.md` | Evidence gathering | Created |
| `kit/plugins/plan-agent/skills/documenting-plans/references/doc-template.md` | Document template | Created |
| `kit/plugins/plan-agent/skills/plan-status/SKILL.md` | Plan-status skill core | Modified |
| `kit/plugins/plan-agent/skills/plan-status/references/single-file-flow.md` | Single-file flow | Created |
| `kit/plugins/plan-agent/skills/plan-status/references/bulk-mode.md` | Bulk/--all flow | Created |
| `kit/plugins/plan-agent/skills/plan-status/references/type-classification.md` | Type signal table | Created |
| `kit/plugins/plan-agent/skills/setup-sites/SKILL.md` | Setup-sites skill core | Modified |
| `kit/plugins/plan-agent/skills/setup-sites/references/preflight.md` | Preflight steps | Created |
| `kit/plugins/plan-agent/skills/setup-sites/references/scaffold.md` | Scaffold steps | Created |
| `kit/plugins/plan-agent/skills/setup-sites/references/enable-and-verify.md` | Enable and verify | Created |
| `tests/plugins/test-progressive-disclosure.sh` | Objective test | Created |
| `tests/plugins/test-build-skill.sh` | Build behavior test | Modified |
| `tests/plugins/test-finalize-all-flag.sh` | Finalize behavior test | Modified |
| `tests/plugins/test-setup-sites.sh` | Setup-sites behavior test | Modified |
| `.github/workflows/check-plugin-versions.yml` | CI workflow | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |

## How it works

Anthropic's Rule 3 for Claude 5 context engineering says to move detailed guidance out of the always-loaded skill body into reference files the model fetches on demand. A SKILL.md body is paid in full every time the skill triggers — there is no partial load. The five `plan-agent` skills together cost 10,776 words on every invocation, most of it paid by runs that never needed it. `build`'s Step 1b no-plan chain (60 lines) fires only when the skill is invoked with no plan argument; every ordinary run pays for it in full.

Each split keeps trigger, arguments, step names, and any subroutine called by every step in the core. Everything else moves to named reference files, with a step link telling the model when to fetch each one. The re-render subroutine in `build` (a four-line bash block) stays in the core because every single step calls it — pulling it out would trade one always-paid block for five on-demand fetches.

The objective test, `test-progressive-disclosure.sh`, checks the invariants in both directions: every `references/*.md` on disk is linked from its core (no orphans), and every `references/<name>.md` path in a core resolves to a file (no dangling links). The test must be able to fail three ways — ceiling breach, orphan, dangling link — and was verified against each before the plan was marked done.

Behavior preservation is enforced by the existing test suite. `test-build-skill.sh`'s 18 phrase assertions were written against the original monolithic file; the split is only valid if they all still pass against the split layout. The extractors were updated to search both the core and all reference files, so the assertions remain anchored on the actual contract rather than the file that happens to hold it.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `e2743277` | 2026-08-01 | refactor(plan-agent): split five skills into cores plus references (#505) |
| `22e22800` | 2026-08-20 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |
| `02136c1d` | 2026-10-24 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |

<!-- generated:end -->

## References

- Plan: [split-plan-agent-skills.md](plans/split-plan-agent-skills.md)
- Changelog: [plan-agent CHANGELOG](../kit/plugins/plan-agent/CHANGELOG.md)
- Related: [split-remaining-plugin-skills.md](split-remaining-plugin-skills.md)
