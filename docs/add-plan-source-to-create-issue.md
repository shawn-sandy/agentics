# Let create-issue ingest plans and offer issue creation at plan completion

> Plans and issues now link both ways: `create-issue` accepts a plan file as a source, and `implementation-plan` Step 8 can offer to open a tracking issue.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-plan-source-to-create-issue.md](plans/add-plan-source-to-create-issue.md) **Type:** feature

## What shipped

- Added a `plan` source to `git-agent:create-issue` (keyword plus `.md`/`.html` path implication, per-source mapping).
- Added `references/plan-issue.md`, the plan-to-issue body skeleton.
- Extended `implementation-plan` Step 8 with a batched "Create a tracking issue?" question that invokes `create-issue` and records the URL as the spec's `issue:` key.
- Added `tests/plugins/test-create-issue-plan-source.sh`.
- Bumped git-agent to 3.12.0 and plan-agent to 2.22.0 with CHANGELOG, README and CLAUDE.md updates.

> See [CHANGELOG git-agent v3.12.0](../kit/plugins/git-agent/CHANGELOG.md#v3120--2026-07-13--create-issue-accepts-plan-files-as-a-source) and [CHANGELOG plan-agent v2.22.0](../kit/plugins/plan-agent/CHANGELOG.md#2220--optional-tracking-issue-creation-at-the-end-of-every-plan-2026-07-13) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/create-issue/SKILL.md` | plan` source keyword + path implication, per-source mapping, template routing | Modified |
| `kit/plugins/git-agent/skills/create-issue/references/plan-issue.md` | plan-to-issue body skeleton | Created |
| `tests/plugins/test-create-issue-plan-source.sh` | objective-verification smoke test | Created |
| `kit/plugins/git-agent/README.md` | plan source documented with example | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v3.12.0 entry | Modified |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Step 8 batched tracking-issue question + handler | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 2.22.0 entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent 3.11.1 → 3.12.0, plan-agent 2.21.0 → 2.22.0 | Modified |
| `CLAUDE.md` | plugin table rows for both plugins | Modified |

## How it works

`kit/plugins/git-agent/skills/create-issue/SKILL.md` maps a plan's title to the issue title, Objective to Summary, Steps to a `- [ ]` checklist, carries Acceptance Criteria, derives a label hint from `type:`, and cites the plan path. Its template routing uses the new `references/plan-issue.md` since none of the other four source templates fit a plan's shape.

On the plan-agent side, `implementation-plan/SKILL.md` Step 8 batches a second `AskUserQuestion`; on yes it invokes `git-agent:create-issue` with the plan source, writes the returned URL into frontmatter and re-renders, and continues with a note if git-agent is absent.

The smoke test `tests/plugins/test-create-issue-plan-source.sh` is the objective-verification check. The `create-issue` argument hint today is `[bug|feature|selection|session|plan] [title, description, or plan path]`.

## How to use it

```
/git-agent:create-issue plan docs/plans/my-plan.md
/git-agent:create-issue docs/plans/my-plan.md      # a .md/.html token implies the plan source
```
Frontmatter description: "Drafts and opens a GitHub or GitLab issue from any context source. Detects host from git remote and confirms before creating. Use when the user asks to file, open, or create an issue or ticket." 

## Commit history

Commits touching the plan file and the shipped source paths (shared files such as `marketplace.json`, READMEs and CHANGELOGs excluded because every release touches them).

| SHA | Date | Subject |
| --- | ---- | ------- |
| `4ea52b9` | 2026-12-07 | feat(plan-agent): plans lead with an outcome and a Done-when check (9.23.0) (#676) |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `8a8a392` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `1c31569` | 2026-10-14 | fix: stop goal loops on blocked checks (plan-agent 9.19.2) (#652) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `417a957` | 2026-09-26 | feat(plan-agent): offer prototype and design canvas together in Step 8 (9.19.0) (#640) |
| `19a9ae8` | 2026-09-20 | fix(plan-agent): lead the goal prompt with `/goal` (9.18.1) (#637) |
| `77aa33e` | 2026-09-12 | fix(plan-agent): lead the goal prompt with "Goal:" (9.17.2) (#631) |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `43a7fd9` | 2026-09-01 | feat(plan-agent): take review-plan off the experimental Agent Teams flag (#614) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [add-plan-source-to-create-issue.md](plans/add-plan-source-to-create-issue.md)
- Related docs: None found.
- Changelog: [CHANGELOG git-agent v3.12.0](../kit/plugins/git-agent/CHANGELOG.md#v3120--2026-07-13--create-issue-accepts-plan-files-as-a-source), [CHANGELOG plan-agent v2.22.0](../kit/plugins/plan-agent/CHANGELOG.md#2220--optional-tracking-issue-creation-at-the-end-of-every-plan-2026-07-13)
