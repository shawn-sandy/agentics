# Give engineers a recap written for them

> Add `/artifact-tools:eng-recap` — the third recap command over the `session-artifact` pipeline, written for the engineer who has to touch the code next.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-eng-recap-command.md](plans/add-eng-recap-command.md)
**Type:** feature

## What shipped

- `/artifact-tools:eng-recap`, a command that inverts `team-recap`'s plain-language-first rule so code paths, invariants and rejected tradeoffs get the space (the sibling rule crowded them out).
- Eight sections: At a glance, Architecture and code paths, Decisions, Tradeoffs and rejected options, Learnings, Tests and verification, Review follow-ups and tech debt, Files touched.
- Collision-safe republishing: it owns `eng-artifact-url:` and never writes the sibling keys (a reused key would silently republish over a sibling's live page).
- PR mode behind the existing `gh` auth and github.com-remote preflight.
- A diff-read budget (at most 20 files of full hunks, `--name-only` for the rest) so a large PR cannot consume the recap's own context.
- Test coverage in the artifact-tools smoke test, a `1.7.0` bump, README sections, and a row in the root `CLAUDE.md` table.

> See the `[1.7.0]` entry in [artifact-tools CHANGELOG](../kit/plugins/artifact-tools/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/commands/eng-recap.md` | Command file (framing overrides only) | Created |
| `kit/plugins/artifact-tools/references/recap-core.md` | Shared recap workflow; now holds the opt-in diff budget | Present (not in plan; the plan's Next Steps proposed this extraction) |
| `tests/plugins/test-artifact-tools.sh` | Smoke test: republish-key map, PR-mode check, diff cap | Modified |
| `tests/publish/test-check-plugin-versions.mjs` | Version-guard unit test | Present |
| `kit/plugins/artifact-tools/CHANGELOG.md` | `[1.7.0]` entry | Modified |
| `kit/plugins/artifact-tools/README.md` | Commands table, usage, tree, section | Modified |
| `.claude-plugin/marketplace.json` | Version bump to 1.7.0 | Modified |
| `docs/proposals/add-eng-recap-command.md` | Source proposal | Present |

## How it works

`commands/eng-recap.md` has frontmatter with a `description` and an `allowed-tools` list (`Skill`, `Read`, `Bash`). It defers the whole workflow to `${CLAUDE_PLUGIN_ROOT}/references/recap-core.md` and overrides only framing: audience, the eight sections, a favicon, the inbox stem (`eng-recap`, or `pr-<number>-eng` in PR mode) and its republish key.

Divergence from the plan: the plan expected the command to carry the diff budget itself. In the shipped tree the budget lives in `references/recap-core.md` ("Diff budget — opt-in"): full hunks for at most **20 files**, remaining paths from `gh pr diff --name-only`, with a note counting the files past the budget. `eng-recap.md` opts in.

The command names `eng-artifact-url:` as its only key and points at the other three writers' keys as off-limits. The plan's tests extend the key-collision check and require the numeric cap and the `--name-only` fallback; the plan records a mutation check (swap in `team-artifact-url`, confirm FAIL, revert).

## How to use it

```
/artifact-tools:eng-recap            # this session
/artifact-tools:eng-recap #123       # a PR (also a URL, or --pr 123)
```

PR mode requires `gh` authentication and a github.com `origin`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `174d0ef` | 2026-10-27 | fix(marketplace): resolve claude.ai plugin validation issues (#660) |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Shallow checkout; the original feature commit is not in the available history._

<!-- generated:end -->

## References

- Plan: [add-eng-recap-command.md](plans/add-eng-recap-command.md)
- Related docs: [artifact-tools how-to](guides/how-to/artifact-tools.md), [proposal](proposals/add-eng-recap-command.md)
- Changelog: [artifact-tools CHANGELOG](../kit/plugins/artifact-tools/CHANGELOG.md) (1.7.0)
