# Bundle a plan and its related HTML into one hub artifact

> Add a `publish-hub` skill to plan-agent that bundles a plan and its related HTML files into a single self-contained hub artifact on claude.ai, published to a stable URL.

<!-- generated:start -->

**Status:** Shipped 2026-08-26 **Plan:** [add-publish-hub-skill.md](plans/add-publish-hub-skill.md)
**Type:** feature

## What shipped

- Added `build-plan-hub.mjs` bundler script that takes a spec and related HTML and emits one tabbed hub page with each document embedded in an `<iframe srcdoc>` panel
- Added `plan-agent-hub` bin wrapper enabling bare-name PATH invocation from skills
- Added `publish-hub` skill to plan-agent with a stable-URL republish loop and WebFetch verification
- Added `test-build-plan-hub.mjs` covering tabs, srcdoc escaping, size guard, and exit codes
- Bumped plan-agent from 9.7.1 to 9.8.0 (MINOR: new skill) and updated README and CHANGELOG

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/scripts/build-plan-hub.mjs` | Bundler: spec + related HTML → one tabbed hub page | Created |
| `kit/plugins/plan-agent/bin/plan-agent-hub` | Bare-name PATH wrapper for the bundler | Missing |
| `kit/plugins/plan-agent/skills/publish-hub/SKILL.md` | Publish workflow and republish loop | Created |
| `tests/plugins/test-build-plan-hub.mjs` | Bundler contract test: tabs, escaping, size guard, exit codes | Created |
| `.claude-plugin/marketplace.json` | plan-agent 9.7.1 → 9.8.0 | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.8.0 entry | Modified |
| `kit/plugins/plan-agent/README.md` | Components section gains publish-hub | Modified |
| `README.md` | Plugin Reference Table regenerated | Modified |

## How it works

The hub is a bundling problem: related HTML files (prototype, companion docs) cannot be embedded as artifact assets because the `assets` capability accepts only images/video/PDF/font/text — not HTML sub-pages. Instead, `build-plan-hub.mjs` reads the plan spec's frontmatter, renders the plan through `build-plan-html.mjs`, collects related HTML from the `prototype:` key and any `--extra` paths, and emits one self-contained tabbed shell with each document in an `<iframe srcdoc>` panel.

The bundler entity-escapes `&` and `"` in every srcdoc value to satisfy the HTML attribute parser, then checks the total output size against a cap (default 15 MB). If the cap is exceeded, it exits 1 naming the offending file so the skill can retry without it. The design canvas (`design:` frontmatter key) becomes an external-link tab rather than an embedded panel, since the artifact CSP blocks framing external URLs.

The `publish-hub` skill resolves the spec (from argument or interactive selection), runs the bundler via the `plan-agent-hub` wrapper, reads any existing `hub-artifact-url:` from the spec, and passes it as `url` on a republish so the same link is reused across runs. After publishing, it fetches the returned URL with WebFetch and asserts the page contains the plan title before reporting success.

The skill uses a separate `hub-artifact-url:` frontmatter key rather than sharing `artifact-url:` with `implementation-plan`. This additive key survives spec rebuilds — the renderer preserves unknown frontmatter keys — and prevents a plain plan republish from silently overwriting a hub that includes a prototype.

The bundler lives in plan-agent rather than artifact-tools because it imports `plan-spec.mjs` and `build-plan-html.mjs` from the same plugin; a cross-plugin file dependency would be worse than housing publish logic beside the renderer.

## How to use it

```text
/plan-agent:publish-hub [<path/to/spec.md>]
```

Run once to publish and record `hub-artifact-url:` in the spec frontmatter. Run again to republish to the same URL. On a size-cap failure, the skill reports which file was dropped and re-runs without it automatically.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-publish-hub-skill.md](plans/add-publish-hub-skill.md)
