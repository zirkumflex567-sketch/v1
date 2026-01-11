#!/usr/bin/env bash
set -euo pipefail

# Configures UnityYAMLMerge ("Smart Merge") for this git repository.
# Run from repo root:
#   bash Tools/git/setup-unityyamlmerge.sh

find_unity_yamlmerge() {
  # macOS typical
  if [[ -x "/Applications/Unity/Unity.app/Contents/Tools/UnityYAMLMerge" ]]; then
    echo "/Applications/Unity/Unity.app/Contents/Tools/UnityYAMLMerge"
    return
  fi

  # Unity Hub typical (macOS)
  if [[ -d "/Applications/Unity/Hub/Editor" ]]; then
    local p
    p="$(find /Applications/Unity/Hub/Editor -type f -name UnityYAMLMerge 2>/dev/null | head -n 1 || true)"
    if [[ -n "$p" ]]; then
      echo "$p"
      return
    fi
  fi

  # Linux common (Unity Hub varies by distro)
  if [[ -d "$HOME/Unity/Hub/Editor" ]]; then
    local p
    p="$(find "$HOME/Unity/Hub/Editor" -type f -name UnityYAMLMerge 2>/dev/null | head -n 1 || true)"
    if [[ -n "$p" ]]; then
      echo "$p"
      return
    fi
  fi

  return 1
}

UYM="$(find_unity_yamlmerge || true)"
if [[ -z "${UYM:-}" ]]; then
  echo "ERROR: UnityYAMLMerge not found. Install Unity (Unity Hub) or set it manually in git config." >&2
  exit 1
fi

echo "Using UnityYAMLMerge: $UYM"

# Merge driver (used by .gitattributes merge=unityyamlmerge)
# Git placeholders: %O (base), %A (ours/output), %B (theirs)
DRIVER="\"$UYM\" merge -p -h %O %B %A %A"

git config --local merge.unityyamlmerge.name "UnityYAMLMerge (Smart Merge)"
git config --local merge.unityyamlmerge.driver "$DRIVER"

# Mergetool (used by `git mergetool`)
TOOLCMD="\"$UYM\" merge -p -h \"\$BASE\" \"\$REMOTE\" \"\$LOCAL\" \"\$MERGED\""
git config --local merge.tool unityyamlmerge
git config --local mergetool.unityyamlmerge.trustExitCode false
git config --local mergetool.unityyamlmerge.cmd "$TOOLCMD"

echo "Done. Test with: git mergetool"
