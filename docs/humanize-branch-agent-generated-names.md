# Make branch-agent generated names more descriptive and human-readable

> The `branch-agent` skill (git-agent plugin) auto-generates branch names from working-tree changes using the format `<type>/<scope>-<description>`.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [humanize-branch-agent-generated-names.md](plans/humanize-branch-agent-generated-names.md)
**Type:** fix

## What shipped

- Description inference now asks for a verb-led phrase of whole dictionary words (imperative verb plus what changed) instead of "2–5 extracted keywords"; abbreviations are prohibited and overlong names drop trailing words rather than shortening words (the old rule produced names like `feat/src-login-form-valid`).
- Length budgets were raised: pre-suffix name ≤ 60 characters (was 49), final date-suffixed name ≤ 72 (was 60), and the Case B descriptive-phrase slug ≤ 60 (was 30) with word-boundary dropping instead of hard truncation.
- README and CHANGELOG were synced and git-agent was bumped as a PATCH (3.11.1).


> See [CHANGELOG v3.11.1](../kit/plugins/git-agent/CHANGELOG.md#v3111--2026-07-11--more-descriptive-human-readable-generated-branch-names) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/git-agent/skills/branch-agent/SKILL.md` | Skill instructions (branch-agent) | Modified |
| `kit/plugins/git-agent/skills/branch-agent/references/branch-naming.md` | Naming rules and budgets — not in the plan; the rules now live here | Modified (added since) |
| `kit/plugins/git-agent/README.md` | Plugin README | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | Release notes (v3.11.1 entry) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (version lives only here) | Modified |

## How it works

The plan targeted `kit/plugins/git-agent/skills/branch-agent/SKILL.md`. In the current tree that file is a thin core (`argument-hint`: `[branch-name] (optional) — omit to auto-generate from uncommitted changes using <type>/<scope>-<description>`) and the naming detail sits in `references/branch-naming.md`, so this is a divergence from the plan's file list.

**Description inference.** `references/branch-naming.md` carries the verb-led phrase rule and the readability rules (whole words, no abbreviations, drop trailing words to fit). Total pre-suffix length is capped at 60 characters with the comment that this reserves 11 characters for the date suffix so the final name stays within 72.

**Budgets.** Case B (a user-supplied descriptive phrase) keeps the user's words whole and, when the slug exceeds 60 characters, drops words at word boundaries; a hard cut at 60 is only a last resort. If the final date-suffixed name exceeds 72 characters, trailing words are dropped from the description.

**Docs and version.** `kit/plugins/git-agent/CHANGELOG.md` has a `v3.11.1 — 2026-07-11` entry ("More descriptive, human-readable generated branch names"). git-agent has since moved well past that version (`.claude-plugin/marketplace.json` now lists 5.0.0).
## How to use it

The skill description reads: "Creates a git branch from the latest origin default branch. Auto-names it from uncommitted changes and sets no upstream tracking ref. Use when the user asks to create or start a new branch."

```text
/git-agent:branch-agent                      # auto-name from uncommitted changes
/git-agent:branch-agent add login form validation   # slugify a descriptive phrase (Case B)
```

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `8a8a392` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `174d0ef` | 2026-10-27 | fix(marketplace): resolve claude.ai plugin validation issues (#660) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

<!-- generated:end -->

## References

- Plan: [humanize-branch-agent-generated-names.md](plans/humanize-branch-agent-generated-names.md)
- Related docs: [`refactor-commit-agent-auto-push`](refactor-commit-agent-auto-push.md) (later git-agent change)
- Changelog: [CHANGELOG v3.11.1](../kit/plugins/git-agent/CHANGELOG.md#v3111--2026-07-11--more-descriptive-human-readable-generated-branch-names)
