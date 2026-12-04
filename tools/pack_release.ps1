#Requires -Version 5.1
<#
.SYNOPSIS
  Build a user-facing release zip (no .git, no UTMT binaries, no research junk).

.EXAMPLE
  powershell -File .\pack_release.ps1
  powershell -File .\pack_release.ps1 -Version 0.1.0
#>
param(
    [string]$Version = ""
)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$DistRoot = Join-Path $ProjectRoot "dist"
$StageName = "Sunrider_CR_Mod_Framework"
$Stage = Join-Path $DistRoot $StageName

if ([string]::IsNullOrWhiteSpace($Version)) {
    Push-Location $ProjectRoot
    try {
        $describe = (git describe --tags --always --dirty 2>$null)
        if ($LASTEXITCODE -eq 0 -and $describe) { $Version = $describe.Trim() }
        else { $Version = (git rev-parse --short HEAD).Trim() }
    } finally { Pop-Location }
    if ([string]::IsNullOrWhiteSpace($Version)) { $Version = "dev" }
}

$ZipName = "Sunrider_CR_Mod_Framework-$Version.zip"
$ZipPath = Join-Path $DistRoot $ZipName

Write-Host "Staging release $Version ..."
if (Test-Path -LiteralPath $DistRoot) {
    Remove-Item -LiteralPath $DistRoot -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $Stage | Out-Null

$include = @(
    "LICENSE",
    "NOTICE",
    "README.md",
    "RELEASE_NOTES.md",
    "START_HERE.txt",
    "INSTALL.bat",
    "mods",
    "tools\install.ps1",
    "tools\install_notes.md",
    "tools\ApplySR4BattleDesigner.csx",
    "tools\README.md",
    "tools\pack_release.ps1"
)

foreach ($rel in $include) {
    $src = Join-Path $ProjectRoot $rel
    if (-not (Test-Path -LiteralPath $src)) { throw "Missing: $src" }
    $dest = Join-Path $Stage $rel
    $destDir = Split-Path -Parent $dest
    if ($destDir -and -not (Test-Path -LiteralPath $destDir)) {
        New-Item -ItemType Directory -Force -Path $destDir | Out-Null
    }
    if (Test-Path -LiteralPath $src -PathType Container) {
        New-Item -ItemType Directory -Force -Path $dest | Out-Null
        robocopy $src $dest /E /NFL /NDL /NJH /NJS /nc /ns /np /XD UTMT_CLI /XF _*_raw.txt _*_raw.md | Out-Null
        if ($LASTEXITCODE -ge 8) { throw "robocopy failed for $rel ($LASTEXITCODE)" }
    } else {
        Copy-Item -LiteralPath $src -Destination $dest -Force
    }
}

# Empty placeholder so the zip shows where CLI goes
$utmtDir = Join-Path $Stage "tools\UTMT_CLI"
New-Item -ItemType Directory -Force -Path $utmtDir | Out-Null
Set-Content -LiteralPath (Join-Path $utmtDir "PUT_UndertaleModCli_HERE.txt") -Value @"
Download UndertaleModCli from:
https://github.com/UnderminersTeam/UndertaleModTool/releases

Place UndertaleModCli.exe (and its DLLs) in this folder so the path is:

  tools\UTMT_CLI\UndertaleModCli.exe

Then run INSTALL.bat from the release root.
"@ -Encoding UTF8

if (Test-Path -LiteralPath $ZipPath) { Remove-Item -LiteralPath $ZipPath -Force }
Compress-Archive -Path $Stage -DestinationPath $ZipPath -CompressionLevel Optimal

Write-Host ""
Write-Host "Release zip ready:"
Write-Host "  $ZipPath"
Write-Host ""
Write-Host "GitHub: Releases → Draft a new release → upload this zip as the binary asset."
Write-Host "Tag suggestion: v$Version  (if Version looks like a git hash, pick v0.1.0 manually)"
