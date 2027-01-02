#!/usr/bin/env bash
# Packager cases for scripts/package-claude-account-skill.sh.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SCRIPT="$ROOT/scripts/package-claude-account-skill.sh"
PASS=0
FAIL=0

assert_contains() {
  local haystack="$1"
  local needle="$2"
  local label="$3"
  if printf '%s' "$haystack" | grep -F -- "$needle" >/dev/null; then
    PASS=$((PASS + 1))
    echo "PASS: $label"
  else
    FAIL=$((FAIL + 1))
    echo "FAIL: $label" >&2
    echo "  expected to contain: $needle" >&2
  fi
}

assert_not_contains() {
  local haystack="$1"
  local needle="$2"
  local label="$3"
  if printf '%s' "$haystack" | grep -F -- "$needle" >/dev/null; then
    FAIL=$((FAIL + 1))
    echo "FAIL: $label" >&2
    echo "  expected NOT to contain: $needle" >&2
  else
    PASS=$((PASS + 1))
    echo "PASS: $label"
  fi
}

assert_eq() {
  local got="$1"
  local want="$2"
  local label="$3"
  if [ "$got" = "$want" ]; then
    PASS=$((PASS + 1))
    echo "PASS: $label"
  else
    FAIL=$((FAIL + 1))
    echo "FAIL: $label" >&2
    echo "  got:  $got" >&2
    echo "  want: $want" >&2
  fi
}

OUT_DIR="$(mktemp -d "${TMPDIR:-/tmp}/claude-pack.XXXXXX")"
UNPACK="$(mktemp -d "${TMPDIR:-/tmp}/claude-unpack.XXXXXX")"
trap 'rm -rf "$OUT_DIR" "$UNPACK"' EXIT

PACK_OUT="$(bash "$SCRIPT" "$OUT_DIR" 2>&1)" || true
ZIP="$OUT_DIR/spec-plugin.zip"

assert_eq "$(test -f "$ZIP" && echo yes || echo no)" "yes" \
  "packager writes spec-plugin.zip"
assert_eq "$(test -f "$OUT_DIR/spec.skill" && echo yes || echo no)" "no" \
  "packager does not write spec.skill"
assert_contains "$PACK_OUT" "spec-plugin.zip" \
  "success text names spec-plugin.zip"
assert_contains "$PACK_OUT" "https://claude.ai/plugins" \
  "success text names the plugins upload page"

if [ -f "$ZIP" ]; then
  LIST="$(unzip -l "$ZIP")"
  unzip -q "$ZIP" -d "$UNPACK"

  for path in \
    skills/spec/SKILL.md \
    skills/spec-create/SKILL.md \
    skills/spec-create-epic/SKILL.md \
    skills/spec-explore/SKILL.md \
    skills/spec-next/SKILL.md \
    skills/spec-promote/SKILL.md \
    skills/spec-implement/SKILL.md \
    skills/spec-auto-continue/SKILL.md \
    skills/spec-audit/SKILL.md \
    skills/spec-archive/SKILL.md \
    skills/spec-update/SKILL.md \
    skills/spec-bootstrap/SKILL.md \
    skills/spec-fill-conventions/SKILL.md \
    skills/spec-linear-sync/SKILL.md
  do
    assert_contains "$LIST" "$path" "zip contains $path"
  done

  assert_not_contains "$LIST" "spec_" "zip has no leftover spec_ paths"
  assert_eq "$(test -f "$UNPACK/.claude-plugin/plugin.json" && echo yes || echo no)" "yes" \
    "unpacked zip has plugin manifest"
  if [ -f "$UNPACK/.claude-plugin/plugin.json" ]; then
    NAME="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["name"])' "$UNPACK/.claude-plugin/plugin.json")"
    assert_eq "$NAME" "spec" "plugin name is spec"
  fi

  STRIPPED=yes
  while IFS= read -r skill; do
    if grep -q 'disable-model-invocation' "$skill"; then
      STRIPPED=no
      echo "FAIL: packed file still has disable-model-invocation: $skill" >&2
    fi
  done < <(find "$UNPACK" -name SKILL.md)
  assert_eq "$STRIPPED" "yes" "packed SKILL.md files drop disable-model-invocation"

  if [ -f "$UNPACK/skills/spec-create/SKILL.md" ]; then
    CREATE="$(cat "$UNPACK/skills/spec-create/SKILL.md")"
    assert_contains "$CREATE" "../spec/SKILL.md" \
      "packed spec-create still points at ../spec/SKILL.md"
  else
    FAIL=$((FAIL + 1))
    echo "FAIL: packed spec-create SKILL.md is missing" >&2
  fi
else
  FAIL=$((FAIL + 1))
  echo "FAIL: cannot inspect missing spec-plugin.zip" >&2
fi

echo
echo "Passed: $PASS  Failed: $FAIL"
if [ "$FAIL" -ne 0 ]; then
  exit 1
fi
exit 0
