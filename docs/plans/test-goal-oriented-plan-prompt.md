---
status: in-progress
type: chore
created: 2026-12-07
modified: 2026-12-07
repo-name: agentics
glance: The goal-oriented plans proposal says four prompt edits will turn task-list plans into outcome-led ones, but nothing has measured it. This applies the edits to the implementation-plan prompt and runs an A/B test on four real objectives, so the change ships on evidence rather than on the proposal's argument.
---

# Plan: Prove the goal-oriented plan prompt writes better plans before it ships

## Objective

A plan reader gets plans that lead with an outcome and prove it with outcome-shaped criteria. Done when: treatment specs beat control on the appendix metrics and rubric, every treatment spec renders, and `bash scripts/verify.sh` exits 0.

## Context

The proposal (commit `cbaafa9a`, branch `claude/goal-oriented-plans-proposal-6d695c`) measured 78 specs and found task-shaped objectives (leading verbs Add 20, Ship 10, Make 8; 0 carry `Done when:`), 18% bookkeeping criteria, and 20% presence-check `Verify:` clauses. It traces the drift to five prompt files. No test pins the current Objective wording, so the edit breaks no assertion.

The baseline specs were written over many sessions and later implemented, so comparing fresh specs against them confounds "new prompt" with "fresh author". A control arm fixes that: the same four requests authored with the unedited prompt by the same kind of subagent.

Risk: four objectives per arm is a small sample. The numbers are trend markers, as the proposal's appendix already says; the rubric carries the qualitative read.

## Decisions

- Four objectives: `add-publish-hub-skill`, `add-goal-prompt-to-implementation-plan`, `fix-plan-completion-drift`, `refactor-gallery-rows-and-topbar` (two features, a fix, a refactor).
- Three arms: baseline (the committed specs), control (fresh specs, pre-edit prompt exported from `git HEAD`), treatment (fresh specs, edited prompt). Arm specs live in the session scratchpad, never in `docs/plans/`.
- Authoring flags for both fresh arms: `--no-clarify --no-interview --no-tdd`, with Align kept and self-answered. `--quick` would skip Align and leave Change 4 untested.
- Each author agent gets only a one-paragraph user request, never the committed spec for that objective.
- Change 2 names the catalog's Acceptance Criteria entry but gives replacement text only for `planning-principles.md`; the catalog entry gets a one-sentence pointer to that rule, flagged as non-proposal wording.

## Files

- kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md (modified) — Objective entry (Change 1), Acceptance Criteria pointer (Change 2)
- kit/plugins/plan-agent/skills/implementation-plan/guidelines/writing-style.md (modified) — Tone example and Objective vs. glance (Change 1)
- kit/plugins/plan-agent/skills/implementation-plan/guidelines/planning-principles.md (modified) — falsifiable done and step grammar (Changes 2, 3)
- kit/plugins/plan-agent/skills/implementation-plan/reference/SKELETON.md (modified) — Objective placeholder and glance comment (Change 1)
- kit/plugins/plan-agent/skills/implementation-plan/SKILL.md (modified) — Step 5 Align (Change 4)
- kit/plugins/plan-agent/scripts/build-plan-html.mjs and scripts/build-plan-html.mjs (modified) — build `/goal` from the Done-when clause (follow-up to step 7)
- tests/plugins/test-build-plan-html.mjs (modified) — pins the goal source
- .claude-plugin/marketplace.json (modified) — plan-agent MINOR bump
- kit/plugins/plan-agent/CHANGELOG.md (modified) — entry for the bump

## Steps

1. [x] Run the proposal's appendix metrics on all of `docs/plans/` and on the four baseline specs. Why: the corpus run confirms the measuring script reproduces the proposal's numbers before it judges anything new (criterion: metrics table). Verify: the corpus run prints Add 20, Ship 10, Make 8 and 95 / 481 presence-style verifies.
2. [x] Apply the four proposal changes word for word to the five prompt files. Why: the treatment arm needs the edited prompt on disk (criterion: edits applied as worded). Verify: `git diff` on the five files shows each proposal block verbatim, and `grep -c 'Done when' guidelines/section-catalog.md` is at least 1.
3. [x] Bump `plan-agent` MINOR in `.claude-plugin/marketplace.json` and add a CHANGELOG entry. Why: the repo's version guard fails any PR that touches a plugin without a bump (criterion: ship gates pass). Verify: `BASE_REF=main node scripts/check-plugin-versions.mjs` exits 0.
4. [x] Author control and treatment specs for the four objectives with fresh subagents, writing to the scratchpad. Why: the A/B comparison needs both arms written the same way from the same requests (criteria: metrics table, rubric). Verify: eight specs exist under `scratchpad/control/` and `scratchpad/treatment/`, and each author reported its Align answers.
5. [x] Render every control and treatment spec with `build-plan-html.mjs`. Why: an edit that makes specs fail to render is a regression however good the prose is (criterion: renderer accepts every treatment spec). Verify: eight renders exit 0.
6. [x] Run the metrics on each arm and score the rubric per spec. Why: this is the measurement the objective asks for (criteria: metrics table, rubric). Verify: the Completion Report holds a three-arm table and a rubric line per spec.
7. [x] Extract the `plan-goal` meta tag from each rendered treatment spec and compare it with the control's. Why: the proposal's claim is that `/goal` gets an outcome instead of a task (criterion: downstream goal prompt). Verify: each treatment `plan-goal` content starts `/goal` followed by an outcome sentence with `Done when:`.
8. [x] Build the `plan-goal` prompt from the text after the Objective's `Done when:` in both renderer copies, keeping the title for objectives without one. Why: step 7 found the renderer used `s.title`, so the downstream goal-prompt criterion could not pass. Verify: the new `test-build-plan-html.mjs` case fails before the change and passes after, and all four treatment specs render a `/goal` that states their Done-when check.
9. [x] Add to the catalog's Objective entry that the `Done when:` check names a behaviour, never a file or test the plan creates, then re-author the completion-drift treatment spec. Why: one treatment Done-when named its own new test, which the `/goal` condition would inherit (criterion: different implementation could satisfy the Objective). Verify: the re-authored Done-when names no file the plan creates.
10. [x] Cap the Objective at 45 words and require a specific actor in the catalog, then re-author all four treatment specs. Why: treatment Objectives ran 63% longer than control and all four opened with "Anyone" (criterion: Objective subject is a user, caller, or behaviour). Verify: re-authored mean length is at or under 45 words and no Objective opens with "Anyone".
11. [x] Run `bash scripts/verify.sh` and record the result, then commit on this branch. Why: the merge gate must still hold with the edits in (criterion: ship gates pass). Verify: the gate prints its summary and exits 0.
12. [x] Close four gaps a review against Anthropic's workflow, context and verification posts found: criteria must not name one implementation, the implement and workflow prompts carry the Done-when check, the objective test asserts it, and stale skeleton, example, writing-style and Tier 2 wording match the step rules. Why: three plans authored outside plan-agent showed `/goal` granting latitude that implementation-specific criteria took back (criterion: a different reasonable implementation could satisfy the Objective). Verify: the new `test-build-plan-html.mjs` case fails before the renderer change and passes after, and `bash scripts/verify.sh` exits 0.
13. [x] Harden the Done-when parser (an empty label and mid-sentence prose fall back to the title), ask the clause to stand alone, add the evidence request and a three-attempt end state to the prompts, and cut the repeated Objective rule from `writing-style.md`. Why: the same review found `/goal :.` from an empty label, a goal clause that leaned on the sentence before it, and no stop for a check the agent cannot fix (criterion: each treatment `plan-goal` states an outcome). Verify: the two new `test-build-plan-html.mjs` cases fail before the renderer change and pass after, and `bash scripts/verify.sh` exits 0.
14. [x] Fix what a fresh-context review of steps 12 and 13 found in the Done-when parser: a non-Latin check fell back to the title, an empty second label leaked into the clause before it, and `?` or `!` was followed by the prompt's own full stop. Why: step 13's ASCII-only guard was a regression, and the other two put malformed text into all three prompts (criterion: each treatment `plan-goal` states an outcome). Verify: the new edge-case test in `test-build-plan-html.mjs` fails before the renderer change and passes after, and `bash scripts/verify.sh` exits 0.

## Tests

Tier 2 — This plan doesn't change application code
- Objective: the edited catalog defines the Objective as an outcome with a `Done when:` check, and treatment specs carry it. File: kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md; Type: smoke; Asserts: the Objective entry names `Done when:` and every treatment spec's Objective contains it; Run: grep -q 'Done when:' kit/plugins/plan-agent/skills/implementation-plan/guidelines/section-catalog.md

## Acceptance Criteria

- [x] Every treatment Objective contains `Done when:` and its subject is a user, caller, or behaviour rather than the artifact built; control Objectives do not
- [ ] Treatment specs have a lower bookkeeping share of criteria and a lower presence-check share of `Verify:` clauses than the control arm
- [x] For each treatment spec, a different reasonable implementation could satisfy the Objective, and each step's `Why:` names the criterion it moves
- [x] `build-plan-html.mjs` exits 0 on all four treatment specs and all four control specs
- [x] Each treatment `plan-goal` meta tag states an outcome, not a deliverable
- [x] Ship gates pass: `bash scripts/verify.sh` exits 0 and `check-plugin-versions.mjs` exits 0

## Verification

Read one treatment spec cold, as an implementer would: its Objective should tell you what must become true and how to check it without naming the skill or file to write. Then run `node kit/plugins/plan-agent/scripts/build-plan-html.mjs <treatment spec> -o <scratch>.html` and confirm exit 0 and that the `plan-goal` meta content reads as an outcome. Finally `bash scripts/verify.sh` exits 0 on this branch.

## Results

Specs authored on 2026-12-07 by eight fresh subagents, four per arm, from the same one-paragraph requests. Copies of the arm specs and `metrics.sh` live outside the repo in the session-group notes folder (`goal-plan-ab-specs/`).

| Metric | Corpus (78) | Baseline (4) | Control (4) | Treatment (4) |
|---|---|---|---|---|
| Objective leading word | Add 20, Ship 10, Make 8 | Add 2, Replace 1, Close 1 | Add, Close, Rebuild, Render | Anyone 4 |
| Objectives with `Done when:` | 0 / 78 | 0 / 4 | 0 / 4 | 4 / 4 |
| Bookkeeping criteria (keyword) | 113 / 635 (18%) | 5 / 45 (11%) | 1 / 27 (4%) | 4 / 22 (18%) |
| Presence-style `Verify:` | 95 / 481 (20%) | 4 / 25 (16%) | 5 / 33 (15%) | 2 / 27 (7%) |
| Objective length, mean words | n/a | n/a | 42.5 | 69.3 |
| After length and actor rule (step 10) | | | | 44.3 (42, 44, 45, 46); actors: gallery visitor 2, plan reader, reviewer; `Done when:` 4 / 4; presence-style 3 / 27 |

Rubric, scored by one rater (this session), so treat it as a judgment rather than a measurement:

| Rubric question | Control | Treatment |
|---|---|---|
| A different implementation could satisfy the Objective | 0 / 4 (each names the skill, the renderer, or the prototype file) | 4 / 4 |
| Criteria that could pass with the outcome unmet, excluding one ship-gate line per plan | 4 / 27 | 1 / 22 |
| Steps whose `Why:` names the criterion it moves | 0 / 29 | 24 / 24 (one cites a criterion not on the list) |
| Align question changed the spec | 0 / 4 (used for design choices) | 3 / 4 (cut a step or a criterion) |

The corpus run reproduces the proposal's verbs and verifies exactly; criteria read 113 / 635 against the proposal's 114 / 642 because `main` has moved since that run.

## Completion Report

- Bookkeeping criterion not met — the treatment's 4 / 22 is exactly one ship-gate line per plan, which the keyword `version` matches through `check-plugin-versions.mjs`; the control arm had already dropped bookkeeping criteria (1 / 27), so Change 2 shows no gain over a fresh author with the old prompt
- Downstream goal-prompt criterion met only after a renderer fix — `build-plan-html.mjs` built `/goal ${s.title}`, not the Objective, so Change 1 alone never reached the `plan-goal` meta tag; step 8 now builds it from the Done-when clause, and all four treatment specs render `/goal <their Done-when check>`
- Regression found — treatment Objectives are 63% longer (69.3 vs 42.5 mean words) and all four open with the same generic subject, "Anyone"; one Done-when named a test file the plan itself creates; after the catalog rule in step 9, a single re-authored completion-drift spec reads "Done when: every plan whose steps and acceptance criteria are all ticked shows as completed in the gallery, and `bash scripts/verify.sh` fails while any such plan still says todo" (one run, so a spot check, not a measurement); step 10's length cap and named-actor rule brought the mean to 44.3 words with one spec one word over the cap, and no Objective opens with "Anyone"; three of the four actors come from the catalog's example list, so the examples may be steering the choice
