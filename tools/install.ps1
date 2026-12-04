#Requires -Version 5.1
param(
    [string]$GameDir = "D:\SteamLibrary\steamapps\common\Sunrider 4 The Captain's Return",
    [switch]$RestoreBackup
)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$Cli = Join-Path $PSScriptRoot "UTMT_CLI\UndertaleModCli.exe"
$ApplyScript = Join-Path $PSScriptRoot "ApplySR4BattleDesigner.csx"
$DataWin = Join-Path $GameDir "data.win"
$Backup = Join-Path $GameDir "backup.win"

if (-not (Test-Path -LiteralPath $Cli)) {
    throw "UndertaleModCli missing: $Cli`nDownload UndertaleModTool CLI separately and place it there. See tools/README.md (binaries are not in this repo)."
}
if (-not (Test-Path -LiteralPath $DataWin)) { throw "data.win missing: $DataWin" }

if ($RestoreBackup) {
    if (-not (Test-Path -LiteralPath $Backup)) { throw "backup.win missing" }
    Copy-Item -LiteralPath $Backup -Destination $DataWin -Force
    Write-Host "Restored data.win from backup.win"
}

if (-not (Test-Path -LiteralPath $Backup)) {
    Write-Host "Creating backup.win (one-time pristine copy)..."
    Copy-Item -LiteralPath $DataWin -Destination $Backup
}

# Always rebuild from backup so re-runs stay clean
Write-Host "Copying backup.win -> data.win before patch..."
Copy-Item -LiteralPath $Backup -Destination $DataWin -Force

$env:SR4_BD_ROOT = $ProjectRoot
Write-Host "Applying SR4 Battle Designer via UTMT CLI..."
& $Cli load $DataWin -s $ApplyScript -o $DataWin -f -v
if ($LASTEXITCODE -ne 0) { throw "UndertaleModCli failed with exit $LASTEXITCODE" }

# Content mods live in GameMaker working_directory (AppData)
$appDataCandidates = @(
    (Join-Path $env:LOCALAPPDATA "Sunrider_4_The_Captains_Return"),
    (Join-Path $env:LOCALAPPDATA "Sunrider_4_The_Captain_s_Return")
)
$appData = $appDataCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $appData) {
    $appData = $appDataCandidates[0]
    New-Item -ItemType Directory -Force -Path $appData | Out-Null
    Write-Host "Created AppData folder (run the game once if path differs): $appData"
}

$destMods = Join-Path $appData "Mods"
New-Item -ItemType Directory -Force -Path $destMods | Out-Null

# Designer sample battles (flat)
$srcBattles = Join-Path $ProjectRoot "Mods\battles"
if (Test-Path -LiteralPath $srcBattles) {
    $destBattles = Join-Path $destMods "battles"
    New-Item -ItemType Directory -Force -Path $destBattles | Out-Null
    Get-ChildItem -LiteralPath $srcBattles -File | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $destBattles $_.Name) -Force
    }
    Write-Host "Copied designer battles to $destBattles"
}

# Per-mod packs (_Template, ExamplePirate, author mods) — copy each folder that contains mod.info
$srcModsRoot = Join-Path $ProjectRoot "Mods"
Get-ChildItem -LiteralPath $srcModsRoot -Directory | ForEach-Object {
    $info = Join-Path $_.FullName "mod.info"
    if (Test-Path -LiteralPath $info) {
        $dest = Join-Path $destMods $_.Name
        New-Item -ItemType Directory -Force -Path $dest | Out-Null
        robocopy $_.FullName $dest /E /NFL /NDL /NJH /NJS /nc /ns /np | Out-Null
        Write-Host "Copied mod $($_.Name) to $dest"
    }
}

# Active-mod pointer for F11 / MOD DEMO
$srcPlayCfg = Join-Path $srcModsRoot "play.cfg"
if (Test-Path -LiteralPath $srcPlayCfg) {
    Copy-Item -LiteralPath $srcPlayCfg -Destination (Join-Path $destMods "play.cfg") -Force
    Write-Host "Copied play.cfg to $destMods"
}

# Docs (MODDING.md + docs/* reference)
$srcDocRoot = Join-Path $srcModsRoot "docs"
if (Test-Path -LiteralPath (Join-Path $srcModsRoot "MODDING.md")) {
    Copy-Item -LiteralPath (Join-Path $srcModsRoot "MODDING.md") -Destination (Join-Path $destMods "MODDING.md") -Force
}
if (Test-Path -LiteralPath $srcDocRoot) {
    $destDocRoot = Join-Path $destMods "docs"
    New-Item -ItemType Directory -Force -Path $destDocRoot | Out-Null
    robocopy $srcDocRoot $destDocRoot /E /NFL /NDL /NJH /NJS /nc /ns /np /XF _*_raw.txt _*_raw.md | Out-Null
    Write-Host "Copied modder docs to $destDocRoot"
}

# Mirror under game install for convenience
$installMods = Join-Path $GameDir "Mods"
New-Item -ItemType Directory -Force -Path $installMods | Out-Null
if (Test-Path -LiteralPath $srcBattles) {
    $ib = Join-Path $installMods "battles"
    New-Item -ItemType Directory -Force -Path $ib | Out-Null
    Get-ChildItem -LiteralPath $srcBattles -File | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $ib $_.Name) -Force
    }
}
Get-ChildItem -LiteralPath $srcModsRoot -Directory | ForEach-Object {
    $info = Join-Path $_.FullName "mod.info"
    if (Test-Path -LiteralPath $info) {
        $dest = Join-Path $installMods $_.Name
        New-Item -ItemType Directory -Force -Path $dest | Out-Null
        robocopy $_.FullName $dest /E /NFL /NDL /NJH /NJS /nc /ns /np | Out-Null
    }
}

Write-Host ""
Write-Host "Done. Launch the RETAIL Steam game (D: install)."
Write-Host "Confirm version text is yellow: V 1.2.0.6 +BD"
Write-Host "BATTLE DESIGNER: F10 / Ctrl+Alt+B"
Write-Host "MOD DEMO: F11 or aqua box (folder from Mods/play.cfg)"
Write-Host "New mod: copy Mods/_Template, rename, set play.cfg — see Mods/docs/STARTING.md"
Write-Host "Content layout: Mods/<ModName>/{mod.info,story,battles} — see Mods/MODDING.md"
