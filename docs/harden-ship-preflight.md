# Harden Ship Preflight

> Made `git-agent`'s pre-flight checks run all guards before reporting, added a worktree env-parity check, a browser availability probe, and a new external-blocker CI class — shipped as git-agent 4.17.0.

<!-- generated:start -->

**Status:** Shipped 2026-08-14  **Plan:** [harden-ship-preflight.md](plans/harden-ship-preflight.md)
**Type:** fix

## What shipped

- Pre-flight guards now all run before the final report is emitted — previously a single failing check would short-circuit and skip later guards, hiding multiple blockers.
- Added a worktree env-parity check that compares the worktree's Node/Python/tool versions against the CI environment spec, flagging divergence before a push.
- Added a browser availability probe that verifies Playwright and the Chromium binary are reachable, preventing silent failures in skills that drive the browser.
- Introduced an `external-blocker` CI class covering quota blocks, rate limits, and infrastructure outages — distinct from genuine test failures and treated accordingly in the report.
- Shipped as `git-agent` 4.17.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/git-agent/skills/ship/` | Pre-flight orchestration | Modified |
| `kit/plugins/git-agent/CHANGELOG.md` | v4.17.0 entry | Modified |
| `.claude-plugin/marketplace.json` | git-agent version bump | Modified |

## How it works

The pre-flight skill previously returned as soon as any guard failed. This meant that a stale branch, a missing env variable, and a quota-blocked CI run would all look identical from the outside — the report would name whichever check happened to run first. The fix runs every guard unconditionally and collects results, then renders a single report covering all findings.

The worktree env-parity check shells out to `node --version`, `python --version`, and any other tool named in the project's `.tool-versions` or similar spec file, then compares each against the value recorded in the CI environment matrix. A mismatch is reported as a warning rather than a hard blocker, since local version drift is common and usually harmless — but it explains CI failures that look environmental.

The browser availability probe runs `playwright install --dry-run chromium` (or equivalent) and checks whether the binary at `/opt/pw-browsers/chromium` is executable. Skills that call `chromium.launch()` fail silently when the binary is missing; this probe surfaces the gap before the push.

The `external-blocker` class is applied by the billing-block detection logic introduced in `harden-review-gates`: when a CI run matches the quota-exhaustion signature, the preflight report labels it `EXTERNAL-BLOCKER` rather than `FAIL`, preventing the ship skill from treating infrastructure issues as code defects.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [harden-ship-preflight.md](plans/harden-ship-preflight.md)
- Related: [harden-review-gates.md](harden-review-gates.md)
