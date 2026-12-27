# Add publish-hub Skill

> Adds a `publish-hub` skill to plan-agent that bundles a plan and its related HTML files (prototype, companion pages) into a single tabbed hub artifact at a stable URL.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-publish-hub-skill.md](plans/add-publish-hub-skill.md)
**Type:** feature

## What shipped

- Added `skills/publish-hub/SKILL.md` to plan-agent that reads a plan's frontmatter (`prototype:`, `design:`, `--extra` paths) and bundles them into one `<iframe srcdoc>` tabbed artifact.
- Shipped the hub under a new `hub-artifact-url:` frontmatter key — separate from `artifact-url:` so a plain `implementation-plan` republish can never silently clobber the hub.
- Each embedded document (plan, prototype, companion pages) rides in an independent `<iframe srcdoc>` panel to keep CSS/JS isolated.
- Design canvas (`design:` key) becomes an external-link tab rather than an embedded iframe (artifact CSP blocks framing external URLs).
- Bumped plan-agent to include the new skill; updated `marketplace.json`.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/publish-hub/SKILL.md` | Skill instructions | Created |
| `.claude-plugin/marketplace.json` | Version bump | Modified |

## How it works

Plan artifacts are already published individually via `implementation-plan`. The gap was that a plan's prototype and companion HTML lived locally, unreachable from the shared plan URL. The `assets` capability is not available on this account, and assets accept only image/video/PDF/font/text — not HTML sub-pages.

The hub solves this as a bundling problem: one artifact page with a tab bar, each related document inlined as `<iframe srcdoc="...">`. Everything is inline, nothing external is fetched, so the strict artifact CSP is satisfied. A republish updates all tabs at the same URL.

The design canvas tab is rendered as an external link rather than an embedded frame because the artifact CSP blocks cross-origin framing and the canvas is already a live editor artifact — linking is more useful than a blocked frame.

## How to use it

```
/plan-agent:publish-hub docs/plans/my-plan.md
/plan-agent:publish-hub docs/plans/my-plan.md --extra docs/designs/my-spec.html
```

The hub URL is recorded as `hub-artifact-url:` in the plan's YAML frontmatter for stable republish across sessions.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-publish-hub-skill.md](plans/add-publish-hub-skill.md)
