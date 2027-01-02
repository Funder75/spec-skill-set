#!/usr/bin/env bash
# Build a .skill file for upload to your claude.ai account (Cowork + Claude Code cloud).
# Cloud sessions do not read ~/.claude/skills on your machine; they load account skills
# from https://claude.ai/customize/skills at session start.
#
# claude.ai and the Skills API allow only standard frontmatter keys. This script strips
# disable-model-invocation (Claude Code local) before zipping.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/skills/spec"
OUT_DIR="${1:-$ROOT/dist-claude-upload}"
OUT_FILE="$OUT_DIR/spec.skill"

if [ ! -f "$SRC/SKILL.md" ]; then
  echo "Missing $SRC/SKILL.md" >&2
  exit 1
fi

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

rsync -a --exclude '.DS_Store' "$SRC"/ "$STAGE/spec/"

python3 - "$STAGE/spec/SKILL.md" <<'PY'
import re
import sys
from pathlib import Path

path = Path(sys.argv[1])
text = path.read_text()
text = re.sub(r'^disable-model-invocation:.*\n', '', text, flags=re.M)
path.write_text(text)
PY

mkdir -p "$OUT_DIR"
rm -f "$OUT_FILE"
(
  cd "$STAGE/spec"
  zip -qr "$OUT_FILE" . -x '*.DS_Store'
)

REV="$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo unknown)"
echo "Wrote $OUT_FILE (from $REV)"
echo "Upload at https://claude.ai/customize/skills — replace your existing spec skill, keep it enabled."
echo "Start a new Claude Code cloud session afterward. Shortcut peers (spec-create, …) are local-only; use /spec in cloud."