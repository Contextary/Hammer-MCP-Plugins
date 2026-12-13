[CmdletBinding()]
param([switch]$Json)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/install-location.ps1"

function Get-HammerDoctorReport {
    $checks = @()
    $windows = [Environment]::OSVersion.Platform -eq [PlatformID]::Win32NT
    $checks += [pscustomobject]@{ name = 'windows'; ok = $windows; detail = 'Requires a local Windows executor on the Hammer PC.' }
    $version = $null
    if ($windows) {
        try {
            $install = Get-HammerInstall
            $checks += [pscustomobject]@{ name = 'installation'; ok = [bool]$install; detail = $(if ($install) { 'Registered installation found.' } else { 'Run hammer-setup to install the full application.' }) }
            if ($install) {
                $version = $install.Version
                foreach ($relative in Get-HammerRequiredFiles) {
                    $checks += [pscustomobject]@{ name = $relative; ok = (Test-Path -LiteralPath (Join-Path $install.Path $relative) -PathType Leaf); detail = 'Required component.' }
                }
            }
        } catch {
            # Do not echo registry values, full paths or exception text into a shareable diagnostic report.
            $checks += [pscustomobject]@{ name = 'installation'; ok = $false; detail = 'Could not inspect the registered installation. Repair with the official installer.' }
        }
    }
    return [pscustomobject]@{
        schemaVersion = 1
        ready = @($checks | Where-Object { !$_.ok }).Count -eq 0
        installedVersion = $version
        checks = $checks
        nextSteps = @('Reconnect MCP after setup.', 'Use account_status in a local chat to check sign-in and license.',
            'Open and attach Hammer, then reconnect MCP and call hammer_status.')
        scope = 'Local files only. No network, server launch, sign-in or license check. Paths, tokens, account data and map names are omitted.'
    }
}

if ($MyInvocation.InvocationName -ne '.') {
    $report = Get-HammerDoctorReport
    if ($Json) { $report | ConvertTo-Json -Depth 5 } else {
        $report.checks | Format-Table name, ok, detail -AutoSize
        Write-Host $report.scope
        $report.nextSteps | ForEach-Object { Write-Host $_ }
    }
    if (!$report.ready) { exit 1 }
}
