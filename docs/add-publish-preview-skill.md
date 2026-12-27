# Give a work-in-progress plan a public link before the pull request merges

> Ship `plan-agent:publish-preview` — a skill that pushes a plan on a feature branch to a public preview path on `main` via the GitHub Contents API, so stakeholders can watch progress before the PR merges.

<!-- generated:start -->

**Status:** Todo 2026-07-31 **Plan:** [add-publish-preview-skill.md](plans/add-publish-preview-skill.md)
**Type:** feature

## What shipped

- Authored `publish-preview` skill with preflight, resolve, confirm, publish, verify, and report steps plus `--unpublish` path
- Added structural smoke test asserting the skill publishes to `docs/previews/` and never `docs/plans/`
- Bumped plan-agent from 7.2.0 to 7.3.0 and updated README and CHANGELOG
- Regenerated root README Plugin Reference Table

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/skills/publish-preview/SKILL.md` | Skill: preflight, resolve, confirm, publish, verify, report, `--unpublish` | Missing |
| `kit/plugins/plan-agent/README.md` | Component table row and reference section | Modified |
| `kit/plugins/plan-agent/CHANGELOG.md` | 7.3.0 entry | Modified |
| `.claude-plugin/marketplace.json` | plan-agent 7.2.0 → 7.3.0 | Modified |
| `README.md` | Regenerated plugin reference table | Modified |
| `tests/plugins/test-publish-preview.sh` | Structural smoke test | Missing |

## How it works

The skill closes the gap between `artifact-tools:plan-artifact` (which publishes to a claude.ai link) and GitHub Pages (which only deploys from `main`). A plan on a feature branch has no `github.io` URL until the PR merges; this skill writes the rendered preview directly to `docs/previews/<slug>.html` on `main` through the GitHub Contents API, triggering the existing `deploy-pages.yml` workflow.

The preflight step confirms Pages is enabled (`gh api repos/{owner}/{repo}/pages`), derives the apex URL for an `<owner>.github.io` repository or the `/<repo>/` prefix for all others (matching `setup-sites` Step 1), and bails before any write if Pages has never been configured.

Before writing, the skill fetches the existing blob's `sha` via a GET request. The `sha` precondition on the subsequent PUT makes two concurrent sessions publishing the same plan fail loudly rather than silently clobbering one another. A 403 or 409 response is reported plainly and routes the user to `artifact-tools:plan-artifact` as a fallback.

After writing, the skill polls the deployed URL (bounded) for the plan title, then reports the URL as a preview on `main`. Previews are link-only — they never appear in the gallery — because a public index of stale mid-work previews is worse than no index. The `--unpublish` path runs a confirmed `gh api -X DELETE` and is offered automatically when the resolved plan's spec reads `status: completed`.

## How to use it

```text
/plan-agent:publish-preview [<path/to/spec.md>]
/plan-agent:publish-preview --unpublish [<path/to/spec.md>]
```

The skill asks for confirmation on every write to `main`. On a 403 or 409, it offers `artifact-tools:plan-artifact` as the fallback.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [add-publish-preview-skill.md](plans/add-publish-preview-skill.md)
