# Create the artifact-tools plugin — publish diffs, sessions, and plans as claude.ai artifacts

> Ship a new `artifact-tools` plugin with `diff-artifact`, `session-artifact`, and `plan-artifact` skills that publish branch diffs, session recaps, and plans as claude.ai artifact pages.

<!-- generated:start -->

**Status:** Shipped 2026-07-14 **Plan:** [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
**Type:** feature

## What shipped

- A new plugin at `kit/plugins/artifact-tools/` with manifest, README, and CHANGELOG (manifest carries no `version` key, since the version lives only in `marketplace.json`).
- `diff-artifact`: turns a branch diff, commit range, or PR into one self-contained annotated HTML page, gated by `social-media-tools:security-scrub`.
- `session-artifact`: session recap built from a transcript via a bundled `export_session.py` (no install-order dependency on `social-media-tools`).
- `plan-artifact`: publishes and republishes plan HTML, reading and writing `artifact-url:` in the sibling `.md` spec frontmatter so later sessions update the same page.
- Local-HTML fallback when publishing is unavailable.
- Marketplace registration at 1.0.0 and a structural smoke test.

> See [CHANGELOG 1.0.0](../kit/plugins/artifact-tools/CHANGELOG.md#100---2026-07-14) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/.claude-plugin/plugin.json` | Plugin manifest | Created |
| `kit/plugins/artifact-tools/README.md` | Plugin overview | Created |
| `kit/plugins/artifact-tools/CHANGELOG.md` | Release notes (1.0.0 entry) | Created |
| `kit/plugins/artifact-tools/skills/diff-artifact/SKILL.md` | Skill instructions | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/SKILL.md` | Skill instructions | Created |
| `kit/plugins/artifact-tools/skills/session-artifact/scripts/export_session.py` | Bundled transcript extractor | Created |
| `kit/plugins/artifact-tools/skills/plan-artifact/SKILL.md` | Skill instructions | Created |
| `.claude-plugin/marketplace.json` | Marketplace entry (artifact-tools now at 1.13.1) | Modified |
| `tests/plugins/test-artifact-tools.sh` | Structural smoke test | Created |

## How it works

Each skill is a `SKILL.md` with `name`, a short description, and `allowed-tools` covering the deferred `Artifact` tool. The manifest at `.claude-plugin/plugin.json` omits `version` so the `marketplace.json` value is authoritative.

`diff-artifact` resolves a diff source (branch vs default, a range, or a PR via `gh pr diff`), runs the security scrub as a hard gate, builds one inlined HTML page (Artifacts enforce a strict CSP and a size cap), and publishes. If publishing fails it saves local HTML and reports the path.

`session-artifact` locates the session transcript, runs the bundled `scripts/export_session.py`, and writes a recap. `plan-artifact` takes plan-agent's already self-contained HTML and passes the recorded `artifact-url:` to the `Artifact` tool's `url` parameter so republishing hits the same page; first publish writes the URL back.

Later releases changed this surface (e.g. titles and recap commands, see related docs); the plan describes the 1.0.0 state.

## How to use it

```text
claude --plugin-dir ./kit/plugins/artifact-tools
/artifact-tools:diff-artifact
/artifact-tools:session-artifact
/artifact-tools:plan-artifact
```

Smoke test: `bash tests/plugins/test-artifact-tools.sh`.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `02136c1` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Checkout is a shallow clone (50 commits visible), so original implementation commits predating the cutoff are not listed; `88a686a` is a bulk commit that touched the plan file, not the feature itself._

<!-- generated:end -->

## References

- Plan: [create-artifact-tools-plugin.md](plans/create-artifact-tools-plugin.md)
- Related docs: [fix-artifact-title-mechanism.md](fix-artifact-title-mechanism.md), [extract-recap-command-core.md](extract-recap-command-core.md)
- Changelog: [artifact-tools CHANGELOG](../kit/plugins/artifact-tools/CHANGELOG.md)
