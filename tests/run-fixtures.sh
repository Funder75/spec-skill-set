#!/bin/sh
# Run the checker on every folder in tests/fixtures.
#   *-ok     must exit 0
#   *-fail   must exit 1
#   others   are support folders and are skipped
# When a folder has expected.txt, the output must contain each of its lines.
# The finished examples in skills/spec/examples must pass too, without warnings.
#
# The suite runs once per awk found on this machine, side by side. Different
# awks support different patterns, and a pattern an awk does not know silently
# matches nothing.
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"
VALIDATE=skills/spec/scripts/validate
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# $1 = label. Exits 1 when any fixture gives the wrong result.
run_suite() {
  label=$1
  count=0
  fail=0
  for dir in tests/fixtures/*/; do
    slug=$(basename "$dir")
    args=""
    case "$slug" in
      check-paths-*) args="--check-paths" ;;
    esac
    case "$slug" in
      *-ok) want_code=0 ;;
      *-fail) want_code=1 ;;
      *) continue ;;
    esac
    count=$((count + 1))
    code=0
    # shellcheck disable=SC2086
    out=$(/bin/sh "$VALIDATE" $args "$dir" 2>&1) || code=$?
    if [ "$code" -ne "$want_code" ]; then
      printf 'FAIL [%s] %s: expected exit %s, got %s\n%s\n' "$label" "$slug" "$want_code" "$code" "$out"
      fail=1
    fi
    if [ -f "${dir}expected.txt" ]; then
      while IFS= read -r want || [ -n "$want" ]; do
        [ -n "$want" ] || continue
        if ! printf '%s\n' "$out" | grep -Fq -- "$want"; then
          printf 'FAIL [%s] %s: output does not contain: %s\n%s\n' "$label" "$slug" "$want" "$out"
          fail=1
        fi
      done < "${dir}expected.txt"
    fi
  done
  # The finished examples in the skill must pass without even a warning.
  for dir in skills/spec/examples/*/; do
    count=$((count + 1))
    code=0
    out=$(/bin/sh "$VALIDATE" "$dir" 2>&1) || code=$?
    if [ "$code" -ne 0 ] || [ -n "$out" ]; then
      printf 'FAIL [%s] %s: expected no errors and no warnings\n%s\n' "$label" "$dir" "$out"
      fail=1
    fi
  done
  echo "[$label] $count fixtures checked"
  return "$fail"
}

names=""
pids=""
for name in gawk mawk original-awk busybox; do
  bin=$(command -v "$name" 2>/dev/null || true)
  [ -n "$bin" ] || continue
  mkdir "$work/$name"
  if [ "$name" = busybox ]; then
    "$bin" awk 'BEGIN { exit 0 }' 2>/dev/null || continue
    printf '#!/bin/sh\nexec "%s" awk "$@"\n' "$bin" > "$work/$name/awk"
    chmod +x "$work/$name/awk"
  else
    ln -s "$bin" "$work/$name/awk"
  fi
  ( PATH="$work/$name:$PATH"; run_suite "$name" ) > "$work/$name.log" 2>&1 &
  names="$names $name"
  pids="$pids $!"
done

if [ -z "$names" ]; then
  run_suite "default awk"
  exit $?
fi

status=0
for pid in $pids; do
  wait "$pid" || status=1
done
for name in $names; do
  cat "$work/$name.log"
done
exit "$status"
