# Bundle a plan and its related HTML into one hub artifact

> Add a `publish-hub` skill to plan-agent that bundles a plan and its related HTML files into a single self-contained hub artifact on claude.ai.

<!-- generated:start -->

**Status:** Shipped 2026-08-30 **Plan:** [add-publish-hub-skill.md](plans/add-publish-hub-skill.md)
**Type:** feature

## What shipped

- A bundler script, `build-plan-hub.mjs`, that renders a plan spec and its related HTML (the `prototype:` frontmatter key plus `--extra` paths) into one tabbed page, each document in an `<iframe srcdoc>` panel. It escapes srcdoc values and enforces a size cap (default 15 MB, under the 16 MB artifact limit). The cap and escaping live in deterministic code rather than model output.
- A `publish-hub` skill that runs the bundler, publishes the page, and writes the returned URL back to the spec as `hub-artifact-url:`. A separate key keeps a plain plan republish from clobbering the hub's `artifact-url:`. Republishing reuses the stored URL.
- A contract test, `tests/plugins/test-build-plan-hub.mjs`, covering tabs, escaping, the size guard and exit codes.
- plan-agent version bump (9.7.1 to 9.8.0) with README entries for the new skill.
- The plan also specified a `bin/plan-agent-hub` wrapper. It was created with the feature, but a later change removed all `bin/` wrappers (see Files changed).

> See the plan-agent [CHANGELOG 9.8.0 entry](../kit/plugins/plan-agent/CHANGELOG.md) (2026-08-26) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/scripts/build-plan-hub.mjs` | Bundler: spec + related HTML into one tabbed hub page | Created |
| `kit/plugins/plan-agent/bin/plan-agent-hub` | Bare-name PATH wrapper for the bundler | Missing (the `bin/` directory was dropped in `02136c1d`) |
| `kit/plugins/plan-agent/skills/publish-hub/SKILL.md` | Skill instructions: publish workflow and republish loop | Created |
| `tests/plugins/test-build-plan-hub.mjs` | Bundler contract test | Created |
| `.claude-plugin/marketplace.json` | plan-agent version bump | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 9.8.0 entry | Modified |
| `kit/plugins/plan-agent/README.md` | Components section lists `publish-hub` | Modified |

## How it works

`kit/plugins/plan-agent/scripts/build-plan-hub.mjs` exports `DEFAULT_MAX_BYTES`, `escSrcdoc`, `tabLabel` and `buildHubHtml`. It takes a spec path, an output path, optional `--extra` files and `--max-bytes`. Per the plan, it reads frontmatter through the renderer's `plan-spec.mjs` parser and renders the plan through `build-plan-html.mjs`. It keeps publish logic beside the renderer rather than in a separate plugin. Every document, the plan included, is embedded whole in an `<iframe srcdoc>` so the plan's CSS and JS cannot collide with the shell or the prototype. The `design:` key becomes an external-link tab, because the artifact CSP blocks framing external URLs.

The plan called for a `bin/plan-agent-hub` wrapper, copied from the render wrapper, so skills could call the bundler by bare name. That wrapper no longer exists. Commit `02136c1d` ("drop bin/ wrappers so claude.ai installs all plugins") removed the `bin/` directory, so the skill's invocation path should be read from the current `SKILL.md`, not the plan.

`skills/publish-hub/SKILL.md` carries the plan-mode guard first, then the workflow: resolve the spec, build the hub into a scratch path, republish to the existing `hub-artifact-url:` when it parses as http(s), write the URL back, verify the fetched page contains the plan title, and report. On a size-cap exit it retries without the named file, and on publish failure it hands the HTML over as a file.

## How to use it

Skill `publish-hub` (frontmatter description: "Bundles a plan and its related HTML into one tabbed hub artifact. Publishes plan, prototype, and extras to one stable claude.ai URL. Use when asked to publish or share a plan hub."). Argument hint: `<plan.md> [--extra <path>]...` — omit the plan to pick from the plans directory.

```text
/plan-agent:publish-hub docs/plans/my-plan.md
/plan-agent:publish-hub docs/plans/my-plan.md --extra docs/notes.html
```

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `c16fe83f` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |
| `be304fd6` | 2026-08-26 | feat(plan-agent): publish-hub — bundle a plan and its related HTML into one hub artifact (9.8.0) (#603) |
| `6921758b` | 2026-08-26 | feat(plan-agent): add publish-hub skill bundling a plan and its related HTML into one artifact (9.8.0) |

<!-- generated:end -->

## References

- Plan: [add-publish-hub-skill.md](plans/add-publish-hub-skill.md)
- Changelog: [plan-agent CHANGELOG, 9.8.0](../kit/plugins/plan-agent/CHANGELOG.md)
