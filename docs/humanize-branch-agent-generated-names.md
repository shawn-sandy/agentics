# Make branch-agent generated names more descriptive and human-readable

> The `branch-agent` skill (git-agent plugin) auto-generates branch names from working-tree changes using the format `<type>/<scope>-<description>`.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [humanize-branch-agent-generated-names.md](plans/humanize-branch-agent-generated-names.md)
**Type:** fix

## What shipped

- Step 2a description inference now asks for a verb-led 3–7 word phrase instead of "2–5 keywords", with readability rules (whole dictionary words, no abbreviations, drop trailing words rather than shorten words) and good/bad examples.
- Length budgets were raised: 60 characters before the date suffix, 72 for the final date-suffixed name, and 60 for the Case B slug, with word-boundary dropping instead of hard truncation (_Why:_ the old 49-character budget and 30-character hard cut produced terse names such as `feat/src-login-form-valid`).
- README, CHANGELOG, and the marketplace version were synced as a PATCH bump to git-agent 3.11.1.

> See [CHANGELOG v3.11.1](../kit/plugins/git-agent/CHANGELOG.md#v3111--2026-07-11--more-descriptive-human-readable-generated-branch-names) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/branch-agent/SKILL.md` | Skill instructions (planned location of the naming rules) | Modified |
| `kit/plugins/git-agent/skills/branch-agent/references/branch-naming.md` | Naming rules, where they now live | Relocated (rules moved out of `SKILL.md`) |
| `kit/plugins/git-agent/README.md` | Plugin docs, branch-agent bullet | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v3.11.1 entry | Modified |
| `.claude-plugin/marketplace.json` | Marketplace version entry | Modified |

## How it works

The plan put the naming rules in `skills/branch-agent/SKILL.md`. In the current tree they sit in `skills/branch-agent/references/branch-naming.md`, and `SKILL.md` points to that file. I did not find the commit that moved them, because the available history is shallow.

`references/branch-naming.md` carries the rules the plan describes. The description is a short verb-led phrase of 3–7 words that reads like a commit subject. Words are whole dictionary words, never abbreviated. The pre-suffix name is capped at 60 characters, with trailing description words dropped to fit. The final date-suffixed name must stay within 72 characters, again dropping trailing words. A user-supplied descriptive phrase (Case B) is slugified with a 60-character limit that drops whole words, and chops mid-word only as a last resort. A user-supplied branch name is used verbatim.

## How to use it

The `branch-agent` skill is `disable-model-invocation: true`; invoke it directly. Its `argument-hint` is `[branch-name] (optional) — omit to auto-generate from uncommitted changes using <type>/<scope>-<description>`.

```
/git-agent:branch-agent                       # name generated from uncommitted changes
/git-agent:branch-agent add login validation  # descriptive phrase, slugified
```

## Commit history

The repository history available here is shallow, so the original commit is not visible.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8a8a392f` | 2026-10-31 | fix(git-agent): remove model pins from skills (4.25.0) (#667) |
| `174d0efc` | 2026-10-27 | fix(marketplace): resolve claude.ai plugin validation issues (#660) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [humanize-branch-agent-generated-names.md](plans/humanize-branch-agent-generated-names.md)
- Related docs: none found
- Changelog: [git-agent v3.11.1](../kit/plugins/git-agent/CHANGELOG.md#v3111--2026-07-11--more-descriptive-human-readable-generated-branch-names)
