# Section Catalog

The menu of plan-spec sections: what each is for, when it earns its place,
and the exact markdown syntax `scripts/build-plan-html.mjs` parses. Section
headings are matched literally — use them exactly as written here.

The spec is a markdown file starting with an optional YAML frontmatter block,
then `# Plan: <title>`, then `## <Section>` blocks.

## Required core (machines depend on these — never omit)

### `# Plan: <title>`

The one-line name of the work. Becomes the page `<title>`, the header, and
the text inside the derived implement/goal/workflow prompts. Write it as a
rallying statement, not a ticket summary.

### `## Objective`

The outcome: what is true for a user, caller, or maintainer once this ships
that is not true today, followed by `Done when:` and the one observable check
that proves it. Two sentences, single paragraph, inline text only, 45 words
or fewer in all. The subject is who benefits or what behaves differently, never
the artifact being built. Name that actor specifically (the plan reader, the
implementing agent, a maintainer running the merge gate, a gallery visitor),
never "anyone", "users", or "people". Detail that does not fit belongs in
Context or the acceptance criteria.

Test it: if only one implementation could satisfy the sentence, it is a task,
not an objective. Rewrite it until a different reasonable implementation could
also meet it. The deliverable (skill name, flag, file) belongs in the title
and the glance.

The `Done when:` check names an observable behaviour: what a user sees, a
command's result, a page's state. It never names a file, test, or function
this plan creates, because the renderer turns the clause into the `/goal`
condition, and a condition that names the plan's own test can only be met by
that implementation. The clause is read without the sentence before it, so it
names the command, page, or caller in full ("the version guard's JSON
output", not "its output"). Write the label with its colon; without one it is
recognised only at the start of a sentence.

### `## Steps`

Numbered list; every item carries the action, a `Why:` marker, and a
`Verify:` marker, in that order:

```markdown
## Steps

1. Wire up the ThemeContext provider in src/App.tsx Why: moves "toggling
   once and reloading renders dark"; every component below the root reads
   the theme from here Verify: toggling in the running app flips the root
   `data-theme` and the choice survives a reload.
2. <action> Why: <reason> Verify: <how to confirm>.
```

Items may wrap across lines (continuations are folded), but each item is one
logical line — no sub-bullets, no blank lines inside an item. The `Why:` and
`Verify:` markers are mandatory on every step; the parser rejects a step
missing either.

**Completion state:** an optional `[x]` marker right after the number
(`1. [x] Wire up the provider… Why: … Verify: …`) renders the step as a
completed card with a `done` chip. Author new steps without the marker;
tools insert it as implementation progresses.

#### `### Phase: <name>` *(optional, inside Steps)*

Groups a run of steps under a checkpoint. Each heading renders an `<h3>`
inside a `data-phase` wrapper around that run's step cards, and
`/plan-agent:build` stops at each boundary to offer compaction — the
mechanism for implementing a long plan across several context windows:

```markdown
## Steps

### Phase: Parse

1. Teach the splitter about headings. Why: … Verify: …
2. Re-emit them from the digest. Why: … Verify: …

### Phase: Render

3. Group the step cards. Why: … Verify: …
```

The numbering stays **flat and global** — phases group it, they never
restart it. That is what keeps `[x]` markers valid when phases are added to
an already in-progress plan, and it is why `build` resumes at the first
unmarked step rather than at a phase start. A heading with no steps under it
is a spec error: it has nothing to anchor to and would vanish on the next
round trip.

Do not author a phase heading between two steps in a plan rendered by
plan-agent < 8.6.0 — older parsers fold it into the preceding step's
`Verify:` text with no error raised.

#### `### Lane: <name> (owns: …; after: …)` *(optional, inside Steps)*

Groups a run of steps one worktree-isolated worker can own end to end.
`/plan-agent:build` runs one worker per lane and merges the lane branches
back onto the plan branch in `after:` order; a spec with no lane heading is
one implicit lane and runs sequentially, exactly as before. The parser's
literal grammar:

```text
### Lane: <name>[ (owns: <path-or-glob>{, <path-or-glob>}[; after: <lane>{, <lane>}])]
```

`<name>` is kebab-case. Both clauses are optional to the parser; the reserved
lane `lead` may omit `owns:` and is the only lane that may — it holds the
shared files (`CHANGELOG.md`, `README.md`, `marketplace.json`, generated
indexes), lists every lane in `after:`, and runs last in the main session,
never as a worker. Two worker lanes plus `lead`:

```markdown
## Steps

### Lane: renderer (owns: scripts/lib/plan-spec.mjs, scripts/build-plan-html.mjs, tests/plan-lanes.test.mjs)

1. Parse the headings. Why: … Verify: `node tests/plan-lanes.test.mjs` exits 0.
2. Add the check rules. Why: … Verify: …

### Lane: build-skill (owns: skills/build/**, commands/fix.md, commands/refactor.md; after: renderer)

3. Rewrite Step 2 as the dispatcher. Why: … Verify: …

### Lane: lead (after: renderer, build-skill)

4. Bump marketplace.json and write the CHANGELOG entry. Why: … Verify: …
```

Numbering stays **flat and global**, as with phases. `### Phase:` remains
valid at top level or inside a lane — inside, it is a checkpoint for that
lane's worker, and a lane heading also closes any open phase. Globs go
through Node's `path.matchesGlob` (`**` spans directories).

The renderer enforces the split on every render and `--check`, naming the
lane in each message: a lane other than `lead` with no `owns:`; a step
outside every lane; an `after:` naming an unknown lane or `lead` (lead runs
last); a dependency cycle; a `## Files` path owned by two lanes; and two
lanes whose patterns **nest** — the wildcard-free prefix of one matches the
other's glob, so `scripts/**` beside `scripts/lib/**` fails with both lanes
named even when no listed file sits in the overlap. An `owns:` entry that
matches no `## Files` path warns without failing; lanes may own paths the
implementation creates. The renderer's `--lanes` mode (the skill's render
command with `--lanes` in place of `-o <out>.html`) prints every
lane with its owns, after, and steps as JSON — the table `build` dispatches
from.

Lanes also change what `workflow:` means. With no lane heading the
four-files-across-two-directories heuristic decides the workflow prompt as
it always has. With lanes, the declared shape decides:

| `workflow:` | fewer than 2 lanes | 2 or more lanes |
|---|---|---|
| `auto` (default) | sequential, no prompt | `build` dispatches; the prompt row renders |
| `never` | sequential | sequential — lanes still document ownership |
| `always` | sequential plus the prompt | dispatch plus the prompt (Workflow-engine escalation) |

### `## Acceptance Criteria`

One bullet per criterion; each a single-line falsifiable statement that
would fail if the objective's outcome did not hold; repo bookkeeping collapses
into one ship-gate criterion (see `planning-principles.md`).
Rendered as interactive checkboxes under the "Definition of done" heading.
Use checkbox bullets to carry completion state: `- [ ] <criterion>` renders
unchecked, `- [x] <criterion>` renders checked and advances the progress
bar (plain `- ` bullets also parse, as unchecked). The spec is the source
of truth for this state — status flips are made here and re-rendered, never
as `checked` attribute edits in the HTML.

### `## Verification`

Prose (one or more paragraphs) describing the end-to-end confirmation that
the whole change achieved the objective. Rendered under "Final check".

Must name at least one check someone else could re-run: a command with its
expected result, or a specific observable end state (file contents, rendered
output, HTTP response). "Confirm it works" is not a verification.

## Optional sections (include when they earn their place)

### `## Context`

Background and motivation — why this work is needed, what prompted it, known
risks with mitigations. Earns its place when the reader needs history to
judge the plan: a bug's discovery story, a constraint that shaped the
approach, an issue link. A self-evident chore (dependency bump, rename) can
omit it. Paragraphs separated by blank lines. When the plan was seeded from
an issue, cite the issue URL here.

Write it so a reader with no prior context — including a future session after
this one's context is cleared — needs no follow-up question to judge the
plan. Resumption-specific choices (what was decided and why) belong in
`## Decisions`, not here — Context carries the *why now*, Decisions carries
the *settled how*.

### `## Decisions`

The settled-choices ledger. One bullet per decision, each naming the choice
**and its reason** — a resumed session reads this instead of re-deriving, so
a bullet that states only the outcome invites the next context window to
re-litigate it:

```markdown
## Decisions

- Phase boundaries are `### Phase:` headings, not a frontmatter range list — headings survive step insertion.
- `build` stops at a boundary by default and takes `--continue` to push through.
```

Renders as a card after Context, with its own sidebar nav entry. Earns its
place on any plan long enough to be phased, and on any plan where a reviewer
would otherwise ask "why this way?" twice. Distinct from
`## Completion Report`, which records **gaps**, not choices — do not merge
them. `/plan-agent:build` appends to this section at each phase boundary.

### `## Files`

One bullet per file the plan touches:

```markdown
## Files

- src/App.tsx (modified) — mount the ThemeContext provider
- src/theme/context.ts (new) — theme state and persistence
```

Format: `- <path> (<badge>) — <short note>` where badge is one of `new`,
`modified`, `deleted`, `generated` and the separator before the note is an
em dash. The renderer groups these into the styled file-tree and uses the
count to derive effort and the workflow heuristic. Include whenever the plan
names files (almost always); omit only for purely conceptual plans.

### `## Tests`

Real application tests that ship with the change — distinct from per-step
verifies and the Verification section, which are prose assertions. Format: a
bare tier line, then one bullet per test; the **first bullet is always the
objective-verification test** (rendered as the highlighted hero card). Its
**Asserts** restates the Objective's `Done when:` check; if it cannot, the
check is not observable, so rewrite the Objective:

```markdown
## Tests

Tier 1 — This plan changes application code
- Objective: dark-mode toggle persists across themes. File: __tests__/theme.test.tsx; Type: smoke; Asserts: toggling persists through reload; Run: npx vitest run __tests__/theme.test.tsx
- Unit: theme reducer transitions. File: __tests__/reducer.test.ts; Targets: themeReducer; Key cases: toggle, system-default, invalid value
```

Tier rules: **Tier 1** when any step creates, modifies, or deletes
application source files — include the objective test plus whichever of
unit/integration/E2E apply (never empty stubs). **Tier 2** when steps only
touch docs, plans, or non-runtime metadata — the objective test alone, whose
**Run** is a plain shell command that exits non-zero when the objective is
not met — there is no test runner, but there is still a command. A presence
check (`grep -q '<expected text>' <file>`, `test -f <path>`) is acceptable
only when that text or file is the deliverable. Every objective test
carries a **Run** command, both tiers; a plan with no runnable completion
check is not finished being planned. Keep
the tier line's `Tier 1 — ` / `Tier 2 — ` prefix; tooling matches on it.
Judge the tier by what the steps actually do, not the `type:` frontmatter.

### `## Next Steps` *(optional)*

Follow-up work that builds on the plan but is not required to finish it.
`## Out of Scope` is accepted as the same section, and the match is
case-insensitive — but any other heading is discarded silently, so use one of
these two.
Renders as collapsible cards, each with a Copy-prompt button — the same
markup legacy hand-written plans carried. Each top-level `- ` bullet is one
card: the bullet's first line is the summary, an indented fenced code block
is the self-contained paste-ready prompt, and any other indented lines are
description prose. Bullet-less content (or lines before the first bullet)
renders as plain paragraphs. Label blue-sky items as wish list. Prompts must
be self-contained — name the repo, files, version bump, and CHANGELOG so the
follow-up can run in a fresh session. Each prompt ends with its own
verification instruction: the command to run or state to confirm before
reporting done. These prompts run in a fresh session with no plan behind
them, so the check has to travel inside the prompt.

When a prompt contains its own fenced block, the outer fence must be longer
than any fence inside it — ` ````text ` around a prompt quoting ` ```yaml `.
Same-length fences make the prompt end at the inner fence, which is how
Markdown works everywhere, not a quirk of this parser.

```markdown
## Next Steps

- Add a background dispatcher for the panel
  Mirrors the review-plan-bg command pattern.
  ```text
  In the agentics repo, add kit/plugins/plan-agent/commands/panel-bg.md
  mirroring review-plan-bg.md. Bump the plan-agent minor version in
  .claude-plugin/marketplace.json and add a CHANGELOG entry.
  ```
```

### `## Previews` *(optional)*

Live, interactive previews of the UI the plan changes, each rendered on the
plan page as an isolated iframe (an opaque-origin `data:` URL)
and treated by `/plan-agent:build` as the structure target for the steps it
tags. Earns its place when the plan carries UI signals — the
`ui_signals_present` rule in `skills/review-plan/SKILL.md` Step 3b — with one
preview per distinct component or surface that changes. Omit it on plans with
nothing visible, and under `--quick`.

The item syntax mirrors Next Steps: each top-level `- ` bullet is one preview;
the bullet line is the label, with an optional trailing `(step N)` or
`(steps N, M)` tag that puts a `preview` chip on each tagged step; indented
lines are the description; the first fenced block is the preview document,
opened as ` ```html `. The outer-fence rule above applies here too.

````markdown
## Previews

- Save button states (steps 2, 3)
  Tokens copied from src/styles/tokens.css; contrast measured, lowest 5.74:1.
  ```html
  <!doctype html>
  <html lang="en">
  …
  </html>
  ```
````

The render fails, naming the item, on a missing html block, a second fenced
block, a block with no `<html` tag at the top, an empty label, an unreadable step tag such as
`(steps 2-4)`, or a tag beyond the step count. Like Next Steps,
the section travels beside the core sections rather than as one of them (the
parser returns `previews` next to `nextSteps`), so it survives a re-render and
a recovery from HTML unchanged. The authoring contract — full document, theme
guards, states side by side, measured contrast, under about 4 KB — and a
worked example live in `ui-previews.md`; read it before writing one.

### `## Completion Report`

Lifecycle section — never authored at planning time. Written by
`finalize-plan` or the implementation gates when a plan is closed out with
gaps: one bullet per finding, an em dash separating the item from the
reason:

```markdown
## Completion Report

- Tests pass — npm test exited with code 1
- Implementation evidence gap — 3/5 tokens found; missing: AuthProvider
```

Renders as the report list inside the completion checklist. When the
section is absent the block shows the default "No items to report — all
requirements met." sentence; remove the section once every gap is resolved.
Place it after `## Acceptance Criteria`.

## Frontmatter keys (all optional — the renderer derives sane defaults)

```yaml
---
status: todo            # todo | in-progress | completed (default todo)
type: feature           # feature | fix | refactor | docs | chore
created: 2026-07-12     # YYYY-MM-DD; preserved across re-renders when set
repo: my-repo           # default: origin remote basename, else cwd basename
effort: high            # low | medium | high; omit to auto-derive from step/file counts
glance: <one line>      # 2–3 plain-language sentences, on ONE line — the At-a-glance block
workflow: auto          # auto (file heuristic; with lanes: dispatch at 2+) | always | never; omit for auto
---
```

Every value is a single `key: value` line — the frontmatter parser does not
support multi-line values. The enumerated keys above (`status`, `type`,
`effort`, `workflow`) accept only the listed values: an unrecognized one
fails the render naming the key and the valid set, rather than silently
falling back — `status: complete` used to render as `todo` and
`workflow: yes` used to mean "no workflow". `workflow: true`/`false` stay
accepted as the pre-7.0 spelling of `always`/`never`. `issue` is the tracking
ticket's full URL — the renderer emits it as the `plan-issue` meta tag and a
header link, so a completed plan still points at the ticket to close. It must
be `http(s)`; any other scheme is dropped with a warning rather than rendered,
since escaping leaves a `javascript:` value clickable. Any tracker may be
linked, but only `github.com` and GitLab URLs can be *closed* on completion —
those are the two the `gh`/`glab` CLIs can drive; a Jira or Linear link
renders and is then left alone. `glance` must not restate the objective: the
objective is the *what*; the glance is *why it matters* and *how we'll know
it worked*, written for someone who wasn't in the planning session. Unknown
keys (e.g. `priority`) are preserved in the spec but not rendered today.

## Markdown-only sections (kept in the spec, skipped by the renderer)

`## Unresolved Questions` and `## Resources` may be authored in the spec for
readers of the markdown — open questions, and the Resources
links/screenshots consulted while planning (the Resources Capture habit from
Explore/Clarify: record what you actually used, with descriptive titles, so
a reader can verify the implementation against the same references). The
renderer currently skips headings outside the catalog, so this content does
not appear in the HTML; it still travels with the plan in git and will
render once generic-section support lands. (`## Next Steps` used to be in
this group; it renders since plan-agent 2.21.0 — see its catalog entry.)
