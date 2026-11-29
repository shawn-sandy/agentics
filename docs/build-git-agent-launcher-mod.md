# Build the git-agent-launcher mod plugin

> Ships `kit/plugins/git-agent-launcher` 0.1.0, the kit's first mod plugin: a pane listing every git-agent skill and command where pressing an entry fills `/git-agent:<name>` into the prompt.

<!-- generated:start -->

**Status:** Shipped 2026-10-10 **Plan:** [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
**Type:** feature

## What shipped

- Created `kit/plugins/git-agent-launcher` as a standalone mod plugin: a Claude Code plugin whose `hooks/hooks.json` names a hooks module that draws a pane in the terminal.
- Shipped `hooks/register.tsx`: the mod module. The `/git-agent-launcher` command opens a `focus: true`, `closeOnEscape: true` pane listing every git-agent entry from `$.command.list()` (filtered on `plugin === 'git-agent'`), with digit hotkeys 1–9, descriptions wrapped to `bodyColumns`, and a press that stages `/git-agent:<name> ` in the prompt via `$.prompt.fill` — never runs the command.
- Added draft-stacking guard: before staging a fill, the pane drops a leading `/git-agent:<name> ` from the existing draft so a second press replaces rather than prepends.
- Added `hooks/register.test.ts`: unit tests for the pane rendering, fill logic, draft-stacking, and the Desktop `no_composer` fallback (toast only).
- Added `tests/plugins/test-mod-plugins.sh`: merge-gate checks that run `claude plugin validate --json` and fail on any error or on any warning other than `version: No version specified` (which the repo's no-version rule makes permanent).
- Added `docs/guides/how-to/git-agent-launcher.md`: user guide for the mod.
- Registered `git-agent-launcher` at 0.1.0 in `.claude-plugin/marketplace.json`.
- Updated `scripts/build-dist.mjs` to handle mod plugins (a `hooks/hooks.json` naming a module).
- Regenerated `README.md`'s Plugin Reference Table.

## Files changed

| Path | Role | Status |
| --- | --- | --- |
| `kit/plugins/git-agent-launcher/.claude-plugin/plugin.json` | Plugin manifest — name only, no version | Created |
| `kit/plugins/git-agent-launcher/hooks/hooks.json` | Mod manifest — names the hooks module | Created |
| `kit/plugins/git-agent-launcher/hooks/register.tsx` | Mod module — pane, fill, draft-stacking | Created |
| `kit/plugins/git-agent-launcher/hooks/register.test.ts` | Unit tests — pane, fill, Desktop fallback | Created |
| `kit/plugins/git-agent-launcher/README.md` | Plugin overview | Created |
| `kit/plugins/git-agent-launcher/CHANGELOG.md` | 0.1.0 entry | Created |
| `tests/plugins/test-mod-plugins.sh` | Merge-gate — validate mod structure | Created |
| `docs/guides/how-to/git-agent-launcher.md` | User guide | Created |
| `.claude-plugin/marketplace.json` | git-agent-launcher 0.1.0 registration | Modified |
| `scripts/build-dist.mjs` | Build tool — mod plugin support | Modified |
| `README.md` | Plugin Reference Table — regenerated | Modified |

## How it works

Mods are Claude Code plugins (requiring Claude Code 2.1.287+) whose `hooks/hooks.json` names a hooks module — a TypeScript/JavaScript file that can register commands, draw panes, and interact with the prompt, using the `$` API provided by the harness.

A Phase 0 spike measured the three risks before writing any committed file: `$.command.list()` returns all 13 git-agent entries in a predictable order with `plugin === 'git-agent'` set; `$.prompt.fill` returns `isFilled: true` in both terminal layouts; and focus returns to the prompt after a fill without the pane needing to close itself.

The mod registers the `/git-agent-launcher` command. When invoked, it calls `$.ui.open` to draw a pane, then renders each git-agent entry as a button with its description wrapped to `bodyColumns`. Pressing an entry calls `$.prompt.fill`, dropping any existing `/git-agent:` prefix from the draft first (the draft-stacking guard), so rapid successive presses replace rather than append.

On Desktop — where `$.ui` answers `refusal: 'no_composer'` — the fill is skipped and a `$.ui.toast` is shown instead, since `$.ui.copy` has no path on a remote surface.

Validation runs `claude plugin validate --json` and filters out the permanent `version: No version specified` warning (the repo's no-version rule means this warning is always expected). Any remaining error or warning fails the gate.

## How to use it

Install from the marketplace:
```
/plugin marketplace add shawn-sandy/agentics
/plugin install git-agent-launcher@agentics-kit
```

Invoke the pane:
```
/git-agent-launcher
```

Press a digit key (1–9) or navigate to an entry and press Enter to fill the corresponding `/git-agent:<name> ` command into the prompt. Add any arguments, then press Enter to run.

## Commit history

| SHA | Date | Subject |
| --- | --- | --- |
| `d9fdb0b` | 2026-10-10 | feat(git-agent-launcher): add the kit's first mod (0.1.0) (#648) |

<!-- generated:end -->

## References

- Plan: [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
- Changelog: [kit/plugins/git-agent-launcher/CHANGELOG.md](../kit/plugins/git-agent-launcher/CHANGELOG.md) — 0.1.0 entry
