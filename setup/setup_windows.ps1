# Setup script for Unity game dev (Windows)
# Usage: powershell -ExecutionPolicy Bypass -File .\setup\setup_windows.ps1

param(
  [switch]$SkipWinget,
  [switch]$SkipDotnet,
  [switch]$SkipUnity,
  [switch]$SkipOpenUPM,
  [switch]$SkipDownloads,
  [switch]$SkipCodexConfig,
  [switch]$DownloadQuaternius,
  [string]$DownloadDir = (Join-Path $PSScriptRoot "downloads"),
  [string]$UnityProjectPath
)

function Test-Command {
  param([string]$Name)
  return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

function Ensure-Directory {
  param([string]$Path)
  if (-not (Test-Path $Path)) {
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
  }
}

function Get-GitHubLatestAssetUrl {
  param(
    [string]$Repo,
    [string]$AssetRegex
  )
  $apiUrl = "https://api.github.com/repos/$Repo/releases/latest"
  try {
    $rel = Invoke-RestMethod -Uri $apiUrl -Headers @{ "User-Agent" = "unity-dev-setup" }
    $asset = $rel.assets | Where-Object { $_.name -match $AssetRegex } | Select-Object -First 1
    if ($null -ne $asset) {
      return $asset.browser_download_url
    }
  } catch {
    Write-Host "Failed to query $apiUrl" -ForegroundColor Yellow
  }
  return $null
}

function Download-File {
  param(
    [string]$Url,
    [string]$OutFile
  )
  if (-not $Url) { return }
  if (Test-Path $OutFile) {
    Write-Host "Already exists: $OutFile" -ForegroundColor DarkGray
    return
  }
  Write-Host "Downloading $Url" -ForegroundColor Gray
  if ($PSVersionTable.PSVersion.Major -lt 6) {
    Invoke-WebRequest -Uri $Url -OutFile $OutFile -Headers @{ "User-Agent" = "unity-dev-setup" } -UseBasicParsing
  } else {
    Invoke-WebRequest -Uri $Url -OutFile $OutFile -Headers @{ "User-Agent" = "unity-dev-setup" }
  }
}

function Get-PythonCommand {
  if (Test-Command "python") { return "python" }
  if (Test-Command "python3") { return "python3" }
  return $null
}

Write-Host "== Unity dev setup ==" -ForegroundColor Cyan

if (-not $SkipWinget) {
  if (-not (Test-Command "winget")) {
    Write-Host "winget not found. Install App Installer from Microsoft Store." -ForegroundColor Yellow
  } else {
    $packages = @(
      "Git.Git",
      "GitHub.GitLFS",
      "Unity.UnityHub",
      "BlenderFoundation.Blender",
      "Anysphere.Cursor",
      "Microsoft.VisualStudioCode",
      "OpenJS.NodeJS.LTS",
      "Python.Python.3.11",
      "7zip.7zip",
      "Astral.UV"
    )

    foreach ($pkg in $packages) {
      Write-Host "Installing $pkg ..." -ForegroundColor Gray
      winget install --id $pkg --accept-source-agreements --accept-package-agreements
    }
  }
}

if (-not $SkipDotnet) {
  if (-not (Test-Command "winget")) {
    Write-Host "winget not found; skip .NET installs." -ForegroundColor Yellow
  } else {
    $dotnetPkgs = @(
      "Microsoft.DotNet.SDK.8",
      "Microsoft.DotNet.SDK.7",
      "Microsoft.DotNet.SDK.6",
      "Microsoft.DotNet.Runtime.8",
      "Microsoft.DotNet.Runtime.7",
      "Microsoft.DotNet.Runtime.6",
      "Microsoft.DotNet.DesktopRuntime.8",
      "Microsoft.DotNet.DesktopRuntime.7",
      "Microsoft.DotNet.DesktopRuntime.6"
    )

    foreach ($pkg in $dotnetPkgs) {
      Write-Host "Installing $pkg ..." -ForegroundColor Gray
      winget install --id $pkg --accept-source-agreements --accept-package-agreements
    }
  }
}

if (-not $SkipUnity) {
  Write-Host "Unity Editor install: open Unity Hub and install Unity 6 LTS + URP template." -ForegroundColor Yellow
  Write-Host "Recommended modules: Windows Build Support (IL2CPP), Android Build Support (optional)." -ForegroundColor Yellow
}

if (-not $SkipOpenUPM) {
  if (Test-Command "npm") {
    Write-Host "Installing openupm-cli ..." -ForegroundColor Gray
    npm install -g openupm-cli
  } else {
    Write-Host "npm not found; skip openupm-cli install." -ForegroundColor Yellow
  }
}

if (-not $SkipCodexConfig) {
  $codexHome = if ($env:CODEX_HOME -and $env:CODEX_HOME.Trim() -ne "") { $env:CODEX_HOME } else { Join-Path $env:USERPROFILE ".codex" }
  Ensure-Directory $codexHome
  $authSrc = Join-Path $PSScriptRoot "auth.json"
  $cfgSrc = Join-Path $PSScriptRoot "config.toml"
  if (Test-Path $authSrc) {
    Copy-Item $authSrc (Join-Path $codexHome "auth.json") -Force
  }
  if (Test-Path $cfgSrc) {
    Copy-Item $cfgSrc (Join-Path $codexHome "config.toml") -Force
  }
  Write-Host "Codex config copied to $codexHome" -ForegroundColor Gray
}

if (-not $SkipDownloads) {
  Ensure-Directory $DownloadDir
  $kenneyDir = Join-Path $DownloadDir "kenney"
  $unityDir = Join-Path $DownloadDir "unitypackages"
  Ensure-Directory $kenneyDir
  Ensure-Directory $unityDir

  $simpleDownloads = @(
    @{ Name = "Kenney UI Pack"; Url = "https://kenney.nl/media/pages/assets/ui-pack/af874291da-1718203990/kenney_ui-pack.zip"; File = "kenney_ui-pack.zip"; Dir = $kenneyDir },
    @{ Name = "Kenney Game Icons"; Url = "https://kenney.nl/media/pages/assets/game-icons/94af1f5c0b-1677661579/kenney_game-icons.zip"; File = "kenney_game-icons.zip"; Dir = $kenneyDir },
    @{ Name = "Kenney Nature Kit"; Url = "https://kenney.nl/media/pages/assets/nature-kit/8334871c74-1677698939/kenney_nature-kit.zip"; File = "kenney_nature-kit.zip"; Dir = $kenneyDir }
  )

  foreach ($d in $simpleDownloads) {
    Download-File -Url $d.Url -OutFile (Join-Path $d.Dir $d.File)
  }

  $ghAssets = @(
    @{ Repo = "IvanMurzak/Unity-MCP"; Pattern = "AI-Game-Dev-Installer\\.unitypackage"; File = "Unity-MCP-Installer.unitypackage" },
    @{ Repo = "IvanMurzak/Unity-AI-Animation"; Pattern = "AI-Animation-Installer\\.unitypackage"; File = "Unity-AI-Animation-Installer.unitypackage" },
    @{ Repo = "IvanMurzak/Unity-AI-ProBuilder"; Pattern = "AI-ProBuilder-Installer\\.unitypackage"; File = "Unity-AI-ProBuilder-Installer.unitypackage" }
  )

  foreach ($a in $ghAssets) {
    $url = Get-GitHubLatestAssetUrl -Repo $a.Repo -AssetRegex $a.Pattern
    if ($url) {
      Download-File -Url $url -OutFile (Join-Path $unityDir $a.File)
    } else {
      Write-Host "Could not resolve latest release for $($a.Repo)" -ForegroundColor Yellow
    }
  }

  if ($DownloadQuaternius) {
    $python = Get-PythonCommand
    if (-not $python) {
      Write-Host "python not found; skip Quaternius Google Drive downloads." -ForegroundColor Yellow
    } else {
      & $python -m pip install --user gdown
      $qDir = Join-Path $DownloadDir "quaternius"
      Ensure-Directory $qDir
      $qFolders = @(
        @{ Name = "Ultimate Animated Animals"; Url = "https://drive.google.com/drive/folders/1uJ3N5HfB7jKTseJUNQr3N4YaN0UuEtHk" },
        @{ Name = "Ultimate Space Kit"; Url = "https://drive.google.com/drive/folders/17F8HlI2zPTlo32aieW5YPPwOk78xo-2m" },
        @{ Name = "Zombie Apocalypse Kit"; Url = "https://drive.google.com/drive/folders/1mWP6sCHun7OUMHQeDNZLrXTteXlzWg_t" }
      )
      foreach ($q in $qFolders) {
        Write-Host "Downloading Quaternius folder: $($q.Name)" -ForegroundColor Gray
        & $python -m gdown --folder $q.Url -O $qDir
      }
    }
  } else {
    Write-Host "Quaternius downloads are optional. Use -DownloadQuaternius to try Google Drive download." -ForegroundColor DarkGray
  }
}

if ($UnityProjectPath) {
  if (-not (Test-Path $UnityProjectPath)) {
    Write-Host "UnityProjectPath not found: $UnityProjectPath" -ForegroundColor Yellow
  } elseif (-not (Test-Command "openupm")) {
    Write-Host "openupm not installed; skip Unity package installs." -ForegroundColor Yellow
  } else {
    $openupmPackages = @(
      "com.ivanmurzak.unity.mcp",
      "com.ivanmurzak.unity.mcp.animation",
      "com.ivanmurzak.unity.mcp.probuilder",
      "com.dbrizov.naughtyattributes",
      "jp.hadashikick.vcontainer"
    )
    Push-Location $UnityProjectPath
    foreach ($p in $openupmPackages) {
      Write-Host "openupm add $p" -ForegroundColor Gray
      openupm add $p
    }
    Pop-Location
  }
}

Write-Host "Done. See setup\\links_downloads.md for manual links and notes." -ForegroundColor Green
