---
status: proposal
type: refactor
created: 2026-12-07
repo-name: agentics
---

# Proposal: anchor implementation plans on outcomes, not task lists

> A proposal for the author of the `plan-agent:implementation-plan` prompt.
> Every change below names the file and the text to replace, so the prompt can
> be edited straight from this page. It decides *should-we + what*; it changes
> no file itself.

## TL;DR

Plans drift into task lists because the prompt defines the Objective as "the
*what*" and makes Steps the only required structure the parser enforces. The
agent does what the prompt asks: it names the deliverable in the Objective
("Add a `publish-hub` skill...") and puts all the thinking into a numbered
script of file edits. The outcome, the thing a goal-oriented plan should lead
with, ends up in the optional `glance:` frontmatter line, if anywhere.

The most effective fix is to **move the anchor, not the structure**:

1. Redefine the Objective as an observable outcome with a "Done when" clause.
   This is the highest-leverage change. The plan text needs three edits and
   no renderer change. Reaching the `/goal` prompt takes one small renderer
   edit as well: that prompt says "optimize for the outcome" but is built from
   the plan title, so it never sees the Objective.
2. Make Acceptance Criteria prove the outcome. Collapse repo bookkeeping
   (version bump, CHANGELOG, README regeneration) into one ship-gate criterion.
3. Reframe Steps as milestones, each ending in an observable increment, and
   forbid presence checks (`grep` confirms X exists) as a step's `Verify:`
   unless the deliverable is the text itself.
4. Change the Align question so it traces steps to criteria and criteria to
   the outcome.

Keep the `Why:`/`Verify:` step grammar, lanes, phases, and `[x]` progress
markers exactly as they are. The renderer, `build`, and the lane dispatcher
all depend on them, and none of them are the cause.

## How plans are structured today

The prompt is `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md`
plus the guidelines it loads. The agent writes a Markdown spec that
`build-plan-html.mjs` renders. The spec's sections, in order
(`reference/SKELETON.md`):

| Section | Required | What the prompt says it is |
|---|---|---|
| `glance:` frontmatter | no | "why this matters and how we'll know it worked" |
| `## Objective` | yes | "one or two sentences summarising the goal — the *what*" (`guidelines/section-catalog.md`) |
| `## Context` | no | why the work is needed, risks |
| `## Decisions` | no | settled choices |
| `## Files` | no | paths and what happens in each |
| `## Steps` | yes | action + `Why:` + `Verify:`; "the parser rejects a step missing either" |
| `## Tests` | always authored | objective test first, then unit/integration/E2E |
| `## Acceptance Criteria` | yes | falsifiable statements, "describe the *result*" |
| `## Verification` | yes | end-to-end check of the objective |

The renderer then builds three prompts from the plan **title**, not the
Objective (`build-plan-html.mjs` lines 595, 610 and 612): implement ("Read and
implement all steps in the plan..."), goal ("`/goal <title>`... use it as
reference, but optimize for the outcome"), and an optional workflow prompt.
`SKILL.md` describes the goal prompt as `/goal <objective>`, which does not
match the code. `build` walks the steps in order and ticks `[x]` per step.

### What the corpus shows

Measured across the 78 specs in `docs/plans/` that carry an `## Objective`
section (commands in the appendix):

- **Objectives name a deliverable.** The leading verbs are *Add* (20), *Ship*
  (10), *Make* (8), *Replace* (4), and *Split* (3). Typical:
  "Add a `--all` sweep mode to the `finalize-plan` skill that...", "Ship
  `mcp-tools` 0.1.0 with one command-only skill...". These are ticket titles.
  They say what gets built, not what becomes true for a user once it is.
- **The outcome lives in the glance, when anywhere.** 54 specs carry a
  `glance:`. In `add-publish-hub-skill.md` the actual goal, "one link shows the
  plan and its prototype together, and republishing keeps that link stable",
  sits only in the glance. The Objective names the skill to add.
- **Criteria absorb bookkeeping.** 114 of 642 acceptance criteria (18%)
  mention the marketplace, the CHANGELOG, the README, a version, or a bump.
  Those are repo ship gates restated as "done". The principles already say
  "never restate a step as a criterion", but every plugin plan has a
  version-bump step and a matching criterion.
- **Step verifies check presence, not behaviour.** 95 of 481 `Verify:`
  clauses use grep/exists/contains/shows wording. For example,
  `add-goal-prompt-to-implementation-plan.md` step 1 verifies with "`grep`
  confirms the meta tag ... and the `copyGoal` function are present". That
  proves the text was written. It does not prove a user gets a working
  prompt.
- **Steps pre-write the implementation.** Step 4 of `add-publish-hub-skill.md`
  is one 15-line action that dictates the skill's `allowed-tools` list, its
  resolution order, its scratchpad path, and its failure branches. Once a plan
  is that detailed, the implementer has nothing left to judge. Implementing it
  becomes transcription.

## Where the drift comes from in the prompt

Each of these is a sentence the agent is following faithfully:

1. **The Objective is defined as the *what*.** `section-catalog.md`:
   "summarising the goal — the *what*". `writing-style.md`, "Objective vs.
   glance": "the objective is the one-line *what*; the glance explains *why it
   matters* and *how we'll know it worked*". `SKELETON.md` repeats it: "the
   one-line *what*". The prompt puts the outcome in the optional field and the
   deliverable in the required one.
2. **Its tone example is a feature name.** `writing-style.md`: "*Ship a
   dark-mode toggle that persists across all three themes*, not *Add dark
   mode*". The example improves the wording, but its subject is still the
   toggle, not the user.
3. **Steps are the only parser-enforced structure.** A plan with a vague
   Objective renders fine. A step without `Why:`/`Verify:` fails. The
   prompt's strictest rule therefore sits on the tasks.
4. **Step guidance asks for edit-level precision.** `planning-principles.md`:
   "one imperative sentence naming real files, functions, or commands. A step
   that touches 'various files' is two or more steps." Splitting by file is a
   task decomposition rule. It pushes plans toward one step per edit.
5. **Verify is defined as step-local and cheap.** "Step-local, cheap,
   immediate." `grep` is the cheapest check there is, so the agent reaches for
   it.
6. **Align checks the wrong direction.** `SKILL.md` Step 5: "confirm every
   step aligns with the objective". With a task-shaped Objective, every step
   trivially aligns. Nothing asks whether the Objective is an outcome or
   whether the criteria would catch a wrong one.
7. **The goal prompt never sees the outcome.** The `/goal` prompt is the
   outcome-driven path ("optimize for the outcome"), but the renderer fills it
   with the plan title, and `SKILL.md` documents it as `/goal <objective>`.
   Either way it gets a deliverable name, such as a title like "Add a `--all`
   sweep mode to finalize-plan", which is a task with a goal label on it.

## Recommendation

Four changes, in priority order. Change 1 alone fixes most of the drift.
Changes 2 to 4 stop the task framing from coming back in through the other
sections.

### Change 1: Objective = observable outcome + "Done when" (highest leverage)

**Files:** `guidelines/section-catalog.md` (the Objective entry, and the
`glance` sentence under the frontmatter keys),
`guidelines/writing-style.md` ("Tone" and "Objective vs. glance"),
`reference/SKELETON.md` (the `## Objective` placeholder and the `glance:`
comment).

Replace the catalog entry with:

```markdown
### `## Objective`

The outcome: what is true for a user, caller, or maintainer once this ships
that is not true today, followed by `Done when:` and the one observable check
that proves it. Two sentences, single paragraph, inline text only. The subject
is who benefits or what behaves differently, never the artifact being built.

Test it: if only one implementation could satisfy the sentence, it is a task,
not an objective. Rewrite it until a different reasonable implementation could
also meet it. The deliverable (skill name, flag, file) belongs in the title
and the glance.
```

In `writing-style.md`, swap the roles:

```markdown
**Objective vs. glance.** They must never restate each other: the objective is
the outcome and its done-when check; the glance names what we are building and
why now. If the objective's subject is the thing being built ("Add a
`publish-hub` skill..."), it is a ticket title. Move it to the glance and
rewrite the objective around who benefits.
```

In the catalog's frontmatter notes, replace "the objective is the *what*; the
glance is *why it matters* and *how we'll know it worked*" with the same split:

```markdown
`glance` must not restate the objective: the objective is the outcome and its
done-when check; the glance names what is being built and why now, written for
someone who wasn't in the planning session.
```

Replace the tone example with one whose subject is the user: *"Readers who
switch to dark mode keep it on every page and every visit. Done when: after
toggling once, every page in all three themes renders dark both on reload and
in a new browser session."*

Before/after, from `add-publish-hub-skill.md`:

- **Before:** "Add a `publish-hub` skill to plan-agent that bundles a plan and
  its related HTML files (prototype, extra companion pages) into a single
  self-contained hub artifact on claude.ai, published to a stable URL recorded
  as `hub-artifact-url:` in the spec frontmatter."
- **After:** "Anyone holding a plan's shared link can open its prototype and
  companion pages from that same link, and the link survives republishing.
  Done when: publishing a plan with a `prototype:` key and a companion page
  twice returns one URL whose page shows the plan, a working prototype, and
  the companion page."

The renderer parses this without change: the Objective is still one inline
paragraph. It does not, on its own, fix the `/goal` prompt, because that
prompt is built from the title (`build-plan-html.mjs` line 610). To carry the
outcome into `/goal`, also change that line to use the whole Objective, the
outcome sentence and its `Done when:` check together, falling back to the
title for older plans whose Objective has no `Done when:`. Passing only the
check would drop intent the check does not cover. Make the edit in both
renderer copies, `kit/plugins/plan-agent/scripts/build-plan-html.mjs` and
`scripts/build-plan-html.mjs`, which are byte-identical today and must stay
that way. Then correct `SKILL.md`'s `/goal <objective>` description to match.

### Change 2: Acceptance Criteria prove the outcome; bookkeeping becomes one gate

**Files:** `guidelines/planning-principles.md` ("Make 'done' falsifiable"),
`guidelines/section-catalog.md` (the Acceptance Criteria entry).

Add to "Make 'done' falsifiable":

```markdown
- Together, the criteria prove the objective: if all of them pass, the
  outcome holds. Each one checks a part of the outcome, so it fails when that
  part fails, even though it can pass while another part is still unmet. A
  criterion that checks no part of the outcome (a version string, a CHANGELOG
  line, a README row) is a ship gate, not an outcome criterion.
- Collapse ship gates into one final criterion, kept apart from the outcome
  criteria and worded for this repo as: "Ship gates pass: `bash
  scripts/verify.sh` exits 0, `check-plugin-versions.mjs` exits 0, and the
  plugin's CHANGELOG has an entry for the new version." The CHANGELOG clause
  stays because neither script checks it. The lead lane's steps still do the
  bookkeeping; the outcome criteria do not repeat it.
```

Expected effect: the 18% bookkeeping share drops to one line per plan, and
the remaining criteria read as a definition of the outcome.

### Change 3: Steps are milestones with behavioural verifies

**File:** `guidelines/planning-principles.md` ("Every step: what, why,
verify").

Replace the three bullets with:

```markdown
- **Action:** one imperative sentence stating the increment this step
  delivers, naming the files or commands it centres on. Split a step when it
  delivers two independently checkable increments, not when it touches two
  files. Do not dictate implementation detail the implementer can decide
  (exact tool lists, variable names, line-level edits). Record a load-bearing
  choice in `## Decisions` instead.
- **Why:** which acceptance criterion this step moves, by its wording, plus
  the reason a newcomer needs. A step that moves no criterion is speculative.
  Cut it or add the criterion it serves.
- **Verify:** the behaviour that proves the increment: a command and its
  expected result, a rendered output, a test that fails before and passes
  after. "`grep` confirms X is present" is not a verify unless the deliverable
  is that text (a rule file, a doc).
```

This keeps the parser grammar (`Why:`/`Verify:` on every step) and lane
semantics untouched. It changes what goes inside them.

### Change 4: Align traces steps to criteria to outcome

**File:** `SKILL.md`, Step 5 "Align".

Replace the first two sentences with:

```markdown
5. **Align**: After steps are drafted, use `AskUserQuestion` (batched) to
   confirm three things: the Objective states an outcome a different
   implementation could also meet; the outcome criteria together prove that
   outcome, with the ship gate kept separate; and each step names the
   criterion it moves.
   List any step that moves no criterion as a candidate to cut.
```

Leave the lane-split question unchanged. Optionally add the same three-way
trace as a lens in `review-plan`'s completeness reviewer. That is a follow-up,
not part of this change.

## What not to change, and why

- **Do not remove or rename `## Steps`.** `build-plan-html.mjs` requires it,
  `build` walks it, lanes and phases group it, and `[x]` progress reads from
  it. Steps are the execution schedule, and schedules are fine. The defect is
  that they are the only place the plan thinks.
- **Do not add a separate `## Goal` section.** It would sit beside an
  Objective that keeps describing the deliverable, and the two would drift.
  Redefine the section that already exists. The renderer builds the prompts
  from the title today, so the Objective reaches `/goal` only through the
  renderer change described under Change 1.
- **Do not add metrics/OKR fields.** Most plans in this repo change plugin
  prompts and scripts. A "Done when" check is the right size. A numeric
  target would be invented on most plans.
- **Do not change `build` yet.** Its acceptance-criteria and end-to-end gates
  already judge the outcome. Once Change 2 makes criteria outcome-shaped,
  those gates enforce goals with no edit. Revisit only if implementers still
  treat a ticked step list as done.

## Risks

- **Vaguer objectives.** "Users are happier" also has no deliverable in it.
  Mitigation: the mandatory `Done when:` clause has to name an observable
  check. If none can be written, the objective is not ready. That is the same
  bar the principles already set for criteria.
- **Longer objectives.** Asking for an outcome plus a `Done when:` check
  invites longer Objectives. If the `/goal` prompt is switched to the Done-when
  text, that clause becomes prompt text too. Keep the Objective to two
  sentences, which is the current limit.
- **Old plans read differently.** Nothing re-renders them into the new shape,
  and nothing needs to. The change applies to newly authored specs.
  Conversion mode carries existing objectives over as-is, per its
  never-invent-scope rule.
- **No tests pin the current wording.** A search of `tests/` and `kit/` for
  "one-line *what*", "Objective vs. glance", and "aligns with the objective"
  hits only the three prompt files above, so the edit breaks no assertion. It
  also means no assertion guards the new wording. Consider one small test
  asserting the catalog's Objective entry contains `Done when`.

## How to tell it worked

After roughly ten new plans, re-run the appendix commands on the new specs
only:

- Objective leading verbs move away from *Add/Ship/Make* toward subjects that
  are people or behaviours, and every new Objective contains `Done when:`.
- The bookkeeping share of criteria falls from 18% toward one line per plan.
- The presence-check share of `Verify:` clauses falls from 95/481 (20%).

## Appendix: commands behind the numbers

Run from the repo root on 2026-12-07. Scratch files lived in the session
scratchpad; substitute any temp path.

```bash
# Objective leading verbs (78 specs with an ## Objective section)
for f in docs/plans/*.md; do awk '/^## Objective/{a=1;next}/^## /{a=0}a&&NF{print FILENAME": "$0; exit}' "$f"; done > obj.txt
sed -E 's/^[^:]+: //' obj.txt | awk '{print $1}' | sort | uniq -c | sort -rn | head

# Specs carrying a glance (54)
grep -c 'glance:' docs/plans/*.md | awk -F: '$2>0' | wc -l

# Acceptance criteria: total (642) and bookkeeping (114)
awk '/^## Acceptance Criteria/{a=1;next}/^## /{a=0}a&&/^- /' docs/plans/*.md > crit.txt
wc -l < crit.txt
grep -ciE 'marketplace|changelog|readme|version|bump' crit.txt

# Verify clauses: total (481) and presence-style (95)
grep -ho 'Verify: [^.]*' docs/plans/*.md | wc -l
grep -ho 'Verify: [^.]*' docs/plans/*.md | grep -ciE 'grep|exists|contains|shows'
```

The keyword counts are approximate: "shows" also matches some behavioural
verifies, and "version" also matches some criteria that are not bookkeeping.
Treat them as trend markers for the before/after comparison, not exact
classifications.
