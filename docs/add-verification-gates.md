# Add Verification Gates

> Redefine "done" as artifact plus verification in the five highest-blast-radius skills, so none can declare success on broken output.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-verification-gates.md](plans/add-verification-gates.md)
**Type:** fix

## What shipped

The plan was Tier 2 of an agent-prompting audit. It found five skills that defined "done" as producing an artifact rather than checking it. The fixes were instruction-prose edits, with versions bumped on 2026-08-17:

- **settings-restore:** a new Step 7 re-runs the Step 4 comparison for each restored entry and checks hook execute bits. The final report uses verified results only, and leads with `Restore INCOMPLETE` on any failure (a destructive overwrite had been reporting planned counts).
- **code-review:** a Verify Findings step re-reads each cited `file:line`, pastes the verbatim snippet, and drops or labels **Unconfirmed** any finding it cannot substantiate. The background agent gets the same step plus a worked example finding.
- **ship / agent-ship:** the existing-PR check stops only on an open PR (`"state":"OPEN"` / `"opened"`). A merged, closed or missing PR proceeds to creation (`gh pr view` resolves dead PRs, which `pr-agent` had fixed in 3.3.2 but `ship` never ported).
- **code-testing-agent and reviewing-tests:** tests the skill writes or edits are executed, with a bounded three-iteration fix loop and honest hard stops. Stale-mock findings need paired mock and source quotes.
- **review-plan:** it detects spec versus legacy mode and edits the `.md` spec (not the render), re-rendering with `plan-agent-render`. Step 7 verifies each edit landed and announces an applied/skipped tally, with `REVIEW INCOMPLETE` in background mode on any skip (HTML edits had been regenerated away by the pipeline's own hook).
- Version bumps: code-review 3.3.4, code-testing-agent 3.5.1, git-agent 4.19.1, settings-sync 1.1.3, plan-agent 9.4.3.

The plan's Next Steps record two follow-ups as done: the Tier 3 work in PR #569 (verification-gate and worked-example rules in `plugin-patterns.md`, a retention test, `tests/run-all.sh`, and a `build-dist.mjs` exit code), and a plan-mode guard for settings-restore in PR #572 (settings-sync 1.1.4).

> See the per-plugin CHANGELOG entries for the authoritative feature lists: [code-review v3.3.4](../kit/plugins/code-review/CHANGELOG.md), [code-testing-agent v3.5.1](../kit/plugins/code-testing-agent/CHANGELOG.md), [git-agent v4.19.1](../kit/plugins/git-agent/CHANGELOG.md), [settings-sync v1.1.3](../kit/plugins/settings-sync/CHANGELOG.md) and [plan-agent 9.4.3](../kit/plugins/plan-agent/CHANGELOG.md).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/settings-sync/skills/settings-restore/SKILL.md` | Skill instructions; Step 7 "Verify the restore" | Modified |
| `kit/plugins/code-review/skills/code-review-agent/SKILL.md` | Skill instructions | Modified |
| `kit/plugins/code-review/agents/agent-code-reviewer.md` | Background reviewer agent | Modified |
| `kit/plugins/git-agent/skills/ship/references/pr-body.md` | PR-state check reference | Relocated to `kit/plugins/git-agent/skills/ship-pr/references/pr-body.md` (skill renamed `ship-pr` in 5.0.0) |
| `kit/plugins/git-agent/skills/ship/SKILL.md` | Skill instructions | Relocated to `kit/plugins/git-agent/skills/ship-pr/SKILL.md` |
| `kit/plugins/git-agent/agents/agent-ship.md` | Ship agent | Modified |
| `kit/plugins/code-testing-agent/skills/code-testing-agent/SKILL.md` | Step 6a, run what you write | Modified |
| `kit/plugins/code-testing-agent/skills/reviewing-tests/SKILL.md` | Step 7, run what you write | Modified |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md` | Spec-mode editing and Step 7 verification | Modified |
| `kit/plugins/plan-agent/skills/review-plan/references/output-template.md` | Output template | Modified |
| `kit/plugins/plan-agent/agents/agent-review-plan.md` | Background agent | Modified |
| `kit/plugins/plan-agent/commands/review-plan-bg.md` | Background command | Modified |
| `tests/review-plan-skill.test.mjs` | Existing suite run as the objective test | Modified (as recorded in the plan; not re-verified) |

## How it works

All five changes are prose in skill and agent files, so this doc describes behaviour only as far as the files confirm it.

In `settings-restore/SKILL.md`, `### Step 7 — Verify the restore` is the gate the plan describes. The report step is reachable only through it. For code-review, the Verify Findings step is in both the skill and `agents/agent-code-reviewer.md`, because the plan treated the foreground and background paths separately.

For ship, `skills/ship-pr/references/pr-body.md` now runs `gh pr view --json state,url`. It stops only when the result contains `"state":"OPEN"` (GitHub) or `"state": "opened"` (GitLab). It proceeds to create a PR when the state is `MERGED` or `CLOSED` (or `merged`/`closed` on GitLab), or when the command fails.

The plan set no new test file. Existing suites (`tests/review-plan-skill.test.mjs`, `test-exitplanmode-guard.sh`, `test-no-shell-expansion.sh` and the `tests/plugins/` sweep) were the objective check. Later commits have since edited several of these files (for example the `ship` to `ship-pr` rename in `00d46215`), so current text can differ from the 2026-08-17 state.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `6b00b25a` | 2026-12-26 | fix(settings-sync): stop on scan errors and keep neighbouring and newline-named files |
| `81f231f9` | 2026-12-26 | fix(settings-sync): honor re-approval and keep a file that sits where a folder belongs |
| `1713689e` | 2026-12-26 | fix(settings-sync): scope push approval and stop on restore name clashes |
| `1fa298e3` | 2026-12-26 | fix(settings-sync): close review gaps in the secret hold-back |
| `df9337b8` | 2026-12-26 | fix(settings-sync): restore no longer overwrites a local file with a possible secret |
| `cf1618d3` | 2026-12-26 | fix(settings-sync): restore keeps held-back files that are not in the backup |
| `00d46215` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678) |
| `cc28a20d` | 2026-10-28 | fix(settings-sync): restore switches back to this machine's branch (1.3.1) (#665) |
| `2f8b101b` | 2026-10-28 | fix(settings-sync): back up each machine to its own branch (1.3.0) (#662) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `3056b570` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641) |
| `5e1b3c2a` | 2026-09-26 | feat(git-agent): sync with the base branch before pushing (4.22.0) (#639) |
| `9277c9f4` | 2026-09-18 | feat(git-agent): commit and ship paths handle lint-gate blocks (4.21.0) (#635) |
| `eab35454` | 2026-09-03 | fix(git-agent,code-review): stop the pre-PR reviewer from stalling the ship (4.20.2, 3.3.6) (#619) |
| `28c3d704` | 2026-09-03 | fix(settings-sync): add marketplace step to install docs and stop false exec-bit failures (1.1.5) (#618) |
| `43a7fd92` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_The windowed query returned nothing, so this is the unwindowed history of a subset of the touched paths. It shows later work on those files, not the commit that shipped the gates. The relevant PRs (#569, #572) were not located in this log._

<!-- generated:end -->

## References

- Plan: [add-verification-gates.md](plans/add-verification-gates.md)
- Related docs: [add-verification-standards](add-verification-standards.md) and [add-verification-to-generator-skills](add-verification-to-generator-skills.md) (if generated in this batch)
- Changelog: see the five per-plugin entries above
