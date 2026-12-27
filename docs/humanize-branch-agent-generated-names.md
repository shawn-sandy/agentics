# Make Branch-Agent Generated Names More Descriptive and Human-Readable

> Generated branch names now read like short commit subjects a human would write — verb-led, whole words, no abbreviations — with longer length budgets.

<!-- generated:start -->

**Status:** Shipped 2026-07-11 **Plan:** [humanize-branch-agent-generated-names](plans/humanize-branch-agent-generated-names.md)
**Type:** fix

## What shipped

- Rewrote Step 2a description inference in `branch-agent/SKILL.md`: replaced "extract 2–5 keywords" with a verb-led 3–7 word phrase rule (imperative verb + what changed), added explicit readability rules (whole dictionary words only, no abbreviations, drop trailing words to fit rather than shortening words), and added a good/bad examples table
- Raised length budgets: pre-suffix name 49 → 60 chars, final date-suffixed name 60 → 72 chars (Step 2b), Case B slug 30 → 60 chars with word-boundary dropping instead of hard truncation
- Updated README branch-agent feature description, added CHANGELOG v3.11.1 entry, bumped `marketplace.json` to 3.11.1

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/branch-agent/SKILL.md` | Naming rules rewritten (primary) | Modified |
| `kit/plugins/git-agent/README.md` | Branch-agent feature description updated | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v3.11.1 entry added | Modified |
| `.claude-plugin/marketplace.json` | git-agent 3.11.0 → 3.11.1 | Modified |

## How it works

The `branch-agent` skill generates branch names from working-tree changes using the format `<type>/<scope>-<description>`. Before this change, the description rule asked for "2–5 extracted keywords" under a tight 49-character pre-suffix budget. This produced machine-terse names like `feat/src-login-form-valid` — legible to a grep but hard to read in branch lists and PR pages.

The fix is a rule change, not an algorithm change. Step 2a now asks for a "verb-led 3–7 word phrase" in imperative form that describes what changed in human terms. The whole-words rule is explicit: abbreviation is prohibited, and when a phrase is too long to fit the budget, trailing words are dropped at word boundaries rather than individual words being shortened. The good/bad examples table in the skill makes the rule concrete: `feat/auth-add-email-verification` over `feat/auth-add-email-verif`.

The length budget increases from 49 to 60 characters pre-suffix and 60 to 72 final. These numbers match the commit subject line convention (72 chars) so a branch name and its commit subject read as the same register of text. The Case B path (user-supplied descriptive phrase argument) previously hard-truncated at 30 characters, which chopped phrases like `refactor-authentication-middleware-to-use-jwt` mid-word. The new limit of 60 with word-boundary dropping keeps the name readable even when truncated.

The version bump is a PATCH (3.11.0 → 3.11.1) because the change refines an existing rule without adding or removing any component.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [humanize-branch-agent-generated-names](plans/humanize-branch-agent-generated-names.md)
