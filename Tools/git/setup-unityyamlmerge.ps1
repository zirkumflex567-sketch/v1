<#
.SYNOPSIS
  Configures UnityYAMLMerge ("Smart Merge") for this git repository.

.DESCRIPTION
  - Sets a git *merge driver* named 'unityyamlmerge' (used via .gitattributes merge=unityyamlmerge)
  - Sets a git *mergetool* named 'unityyamlmerge' (used via `git mergetool`)
  - Attempts to auto-detect UnityYAMLMerge.exe from common Unity Hub install locations.

.NOTES
  Run from repo root:
    pwsh -File Tools/git/setup-unityyamlmerge.ps1
#>

$ErrorActionPreference = "Stop"

function Find-UnityYAMLMerge {
  $candidates = @()

  # Unity Hub default (Windows)
  $hubRoots = @(
    "$Env:ProgramFiles\Unity\Hub\Editor",
    "${Env:ProgramFiles(x86)}\Unity\Hub\Editor"
  ) | Where-Object { $_ -and (Test-Path $_) }

  foreach ($root in $hubRoots) {
    $candidates += Get-ChildItem -Path $root -Recurse -Filter "UnityYAMLMerge.exe" -ErrorAction SilentlyContinue |
      Select-Object -ExpandProperty FullName
  }

  # Legacy install locations
  $legacy = @(
    "$Env:ProgramFiles\Unity\Editor\Data\Tools\UnityYAMLMerge.exe",
    "${Env:ProgramFiles(x86)}\Unity\Editor\Data\Tools\UnityYAMLMerge.exe"
  )
  foreach ($p in $legacy) { if (Test-Path $p) { $candidates += $p } }

  return $candidates | Select-Object -Unique | Select-Object -First 1
}

$uym = Find-UnityYAMLMerge
if (-not $uym) {
  Write-Error "UnityYAMLMerge.exe not found. Install Unity via Unity Hub or set it manually in git config."
}

Write-Host "Using UnityYAMLMerge:" $uym

# Merge driver (used by .gitattributes merge=unityyamlmerge)
# Git placeholders: %O (base), %A (ours/output), %B (theirs), %L (marker size), %P (path)
$driver = "`"$uym`" merge -p -h %O %B %A %A"

git config --local merge.unityyamlmerge.name "UnityYAMLMerge (Smart Merge)"
git config --local merge.unityyamlmerge.driver $driver

# Mergetool (used by `git mergetool`)
# Uses git's variables: $BASE $REMOTE $LOCAL $MERGED
$toolCmd = "`"$uym`" merge -p -h `"$BASE`" `"$REMOTE`" `"$LOCAL`" `"$MERGED`""
git config --local merge.tool unityyamlmerge
git config --local mergetool.unityyamlmerge.trustExitCode false
git config --local mergetool.unityyamlmerge.cmd $toolCmd

Write-Host "Done. UnityYAMLMerge configured for this repo."
Write-Host "Test it by creating a merge conflict in a .unity/.prefab file and running: git mergetool"
