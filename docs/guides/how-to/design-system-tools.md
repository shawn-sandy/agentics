# How do I... design-system-tools

Aligns, rebrands, and publishes a repository's `DESIGN.md` and the stylesheets behind it as a claude.ai Design System artifact. The three skills run in the order align, customize, publish.

Install: `/plugin marketplace add shawn-sandy/agentics`, then `/plugin install design-system-tools@agentics-kit`

## from-design-md

Turns a `DESIGN.md` (YAML frontmatter plus prose) into a Design System artifact that other agents read before building on the brand.

- **Command** — `/design-system-tools:from-design-md [repo path, owner/name, or an existing system URL]`
- **Say it instead** — "Turn this repo's DESIGN.md into a design system"
- **What happens** — Reads `DESIGN.md` and the stylesheets that declare its tokens, creates a Design System artifact (or reads the one you named), and reads that type's own authoring rules from it. It shows the inventory and asks which components to include. It then writes `tokens.json` in every theme, a README brand book of rules that name tokens, a static preview and README per component, and a cover. Every contrast ratio in a note comes from the bundled `contrast.mjs` checker. After one publish, it re-reads the remote file listing, the index and the ratios before reporting.
- **Watch out** — The stylesheet wins wherever it disagrees with `DESIGN.md`, and the disagreements are listed in the final report rather than in the system. Previews are static and hand-written: no component library is built or run. Passing a system URL re-syncs and merges into it; leaving it out always creates a new system.

## customize-design

Rebrands a `DESIGN.md` project's tokens in every theme scope and keeps the spec and its mirrors in step.

- **Command** — `/design-system-tools:customize-design`
- **Say it instead** — "Change this site's accent colour and fonts"
- **What happens** — Step 0 finds the token file, its dark scopes, the build command and the Markdown mirrors by search and confirms them with you once. Path A rebrands every scope; Path B lays a brand sheet over a few sections. The bundled `contrast.mjs` prints the eight text-pair ratios in both themes, and `scaffold.mjs` writes a seven-token starter (plus a `DESIGN.md`) for a project with no tokens, darkening a brand colour that is too light until it measures. The stylesheet changes first and the spec is made to match. It then hands off to `/design-system-tools:from-design-md` by name.
- **Watch out** — A colour written as `hsl()`, `oklch()`, `var()` or a translucent value cannot be measured: the script exits 2 and you check it by hand rather than guess. A green test run is not proof the design rules held, because tests cover only part of them.

## align-design-md

Finds where `DESIGN.md` drifted from the component code and rewrites the record on confirmation.

- **Command** — `/design-system-tools:align-design-md`
- **Say it instead** — "Check whether DESIGN.md still matches the components"
- **What happens** — Reads the record's frontmatter and named rules, locates each component's style block, and prints a drift table. A control under a stated size floor is reported and never changed. On confirmation it rewrites `DESIGN.md` and every file that mirrors it. `references/drift-checklist.md` fixes what counts as drift, so two runs on the same tree agree.
- **Watch out** — It never edits a source file. When the code breaks a rule the record states, the row is reported and you decide which side moves.
