<#
.SYNOPSIS
  Runs Unity EditMode / PlayMode tests in batchmode.

.EXAMPLE
  pwsh -File Tools/ci/run-tests.ps1 -Platform editmode
  pwsh -File Tools/ci/run-tests.ps1 -Platform playmode

.NOTES
  - Tries to auto-detect Unity.exe from Unity Hub installs.
  - Override via -UnityPath or UNITY_PATH env var.
#>

param(
  [ValidateSet("editmode","playmode")]
  [string]$Platform = "editmode",

  [string]$ProjectPath = ".",

  [string]$UnityPath = $Env:UNITY_PATH
)

$ErrorActionPreference = "Stop"

function Find-UnityExe {
  $candidates = @()
  $hubRoots = @(
    "$Env:ProgramFiles\Unity\Hub\Editor",
    "${Env:ProgramFiles(x86)}\Unity\Hub\Editor"
  ) | Where-Object { $_ -and (Test-Path $_) }

  foreach ($root in $hubRoots) {
    $candidates += Get-ChildItem -Path $root -Recurse -Filter "Unity.exe" -ErrorAction SilentlyContinue |
      Where-Object { $_.FullName -match "\\Editor\\Unity\.exe$" } |
      Select-Object -ExpandProperty FullName
  }

  return $candidates | Select-Object -Unique | Select-Object -First 1
}

if (-not $UnityPath) {
  $UnityPath = Find-UnityExe
}

if (-not $UnityPath -or -not (Test-Path $UnityPath)) {
  throw "Unity.exe not found. Set UNITY_PATH env var or pass -UnityPath."
}

Write-Host "Unity:" $UnityPath
Write-Host "Project:" (Resolve-Path $ProjectPath)
Write-Host "Platform:" $Platform

& $UnityPath `
  -batchmode -quit `
  -projectPath $ProjectPath `
  -runTests -testPlatform $Platform `
  -logFile -

$exit = $LASTEXITCODE
if ($exit -ne 0) { throw "Unity tests failed with exit code $exit" }
