#!/usr/bin/env bash
# Copy this checkout's skills/spec into ~/.cursor/skills/spec, into any
# Cursor Agent Store skills/spec trees (manually attached skills often load
# from those, not from ~/.cursor/skills), and into Cloud Agent sync trees
# under ~/.grok/agent-host-daemon/cursor_agent_stores/*/files/skills.
# When destination is omitted, also discover sibling skills/spec-*/ peers
# and sync each the same way.
# Destinations that already match source stay quiet; only real changes print.
# A single stderr progress line shows Working... n/total while a TTY is attached.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: update-user-spec-skill.sh [--yes] [--dry-run] [source] [destination]

  source       Defaults to <repo>/skills/spec
  destination  Defaults to ~/.cursor/skills/spec
               When omitted, also updates every
               ~/Library/Application Support/Cursor/AgentStores/*/files/skills/spec
               that already exists (macOS Agent Store copies), and every
               ~/.grok/agent-host-daemon/cursor_agent_stores/*/files/skills/spec
               whose files/skills directory already exists (Cloud Agent sync
               copies). Syncs each sibling skills/spec-*/ peer (with SKILL.md)
               into ~/.cursor/skills/<peer>/ and matching store siblings.
               Writing the Cloud Agent folder is what gets uploaded; ~/.cursor/skills
               is not watched again after Sync Skills for Cloud Agents is turned on.
               An explicit destination updates only that path (umbrella only;
               no peer discovery).
               Already-up-to-date destinations are skipped quietly; the run
               ends with a short updated/skipped summary.
               When stderr is a terminal, shows "Preparing..." then a rewriting
               "Working... n/total: name" line.

  --yes        Delete destination-only files without prompting
  --dry-run    Show what would change; do not copy or delete
EOF
}

YES=0
DRY_RUN=0
SOURCE_ARG=""
DEST_ARG=""
CHANGED_COUNT=0
SKIPPED_COUNT=0
PROGRESS_ON=0
PROGRESS_WIDTH=0
if [ -t 2 ]; then
  PROGRESS_ON=1
fi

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

# True when dest has every source file with identical content (orphans ignored here).
source_files_match_dest() {
  local SRC="$1"
  local DEST="$2"
  local SOURCE_LIST="$3"
  local f

  if [ ! -d "$DEST" ]; then
    return 1
  fi
  while IFS= read -r f; do
    [ -z "$f" ] && continue
    if [ ! -f "$DEST/$f" ]; then
      return 1
    fi
    if ! cmp -s "$SRC/$f" "$DEST/$f"; then
      return 1
    fi
  done <<EOF
$SOURCE_LIST
EOF
  return 0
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

# Discover Cloud Agent sync trees. Sync watches this folder, not ~/.cursor/skills,
# once "Sync Skills for Cloud Agents" has moved skills here. A files/skills
# directory means that store is already syncing; spec may not exist in it yet.
discover_cloud_spec_dests() {
  local stores_root="$HOME/.grok/agent-host-daemon/cursor_agent_stores"
  local skills_dir
  if [ ! -d "$stores_root" ]; then
    return 0
  fi
  while IFS= read -r skills_dir; do
    [ -z "$skills_dir" ] && continue
    printf '%s\n' "$skills_dir/spec"
  done < <(find "$stores_root" -type d -path '*/files/skills' 2>/dev/null | sort -u)
}

# Discover sibling peer folders next to skills/spec (name = token; must have SKILL.md).
discover_peers() {
  local skills_parent="$1"
  local dir base
  if [ ! -d "$skills_parent" ]; then
    return 0
  fi
  for dir in "$skills_parent"/spec-*/; do
    [ -d "$dir" ] || continue
    base="$(basename "$dir")"
    case "$base" in
      spec-*) ;;
      *) continue ;;
    esac
    if [ ! -f "${dir}SKILL.md" ]; then
      continue
    fi
    printf '%s\n' "$base"
  done | sort -u
}

progress_clear() {
  if [ "$PROGRESS_ON" -eq 0 ]; then
    return 0
  fi
  if [ "$PROGRESS_WIDTH" -gt 0 ]; then
    printf '\r%*s\r' "$PROGRESS_WIDTH" '' >&2
    PROGRESS_WIDTH=0
  fi
}

# Rewrite the stderr progress line (Preparing... or Working... n/total: name).
progress_message() {
  local msg="$1"
  local pad
  if [ "$PROGRESS_ON" -eq 0 ]; then
    return 0
  fi
  pad=$PROGRESS_WIDTH
  if [ "${#msg}" -gt "$pad" ]; then
    pad=${#msg}
  fi
  printf '\r%-*s' "$pad" "$msg" >&2
  PROGRESS_WIDTH=$pad
}

progress_show() {
  local cur="$1"
  local total="$2"
  local label="$3"
  progress_message "Working... ${cur}/${total}: ${label}"
}

warn_if_wrong_name() {
  local DEST="$1"
  local EXPECTED_NAME="$2"
  if [ ! -f "$DEST/SKILL.md" ]; then
    return 0
  fi
  if ! grep -qE "^name:[[:space:]]*${EXPECTED_NAME}[[:space:]]*$" "$DEST/SKILL.md"; then
    progress_clear
    echo "Warning: $DEST/SKILL.md frontmatter name is not '${EXPECTED_NAME}'." >&2
    echo "Fix it manually; this script does not rewrite skill content." >&2
  fi
}

# Sync one source tree into one destination. expected_name is frontmatter name to warn on.
# Unchanged destinations (matching files, no orphans) stay quiet.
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

  if [ "$ORPHAN_COUNT" -eq 0 ] && source_files_match_dest "$SRC" "$DEST" "$SOURCE_LIST"; then
    SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
    if [ "$DRY_RUN" -eq 0 ]; then
      warn_if_wrong_name "$DEST" "$EXPECTED_NAME"
    fi
    return 0
  fi

  CHANGED_COUNT=$((CHANGED_COUNT + 1))
  progress_clear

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
    warn_if_wrong_name "$DEST" "$EXPECTED_NAME"
  fi
  echo
}

JOB_SRCS=()
JOB_DESTS=()
JOB_NAMES=()
AGENT_STORE_DESTS=()
CLOUD_INCLUDED=0

add_job() {
  JOB_SRCS+=("$1")
  JOB_DESTS+=("$2")
  JOB_NAMES+=("$3")
}

# Immediate feedback: discovery used to re-walk Agent Stores once per peer (~seconds of silence).
progress_message "Preparing..."

add_job "$SOURCE" "$PRIMARY_DEST" "spec"
if [ "$EXPLICIT_DEST" -eq 0 ]; then
  # Cache store umbrella paths once; reuse for peer siblings.
  while IFS= read -r agent_dest; do
    [ -z "$agent_dest" ] && continue
    AGENT_STORE_DESTS+=("$agent_dest")
  done < <(discover_agent_store_dests)
  while IFS= read -r agent_dest; do
    [ -z "$agent_dest" ] && continue
    AGENT_STORE_DESTS+=("$agent_dest")
    CLOUD_INCLUDED=1
  done < <(discover_cloud_spec_dests)

  for agent_dest in "${AGENT_STORE_DESTS[@]+"${AGENT_STORE_DESTS[@]}"}"; do
    [ -z "$agent_dest" ] && continue
    if [ "$agent_dest" = "$PRIMARY_DEST" ]; then
      continue
    fi
    add_job "$SOURCE" "$agent_dest" "spec"
  done

  SKILLS_PARENT="$(cd "$SOURCE/.." && pwd)"
  while IFS= read -r peer; do
    [ -z "$peer" ] && continue
    PEER_SRC="$SKILLS_PARENT/$peer"
    PEER_PRIMARY="$HOME/.cursor/skills/$peer"
    add_job "$PEER_SRC" "$PEER_PRIMARY" "$peer"
    for agent_spec_dest in "${AGENT_STORE_DESTS[@]+"${AGENT_STORE_DESTS[@]}"}"; do
      [ -z "$agent_spec_dest" ] && continue
      # Sibling beside an existing skills/spec in that store.
      agent_peer_dest="$(cd "$(dirname "$agent_spec_dest")" && pwd)/$peer"
      if [ "$agent_peer_dest" = "$PEER_PRIMARY" ]; then
        continue
      fi
      add_job "$PEER_SRC" "$agent_peer_dest" "$peer"
    done
  done < <(discover_peers "$SKILLS_PARENT")
fi

TOTAL=${#JOB_DESTS[@]}
i=0
while [ "$i" -lt "$TOTAL" ]; do
  cur=$((i + 1))
  progress_show "$cur" "$TOTAL" "$(basename "${JOB_DESTS[$i]}")"
  sync_one_dest "${JOB_SRCS[$i]}" "${JOB_DESTS[$i]}" "${JOB_NAMES[$i]}"
  i=$((i + 1))
done
progress_clear

REVISION="unknown"
if git -C "$REPO_ROOT" rev-parse --short HEAD >/dev/null 2>&1; then
  REVISION="$(git -C "$REPO_ROOT" rev-parse --short HEAD)"
fi

if [ "$DRY_RUN" -eq 1 ]; then
  echo "Would update $CHANGED_COUNT destination(s), skipped $SKIPPED_COUNT already up to date."
  echo "Source revision: $REVISION"
else
  echo "Updated $CHANGED_COUNT destination(s), skipped $SKIPPED_COUNT already up to date."
  echo "Copied revision: $REVISION"
  echo "Reload the window or open a new Agent chat, then invoke /spec."
  if [ "$CLOUD_INCLUDED" -eq 1 ]; then
    echo "Cloud skill copies were updated. Start a new Cloud Agent after this app has been open a couple of minutes."
  fi
fi
