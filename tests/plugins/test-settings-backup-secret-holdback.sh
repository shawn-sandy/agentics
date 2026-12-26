#!/usr/bin/env bash
set -euo pipefail

# In routine mode settings-backup used to log a secret-pattern match to
# .sync-log and then commit and push the file anyway. The scan now runs on the
# copies in the backup repo and takes a matching file out of the commit.
#
# Runs the skill's own blocks, extracted from SKILL.md, under bash and (when
# present) zsh. Fake tokens are assembled at runtime so this file holds none.

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SKILL="$ROOT/kit/plugins/settings-sync/skills/settings-backup/SKILL.md"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

pad='A1b2C3d4E5f6G7h8I9j0K1l2M3n4O5p6Q7r8'
OLD="ghp_old$pad"
NEW="ghp_new$pad"
ANT="sk-ant-api03-$pad"
B64="${pad}${pad}"

extract() {
  awk -v m="$1" 'index($0, m) == 1 {f=1} f && /^```bash/ {c=1; next} c && /^```/ {exit} c {print}' "$SKILL"
}

FAILURES=0
check() {
  local label="$1"; shift
  if "$@" >/dev/null 2>&1; then
    echo "ok   $label"
  else
    echo "FAIL $label"
    FAILURES=$((FAILURES + 1))
  fi
}
absent() { ! grep -qF -- "$1" "$2"; }
missing() { [ ! -e "$1" ]; }

for sh in bash zsh; do
  command -v "$sh" >/dev/null 2>&1 || continue
  echo "--- $sh"
  HOME_DIR="$TMP/$sh/home"
  SRC="$HOME_DIR/.claude"
  REPO="$TMP/$sh/backup"
  mkdir -p "$SRC/rules" "$SRC/skills/demo" "$SRC/hooks" "$REPO/rules"
  git -c init.defaultBranch=main init -q "$REPO"
  git -C "$REPO" config user.name test
  git -C "$REPO" config user.email test@example.com
  git -C "$REPO" config commit.gpgsign false

  # Earlier runs: a clean settings.json, and a CLAUDE.md that already leaked.
  printf '{"a":1}\n' > "$REPO/settings.json"
  printf 'token %s\n' "$OLD" > "$REPO/CLAUDE.md"
  printf '.sync-log\n' > "$REPO/.gitignore"
  git -C "$REPO" add -A
  git -C "$REPO" commit -q -m initial

  printf '{"env":{"GH":"%s"}}\n' "$NEW" > "$SRC/settings.json"       # turned secret
  printf 'token %s\n' "$NEW" > "$SRC/CLAUDE.md"                      # still secret
  printf 'key: %s\n\0\377\n' "$ANT" > "$SRC/hooks/my hook.sh"       # new, binary, alone in its dir
  printf 'export API_KEY="%s"\n' "$B64" > "$SRC/rules/blob.md"       # assigned blob
  # Look-alikes that must still be backed up.
  printf 'see task-management-and-review-guidelines\n/Users/someone/repos/project/src/components/deeply/nested\nexport API_KEY="$MY_API_KEY"\n' \
    > "$SRC/skills/demo/SKILL.md"
  echo 'plain rule' > "$SRC/rules/ok.md"

  : > "$TMP/$sh/out"
  for marker in '**Copy the targets.**' '**Hold back files that match.**' '**Commit only real changes.**'; do
    snippet="$(extract "$marker")"
    if [ -z "$snippet" ]; then
      echo "FAIL: no bash block after '$marker' in $SKILL"
      exit 1
    fi
    snippet="${snippet//<repo-path>/$REPO}"
    if ! HOME="$HOME_DIR" "$sh" -c "$snippet" >>"$TMP/$sh/out" 2>&1; then
      echo "FAIL: $marker exited non-zero"
      sed 's/^/  | /' "$TMP/$sh/out"
      exit 1
    fi
  done

  git -C "$REPO" log -p HEAD~1..HEAD > "$TMP/$sh/diff"
  cat "$TMP/$sh/out" "$REPO/.sync-log" > "$TMP/$sh/reports"

  check "clean files are committed"                git -C "$REPO" cat-file -e HEAD:rules/ok.md
  check "look-alikes are committed"                git -C "$REPO" cat-file -e HEAD:skills/demo/SKILL.md
  check "new secret is not in the commit"          absent "$NEW" "$TMP/$sh/diff"
  check "new flagged file is not tracked"          test -z "$(git -C "$REPO" ls-files hooks rules/blob.md)"
  check "new flagged copy is gone from the repo"   missing "$REPO/hooks"
  check "earlier clean copy is kept"               test "$(git -C "$REPO" show HEAD:settings.json)" = '{"a":1}'
  check "earlier leaked copy is left as it was"    test "$(git -C "$REPO" show HEAD:CLAUDE.md)" = "token $OLD"
  check "leaked copy is reported as committed"     grep -q 'held back: CLAUDE.md .*ALREADY COMMITTED' "$TMP/$sh/out"
  check "clean copy is reported as kept"           grep -q 'held back: settings.json .*earlier copy kept' "$TMP/$sh/out"
  check "new file with a space is reported"        grep -q 'held back: hooks/my hook.sh (line 1).*not in the backup' "$TMP/$sh/out"
  check "report reaches .sync-log"                 grep -q 'held back: settings.json' "$REPO/.sync-log"
  for secret in "$OLD" "$NEW" "$ANT" "$B64"; do
    check "no secret value in output or log"       absent "$secret" "$TMP/$sh/reports"
  done
  check "tree is clean"                            test -z "$(git -C "$REPO" status --porcelain)"
  check "local files are untouched"                grep -qF "$NEW" "$SRC/settings.json"
done

echo
if [ "$FAILURES" -ne 0 ]; then
  echo "FAIL ($FAILURES)"
  exit 1
fi
echo "PASS"
