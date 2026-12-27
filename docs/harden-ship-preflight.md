# Harden ship pre-flight against environment blockers

> Make ship and ship-autonomous pre-flight report every blocker at once, add env-parity and browser checks, name headless defaults, and add an `external-blocker` CI triage class.

<!-- generated:start -->

**Status:** Shipped 2026-08-14 **Plan:** [harden-ship-preflight.md](plans/harden-ship-preflight.md)
**Type:** fix

## What shipped

- Pre-flight runs every guard (clean tree, uncommitted plan files, detached HEAD, `gh auth status`, and the new checks) and reports one PASS/FAIL/BLOCKED table with a remediation per failure, instead of stopping at the first. Automatic re-auth was deliberately not added.
- Worktree env-parity check, gated on `git rev-parse --git-dir` differing from `--git-common-dir`, which lists `.env*` files missing from the linked worktree and gives the `cp` command without copying secrets automatically.
- Browser-availability probe: when no browser MCP exists the output carries `UNVERIFIED — no browser`; the marker goes in the PR body via `pr-agent`'s Test Plan template, not the commit body.
- Named headless defaults for each pre-flight prompt.
- `external-blocker` class placed first in the CI triage table (billing, quota, `Bad credentials`, token expiry, or all jobs failing with sub-minute durations and empty `--log-failed`), so infrastructure failures are never autofixed as code defects.
- git-agent 4.17.0 with README and test updates.

> See [git-agent CHANGELOG v4.17.0](../kit/plugins/git-agent/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/ship-autonomous/references/preflight-and-verify.md` | Pre-flight reference | Modified |
| `kit/plugins/git-agent/skills/ship/SKILL.md` | ship core | Relocated (now `kit/plugins/git-agent/skills/ship-pr/SKILL.md`; renamed in 5.0.0) |
| `kit/plugins/git-agent/skills/ship/references/preflight-guards.md` | ship's guard table and commands | Relocated (created, now `kit/plugins/git-agent/skills/ship-pr/references/preflight-guards.md`) |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | Step 5 body template carries the UNVERIFIED line | Modified |
| `kit/plugins/git-agent/skills/ship-autonomous/references/ci-autofix.md` | CI triage table with `external-blocker` | Modified |
| `kit/plugins/git-agent/README.md` | Docs | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | 4.17.0 entry | Modified |
| `.claude-plugin/marketplace.json` | Version bump (git-agent now 5.0.0) | Modified |
| `tests/plugins/test-ship-preflight.sh` | Content assertions | Created |

## How it works

`ship-autonomous` keeps its guards in `references/preflight-and-verify.md`; `ship` carried its own copy and, because its core is capped at 600 words by a split test, a new `references/preflight-guards.md` holds the table format and commands. Both surfaces share the single-report contract and the `--git-common-dir` env check.

`references/ci-autofix.md` opens with "Check `external-blocker` first": a failing check is not a code defect until proven one. Its empty-log detection covers the billing case, where no signature string exists. The plan's earlier idea of marking the commit body was dropped because `commit-agent` issues a single `-m` message capped at 72 characters.

## How to use it

No new commands; behaviour appears in `/git-agent:ship-pr` (formerly `ship`) and `/git-agent:ship-autonomous` pre-flight. Run `bash tests/plugins/test-ship-preflight.sh`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `00d4621` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678) |
| `052d88c` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646) |
| `3056b57` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `9277c9f` | 2026-09-18 | feat(git-agent): commit and ship paths handle lint-gate blocks (4.21.0) (#635) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [harden-ship-preflight.md](plans/harden-ship-preflight.md)
- Related docs: [harden-review-gates.md](harden-review-gates.md)
- Changelog: [git-agent CHANGELOG](../kit/plugins/git-agent/CHANGELOG.md)
