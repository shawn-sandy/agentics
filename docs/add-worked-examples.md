# Add Worked Examples

> Ship one worked example everywhere a skill emits structured output from placeholders alone, and close the remaining medium verification gaps.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 (plan dated 2026-08-17; merged via PR #570 per the plan) **Plan:** [add-worked-examples.md](plans/add-worked-examples.md)
**Type:** chore

## What shipped

- **git-agent 4.19.2:** a canonical worked PR body in `ship/references/pr-body.md`, a filled bug-issue example in `create-issue/references/bug-report.md`, and a create-issue fallback that carries the approved draft (a filled instance beats a bracket-placeholder schema).
- **social-media-tools 2.23.3:** one worked post per platform in `references/platforms.md`, and `save-artifact` verifies the published copy before reporting success.
- **code-testing-agent 3.5.2:** a filled `parseDuration` suggestion with a runnable snippet in `references/output-guide.md`.
- **content-tools 1.1.1:** a finished MDX post example in `references/post-assembly.md`.
- **plan-agent 9.4.4:** `markdown-to-html` parser gate, `build-fleet` verification of subagent-reported PRs via `gh pr view`, `prototype` asserting console and DOM state, and `plan-status` executing the spec's objective `Run:` command.
- **memory-tools 4.1.1:** a verification wrapper plus `scripts/verify_write.py` replacing an inline gate that the Bash tool could not run (shell-expansion refusal).
- **team-defaults 0.2.2:** a `sync-rules` post-copy `diff -q` check (plugin since retired; see below).
- Changelog entries and marketplace bumps for all seven plugins.

> See the CHANGELOGs for the authoritative lists: [git-agent v4.19.2](../kit/plugins/git-agent/CHANGELOG.md#v4192--2026-08-17--worked-examples-and-a-fallback-that-keeps-the-draft), [social-media-tools v2.23.3](../kit/plugins/social-media-tools/CHANGELOG.md#v2233--2026-08-17--worked-posts-per-platform-save-artifact-proves-the-publish), [code-testing-agent v3.5.2](../kit/plugins/code-testing-agent/CHANGELOG.md#v352--2026-08-17--the-output-guide-shows-a-finished-suggestion), [content-tools 1.1.1](../kit/plugins/content-tools/CHANGELOG.md#111--2026-08-17--a-finished-post-to-imitate), [plan-agent 9.4.4](../kit/plugins/plan-agent/CHANGELOG.md#944--four-skills-verify-their-own-output-2026-08-17), [memory-tools v4.1.1](../kit/plugins/memory-tools/CHANGELOG.md#v411--2026-08-17--the-write-gate-actually-runs).

## Files changed

| Path                                                                                     | Role                                   | Status    |
| ---------------------------------------------------------------------------------------- | -------------------------------------- | --------- |
| `kit/plugins/git-agent/skills/ship/references/pr-body.md`                                | Worked PR body                         | Relocated to `kit/plugins/git-agent/skills/ship-pr/references/pr-body.md` |
| `kit/plugins/git-agent/skills/create-issue/references/bug-report.md`                     | Filled bug-issue example               | Modified  |
| `kit/plugins/social-media-tools/references/platforms.md`                                 | Worked post per platform               | Modified  |
| `kit/plugins/social-media-tools/skills/save-artifact/SKILL.md`                           | Publish verification                   | Modified  |
| `kit/plugins/code-testing-agent/skills/code-testing-agent/references/output-guide.md`    | Worked `parseDuration` suggestion      | Modified  |
| `kit/plugins/content-tools/references/post-assembly.md`                                  | Worked MDX post (Phase 8)              | Modified  |
| `kit/plugins/plan-agent/skills/markdown-to-html/SKILL.md`                                | Step 5b parser gate                    | Modified  |
| `kit/plugins/plan-agent/skills/build-fleet/SKILL.md`                                     | PR verification via `gh pr view`       | Modified  |
| `kit/plugins/plan-agent/skills/prototype/SKILL.md`                                       | Console and DOM assertions             | Modified  |
| `kit/plugins/plan-agent/skills/plan-status/SKILL.md`                                     | Executes objective `Run:` command      | Modified  |
| `kit/plugins/memory-tools/bin/memory-verify-write`                                       | Shell wrapper for the write gate       | Missing (removed by the bin/ wrapper cleanup, commit `02136c1`) |
| `kit/plugins/memory-tools/skills/agentic-memory-management/scripts/verify_write.py`     | Write-gate script                      | Created   |
| `tests/plugins/test-memory-doctor-guard.sh`                                              | Guard test for the memory write gate   | Modified  |
| `kit/plugins/team-defaults/skills/sync-rules/SKILL.md`                                   | sync-rules post-copy diff              | Missing (plugin retired) |

## How it works

The plan's pattern is the same across plugins: wherever a skill's output spec was only bracket placeholders, add one filled, honest example next to the step that reads it, and wherever a skill declared success on its own output, add a check that reads the result back. For instance, `output-guide.md` now carries a `parseDuration(input: string): number` suggestion with a code reference (`src/utils/duration.ts:12`), and `pr-body.md` marks its section as a **Worked example** "the shape and honesty bar to match."

The memory-tools gate diverged from the plan: it was meant to be a `bin/memory-verify-write` wrapper plus `scripts/verify_write.py`. The wrapper no longer exists, while `verify_write.py` lives under the renamed `agentic-memory-management` skill, which runs it directly via `Bash(python3 ".../verify_write.py" *)`. The `ship` skill directory was renamed `ship-pr` in git-agent 5.0.0. The `team-defaults` change no longer exists because the plugin was removed from the marketplace.

The plan's tests were run through `tests/run-all.sh`, the Tier 3 runner; counts were not re-run for this doc.

## Commit history

| SHA       | Date       | Subject                                                                                            |
| --------- | ---------- | -------------------------------------------------------------------------------------------------- |
| `00d4621` | 2026-12-07 | refactor(git-agent): rename ship skill to ship-pr (5.0.0) (#678)                                  |
| `43d18ee` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668)        |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658)                     |
| `f3be024` | 2026-09-09 | feat(plan-agent): make the plan the dispatch contract — lanes in the renderer, authoring, and build (9.14.0–9.17.0) (#628) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-08-17 to 2026-08-17) returned nothing, so this is the unwindowed history of the plan file and resolved paths.

<!-- generated:end -->

## References

- Plan: [add-worked-examples.md](plans/add-worked-examples.md)
- Related docs: [add-verification-gates.md](plans/add-verification-gates.md), [add-verification-standards.md](plans/add-verification-standards.md), [add-team-defaults-plugin.md](plans/add-team-defaults-plugin.md)
- Changelog: see the six CHANGELOG links above
