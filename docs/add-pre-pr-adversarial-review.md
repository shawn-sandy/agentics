# Add Pre-PR Adversarial Review

> Every git-agent flow that opens a PR runs a single-pass adversarial review of the branch diff before `gh pr create` — fresh-context subagent in interactive skills, inline cold re-read in background agents.

<!-- generated:start -->

**Status:** Shipped 2026-08-19 **Plan:** [add-pre-pr-adversarial-review](plans/add-pre-pr-adversarial-review.md)
**Type:** feature

## What shipped

- Added Step 4.7 to `skills/pr-agent/SKILL.md` spawning a review subagent (`code-review:agent-code-reviewer` else `general-purpose`); confirmed findings become a `fix:` commit + re-push; unconfirmed ones go in `## Review Notes` in the PR body.
- Upgraded `skills/ship/SKILL.md` Step 4.5 from a four-check inline list to subagent dispatch; extracted the six-point checklist into a new `references/self-review.md`.
- Updated `skills/ship-autonomous/SKILL.md` to inherit Step 4.7 through its `pr-agent` delegation, naming the adversarial review in Step 4 without duplicating it.
- Added the inline report-only variant to `agents/agent-pr.md` and `agents/agent-ship.md` (no Agent tool, `disallowedTools` denies edits; proven secret stops flow and is never named in a PR body).
- Bumped git-agent to 4.19.3 in marketplace.json with a matching CHANGELOG entry.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/git-agent/skills/pr-agent/SKILL.md` | Interactive PR skill — Step 4.7 review subagent | Modified |
| `kit/plugins/git-agent/skills/ship/SKILL.md` | Interactive ship skill — Step 4.5 upgrade | Modified |
| `kit/plugins/git-agent/skills/ship/references/self-review.md` | Six-point adversarial checklist | Created |
| `kit/plugins/git-agent/skills/ship-autonomous/SKILL.md` | Background ship — inherits review via pr-agent | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |

## How it works

The 2026-08 usage analysis identified bots-as-QA as the top friction: first implementations shipped with provable defects (no-op edits, vacuous test assertions, self-introduced regressions, unsafe auth/role/key lookups) caught only by PR review bots at 2–6 rounds per PR. The root cause is that the author of a diff is the worst-placed reviewer of it — knowing what an edit was meant to do makes a no-op read like a fix.

The fix is a single-pass review that runs in a context with no memory of the implementation, against a shared six-point checklist in `references/self-review.md`. Interactive skills (`pr-agent`, `ship`) spawn a subagent via the `Agent` tool, which creates a fresh context window; confirmed findings become a `fix:` commit and re-push (post-push only, never amend). Background agents (`agent-pr.md`, `agent-ship.md`) cannot use the `Agent` tool, so they perform an inline cold re-read of `git diff <base>...HEAD` against the same checklist and record findings in `## Review Notes`.

The review is always a single pass. No flow loops it — one review per PR is the point. `ship-autonomous` inherits the review through its delegation to `pr-agent` rather than duplicating it, which is correct because the core SKILL.md was at the 600-word progressive-disclosure ceiling.

A proven secret stops the flow and is never named in a PR body — the agent records that a secret was found and the PR is blocked, without echoing the value.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-pre-pr-adversarial-review](plans/add-pre-pr-adversarial-review.md)
