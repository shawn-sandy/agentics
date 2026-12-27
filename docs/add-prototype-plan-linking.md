# Add Prototype-Plan Linking

> Adds bidirectional plan-prototype linking with drift detection, so a plan page and its design prototype stay connected and warn when one has changed without the other.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-prototype-plan-linking.md](plans/add-prototype-plan-linking.md)
**Type:** feature

## What shipped

- Added `PROTOTYPE-SKELETON.html` — the template for prototype HTML artifacts that includes the link-back metadata block.
- Updated `prototype/SKILL.md` to write the plan link into the prototype's `<meta>` block when a plan file is associated.
- Updated `plan-shell.mjs` (both `scripts/` and plugin copies) to embed the prototype URL in the plan's frontmatter as `prototype-url`.
- Updated `build-plan-html.mjs` (both copies) to render a prototype link badge in the plan HTML when `prototype-url` is set.
- Added `hooks/check-prototype-drift.py` — a `PreToolUse` hook that warns when a plan and its linked prototype have diverging modification timestamps beyond a configured threshold.
- Updated `hooks/dispatch.py` to register the drift hook.
- Added `tests/plugins/test-prototype-plan-link.mjs` and `tests/prototype-drift.sh` for end-to-end coverage.
- Shipped as plan-agent 4.4.0.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/PROTOTYPE-SKELETON.html` | Prototype HTML template | Created |
| `kit/plugins/plan-agent/skills/prototype/SKILL.md` | Prototype skill — writes plan link | Modified |
| `kit/plugins/plan-agent/scripts/plan-shell.mjs` | Embeds prototype URL in plan frontmatter | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Renders prototype link badge | Modified |
| `kit/plugins/plan-agent/hooks/check-prototype-drift.py` | Drift detection hook | Created |
| `kit/plugins/plan-agent/hooks/dispatch.py` | Hook registration | Modified |
| `tests/plugins/test-prototype-plan-link.mjs` | Link round-trip tests | Created |
| `tests/prototype-drift.sh` | Drift detection test | Created |
| `.claude-plugin/marketplace.json` | Version bump to plan-agent 4.4.0 | Modified |

## How it works

When a user runs `prototype` against a plan file, the skill writes the plan file path into the prototype's `<meta name="plan-source">` block. Conversely, `plan-shell.mjs` gains a `--link-prototype <url>` flag that stores the prototype's Artifact URL in the plan's YAML frontmatter as `prototype-url`. This creates a bidirectional record: each artifact knows where the other lives.

`build-plan-html.mjs` reads `prototype-url` from frontmatter and renders a "View Prototype" badge in the plan HTML so reviewers can jump directly to the live design.

The drift detection hook (`check-prototype-drift.py`) fires on `PreToolUse` events when the tool being called is `Artifact` or `Write` — i.e., when either artifact is about to be modified. It compares the `mtime` of the plan file against the prototype's last-published timestamp (read from the plan frontmatter). If the gap exceeds the configured threshold (default 7 days), it emits a warning: "Plan and prototype may have drifted — consider updating both."

## How to use it

```
/plan-agent:prototype docs/plans/my-plan.md   # auto-links plan on first run
```

After linking, a "View Prototype" badge appears in the plan HTML. The drift hook runs silently in the background and warns when the two artifacts fall out of sync.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-prototype-plan-linking.md](plans/add-prototype-plan-linking.md)
