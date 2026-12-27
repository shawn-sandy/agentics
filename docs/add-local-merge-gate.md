# Prove merge readiness locally, without GitHub Actions

> Ship a portable `verify.sh` merge gate and a `verified-change` skill, then dogfood both into the agentics repo.

<!-- generated:start -->

**Status:** Shipped 2026-08-22 **Plan:** [add-local-merge-gate.md](plans/add-local-merge-gate.md)
**Type:** feature

## What shipped

- A portable gate, `assets/verify.sh`, running typecheck, lint, unit, then e2e in order; each stage detects its tooling and prints a result or `SKIP (not configured)`, stopping at the first real failure. In a repo with a `.claude-plugin/marketplace.json` it also runs the repo suite, the version guard, and the README-table freshness check.
- A `verified-change` skill in `code-testing-agent`: write the test, mutation-check it, restore, implement, then iterate on the gate up to a hard bound of 8 attempts and report honestly if it never goes green. UI changes are browser-verified in both themes.
- Two reference files: a mutation catalogue with a safe break-and-restore protocol, and one filled VERIFICATION example.
- An installer so the gate can reach other repos (the plan's `bin/install-verify-gate` wrapper).
- Dogfooding into this repo: `scripts/verify.sh`, a project-local copy of the skill under `.claude/skills/verified-change/`, and the merge-gate rule in `CLAUDE.md`.
- RED-phase tests and fixtures: `tests/test-verify-gate.sh`, `tests/plugins/test-verified-change-skill.sh`, and two fixture projects.
- A `code-testing-agent` `3.6.0` release.

> See [CHANGELOG v3.6.0](../kit/plugins/code-testing-agent/CHANGELOG.md#v360--2026-08-22--a-merge-gate-that-runs-on-your-machine) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `tests/fixtures/verify-gate-bare/` | Fixture with no toolchain (SKIP paths) | Created |
| `tests/fixtures/verify-gate-failing/` | Fixture whose unit stage exits 1 | Created |
| `tests/test-verify-gate.sh` | Gate behavior test | Created |
| `tests/plugins/test-verified-change-skill.sh` | Skill structure and copy-parity test | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/assets/verify.sh` | Portable gate template | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/SKILL.md` | Skill instructions | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/references/mutation-check.md` | Mutation catalogue and restore protocol | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/references/verification-section.md` | Worked VERIFICATION example | Created |
| `kit/plugins/code-testing-agent/bin/install-verify-gate` | Installer wrapper | Relocated — `bin/` no longer exists; the installer is `skills/verified-change/assets/install-verify-gate.sh` (the `bin/` wrappers were dropped in `02136c1d`, #658) |
| `tests/fixtures/README.md` | Documents the fixtures | Modified |
| `tests/plugins/test-exitplanmode-guard.sh` | Guard list | Modified |
| `kit/plugins/code-testing-agent/README.md` | Skill docs | Modified |
| `kit/plugins/code-testing-agent/CHANGELOG.md` | `v3.6.0` entry | Modified |
| `.claude-plugin/marketplace.json` | `3.5.2` → `3.6.0` | Modified |
| `README.md` | Regenerated reference table | Modified |
| `scripts/verify.sh` | Dogfood copy of the gate | Created |
| `.claude/skills/verified-change/` | Project-local copy of the skill | Created |
| `CLAUDE.md` | Merge-gate rule | Modified |

## How it works

The plan was phased RED / GREEN / VERIFY. The RED phase wrote the fixtures and two tests before any gate existed. The GREEN phase wrote `kit/plugins/code-testing-agent/skills/verified-change/assets/verify.sh`, copied it to `scripts/verify.sh`, and wrote the skill and its references. The skill's frontmatter reads: description "Changes working code under a local merge gate. Writes the test first, mutation-checks it, then loops until the gate is green. Use when the user asks to prove a change is merge-ready locally." with `allowed-tools: Bash, Read, Write, Edit, Glob, Grep, TodoWrite, ToolSearch, ExitPlanMode`.

The plan's Completion Report records the divergences: the marketplace block contributes three stages (marketplace validation, version guard, README freshness) because `tests/run-all.sh` is already the unit stage; shellcheck detection is gated on a `.shellcheckrc`; the installer is a pure `exec` wrapper over `assets/install-verify-gate.sh`; `tests/test-verify-gate.sh` clears the re-entry marker via `env -u VERIFY_GATE_ACTIVE`; the project-local skill copy is a whole-directory copy including `assets/`; and the parity test's silent-failure bug (`diff | head | sed` under `set -e`) was found by the dogfood and fixed.

`CLAUDE.md` now states the merge gate: never propose a merge until `bash scripts/verify.sh` exits 0 locally and the PR body's VERIFICATION section is filled in, and it says plainly the rule is "honoured, not enforced".

## How to use it

```
/code-testing-agent:verified-change
bash scripts/verify.sh
```

Skill activation: "Use when the user asks to prove a change is merge-ready locally." To install the gate in another repo, use the installer script at `kit/plugins/code-testing-agent/skills/verified-change/assets/install-verify-gate.sh` (which refuses to overwrite an existing `scripts/verify.sh` without `--force`, per the plan).

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_This clone's history begins 2026-08-30, so the original 3.6.0 commit is not visible._

<!-- generated:end -->

## References

- Plan: [add-local-merge-gate.md](plans/add-local-merge-gate.md)
- Related docs: [code-testing-agent how-to guide](guides/how-to/code-testing-agent.md)
- Changelog: [code-testing-agent v3.6.0](../kit/plugins/code-testing-agent/CHANGELOG.md#v360--2026-08-22--a-merge-gate-that-runs-on-your-machine)
