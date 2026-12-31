# Packages editors\intellij\src\ into editors\intellij\dist\atomic-punk-theme.jar (a .jar is a zip file).
# Usage: powershell -ExecutionPolicy Bypass -File editors\intellij\build.ps1
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$src     = Join-Path $PSScriptRoot 'src'
$dist    = Join-Path $PSScriptRoot 'dist'
$jar     = Join-Path $dist 'atomic-punk-theme.jar'
$license = Join-Path $PSScriptRoot '..\..\LICENSE'

New-Item -ItemType Directory -Force $dist | Out-Null
if (Test-Path $jar) { Remove-Item $jar -Force }

# Build entry names by hand with "/": Java can't find META-INF\plugin.xml with a backslash
$zip = [System.IO.Compression.ZipFile]::Open($jar, 'Create')
try {
    Get-ChildItem $src -Recurse -File | ForEach-Object {
        $entry = $_.FullName.Substring($src.Length + 1).Replace('\', '/')
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $entry) | Out-Null
    }
    # Both licenses (MIT and the One Dark ISC notice) must ship with every copy of the plugin
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $license, 'META-INF/LICENSE') | Out-Null
} finally {
    $zip.Dispose()
}
Write-Host "[BUILD]: $jar"
