# Ship teach-artifact, the artifact-tools skill that teaches instead of recaps

> Adds `teach-artifact` as the fifth skill in the artifact-tools plugin; it publishes a claude.ai page that teaches how the system works rather than recapping what changed.

<!-- generated:start -->

**Status:** Shipped 2026-08-27 **Plan:** [add-teach-artifact-skill.md](plans/add-teach-artifact-skill.md)
**Type:** feature

## What shipped

- Added `kit/plugins/artifact-tools/references/teach-framing.md`, a fixed teaching section spine used by both sources (session and pull request): mental model first, how it works today, one path walked end-to-end naming the real file/function/command at each point, why it is built this way, and where to look next.
- Added `kit/plugins/artifact-tools/skills/teach-artifact/SKILL.md`, the new skill, which delegates source resolution and publishing to `references/recap-core.md` unchanged, opts into recap-core's 20-file diff-hunk budget for pull-request mode, writes `teach-artifact-url:` as its republish key, and explicitly forbids writing any sibling key.
- Extended `tests/plugins/test-artifact-tools.sh` to validate the fifth skill in both loops (frontmatter, scrub-gate documentation), assert `teach-artifact-url:` exclusivity, and compare `teach-framing.md`'s heading list against `team-recap.md`'s section list — a build failure when they match, so a teaching page that degrades into a second recap is caught by CI.
- Updated `kit/plugins/artifact-tools/README.md` with a Features table row, a Usage invocation line, and a one-line boundary statement distinguishing `write-guide` (long-form Markdown you keep) from `teach-artifact` (shareable page).
- Added the boundary statement to `kit/plugins/social-media-tools/README.md` pointing readers toward `teach-artifact` when they want a shareable page.
- Bumped artifact-tools to 1.12.0 and social-media-tools to 2.22.1 in `.claude-plugin/marketplace.json` with matching CHANGELOG entries.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/artifact-tools/references/teach-framing.md` | Teaching frame — fixed section spine, diagram rules, overlap test | Created |
| `kit/plugins/artifact-tools/skills/teach-artifact/SKILL.md` | Skill — declarations, recap-core delegation, republish key | Created |
| `tests/plugins/test-artifact-tools.sh` | CI guard — extended to cover fifth skill and heading-overlap check | Modified |
| `kit/plugins/artifact-tools/README.md` | Plugin docs — Features row, Usage line, boundary statement | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.12.0 entry | Modified |
| `kit/plugins/social-media-tools/README.md` | Boundary statement — other half of write-guide vs. teach-artifact distinction | Modified |
| `kit/plugins/social-media-tools/CHANGELOG.md` | 2.22.1 entry | Modified |
| `.claude-plugin/marketplace.json` | artifact-tools 1.12.0, social-media-tools 2.22.1 | Modified |

## How it works

`teach-artifact` reuses `references/recap-core.md` as its source-resolution and publishing engine without forking it. `recap-core` already handles session and pull-request source modes, the blocking secret-scanning gate, page build, and the `artifact-url:` republish record. The new skill supplies only a different frame: `teach-framing.md` describes the fixed section order and the rules for diagrams and walkthroughs.

The section spine in `teach-framing.md` is fixed for both sources — a fixed heading list is what makes the CI overlap check possible. The five sections are: mental model (earns a diagram by default, unlike any other section), how it works today, one path walked end-to-end as an ordered list naming the real file/function/command at each step, why it is built this way rather than the obvious alternative, and where to look next. Every diagram carries both a caption saying what to look at and a prose sentence conveying the same relationship, because `recap-core`'s fallback renders diagram blocks as plain text when the browser pane is unavailable.

The overlap guard in `test-artifact-tools.sh` parses the heading list from `teach-framing.md` and the section list from `team-recap.md` and fails if they match. This is the executable form of the plan's central risk: a teaching page whose sections mirror `team-recap`'s means the skill is a recap wearing a new name.

The skill opts into recap-core's 20-file diff-hunk budget in pull-request mode (as `eng-recap` does) because teaching how something works needs the actual signatures and error paths, which commit messages alone do not carry.

## How to use it

Activate by asking: "teach how this session's work fits together" or "publish a teaching page about this PR."

The skill writes a session record under `docs/plans/sessions/` with `teach-artifact-url:` recording the published URL. A second run republishes to the same link.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-teach-artifact-skill.md](plans/add-teach-artifact-skill.md)
- Changelog: [kit/plugins/artifact-tools/CHANGELOG.md](../kit/plugins/artifact-tools/CHANGELOG.md) — 1.12.0 entry
