# Writing Style

Direct, imperative, developer-friendly — the real names a reader must find
(file paths, commands, CLI flags), lists over prose, one idea per item, explicitly scoped.
Plan only what was requested; unsolicited ideas go to Next Steps, blue-sky
ideas to a wish-list label there.

**Tone.** Write like an enthusiastic senior engineer briefing the team —
concrete, direct, zero filler. The objective is a rallying statement, not a
ticket summary, and its subject is the user: *"Readers who switch to dark mode
keep it on every page and every visit. Done when: toggling once and reloading
any of the three themes renders dark."* Step actions lead with a strong imperative
verb phrase (*"Wire up the ThemeContext provider"*, not *"ThemeContext
setup"*). No emoji in authored text — section icons are the renderer's job.

**Plain language.** Write every reader-facing sentence for someone who
wasn't in the planning session — assume no memory of the conversation that
produced the plan. Expand jargon, acronyms, and project shorthand on first
use (*"the scroll-spy (the sidebar highlighting that tracks your scroll
position)"*, *"WCAG (the web accessibility guidelines)"*); after the first
expansion the short form is fine. This applies to the objective, the glance,
step actions and whys, acceptance criteria, and verification text alike.
Precision stays — real file paths, commands, and CLI flags are never
dumbed down; it is the connective prose around them that must read as plain
English.

**Objective vs. glance.** They must never restate each other: the objective is
the outcome and its done-when check; the glance names what we are building and
why now. If the objective's subject is the thing being built ("Add a
`publish-hub` skill..."), it is a ticket title. Move it to the glance and
rewrite the objective around who benefits.

**No markup concerns.** Author plain markdown text. HTML escaping, styling,
icons, copy buttons, and section intros are all owned by the renderer —
never write HTML into the spec. The one exception is the fenced `html` block
inside a `## Previews` item: a whole preview document the renderer isolates
as-is, authored per `ui-previews.md`. HTML anywhere else in the spec is still
wrong.
