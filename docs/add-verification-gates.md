# Add Verification Gates

> Redefine "done" as artifact plus verification in five high-blast-radius skills that previously declared success on unverified output.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 (merged to main 2026-08-17 as PR #569 per the plan's Next Steps) **Plan:** [add-verification-gates.md](plans/add-verification-gates.md)
**Type:** fix

## What shipped

- **settings-restore** gained a Step 7 that re-runs the comparison for every restored entry and checks `~/.claude/hooks` execute bits; the report uses verified results only and leads with `Restore INCOMPLETE` on any failure (a destructive overwrite had reported planned counts, not verified ones).
- **code-review** (both the skill and the background agent) re-reads each cited `file:line`, pastes the verbatim snippet, and drops or labels **Unconfirmed** anything it cannot substantiate (the checklist-to-report path had no evidence requirement).
- **ship / agent-ship** stop only when the existing PR is open; merged, closed, or no-PR proceeds to PR creation (`gh pr view` resolves dead PRs; pr-agent had the fix, ship never ported it).
- **code-testing-agent** and **reviewing-tests** execute the tests they write or edit, with a bounded 3-iteration fix loop and honest hard stops (both previously handed verification to the user despite having Bash).
- **review-plan** detects spec versus legacy mode, edits the `.md` spec instead of the rendered HTML, re-renders, verifies each edit landed, and reports an applied/skipped tally with `REVIEW INCOMPLETE` in background mode on any skip (HTML edits were being regenerated away by the pipeline's own hook).
- Version bumps: code-review 3.3.4, code-testing-agent 3.5.1, git-agent 4.19.1, settings-sync 1.1.3, plan-agent 9.4.3.

Follow-ups marked Done in the plan: PR #569 landed the verification-gate rule in `plugin-patterns.md`, a skill-reviewer rubric check, `tests/run-all.sh`, and a `build-dist.mjs` exit-code fix; PR #572 (settings-sync 1.1.4) added the plan-mode guard to settings-restore.

> See the CHANGELOGs for the authoritative lists: [code-review v3.3.4](../kit/plugins/code-review/CHANGELOG.md#v334--2026-08-17--findings-must-survive-a-re-read-before-they-are-reported), [code-testing-agent v3.5.1](../kit/plugins/code-testing-agent/CHANGELOG.md#v351--2026-08-17--the-tests-you-write-get-run-before-you-say-done), [git-agent v4.19.1](../kit/plugins/git-agent/CHANGELOG.md#v4191--2026-08-17--ship-no-longer-declares-success-against-a-dead-pr), [settings-sync v1.1.3](../kit/plugins/settings-sync/CHANGELOG.md#v113--2026-08-17--restore-is-verified-not-assumed), [plan-agent 9.4.3](../kit/plugins/plan-agent/CHANGELOG.md#943--review-plan-edits-the-spec-not-the-render-2026-08-17).

## Files changed

| Path                                                                    | Role                                   | Status    |
| ----------------------------------------------------------------------- | -------------------------------------- | --------- |
| `kit/plugins/settings-sync/skills/settings-restore/SKILL.md`            | Skill instructions (Step 7 verify)     | Modified  |
| `kit/plugins/code-review/skills/code-review-agent/SKILL.md`             | Skill instructions (re-read findings)  | Modified  |
| `kit/plugins/code-review/agents/agent-code-reviewer.md`                 | Background reviewer agent              | Modified  |
| `kit/plugins/git-agent/skills/ship/references/pr-body.md`               | PR-state reference                     | Relocated to `kit/plugins/git-agent/skills/ship-pr/references/pr-body.md` |
| `kit/plugins/git-agent/agents/agent-ship.md`                            | Ship agent (PR state check)            | Modified  |
| `kit/plugins/git-agent/skills/ship/SKILL.md`                            | Ship skill                             | Relocated to `kit/plugins/git-agent/skills/ship-pr/SKILL.md` |
| `kit/plugins/code-testing-agent/skills/code-testing-agent/SKILL.md`     | Skill instructions (Step 6a run tests) | Modified  |
| `kit/plugins/code-testing-agent/skills/reviewing-tests/SKILL.md`        | Skill instructions (Step 7 run edits)  | Modified  |
| `kit/plugins/plan-agent/skills/review-plan/SKILL.md`                    | Skill instructions (spec-mode edits)   | Modified  |
| `kit/plugins/plan-agent/skills/review-plan/references/output-template.md` | Output template                      | Modified  |
| `kit/plugins/plan-agent/agents/agent-review-plan.md`                    | Background review agent                | Modified  |
| `kit/plugins/plan-agent/commands/review-plan-bg.md`                     | Background command wrapper             | Modified  |
| `tests/review-plan-skill.test.mjs`                                      | Behavioral test (12 assertions)        | Modified  |

The `ship` skill directory was renamed to `ship-pr` in git-agent 5.0.0 (commit `00d4621`), so the two `ship` paths no longer exist at their planned location.

## How it works

Each edit is instruction prose, so the gates live in skill text. In `settings-restore/SKILL.md`, `### Step 7 — Verify the restore` re-runs the Step 4 comparison, and the final report template begins `Restore INCOMPLETE — verification failed for <n> of <total> entries.` when it does not pass.

In `code-review-agent/SKILL.md`, step 2 of the verification pass says to drop or downgrade unconfirmed findings with an **Unconfirmed** label; `agents/agent-code-reviewer.md` carries the same requirement.

In `agent-ship.md`, the existing-PR check runs `gh pr view --json state,url`: `"state":"OPEN"` (GitHub) or `"opened"` (GitLab) stops with "Pushed to existing PR/MR"; `MERGED`/`CLOSED`, or a non-zero exit, proceeds to Step 7 and creates a fresh PR/MR.

In `code-testing-agent/SKILL.md` (Step 6a) and `reviewing-tests/SKILL.md` (Step 7), done means written or edited and executed through `Bash` using the detected framework; a failing run gets at most 3 fix iterations, after which it is a hard stop (the reviewing-tests version reverts the breaking edits and reports them rather than claiming success).

In `review-plan`, `SKILL.md` Step 7 still runs a verify pass, and any skipped accepted edit makes the report lead with `REVIEW INCOMPLETE` instead of the success line; `commands/review-plan-bg.md` applies the same rule in background mode.

## Commit history

| SHA       | Date       | Subject                                                                                     |
| --------- | ---------- | ------------------------------------------------------------------------------------------- |
| `00d4621` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678)                           |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `cc28a20` | 2026-10-28 | fix(settings-sync): restore switches back to this machine's branch (1.3.1) (#665)         |
| `2f8b101` | 2026-10-28 | fix(settings-sync): back up each machine to its own branch (1.3.0) (#662)                 |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658)             |
| `052d88c` | 2026-10-08 | refactor(git-agent): commit-agent pushes without asking (4.23.0) (#646)                    |
| `3056b57` | 2026-09-28 | fix: retire dated prompt patterns in plan-agent and git-agent (#641)                       |
| `5e1b3c2` | 2026-09-26 | feat(git-agent): sync with the base branch before pushing (4.22.0) (#639)                  |
| `9277c9f` | 2026-09-18 | feat(git-agent): commit and ship paths handle lint-gate blocks (4.21.0) (#635)             |
| `eab3545` | 2026-09-03 | fix(git-agent,code-review): stop the pre-PR reviewer from stalling the ship (4.20.2, 3.3.6) (#619) |
| `28c3d70` | 2026-09-03 | fix(settings-sync): add marketplace step to install docs and stop false exec-bit failures (1.1.5) (#618) |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614)            |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-08-17 to 2026-08-17) returned nothing, so this is the unwindowed history of the plan file and its resolved paths (13 commits).

<!-- generated:end -->

## References

- Plan: [add-verification-gates.md](plans/add-verification-gates.md)
- Related docs: [add-verification-standards.md](plans/add-verification-standards.md), [add-worked-examples.md](plans/add-worked-examples.md)
- Changelog: see the five CHANGELOG links above
