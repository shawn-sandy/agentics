# Build git-agent Launcher Mod

> Ships `git-agent-launcher` 0.1.0 — the kit's first Claude Code mod — a clickable pane that lists every git-agent skill and command and fills the chosen one into the prompt.

<!-- generated:start -->

**Status:** Shipped 2026-10-10  **Plan:** [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
**Type:** feature

## What shipped

- Created `kit/plugins/git-agent-launcher/` as a standalone mod plugin: `plugin.json` (no `version` key), `hooks/hooks.json`, the mod's JavaScript module, `README.md`, and `CHANGELOG.md`.
- The mod registers a `/git-agent-launcher` command that opens a `focus: true` pane listing all 13 git-agent entries (8 skills, 5 commands); pressing an entry calls `$.prompt.fill` to stage `/git-agent:<name> ` in the prompt.
- A press never runs the command — it only stages the text so a misclick cannot accidentally commit or push.
- Registered `git-agent-launcher` 0.1.0 in `.claude-plugin/marketplace.json` with the `mod` tag.
- Added `tests/plugins/test-mod-plugins.sh` — validates that every marketplace-tagged `mod` plugin has a `hooks/hooks.json` with a `modules` array.
- Updated `tests/publish/test-no-ignored-plugin-files.sh` to allow the engine-generated `.claude-plugin/types/` folder.
- Added `tests/publish/test-dist-drops-mod-types.mjs` to ensure `build-dist.mjs` does not copy generated types into `dist/`.
- Shipped as PR #648.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent-launcher/plugin.json` | Plugin manifest (no version key) | Created |
| `kit/plugins/git-agent-launcher/hooks/hooks.json` | Mod hook registration | Created |
| `kit/plugins/git-agent-launcher/hooks/launcher.mjs` | Mod JavaScript module | Created |
| `kit/plugins/git-agent-launcher/README.md` | Plugin readme | Created |
| `kit/plugins/git-agent-launcher/CHANGELOG.md` | Changelog | Created |
| `.claude-plugin/marketplace.json` | Registers git-agent-launcher 0.1.0 | Modified |
| `tests/plugins/test-mod-plugins.sh` | Mod validation test | Created |
| `tests/publish/test-no-ignored-plugin-files.sh` | Allows generated types folder | Modified |
| `tests/publish/test-dist-drops-mod-types.mjs` | Dist DROP pattern test | Created |

## How it works

Mods are Claude Code plugins whose `hooks/hooks.json` names a `modules` array — JavaScript modules that can call the mod API (`$.command.*`, `$.ui.*`, `$.prompt.*`). `git-agent-launcher` registers one command (`/git-agent-launcher`) that uses `$.ui.open()` to open a `Pane` and `$.command.list()` to enumerate all entries where `plugin === 'git-agent'`. Each entry renders as a `Button` labeled with the command name and description; pressing it calls `$.prompt.fill('/git-agent:<name> ')` and the pane stays open for another selection.

A Phase 0 spike measured key behaviors before writing a single committed file: `$.command.list()` returns all 13 git-agent entries in a predictable order; `$.prompt.fill` works on both terminal and Desktop surfaces; focus returns to the prompt after a fill without needing `$.ui.close`; and duplicate fills prepend correctly when a draft already exists.

The `version` key intentionally lives only in `marketplace.json`, not in `plugin.json`, following the repo convention for relative-path plugins.

## How to use it

Install the `git-agent-launcher` plugin, then:

```
/git-agent-launcher    # open the launcher pane
```

Press any entry to stage it in the prompt. Type additional arguments, then press Enter to run.

Requires Claude Code 2.1.287+ for mod plugin support.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `d9fdb0b` | 2026-10-10 | feat(git-agent-launcher): add the kit's first mod (0.1.0) (#648) |

<!-- generated:end -->

## References

- Plan: [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
