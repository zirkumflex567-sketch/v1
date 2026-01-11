#!/usr/bin/env bash
set -euo pipefail

# Runs Unity tests in batchmode.
# Usage:
#   bash Tools/ci/run-tests.sh editmode
#   bash Tools/ci/run-tests.sh playmode
#
# Set UNITY_PATH to override the Unity executable.

PLATFORM="${1:-editmode}"
PROJECT_PATH="${PROJECT_PATH:-.}"

if [[ "$PLATFORM" != "editmode" && "$PLATFORM" != "playmode" ]]; then
  echo "Usage: $0 [editmode|playmode]" >&2
  exit 2
fi

find_unity() {
  # macOS
  if [[ -x "/Applications/Unity/Hub/Editor" ]]; then
    local p
    p="$(find /Applications/Unity/Hub/Editor -type f -name Unity -path "*/Unity.app/Contents/MacOS/Unity" 2>/dev/null | head -n 1 || true)"
    if [[ -n "$p" ]]; then echo "$p"; return; fi
  fi

  # Linux (best effort; user should set UNITY_PATH)
  if [[ -d "$HOME/Unity/Hub/Editor" ]]; then
    local p
    p="$(find "$HOME/Unity/Hub/Editor" -type f -name Unity -path "*/Editor/Unity" 2>/dev/null | head -n 1 || true)"
    if [[ -n "$p" ]]; then echo "$p"; return; fi
  fi

  return 1
}

UNITY="${UNITY_PATH:-}"
if [[ -z "${UNITY:-}" ]]; then
  UNITY="$(find_unity || true)"
fi
if [[ -z "${UNITY:-}" ]]; then
  echo "ERROR: Unity executable not found. Set UNITY_PATH." >&2
  exit 1
fi

echo "Unity: $UNITY"
echo "Project: $PROJECT_PATH"
echo "Platform: $PLATFORM"

"$UNITY" -batchmode -quit \
  -projectPath "$PROJECT_PATH" \
  -runTests -testPlatform "$PLATFORM" \
  -logFile -

