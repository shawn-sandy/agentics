# Give engineers a recap written for them

> Add `/artifact-tools:eng-recap` — the third recap command over the `session-artifact` pipeline, written for the engineer who has to touch the code next.

<!-- generated:start -->

**Status:** Shipped 2026-07-27 **Plan:** [add-eng-recap-command.md](plans/add-eng-recap-command.md)
**Type:** feature

## What shipped

- A new `eng-recap` command that overrides only framing on top of the shared recap pipeline: audience, section list, destination, and republish key. (The value is in the framing; re-implementing extraction, scrubbing, or publishing would fork a working pipeline.)
- An audience rule that inverts `team-recap`'s plain-language-first rule: lead with the technical fact, assume the vocabulary, no glossary.
- Eight fixed sections: At a glance, Architecture and code paths, Decisions, Tradeoffs and rejected options, Learnings, Tests and verification, Review follow-ups and tech debt, Files touched. Learnings is always kept.
- A unique republish key, `eng-artifact-url:`, with a never-write warning naming the three sibling keys. (Prevents a silent republish over a sibling's live page.)
- A diff-read budget for PR mode, capped at 20 files with a `--name-only` fallback. (Avoids a context blowout from an uncapped `gh pr diff`.)
- Extended `tests/plugins/test-artifact-tools.sh` (republish-key owners map, PR-mode command check, diff-cap check), a `1.7.0` release, and README entries.

> See [CHANGELOG v1.7.0](../kit/plugins/artifact-tools/CHANGELOG.md#170---2026-07-27) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/commands/eng-recap.md` | Command file (framing only) | Created |
| `kit/plugins/artifact-tools/references/recap-core.md` | Shared recap workflow: PR preflight, scrub gate, diff budget, publishing | Relocated — the PR preflight and diff-cap content the plan placed in `eng-recap.md` now lives here and is opted into by the command |
| `tests/plugins/test-artifact-tools.sh` | Smoke test; `owners` map includes `commands/eng-recap.md` → `eng-artifact-url` | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | `[1.7.0]` entry | Modified |
| `kit/plugins/artifact-tools/README.md` | Commands table, usage block, structure tree | Modified |
| `.claude-plugin/marketplace.json` | `artifact-tools` version/description | Modified |
| `CLAUDE.md` | Plan said to update the `artifact-tools` table row | Missing — no `eng-recap` mention and the file no longer carries that table |
| `docs/proposals/add-eng-recap-command.md` | Source proposal for the plan's locked decisions | Created (referenced as input) |

## How it works

`kit/plugins/artifact-tools/commands/eng-recap.md` is deliberately thin. Its frontmatter allows `Skill`, `Read`, and `Bash`, and its body defers to `${CLAUDE_PLUGIN_ROOT}/references/recap-core.md` for source modes, PR gathering, the `security-scrub` gate, page build, and publishing. This differs from the plan, which wrote the PR preflight and visual/destination procedure directly into the command; the shared core now carries them (including the `gh auth status` check emitting `PR_MODE_OK`, and the `--name-only` change-list step).

The command opts in to the core's diff budget, so in PR mode it reads hunks while its siblings do not. The 20-file cap is stated in the README and CHANGELOG, and the budget text is in `recap-core.md` rather than in `eng-recap.md` itself as the plan specified.

The `Audience` section states the inversion of `team-recap`. `Sections` lists the eight headings in order and distinguishes Tradeoffs (weighed) from Learnings (walked). `Destination and republish key` fixes the favicon, inbox stems (`eng-recap`, `pr-<number>-eng`) and writes only `eng-artifact-url:`, warning never to write `artifact-url:`, `product-artifact-url:`, or `team-artifact-url:`.

`tests/plugins/test-artifact-tools.sh` includes `"commands/eng-recap.md": "eng-artifact-url"` in its `owners` map, which is what catches a copied-from-sibling key.

## How to use it

```
/artifact-tools:eng-recap                 # engineering recap for the next maintainer
/artifact-tools:eng-recap #455            # same recap, sourced from a PR (diff included)
/artifact-tools:eng-recap [session-id|path|#PR]
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_This clone's history begins 2026-08-30, so the commit that originally added the command is not visible._

<!-- generated:end -->

## References

- Plan: [add-eng-recap-command.md](plans/add-eng-recap-command.md)
- Related docs: [artifact-tools how-to guide](guides/how-to/artifact-tools.md); [proposal](proposals/add-eng-recap-command.md)
- Changelog: [artifact-tools 1.7.0](../kit/plugins/artifact-tools/CHANGELOG.md#170---2026-07-27)
