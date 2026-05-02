#!/usr/bin/env bash
set -euo pipefail

if [ "${1:-}" = "" ]; then
  echo "Usage: $0 /path/to/opencode-workspace" >&2
  exit 2
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORKSPACE="$1"
DEST="$WORKSPACE/.opencode/skills/visualization-stack"

mkdir -p "$WORKSPACE/.opencode/skills"

if [ -e "$DEST" ]; then
  BACKUP="$DEST.backup.$(date +%Y%m%d-%H%M%S)"
  mv "$DEST" "$BACKUP"
  echo "Backed up existing OpenCode skill to $BACKUP"
fi

cp -R "$ROOT/opencode/skills/visualization-stack" "$DEST"
echo "Installed OpenCode skill to $DEST"

