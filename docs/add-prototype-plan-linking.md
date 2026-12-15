# Make a plan and its prototype aware of each other

> Give every plan a back-link to its prototype, persist the prototype's derived data model in both files, and add a PostToolUse hook that flags when a prototype has drifted from its own model or its plan's copy.

<!-- generated:start -->

**Status:** Shipped 2026-07-26 **Plan:** [add-prototype-plan-linking](plans/add-prototype-plan-linking.md)
**Type:** feature

## What shipped

- Added `<script type="application/json" id="proto-model">{{PROTO_MODEL}}</script>` to `PROTOTYPE-SKELETON.html` for the derived data model.
- Pinned the `{{SOURCE_PLAN}}` contract in `skills/prototype/SKILL.md`: on the plan path it is the repo-relative path of the plan's `.md` spec; empty on idea/image/Figma paths.
- Extended Step 5 to substitute `{{PROTO_MODEL}}` with the Step 3 model serialized as compact single-line JSON (`entity`, `fields`, `action`, `successSignal`), using the same script-breakout escaping rule as `{{SEED_JSON}}`.
- Added a write-back step to the prototype skill that writes `prototype: docs/prototypes/<slug>.html` and `proto-model: <compact JSON>` into the source plan's `.md` frontmatter; skips gracefully for legacy HTML plans with no sibling `.md`.
- Threaded `prototype` through the renderer (`build-plan-html.mjs`, `plan-shell.mjs`) to emit a `<meta name="plan-prototype">` tag and a visible "View prototype" header anchor; re-copied both sources to the plugin bundle.
- Added a prototype chip to the plans gallery card in all three byte-identical copies of the index builder; kept it a non-anchor span since the card is already wrapped in `<a class="gallery-card">`.
- Written `hooks/check-prototype-drift.py`: compares the prototype's `#proto-model` field names against its own `<th>` headers and form field names (self-consistency), and against the `proto-model:` frontmatter of its owning plan (cross-file consistency); always exits 0.
- Registered the drift hook in `hooks/dispatch.py` inside the `is_prototype` branch after the index rebuild.
- Added `tests/plugins/test-prototype-plan-link.mjs`, `tests/plugins/test-prototype-drift.sh`; extended `tests/plugins/test-build-plan-html.mjs`.
- Bumped plan-agent to 4.4.0 with a matching CHANGELOG entry.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/prototype/reference/PROTOTYPE-SKELETON.html` | Prototype HTML skeleton | Modified |
| `kit/plugins/plan-agent/skills/prototype/SKILL.md` | Skill definition — `proto-source` format, model serialization, write-back | Modified |
| `scripts/lib/plan-shell.mjs` | `plan-prototype` meta tag and header link | Modified |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Byte-identical copy | Modified |
| `scripts/build-plan-html.mjs` | Thread `prototype` frontmatter into metaTags and header | Modified |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/hooks/build-index.sh` | Prototype chip on plans gallery card | Modified |
| `scripts/build-plans-index.sh` | Byte-identical copy | Modified |
| `docs/plans/build-index.sh` | Byte-identical copy | Modified |
| `kit/plugins/plan-agent/hooks/check-prototype-drift.py` | Drift comparison hook | Created |
| `kit/plugins/plan-agent/hooks/dispatch.py` | Fan out to drift check on prototype writes | Modified |
| `kit/plugins/plan-agent/README.md` | Plugin documentation | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | Plugin changelog | Modified |
| `.claude-plugin/marketplace.json` | Plugin version registry | Modified |
| `tests/plugins/test-prototype-plan-link.mjs` | Renderer and gallery smoke test | Created |
| `tests/plugins/test-prototype-drift.sh` | Drift-hook unit tests | Created |
| `tests/plugins/test-build-plan-html.mjs` | Back-compat case | Modified |

## How it works

The `/plan-agent:prototype` skill previously stamped `<meta name="proto-source">` into every prototype, and the gallery showed "from `<plan>`" on its card. The link was one-directional — a plan had no way to know a prototype existed. The deeper gap was that the two artifacts shared no machine-readable model: Step 3 derived entity, fields, primary action, and success signal, then discarded them once the skeleton was filled.

Full bidirectional sync was rejected because plans are markdown-source plus rendered HTML while prototypes have no spec file — the HTML is the source. Propagating a prototype edit back into plan prose would need an HTML-to-model parser over generated files. The design is narrower: **plan to prototype is regeneration** (re-run the skill, which is deterministic), **prototype to plan is detection** (compare two JSON blobs).

The data model is serialized as compact single-line JSON using the same script-breakout escaping rule already in place for `{{SEED_JSON}}` — a raw `</script>` inside the JSON would end the script element. The write-back step resolves the plan-path input's `.html` to its sibling `.md` by extension swap and writes `prototype:` and `proto-model:` as single-line frontmatter keys. The frontmatter parser is a naive line scanner, so an embedded newline or bare `---` would silently truncate the block; the skill enforces single-line output. For legacy HTML plans with no `.md` sibling, the prototype is still generated and a notice is printed.

The renderer reads `parsed.metadata.prototype` and emits a `<meta name="plan-prototype">` tag plus a "View prototype" anchor inside `.plan-header-actions`. The href is computed with `path.relative()` from the rendered plan's output directory to the `prototype:` target — never a hard-coded `../prototypes/` — so custom `plansDirectory` configurations resolve correctly.

The gallery chip is a non-anchor `<span>` matching the existing chip pattern. It cannot be an anchor because the whole card is wrapped in `<a class="gallery-card">`, and a nested anchor is invalid HTML. All three byte-identical copies of the index builder were updated.

The drift hook reads the `PostToolUse` JSON payload from stdin and runs two comparisons: the prototype's `#proto-model` field names against the `<th>` headers and form field `name`/`id` attributes in the same file (self-consistency), and the prototype's `#proto-model` against the `proto-model:` frontmatter of the plan its `proto-source` names (cross-file consistency). It always exits 0 — a drift warning about some other plan must never interrupt unrelated work.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-prototype-plan-linking](plans/add-prototype-plan-linking.md)
