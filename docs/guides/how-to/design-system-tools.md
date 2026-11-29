# How do I... design-system-tools

Publishes a repository's `DESIGN.md` and the stylesheets behind it as a claude.ai Design System artifact.

Install: `/plugin marketplace add shawn-sandy/agentics`, then `/plugin install design-system-tools@agentics-kit`

## from-design-md

Turns a `DESIGN.md` (YAML frontmatter plus prose) into a Design System artifact that other agents read before building on the brand.

- **Command** — `/design-system-tools:from-design-md [repo path, owner/name, or an existing system URL]`
- **Say it instead** — "Turn this repo's DESIGN.md into a design system"
- **What happens** — Reads `DESIGN.md` and the stylesheets that declare its tokens, creates a Design System artifact (or reads the one you named), and reads that type's own authoring rules from it. It shows the inventory and asks which components to include. It then writes `tokens.json` in every theme, a README brand book of rules that name tokens, a static preview and README per component, and a cover. Every contrast ratio in a note comes from the bundled `contrast.mjs` checker. After one publish, it re-reads the remote file listing, the index and the ratios before reporting.
- **Watch out** — The stylesheet wins wherever it disagrees with `DESIGN.md`, and the disagreements are listed in the final report rather than in the system. Previews are static and hand-written: no component library is built or run. Passing a system URL re-syncs and merges into it; leaving it out always creates a new system.

## customize-design

Rebrands a project that keeps a `DESIGN.md`: accent and neutral colours, fonts, corners, in every theme scope.

- **Command** — `/design-system-tools:customize-design`
- **Say it instead** — "Change this site's colours to my brand" or "Rebrand the design to #185c53"
- **What happens** — Step 0 finds the token file, its dark scopes, the build command and the Markdown files that mirror the spec, and confirms them once. Path A rebrands every scope: it picks the seven colours, edits the tokens, builds, and measures the eight contrast pairs in both themes with the bundled `contrast.mjs`. Path B lays a brand sheet over a few sections only. A project with no tokens gets the seven-token direction and a starter `DESIGN.md` from `scaffold.mjs`. It finishes by making `DESIGN.md` and its mirrors match, and offers to re-sync a linked design system.
- **Watch out** — The stylesheet is changed first and the spec follows it. A colour that cannot be measured (`hsl()`, `oklch()`, `var()`, translucent) is reported for a manual check, never guessed. A too-light brand colour is darkened until it passes 4.5:1.

## align-design-md

Finds where `DESIGN.md` drifted from the component code.

- **Command** — `/design-system-tools:align-design-md`
- **Say it instead** — "Audit DESIGN.md against the components" or "Is DESIGN.md still accurate?"
- **What happens** — Inventories the record, reads each component's style block, and prints a drift table using the fixed rules in `references/drift-checklist.md`, so two runs agree. After one question per row, it rewrites the frontmatter, the prose claims and every Markdown mirror that repeats the token values.
- **Watch out** — It never edits a source file, test or stylesheet. A control under a stated size floor is reported, not changed. A row you leave means the code should move, and that is yours to do.
