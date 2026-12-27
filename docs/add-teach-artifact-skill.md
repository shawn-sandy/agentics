# Ship teach-artifact, the artifact-tools skill that teaches instead of recaps

> Add a fifth skill, `teach-artifact`, to the `artifact-tools` plugin that publishes a shareable claude.ai page teaching how a system works, rather than recapping what changed.

<!-- generated:start -->

**Status:** Shipped 2026-08-07 **Plan:** [add-teach-artifact-skill.md](plans/add-teach-artifact-skill.md)
**Type:** feature

## What shipped

- Added `references/teach-framing.md` with a fixed teaching section spine, diagram rules, and an overlap-prevention test
- Added `skills/teach-artifact/SKILL.md` delegating to `recap-core` for source resolution and publishing, with `teach-artifact-url:` as its unique republish key
- Extended `tests/plugins/test-artifact-tools.sh` to validate a fifth skill and assert heading-list separation from `team-recap`
- Updated `artifact-tools/README.md` with a Features row, Usage line, and boundary statement
- Bumped artifact-tools to 1.12.0 and social-media-tools to 2.22.1 with boundary statements on both sides

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/teach-framing.md` | Fixed teaching section spine, diagram rules, reviewer test, extension seam | Created |
| `kit/plugins/artifact-tools/skills/teach-artifact/SKILL.md` | The skill, its five declarations, and delegation to recap-core | Created |
| `tests/plugins/test-artifact-tools.sh` | Extended: five-skill validation loop, heading overlap assertion | Modified |
| `kit/plugins/artifact-tools/README.md` | Features row, Usage line, boundary statement | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.12.0 entry | Modified |
| `.claude-plugin/marketplace.json` | artifact-tools 1.12.0, social-media-tools 2.22.1 | Modified |
| `kit/plugins/social-media-tools/README.md` | Boundary statement pointing toward teach-artifact | Modified |
| `kit/plugins/social-media-tools/CHANGELOG.md` | 2.22.1 entry | Modified |

## How it works

The `artifact-tools` plugin already separates its publishing engine from its framing: three recap commands (`eng-recap`, `team-recap`, `product-doc`) each declare only their audience, section list, favicon, inbox stem, and republish key, with all source resolution and publishing logic in a 276-line shared `references/recap-core.md`. `teach-artifact` reuses `recap-core` unchanged and supplies a different frame, so version 1 ships zero new source-gathering code.

The teaching frame lives in `references/teach-framing.md` as a fixed section spine used by both sources (session and pull request): mental model first, then how the system works today, then one path walked end to end as an ordered list naming real file or command at each point, then why it is built this way rather than the obvious alternative, then where to look next. The fixed spine is what makes the CI overlap assertion possible.

The mental-model section earns a diagram by default — inverting recap-core's rule that diagrams are earned only where something changed, since a page teaching a system that did not change this week is exactly the page most in need of one. Every diagram carries both a caption and a prose sentence conveying the same relationship, because recap-core's fallback ships diagram blocks as plain text when the browser pane is unavailable.

`test-artifact-tools.sh` was extended with a check that parses the heading list from `teach-framing.md` and fails if it matches `team-recap`'s section list. This turns the main overlap risk — a teaching page that degrades into a second `team-recap` — into something the build catches rather than a reviewer must notice.

The skill declares `teach-artifact-url:` and explicitly names the four sibling keys it must never write, preventing a fifth publisher from overwriting a sibling's page with the same session record.

## How to use it

```text
/artifact-tools:teach-artifact
/artifact-tools:teach-artifact --pr <number>
```

The skill produces a shareable claude.ai page explaining how the current session's work fits together (or how a pull request's changes work). The page publishes to a stable `teach-artifact-url:` recorded in the session record, so a second run republishes to the same URL.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-teach-artifact-skill.md](plans/add-teach-artifact-skill.md)
