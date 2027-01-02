#!/usr/bin/env bash
# Build a plugin zip for upload to your claude.ai account (Cowork + Claude Code cloud).
# Cloud sessions do not read ~/.claude/skills on your machine; they load the account
# plugin from https://claude.ai/plugins at session start.
#
# claude.ai and the Skills API allow only standard frontmatter keys. This script strips
# disable-model-invocation (Claude Code local) before zipping.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/skills/spec"
MANIFEST="$ROOT/.claude-plugin/plugin.json"
OUT_DIR="${1:-$ROOT/dist-claude-upload}"
OUT_FILE="$OUT_DIR/spec-plugin.zip"

if [ ! -f "$SRC/SKILL.md" ]; then
  echo "Missing $ROOT/skills/spec/SKILL.md" >&2
  exit 1
fi

if [ ! -f "$MANIFEST" ]; then
  echo "Missing $ROOT/.claude-plugin/plugin.json" >&2
  exit 1
fi

STAGE="$(mktemp -d)"
cleanup() {
  rm -rf "$STAGE"
}
trap cleanup EXIT

mkdir -p "$STAGE/.claude-plugin" "$STAGE/skills"
cp "$MANIFEST" "$STAGE/.claude-plugin/plugin.json"
rsync -a --exclude '.DS_Store' "$SRC"/ "$STAGE/skills/spec/"

for peer in "$ROOT"/skills/spec-*; do
  [ -d "$peer" ] || continue
  [ -f "$peer/SKILL.md" ] || continue
  name="$(basename "$peer")"
  rsync -a --exclude '.DS_Store' "$peer"/ "$STAGE/skills/$name/"
done

python3 - "$STAGE" <<'PY'
import re
import sys
from pathlib import Path

stage = Path(sys.argv[1])
for path in stage.rglob("SKILL.md"):
    text = path.read_text()
    text = re.sub(r'^disable-model-invocation:.*\n', '', text, flags=re.M)
    path.write_text(text)
    if "disable-model-invocation" in path.read_text():
        rel = path.relative_to(stage).as_posix()
        print(f"Packed SKILL.md still has disable-model-invocation: {rel}", file=sys.stderr)
        sys.exit(1)
PY

mkdir -p "$OUT_DIR"
rm -f "$OUT_DIR/spec.skill" "$OUT_FILE"
(
  cd "$STAGE"
  zip -qr "$OUT_FILE" . -x '*.DS_Store'
)

fail_zip() {
  echo "$1" >&2
  rm -f "$OUT_FILE"
  exit 1
}

for required in \
  .claude-plugin/plugin.json \
  skills/spec/SKILL.md \
  skills/spec/SCHEMA_VERSION \
  skills/spec/scripts/validate \
  skills/spec-create/SKILL.md
do
  if ! unzip -Z1 "$OUT_FILE" | grep -Fx -- "$required" >/dev/null; then
    fail_zip "Zip is missing $required"
  fi
done

REV="$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo unknown)"
echo "Wrote $OUT_FILE (from $REV)"
echo "Upload $OUT_FILE at https://claude.ai/plugins with Add, then Upload plugin."
echo "If Spec is still a skill, delete it first. Then upload the zip as a plugin, leave Spec enabled, and start a new cloud session. The short commands are in that zip."
