# Lays the Qt WebEngine built with proprietary codecs over an installed Qt.
#
#   scripts/use-qtwebengine-codecs.ps1 -QtDir C:\Qt\6.12.1\msvc2022_64 -QtVersion 6.12.1 -WebEngineVersion 6.140.1
#
# Qt publishes no Qt WebEngine binaries from 6.12 on, and the ones it did
# publish played no H.264, which is all Instagram sends. The build that does
# is made by .github/workflows/qtwebengine-windows.yml and published as a
# prerelease of this repository, one per pair of versions. This downloads
# it with gh (GH_TOKEN in the environment), checks it against the checksum
# published with it, and unpacks it over the Qt in -QtDir. Without it the
# Windows build cannot be made at all, so a missing build is an error.

param(
    [Parameter(Mandatory = $true)]
    [string]$QtDir,
    [Parameter(Mandatory = $true)]
    [string]$QtVersion,
    [Parameter(Mandatory = $true)]
    [string]$WebEngineVersion
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2

$tag = "qtwebengine-$WebEngineVersion-qt$QtVersion-codecs"
$asset = "$tag-msvc2022_64.zip"
$work = Join-Path ([IO.Path]::GetTempPath()) ('qtwebengine-codecs-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $work | Out-Null

& gh release download $tag --repo $env:GITHUB_REPOSITORY --dir $work --pattern $asset --pattern "$asset.sha256"
$zip = Join-Path $work $asset
if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $zip)) {
    throw "No $asset is published under $tag. Run the 'Qt WebEngine for Windows' workflow, which builds it."
}

$expected = ((Get-Content -LiteralPath "$zip.sha256" -Raw).Trim() -split '\s+')[0].ToLower()
$actual = (Get-FileHash -Algorithm SHA256 -LiteralPath $zip).Hash.ToLower()
if ($actual -ne $expected) {
    throw "$asset does not match its published checksum: $actual, expected $expected"
}

& 7z x -y -bd "-o$QtDir" $zip | Out-Null
if ($LASTEXITCODE -ne 0) {
    throw "7z failed with $LASTEXITCODE"
}
Remove-Item -LiteralPath $work -Recurse -Force
Write-Host "Qt WebEngine $WebEngineVersion with codecs laid over $QtDir."
