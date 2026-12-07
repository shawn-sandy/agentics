# Planning Principles

Principles, not markup. The renderer owns how a plan looks; these rules govern
what a good plan *says*. Apply them to every plan regardless of size.

## Make "done" falsifiable

- Every acceptance criterion is a short statement that is verifiably true or
  false — "`npm test` exits 0 with the new suite included", never "tests are
  improved".
- If you cannot name the command, file state, or observable behaviour that
  proves a criterion, the criterion is not ready — sharpen it or cut it.
- Criteria describe the *result* from the requester's perspective; steps
  describe the work. Never restate a step as a criterion.
- Criteria state results, not the route. Name a flag, function, file, or field
  in a criterion only when the requester asked for that name or another system
  depends on it; otherwise say what a caller observes. The generated `/goal`
  prompt tells the implementer the plan is one approach, then requires every
  criterion to pass, so a criterion only one implementation can pass cancels
  that latitude. Record the chosen route in `## Decisions`.
- Each criterion is a consequence of the objective: if it failed, the outcome
  would not hold. A criterion that would still pass with the objective unmet
  (a version string, a CHANGELOG line, a README row) is a ship gate, not a
  criterion.
- Collapse ship gates into one final criterion: "Ship gates pass: the repo's
  merge gate and version checks exit 0", naming the exact commands from the
  project's own CLAUDE.md or CI config. The lead lane's steps still do the
  bookkeeping; the criteria list does not repeat it.

## Every step: what, why, verify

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

## A lane is a deliverable

- A `### Lane:` groups steps one worker owns end to end, so **its last
  step's `Verify:` proves the lane on its own** — a command or file state
  that holds on the lane branch before anything else merges. "Passes once
  the other lane lands" is an `after:` edge to declare, not a lane to
  dispatch.
- A lane that cannot be verified without editing a path it does not own is
  mis-split: either it owns that path, or the two lanes are one.
- The `lead` lane is the exception that proves the rule — it owns the
  shared files, runs last in the main session, and its verify is the plan's
  merge gate.

## Verification is end-to-end, not just per-step

Per-step verifies prove each move; the Verification section proves the
*objective*. Walk the whole change as a user or caller would — run the app,
call the API, open the page. A plan where every step verified but the
objective was never exercised end-to-end is unfinished.

## Surface risks and open questions — never bury them

- A known risk belongs in Context (with its mitigation) or in a step's why —
  not silently absorbed.
- A question only the user can answer is an open question; ask it during
  Clarify or the interview rather than planning around a guess.
- Never present an assumption as a fact. Say "assumes X; confirm before step
  3" and make the confirmation part of the plan.

## Scope is explicit

Three buckets, never mixed:

1. **Requested work** — what the user asked for. This is the steps.
2. **Follow-ups** — worthwhile but not asked for. These go in a Next steps
   list in the spec, never in the steps.
3. **Wish list** — speculative, blue-sky. Label them as such or omit them.

Plan only what was requested. A plan that quietly grows extra steps is a
scope defect, not thoroughness.

## Right depth beats full coverage

A two-line dependency bump does not need a Context essay, a file-tree, or
three test tiers. An architecture change does. Read `right-sizing.md` and
match the plan's depth to the work — the required core (objective, steps,
acceptance criteria, verification) is always present; everything else earns
its place.
