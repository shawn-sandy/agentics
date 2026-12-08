# Replace Grep Drift Check

> Added a `--check` mode to `plan-agent-render` and replaced the brittle DOM grep verification with a deterministic render-output comparison — shipped as plan-agent 9.4.0.

<!-- generated:start -->

**Status:** Shipped 2026-08-14  **Plan:** [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
**Type:** feature

## What shipped

- `plan-agent-render` gained a `--check` flag that re-renders the plan to a temporary file and diffs it against the existing rendered output, exiting non-zero on any difference.
- The previous DOM grep verification (scanning the HTML output for expected strings) replaced with the deterministic render-diff check.
- CI and the `replace-review-team-with-workflow` skill updated to use `--check` after any plan write.
- Shipped as `plan-agent` 9.4.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------- |
| `kit/plugins/plan-agent/scripts/plan-agent-render` | `--check` mode added | Modified |
| `kit/plugins/plan-agent/skills/` | Skills updated to use `--check` | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | v9.4.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent version bump | Modified |

## How it works

The old DOM grep verification checked for specific strings in the rendered HTML output — for example, asserting that `## Step 1` was present and that `status: completed` appeared in the output. This approach had two failure modes: it passed on stale HTML (the strings were already there before the write) and it failed on legitimate reformatting (a heading that changed from `## Step 1` to `## 1. Step One`).

The `--check` mode instead re-renders the source plan file from scratch and diffs the result against the HTML on disk. If they match, the render is current; if they differ, the HTML is stale and needs to be regenerated. This is deterministic: the same source always produces the same output given the same render script.

The `--check` flag is now called by any skill that writes a plan file, as a post-write verification step. A non-zero exit causes the skill to report the drift and offer to re-render.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [replace-grep-drift-check.md](plans/replace-grep-drift-check.md)
