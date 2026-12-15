# Fix Security Scrub Gaps

> Closes four Tier 1 security holes in the sharing and backup pipelines: an unscrubbed `share-code` skill, a faulty Anthropic key pattern, a bypassed cancel gate in `share-project`, and a first-backup-only secret scan in `settings-backup`.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [fix-security-scrub-gaps.md](plans/fix-security-scrub-gaps.md)
**Type:** fix

## What shipped

- Added the security scrub gate (Phase 1d) to `social-media-tools/skills/share-code/SKILL.md`; added `Skill` to its `allowed-tools`.
- Fixed the `sk-` regex in `security-scrub/references/scrub-rules.md` and `security-scrub/SKILL.md` to `sk-[A-Za-z0-9-]{20,}` (was missing the hyphen, so `sk-ant-api03-…` keys scanned clean).
- Extended the HIGH-severity pattern table with new rows: `gho_`, `github_pat_`, `glpat-`, `sk_live_`, `AIza`, Slack webhooks; added a LOW email-PII row.
- Replaced `share-project`'s Phase 4 with the standard `GATE RESULT` block that stops on BLOCKED, CANCELLED, and missing results.
- Updated `settings-sync/skills/settings-backup/SKILL.md` to run the secret scan on every backup (not just the first) over every Step 3 source, logging matched pattern and file to `.sync-log` in routine mode.
- Bumped `social-media-tools` to 2.23.2 and `settings-sync` to 1.1.2.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/social-media-tools/skills/share-code/SKILL.md` | Adds security scrub gate | Modified |
| `kit/plugins/social-media-tools/skills/security-scrub/SKILL.md` | Fixes `sk-` pattern, adds new rows | Modified |
| `kit/plugins/social-media-tools/skills/security-scrub/references/scrub-rules.md` | Pattern table updates | Modified |
| `kit/plugins/social-media-tools/skills/share-project/SKILL.md` | Fixes cancel gate | Modified |
| `kit/plugins/settings-sync/skills/settings-backup/SKILL.md` | Runs scan on every backup | Modified |
| `.claude-plugin/marketplace.json` | Version bumps for both plugins | Modified |

## How it works

A full audit of the repo's plugins against agent-prompting security principles found four Tier 1 holes, all in the sharing and backup pipelines.

`share-code` was the only code-sharing skill with no scrub gate, making it the generic "share this" fallback with zero secret protection. The fix mirrors `share-selection`'s Phase 2 pattern exactly.

The `sk-` pattern omitted the hyphen character class: `sk-[A-Za-z0-9]{20,}` matches `skABC...` but not `sk-ant-api03-...`. Extending it to `sk-[A-Za-z0-9-]{20,}` and adding the new HIGH-severity rows covers the most common credential families that the previous version missed.

`share-project`'s Phase 4 branched on `SCRUB RESULT` text alone, which ignored the user pressing Cancel at the WARN prompt. The standard `GATE RESULT` block treats BLOCKED, CANCELLED, and absent results identically as stop conditions.

`settings-backup` gated its secret scan on "no prior commits" — meaning any secret added after the first backup would be pushed unattended forever. Running the scan on every backup closes this permanently.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [fix-security-scrub-gaps.md](plans/fix-security-scrub-gaps.md)
