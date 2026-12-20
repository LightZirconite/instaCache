# Lays the Qt WebEngine built with proprietary codecs over an installed Qt.
#
#   scripts/use-qtwebengine-codecs.ps1 -QtDir C:\Qt\6.8.3\msvc2022_64
#
# Qt's own Windows binaries play no H.264, which is all Instagram sends; the
# build that does is made by .github/workflows/qtwebengine-windows.yml and
# published as a prerelease of this repository. This downloads it with gh
# (GH_TOKEN in the environment), checks it against the checksum published
# with it, and unpacks it over the Qt in -QtDir, replacing Qt's own Qt
# WebEngine. Writes codecs=true or codecs=false to GITHUB_OUTPUT when it is
# set: false when no build is published yet, which is a warning, not an
# error, so a release is never held back by it.

param(
    [Parameter(Mandatory = $true)]
    [string]$QtDir,
    [string]$Tag = 'qtwebengine-6.8.3-codecs',
    [string]$Asset = 'qtwebengine-6.8.3-codecs-win64_msvc2022_64.zip'
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2

function Report([string]$value) {
    if ($env:GITHUB_OUTPUT) {
        Add-Content -LiteralPath $env:GITHUB_OUTPUT -Value "codecs=$value"
    }
}

$work = Join-Path ([IO.Path]::GetTempPath()) ('qtwebengine-codecs-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $work | Out-Null

# gh writes "release not found" to stderr, which is an answer here, not a
# failure of the script.
$ErrorActionPreference = 'Continue'
& gh release download $Tag --repo $env:GITHUB_REPOSITORY --dir $work --pattern $Asset --pattern "$Asset.sha256" 2>&1 | Out-String | Write-Host
$downloaded = $LASTEXITCODE
$ErrorActionPreference = 'Stop'
$zip = Join-Path $work $Asset
if ($downloaded -ne 0 -or -not (Test-Path -LiteralPath $zip)) {
    Write-Host "::warning::No Qt WebEngine with codecs is published under $Tag yet: this build plays no H.264 video."
    Report 'false'
    exit 0
}

$expected = ((Get-Content -LiteralPath "$zip.sha256" -Raw).Trim() -split '\s+')[0].ToLower()
$actual = (Get-FileHash -Algorithm SHA256 -LiteralPath $zip).Hash.ToLower()
if ($actual -ne $expected) {
    throw "$Asset does not match its published checksum: $actual, expected $expected"
}

& 7z x -y -bd "-o$QtDir" $zip | Out-Null
if ($LASTEXITCODE -ne 0) {
    throw "7z failed with $LASTEXITCODE"
}
Remove-Item -LiteralPath $work -Recurse -Force
Write-Host "Qt WebEngine with codecs laid over $QtDir."
Report 'true'
