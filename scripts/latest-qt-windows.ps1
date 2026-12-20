# Finds the newest released Qt and Qt WebEngine on download.qt.io.
#
#   scripts/latest-qt-windows.ps1
#
# Prints QT_VERSION, QTWEBENGINE_VERSION and QTWEBENGINE_SHA256 as NAME=value
# lines, and appends them to GITHUB_OUTPUT when it is set. "Released" means
# under official_releases, which previews never are. The SHA-256 of Qt
# WebEngine's source is the one Qt publishes beside the archive.

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2
$ProgressPreference = 'SilentlyContinue'

$site = 'https://download.qt.io/official_releases'

function Get-Text([string]$url) {
    $content = (Invoke-WebRequest -UseBasicParsing -Uri $url).Content
    if ($content -is [byte[]]) {
        return [Text.Encoding]::ASCII.GetString($content)
    }
    return [string]$content
}

# The highest "6.x/" or "6.x.y/" directory listed at $url.
function Get-Newest([string]$url, [string]$pattern) {
    $found = [regex]::Matches((Get-Text $url), "href=""($pattern)/""") |
        ForEach-Object { $_.Groups[1].Value } |
        Sort-Object { [version]$_ } |
        Select-Object -Last 1
    if (-not $found) {
        throw "nothing matching $pattern at $url"
    }
    return $found
}

$qtMinor = Get-Newest "$site/qt/" '6\.\d+'
$qt = Get-Newest "$site/qt/$qtMinor/" '6\.\d+\.\d+'
$weMinor = Get-Newest "$site/qtwebengine/" '6\.\d+'
$we = Get-Newest "$site/qtwebengine/$weMinor/" '6\.\d+\.\d+'

$mirrorlist = Get-Text "$site/qtwebengine/$weMinor/$we/src/qtwebengine-everywhere-src-$we.zip.mirrorlist"
$hash = [regex]::Match($mirrorlist, 'SHA-256 Hash.*?\b([0-9a-f]{64})\b', 'Singleline')
if (-not $hash.Success) {
    throw "no SHA-256 published for Qt WebEngine $we"
}

$lines = @("QT_VERSION=$qt", "QTWEBENGINE_VERSION=$we", "QTWEBENGINE_SHA256=$($hash.Groups[1].Value)")
$lines | Write-Host
if ($env:GITHUB_OUTPUT) {
    $lines | Add-Content -LiteralPath $env:GITHUB_OUTPUT
}
