# Make settings-sync back up what a restore actually needs, and stop committing when nothing changed

> Widen the settings-sync manifest to the four folders captured config already references, and commit only when something really changed.

<!-- generated:start -->

**Status:** Shipped 2026-09-04 **Plan:** [fix-settings-sync-coverage-gaps.md](plans/fix-settings-sync-coverage-gaps.md)
**Type:** fix

## What shipped

- Four new default targets: `~/.claude/agents/`, `output-styles/`, `scripts/`, and `reference/`, so a restore no longer points at folders the backup never copied.
- Corrected exclusion notes in the manifest, a documented `docs/` exclusion, and a note that `-L` flattens symlinked skills.
- `settings-backup` rewritten so `.settings-sync-meta.json` is written only after a real change is staged (`git diff --cached --quiet`); no-change runs append to a local, gitignored `.sync-log` and commit nothing.
- A Step 2 snippet untracks already-tracked files that are now ignored (`git ls-files -ci --exclude-standard`).
- Three shell tests, written red first: end-to-end backup, manifest target parity, and the commit-only-on-change snippet.
- Released as settings-sync 1.2.0 (minor, since the backup set grows). The restore skill needed no edit.

> See [settings-sync CHANGELOG v1.2.0](../kit/plugins/settings-sync/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/settings-sync/references/file-manifest.md` | Backup target manifest | Modified |
| `kit/plugins/settings-sync/skills/settings-backup/SKILL.md` | Skill instructions (Steps 2, 3, 5, 6) | Modified |
| `kit/plugins/settings-sync/README.md` | Backed-up table and wording | Modified |
| `kit/plugins/settings-sync/CHANGELOG.md` | 1.2.0 entry | Modified |
| `.claude-plugin/marketplace.json` | Version bump (now 1.3.1) | Modified |
| `tests/plugins/test-settings-backup-e2e.sh` | End-to-end test | Created |
| `tests/plugins/test-settings-sync-manifest-targets.sh` | Target-list parity test | Created |
| `tests/plugins/test-settings-backup-no-change-commit.sh` | Commit-snippet test | Created |

## How it works

The backup SKILL.md contains marker-labelled bash blocks (`**Copy the targets.**`, `**Commit only real changes.**`) that the tests extract and run against scratch repos, so the behaviours are exercised rather than grepped. Step 5 replaces separate rsync and cp blocks with one block that detects rsync; Steps 6 and 7 collapse into a single commit-only-on-change step.

The plan deliberately left out auto-memory, MCP server config, and the cutover of the audited machine's hand script, recording them as Next Steps. Later releases (1.3.0, 1.3.1) moved backups to per-machine branches; this doc covers only 1.2.0.

## How to use it

Existing backup and restore skills benefit automatically. Run:

```bash
bash tests/plugins/test-settings-backup-e2e.sh
bash tests/plugins/test-settings-sync-manifest-targets.sh
bash tests/plugins/test-settings-backup-no-change-commit.sh
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `cc28a20` | 2026-10-28 | fix(settings-sync): restore switches back to this machine's branch (1.3.1) (#665) |
| `2f8b101` | 2026-10-28 | fix(settings-sync): back up each machine to its own branch (1.3.0) (#662) |
| `a63d015` | 2026-09-04 | feat(settings-sync): back up what a restore needs and commit only on real change (1.2.0) (#624) |
| `28c3d70` | 2026-09-03 | fix(settings-sync): add marketplace step to install docs and stop false exec-bit failures (1.1.5) (#618) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [fix-settings-sync-coverage-gaps.md](plans/fix-settings-sync-coverage-gaps.md)
- Related docs: [fix-security-scrub-gaps.md](fix-security-scrub-gaps.md)
- Changelog: [settings-sync CHANGELOG](../kit/plugins/settings-sync/CHANGELOG.md)
