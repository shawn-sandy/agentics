# Ship teach-artifact, the artifact-tools skill that teaches instead of recaps

> Add a fifth skill, `teach-artifact`, to the `artifact-tools` plugin that publishes a claude.ai page teaching how a system works, rather than reporting what changed.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-teach-artifact-skill.md](plans/add-teach-artifact-skill.md)
**Type:** feature

## What shipped

- A `teach-artifact` skill in `artifact-tools` that reads the current session or a pull request and publishes a teaching page (it reuses `references/recap-core.md` unchanged, so version 1 ships no new source-gathering code).
- A teaching-frame reference, `references/teach-framing.md`, with one fixed five-heading spine (mental model, how it works today, one path end to end, why it is built this way, where to look next) used for both sources (a fixed spine is what makes the anti-overlap check possible).
- Diagram rules: the mental-model section earns a diagram by default, and every diagram carries a caption plus a prose sentence (the plain-text fallback would otherwise lose image-only content).
- An extension-seam note marking where a future third source would attach, without implementing it.
- Republish key `teach-artifact-url:`, with an explicit statement that the skill never writes its four siblings' keys.
- An extended CI guard `tests/plugins/test-artifact-tools.sh` covering five skills, key exclusivity, and a heading comparison that fails if the spine matches `team-recap`'s section list.
- README updates in both `artifact-tools` and `social-media-tools` stating the `write-guide` (Markdown you keep) versus `teach-artifact` (shareable page) boundary, with version bumps to artifact-tools 1.12.0 and social-media-tools 2.22.1.

> See [artifact-tools CHANGELOG v1.12.0](../kit/plugins/artifact-tools/CHANGELOG.md#1120---2026-08-07) and [social-media-tools CHANGELOG v2.22.1](../kit/plugins/social-media-tools/CHANGELOG.md#v2221--2026-08-07--write-guide-names-its-neighbour) for the authoritative feature lists.

## Files changed

| Path                                                       | Role                                              | Status   |
| ---------------------------------------------------------- | ------------------------------------------------- | -------- |
| `kit/plugins/artifact-tools/references/teach-framing.md`   | Teaching section spine, diagram rules, reviewer test, extension seam | Created  |
| `kit/plugins/artifact-tools/skills/teach-artifact/SKILL.md`| Skill instructions                                | Created  |
| `tests/plugins/test-artifact-tools.sh`                     | CI guard extended to the fifth skill              | Modified |
| `kit/plugins/artifact-tools/README.md`                     | Features row, usage lines, boundary statement     | Modified |
| `kit/plugins/artifact-tools/CHANGELOG.md`                  | 1.12.0 entry                                      | Modified |
| `kit/plugins/social-media-tools/README.md`                 | Other half of the boundary statement              | Modified |
| `kit/plugins/social-media-tools/CHANGELOG.md`              | 2.22.1 entry                                      | Modified |
| `.claude-plugin/marketplace.json`                          | artifact-tools 1.12.0, social-media-tools 2.22.1  | Modified |

## How it works

`kit/plugins/artifact-tools/references/teach-framing.md` is the only thing separating this skill from the recap commands. It has `Section spine`, `Diagrams`, `The walkthrough`, `Reviewer test`, and `Extension seam` sections. The spine is a single list, not a per-source branch, and a draft whose headings merely restate `commands/team-recap.md`'s fails review.

`kit/plugins/artifact-tools/skills/teach-artifact/SKILL.md` (allowed-tools include `Artifact`, `WebFetch`, and `ExitPlanMode` for the plan-mode guard) delegates source resolution, the blocking secret-scanning gate, and publishing to `references/recap-core.md`, and links to `teach-framing.md` for its sections. It opts into recap-core's 20-file diff-hunk budget in pull-request mode, since teaching needs real signatures and error paths. Its inbox stem is `teach-artifact` (or `pr-<number>-teach`), and it republishes through `teach-artifact-url:`.

`tests/plugins/test-artifact-tools.sh` was extended because it hard-coded the four original skill names; it now validates five skills, checks the gate is documented before publishing, checks key exclusivity, and fails if teach-framing's headings match team-recap's. The plan's Completion Report notes that the live-publish verification was done structurally, not by a real publish run, so activation against `session-artifact` and a real republish remain unproven by execution.

## How to use it

Skill description: "Publishes a teaching page as a claude.ai artifact. Explains how the system behind a session or a pull request actually works, scrubs, then publishes. Use when asked to publish an explainer."

```text
Publish a page teaching how this works    -> teach-artifact
Publish an explainer for PR #455          -> teach-artifact (PR mode)
```

## Commit history

| SHA       | Date       | Subject                                                                                    |
| --------- | ---------- | ------------------------------------------------------------------------------------------ |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `174d0ef` | 2026-10-27 | fix(marketplace): resolve claude.ai plugin validation issues (#660)                        |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658)             |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-08-07 to 2026-08-07) returned nothing, so this is the unwindowed history of the plan file and primary shipped files.

<!-- generated:end -->

## References

- Plan: [add-teach-artifact-skill.md](plans/add-teach-artifact-skill.md)
- Related docs: [proposals/add-teach-artifact-skill.md](proposals/add-teach-artifact-skill.md), [prompts/proposal-add-teach-artifact-skill.md](prompts/proposal-add-teach-artifact-skill.md)
- Changelog: [artifact-tools 1.12.0](../kit/plugins/artifact-tools/CHANGELOG.md#1120---2026-08-07)
