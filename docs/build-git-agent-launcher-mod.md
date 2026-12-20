# Build the git-agent-launcher mod plugin

> Ship `kit/plugins/git-agent-launcher` 0.1.0: a Claude Code mod whose `/git-agent-launcher` command opens a pane of every git-agent skill and command.

<!-- generated:start -->

**Status:** Shipped 2026-10-10 **Plan:** [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
**Type:** feature

## What shipped

- The kit's first mod, `git-agent-launcher` 0.1.0: `/git-agent-launcher` opens a pane listing all git-agent entries, and a press stages `/git-agent:<name> ` in the prompt, keeping any typed draft as arguments, and never runs it (commit-agent and pr-agent push without asking, so a misclick must stay harmless).
- A Phase 0 spike whose findings are recorded in the plan: entries come back as `git-agent:<name>` with `plugin: 'git-agent'` set (so no name-prefix fallback); a fill hands focus back by itself (so no `ui.close`); the Desktop composer accepted the fill (so no copy fallback).
- Text-listing fallback for surfaces that draw no pane (`claude -p`, VS Code chat panel), tracked via `session.attach`/`session.detach` client IDs.
- Six regression cases on both the terminal and desktop surfaces, plus `tests/plugins/test-mod-plugins.sh`, which validates and tests every mod plugin and skips below Claude Code 2.1.287 (the checks ride `tests/run-all.sh` instead of adding a stage to the three-stage-capped `scripts/verify.sh`).
- Tooling: `scripts/build-readme-table.mjs` counts `hooks/hooks.json` modules as a `mod` component; `scripts/build-dist.mjs` drops the engine-laid `.claude-plugin/types/`, pinned by `tests/publish/test-dist-drops-mod-types.mjs`; `tests/run-all.sh` reports a `SKIP (<reason>)` test as a skip, not a pass.
- Docs: plugin README and CHANGELOG, a how-to guide, shared README/CHANGELOG updates, and the 2.1.287+ floor noted beside "1.0.33+".
- Marketplace registration at 0.1.0 with no `version` in `plugin.json`.

> See the plugin's [CHANGELOG 0.1.0](../kit/plugins/git-agent-launcher/CHANGELOG.md#010--2026-10-09) for the authoritative feature list.

## Files changed

| Path                                                              | Role                                          | Status   |
| ----------------------------------------------------------------- | --------------------------------------------- | -------- |
| `kit/plugins/git-agent-launcher/.claude-plugin/plugin.json`       | Manifest without a version key                | Created  |
| `kit/plugins/git-agent-launcher/hooks/hooks.json`                 | Names the hooks module `./register.tsx`       | Created  |
| `kit/plugins/git-agent-launcher/hooks/register.tsx`               | Command registration, pane, fill-on-press     | Created  |
| `kit/plugins/git-agent-launcher/hooks/register.test.ts`           | Regression cases on both surfaces             | Created  |
| `kit/plugins/git-agent-launcher/README.md`                        | Floor, prerequisite, install, trust contract  | Created  |
| `kit/plugins/git-agent-launcher/CHANGELOG.md`                     | 0.1.0 entry                                   | Created  |
| `kit/plugins/git-agent-launcher/tsconfig.json`                    | Engine tsconfig extending laid types          | Created  |
| `tests/plugins/test-mod-plugins.sh`                               | Validate and test every mod plugin            | Created  |
| `docs/guides/how-to/git-agent-launcher.md`                        | How-to guide                                  | Created  |
| `.claude-plugin/marketplace.json`                                 | Plugin registration                           | Modified |
| `scripts/build-readme-table.mjs`                                  | Counts mod components                         | Modified |
| `README.md`                                                       | Generated table row, Plugins section, floor notes | Modified |
| `CLAUDE.md`                                                       | Floor note ("mod plugins need 2.1.287+")      | Modified |
| `CHANGELOG.md`                                                    | Unreleased/Added entry                        | Modified |
| `kit/plugins/README.md`                                           | Plugin listed                                 | Modified |
| `scripts/build-dist.mjs`                                          | Drops engine-laid `.claude-plugin/types/`     | Modified |
| `tests/publish/test-no-ignored-plugin-files.sh`                   | Allows the generated types folder             | Modified |
| `tests/publish/test-dist-drops-mod-types.mjs`                     | Pins the build-dist drop                      | Created  |
| `tests/run-all.sh`                                                | Reports `SKIP (...)` as a skip                | Modified |

## How it works

`hooks/hooks.json` is `{ "modules": ["./register.tsx"] }`, which is what makes this a mod. In `hooks/register.tsx`, the `register` export hooks `session.start` and calls `$.command.register({ name: 'git-agent-launcher', ... })`. On `command.run` it opens a pane with `focus: true` and `closeOnEscape: true`, or returns a text listing (built by `listing()`) when no pane can be placed.

On render, the pane reads `$.command.list()`, filters to `plugin === 'git-agent'`, and draws one `Button` per entry with a wrapped description. A press reads the draft with `$.prompt.read()` and calls `$.prompt.fill({ text: ..., mode: 'replace' })`, raising a toast when the fill is refused. A leading command from an earlier press is dropped first so staged commands do not stack.

The plan adopted several divergences, all recorded in its Decisions: no `ui.close`, no name-prefix fallback, no `ui.copy`, the observe-only `session.attach` hook, `claude plugin validate --json` instead of `--strict` (every relative-path plugin without a `version` fails strict mode), and mod checks in `tests/plugins/` instead of `scripts/verify.sh`. The Desktop dogfood was reported by the user and a hot-reloaded probe; this doc did not re-run any of it.

## How to use it

```text
/plugin install git-agent-launcher@agentics-kit
/git-agent-launcher
```

Press an entry (hotkeys 1-9 on the first nine) to stage `/git-agent:<name> ` in the prompt, then press Enter to run it. Requires Claude Code 2.1.287+ in the terminal and git-agent installed. Verify with `claude plugin test kit/plugins/git-agent-launcher` and `bash tests/plugins/test-mod-plugins.sh`.

## Commit history

| SHA       | Date       | Subject                                                                                            |
| --------- | ---------- | -------------------------------------------------------------------------------------------------- |
| `d9fdb0b` | 2026-10-10 | feat(git-agent-launcher): add the kit's first mod (0.1.0) (#648)                                  |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-10-09 to 2026-10-09) returned nothing, so this is the unwindowed history of the plan file and its primary shipped files.

<!-- generated:end -->

## References

- Plan: [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
- Related docs: [prompts/proposal-add-git-agent-launcher-mod.md](prompts/proposal-add-git-agent-launcher-mod.md), [proposals/add-git-agent-launcher-mod.md](proposals/add-git-agent-launcher-mod.md), [guides/how-to/git-agent-launcher.md](guides/how-to/git-agent-launcher.md), [prototypes/launch-git-agent-commands.html](prototypes/launch-git-agent-commands.html)
- Changelog: [git-agent-launcher 0.1.0](../kit/plugins/git-agent-launcher/CHANGELOG.md#010--2026-10-09)
