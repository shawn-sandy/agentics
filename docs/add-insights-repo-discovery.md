# Add repo discovery and global-dir fallback to implementing-insights

> The `implementing-insights` skill resolved target repos passively and asked for a path the moment one was not immediately found.

<!-- generated:start -->

**Status:** Shipped 2026-08-28 **Plan:** [add-insights-repo-discovery.md](plans/add-insights-repo-discovery.md)
**Type:** feature

## What shipped

- Discover-first repo resolution in the skill's Step 3: the skill builds a repo inventory from `~/.claude/projects/` and matches report repo names against it, asking the user only as a last resort (so no machine-specific layout is assumed, including on Windows).
- A heuristic for recommendations that name no repo (match cited identifiers against each checkout's git log and `package.json`).
- A plugin-layer fallback: users with no personal plugin repo get workflow-shaped items routed to `~/.claude/`.
- `memory-tools` `4.3.0`, CHANGELOG entry and README sync.

> See the `v4.3.0` entry in [memory-tools CHANGELOG](../kit/plugins/memory-tools/CHANGELOG.md) for the authoritative feature list.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/memory-tools/skills/implementing-insights/SKILL.md` | Skill instructions, Step 3 rewrite | Modified |
| `kit/plugins/memory-tools/CHANGELOG.md` | `v4.3.0` entry | Modified |
| `kit/plugins/memory-tools/README.md` | Version line and step list | Modified |
| `.claude-plugin/marketplace.json` | Version bump to 4.3.0 | Modified |

## How it works

Step 3 of `SKILL.md` resolves each target repo in three moves: (1) inventory from `~/.claude/projects/`; (2) match by basename; (3) ask the user to point at a directory that holds their repos, scanned one level deep for `.git`.

Divergence: the plan described decoding project slugs (non-alphanumerics encoded as `-`). The shipped skill instead takes the first `"cwd"` value from a session `*.jsonl` file in each project directory, and only decodes the directory name when no session file exists. It keeps paths containing `.git` and drops temp and worktree paths (`/tmp`, `/private/tmp`, `/var/folders`, `/.claude/worktrees/`). Matching requires exact basename equality (a suffix match was rejected: `plugins` must not resolve to `acss-plugins`), and two checkouts sharing a basename mean ask, not pick.

## How to use it

No new surface: same skill as [add-implementing-insights-skill.md](add-implementing-insights-skill.md).

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `7a4214f` | 2026-09-26 | feat(memory-tools): implementing-insights publishes a live record per item (4.4.0) (#638) |
| `88a686a` | 2026-08-28 | fix(plan-agent): make artifact-published plans first-class in review, design, and prototype (#609) |

_Shallow checkout; the original feature commit is not in the available history._

<!-- generated:end -->

## References

- Plan: [add-insights-repo-discovery.md](plans/add-insights-repo-discovery.md)
- Related docs: [memory-tools how-to](guides/how-to/memory-tools.md), [add-implementing-insights-skill.md](add-implementing-insights-skill.md)
- Changelog: [memory-tools CHANGELOG](../kit/plugins/memory-tools/CHANGELOG.md) (v4.3.0)
