#!/usr/bin/env bash
set -euo pipefail

# settings-backup holds back a file with a possible secret, so the backup lacks
# it, and settings-restore mirrors directories with --delete or rm -rf — which
# would delete the only copy. When the backup holds an older clean copy instead,
# restore would overwrite the newer local value. Runs the restore skill's own
# directory and file blocks, extracted from SKILL.md, with rsync and with the cp fallback, under bash and
# (when present) zsh. The fake token is assembled at runtime.

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SKILLS="$ROOT/kit/plugins/settings-sync/skills"
MARKER='**Copy a directory, keeping local-only secrets.**'

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

TOKEN="ghp_$(printf 'a1B2%.0s' 1 2 3 4 5 6 7 8 9)"

extract() {
  awk -v m="$1" '$0 == m {f=1} f && /^```bash/ {c=1; next} c && /^```/ {exit} c {print}' "$SKILLS/settings-restore/SKILL.md"
}
FILE_MARKER='**Copy a file, keeping a local secret.**'
SNIPPET="$(extract "$MARKER")"
FILE_SNIPPET="$(extract "$FILE_MARKER")"
if [ -z "$SNIPPET" ] || [ -z "$FILE_SNIPPET" ]; then
  echo "FAIL: no bash block after '$MARKER' or '$FILE_MARKER' in settings-restore"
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

    # The backup holds an older clean copy of a held-back file.
    echo "older clean copy" > "$REPO/hooks/turned.sh"
    printf 'T=%s\n' "$TOKEN" > "$DST/turned.sh"

    run_dir() {
      local s="${SNIPPET//<repo-path>/$REPO}"
      s="${s//<dir>/$1}"
      s="${s//<yes|no>/yes}"
      [ "$copier" = rsync ] || s="${s//command -v rsync/false}"
      HOME="$base/home" "$sh" -c "$s" >"$base/out" 2>&1
    }

    check "list run succeeds"                 run no
    check "list run names the newer file"     grep -qF 'kept: hooks/turned.sh' "$base/out"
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
    check "newer local value is not overwritten" grep -qF "$TOKEN" "$DST/turned.sh"

    # Top-level files (settings.json, CLAUDE.md, ...).
    MD="$base/home/.claude/CLAUDE.md"
    echo "older clean copy" > "$REPO/CLAUDE.md"
    printf 'T=%s\n' "$TOKEN" > "$MD"
    run_file() {  # $1 apply value
      local s="${FILE_SNIPPET//<source>/$REPO/CLAUDE.md}"
      s="${s//<file>/CLAUDE.md}"
      s="${s//<yes|no>/$1}"
      HOME="$base/home" "$sh" -c "$s" >"$base/out" 2>&1 || { sed 's/^/  | /' "$base/out"; return 1; }
    }
    check "file list run names it"            eval 'run_file no && grep -qF "kept: CLAUDE.md" "$base/out"'
    check "file restore keeps the local one"  eval 'run_file yes && grep -qF "$TOKEN" "$MD"'
    check "file output holds no secret value" bash -c '! grep -qF -- "$1" "$2"' _ "$TOKEN" "$base/out"
    # A copy that fails part-way must still leave the held-back file in place.
    echo x > "$REPO/hooks/unreadable.sh"; chmod 000 "$REPO/hooks/unreadable.sh"
    printf 'T=%s\n' "$TOKEN" > "$DST/only-copy.sh"
    check "a failed copy is reported"                  eval '! run yes'
    check "held-back file survives a failed copy"      grep -qF "$TOKEN" "$DST/only-copy.sh"
    chmod 644 "$REPO/hooks/unreadable.sh"

    # The backup has a folder where a held-back file is: change nothing.
    mkdir -p "$REPO/hooks/clash"; echo y > "$REPO/hooks/clash/y.sh"
    printf 'T=%s\n' "$TOKEN" > "$DST/clash"; printf 'T=%s\n' "$TOKEN" > "$DST/zz.sh"
    check "a name collision is reported"               eval '! run yes'
    check "colliding held-back file is left in place"  grep -qF "$TOKEN" "$DST/clash"
    check "other held-back files are left in place"    grep -qF "$TOKEN" "$DST/zz.sh"

    # A local file where the backup has a folder: leave it alone.
    mkdir -p "$REPO/rules"; echo r > "$REPO/rules/r.md"
    printf 'T=%s\n' "$TOKEN" > "$base/home/.claude/rules"
    check "a file in place of a folder stops restore"  eval '! run_dir rules'
    check "that file is left alone"                    grep -qF "$TOKEN" "$base/home/.claude/rules"

    # A newline in a held-back name must not split it into two other files.
    mkdir -p "$REPO/agents" "$base/home/.claude/agents"
    echo a > "$REPO/agents/keep.md"
    echo one > "$base/home/.claude/agents/first"; echo two > "$base/home/.claude/agents/second"
    nl="$base/home/.claude/agents/first
second"
    printf 'T=%s\n' "$TOKEN" > "$nl"
    run_dir agents || true
    check "a newline-named held-back file survives"    grep -qF "$TOKEN" "$nl"

    # A local file beside the destination must survive the replace.
    printf 'T=%s\n' "$TOKEN" > "$MD.new"; echo plain > "$MD"
    run_file yes
    check "a neighbouring .new file is left alone"     grep -qF "$TOKEN" "$MD.new"

    echo plain > "$MD"
    check "a clean local file is restored"    eval 'run_file yes && grep -qx "older clean copy" "$MD"'
  done
done

echo
if [ "$FAILURES" -ne 0 ]; then
  echo "FAIL ($FAILURES)"
  exit 1
fi
echo "PASS"
