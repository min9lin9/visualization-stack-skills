#!/usr/bin/env bash
set -euo pipefail

fail=0

check_cmd() {
  local name="$1"
  if command -v "$name" >/dev/null 2>&1; then
    echo "PASS: $name found at $(command -v "$name")"
  else
    echo "FAIL: $name not found" >&2
    fail=1
  fi
}

check_cmd node
check_cmd npm
check_cmd slides-grab
check_cmd bananatape

if command -v node >/dev/null 2>&1; then
  echo "INFO: node $(node --version)"
fi

if command -v slides-grab >/dev/null 2>&1; then
  slides-grab --version >/dev/null
  slides-grab list-styles >/dev/null
  echo "PASS: slides-grab smoke"
fi

if command -v bananatape >/dev/null 2>&1; then
  bananatape --help >/dev/null
  echo "PASS: bananatape smoke"
fi

if npx --yes playwright --version >/dev/null 2>&1; then
  echo "PASS: playwright available"
else
  echo "WARN: playwright not available through npx; run: npx playwright install chromium" >&2
fi

if [ -f "$HOME/.codex/auth.json" ]; then
  echo "PASS: Codex auth file exists"
else
  echo "WARN: Codex auth file missing at $HOME/.codex/auth.json" >&2
fi

exit "$fail"

