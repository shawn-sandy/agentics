# Changelog

## v1.3.2 — 2026-12-26 — Files with possible secrets stay out of the backup

### Fixed

- **Routine mode no longer commits a file it flagged.** A secret-pattern match
  was logged to `.sync-log` and then committed and pushed anyway. The scan now
  runs on the copied files and holds back each match: a tracked file keeps its
  last committed version, a new one is left out. The report and `.sync-log`
  name the file and line numbers, never the value. Pinned by
  `tests/plugins/test-settings-backup-secret-holdback.sh`.
- **An unpushed commit with a match stops the push.** The push now scans every
  commit that has not reached `origin`, such as one stranded by a rejected push.
  "Include them" exempts only the approved files' current content; if that
  push fails, later runs stay blocked until you run a backup and approve again.
- **A scan that cannot read a file or commit stops the run** instead of
  treating it as clean.
- **A match in a hand-added repo entry stops the run.** The entry is not a
  backup target, so it is left in place and nothing is committed.
- **A copy committed by an earlier run is reported, not rewritten.** If it
  matches too, the report says `ALREADY COMMITTED`: rotate the secret.
- **Narrower patterns, since a match now blocks a file.** Token prefixes need a
  token-length tail (`task-management` no longer matches `sk-`), and a long
  base64 string counts only when assigned to a name containing `secret`,
  `token`, `password`, or `api_key`. A long value with no such name is no longer
  matched. `sk_live_` keys, which `sk-` never matched, are listed.

- **Restore no longer deletes or overwrites a held-back file.** The backup has
  no copy of it, or only an older clean one, so mirroring removed or replaced
  the newer local value. Restore now keeps any local file that matches the same
  patterns and differs from the backup, and says so in the preview and report.
  Pinned by `tests/plugins/test-settings-restore-keeps-held-back.sh`. Update
  the plugin on each machine you restore on.

### Note

A `settings.json` that holds a secret is now kept whole, so none of the
backup's settings reach it. Move the secret out of the file to sync it again.

## v1.3.1 — 2026-10-28 — Restore returns to this machine's branch

### Fixed

- **Restore no longer leaves the clone on another machine's branch.** Step 2
  checks out the chosen machine's branch, and restore stopped there. The
  first real cross-Mac restore then had that Mac's session-end backup
  script — which commits to whatever is checked out — push its own settings
  over the source Mac's branch as a fast-forward, so nothing rejected it. The
  new `**Switch back to this machine's branch.**` block returns the clone to
  the branch it claimed (`git config settings-sync.branch`) once Step 7 has
  verified the copy; a clone that has never backed up claims nothing and
  stays put. Pinned by `tests/plugins/test-settings-restore-machine-branch.sh`.

## v1.3.0 — 2026-10-28 — One branch per machine

### Upgrade note

Update the plugin on **every** machine that backs up to the repo. Each
machine's first 1.3.0 run creates and pushes its own `machines/<name>` branch
— even a run with nothing new to commit, so commits a rejected 1.2 push left
stranded reach `origin` too. `master` stays as frozen 1.2 history: nothing
deletes or rewrites it, and plain git still reaches it. A machine still on 1.2
keeps writing `master`; nothing is lost, but its backups land on a machine
branch only after it updates.

### Fixed

- **Two machines no longer overwrite each other.** Step 5 mirrors `~/.claude/`
  into the repo, so with one shared branch the repo only ever held the last
  machine to run — one real handoff commit swapped every
  `/Users/<one-user>/...` permission rule for the other machine's. Backups now
  go to `machines/<machine>`, one writer per branch.
- **The second machine no longer stalls for good.** The backup never pulled,
  so a machine whose clone fell behind committed on a stale base, had its push
  rejected as non-fast-forward, and then committed locally on every scheduled
  run without pushing again. With one writer per branch a push cannot conflict,
  and the new `**Push the machine branch.**` block runs on every run, not only
  after a commit. A rejection there can only mean two clones share a name, so
  the run stops with a message naming the `"machine"` key instead of offering
  a pull; it never merges, rebases, or renames.
- **A second machine with the same name cannot take a branch over.** The
  clone that creates `machines/<machine>` records it in its own
  `git config settings-sync.branch`. A branch that already exists but was not
  created by this clone — a fresh clone on a Mac with the same default
  hostname, or a restore of another machine's branch followed by a backup
  under the same name — stops the run before anything is committed, instead
  of fast-forwarding onto the other machine's history. A re-cloned repo on the
  same machine claims its branch once with the command the message prints.
- **A machine branch drops folders the machine does not have.** The copy
  block removed a single-file target missing locally but left a missing
  folder in place, so a branch created from `master` or from a restored
  machine's branch kept that branch's `commands/` or `agents/`. Missing
  folders are now removed too, and so is `settings.local.json` when this
  machine has not opted in.
- **The copy block works under zsh.** It looped over `for f in $files`, and
  zsh — the Bash tool's shell on macOS — does not split an unquoted string,
  so the block copied nothing and reported success. It now loops over literal
  word lists; `test-settings-backup-two-machines.sh` runs the blocks under zsh
  wherever zsh exists.
- **A hand-edited machine branch has a way back.** Editing a machine's branch
  on github.com or from another clone made that machine's every push fail.
  The rejection message now names that case and the one realign command the
  user runs to recover, which the two-machine test exercises.

### Added

- **`"machine"` in `~/.claude/settings-sync.json`.** The new
  `**Resolve the machine name.**` block reads it, or derives it once from
  `hostname -s` and saves it — macOS renames a Mac over a name clash, so the
  live hostname is not stable. Anything outside `^[a-z0-9][a-z0-9-]{0,62}$`
  stops the backup before a git command runs. `settings-sync.json` is now
  listed as excluded in `references/file-manifest.md`.
- **Restore asks which machine to restore.** It lists the `machines/*`
  branches newest first (never the frozen `master`), recommends this machine's
  own name, and checks out the choice. A repo with no machine branch restores
  its checked-out branch as 1.2 did, except that `settings.json` is merged
  (below). Restore never writes `"machine"`.
- **Restore keeps this machine's `permissions` and `autoMode`.** Of the 24
  `settings.json` keys in two real machines' backups, only these held
  machine-specific home paths, so restore merges `settings.json` through `jq`
  instead of copying it: every other key comes from the backup, these two from
  the local file, and a key this machine lacks stays absent. A machine with no
  `settings.json` gets the backup's file unchanged; a missing `jq`, invalid
  JSON, or an empty backup file skips the entry and leaves the local file
  untouched. The preview compares against the merged file and says when the
  backup's rules are not applied; the verify step compares the restored file
  with the merge computed before the write. Restore only lists branch names
  that match the machine pattern.
- Tests: `test-settings-backup-two-machines.sh` (two fake machines alternate
  against one bare remote using the skill's own blocks),
  `test-settings-backup-machine-name.sh`,
  `test-settings-restore-machine-branch.sh`, and
  `test-settings-restore-keep-permissions.sh`.

## v1.2.0 — 2026-09-04 — Back up what a restore needs, commit only real changes

### Added

- **Four new default targets: `agents/`, `output-styles/`, `scripts/`,
  `reference/`.** A coverage audit compared the manifest against a real
  `~/.claude/` and found the files already captured pointing at folders never
  copied: `settings.json` names an `outputStyle` that lives in
  `output-styles/`, its SessionEnd hook runs a script in `scripts/`,
  `CLAUDE.md` links files in `reference/`, and `agents/` holds the user's
  subagents. A restore from that backup looked complete and was not — the
  restored style did not exist and the restored hook pointed at a missing
  file. All four are now in `references/file-manifest.md`, the Step 3 list,
  the copy block, and the stray-entries detector, pinned to each other by
  `tests/plugins/test-settings-sync-manifest-targets.sh`. `settings-restore`
  needs no change: it restores every repo-root entry it finds.
- **Step 2 untracks files the ignore rules already cover.** An ignore rule
  never untracks a file that is already in git, so the four `.pyc` files
  committed before `__pycache__/` was ignored rode along in the real repo
  indefinitely. The new `**Ignore rules and already-tracked files.**` block
  appends any missing rule to `.gitignore`, then runs
  `git ls-files -ci --exclude-standard` through `git rm --cached`, which
  handles `__pycache__/`, `.sync-log`, and any rule added later in one line.
  Working files are untouched.

### Changed

- **A no-change run no longer commits.** Steps 6 and 7 wrote
  `.settings-sync-meta.json` with a fresh timestamp and only then asked
  whether anything had changed, so the answer was always yes: 4,477 of one
  real repo's 4,601 commits changed nothing but that timestamp, and the
  no-change branch committed a timestamped `.sync-log` line on top. The two
  steps are now one `**Commit only real changes.**` block that stages, tests
  `git diff --cached --quiet`, and writes the metadata only inside the
  real-change branch. `.sync-log` is gitignored and stays a local audit trail.
  Pinned by `tests/plugins/test-settings-backup-no-change-commit.sh` (the
  metadata timestamp survives a no-change run) and
  `tests/plugins/test-settings-backup-e2e.sh` (two runs against a fake home
  produce one commit).
- **The copy step is one bash block under `**Copy the targets.**`.** It
  detects rsync, copies the three single files and eight directories with the
  existing `-aL` / `--delete` semantics or the `cp` fallback, honours
  `includeLocalSettings`, quotes every path, and removes single-file targets
  that no longer exist locally — so the e2e test can run the skill's real
  commands instead of a paraphrase.

### Fixed

- **Manifest notes were wrong.** `agents/` was filed under task state, and
  `projects/` claimed memory "lives with each project" when auto-memory lives
  under `~/.claude/projects/*/memory/`. Both notes are corrected; `docs/`,
  `GITHUB_COMMANDS.md`, and the per-project `.claude/launch.json` are now
  listed as excluded with their reasons, and Copy behavior says that a
  symlinked skill folder comes back as a real folder the skills CLI must
  re-link.

---

## v1.1.5 — 2026-09-03 — Fresh-machine install steps and exec-bit false failures

### Fixed

- **README omitted the marketplace step.** The Installation section gave only
  `/plugin install settings-sync@agentics-kit`; on a machine that has never
  added the `agentics-kit` marketplace that command fails and tells you to
  update the marketplace, which is the wrong advice. The section now leads with
  `/plugin marketplace add shawn-sandy/agentics`, and the new-machine section
  says to install the plugin before asking for a restore — without it there is
  no skill to run and the request has nothing to act on.
- **Restore Step 7 reported false failures on interpreter-run hooks.** The
  execute-bit check was a blanket `find ~/.claude/hooks -type f ! -perm -u+x`,
  so a hook invoked as `python3 hook.py` — never executable, in the backup or
  anywhere — was a `FAILED` entry and a perfect restore was reported
  INCOMPLETE. The check now lists the files that are executable in the backup
  and reports only those that are not executable locally. Pinned by
  `tests/plugins/test-settings-restore-exec-bits.sh`, which runs the skill's
  own snippet against a fixture.
- **Backup never surfaced repo-root entries that are no longer targets.** A
  `plans/` directory left by an older version sat in a real backup for six
  weeks: nothing in the skill prunes or mentions root entries outside the
  Step 3 list, and `settings-restore` copies every root entry it finds, so the
  stale directory would have come back on every new machine. Step 5 now lists
  every root entry that is neither a target nor a control file, and Step 8
  reports them under `Not a backup target (left in repo):`. Nothing is deleted
  — a hand-added entry is deliberate; the user removes it or adds it to the
  manifest. Pinned by `tests/plugins/test-settings-backup-stale-entries.sh`.

---

## v1.1.4 — 2026-08-17 — Plan-mode guard on backup and restore

### Changed

- **`settings-backup` and `settings-restore` carry the plan-mode guard.** Both
  skills run `rm -rf`/`rsync --delete` semantics but had no Step 0 exit from
  plan mode, so a plan-mode invocation could stall or narrate the mutation
  instead of performing it. Each now opens with the verbatim guard line
  required by `plugin-patterns.md`, lists `ToolSearch, ExitPlanMode` in
  `allowed-tools`, and is enforced by the WRITE_HEAVY manifest in
  `tests/plugins/test-exitplanmode-guard.sh`. Flagged in the 2026-08-17 audit.

---

## v1.1.3 — 2026-08-17 — Restore is verified, not assumed

### Changed

- **`settings-restore` gains Step 7 — Verify the restore.** The skill
  overwrites `~/.claude/` with `rm -rf`/`rsync --delete` semantics but
  reported "Restored: N files" from the planning step, never from
  re-comparison — a failed rsync entry, a `cp` error that scrolled past, or a
  hook script restored without its execute bit read as a complete restore.
  The new gate re-runs the Step 4 comparison for every restored entry
  (files via `diff -q`, directories via the same find-based classification),
  requires everything to compare identical, and explicitly checks
  `~/.claude/hooks` for lost execute bits (non-executable hooks are silently
  inert). The report is reachable only through the gate: failures lead with
  `Restore INCOMPLETE — verification failed for <n> of <total> entries.` and
  success says "restored and verified" with counts from verified results
  only.

---

## v1.1.2 — 2026-08-17 — Secret scan on every backup

### Security

- **The backup secret scan runs on every backup, not just the first.** It was
  gated on "repo has no prior commits", so a token added to `settings.json` (or
  a hook script) after the initial commit was pushed unattended on every
  subsequent routine run with no scan and no warning. The scan now covers every
  source in the Step 3 file list on every run, its pattern list is extended
  (GitHub fine-grained PATs, GitLab, Stripe, Google, Slack webhooks), and in
  routine mode the `.sync-log` entry records the matched pattern and file path
  so an exposure is discoverable rather than silent.

---

## v1.1.1 — 2026-08-12 — Fix 1.1.0 release defects and harden the clone path

### Fixed

- **Changelog structure.** The 1.1.0 entry absorbed v1.0.2's heading, leaving a
  duplicate `### Fixed` section and erasing the v1.0.2 release. Heading restored.
- **Root README plugin inventory** regenerated — it still advertised 1.0.2 after
  the 1.1.0 bump.
- **Restore's deletion warning is now built from the same dynamic list Step 6
  copies.** It named only `rules/`, `commands/`, and `skills/`, so `hooks/` —
  and any other directory in the backup — could be `--delete`d without ever
  appearing in the confirmation preview.

### Security

- `http://` clone URLs are rejected unless the user explicitly confirms.
  Restored `hooks/` scripts execute on next start, so plaintext transport is a
  code-injection path, not just an eavesdropping one.
- Clone URLs are redacted once at parse time and the redacted form is used in
  every diagnostic and `.sync-log` entry; the original reaches `git clone` only.
  A token embedded in the URL was otherwise echoed verbatim — not just by clone
  failures but by the "directory already exists" error, which fires before any
  clone is attempted. Redaction is scoped to the authority, so an `@` in a path
  or query is left alone.
- Repo entry names are validated as plain relative names before they reach
  `rm -rf` or `rsync --delete`.

---

## v1.1.0 — 2026-08-12 — Restore onto a new machine

### Added

- `settings-restore` accepts a **clone URL** as well as a local path. On a new
  machine — where no local backup repo exists — the URL is cloned to
  `~/.claude-settings-backup` and restored from there. Previously the skill
  hard-stopped, since all three resolution paths required an existing local repo.
- `~/.claude/hooks/` is now a default backup target. `settings.json` references
  hook scripts by path, so restoring settings without them left every hook
  pointing at a missing file.
- `__pycache__/` added to the `.gitignore` rules. Backup now appends missing
  rules to an existing `.gitignore` rather than only writing one when absent —
  every pre-`hooks/` repo already has the file, so a create-only check would
  have committed `hooks/__pycache__`.

### Changed

- `settings-restore` builds its file list from the repo root (minus `.git/`,
  `.gitignore`, `.sync-log`, and `.settings-sync-meta.json`) instead of a
  hardcoded six-target list. Whatever is in the backup now comes back, so the
  two skills can no longer drift apart. Verified against a real backup repo
  where the old list stranded four directories: `plans/`, `reference/`,
  `scripts/`, and `vscode/`.

### Fixed

- The "not a git repo" error no longer suggests running `settings-backup` to
  recover. On a new machine that would have overwritten the remote backup with
  an empty local config.

---

## v1.0.2 — 2026-06-05 — Use portable plugin-dir path in README

### Fixed

- `README.md`: local-development example now uses the repo-relative `./kit/plugins/settings-sync` path instead of an author-specific home directory.

---

## v1.0.1 — README: sync usage documentation with current skill behavior

- Updated README.md to accurately reflect current plugin capabilities, component inventory, and usage patterns.

## 1.0.0 (2026-05-18)

- Initial release
- `settings-backup` skill: back up Claude Code settings to a dedicated git repo
- `settings-restore` skill: restore settings from a backup repo
- Routine-compatible backup (no interactive prompts when repo path is configured)
- rsync with cp fallback for portability
- Secret scanning before first commit
- Sync log for no-change audit trail
- Metadata file (`.settings-sync-meta.json`) with hostname and timestamps
- `settings.local.json` excluded by default (opt-in via config)
