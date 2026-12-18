[CmdletBinding()]
param(
    [string]$GameRoot = 'C:\Program Files (x86)\Steam\steamapps\common\Crusader Kings III',
    [ValidateSet('DLSS45', 'DLSS5', 'DLSS5Extended')]
    [string]$Profile = 'DLSS45',
    [string]$SettingsPath,
    [switch]$ForceDownload
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$resolvedGame = [IO.Path]::GetFullPath($GameRoot.TrimEnd('\', '/'))
if (-not (Test-Path -LiteralPath (Join-Path $resolvedGame 'binaries\ck3.exe') -PathType Leaf)) {
    throw "CK3 was not found at '$resolvedGame'. Pass -GameRoot with the folder containing binaries\ck3.exe."
}

$temp = Join-Path ([IO.Path]::GetTempPath()) ('ck3-dlss-private-test-' + [guid]::NewGuid().ToString('N'))
$output = Join-Path $PSScriptRoot 'release\CK3-DLSS-Private-Test'
New-Item -ItemType Directory -Path $temp -Force | Out-Null
try {
    # Upstream no longer publishes standalone feeder/layer downloads, and its generic feeder
    # lacks the CK3 portrait path. Use the committed CK3 feeder; the builder supplies the layer.
    $feeder = Join-Path $PSScriptRoot 'ck3-package\binaries\dlss-payload\dlss5-feed.addon64'
    if (-not (Test-Path -LiteralPath $feeder -PathType Leaf)) { throw "The committed CK3 feeder was not found: '$feeder'" }

    & (Join-Path $PSScriptRoot 'Build-CK3-Package.ps1') `
        -FeederAddon $feeder `
        -OutputDirectory $output `
        -KeepStagingDirectory

    Write-Host "[CK3 DLSS test] Deploying the test package to '$resolvedGame'..."
    Get-ChildItem -LiteralPath $output -Force | Copy-Item -Destination $resolvedGame -Recurse -Force

    $arguments = @{
        Action = 'Install'
        Profile = $Profile
        GameRoot = $resolvedGame
        AcceptDependencyLicenses = $true
        AcceptRuntimeLicenses = $true
    }
    if ($SettingsPath) { $arguments.SettingsPath = $SettingsPath }
    if ($ForceDownload) { $arguments.ForceDownload = $true }
    & (Join-Path $resolvedGame 'DLSS5-CK3.ps1') @arguments
    if ($LASTEXITCODE -ne 0) { throw "The deployed CK3 installer exited with code $LASTEXITCODE." }

    Write-Host ''
    Write-Host "Private CK3 test installation completed with profile $Profile." -ForegroundColor Green
    Write-Host "Launch it with: $resolvedGame\Launch CK3 with DLSS.cmd"
}
finally {
    if (Test-Path -LiteralPath $temp -PathType Container) { Remove-Item -LiteralPath $temp -Recurse -Force }
}

