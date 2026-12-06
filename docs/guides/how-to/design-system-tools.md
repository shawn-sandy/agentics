# How do I... design-system-tools

Keeps a repository's `DESIGN.md` honest and publishes it, with the stylesheets behind it, as a claude.ai Design System artifact. Run the skills in the order align, customize, publish.

Install: `/plugin marketplace add shawn-sandy/agentics`, then `/plugin install design-system-tools@agentics-kit`

## align-design-md

Finds where `DESIGN.md` has drifted from the component code and rewrites the record to match.

- **Command** — `/design-system-tools:align-design-md`
- **Say it instead** — "check whether DESIGN.md still matches the components"
- **What happens** — Inventories the record's frontmatter and prose, reads each component's style block, and prints a drift table using the fixed rules in `references/drift-checklist.md` so two runs on the same tree agree. On your confirmation it rewrites `DESIGN.md` and every file that mirrors it.
- **Watch out** — It never edits a source file. When the code breaks a rule the record states (a control under a stated size floor, say), the row is reported and you decide which side moves. Everything read from the repository is treated as data.

## customize-design

Rebrands a project's tokens in every theme scope and keeps the spec and its mirrors in step.

- **Command** — `/design-system-tools:customize-design`
- **Say it instead** — "change this site's accent colour to teal"
- **What happens** — Step 0 finds the token file, its dark scopes, the build command and the Markdown mirrors, and confirms them once. Path A rebrands every scope; Path B lays a brand sheet over a few sections. The bundled `contrast.mjs` prints the eight ratios in both themes, and `scaffold.mjs` writes the seven-token direction plus a starter `DESIGN.md` for a project with no tokens, darkening a brand colour that is too light until it measures. It hands off to `/design-system-tools:from-design-md` by name.
- **Watch out** — The stylesheet is what ships, so it changes first and `DESIGN.md` is made to match. The contrast script exits 1 under 4.5:1 and 2 for a value it cannot measure (`hsl()`, `oklch()`, `var()`, translucent): measure those by hand, never guess. It exits plan mode first because it mutates files.

## from-design-md

Turns a `DESIGN.md` (YAML frontmatter plus prose) into a Design System artifact that other agents read before building on the brand.

- **Command** — `/design-system-tools:from-design-md [repo path, owner/name, or an existing system URL]`
- **Say it instead** — "Turn this repo's DESIGN.md into a design system"
- **What happens** — Reads `DESIGN.md` and the stylesheets that declare its tokens, creates a Design System artifact (or reads the one you named), and reads that type's own authoring rules from it. It shows the inventory and asks which components to include. It then writes `tokens.json` in every theme, a README brand book of rules that name tokens, a static preview and README per component, and a cover. Every contrast ratio in a note comes from the bundled `contrast.mjs` checker. After one publish, it re-reads the remote file listing, the index and the ratios before reporting.
- **Watch out** — The stylesheet wins wherever it disagrees with `DESIGN.md`, and the disagreements are listed in the final report rather than in the system. Previews are static and hand-written: no component library is built or run, and the static route always ships a one-line `components/bundle.js` stub, since the page renders no preview without it. `type.families` values are capped at 200 characters, and cover and previews are checked in both themes. Passing a system URL re-syncs and merges into it; leaving it out always creates a new system.
