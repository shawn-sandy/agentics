# How do I... design-system-tools

Keeps a repository's `DESIGN.md` in step with its code, rebrands its tokens, and publishes it as a claude.ai Design System artifact. Run the skills in that order: align, customize, publish.

Install: `/plugin marketplace add shawn-sandy/agentics`, then `/plugin install design-system-tools@agentics-kit`

## align-design-md

Finds where `DESIGN.md` has drifted from the component code and brings the record back in step.

- **Command** — `/design-system-tools:align-design-md`
- **Say it instead** — "Check whether DESIGN.md still matches the components"
- **What happens** — Inventories the record, reads each component's style block, and prints a drift table. What counts as drift is fixed in `references/drift-checklist.md`, so two runs on the same tree agree. On your confirmation it rewrites `DESIGN.md`'s frontmatter and prose and every Markdown mirror.
- **Watch out** — It never edits a source file. A control under a stated size floor is reported and never changed, and where the code breaks a rule the record states, you decide which one moves.

## customize-design

Rebrands a project's tokens in every theme scope and keeps the spec and its mirrors in step.

- **Command** — `/design-system-tools:customize-design`
- **Say it instead** — "Rebrand this site's colours"
- **What happens** — Step 0 finds the token file, its dark scopes, the build command and the Markdown mirrors and confirms them once. Path A rebrands every scope: seven colours, then fonts and corners if you ask, a build, and a contrast check of eight ratios with `contrast.mjs`. Path B lays a brand sheet over only some sections. A project with no tokens gets a scaffold with a starter `DESIGN.md`.
- **Watch out** — A brand colour too light to pass contrast is darkened until it measures. Path B needs no build, so it is the route when the compiled CSS has drifted. It offers to hand off to `/design-system-tools:from-design-md` to re-sync a published system.

## from-design-md

Turns a `DESIGN.md` (YAML frontmatter plus prose) into a Design System artifact that other agents read before building on the brand.

- **Command** — `/design-system-tools:from-design-md [repo path, owner/name, or an existing system URL]`
- **Say it instead** — "Turn this repo's DESIGN.md into a design system"
- **What happens** — Reads `DESIGN.md` and the stylesheets that declare its tokens, creates a Design System artifact (or reads the one you named), and reads that type's own authoring rules from it. It shows the inventory and asks which components to include. It then writes `tokens.json` in every theme, a README brand book of rules that name tokens, a static preview and README per component, and a cover. Every contrast ratio in a note comes from the bundled `contrast.mjs` checker. After one publish, it re-reads the remote file listing, the index and the ratios before reporting.
- **Watch out** — The stylesheet wins wherever it disagrees with `DESIGN.md`, and the disagreements are listed in the final report rather than in the system. Previews are static and hand-written: no component library is built or run. Passing a system URL re-syncs and merges into it; leaving it out always creates a new system.
