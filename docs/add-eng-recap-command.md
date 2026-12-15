# Add Engineering Recap Command

> Adds `/artifact-tools:eng-recap` command that generates a weekly engineering recap artifact from recent git activity and completed plans.

<!-- generated:start -->

**Status:** Shipped 2026-08-27  **Plan:** [add-eng-recap-command.md](plans/add-eng-recap-command.md)
**Type:** feature

## What shipped

- Added `commands/eng-recap.md` to the `artifact-tools` plugin with the `/artifact-tools:eng-recap` invocation.
- The command scrapes `git log` for the past week, correlates commits to plan files, and renders a styled HTML artifact summarizing engineering output.
- Bumped `artifact-tools` to 1.7.0; updated `marketplace.json`, `CHANGELOG.md`, and `README.md`.
- Added `tests/plugins/test-artifact-tools.sh` test coverage for the new command.
- Updated root `CLAUDE.md` to reference the recap command.

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/artifact-tools/commands/eng-recap.md` | Command definition | Created |
| `kit/plugins/artifact-tools/CHANGELOG.md` | 1.7.0 release entry | Modified |
| `kit/plugins/artifact-tools/README.md` | Documents new command | Modified |
| `.claude-plugin/marketplace.json` | Version bump to artifact-tools 1.7.0 | Modified |
| `tests/plugins/test-artifact-tools.sh` | Integration test | Modified |
| `CLAUDE.md` | Root reference update | Modified |

## How it works

The command reads `git log --since=1.week.ago` to gather commit subjects and authors, then searches `docs/plans/` for any plan files modified in that window. It synthesises a Markdown body covering shipped features, notable commits, and open plan items, then writes it to an Artifact via the `Artifact` tool so the user gets a shareable link immediately.

The `artifact-tools` plugin already owned the HTML rendering pipeline and Artifact publishing helpers, making it the natural home for a recap command without introducing new dependencies.

## How to use it

```
/artifact-tools:eng-recap                    # recap for the past 7 days
/artifact-tools:eng-recap --since 2026-07-01 # custom start date
```

The generated Artifact is private by default; share the link with your team when ready.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-eng-recap-command.md](plans/add-eng-recap-command.md)
