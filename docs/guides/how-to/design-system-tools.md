# How do I... design-system-tools

Keeps a repository's `DESIGN.md` true to its code, rebrands its tokens, and publishes it as a claude.ai Design System artifact.

Install: `/plugin marketplace add shawn-sandy/agentics`, then `/plugin install design-system-tools@agentics-kit`

## align-design-md

Finds where `DESIGN.md` drifted from the component code and rewrites the record on confirmation.

- **Command** — `/design-system-tools:align-design-md`
- **Say it instead** — "Check whether DESIGN.md still matches the components"
- **What happens** — Compares `DESIGN.md`'s frontmatter and prose with each component's style block and prints a drift table, using the fixed rules in `references/drift-checklist.md` so two runs agree. On your confirmation it rewrites the record and every Markdown mirror.
- **Watch out** — A control under a stated size floor is reported in the table and never changed. It edits the record and its mirrors, not component source. Run it first, before `customize-design` and `from-design-md`.

## customize-design

Rebrands a `DESIGN.md` project's tokens in every theme scope.

- **Command** — `/design-system-tools:customize-design`
- **Say it instead** — "Change this site's brand colours"
- **What happens** — Step 0 finds the token file, its dark scopes, the build command and the Markdown mirrors by grep and confirms them once. Path A rebrands every scope; Path B lays a brand sheet over a few sections. The bundled `contrast.mjs` reads SCSS `direction-*` mixins, plain CSS `:root` and dark scopes, or a `DESIGN.md` `colors:` map and prints eight contrast ratios. For a project with no tokens, `scaffold.mjs` writes the seven-token direction in three scopes and a starter `DESIGN.md`, darkening a too-light brand colour until it measures.
- **Watch out** — Nothing about the project is assumed, so the confirmation in Step 0 is the gate. It hands off to `/design-system-tools:from-design-md` by name when you want to publish.

## from-design-md

Turns a `DESIGN.md` (YAML frontmatter plus prose) into a Design System artifact that other agents read before building on the brand.

- **Command** — `/design-system-tools:from-design-md [repo path, owner/name, or an existing system URL]`
- **Say it instead** — "Turn this repo's DESIGN.md into a design system"
- **What happens** — Reads `DESIGN.md` and the stylesheets that declare its tokens, creates a Design System artifact (or reads the one you named), and reads that type's own authoring rules from it. It shows the inventory and asks which components to include. It then writes `tokens.json` in every theme, a README brand book of rules that name tokens, a static preview and README per component, and a cover. Every contrast ratio in a note comes from the bundled `contrast.mjs` checker. After one publish, it re-reads the remote file listing, the index and the ratios before reporting.
- **Watch out** — The stylesheet wins wherever it disagrees with `DESIGN.md`, and the disagreements are listed in the final report rather than in the system. Previews are static and hand-written: no component library is built or run. Static routes always ship a one-line `components/bundle.js` namespace stub, and `type.families` values are capped at 200 characters. Passing a system URL re-syncs and merges into it; leaving it out always creates a new system.
