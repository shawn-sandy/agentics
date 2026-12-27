# Let create-issue ingest plans and offer issue creation at plan completion

> Add a `plan` source to the git-agent `create-issue` skill, and a tracking-issue question to the plan-agent `implementation-plan` Step 8 menu.

<!-- generated:start -->

**Status:** Shipped 2026-07-13 **Plan:** [add-plan-source-to-create-issue.md](plans/add-plan-source-to-create-issue.md)
**Type:** feature

## What shipped

- A `plan` source for `git-agent:create-issue`: the keyword `plan` (or any `.md`/`.html` token, which implies it) turns a plan spec into an issue. The mapping is explicit so drafts are deterministic — plan title to issue title, Objective to Summary, Steps to a `- [ ]` checklist, Acceptance Criteria carried over, and `type:` as a label hint. For rendered HTML, the sibling `.md` spec is preferred as the real source.
- `references/plan-issue.md`, a body skeleton (Objective / Plan / Steps / Acceptance Criteria / Additional Context) for the plan shape, which fit none of the existing four templates.
- A batched "Create a tracking issue for this plan?" question in `implementation-plan` Step 8 (the menu was already at the four-option maximum, so it rides as a second question). On yes it invokes `git-agent:create-issue` with `plan <spec path>` and records the returned URL as the `issue:` frontmatter key; a missing git-agent plugin degrades to a one-line notice and never blocks the plan flow.
- A smoke test, README and CHANGELOG entries for both plugins, and version bumps (git-agent 3.12.0, plan-agent 2.22.0 at the time).

> See [git-agent CHANGELOG v3.12.0](../kit/plugins/git-agent/CHANGELOG.md) (heading "v3.12.0 — 2026-07-13 — create-issue accepts plan files as a source") and [plan-agent CHANGELOG 2.22.0](../kit/plugins/plan-agent/CHANGELOG.md) (heading "2.22.0 — Optional tracking-issue creation at the end of every plan") for the authoritative feature lists.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/create-issue/SKILL.md` | Skill instructions (`plan` source, mapping, routing) | Modified |
| `kit/plugins/git-agent/skills/create-issue/references/plan-issue.md` | Plan-to-issue body template | Created |
| `tests/plugins/test-create-issue-plan-source.sh` | Objective-verification smoke test | Created |
| `kit/plugins/git-agent/README.md` | Plugin docs | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Release notes (v3.12.0) | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Skill instructions (Step 8 tracking-issue question and handler) | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (2.22.0) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entries (versions have since moved on) | Modified |
| `CLAUDE.md` | Plugin table rows | Modified |

## How it works

In `kit/plugins/git-agent/skills/create-issue/SKILL.md`, the `argument-hint` is `[bug|feature|selection|session|plan] [title, description, or plan path]`. Source detection treats an explicit `plan` keyword, or a token ending in `.md` or `.html`, as the plan source. The `plan` per-source block resolves the path under the plans directory and applies the section mapping. Phase 5 routes the plan source to `references/plan-issue.md`, and the confirmation gate still guards every path.

`references/plan-issue.md` supplies the body skeleton, the title rule (plan title, no prefix), and the label mapping.

On the plan-agent side, `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` Step 8 offers a `Yes — create an issue` option and, when chosen, calls `Skill(skill: "git-agent:create-issue", args: "plan <spec path>")`, writes the returned issue URL to the spec's `issue:` frontmatter, and re-renders. This reuses the same `issue:` key that Step 0.5's issue ingestion already writes, so the link works in both directions.

I did not verify the not-installed fallback wording or the smoke test's pass/fail state by running them; the plan records all criteria as checked.

## How to use it

Activation (from the `description` field): "Drafts and opens a GitHub or GitLab issue from any context source. Detects host from git remote and confirms before creating. Use when the user asks to file, open, or create an issue or ticket."

`argument-hint`: `[bug|feature|selection|session|plan] [title, description, or plan path]`

```text
/git-agent:create-issue plan docs/plans/my-plan.md
/git-agent:create-issue docs/plans/my-plan.md      # .md token implies the plan source
```

From `/plan-agent:implementation-plan`, answer yes to the "Create a tracking issue" question in Step 8.

## Commit history

The plan's window (2026-07-13 to today, since there is no `modified` date) returned 2 commits; the repository's history begins on 2026-08-30, so neither is the original implementing commit.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-plan-source-to-create-issue.md](plans/add-plan-source-to-create-issue.md)
- Related docs: none found
- Changelog: [git-agent CHANGELOG v3.12.0](../kit/plugins/git-agent/CHANGELOG.md), [plan-agent CHANGELOG 2.22.0](../kit/plugins/plan-agent/CHANGELOG.md)
