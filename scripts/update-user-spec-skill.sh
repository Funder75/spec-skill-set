#!/usr/bin/env bash
# Copy this checkout's skills/spec (and its sibling skills/spec-*/ peers) into
# the user-level skills directory of one or more coding agents ("hosts").
# --host picks known hosts; --skills-dir names any other skills directory.
# With neither, the host is cursor.
# The cursor host also updates Cursor Agent Store trees (manually attached skills
# often load from those, not from ~/.cursor/skills) and Cloud Agent sync trees
# under ~/.grok/agent-host-daemon/cursor_agent_stores/*/files/skills.
# Destinations that already match source stay quiet; only real changes print.
# Retired spec_* shortcut folders (the old underscore names) are removed from
# each skills directory that this run updates.
# A single stderr progress line shows Working... n/total while a TTY is attached.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: update-user-spec-skill.sh [--host NAME]... [--skills-dir DIR]...
                                 [--yes] [--dry-run] [source]
       update-user-spec-skill.sh [--yes] [--dry-run] source destination

  --host NAME  Install for this coding agent. Repeat it, or separate names with
               commas. Default: cursor. Known hosts:
                 cursor       ~/.cursor/skills
                 claude       ~/.claude/skills (or $CLAUDE_CONFIG_DIR/skills)
                 antigravity  ~/.gemini/config/skills
                 agents       ~/.agents/skills (shared by several agents)
  --skills-dir DIR
               Install into any other skills directory, for example
               <project>/.claude/skills or <project>/.agents/skills. Repeatable.
               Without --host, only these directories are updated.
  source       Defaults to <repo>/skills/spec
  destination  Update only this path with the umbrella skill (no peers).
               Cannot be combined with --host or --skills-dir.

  Each skills directory receives spec/ and every sibling skills/spec-*/ peer
  that has a SKILL.md. Leftover spec_* folders from the old shortcut names
  are removed from those same directories.
  The cursor host also updates every
  ~/Library/Application Support/Cursor/AgentStores/*/files/skills/spec
  that already exists (macOS Agent Store copies), and every
  ~/.grok/agent-host-daemon/cursor_agent_stores/*/files/skills/spec
  whose files/skills directory already exists (Cloud Agent sync copies).
  Writing the Cloud Agent folder is what gets uploaded; ~/.cursor/skills is not
  watched again after Sync Skills for Cloud Agents is turned on.
  Already-up-to-date destinations are skipped quietly; the run ends with a
  short updated/skipped summary.
  When stderr is a terminal, shows "Preparing..." then a rewriting
  "Working... n/total: name" line.

  --yes        Delete destination-only files and leftover spec_* folders
               without prompting
  --dry-run    Show what would change; do not copy or delete
EOF
}

YES=0
DRY_RUN=0
SOURCE_ARG=""
DEST_ARG=""
HOSTS=()
SKILLS_DIRS=()
CHANGED_COUNT=0
SKIPPED_COUNT=0
PROGRESS_ON=0
PROGRESS_WIDTH=0
if [ -t 2 ]; then
  PROGRESS_ON=1
fi

need_value() {
  if [ "$2" -lt 2 ] || [ -z "$3" ]; then
    echo "$1 needs a value" >&2
    usage >&2
    exit 2
  fi
}

# Skills directory for a known host; fails on an unknown name.
host_skills_dir() {
  case "$1" in
    cursor) printf '%s\n' "$HOME/.cursor/skills" ;;
    claude) printf '%s\n' "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills" ;;
    antigravity) printf '%s\n' "$HOME/.gemini/config/skills" ;;
    agents) printf '%s\n' "$HOME/.agents/skills" ;;
    *) return 1 ;;
  esac
}

# Accept one name or a comma-separated list; reject unknown names before any copy.
add_hosts() {
  local rest="$1," name
  while [ -n "$rest" ]; do
    name="${rest%%,*}"
    rest="${rest#*,}"
    if ! host_skills_dir "$name" >/dev/null; then
      echo "Unknown host: '$name' (known: cursor, claude, antigravity, agents)" >&2
      echo "For any other agent, pass its skills directory with --skills-dir." >&2
      exit 2
    fi
    HOSTS+=("$name")
  done
}

while [ $# -gt 0 ]; do
  case "$1" in
    --host)
      need_value "$1" "$#" "${2:-}"
      add_hosts "$2"
      shift 2
      ;;
    --host=*)
      need_value "--host" 2 "${1#*=}"
      add_hosts "${1#*=}"
      shift
      ;;
    --skills-dir)
      need_value "$1" "$#" "${2:-}"
      SKILLS_DIRS+=("$2")
      shift 2
      ;;
    --skills-dir=*)
      need_value "--skills-dir" 2 "${1#*=}"
      SKILLS_DIRS+=("${1#*=}")
      shift
      ;;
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
if [ -n "$DEST_ARG" ] && [ $((${#HOSTS[@]} + ${#SKILLS_DIRS[@]})) -gt 0 ]; then
  echo "A destination cannot be combined with --host or --skills-dir." >&2
  exit 2
fi
if [ -z "$DEST_ARG" ] && [ $((${#HOSTS[@]} + ${#SKILLS_DIRS[@]})) -eq 0 ]; then
  HOSTS=(cursor)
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

# Retired underscore shortcut folders left in a skills directory after the
# rename to spec-*. Folder name is enough: these are no longer shipped.
discover_retired_peers() {
  local skills_dir="$1"
  local dir base
  if [ ! -d "$skills_dir" ]; then
    return 0
  fi
  for dir in "$skills_dir"/spec_*/; do
    [ -d "$dir" ] || continue
    base="$(basename "$dir")"
    case "$base" in
      spec_*) ;;
      *) continue ;;
    esac
    printf '%s\n' "$dir"
  done | sort -u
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
# Skills directories to fill; each receives spec/ plus the peers.
TARGET_DIRS=()
RETIRED_DIRS=()
CLOUD_INCLUDED=0

add_job() {
  JOB_SRCS+=("$1")
  JOB_DESTS+=("$2")
  JOB_NAMES+=("$3")
}

# Add a skills directory once, however many options named it.
add_target_dir() {
  local dir="$1" seen
  while [ "${#dir}" -gt 1 ] && [ "${dir%/}" != "$dir" ]; do
    dir="${dir%/}"
  done
  for seen in "${TARGET_DIRS[@]+"${TARGET_DIRS[@]}"}"; do
    if [ "$seen" = "$dir" ]; then
      return 0
    fi
  done
  TARGET_DIRS+=("$dir")
}

# Immediate feedback: discovery used to re-walk Agent Stores once per peer (~seconds of silence).
progress_message "Preparing..."

if [ -n "$DEST_ARG" ]; then
  add_job "$SOURCE" "$DEST_ARG" "spec"
else
  for host in "${HOSTS[@]+"${HOSTS[@]}"}"; do
    add_target_dir "$(host_skills_dir "$host")"
    if [ "$host" = "cursor" ]; then
      while IFS= read -r agent_dest; do
        [ -z "$agent_dest" ] && continue
        add_target_dir "$(dirname "$agent_dest")"
      done < <(discover_agent_store_dests)
      while IFS= read -r agent_dest; do
        [ -z "$agent_dest" ] && continue
        add_target_dir "$(dirname "$agent_dest")"
        CLOUD_INCLUDED=1
      done < <(discover_cloud_spec_dests)
    fi
  done
  for dir in "${SKILLS_DIRS[@]+"${SKILLS_DIRS[@]}"}"; do
    add_target_dir "$dir"
  done

  SKILLS_PARENT="$(cd "$SOURCE/.." && pwd)"
  PEERS=()
  while IFS= read -r peer; do
    [ -z "$peer" ] && continue
    PEERS+=("$peer")
  done < <(discover_peers "$SKILLS_PARENT")

  for dir in "${TARGET_DIRS[@]}"; do
    add_job "$SOURCE" "$dir/spec" "spec"
  done
  for peer in "${PEERS[@]+"${PEERS[@]}"}"; do
    for dir in "${TARGET_DIRS[@]}"; do
      add_job "$SKILLS_PARENT/$peer" "$dir/$peer" "$peer"
    done
  done
  for dir in "${TARGET_DIRS[@]}"; do
    while IFS= read -r retired; do
      [ -z "$retired" ] && continue
      RETIRED_DIRS+=("$retired")
    done < <(discover_retired_peers "$dir")
  done
fi

TOTAL=${#JOB_DESTS[@]}
i=0
while [ "$i" -lt "$TOTAL" ]; do
  cur=$((i + 1))
  progress_show "$cur" "$TOTAL" "$(basename "${JOB_DESTS[$i]}")"
  sync_one_dest "${JOB_SRCS[$i]}" "${JOB_DESTS[$i]}" "${JOB_NAMES[$i]}"
  i=$((i + 1))
done

if [ "${#RETIRED_DIRS[@]}" -gt 0 ]; then
  RETIRED_COUNT=${#RETIRED_DIRS[@]}
  CHANGED_COUNT=$((CHANGED_COUNT + RETIRED_COUNT))
  progress_clear
  echo "Retired spec_* shortcut folders (old underscore names):"
  for retired in "${RETIRED_DIRS[@]}"; do
    echo "  $retired"
  done
  DELETE_RETIRED=0
  if [ "$DRY_RUN" -eq 1 ] && [ "$YES" -eq 1 ]; then
    DELETE_RETIRED=1
  elif [ "$DRY_RUN" -eq 1 ]; then
    echo "(dry-run) would ask before deleting these"
  elif [ "$YES" -eq 1 ]; then
    DELETE_RETIRED=1
    echo "Deleting them (--yes)."
  else
    printf "Delete these %s retired folder(s)? [y/N] " "$RETIRED_COUNT"
    read -r answer
    case "$answer" in
      y|Y|yes|YES) DELETE_RETIRED=1 ;;
      *) echo "Leaving retired spec_* folders in place." ;;
    esac
  fi
  if [ "$DRY_RUN" -eq 1 ]; then
    if [ "$DELETE_RETIRED" -eq 1 ]; then
      echo "(dry-run) would delete $RETIRED_COUNT retired folder(s)"
    fi
  elif [ "$DELETE_RETIRED" -eq 1 ]; then
    for retired in "${RETIRED_DIRS[@]}"; do
      rm -rf "$retired"
    done
  fi
  echo
fi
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
  echo "Open a new agent session (in Cursor, reload the window first), then invoke /spec."
  if [ "$CLOUD_INCLUDED" -eq 1 ]; then
    echo "Cloud skill copies were updated. Start a new Cloud Agent after this app has been open a couple of minutes."
  fi
fi
