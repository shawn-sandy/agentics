# Add Local Merge Gate

> Ships `scripts/verify.sh` and the `verified-change` skill to enforce a local pre-merge verification loop before any pull request is proposed.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-local-merge-gate.md](plans/add-local-merge-gate.md)
**Type:** feature

## What shipped

- Added `scripts/verify.sh` — a shell script that runs the full local verification suite (lint, type-check, tests, plugin validation) and exits non-zero on any failure.
- Added `code-testing-agent/skills/verified-change/SKILL.md` — skill that drives the verify-and-fix loop: runs `verify.sh`, interprets failures, applies fixes, and iterates up to a configured maximum before escalating.
- Added `code-testing-agent/skills/verified-change/references/` — supporting reference docs (completion gates, escalation policy, fix loop spec).
- Added `.claude/skills/verified-change/` — user-level skill registration so the skill is available without loading the full plugin.
- Added `tests/plugins/test-verify-gate.sh` and `tests/plugins/test-verified-change-skill.sh` — integration tests for the gate script and skill respectively.
- Updated `CLAUDE.md` with the merge gate rule: "Never propose a merge until `bash scripts/verify.sh` exits 0."
- Bumped `code-testing-agent` to 3.6.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `scripts/verify.sh` | Local verification suite runner | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/SKILL.md` | Skill instructions | Created |
| `kit/plugins/code-testing-agent/skills/verified-change/references/` | Skill reference docs | Created |
| `.claude/skills/verified-change/` | User-level skill registration | Created |
| `tests/plugins/test-verify-gate.sh` | Gate script integration test | Created |
| `tests/plugins/test-verified-change-skill.sh` | Skill integration test | Created |
| `CLAUDE.md` | Adds merge gate rule | Modified |
| `.claude-plugin/marketplace.json` | Version bump to code-testing-agent 3.6.0 | Modified |

## How it works

Before this change, nothing prevented a PR from being created before local tests passed — the only gate was CI, which is frequently billing-blocked on this account. `verify.sh` consolidates every local check (Jest, TypeScript, `validate-plugin`) into one script that any session can run with a single command.

`verified-change` wraps `verify.sh` in a bounded fix loop. When `verify.sh` fails, the skill reads the error output, applies targeted fixes, and re-runs — up to three attempts. If the gate still fails after three attempts, the skill escalates rather than declaring false success. This matches the completion-gate pattern documented in `plan-agent/skills/build/references/completion-gates.md`.

The `CLAUDE.md` merge gate rule makes the requirement durable: every future session that reads project instructions will see the constraint without needing it explained again.

## How to use it

```
bash scripts/verify.sh                    # run the gate manually
/code-testing-agent:verified-change       # run the full verify-and-fix skill loop
```

The skill is also invoked automatically by any session that follows the CLAUDE.md merge gate rule.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-local-merge-gate.md](plans/add-local-merge-gate.md)
