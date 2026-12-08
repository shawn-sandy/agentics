# Let create-issue ingest plans and offer issue creation at plan completion

> Add a `plan` source to `git-agent:create-issue` and extend `implementation-plan` Step 8 with a "create a tracking issue" question, closing the loop between plans and tickets.

<!-- generated:start -->

**Status:** Shipped 2026-07-13 **Plan:** [add-plan-source-to-create-issue](plans/add-plan-source-to-create-issue.md)
**Type:** feature

## What shipped

- Added the `plan` source to `git-agent:create-issue`: keyword parsing (`.md`/`.html` token implies the source), resolution under the plans directory, and the full section mapping (plan title → issue title, Objective → Summary, Steps → `- [ ]` checklist, Acceptance Criteria carried over).
- Created `references/plan-issue.md` with the Objective / Plan / Steps / Acceptance Criteria / Additional Context body skeleton and `type:` → label mapping.
- Extended `implementation-plan` Step 8 with a batched second `AskUserQuestion` — "Create a tracking issue?" — that invokes `git-agent:create-issue plan <spec path>` on yes, records the returned URL as the spec's `issue:` frontmatter key, and re-renders; degrades gracefully when git-agent is not installed.
- Bumped git-agent to 3.12.0 and plan-agent to 2.22.0 in marketplace.json with matching CHANGELOG entries and README/CLAUDE.md updates.
- Added `tests/plugins/test-create-issue-plan-source.sh`.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/create-issue/SKILL.md` | Skill definition — `plan` source, per-source mapping, template routing | Modified |
| `kit/plugins/git-agent/skills/create-issue/references/plan-issue.md` | Plan-to-issue body skeleton | Created |
| `tests/plugins/test-create-issue-plan-source.sh` | Objective-verification smoke test | Created |
| `kit/plugins/git-agent/README.md` | Plugin documentation | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Step 8 tracking-issue question | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |
| `CLAUDE.md` | Root project instructions | Modified |

## How it works

`implementation-plan` already ingested issues (Step 0.5 maps an issue URL or `#n` into a plan and records it as an `issue:` frontmatter key), but the reverse path did not exist. This change wires the two skills together so the same `issue:` frontmatter key carries the link in both directions.

`create-issue` previously supported four sources (bug, feature, selection, session). The plan source adds a fifth. When the input token has a `.md` or `.html` suffix the source is inferred automatically; it can also be stated explicitly as `plan <path>`. Phase 3 of the skill resolves the path under the plans directory, then Phase 5 routes it to `references/plan-issue.md` for body assembly: plan title becomes issue title, Objective maps to the Summary section, each Step becomes a `- [ ]` checklist item, and Acceptance Criteria are carried over verbatim. The `type:` frontmatter key provides a label hint.

`implementation-plan` Step 8 carries the AskUserQuestion four-option maximum, so the issue choice rides as a second batched question. On yes, it calls `Skill(skill: "git-agent:create-issue", args: "plan <spec path>")`, records the returned issue URL as `issue:` in the spec frontmatter, and re-renders. If git-agent is not installed, the skill notes it and continues — a cross-plugin dependency can never block the plan flow.

## How to use it

```text
# Create an issue from a plan spec
/git-agent:create-issue plan docs/plans/add-health-check.md

# Or let implementation-plan offer it at the end of a plan run
/plan-agent:implementation-plan  # → Step 8 asks "Create a tracking issue?"
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-plan-source-to-create-issue](plans/add-plan-source-to-create-issue.md)
