# Create the artifact-tools plugin — publish diffs, sessions, and plans as claude.ai artifacts

> Ship a new `artifact-tools` plugin in `kit/plugins/` with three skills — `diff-artifact`, `session-artifact`, and `plan-artifact`.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
**Type:** feature

> The shipped date is the last commit touching the plan file in this checkout's (truncated) git history. The plan's frontmatter dates are 2026-07-13 to 2026-07-14, and the plugin's 1.0.0 CHANGELOG entry is dated 2026-07-14.

## What shipped

- A new `artifact-tools` plugin registered in `.claude-plugin/marketplace.json` (1.0.0 at release; the plugin has since grown well past it — see Files changed).
- `diff-artifact`: an annotated diff walkthrough (branch, commit range, or PR number) with a blocking secret scrub, sticky file sidebar, per-hunk notes, severity labels with a legend, light/dark theming, and cap-and-summarize to stay under the 16 MiB artifact cap.
- `session-artifact`: a session recap (Summary, Decisions, Learnings, Files touched) built from a bundled `export_session.py`, so there is no install-order dependency on `social-media-tools`.
- `plan-artifact`: a thin wrapper that publishes plan HTML and keeps the URL stable across sessions via an `artifact-url:` frontmatter key (first publish writes it, republish reads it).
- A structural smoke test, `tests/plugins/test-artifact-tools.sh`.
- Every skill scrubs before publishing and falls back to local HTML when publishing is unavailable (the plan's rationale: sharing is external, and on Pro/Max the fallback is how content reaches teammates).

> See [CHANGELOG v1.0.0](../kit/plugins/artifact-tools/CHANGELOG.md#100---2026-07-14) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/.claude-plugin/plugin.json` | Plugin manifest (no `version` key) | Created |
| `kit/plugins/artifact-tools/README.md` | Plugin overview | Created |
| `kit/plugins/artifact-tools/CHANGELOG.md` | Release history, starting at 1.0.0 | Created |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Skill instructions | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Skill instructions | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/scripts/export_session.py` | Bundled transcript extractor | Created |
| `kit/plugins/artifact-tools/skills/plan-artifact/SKILL.md` | Skill instructions | Created |
| `.claude-plugin/marketplace.json` | Marketplace entry (`artifact-tools`) | Modified |
| `tests/plugins/test-artifact-tools.sh` | Structural smoke test | Created |

The plugin now also contains `prompt-artifact` and `teach-artifact` skills, three `commands/` files and a `references/` directory; these came after the plan and are not part of it.

## How it works

The manifest at `.claude-plugin/plugin.json` carries no `version`; the version lives only in the marketplace entry, because a version in a relative-path manifest would silently override it.

`skills/diff-artifact/SKILL.md` resolves the diff source, runs `social-media-tools:security-scrub` as a hard gate, builds one self-contained HTML page, publishes it with the `Artifact` tool and records the returned URL as an `artifact-url:` comment in the saved page. On publish failure the local HTML is kept.

`skills/session-artifact/SKILL.md` runs the bundled `scripts/export_session.py` to extract turns rather than reading raw JSONL into context, writes the recap, scrubs it, and publishes the Markdown directly. Divergence since release: the 1.13.0 CHANGELOG entry records the script now being invoked through `${CLAUDE_SKILL_DIR}` after the top-level `bin/` wrapper was removed.

`skills/plan-artifact/SKILL.md` reads `artifact-url:` from the plan spec's frontmatter and republishes to the same URL, or publishes fresh and writes the URL back.

`tests/plugins/test-artifact-tools.sh` checks the manifest, skill frontmatter, bundled script and marketplace registration.

## How to use it

Load with `claude --plugin-dir ./kit/plugins/artifact-tools`, or install `artifact-tools@agentics-kit`. Trigger descriptions (current):

- `diff-artifact`: "Publishes an annotated diff walkthrough as a claude.ai artifact… Use when asked to publish or share a diff."
- `session-artifact`: "Publishes a session recap as a claude.ai artifact… Use when asked to share a session recap."
- `plan-artifact`: "Publishes an implementation plan as a claude.ai artifact… Use when asked to publish or share a plan."

## Commit history

Only commits visible in this checkout (history appears truncated; the creation commit is not present):

| SHA | Date | Subject |
| --- | ---- | ------- |
| `174d0efc` | 2026-10-27 | fix(marketplace): resolve claude.ai plugin validation issues (#660) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
- Related docs: none found
- Changelog: [kit/plugins/artifact-tools/CHANGELOG.md](../kit/plugins/artifact-tools/CHANGELOG.md)
