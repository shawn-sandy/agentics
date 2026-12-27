# Harden ship pre-flight against environment blockers

> Make `ship` and `ship-autonomous` pre-flight run every guard before reporting, add worktree env-parity and browser-availability checks, and add an `external-blocker` CI class.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [harden-ship-preflight.md](plans/harden-ship-preflight.md)
**Type:** fix

## What shipped

- Pre-flight in `ship-autonomous` (and in the `ship` skill, now `ship-pr`) runs every guard first, then prints one PASS/BLOCKED report with a remediation command per blocker. Any BLOCKED row still halts the skill (_Why:_ the guards were correct; the cost was one session spin-up per blocker).
- A worktree env-parity check, gated on `git rev-parse --git-common-dir`, reports `.env*` files missing from a linked worktree and never copies them (_Why:_ a missing worktree `.env` caused two phantom bugs and the file holds secrets).
- A browser-availability probe in Step 2.5 that states `UNVERIFIED — no browser` instead of skipping silently, carried through to `pr-agent`'s Test Plan section.
- A named headless default for each pre-flight `AskUserQuestion`; the uncommitted-plan-files gate defaults to `abort`.
- An `external-blocker` class in `ci-autofix.md`, listed first, which is reported verbatim, never autofixed, and does not advance the attempt cap. Empty-log/billing detection goes through `gh run view <id> --json jobs`.
- A content test, `tests/plugins/test-ship-preflight.sh`, plus README, CHANGELOG, and marketplace version updates.

> See [CHANGELOG v4.17.0](../kit/plugins/git-agent/CHANGELOG.md#v4170--2026-08-14--pre-flight-reports-every-blocker-at-once) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/ship-autonomous/references/preflight-and-verify.md` | Pre-flight guards, env check, browser probe, headless defaults | Modified |
| `kit/plugins/git-agent/skills/ship-pr/SKILL.md` | Ship skill core (planned as `skills/ship/SKILL.md`) | Relocated (skill renamed `ship` → `ship-pr`) |
| `kit/plugins/git-agent/skills/ship-pr/references/preflight-guards.md` | Guard commands and table format (planned as `skills/ship/references/preflight-guards.md`) | Relocated |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | PR body template, carries the `UNVERIFIED` marker | Modified |
| `kit/plugins/git-agent/skills/ship-autonomous/references/ci-autofix.md` | CI failure classification | Modified |
| `kit/plugins/git-agent/agents/agent-merge.md` | Merge agent (referenced, not changed by the plan) | Found |
| `tests/plugins/test-ship-preflight.sh` | Content assertions across the four files | Created |
| `tests/plugins/test-skill-split-git-social.sh` | Word-cap test that motivated the extra reference file | Found |
| `.claude-plugin/marketplace.json` | Marketplace version entry | Modified |

## How it works

`skills/ship-autonomous/references/preflight-and-verify.md` Step 1 now runs every guard against an unmutated tree and collects the results into one table. Its worktree row runs `git rev-parse --git-common-dir` and is skipped outside a linked worktree.

The `ship` skill cannot share that reference file, because a skill can only bundle files under its own directory. It carries a duplicate, `references/preflight-guards.md`, and the file says both copies must describe the same contract. The plan did not list this file. It was added because `SKILL.md` is capped at 600 words by `tests/plugins/test-skill-split-git-social.sh`. The skill has since been renamed to `ship-pr` (5.0.0, commit `00d46215`), so the files now live under `skills/ship-pr/`.

The uncommitted-plan-files gate in `preflight-and-verify.md` states `Headless default: abort`.

`pr-agent`'s `SKILL.md` carries the verification marker into the Test Plan section, so a no-browser run is visible to a reviewer.

`ci-autofix.md` lists `external-blocker` first, with the instruction to check it before the other classes. The plan proposed detecting a billing block by all-jobs-failed with sub-minute durations and empty logs. The plan's Completion Report records that measurement showed genuine failures also finish in seconds, so duration does not discriminate. The current file goes further and keys on an **empty `jobs` array** from `gh run view <run-id> --json jobs`, treating a zero-byte `--log-failed` on a run whose jobs started as a different case.

## How to use it

No new commands. The behaviour runs inside the existing git-agent skills (`ship-autonomous`, `ship-pr`, `pr-agent`). To check the text contracts:

```bash
bash tests/plugins/test-ship-preflight.sh
```

## Commit history

The repository history available here is shallow (58 commits), so only later commits are visible.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `00d46215` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678) |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `86412c3a` | 2026-10-26 | fix(git-agent): finish post-merge-cleanup inside an app session's worktree (4.23.1) (#657) |
| `052d88c2` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646) |
| `3056b570` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `5e1b3c2a` | 2026-09-26 | feat(git-agent): sync with the base branch before pushing (4.22.0) (#639) |
| `9277c9f4` | 2026-09-18 | feat(git-agent): commit and ship paths handle lint-gate blocks (4.21.0) (#635) |
| `56a2ea36` | 2026-09-11 | fix(git-agent): close a completed plan's ticket when its PR merges (#630) |
| `eab35454` | 2026-09-03 | fix(git-agent,code-review): stop the pre-PR reviewer from stalling the ship (4.20.2, 3.3.6) (#619) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [harden-ship-preflight.md](plans/harden-ship-preflight.md)
- Related docs: none found
- Changelog: [git-agent v4.17.0](../kit/plugins/git-agent/CHANGELOG.md#v4170--2026-08-14--pre-flight-reports-every-blocker-at-once)
