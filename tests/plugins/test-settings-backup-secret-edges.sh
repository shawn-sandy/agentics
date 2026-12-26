#!/usr/bin/env bash
set -euo pipefail

# Routes a secret could still take past the hold-back: an unpushed commit, a
# root entry that is not a backup target, a backup kept in a subdirectory of a
# repo, and a secret name with a suffix. Runs the skill's own blocks under bash
# and (when present) zsh. Fake values are assembled at runtime.

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SKILL="$ROOT/kit/plugins/settings-sync/skills/settings-backup/SKILL.md"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

TOKEN="ghp_$(printf 'a1B2%.0s' 1 2 3 4 5 6 7 8 9)"
AWS="wJalrXUtnFEMI/K7MDENG/""bPxRfiCYEXAMPLEKEY"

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
quiet() { ! grep -qF -e "$TOKEN" -e "$AWS" "$1"; }

init() {  # $1 repo root
  git -c init.defaultBranch=main init -q "$1"
  git -C "$1" config user.name test
  git -C "$1" config user.email test@example.com
  git -C "$1" config commit.gpgsign false
}
run() {  # $1 marker — runs that block against $REPO, output in $OUT
  local s
  s="$(awk -v m="$1" 'index($0, m) == 1 {f=1} f && /^```bash/ {c=1; next} c && /^```/ {exit} c {print}' "$SKILL")"
  [ -n "$s" ] || { echo "FAIL: no bash block after '$1'"; exit 1; }
  s="${s//<repo-path>/$REPO}"
  s="${s//<machine-name>/m1}"
  s="${s//included=\"\"/included=\"${APPROVED:-}\"}"
  HOME="$HOME_DIR" "$SH" -c "$s" >>"$OUT" 2>&1
}
SCAN='**Hold back files that match.**'
COMMIT='**Commit only real changes.**'
PUSH='**Push the machine branch.**'

for SH in bash zsh; do
  command -v "$SH" >/dev/null 2>&1 || continue
  echo "--- $SH"
  HOME_DIR="$TMP/$SH/home"
  mkdir -p "$HOME_DIR"

  # A secret name with a suffix.
  REPO="$TMP/$SH/names"; OUT="$TMP/$SH/names.out"; init "$REPO"
  mkdir -p "$REPO/rules"
  printf 'export AWS_SECRET_ACCESS_KEY=%s\n' "$AWS" > "$REPO/rules/aws.sh"
  run "$SCAN" || true
  check "suffixed secret name is held back"      test ! -e "$REPO/rules/aws.sh"

  # A hand-added root file is not a target: stop, and do not delete it.
  REPO="$TMP/$SH/stray"; OUT="$TMP/$SH/stray.out"; init "$REPO"
  git -C "$REPO" commit -q --allow-empty -m initial
  mkdir -p "$REPO/plans"
  printf 'T=%s\n' "$TOKEN" > "$REPO/plans/new.md"
  check "stray match stops the backup"           eval '! run "$SCAN"'
  check "stray file is not deleted"              test -f "$REPO/plans/new.md"
  check "stray output holds no value"            quiet "$OUT"

  # The backup is a subdirectory of a repo.
  OUT="$TMP/$SH/sub.out"; init "$TMP/$SH/dot"; REPO="$TMP/$SH/dot/claude"; mkdir -p "$REPO"
  echo clean > "$REPO/CLAUDE.md"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m initial
  printf 'T=%s\n' "$TOKEN" > "$REPO/CLAUDE.md"
  run "$SCAN"; run "$COMMIT"
  check "subdirectory keeps the clean copy"      test "$(git -C "$REPO" show HEAD:claude/CLAUDE.md)" = clean

  # A secret committed earlier but never pushed.
  REPO="$TMP/$SH/push"; OUT="$TMP/$SH/push.out"; init "$REPO"
  git -c init.defaultBranch=main init -q --bare "$TMP/$SH/origin.git"
  git -C "$REPO" remote add origin "$TMP/$SH/origin.git"
  git -C "$REPO" commit -q --allow-empty -m initial
  git -C "$REPO" push -q origin main
  git -C "$REPO" switch -q -c machines/m1
  printf 'T=%s\n' "$TOKEN" > "$REPO/CLAUDE.md"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m stranded
  echo clean > "$REPO/CLAUDE.md"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m cleaned
  check "unpushed secret stops the push"         eval '! run "$PUSH"'
  check "nothing reached origin"                 eval '! git -C "$TMP/$SH/origin.git" rev-parse -q --verify machines/m1'
  check "push report names the file"             grep -q 'CLAUDE.md' "$OUT"
  check "push output holds no value"             quiet "$OUT"
  # Names git would C-quote must still be scanned.
  git -C "$REPO" push -q -f origin main:machines/m1
  git -C "$REPO" reset -q --hard main
  mkdir -p "$REPO/hooks"
  printf 'T=%s\n' "$TOKEN" > "$REPO/hooks/my\"hook\\x\ty.sh"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m odd
  echo clean > "$REPO/hooks/my\"hook\\x\ty.sh"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m cleaned
  check "a quoted file name is still scanned"    eval '! run "$PUSH"'

  # Approving one file must not let an older commit through.
  printf 'T=%s\n' "$TOKEN" > "$REPO/settings.json"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m approved
  APPROVED=settings.json
  check "approval does not cover older commits"  eval '! run "$PUSH"'
  git -C "$REPO" reset -q --hard main
  printf 'T=%s\n' "$TOKEN" > "$REPO/settings.json"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m approved
  check "an approved file is pushed"             run "$PUSH"
  # A push that failed earlier: a newer commit sits on top of the approved one.
  git -C "$REPO" push -q -f origin main:machines/m1
  echo later > "$REPO/notes.md"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m later
  check "re-approval covers the older commit"    run "$PUSH"
  APPROVED=
  git -C "$REPO" push -q -f origin main:machines/m1
  git -C "$REPO" reset -q --hard main
  echo clean > "$REPO/CLAUDE.md"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m clean
  check "a clean branch still pushes"            run "$PUSH"

  # A scan that cannot read a file must stop, not pass it.
  REPO="$TMP/$SH/unreadable"; OUT="$TMP/$SH/unreadable.out"; init "$REPO"
  mkdir -p "$REPO/rules"; printf 'T=%s\n' "$TOKEN" > "$REPO/rules/r.md"; chmod 000 "$REPO/rules/r.md"
  check "unreadable file stops the scan"         eval '! run "$SCAN"'
  chmod 644 "$REPO/rules/r.md"

  # The same for an unpushed object that cannot be read.
  REPO="$TMP/$SH/broken"; OUT="$TMP/$SH/broken.out"; init "$REPO"
  git -c init.defaultBranch=main init -q --bare "$TMP/$SH/broken.git"
  git -C "$REPO" remote add origin "$TMP/$SH/broken.git"
  git -C "$REPO" switch -q -c machines/m1
  echo plain > "$REPO/CLAUDE.md"
  git -C "$REPO" add -A && git -C "$REPO" commit -q -m one
  blob="$(git -C "$REPO" rev-parse HEAD:CLAUDE.md)"
  obj="$REPO/.git/objects/${blob:0:2}/${blob:2}"
  chmod 000 "$obj"
  check "unreadable object stops the push"       eval '! run "$PUSH"'
  check "the failed scan is what stopped it"     grep -q 'scan of unpushed commits failed' "$OUT"
  chmod 444 "$obj"

  # A nested repo is a gitlink with no object here; it must not block the push.
  init "$REPO/skills/nested"
  git -C "$REPO/skills/nested" commit -q --allow-empty -m inner
  git -C "$REPO" add -A >/dev/null 2>&1 && git -C "$REPO" commit -q -m nested
  check "a nested repo does not block the push"  run "$PUSH"
done

# One pattern, everywhere it is written.
check "every copy of the pattern is identical" \
  test "$(grep -h "^re='" "$ROOT"/kit/plugins/settings-sync/skills/*/SKILL.md | sort -u | wc -l | tr -d ' ')" = 1

echo
if [ "$FAILURES" -ne 0 ]; then
  echo "FAIL ($FAILURES)"
  exit 1
fi
echo "PASS"
