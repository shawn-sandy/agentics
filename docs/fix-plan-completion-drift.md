# Make a finished plan admit it is finished

> Close the plan-completion gap with a drift-detector hook that fires when all steps and criteria are checked while `status` still says otherwise, and unlock `finalize-plan` so the model can act on that signal.

<!-- generated:start -->

**Status:** Shipped 2026-07-15 **Plan:** [fix-plan-completion-drift.md](plans/fix-plan-completion-drift.md)
**Type:** fix

## What shipped

- Added `kit/plugins/plan-agent/hooks/detect-plan-completion-drift.py` — a `PostToolUse` hook that fires when every step is `[x]`, every acceptance criterion is `- [x]`, and `status` is not `completed`
- `kit/plugins/plan-agent/hooks.json` updated to register the detector as a fifth `PostToolUse` entry via `${CLAUDE_PLUGIN_ROOT}`
- `finalize-plan/SKILL.md` updated: `disable-model-invocation: true` removed so the model can act on the detector's nudge
- `implementation-plan/SKILL.md` updated: the `Exit — I'll implement later` branch now references the drift detector
- `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` updated: `buildImplementPrompt()` generalised so `copyGoal` and `copyWorkflow` route through the same shared builder
- `kit/plugins/plan-agent/scripts/build-plan-html.mjs` updated: `plan-goal` and `plan-workflow` meta tags now carry the check-off clause
- `tests/plugins/test-plan-completion-drift.sh` — six fixture-based cases for the drift detector
- `tests/plugins/test-build-plan-html.mjs` updated: new assertions for the goal/workflow prompts
- plan-agent bumped to 3.1.0 in `.claude-plugin/marketplace.json`

## Files changed

| Path | Role | Status |
| ---- | ---- | ------ |
| `kit/plugins/plan-agent/hooks/detect-plan-completion-drift.py` | Drift-detector PostToolUse hook | Missing |
| `kit/plugins/plan-agent/hooks.json` | Fifth PostToolUse entry for the detector | Missing |
| `kit/plugins/plan-agent/skills/finalize-plan/SKILL.md` | `disable-model-invocation` removed, description retuned | Exists |
| `kit/plugins/plan-agent/skills/implementation-plan/SKILL.md` | Exit branch updated with detector reference | Exists |
| `kit/plugins/plan-agent/scripts/lib/plan-shell.mjs` | Shared `buildImplementPrompt()` builder | Exists |
| `kit/plugins/plan-agent/scripts/build-plan-html.mjs` | plan-goal and plan-workflow meta tags carry check-off clause | Exists |
| `tests/plugins/test-plan-completion-drift.sh` | Six-case drift detector test | Missing |
| `tests/plugins/test-build-plan-html.mjs` | Goal/workflow prompt assertions | Exists |
| `.claude-plugin/marketplace.json` | plan-agent bumped to 3.1.0 | Exists |
| `kit/plugins/plan-agent/CHANGELOG.md` | 3.1.0 entry with activation change noted | Exists |

## How it works

**The mechanism.** The drift detector is a `PostToolUse` hook on `Write|Edit|MultiEdit`. It reads `tool_input.file_path` from stdin JSON, exits 0 immediately unless the written file is a `# Plan:` spec inside the resolved plans directory, then checks three facts: the `status:` frontmatter value, all step markers (`^\d+\. `), and all acceptance criteria bullets (`- [x]` vs `- [ ]`). It fires only when at least one step and one criterion exist, all steps are `[x]`, all criteria are `- [x]`, and status is not `completed`. When the condition holds it writes a message to stderr naming the spec path and instructing `/plan-agent:finalize-plan <path>`, then exits 2.

**Hook registration.** The `hooks.json` entry uses `${CLAUDE_PLUGIN_ROOT}` so the referenced script resolves for marketplace installs, not just the local checkout. This was the same registration pattern that the lint-gate plan fixed for git-agent.

**Unlocking `finalize-plan`.** With `disable-model-invocation: true` in place the detector's advice was unactionable — the model was barred from the skill and the user had to hand-type the command. Removing the flag and retuning the description to read as a completion action lets the model act on the nudge while `finalize-plan`'s own verification and `AskUserQuestion` confirmation gate still apply.

**Feeding the detector.** A detector that only fires on ticks does nothing if the prompts never ask for any. `buildImplementPrompt()` in `plan-shell.mjs` was generalised into a shared builder; `copyGoal` and `copyWorkflow` now call it instead of copying bare `textContent`. `build-plan-html.mjs` was updated so the `plan-goal` and `plan-workflow` meta tags carry the check-off clause — necessary because `implementation-plan/SKILL.md` hands the user the workflow prompt read from the meta tag, not from the copy button.

**Six test cases.** `test-plan-completion-drift.sh` builds spec fixtures in a temp dir and asserts exit codes: (a) all ticked + `status: in-progress` → exit 2; (b) same but `status: completed` → exit 0; (c) one step unticked → exit 0; (d) one criterion `- [ ]` → exit 0; (e) a non-plan `.md` → exit 0; (f) a `# Plan:` spec outside the plans dir → exit 0.

## Commit history

| SHA | Date | Subject |
| --- | ---- | ------- |
| `8728598` | 2026-08-27 | chore(vscode): share workspace extension recommendations (#606) |

<!-- generated:end -->

## References

- Plan: [fix-plan-completion-drift.md](plans/fix-plan-completion-drift.md)
