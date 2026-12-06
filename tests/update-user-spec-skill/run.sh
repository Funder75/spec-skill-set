#!/usr/bin/env bash
# Peer-discovery cases for scripts/update-user-spec-skill.sh (SL1/R4).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
SCRIPT="$ROOT/scripts/update-user-spec-skill.sh"
PASS=0
FAIL=0

assert_contains() {
  local haystack="$1"
  local needle="$2"
  local label="$3"
  if printf '%s' "$haystack" | grep -Fq -- "$needle"; then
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
  if printf '%s' "$haystack" | grep -Fq -- "$needle"; then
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

# Minimal umbrella tree that satisfies stages/ + templates/ check.
make_umbrella() {
  local dest="$1"
  mkdir -p "$dest/stages" "$dest/templates"
  cat >"$dest/SKILL.md" <<'EOF'
---
name: spec
description: fixture umbrella
disable-model-invocation: true
---

# Spec fixture
EOF
  : >"$dest/stages/.keep"
  : >"$dest/templates/.keep"
}

make_peer() {
  local dest="$1"
  local name="$2"
  mkdir -p "$dest"
  cat >"$dest/SKILL.md" <<EOF
---
name: ${name}
description: fixture peer
disable-model-invocation: true
---

# Peer fixture
EOF
}

setup_fixture() {
  FIXTURE="$(mktemp -d "${TMPDIR:-/tmp}/uus-fixture.XXXXXX")"
  HOME_FAKE="$(mktemp -d "${TMPDIR:-/tmp}/uus-home.XXXXXX")"
  # Canonicalize so Destination lines (pwd) match asserts when TMPDIR has a trailing slash.
  FIXTURE="$(cd "$FIXTURE" && pwd)"
  HOME_FAKE="$(cd "$HOME_FAKE" && pwd)"
  export HOME="$HOME_FAKE"
  make_umbrella "$FIXTURE/skills/spec"
  make_peer "$FIXTURE/skills/spec_promote" "spec_promote"
  make_peer "$FIXTURE/skills/spec_implement" "spec_implement"
  # Folder matching glob but missing SKILL.md — must be skipped.
  mkdir -p "$FIXTURE/skills/spec_orphan_empty"
  echo "not-a-skill" >"$FIXTURE/skills/spec_orphan_empty/README.md"
  # Agent Store with skills/spec present.
  STORE_WITH="$HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec"
  make_umbrella "$STORE_WITH"
  # Agent Store without skills/spec — peers must skip this root.
  mkdir -p "$HOME/Library/Application Support/Cursor/AgentStores/store-without/files/skills"
  echo "other" >"$HOME/Library/Application Support/Cursor/AgentStores/store-without/files/skills/other.txt"
}

cleanup() {
  rm -rf "${FIXTURE:-}" "${HOME_FAKE:-}"
}
trap cleanup EXIT

setup_fixture

# --- Case 1: destination omitted dry-run discovers peers + Agent Store siblings ---
# Missing destinations still print; identical Agent Store umbrella stays quiet.
OUT="$(bash "$SCRIPT" --dry-run "$FIXTURE/skills/spec" 2>&1)" || true

assert_contains "$OUT" "Destination: $HOME/.cursor/skills/spec" \
  "dry-run lists primary umbrella dest"
assert_contains "$OUT" "Destination: $HOME/.cursor/skills/spec_promote" \
  "dry-run lists ~/.cursor/skills/spec_promote"
assert_contains "$OUT" "Destination: $HOME/.cursor/skills/spec_implement" \
  "dry-run lists ~/.cursor/skills/spec_implement"
assert_contains "$OUT" \
  "Destination: $HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec_promote" \
  "dry-run lists Agent Store peer sibling for store-with"
assert_contains "$OUT" \
  "Destination: $HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec_implement" \
  "dry-run lists Agent Store implement peer for store-with"
assert_not_contains "$OUT" "spec_orphan_empty" \
  "folder without SKILL.md is skipped"
assert_not_contains "$OUT" "store-without/files/skills/spec_" \
  "Agent Store root without skills/spec is skipped for peers"
# store-with umbrella already matches fixture → quiet skip (exact Destination line absent).
STORE_UMBRELLA_DEST="$HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec"
if printf '%s\n' "$OUT" | grep -Fxq -- "Destination: $STORE_UMBRELLA_DEST"; then
  FAIL=$((FAIL + 1))
  echo "FAIL: identical Agent Store umbrella is quiet on dry-run" >&2
  echo "  expected NOT to contain exact Destination line for store-with umbrella" >&2
else
  PASS=$((PASS + 1))
  echo "PASS: identical Agent Store umbrella is quiet on dry-run"
fi
assert_contains "$OUT" "Would update 5 destination(s), skipped 1 already up to date." \
  "dry-run summary counts missing peers/primary and skipped identical store umbrella"

# --- Case 2: custom source only still peer-discovers ---
OUT2="$(bash "$SCRIPT" --dry-run "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$OUT2" "Destination: $HOME/.cursor/skills/spec_promote" \
  "custom source only still discovers peers"

# --- Case 3: explicit source + destination = umbrella only ---
EXPLICIT_DEST="$(mktemp -d "${TMPDIR:-/tmp}/uus-explicit.XXXXXX")"
EXPLICIT_DEST="$(cd "$EXPLICIT_DEST" && pwd)"
OUT3="$(bash "$SCRIPT" --dry-run "$FIXTURE/skills/spec" "$EXPLICIT_DEST" 2>&1)" || true
assert_contains "$OUT3" "Destination: $EXPLICIT_DEST" \
  "explicit dest syncs umbrella"
assert_not_contains "$OUT3" "spec_promote" \
  "explicit source+dest does not peer-discover"
assert_not_contains "$OUT3" "spec_implement" \
  "explicit source+dest does not list implement peer"
assert_contains "$OUT3" "Would update 1 destination(s), skipped 0 already up to date." \
  "explicit dest dry-run summary is umbrella-only"
rm -rf "$EXPLICIT_DEST"

# --- Case 4: wrong frontmatter name warns; content not rewritten ---
make_peer "$FIXTURE/skills/spec_warnme" "not_warnme"
WARN_OUT="$(bash "$SCRIPT" --yes "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$WARN_OUT" "frontmatter name is not 'spec_warnme'" \
  "wrong frontmatter name warns"
AFTER_WARN="$(cat "$HOME/.cursor/skills/spec_warnme/SKILL.md")"
assert_contains "$AFTER_WARN" "name: not_warnme" \
  "wrong name content is not rewritten by the script"

# --- Case 5: live sync creates peer folders beside Agent Store skills/spec ---
assert_eq "$(test -f "$HOME/.cursor/skills/spec_promote/SKILL.md" && echo yes || echo no)" "yes" \
  "sync creates ~/.cursor/skills/spec_promote/SKILL.md"
assert_eq "$(test -f "$HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec_promote/SKILL.md" && echo yes || echo no)" "yes" \
  "sync creates Agent Store peer sibling"
assert_eq "$(test -e "$HOME/Library/Application Support/Cursor/AgentStores/store-without/files/skills/spec_promote" && echo yes || echo no)" "no" \
  "store-without does not gain peer folders"

# --- Case 6: second run stays quiet when everything already matches ---
QUIET_OUT="$(bash "$SCRIPT" --dry-run "$FIXTURE/skills/spec" 2>&1)" || true
assert_not_contains "$QUIET_OUT" "Destination:" \
  "dry-run after sync prints no Destination lines when everything matches"
assert_contains "$QUIET_OUT" "Would update 0 destination(s), skipped 8 already up to date." \
  "dry-run after sync reports all destinations skipped"
# 8 = primary + store-with umbrella + 3 peers × 2 locations (promote, implement, warnme)

echo
echo "Passed: $PASS  Failed: $FAIL"
if [ "$FAIL" -ne 0 ]; then
  exit 1
fi
exit 0
