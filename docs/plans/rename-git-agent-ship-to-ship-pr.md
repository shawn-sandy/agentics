---
status: completed
type: refactor
created: 2026-12-07
repo-name: agentics
artifact-url: https://claude.ai/artifact/Dim7SwLW9BXjVBJuTXQsBe
issue: https://github.com/shawn-sandy/agentics/issues/677
glance: Typing /ship should run one thing, not make the user pick between Claude Code's built-in and git-agent's skill. The rename is done when /git-agent:ship-pr runs the same guided flow and no live file still points at skills/ship/.
---

# Plan: Give git-agent's ship skill a name of its own

## Objective

Rename git-agent's `ship` skill to `ship-pr` (`/git-agent:ship-pr`) so it no longer collides with Claude Code's built-in `/ship`, without changing what the skill does.

## Context

Claude Code now ships a built-in `/ship` skill (listed as `ship-local (ship)`). git-agent's `ship` skill has the same bare name, so `/ship` is ambiguous and the wrong flow can start. The built-in also watches CI and never merges, while git-agent's stops after it opens the PR. Two different contracts under one name is the risk.

The skill is manual-invoke only (`disable-model-invocation: true`), so only typed invocations break. That makes this a breaking rename for anyone who types `/git-agent:ship`, and it gets a major version bump.

Siblings keep their names: `agent-ship`, `ship-bg`, `ship-autonomous`, and `ship-ci-bg` collide with nothing.

Historical records (`docs/plans/*`, `docs/guides/*` other than the live `docs/guides/how-to/` pages, `docs/artifacts/*`, `docs/media/*`, `docs/prompts/*`, `docs/proposals/*`, and existing CHANGELOG entries) describe the past under the old name and stay untouched.

## Decisions

- New name is `ship-pr`: it says what the skill produces (commit, push, PR) and sits next to `ship-autonomous`.
- Sibling names stay as they are: none of them collides with anything, and renaming them would break more invocations for no gain.
- Major bump to git-agent 5.0.0: the typed invocation `/git-agent:ship` stops resolving.
- History is not rewritten: plans, guides, artifacts, prompts, proposals, and old CHANGELOG entries keep the old name.
- Sample data in other plugins stays as is: `kit/plugins/memory-tools/skills/implementing-insights/references/insight-record.html` (an example record naming `skills/ship/SKILL.md`) and the `'ship'` entry in `kit/plugins/git-agent-launcher/hooks/register.test.ts` (a fixture pinned to git-agent 4.23.0's list) are illustrations, not live references. Editing either would force a version bump on a plugin this rename does not touch, so the grep checks below exclude the memory-tools file.
- The CHANGELOG entry follows git-agent's existing major-release shape (v4.0.0): a `### Changed` heading with a bullet that opens **Breaking:**, not a new `### Breaking` heading.

## Files

- kit/plugins/git-agent/skills/ship/ (deleted) — moved with `git mv`, references included
- kit/plugins/git-agent/skills/ship-pr/ (new) — the same skill under its new name
- kit/plugins/git-agent/skills/ship-pr/SKILL.md (modified) — `name: ship-pr`; self-references in prose
- kit/plugins/git-agent/skills/ship-pr/references/commit-message.md (modified) — "Step 3 of `ship`" → `ship-pr`
- kit/plugins/git-agent/skills/ship-pr/references/preflight-guards.md (modified) — "of `ship`" → `ship-pr`
- kit/plugins/git-agent/skills/ship-pr/references/sync-with-base.md (modified) — "of `ship`" → `ship-pr`
- kit/plugins/git-agent/skills/pr-agent/SKILL.md (modified) — `../ship/references/pr-body.md` path and the `ship` mention
- kit/plugins/git-agent/agents/agent-ship.md (modified) — "Mirrors the ship skill" and the foreground-skill mentions
- kit/plugins/git-agent/agents/agent-pr.md (modified) — "the ship skill's `references/pr-body.md`"
- kit/plugins/git-agent/README.md (modified) — skill bullet, table row, `### ship` heading, `/git-agent:ship`, prose mentions of the skill, the `ship/` folder in the directory tree
- README.md (modified) — git-agent skill table row and the `ship --no-review` mention
- .claude/skills/docs-sync/SKILL.md (modified) — `/git-agent:ship` → `/git-agent:ship-pr`
- tests/plugins/test-ship-preflight.sh (modified) — `skills/ship/` paths
- tests/plugins/test-ship-self-review.sh (modified) — `skills/ship/` paths
- tests/plugins/test-sync-with-base.sh (modified) — `skills/ship/` paths
- tests/plugins/test-commit-agent-lint-gate.sh (modified) — `skills/ship/references/lint-gate-block.md` path
- tests/plugins/test-exitplanmode-guard.sh (modified) — `git-agent/skills/ship/SKILL.md` entry
- tests/review-gates.test.mjs (modified) — `readPlugin('git-agent', 'skills', 'ship', ...)` path segments
- tests/plugins/test-skill-split-git-social.sh (modified) — found during build: six `$GA/ship/SKILL.md` and `{GA}/ship/SKILL.md` paths the step 5 grep missed; `verify.sh` failed on it until repointed
- docs/guides/how-to/git-agent.md (modified) — found in PR review: the live how-to page's `## ship` heading and `/git-agent:ship` command
- docs/guides/how-to/code-review.md (modified) — found in PR review: names pr-agent and ship-pr as callers of the reviewer agent
- .claude-plugin/marketplace.json (modified) — git-agent 4.25.0 → 5.0.0
- kit/plugins/git-agent/CHANGELOG.md (modified) — 5.0.0 entry with the migration line
- CHANGELOG.md (modified) — root entry for the rename

## Steps

1. [x] Run `git mv kit/plugins/git-agent/skills/ship kit/plugins/git-agent/skills/ship-pr`, then set `name: ship-pr` in its SKILL.md frontmatter. Why: the directory and the `name` key together decide the invocation `/git-agent:ship-pr`, and `git mv` keeps the file history attached. Verify: `ls kit/plugins/git-agent/skills/ship-pr/references` lists all seven reference files and `grep '^name:' kit/plugins/git-agent/skills/ship-pr/SKILL.md` prints `name: ship-pr`.
2. [x] Update self-references inside the renamed skill. Where prose names the skill as code (the word ship in backticks) in `references/commit-message.md` line 3, `preflight-guards.md` line 3, and `sync-with-base.md` line 3, change it to ship-pr in backticks. Leave the verb "ship" alone (for example "Nothing to ship", "never blocks the ship"). Why: the skill's own docs should name it the way users invoke it, and the verb is still correct English. Verify: `git grep -nF "$(printf '\140ship\140')" -- kit/plugins/git-agent/skills/ship-pr` returns nothing (printf emits the backtick-wrapped name).
3. [x] Update cross-references in git-agent: `pr-agent/SKILL.md` (the `../ship/references/pr-body.md` path becomes `../ship-pr/references/pr-body.md`, and its `ship` mention), `agents/agent-ship.md` (lines 7, 131, 139, 228), and `agents/agent-pr.md` (line 167). Why: pr-agent tells the model to open that relative path, so a stale path sends it to a file that no longer exists. Verify: `git grep -nE "\.\./ship/|the ship skill|foreground .?ship.? skill" -- kit/plugins/git-agent` returns nothing.
4. [x] Update the docs that name the invocation: in `kit/plugins/git-agent/README.md`, the table row at line 62 becomes `ship-pr` with `/git-agent:ship-pr`; the skill bullet at line 12, the `### ship` heading at line 140, the invocation at line 142, and the `ship/` folder in the directory tree at line 495 change; and the mentions at lines 24, 159, 206, 417, and 453 that refer to the skill change too. In the root `README.md`, change line 506 (`ship`, `ship --no-review`) and line 528 (the table row). In `.claude/skills/docs-sync/SKILL.md`, line 17 becomes `/git-agent:ship-pr`. Why: these are the places users learn what to type. Verify: `git grep -nE "git-agent:ship([^-]|$)|\| .ship. \||^### ship$|\*\*ship\*\*|── ship/|(^|[^-a-z])ship --no-review" -- README.md kit .claude ':!*CHANGELOG.md'` returns nothing, and lines 24, 159, 206, 417, and 453 of the git-agent README name `ship-pr` where they mean the skill.
5. [x] Repoint the six tests at the new path: the five scripts under `tests/plugins/` — `test-ship-preflight.sh`, `test-ship-self-review.sh`, `test-sync-with-base.sh` (including its `rel = skills/ship/SKILL.md` comparison), `test-commit-agent-lint-gate.sh`, and `test-exitplanmode-guard.sh` — at `skills/ship-pr/`, and `tests/review-gates.test.mjs` line 94, where `readPlugin('git-agent', 'skills', 'ship', 'references', 'self-review.md')` passes the path as separate segments (change `'ship'` to `'ship-pr'`). Keep the test filenames. Why: the tests read the skill by path, so they fail on missing files (and `tests/run-all.sh` runs every `*.test.mjs`, so a missed one fails `verify.sh`) until they are repointed, and renaming the test files themselves would be churn. Verify: `git grep -nE "skills/ship/|'skills', 'ship'" -- tests scripts` returns nothing, and all six tests exit 0.
6. [x] Bump git-agent to 5.0.0 in `.claude-plugin/marketplace.json`. Add a 5.0.0 entry to `kit/plugins/git-agent/CHANGELOG.md` under `### Changed`, as a bullet that opens **Breaking:**, carrying the migration line "`/git-agent:ship` is now `/git-agent:ship-pr`; agent-ship, ship-bg, ship-autonomous, and ship-ci-bg are unchanged". Add a matching root `CHANGELOG.md` entry. Why: CI fails a plugin change that does not raise the version, and a rename that breaks a typed command is a major change. Verify: `git fetch origin && BASE_REF=main node scripts/check-plugin-versions.mjs` exits 0.
7. [x] Run the merge gate with `bash scripts/verify.sh`. Why: verify.sh is the project's merge gate, and it already runs `node scripts/build-readme-table.mjs --check` (the README plugin table is generated) and `tests/run-all.sh`. Verify: it exits 0, with any `SKIP` lines recorded as skips.

## Tests

Tier 2 — This plan doesn't change application code
- Objective: `/git-agent:ship-pr` resolves to the renamed skill, and no live file still points at the old path. File: tests/plugins/test-ship-preflight.sh, tests/plugins/test-ship-self-review.sh, tests/plugins/test-sync-with-base.sh, tests/review-gates.test.mjs; Type: smoke; Asserts: the repointed tests read `skills/ship-pr/SKILL.md` and its references and pass, and `git grep -nE "skills/ship/|'skills', 'ship'" -- kit tests scripts .claude ':!kit/plugins/memory-tools/skills/implementing-insights/references/insight-record.html'` is empty; Run: `for t in ship-preflight ship-self-review sync-with-base commit-agent-lint-gate exitplanmode-guard; do bash tests/plugins/test-$t.sh || exit 1; done && node tests/review-gates.test.mjs`

## Acceptance Criteria

- [x] `kit/plugins/git-agent/skills/ship/` no longer exists and `kit/plugins/git-agent/skills/ship-pr/SKILL.md` carries `name: ship-pr`.
- [x] `git grep -nE "skills/ship/|'skills', 'ship'|git-agent:ship([^-]|$)" -- kit tests scripts .claude README.md ':!kit/plugins/memory-tools/skills/implementing-insights/references/insight-record.html'` returns nothing outside CHANGELOG files.
- [x] `agent-ship`, `ship-bg`, `ship-autonomous`, and `ship-ci-bg` keep their names and files unchanged apart from the prose references in step 3.
- [x] The six repointed tests (five scripts plus `tests/review-gates.test.mjs`) and `bash scripts/verify.sh` exit 0.
- [x] git-agent is 5.0.0 in marketplace.json, and both CHANGELOGs carry the migration line.
- [x] No file under `docs/plans/`, `docs/guides/` (except the two live `docs/guides/how-to/` pages above), `docs/artifacts/`, `docs/media/`, `docs/prompts/`, or `docs/proposals/` was edited except this plan, and no file under `kit/plugins/memory-tools/` or `kit/plugins/git-agent-launcher/` was edited.

## Verification

Load the plugin with `claude --plugin-dir ./kit/plugins/git-agent` and open the skill list. Confirm `git-agent:ship-pr` is listed, `git-agent:ship` is not, and `agent-ship` and the `ship-bg` and `ship-ci-bg` commands still appear. Type `/git-agent:ship-pr` on a clean tree and confirm it stops at the Step 1 guard with "Nothing to ship — working tree is clean." That proves the renamed skill loads and runs its own flow. Then run `bash scripts/verify.sh` and confirm it exits 0.

## Unresolved Questions

- Global CLAUDE.md still names `ship` — `~/.claude/CLAUDE.md` (outside this repo) lists it among the git-agent skills that exit plan mode.
  ```text
  Check ~/.claude/CLAUDE.md for references to git-agent's `ship` skill and recommend whether to change them to `ship-pr` now that git-agent 5.0.0 renamed it.
  ```
