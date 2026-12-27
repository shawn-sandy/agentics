# Make a plan and its prototype aware of each other

> A prototype knew which plan it came from, but the plan did not know the prototype existed; this puts a link on both ends and detects drift between them.

<!-- generated:start -->

**Status:** Shipped 2026-07-26 **Plan:** [add-prototype-plan-linking.md](plans/add-prototype-plan-linking.md)
**Type:** feature

## What shipped

- A durable data model in each prototype: `PROTOTYPE-SKELETON.html` gained a `<script type="application/json" id="proto-model">` block beside `#seed`, carrying `entity`, `fields`, `action`, and `successSignal` (Step 3 used to derive this model and then discard it).
- A pinned `proto-source` contract: on the plan path it is the repo-relative path of the plan's markdown spec; on the idea, image, and Figma paths it stays empty.
- A write-back in the `prototype` skill: before the prototype HTML is written, it adds single-line `prototype:` and `proto-model:` keys to the source plan's `.md` frontmatter (plan path only; a legacy HTML-only plan gets no spec created and a notice instead).
- Renderer support: a spec with a `prototype:` key renders a `<meta name="plan-prototype">` tag and a header link to the prototype; a spec without the key renders byte-identically to before.
- A prototype chip on the plans gallery card (a text span, not an anchor, since the whole card is already a link).
- A new hook, `check-prototype-drift.py`, registered in the PostToolUse dispatcher for prototype writes, that compares the prototype's model against its own table headers and form fields, and against the plan's `proto-model:`. It reports divergence naming both files and the field and always exits 0.
- Tests, README, CHANGELOG, and a 4.4.0 version bump (at the time).

Plan to prototype is regeneration; prototype to plan is detection. Full bidirectional sync was rejected because it would need an HTML-to-model parser over generated files.

> See [CHANGELOG 4.4.0](../kit/plugins/plan-agent/CHANGELOG.md) (heading "4.4.0 — A plan and its prototype know about each other") for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/prototype/reference/PROTOTYPE-SKELETON.html` | Prototype template with `#proto-model` block | Modified |
| `kit/plugins/plan-agent/skills/prototype/SKILL.md` | Skill instructions (`proto-source`, model serialization, write-back) | Modified |
| `scripts/lib/plan-shell.mjs` | Renderer shell source (`plan-prototype` meta, header link) | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Bundled copy | Modified (copy) |
| `scripts/build-plan-html.mjs` | Renderer source (threads `prototype`) | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Bundled copy | Modified (copy) |
| `kit/plugins/plan-agent/hooks/build-index.sh` | Plans gallery builder (prototype chip) | Modified |
| `scripts/build-plans-index.sh` | Copy of the index builder (byte-identical at inspection) | Modified (copy) |
| `docs/plans/build-index.sh` | Copy of the index builder (byte-identical at inspection) | Modified (copy) |
| `kit/plugins/plan-agent/hooks/check-prototype-drift.py` | Drift comparison hook | Created |
| `kit/plugins/plan-agent/hooks/dispatch.py` | PostToolUse fan-out (calls the drift check on prototype writes) | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin docs | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Release notes (4.4.0) | Modified |
| `.claude-plugin/marketplace.json` | Marketplace entry (4.3.1 → 4.4.0; value has since moved on) | Modified |
| `tests/plugins/test-prototype-plan-link.mjs` | Objective test | Created |
| `tests/plugins/test-prototype-drift.sh` | Drift-hook cases | Created |
| `tests/plugins/test-build-plan-html.mjs` | Back-compat case | Modified |

## How it works

In `kit/plugins/plan-agent/skills/prototype/SKILL.md`, `{{PROTO_MODEL}}` is the Step 3 model serialized as compact single-line JSON, with the same script-breakout escaping as `{{SEED_JSON}}` (HTML escaping would make `JSON.parse` fail). The write-back runs before the prototype HTML is written, resolving a plan `.html` input to its sibling `.md` by extension swap, and skips idea, image, and Figma inputs.

The renderer change is threaded through `scripts/build-plan-html.mjs` (reads the `prototype` key) and `scripts/lib/plan-shell.mjs` (`metaTags()` and `header()`), with byte-identical copies under `kit/plugins/plan-agent/scripts/`; a test asserts the parity. The plans-index builder exists in three copies (`kit/plugins/plan-agent/hooks/build-index.sh`, `scripts/build-plans-index.sh`, `docs/plans/build-index.sh`), which were still identical at inspection.

`kit/plugins/plan-agent/hooks/check-prototype-drift.py` reads the PostToolUse payload on stdin and runs two comparisons: the prototype's `#proto-model` against its own `<th>` headers and form field names, and against the `proto-model:` frontmatter of the plan its `proto-source` names. `dispatch.py` calls it in the prototype branch after the existing gallery rebuild, so no `hooks.json` change was needed.

Accepted limitations recorded in the plan: the check compares structure, not intent; detection runs one way only (a hand-edited plan `proto-model:` desyncs silently); and the frontmatter write-back has no concurrency protection. The plan verified the skill's own write-back manually, because a `SKILL.md` is instructions rather than executable code.

## How to use it

Activation (from the `description` field): "Generates a runnable static-HTML prototype from a plan, idea, or design. Produces one self-contained, framework-free clickable file under docs/prototypes/. Use when asked to prototype a mockup."

`argument-hint`: `<plan.html|plan.md | image | figma-url | one-line idea> [--from-prompt <path>]`

```text
/plan-agent:prototype docs/plans/my-plan.md     # writes prototype: and proto-model: into the plan, then the prototype
/plan-agent:prototype "a workout logger"        # idea path: no plan is touched
```

The drift check runs automatically on prototype writes. To test it: `bash tests/plugins/test-prototype-drift.sh` and `node tests/plugins/test-prototype-plan-link.mjs`.

## Commit history

The repository's available history begins on 2026-08-30, after this plan shipped (2026-07-26), so the plan's window returned no commits. The rows below are the only commits touching the plan, the prototype skill, the drift hook, and the new tests; none is the original implementing commit.

| SHA | Date | Subject |
| --- | ---- | ------- |
| `43d18eec` | 2026-10-31 | fix(plan-agent,social-media-tools): remove model pins from skills (9.22.0, 2.25.0) (#668) |
| `02136c1d` | 2026-10-26 | fix(marketplace): drop bin/ wrappers so claude.ai installs all plugins (#658) |
| `b208ab09` | 2026-09-04 | fix(plan-agent): stop the prototype store handing render() shapes it cannot walk (9.13.2) (#620) |
| `b8cfa1fd` | 2026-09-04 | fix(plan-agent): style header links as chips and refocus a leading select after submit (9.13.1) (#623) |
| `22e22800` | 2026-08-30 | fix(plan-agent): unbreak the build completion gate for artifact-only plans (9.10.1) (#610) |

<!-- generated:end -->

## References

- Plan: [add-prototype-plan-linking.md](plans/add-prototype-plan-linking.md)
- Related docs: none found
- Changelog: [plan-agent CHANGELOG 4.4.0](../kit/plugins/plan-agent/CHANGELOG.md)
