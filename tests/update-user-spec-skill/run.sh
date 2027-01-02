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
  unset CLAUDE_CONFIG_DIR
  make_umbrella "$FIXTURE/skills/spec"
  make_peer "$FIXTURE/skills/spec-promote" "spec-promote"
  make_peer "$FIXTURE/skills/spec-implement" "spec-implement"
  # Folder matching glob but missing SKILL.md — must be skipped.
  mkdir -p "$FIXTURE/skills/spec-orphan-empty"
  echo "not-a-skill" >"$FIXTURE/skills/spec-orphan-empty/README.md"
  # Agent Store with skills/spec present.
  STORE_WITH="$HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec"
  make_umbrella "$STORE_WITH"
  # Agent Store without skills/spec — peers must skip this root.
  mkdir -p "$HOME/Library/Application Support/Cursor/AgentStores/store-without/files/skills"
  echo "other" >"$HOME/Library/Application Support/Cursor/AgentStores/store-without/files/skills/other.txt"
  # Cloud Agent sync tree with skills/spec present.
  CLOUD_WITH="$HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-with/files/skills/spec"
  make_umbrella "$CLOUD_WITH"
  # Cloud store without files/skills — must be skipped.
  mkdir -p "$HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-without/files/other"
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
assert_contains "$OUT" "Destination: $HOME/.cursor/skills/spec-promote" \
  "dry-run lists ~/.cursor/skills/spec-promote"
assert_contains "$OUT" "Destination: $HOME/.cursor/skills/spec-implement" \
  "dry-run lists ~/.cursor/skills/spec-implement"
assert_contains "$OUT" \
  "Destination: $HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec-promote" \
  "dry-run lists Agent Store peer sibling for store-with"
assert_contains "$OUT" \
  "Destination: $HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec-implement" \
  "dry-run lists Agent Store implement peer for store-with"
assert_contains "$OUT" \
  "Destination: $HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-with/files/skills/spec-promote" \
  "dry-run lists Cloud Agent sync peer sibling for cloud-with"
assert_contains "$OUT" \
  "Destination: $HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-with/files/skills/spec-implement" \
  "dry-run lists Cloud Agent sync implement peer for cloud-with"
assert_not_contains "$OUT" "cloud-without" \
  "Cloud Agent store without files/skills is skipped"
assert_not_contains "$OUT" "spec-orphan-empty" \
  "folder without SKILL.md is skipped"
assert_not_contains "$OUT" "store-without/files/skills/spec-" \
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
CLOUD_UMBRELLA_DEST="$HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-with/files/skills/spec"
if printf '%s\n' "$OUT" | grep -Fxq -- "Destination: $CLOUD_UMBRELLA_DEST"; then
  FAIL=$((FAIL + 1))
  echo "FAIL: identical Cloud Agent umbrella is quiet on dry-run" >&2
  echo "  expected NOT to contain exact Destination line for cloud-with umbrella" >&2
else
  PASS=$((PASS + 1))
  echo "PASS: identical Cloud Agent umbrella is quiet on dry-run"
fi
assert_contains "$OUT" "Would update 7 destination(s), skipped 2 already up to date." \
  "dry-run summary counts missing peers/primary and skipped identical store umbrellas"

# --- Case 2: custom source only still peer-discovers ---
OUT2="$(bash "$SCRIPT" --dry-run "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$OUT2" "Destination: $HOME/.cursor/skills/spec-promote" \
  "custom source only still discovers peers"

# --- Case 3: explicit source + destination = umbrella only ---
EXPLICIT_DEST="$(mktemp -d "${TMPDIR:-/tmp}/uus-explicit.XXXXXX")"
EXPLICIT_DEST="$(cd "$EXPLICIT_DEST" && pwd)"
OUT3="$(bash "$SCRIPT" --dry-run "$FIXTURE/skills/spec" "$EXPLICIT_DEST" 2>&1)" || true
assert_contains "$OUT3" "Destination: $EXPLICIT_DEST" \
  "explicit dest syncs umbrella"
assert_not_contains "$OUT3" "spec-promote" \
  "explicit source+dest does not peer-discover"
assert_not_contains "$OUT3" "spec-implement" \
  "explicit source+dest does not list implement peer"
assert_not_contains "$OUT3" "cursor_agent_stores" \
  "explicit source+dest does not update the Cloud Agent sync folder"
assert_contains "$OUT3" "Would update 1 destination(s), skipped 0 already up to date." \
  "explicit dest dry-run summary is umbrella-only"
rm -rf "$EXPLICIT_DEST"

# --- Case 4: wrong frontmatter name warns; content not rewritten ---
make_peer "$FIXTURE/skills/spec-warnme" "not-warnme"
WARN_OUT="$(bash "$SCRIPT" --yes "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$WARN_OUT" "frontmatter name is not 'spec-warnme'" \
  "wrong frontmatter name warns"
AFTER_WARN="$(cat "$HOME/.cursor/skills/spec-warnme/SKILL.md")"
assert_contains "$AFTER_WARN" "name: not-warnme" \
  "wrong name content is not rewritten by the script"

# --- Case 5: live sync creates peer folders beside Agent Store skills/spec ---
assert_eq "$(test -f "$HOME/.cursor/skills/spec-promote/SKILL.md" && echo yes || echo no)" "yes" \
  "sync creates ~/.cursor/skills/spec-promote/SKILL.md"
assert_eq "$(test -f "$HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec-promote/SKILL.md" && echo yes || echo no)" "yes" \
  "sync creates Agent Store peer sibling"
assert_eq "$(test -e "$HOME/Library/Application Support/Cursor/AgentStores/store-without/files/skills/spec-promote" && echo yes || echo no)" "no" \
  "store-without does not gain peer folders"
assert_eq "$(test -f "$HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-with/files/skills/spec-promote/SKILL.md" && echo yes || echo no)" "yes" \
  "sync creates Cloud Agent sync peer sibling"
assert_eq "$(test -e "$HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-without/files/skills" && echo yes || echo no)" "no" \
  "cloud-without does not gain a skills directory"

# --- Case 6: second run stays quiet when everything already matches ---
QUIET_OUT="$(bash "$SCRIPT" --dry-run "$FIXTURE/skills/spec" 2>&1)" || true
assert_not_contains "$QUIET_OUT" "Destination:" \
  "dry-run after sync prints no Destination lines when everything matches"
assert_contains "$QUIET_OUT" "Would update 0 destination(s), skipped 12 already up to date." \
  "dry-run after sync reports all destinations skipped"
# 12 = primary + store-with + cloud-with umbrellas + 3 peers × 3 locations (promote, implement, warnme)

# --- Case 7: --host targets only the named hosts, umbrella plus peers ---
HOST_OUT="$(bash "$SCRIPT" --dry-run --host claude "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$HOST_OUT" "Destination: $HOME/.claude/skills/spec-promote" \
  "--host claude lists ~/.claude/skills peers"
assert_not_contains "$HOST_OUT" "$HOME/.cursor" \
  "--host claude does not touch ~/.cursor"
assert_contains "$HOST_OUT" "Would update 4 destination(s), skipped 0 already up to date." \
  "--host claude skips Cursor Agent Store and Cloud Agent copies"
assert_eq "$(test -e "$HOME/.claude" && echo yes || echo no)" "no" \
  "--host dry-run writes nothing"

MULTI_OUT="$(bash "$SCRIPT" --yes --host claude,antigravity --host=agents --host claude "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$MULTI_OUT" "Updated 12 destination(s), skipped 0 already up to date." \
  "comma and repeated --host combine; a repeated host counts once"
for d in .claude/skills .gemini/config/skills .agents/skills; do
  assert_eq "$(test -f "$HOME/$d/spec/SKILL.md" && test -f "$HOME/$d/spec-promote/SKILL.md" && echo yes || echo no)" "yes" \
    "live sync creates umbrella and peer under ~/$d"
done

CONFIG_OUT="$(CLAUDE_CONFIG_DIR="$HOME/alt" bash "$SCRIPT" --dry-run --host claude "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$CONFIG_OUT" "Destination: $HOME/alt/skills/spec" \
  "--host claude honours CLAUDE_CONFIG_DIR"

# --- Case 8: --skills-dir installs umbrella plus peers into any directory ---
PROJ="$HOME/my project/.claude/skills"
DIR_OUT="$(bash "$SCRIPT" --yes --skills-dir "$PROJ/" "$FIXTURE/skills/spec" 2>&1)" || true
assert_eq "$(test -f "$PROJ/spec/SKILL.md" && test -f "$PROJ/spec-implement/SKILL.md" && echo yes || echo no)" "yes" \
  "--skills-dir creates umbrella and peers in a path with a space"
assert_contains "$DIR_OUT" "Updated 4 destination(s), skipped 0 already up to date." \
  "--skills-dir alone does not add the default host"

# --- Case 9: bad option combinations stop before copying ---
expect_usage_error() {
  local label="$1"
  shift
  local rc=0
  bash "$SCRIPT" --yes "$@" >/dev/null 2>&1 || rc=$?
  assert_eq "$rc" "2" "$label"
}
expect_usage_error "unknown host exits 2" --host claude,nope "$FIXTURE/skills/spec"
expect_usage_error "empty host name exits 2" --host claude,, "$FIXTURE/skills/spec"
expect_usage_error "--host without a value exits 2" --host
expect_usage_error "--skills-dir without a value exits 2" --skills-dir
expect_usage_error "--host with an explicit destination exits 2" --host claude "$FIXTURE/skills/spec" "$HOME/nope"
assert_eq "$(test -e "$HOME/nope" && echo yes || echo no)" "no" \
  "rejected combination copies nothing"

# --- Case 10: leftover spec_* folders from the old shortcut names are removed ---
make_peer "$HOME/.cursor/skills/spec_create" "spec_create"
make_peer "$HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec_create" "spec_create"
make_peer "$HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-with/files/skills/spec_promote" "spec_promote"
make_peer "$HOME/.claude/skills/spec_audit" "spec_audit"
RETIRED_DRY="$(bash "$SCRIPT" --dry-run "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$RETIRED_DRY" "Retired spec_* shortcut folders (old underscore names):" \
  "dry-run lists retired spec_* folders"
assert_contains "$RETIRED_DRY" "$HOME/.cursor/skills/spec_create" \
  "dry-run lists leftover ~/.cursor/skills/spec_create"
assert_contains "$RETIRED_DRY" \
  "$HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec_create" \
  "dry-run lists leftover Agent Store spec_create"
assert_contains "$RETIRED_DRY" \
  "$HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-with/files/skills/spec_promote" \
  "dry-run lists leftover Cloud Agent spec_promote"
assert_not_contains "$RETIRED_DRY" "$HOME/.claude/skills/spec_audit" \
  "default cursor host does not list Claude leftovers"
assert_contains "$RETIRED_DRY" "(dry-run) would ask before deleting these" \
  "dry-run without --yes asks before deleting retired folders"
assert_eq "$(test -d "$HOME/.cursor/skills/spec_create" && echo yes || echo no)" "yes" \
  "dry-run leaves retired folders in place"

RETIRED_CLAUDE_DRY="$(bash "$SCRIPT" --dry-run --host claude "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$RETIRED_CLAUDE_DRY" "$HOME/.claude/skills/spec_audit" \
  "--host claude lists leftover ~/.claude/skills/spec_audit"

RETIRED_LIVE="$(bash "$SCRIPT" --yes "$FIXTURE/skills/spec" 2>&1)" || true
assert_contains "$RETIRED_LIVE" "Deleting them (--yes)." \
  "live sync deletes retired folders with --yes"
assert_eq "$(test -e "$HOME/.cursor/skills/spec_create" && echo yes || echo no)" "no" \
  "live sync removes ~/.cursor/skills/spec_create"
assert_eq "$(test -e "$HOME/Library/Application Support/Cursor/AgentStores/store-with/files/skills/spec_create" && echo yes || echo no)" "no" \
  "live sync removes Agent Store spec_create"
assert_eq "$(test -e "$HOME/.grok/agent-host-daemon/cursor_agent_stores/cloud-with/files/skills/spec_promote" && echo yes || echo no)" "no" \
  "live sync removes Cloud Agent spec_promote"
assert_eq "$(test -f "$HOME/.cursor/skills/spec-promote/SKILL.md" && echo yes || echo no)" "yes" \
  "live sync keeps current spec-promote beside removed leftovers"
assert_eq "$(test -d "$HOME/.claude/skills/spec_audit" && echo yes || echo no)" "yes" \
  "cursor host leaves Claude leftovers for --host claude"

CLAUDE_CLEAN="$(bash "$SCRIPT" --yes --host claude "$FIXTURE/skills/spec" 2>&1)" || true
assert_eq "$(test -e "$HOME/.claude/skills/spec_audit" && echo yes || echo no)" "no" \
  "--host claude removes leftover spec_audit"
assert_eq "$(test -f "$HOME/.claude/skills/spec-promote/SKILL.md" && echo yes || echo no)" "yes" \
  "--host claude keeps current spec-promote"

QUIET_AFTER_RETIRED="$(bash "$SCRIPT" --dry-run "$FIXTURE/skills/spec" 2>&1)" || true
assert_not_contains "$QUIET_AFTER_RETIRED" "Retired spec_* shortcut folders" \
  "dry-run is quiet once retired folders are gone"

echo
echo "Passed: $PASS  Failed: $FAIL"
if [ "$FAIL" -ne 0 ]; then
  exit 1
fi
exit 0
