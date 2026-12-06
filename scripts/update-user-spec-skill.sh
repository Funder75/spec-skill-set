#!/usr/bin/env bash
# Copy this checkout's skills/spec into ~/.cursor/skills/spec, and into any
# Cursor Agent Store skills/spec trees (manually attached skills often load
# from those, not from ~/.cursor/skills). When destination is omitted, also
# discover sibling skills/spec_*/ peers and sync each the same way.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: update-user-spec-skill.sh [--yes] [--dry-run] [source] [destination]

  source       Defaults to <repo>/skills/spec
  destination  Defaults to ~/.cursor/skills/spec
               When omitted, also updates every
               ~/Library/Application Support/Cursor/AgentStores/*/files/skills/spec
               that already exists (macOS Agent Store copies), and syncs each
               sibling skills/spec_*/ peer (with SKILL.md) into
               ~/.cursor/skills/<peer>/ and matching Agent Store siblings.
               An explicit destination updates only that path (umbrella only;
               no peer discovery).

  --yes        Delete destination-only files without prompting
  --dry-run    Show what would change; do not copy or delete
EOF
}

YES=0
DRY_RUN=0
SOURCE_ARG=""
DEST_ARG=""

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    --yes|-y)
      YES=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --)
      shift
      break
      ;;
    -*)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
    *)
      if [ -z "$SOURCE_ARG" ]; then
        SOURCE_ARG="$1"
      elif [ -z "$DEST_ARG" ]; then
        DEST_ARG="$1"
      else
        echo "Unexpected argument: $1" >&2
        usage >&2
        exit 2
      fi
      shift
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE="${SOURCE_ARG:-$REPO_ROOT/skills/spec}"
PRIMARY_DEST="${DEST_ARG:-$HOME/.cursor/skills/spec}"
EXPLICIT_DEST=0
if [ -n "$DEST_ARG" ]; then
  EXPLICIT_DEST=1
fi

if [ ! -f "$SOURCE/SKILL.md" ]; then
  echo "Source is missing SKILL.md: $SOURCE" >&2
  echo "Stopping. Nothing was deleted or copied." >&2
  exit 1
fi
if [ ! -d "$SOURCE/stages" ] || [ ! -d "$SOURCE/templates" ]; then
  echo "Source must contain stages/ and templates/: $SOURCE" >&2
  echo "Stopping. Nothing was deleted or copied." >&2
  exit 1
fi

# Sorted relative paths of regular files under a tree.
list_files() {
  local root="$1"
  if [ ! -d "$root" ]; then
    return 0
  fi
  (cd "$root" && find . -type f ! -name '.DS_Store' | sed 's|^\./||' | sort)
}

# Discover macOS Agent Store skills/spec trees (manually attached skills).
discover_agent_store_dests() {
  local stores_root="$HOME/Library/Application Support/Cursor/AgentStores"
  if [ ! -d "$stores_root" ]; then
    return 0
  fi
  find "$stores_root" -type f -path '*/files/skills/spec/SKILL.md' 2>/dev/null \
    | sed 's|/SKILL.md$||' \
    | sort -u
}

# Discover sibling peer folders next to skills/spec (name = token; must have SKILL.md).
discover_peers() {
  local skills_parent="$1"
  local dir base
  if [ ! -d "$skills_parent" ]; then
    return 0
  fi
  for dir in "$skills_parent"/spec_*/; do
    [ -d "$dir" ] || continue
    base="$(basename "$dir")"
    case "$base" in
      spec_*) ;;
      *) continue ;;
    esac
    if [ ! -f "${dir}SKILL.md" ]; then
      continue
    fi
    printf '%s\n' "$base"
  done | sort -u
}

# Sync one source tree into one destination. expected_name is frontmatter name to warn on.
sync_one_dest() {
  local SRC="$1"
  local DEST="$2"
  local EXPECTED_NAME="$3"
  local SOURCE_LIST DEST_LIST SOURCE_COUNT ORPHANS ORPHAN_COUNT DELETE_ORPHANS
  local answer f

  SOURCE_LIST="$(list_files "$SRC")"
  DEST_LIST="$(list_files "$DEST")"
  SOURCE_COUNT="$(printf '%s\n' "$SOURCE_LIST" | sed '/^$/d' | wc -l | tr -d ' ')"

  ORPHANS=""
  ORPHAN_COUNT=0
  if [ -n "$DEST_LIST" ]; then
    while IFS= read -r f; do
      [ -z "$f" ] && continue
      if ! printf '%s\n' "$SOURCE_LIST" | grep -Fxq -- "$f"; then
        ORPHANS="${ORPHANS}${f}"$'\n'
        ORPHAN_COUNT=$((ORPHAN_COUNT + 1))
      fi
    done <<EOF
$DEST_LIST
EOF
  fi

  echo "Source:      $SRC"
  echo "Destination: $DEST"
  echo "Files to copy: $SOURCE_COUNT"

  DELETE_ORPHANS=0
  if [ "$ORPHAN_COUNT" -gt 0 ]; then
    echo
    echo "Destination-only files (not in source):"
    printf '%s' "$ORPHANS" | sed '/^$/d' | sed 's/^/  /'
    if [ "$DRY_RUN" -eq 1 ] && [ "$YES" -eq 1 ]; then
      # Preview would-delete lines without touching the filesystem (SL1/R5).
      DELETE_ORPHANS=1
    elif [ "$DRY_RUN" -eq 1 ]; then
      echo "(dry-run) would ask before deleting these"
    elif [ "$YES" -eq 1 ]; then
      DELETE_ORPHANS=1
      echo "Deleting them (--yes)."
    else
      printf "Delete these %s file(s)? [y/N] " "$ORPHAN_COUNT"
      read -r answer
      case "$answer" in
        y|Y|yes|YES) DELETE_ORPHANS=1 ;;
        *) echo "Leaving destination-only files in place." ;;
      esac
    fi
  else
    echo "No destination-only files."
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    echo
    echo "(dry-run) would copy $SOURCE_COUNT file(s) into $DEST"
    if [ "$DELETE_ORPHANS" -eq 1 ]; then
      echo "(dry-run) would delete $ORPHAN_COUNT destination-only file(s)"
    fi
  else
    mkdir -p "$DEST"
    # Copy tree; do not use --delete so orphans stay until confirmed.
    if command -v rsync >/dev/null 2>&1; then
      rsync -a --exclude '.DS_Store' "$SRC"/ "$DEST"/
    else
      (cd "$SRC" && tar cf - --exclude='.DS_Store' .) | (cd "$DEST" && tar xf -)
    fi

    if [ "$DELETE_ORPHANS" -eq 1 ]; then
      while IFS= read -r f; do
        [ -z "$f" ] && continue
        rm -f "$DEST/$f"
      done <<EOF
$ORPHANS
EOF
      find "$DEST" -type d -empty -delete 2>/dev/null || true
    fi

    # Keep skill identity; never rename the skill or rewrite content.
    if ! grep -qE "^name:[[:space:]]*${EXPECTED_NAME}[[:space:]]*$" "$DEST/SKILL.md"; then
      echo "Warning: $DEST/SKILL.md frontmatter name is not '${EXPECTED_NAME}'." >&2
      echo "Fix it manually; this script does not rewrite skill content." >&2
    fi
  fi
}

DESTS=("$PRIMARY_DEST")
if [ "$EXPLICIT_DEST" -eq 0 ]; then
  while IFS= read -r agent_dest; do
    [ -z "$agent_dest" ] && continue
    if [ "$agent_dest" = "$PRIMARY_DEST" ]; then
      continue
    fi
    DESTS+=("$agent_dest")
  done < <(discover_agent_store_dests)
fi

for DEST in "${DESTS[@]}"; do
  sync_one_dest "$SOURCE" "$DEST" "spec"
  echo
done

# Peer discovery when destination is omitted (including custom source only).
if [ "$EXPLICIT_DEST" -eq 0 ]; then
  SKILLS_PARENT="$(cd "$SOURCE/.." && pwd)"
  while IFS= read -r peer; do
    [ -z "$peer" ] && continue
    PEER_SRC="$SKILLS_PARENT/$peer"
    PEER_PRIMARY="$HOME/.cursor/skills/$peer"
    PEER_DESTS=("$PEER_PRIMARY")
    while IFS= read -r agent_spec_dest; do
      [ -z "$agent_spec_dest" ] && continue
      # Sibling beside an existing skills/spec in that store.
      agent_peer_dest="$(cd "$(dirname "$agent_spec_dest")" && pwd)/$peer"
      if [ "$agent_peer_dest" = "$PEER_PRIMARY" ]; then
        continue
      fi
      PEER_DESTS+=("$agent_peer_dest")
    done < <(discover_agent_store_dests)

    for PEER_DEST in "${PEER_DESTS[@]}"; do
      sync_one_dest "$PEER_SRC" "$PEER_DEST" "$peer"
      echo
    done
  done < <(discover_peers "$SKILLS_PARENT")
fi

REVISION="unknown"
if git -C "$REPO_ROOT" rev-parse --short HEAD >/dev/null 2>&1; then
  REVISION="$(git -C "$REPO_ROOT" rev-parse --short HEAD)"
fi

if [ "$DRY_RUN" -eq 1 ]; then
  echo "Source revision: $REVISION"
else
  echo "Copied revision: $REVISION"
  echo "Reload the window or open a new Agent chat, then invoke /spec."
fi
