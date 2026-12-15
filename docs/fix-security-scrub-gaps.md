# Fix Security Scrub Gaps

> Close four Tier 1 scrub-coverage holes: unscrubbed `share-code`, a hyphen-less `sk-` pattern that misses Anthropic keys, `share-project`'s bypass of the Cancel gate, and `settings-backup`'s first-backup-only secret scan.

<!-- generated:start -->

**Status:** Shipped 2026-08-17 **Plan:** [fix-security-scrub-gaps.md](plans/fix-security-scrub-gaps.md)
**Type:** fix

## What shipped

- `share-code/SKILL.md` now runs `social-media-tools:security-scrub` as a blocking gate (Phase 1d); `Skill` added to `allowed-tools`
- `security-scrub/references/scrub-rules.md` and `security-scrub/SKILL.md` Step 2 mirror list updated: `sk-` pattern fixed to `sk-[A-Za-z0-9-]{20,}` (now catches `sk-ant-api03-…`); new HIGH rows for `gho_`, `github_pat_`, `glpat-`, `sk_live_`, `AIza`, Slack webhooks; new LOW email-PII row
- `share-project/SKILL.md` Phase 4 replaced with a standard `GATE RESULT` block that STOPs on BLOCKED, CANCELLED, or missing result
- `settings-backup/SKILL.md` now runs the secret scan on every backup over every Step 3 source, with matched pattern and file logged to `.sync-log` in routine mode
- social-media-tools bumped to 2.23.2; settings-sync bumped to 1.1.2
- `tests/plugins/test-scrub-patterns.sh` — 29-check test asserting each HIGH pattern matches a canonical fake secret

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/social-media-tools/skills/share-code/SKILL.md` | Added security-scrub gate (Phase 1d) | Modified |
| `kit/plugins/social-media-tools/skills/security-scrub/references/scrub-rules.md` | Fixed `sk-` pattern, new HIGH and LOW rows | Modified |
| `kit/plugins/social-media-tools/skills/security-scrub/SKILL.md` | Step 2 mirror list updated to match rules | Modified |
| `kit/plugins/social-media-tools/skills/share-project/SKILL.md` | Phase 4 replaced with GATE RESULT block | Modified |
| `kit/plugins/settings-sync/skills/settings-backup/SKILL.md` | Scan on every backup, `.sync-log` logging | Modified |
| `.claude-plugin/marketplace.json` | social-media-tools 2.23.2, settings-sync 1.1.2 | Modified |
| `kit/plugins/social-media-tools/CHANGELOG.md` | 2.23.2 entry | Modified |
| `kit/plugins/settings-sync/CHANGELOG.md` | 1.1.2 entry | Modified |
| `tests/plugins/test-scrub-patterns.sh` | 29-check pattern and gate test | Created |

## How it works

**`share-code` scrub gate.** `share-code` was the one code-sharing skill with no scrub — and also the generic "share this" fallback route. Phase 1d was added to mirror `share-selection` Phase 2: invoke `social-media-tools:security-scrub` and check the `GATE RESULT` before proceeding. `Skill` was added to `allowed-tools` to permit the invocation.

**`sk-` pattern fix.** The old pattern `sk-[A-Za-z0-9]{20,}` required no hyphens and therefore missed real Anthropic keys of the form `sk-ant-api03-…`. The fix adds `-` to the character class: `sk-[A-Za-z0-9-]{20,}`. The test file includes a regression canary that proves the hyphen-less pattern misses `sk-ant` keys while the fixed pattern matches. Five additional HIGH-severity rows were added for common token formats, plus a LOW row for email PII.

**`share-project` cancel bypass.** The original Phase 4 branched on the raw `SCRUB RESULT` string, which ignored the user's Cancel at the WARN gate. The replacement uses the standard `GATE RESULT` block that STOPs on BLOCKED, CANCELLED, or a missing result — the same gate all other sharing skills use.

**`settings-backup` continuous scan.** The secret scan was previously gated on "no prior commits", meaning it ran only on the very first backup from a fresh machine. The fix runs the scan on every backup over every Step 3 source file and logs any matched pattern and file to `.sync-log` in routine (non-interactive) mode so the scan results persist without blocking the backup.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [fix-security-scrub-gaps.md](plans/fix-security-scrub-gaps.md)
