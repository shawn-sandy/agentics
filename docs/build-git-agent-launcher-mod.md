# Build the git-agent-launcher mod plugin

> Ship `git-agent-launcher` 0.1.0: a Claude Code mod whose command opens a pane listing every git-agent skill, where pressing an entry fills the command into the prompt.

<!-- generated:start -->

**Status:** Shipped 2026-10-09 **Plan:** [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
**Type:** feature

## What shipped

- Added `kit/plugins/git-agent-launcher` 0.1.0 — the kit's first mod plugin
- `/git-agent-launcher` command opens a focused pane listing all 13 git-agent skills and commands with digit hotkeys 1–9
- Pressing an entry fills `/git-agent:<name> ` into the prompt (never runs it), preserving any existing draft text
- Text-listing fallback for headless and non-drawing surfaces (`claude -p`, VS Code chat panel)
- Toast notification when `$.prompt.fill` cannot stage the text
- `tests/plugins/test-mod-plugins.sh` — merge-gate runner that validates and tests every mod plugin, skipping below CLI 2.1.287
- `docs/guides/how-to/git-agent-launcher.md` — user-facing how-to guide
- Registered in `.claude-plugin/marketplace.json` at 0.1.0 with tags `mod`, `launcher`, `pane`, `git-agent`
- `scripts/build-readme-table.mjs` updated to count `hooks/hooks.json` modules as a `mod` component
- `scripts/build-dist.mjs` updated to drop engine-laid `.claude-plugin/types/` from dist builds
- `tests/publish/test-dist-drops-mod-types.mjs` — pins the build-dist drop of `.claude-plugin/types/`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent-launcher/.claude-plugin/plugin.json` | Plugin manifest (no version key) | Created |
| `kit/plugins/git-agent-launcher/hooks/hooks.json` | Mod entry point declaring `register.tsx` | Created |
| `kit/plugins/git-agent-launcher/hooks/register.tsx` | Command registration, pane render, fill-on-press | Created |
| `kit/plugins/git-agent-launcher/hooks/register.test.ts` | Six regression cases on terminal and desktop surfaces | Created |
| `kit/plugins/git-agent-launcher/README.md` | Floor, prerequisite, install, trust contract | Created |
| `kit/plugins/git-agent-launcher/CHANGELOG.md` | 0.1.0 entry | Created |
| `kit/plugins/git-agent-launcher/tsconfig.json` | Engine tsconfig extending `.claude-plugin/types/` | Created |
| `tests/plugins/test-mod-plugins.sh` | Validate + test every mod plugin | Created |
| `tests/publish/test-dist-drops-mod-types.mjs` | Pins build-dist drop of engine-laid types | Created |
| `docs/guides/how-to/git-agent-launcher.md` | How-to guide | Created |
| `.claude-plugin/marketplace.json` | Plugin registered at 0.1.0 | Modified |
| `scripts/build-readme-table.mjs` | Counts hooks modules as `mod` component | Modified |
| `scripts/build-dist.mjs` | Drops `.claude-plugin/types/` from dist | Modified |
| `tests/publish/test-no-ignored-plugin-files.sh` | Allows engine-laid `.claude-plugin/types/` | Modified |
| `tests/run-all.sh` | Reports SKIP-first-line tests as skips, not passes | Modified |
| `README.md` | Generated table row, floor notes updated | Modified |
| `CLAUDE.md` | Floor note for mod plugins (2.1.287+) | Modified |
| `kit/plugins/README.md` | Plugin listed | Modified |
| `CHANGELOG.md` | Unreleased/Added entry | Modified |

## How it works

**Phase 0 — Spike.** Before any committed file existed, a throwaway launcher plugin was scaffolded in the session scratchpad to measure two unknowns: the exact format of `$.command.list()` output for git-agent's 13 entries, and whether `$.prompt.fill` works on the Desktop Code surface. The probe confirmed that all 13 entries carry `plugin: 'git-agent'` (making a name-prefix fallback unnecessary), that fill works on both terminal and Desktop, and that focus returns to the prompt after a fill without the pane needing to close itself.

**Phase 1 — Mod and tests.** `kit/plugins/git-agent-launcher/.claude-plugin/plugin.json` holds the manifest with no `version` key (the marketplace carries the version). `hooks/hooks.json` declares `{ "modules": ["./register.tsx"] }`. `register.tsx` registers `/git-agent-launcher` on `session.start`, opens a `focus: true`, `closeOnEscape: true` pane on `command.run`, and renders one `Button` row per git-agent entry with digit hotkeys 1–9. On press it reads the current draft via `$.prompt.read()` and calls `$.prompt.fill({ text: '/git-agent:<name> ' + draft, mode: 'replace' })`, stripping any leading `/git-agent:...` prefix first to prevent stacking. When `isPlaced` is false it returns a text listing of all 13 entries instead of drawing the pane.

**Phase 2 — Tooling and docs.** `tests/plugins/test-mod-plugins.sh` auto-discovers every `kit/plugins/*/hooks/hooks.json` that declares `modules`, runs `claude plugin validate --json` (failing on errors or on warnings other than the mandated missing-version one), and runs `claude plugin test`. When the CLI is absent or older than 2.1.287 it prints `SKIP (claude < 2.1.287)` and exits 0. `scripts/build-readme-table.mjs` was extended to count each `modules` entry as a `mod` component. `docs/guides/how-to/git-agent-launcher.md` documents install, usage, and fallback behaviour. Floor notes were added to `README.md` and `CLAUDE.md` noting that mod plugins require Claude Code 2.1.287+.

**Phase 3 — Release and engine-type fix.** During dogfood, loading the mod with `claude --plugin-dir` caused the engine to write API types into `kit/plugins/git-agent-launcher/.claude-plugin/types/`. Two follow-on fixes were needed: `test-no-ignored-plugin-files.sh` now allows that folder (as it already allows `__pycache__`), and `build-dist.mjs` gained a DROP pattern so the folder is not copied into `dist/`, pinned by `tests/publish/test-dist-drops-mod-types.mjs`.

## How to use it

Install the plugin:

```text
/plugin install git-agent-launcher@agentics-kit
```

Open the launcher in any terminal session:

```text
/git-agent-launcher
```

Press an entry (or use digit hotkeys 1–9) to stage its command in the prompt. Type arguments after the staged text, then press Enter to run. The pane stays open for another press. Press Escape to close it.

On surfaces that cannot draw a pane (VS Code chat panel, `claude -p`), running `/git-agent-launcher` returns a plain-text list of all 13 git-agent entries instead.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `d9fdb0b` | 2026-10-10 | feat(git-agent-launcher): add the kit's first mod (0.1.0) (#648) |

<!-- generated:end -->

## References

- Plan: [build-git-agent-launcher-mod.md](plans/build-git-agent-launcher-mod.md)
