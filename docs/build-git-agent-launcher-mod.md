# Build the git-agent-launcher mod plugin

> Ship `kit/plugins/git-agent-launcher` 0.1.0: a Claude Code mod whose `/git-agent-launcher` command opens a pane of git-agent skills and commands.

<!-- generated:start -->

**Status:** Shipped 2026-10-10 **Plan:** [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
**Type:** feature

## What shipped

- A standalone mod plugin, `git-agent-launcher` 0.1.0, registered in `.claude-plugin/marketplace.json` (one plugin per mod keeps the Claude Code 2.1.287 floor away from git-agent users).
- A `/git-agent-launcher` command that opens a focused pane listing every git-agent entry with its description, with digit hotkeys on the first nine.
- Fill-not-run presses: a press stages `/git-agent:<name> ` in the prompt and keeps any typed draft, so a misclick cannot commit or push.
- A text-listing fallback for surfaces that draw no pane (`claude -p`, VS Code chat panel), and an install-hint line when no git-agent entries exist.
- A regression suite in `hooks/register.test.ts` run on terminal and desktop surfaces (the plan called for six cases; the shipped CHANGELOG records fifteen after review fixes).
- Merge-gate wiring via `tests/plugins/test-mod-plugins.sh` rather than a `scripts/verify.sh` stage (that file caps repo-specific stages and is duplicated in a skill asset).
- Tooling changes: `scripts/build-readme-table.mjs` counts `hooks/hooks.json` modules as a `mod` component; `scripts/build-dist.mjs` drops the engine-laid `.claude-plugin/types/`, pinned by `tests/publish/test-dist-drops-mod-types.mjs`.
- Phase 0 findings were recorded in the plan: `plugin === 'git-agent'` is set on every entry, so the name-prefix fallback was dropped; a fill hands focus back, so the pane does not self-close; Desktop accepts the fill.

> See [CHANGELOG v0.1.0](../kit/plugins/git-agent-launcher/CHANGELOG.md) for the
> authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent-launcher/.claude-plugin/plugin.json` | Plugin manifest (no version key) | Created |
| `kit/plugins/git-agent-launcher/hooks/hooks.json` | Names the hooks module `./register.tsx` | Created |
| `kit/plugins/git-agent-launcher/hooks/register.tsx` | Command registration, pane, fill-on-press | Created |
| `kit/plugins/git-agent-launcher/hooks/register.test.ts` | Regression cases for both surfaces | Created |
| `kit/plugins/git-agent-launcher/README.md` | Floor, prerequisite, install, trust contract | Created |
| `kit/plugins/git-agent-launcher/CHANGELOG.md` | 0.1.0 entry | Created |
| `kit/plugins/git-agent-launcher/tsconfig.json` | Engine tsconfig for the laid types | Created |
| `tests/plugins/test-mod-plugins.sh` | Validate and test every mod plugin | Created |
| `tests/publish/test-dist-drops-mod-types.mjs` | Pins the build-dist drop of `.claude-plugin/types/` | Created |
| `tests/publish/test-no-ignored-plugin-files.sh` | Allows the engine-laid types folder | Modified |
| `tests/run-all.sh` | Reports `SKIP (<reason>)` tests as skips | Modified |
| `scripts/build-readme-table.mjs` | Counts mod components | Modified |
| `scripts/build-dist.mjs` | Drops engine-laid types | Modified |
| `docs/guides/how-to/git-agent-launcher.md` | How-to guide | Created |
| `kit/plugins/README.md` | Plugin listing | Modified |
| `.claude-plugin/marketplace.json` | Registers the plugin | Modified |

`README.md`, `CLAUDE.md` and root `CHANGELOG.md` were also in the plan's file list but were not individually re-inspected here.

## How it works

Phase 0 was a throwaway spike run under a real `claude --plugin-dir` session. It established that `$.command.list()` returns the 13 git-agent entries as `git-agent:<name>` with `plugin: 'git-agent'` set, that `$.prompt.fill` works in the terminal (and later on Desktop), and that focus returns to the prompt after a fill.

`hooks/hooks.json` holds `{ "modules": ["./register.tsx"] }`; all mod code sits under `hooks/` because `scripts/build-dist.mjs` copies only KEEP-listed paths. In `hooks/register.tsx`, `session.start` registers the `git-agent-launcher` command, and `command.run` opens a pane with `focus: true` and `closeOnEscape: true`, or returns a text listing when the pane is not placed.

On `ui.render` the pane filters the command list to git-agent entries and draws a `Button` plus a dimmed description per entry. A press reads the prompt draft, drops a previously staged `/git-agent:<name> ` prefix (added after Phase 0 to stop stacking), and fills the new command ahead of the draft. A refused fill raises a toast. Per the plan's findings, drawing surfaces are tracked through `session.attach`/`session.detach` so a session with no client gets the text listing (added in review).

Mod checks run through `tests/plugins/test-mod-plugins.sh`, auto-discovered by `tests/run-all.sh`, which `scripts/verify.sh` already runs. The script runs `claude plugin validate --json` (failing on any error or any warning besides the missing version) and `claude plugin test`, and skips below CLI 2.1.287. Divergence from plan: validation uses `--json` rather than `--strict`, since repo policy forbids a `version` in `plugin.json`.

## How to use it

Requires Claude Code 2.1.287+ and git-agent. Install with `/plugin install git-agent-launcher@agentics-kit`, then run `/git-agent-launcher` and press an entry (or digits 1-9). The prompt is filled with `/git-agent:<name> `; type any arguments and press Enter to run it. See `kit/plugins/git-agent-launcher/README.md` and `docs/guides/how-to/git-agent-launcher.md`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `d9fdb0ba` | 2026-10-10 | feat(git-agent-launcher): add the kit's first mod (0.1.0) (#648) |

<!-- generated:end -->

## References

- Plan: [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
- Related docs: `docs/guides/how-to/git-agent-launcher.md`
- Changelog: [kit/plugins/git-agent-launcher/CHANGELOG.md](../kit/plugins/git-agent-launcher/CHANGELOG.md)
