# Packages editors\vscode into editors\vscode\dist\atomic-punk-theme.vsix with Microsoft's vsce.
# Usage: powershell -ExecutionPolicy Bypass -File editors\vscode\build.ps1   (needs Node.js)
$ErrorActionPreference = 'Stop'

$license = Join-Path $PSScriptRoot 'LICENSE'
$dist    = Join-Path $PSScriptRoot 'dist'

# vsce only packages a LICENSE in the extension root, and both licenses (MIT and the One Dark ISC notice) must ship
Copy-Item (Join-Path $PSScriptRoot '..\..\LICENSE') $license
New-Item -ItemType Directory -Force $dist | Out-Null
Push-Location $PSScriptRoot
try {
    npx --yes @vscode/vsce@4.1.1 package --out dist/atomic-punk-theme.vsix
    if ($LASTEXITCODE -ne 0) { throw '[BUILD_FAILED]: vsce package failed' }
} finally {
    Pop-Location
    Remove-Item $license
}
