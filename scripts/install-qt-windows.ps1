# Installs Qt for MSVC 2022 x64 from Qt's own online repository.
#
#   scripts/install-qt-windows.ps1 -Version 6.12.1 -Prefix C:\Qt -Addons qtpositioning, qtwebchannel
#
# What aqtinstall did until Qt 6.12, whose repository layout it does not
# read: Qt base (qtbase, qtdeclarative, qtsvg, qttools, qttranslations) and
# the add-ons asked for, unpacked into <Prefix>\<Version>\msvc2022_64. The
# package list is checked against the SHA-256 Qt publishes beside it, and
# every archive against its SHA-1, both from download.qt.io. Qt WebEngine is
# not installed: Qt ships no binaries of it from 6.12 on, and the one the
# archive carries is built by .github/workflows/qtwebengine-windows.yml.

param(
    [Parameter(Mandatory = $true)]
    [string]$Version,
    [string]$Prefix = 'C:\Qt',
    [string[]]$Addons = @()
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2
$ProgressPreference = 'SilentlyContinue'

$short = $Version -replace '\.', ''
$repo = "https://download.qt.io/online/qtsdkrepository/windows_x86/desktop/qt6_$short/qt6_${short}_msvc2022_64"
$dest = Join-Path (Join-Path $Prefix $Version) 'msvc2022_64'
$work = Join-Path ([IO.Path]::GetTempPath()) ('qt-install-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $work, $dest | Out-Null

# A checksum file is served as bytes, which Content then holds as such.
function Get-Text([string]$url) {
    $content = (Invoke-WebRequest -UseBasicParsing -Uri $url).Content
    if ($content -is [byte[]]) {
        return [Text.Encoding]::ASCII.GetString($content)
    }
    return [string]$content
}

$list = Join-Path $work 'Updates.xml'
Invoke-WebRequest -UseBasicParsing -Uri "$repo/Updates.xml" -OutFile $list
$expected = ((Get-Text "$repo/Updates.xml.sha256").Trim() -split '\s+')[0].ToLower()
$actual = (Get-FileHash -Algorithm SHA256 -LiteralPath $list).Hash.ToLower()
if ($actual -ne $expected) {
    throw "Updates.xml does not match its published SHA-256: $actual, expected $expected"
}
[xml]$updates = Get-Content -LiteralPath $list -Raw

$names = @("qt.qt6.$short.win64_msvc2022_64")
# "a,b" from a command line arrives as one string.
foreach ($addon in ($Addons -join ',' -split ',' | Where-Object { $_ })) {
    $names += "qt.qt6.$short.addons.$addon.win64_msvc2022_64"
}

foreach ($name in $names) {
    $package = $updates.Updates.PackageUpdate | Where-Object { $_.Name -eq $name } | Select-Object -First 1
    if (-not $package) {
        throw "Qt's repository has no package $name"
    }
    foreach ($archive in ($package.DownloadableArchives -split ',')) {
        $archive = $archive.Trim()
        # Documentation, and a software OpenGL nothing here uses.
        if (-not $archive -or $archive -match '^(qtdoc|opengl32sw)') {
            continue
        }
        $url = "$repo/$name/$($package.Version)$archive"
        $file = Join-Path $work $archive
        Write-Host "Downloading $archive"
        Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $file
        $expected = ((Get-Text "$url.sha1").Trim() -split '\s+')[0].ToLower()
        $actual = (Get-FileHash -Algorithm SHA1 -LiteralPath $file).Hash.ToLower()
        if ($actual -ne $expected) {
            throw "$archive does not match its published SHA-1: $actual, expected $expected"
        }
        & 7z x -y -bd "-o$dest" $file | Out-Null
        if ($LASTEXITCODE -ne 0) {
            throw "7z failed with $LASTEXITCODE on $archive"
        }
        Remove-Item -LiteralPath $file
    }
}

Remove-Item -LiteralPath $work -Recurse -Force
Write-Host "Qt $Version installed in $dest."
