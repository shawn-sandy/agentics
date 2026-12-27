# Ship teach-artifact, the artifact-tools skill that teaches instead of recaps

> Add a fifth skill, `teach-artifact`, to the `artifact-tools` plugin that publishes a claude.ai page teaching how a system works, rather than reporting what changed.

<!-- generated:start -->

**Status:** Shipped 2026-08-07 **Plan:** [add-teach-artifact-skill.md](plans/add-teach-artifact-skill.md)
**Type:** feature

## What shipped

- A `teach-artifact` skill in `artifact-tools`. It reads the same two sources as the recap commands (the current session or a pull request) and publishes a teaching page. It delegates source resolution, the secret-scanning gate and publishing to the existing `references/recap-core.md`, so version 1 adds no new source-gathering code (reusing recap-core avoids the duplication a forked core would reintroduce).
- A fixed five-heading section spine in `references/teach-framing.md`, shared by both sources: Mental model, How it works today, One path end to end, Why it is built this way, Where to look next. A fixed list is what lets a test compare it against `team-recap`'s sections.
- Page rules: the mental-model section earns a diagram by default, and every diagram carries a caption plus a prose sentence (because the plain-text fallback would otherwise lose diagram-only content). The file also holds a reviewer test and a note on where a future source would attach.
- Its own republish key, `teach-artifact-url:`, with the skill forbidden from writing its siblings' keys.
- Extended `tests/plugins/test-artifact-tools.sh` so a fifth skill is validated, rather than the guard silently skipping it. The test also checks key exclusivity and that the spine does not match `team-recap`'s section list.
- README updates in `artifact-tools` and `social-media-tools` stating the boundary between `write-guide` (long-form Markdown kept in the repo) and `teach-artifact` (a shareable page), plus version bumps to 1.12.0 and 2.22.1.
- The plan's completion report says the live-run checks (activation versus `session-artifact`, and a second run republishing to the stored URL) were verified structurally, not by a real publish.

> See [CHANGELOG 1.12.0](../kit/plugins/artifact-tools/CHANGELOG.md) for the authoritative feature list. The companion entry is [social-media-tools v2.22.1](../kit/plugins/social-media-tools/CHANGELOG.md).

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/references/teach-framing.md` | Section spine, diagram and walkthrough rules, reviewer test, extension seam | Created |
| `kit/plugins/artifact-tools/skills/teach-artifact/SKILL.md` | Skill instructions | Created |
| `tests/plugins/test-artifact-tools.sh` | CI guard extended to a fifth skill | Modified |
| `kit/plugins/artifact-tools/README.md` | Features row, usage line, boundary statement | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.12.0 entry | Modified |
| `.claude-plugin/marketplace.json` | Version bumps for artifact-tools and social-media-tools | Modified |
| `kit/plugins/social-media-tools/README.md` | Other half of the boundary statement | Modified |
| `kit/plugins/social-media-tools/CHANGELOG.md` | 2.22.1 entry | Modified |

All planned paths exist. The marketplace version values were not re-read for this doc.

## How it works

`skills/teach-artifact/SKILL.md` carries the plan-mode guard, then hands off to `references/recap-core.md` for source and publishing. It points at `references/teach-framing.md` for the page's sections, and its "Destination and republish key" section states that it writes `teach-artifact-url:` and nothing else. All five writers share one session record, so this prevents a fifth writer from overwriting a sibling's page.

`references/teach-framing.md` has five `##` sections: Section spine, Diagrams, The walkthrough, Reviewer test and Extension seam. It specifies one spine for both sources. The Extension seam section describes where a future source (a skill directory, a rule file or a single source file) would attach without implementing one, so the two-source limit is deliberate.

The plan's main risk was that the page would drift into a `team-recap` variant. The mitigation is executable: `test-artifact-tools.sh` parses the spine's headings and fails if they match `commands/team-recap.md`'s section list.

## How to use it

Skill `teach-artifact` (frontmatter description: "Publishes a teaching page as a claude.ai artifact. Explains how the system behind a session or a pull request actually works, scrubs, then publishes. Use when asked to publish an explainer."). It activates from that request in a session or on a pull request. No companion slash command is described in the plan. Load the plugin locally with:

```text
claude --plugin-dir ./kit/plugins/artifact-tools
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

_Only one commit touches the plan file and the skill's main paths in this repository's available history, and its subject does not describe this feature._

<!-- generated:end -->

## References

- Plan: [add-teach-artifact-skill.md](plans/add-teach-artifact-skill.md)
- Changelog: [artifact-tools CHANGELOG 1.12.0](../kit/plugins/artifact-tools/CHANGELOG.md)
