#!/usr/bin/env bash
set -euo pipefail

# settings-backup holds back a file with a possible secret, so the backup lacks
# it, and settings-restore mirrors directories with --delete or rm -rf — which
# would delete the only copy. Runs the restore skill's own directory block,
# extracted from SKILL.md, with rsync and with the cp fallback, under bash and
# (when present) zsh. The fake token is assembled at runtime.

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SKILLS="$ROOT/kit/plugins/settings-sync/skills"
MARKER='**Copy a directory, keeping local-only secrets.**'

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

TOKEN="ghp_$(printf 'a1B2%.0s' 1 2 3 4 5 6 7 8 9)"

SNIPPET="$(awk -v m="$MARKER" 'index($0, m) == 1 {f=1} f && /^```bash/ {c=1; next} c && /^```/ {exit} c {print}' "$SKILLS/settings-restore/SKILL.md")"
if [ -z "$SNIPPET" ]; then
  echo "FAIL: no bash block after '$MARKER' in settings-restore"
  exit 1
fi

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
missing() { [ ! -e "$1" ]; }

# Both skills must agree on what counts as a secret.
pattern() { grep -m1 "^re='" "$SKILLS/$1/SKILL.md"; }
check "backup and restore use the same pattern" test "$(pattern settings-backup)" = "$(pattern settings-restore)"

for sh in bash zsh; do
  command -v "$sh" >/dev/null 2>&1 || continue
  for copier in rsync cp; do
    echo "--- $sh / $copier"
    base="$TMP/$sh-$copier"
    REPO="$base/backup"
    DST="$base/home/.claude/hooks"
    mkdir -p "$REPO/hooks" "$DST/deep er" "$base/outside"
    echo "new content" > "$REPO/hooks/kept-in-backup.sh"
    echo old > "$DST/kept-in-backup.sh"
    echo stale > "$DST/stale.sh"
    printf 'T=%s\n' "$TOKEN" > "$DST/deep er/secret [1].sh"
    chmod +x "$DST/deep er/secret [1].sh"
    printf 'T=%s\n' "$TOKEN" > "$base/outside/linked.sh"
    ln -s "$base/outside" "$DST/linked"

    run() {  # $1 apply value
      local s="${SNIPPET//<repo-path>/$REPO}"
      s="${s//<dir>/hooks}"
      s="${s//<yes|no>/$1}"
      [ "$copier" = rsync ] || s="${s//command -v rsync/false}"
      HOME="$base/home" "$sh" -c "$s" >"$base/out" 2>&1 || { sed 's/^/  | /' "$base/out"; return 1; }
    }

    check "list run succeeds"                 run no
    check "list run names the secret file"    grep -qF 'kept: hooks/deep er/secret [1].sh' "$base/out"
    check "list run changes nothing"          test -f "$DST/stale.sh"

    check "restore run succeeds"              run yes
    check "held-back file survives"           grep -qF "$TOKEN" "$DST/deep er/secret [1].sh"
    check "it keeps its execute bit"          test -x "$DST/deep er/secret [1].sh"
    check "file in a linked folder survives"  grep -qF "$TOKEN" "$DST/linked/linked.sh"
    check "the link target is untouched"      grep -qF "$TOKEN" "$base/outside/linked.sh"
    check "backed-up file is restored"        grep -qx "new content" "$DST/kept-in-backup.sh"
    check "ordinary stale file is removed"    missing "$DST/stale.sh"
    check "output holds no secret value"      bash -c '! grep -qF -- "$1" "$2"' _ "$TOKEN" "$base/out"
  done
done

echo
if [ "$FAILURES" -ne 0 ]; then
  echo "FAIL ($FAILURES)"
  exit 1
fi
echo "PASS"
