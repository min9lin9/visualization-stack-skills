#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
DEST="$CODEX_HOME/skills/visualization-stack"

mkdir -p "$CODEX_HOME/skills"

if [ -e "$DEST" ]; then
  BACKUP="$DEST.backup.$(date +%Y%m%d-%H%M%S)"
  mv "$DEST" "$BACKUP"
  echo "Backed up existing skill to $BACKUP"
fi

cp -R "$ROOT/skills/visualization-stack" "$DEST"
echo "Installed Codex skill to $DEST"

