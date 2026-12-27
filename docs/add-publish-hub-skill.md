# Bundle a plan and its related HTML into one hub artifact

> Add a `publish-hub` skill to plan-agent that bundles a plan and its related HTML files into a single self-contained hub artifact on claude.ai.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-publish-hub-skill.md](plans/add-publish-hub-skill.md)
**Type:** feature

## What shipped

- A `publish-hub` skill in plan-agent that bundles a plan spec and its related HTML (the `prototype:` file, `--extra` pages) into one tabbed artifact (a single stable URL beats N cross-linked artifacts).
- A bundler script, `build-plan-hub.mjs`, that renders the plan, embeds each document in an `<iframe srcdoc>` panel, escapes `&` and `"`, and exits 1 naming the file when output exceeds a 15 MB cap (entity-escaping and the size guard belong in deterministic code, not model output).
- A separate `hub-artifact-url:` frontmatter key so a plain plan republish never clobbers the hub's URL.
- The `design:` canvas as an external-link tab rather than an embedded one (the artifact CSP blocks framing external URLs).
- A bundler contract test, `tests/plugins/test-build-plan-hub.mjs`, covering tabs, escaping, the size guard, and exit codes.
- A `plan-agent` 9.8.0 version bump, CHANGELOG entry, and README/skill-listing updates.
- The planned `bin/plan-agent-hub` wrapper was created but has since been removed (see Files changed).

> See [CHANGELOG v9.8.0](../kit/plugins/plan-agent/CHANGELOG.md#980--publish-hub-bundles-a-plan-and-its-related-html-into-one-artifact-2026-08-26) for the authoritative feature list.

## Files changed

| Path                                                   | Role                                              | Status  |
| ------------------------------------------------------ | ------------------------------------------------- | ------- |
| `kit/plugins/plan-agent/scripts/build-plan-hub.mjs`    | Bundler: spec + related HTML to one tabbed page   | Created |
| `kit/plugins/plan-agent/bin/plan-agent-hub`            | Bare-name PATH wrapper for the bundler            | Missing |
| `kit/plugins/plan-agent/skills/publish-hub/SKILL.md`   | Skill instructions: publish and republish loop    | Created |
| `tests/plugins/test-build-plan-hub.mjs`                | Bundler contract test                             | Created |
| `kit/plugins/plan-agent/CHANGELOG.md`                  | 9.8.0 entry                                       | Modified |
| `kit/plugins/plan-agent/README.md`                     | Components section                                | Modified |
| `README.md`                                            | Generated Plugin Reference Table lists `publish-hub` | Modified |

`bin/plan-agent-hub` is absent: commit `02136c1` ("drop bin/ wrappers so claude.ai installs all plugins") deleted it.

## How it works

`kit/plugins/plan-agent/scripts/build-plan-hub.mjs` exports `buildHubHtml({ title, docs, designUrl })`, `escSrcdoc`, `tabLabel`, and `DEFAULT_MAX_BYTES` (15 MB, under the 16 MB artifact limit). It parses the spec's frontmatter, renders the plan, collects the `prototype:` file plus any `--extra` paths, and emits one theme-aware tab shell with each document in an `<iframe srcdoc>` (the plan tab first). Every document, plan included, is isolated so the plan's CSS and JS never collide with the shell or the prototype.

The skill `kit/plugins/plan-agent/skills/publish-hub/SKILL.md` (activation: plan-mode guard first, then resolve the spec from an argument or by asking) builds the hub into the scratchpad, republishes to the URL stored in `hub-artifact-url:` when it parses as a valid http(s) URL, writes the returned URL back to the spec, and verifies the published page contains the plan title. On a size-cap exit it retries without the named file and reports the drop; on publish failure it delivers the HTML as a file instead of reporting an unreturned URL.

The plan originally specified a `bin/plan-agent-hub` wrapper so skills could call the bundler by bare name. That divergence is the only one found: the wrapper shipped in 9.8.0 and was later removed in the marketplace-wide bin cleanup.

## How to use it

Skill description: "Bundles a plan and its related HTML into one tabbed hub artifact. Publishes plan, prototype, and extras to one stable claude.ai URL. Use when asked to publish or share a plan hub."

```text
/plan-agent:publish-hub docs/plans/add-dark-mode-toggle.md
/plan-agent:publish-hub docs/plans/add-dark-mode-toggle.md --extra docs/explainer.html
```

Argument hint: `<plan.md> [--extra <path>]... - omit the plan to pick from the plans directory`.

## Commit history

| SHA       | Date       | Subject                                                                        |
| --------- | ---------- | ------------------------------------------------------------------------------ |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `c16fe83` | 2026-10-13 | feat(plan-agent): live UI previews inside plan pages (9.20.0) (#651)           |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

The windowed query (2026-08-26 to 2026-08-26) returned nothing, so this is the unwindowed history of the plan file and its primary shipped files (shared files such as CHANGELOG and README omitted as noise).

<!-- generated:end -->

## References

- Plan: [add-publish-hub-skill.md](plans/add-publish-hub-skill.md)
- Related docs: none found
- Changelog: [plan-agent 9.8.0](../kit/plugins/plan-agent/CHANGELOG.md#980--publish-hub-bundles-a-plan-and-its-related-html-into-one-artifact-2026-08-26)
