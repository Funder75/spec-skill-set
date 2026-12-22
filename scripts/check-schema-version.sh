#!/usr/bin/env bash
# Maintainer gate: equal-ok / main+1 on SCHEMA_VERSION, and hop-or-ack when
# contract paths change (skills/spec/templates/ + spec-docs.md role map).
# This-repo only — not part of the shipped consumer /spec update stage.
set -euo pipefail

SCHEMA_PATH="skills/spec/SCHEMA_VERSION"
CATALOG_PATH="skills/spec/UPDATE_CHANGES.md"
SKILL_PATH="skills/spec/spec-docs.md"
TEMPLATES_PATH="skills/spec/templates"

# Checked form of the PR-template no-bump box (D8 (no-bump form)).
NO_BUMP_CHECKED_RE='^[[:space:]]*-[[:space:]]*\[[xX]\][[:space:]]*\*\*No schema bump\*\*'

usage() {
  cat <<'EOF'
Usage: check-schema-version.sh

  Compare skills/spec/SCHEMA_VERSION to BASE_REF (default: origin/main, else main).
  Equal versions pass the version rule; a differing branch version MUST be exactly
  main+1. Jump, downgrade, or a missing SCHEMA_VERSION on either side fails.

  When contract paths change vs BASE_REF (templates/ seeds, or the D1 role map in
  spec-docs.md), require a new UPDATE_CHANGES hop (with matching bump when the hop
  advances the integer) or a checked "**No schema bump**" box in the PR body.

Env:
  BASE_REF       Git ref for main (default: origin/main or main)
  PR_BODY        PR description text (CI). Optional when no contract-path change.
  PR_BODY_FILE   File containing PR body (alternative to PR_BODY)
EOF
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || {
  echo "check-schema-version: must run inside a git repository" >&2
  exit 1
}
cd "$ROOT"

resolve_base_ref() {
  if [ -n "${BASE_REF:-}" ]; then
    printf '%s\n' "$BASE_REF"
    return 0
  fi
  if git rev-parse --verify --quiet origin/main >/dev/null; then
    printf '%s\n' "origin/main"
    return 0
  fi
  if git rev-parse --verify --quiet main >/dev/null; then
    printf '%s\n' "main"
    return 0
  fi
  echo "check-schema-version: no BASE_REF and neither origin/main nor main exists" >&2
  return 1
}

BASE="$(resolve_base_ref)"
if ! git rev-parse --verify --quiet "$BASE" >/dev/null; then
  echo "check-schema-version: BASE_REF '$BASE' is not a valid git ref" >&2
  exit 1
fi

read_version_file() {
  # stdin → trimmed positive integer, or fail
  local raw
  raw="$(tr -d '[:space:]')"
  if ! printf '%s' "$raw" | grep -Eq '^[1-9][0-9]*$'; then
    return 1
  fi
  printf '%s\n' "$raw"
}

version_at_ref() {
  local ref="$1"
  if ! git cat-file -e "${ref}:${SCHEMA_PATH}" 2>/dev/null; then
    return 1
  fi
  git show "${ref}:${SCHEMA_PATH}" | read_version_file
}

file_at_ref_or_empty() {
  local ref="$1" path="$2"
  if git cat-file -e "${ref}:${path}" 2>/dev/null; then
    git show "${ref}:${path}"
  else
    printf ''
  fi
}

# Branch version: working tree (PR checkout / local edits).
if [ ! -f "$SCHEMA_PATH" ]; then
  echo "check-schema-version: missing $SCHEMA_PATH on branch (working tree)" >&2
  exit 1
fi
BRANCH_VER="$(read_version_file <"$SCHEMA_PATH")" || {
  echo "check-schema-version: $SCHEMA_PATH on branch is not a positive integer" >&2
  exit 1
}

MAIN_VER="$(version_at_ref "$BASE")" || {
  echo "check-schema-version: missing or unreadable $SCHEMA_PATH on $BASE" >&2
  exit 1
}

# --- SL4/R1 (version rule) ---
if [ "$BRANCH_VER" -eq "$MAIN_VER" ]; then
  echo "version rule: branch SCHEMA_VERSION=$BRANCH_VER equals $BASE (ok)"
elif [ "$BRANCH_VER" -eq "$((MAIN_VER + 1))" ]; then
  echo "version rule: branch SCHEMA_VERSION=$BRANCH_VER is exactly $BASE+1 (ok)"
else
  echo "check-schema-version: version rule failed — branch=$BRANCH_VER $BASE=$MAIN_VER (must equal or be exactly main+1)" >&2
  exit 1
fi

extract_role_map() {
  # D7 (contract paths): emitted role map table under D1 (role map) in spec-docs.md
  awk '
    /^\*\*D1 \(role map\)/ { keep=1 }
    keep {
      print
      if (in_table && $0 !~ /^\|/) { exit }
      if ($0 ~ /^\|/) in_table=1
    }
  '
}

hop_headings() {
  # Emit "A->B" lines for ## A → B / ## A -> B headings (no match → empty, exit 0)
  grep -E '^##[[:space:]]*[0-9]+[[:space:]]*(→|->)[[:space:]]*[0-9]+[[:space:]]*$' \
    | sed -E 's/^##[[:space:]]*([0-9]+)[[:space:]]*(→|->)[[:space:]]*([0-9]+)[[:space:]]*$/\1->\3/' \
    || true
}

role_map_changed() {
  local base_map head_map
  base_map="$(file_at_ref_or_empty "$BASE" "$SKILL_PATH" | extract_role_map)"
  if [ -f "$SKILL_PATH" ]; then
    head_map="$(extract_role_map <"$SKILL_PATH")"
  else
    head_map=""
  fi
  [ "$base_map" != "$head_map" ]
}

templates_changed() {
  # Any diff under templates/ (including unstaged) vs BASE
  if ! git diff --quiet "$BASE" -- "$TEMPLATES_PATH" 2>/dev/null; then
    return 0
  fi
  # Also catch untracked new files under templates/
  local untracked
  untracked="$(git ls-files --others --exclude-standard -- "$TEMPLATES_PATH" || true)"
  [ -n "$untracked" ]
}

CONTRACT_CHANGED=0
if templates_changed; then
  echo "contract paths: templates/ changed vs $BASE"
  CONTRACT_CHANGED=1
fi
if role_map_changed; then
  echo "contract paths: spec-docs.md D1 (role map) changed vs $BASE"
  CONTRACT_CHANGED=1
fi

if [ "$CONTRACT_CHANGED" -eq 0 ]; then
  echo "hop-or-ack: no contract-path changes (ok)"
  exit 0
fi

# --- SL4/R2 (hop or acknowledge) ---
pr_body=""
if [ -n "${PR_BODY_FILE:-}" ]; then
  if [ ! -f "$PR_BODY_FILE" ]; then
    echo "check-schema-version: PR_BODY_FILE not found: $PR_BODY_FILE" >&2
    exit 1
  fi
  pr_body="$(cat "$PR_BODY_FILE")"
elif [ -n "${PR_BODY:-}" ]; then
  pr_body="$PR_BODY"
fi

if printf '%s\n' "$pr_body" | grep -Eq "$NO_BUMP_CHECKED_RE"; then
  echo "hop-or-ack: checked **No schema bump** box present (ok)"
  exit 0
fi

base_hops="$(file_at_ref_or_empty "$BASE" "$CATALOG_PATH" | hop_headings | sed '/^$/d' | sort -u)"
if [ -f "$CATALOG_PATH" ]; then
  head_hops="$(hop_headings <"$CATALOG_PATH" | sed '/^$/d' | sort -u)"
else
  head_hops=""
fi

# Empty vars must not become a blank line for comm(1).
lines_or_empty() {
  if [ -n "$1" ]; then
    printf '%s\n' "$1"
  fi
}

new_hops="$(comm -13 <(lines_or_empty "$base_hops") <(lines_or_empty "$head_hops") | sed '/^$/d')"

if [ -z "$new_hops" ]; then
  echo "check-schema-version: contract paths changed but no new UPDATE_CHANGES hop and no checked **No schema bump** box" >&2
  exit 1
fi

# Matching bump: every new hop end must equal branch SCHEMA_VERSION; hop must advance from main when version differs.
while IFS= read -r hop; do
  [ -z "$hop" ] && continue
  start="${hop%%->*}"
  end="${hop#*->}"
  if [ "$end" != "$BRANCH_VER" ]; then
    echo "check-schema-version: new hop ${start} → ${end} does not end at branch SCHEMA_VERSION=$BRANCH_VER" >&2
    exit 1
  fi
  if [ "$BRANCH_VER" -ne "$MAIN_VER" ] && [ "$start" -ne "$MAIN_VER" ]; then
    echo "check-schema-version: new hop ${start} → ${end} must start at $BASE SCHEMA_VERSION=$MAIN_VER when bumping" >&2
    exit 1
  fi
done <<<"$new_hops"

echo "hop-or-ack: new catalog hop(s) with matching bump (ok)"
exit 0
