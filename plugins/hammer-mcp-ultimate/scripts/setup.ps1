[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidatePattern('^v\d+\.\d+\.\d+$')][string]$Tag,
    [switch]$Upgrade
)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/install-location.ps1"

function Get-HammerReleaseAsset($Release, [string]$Architecture) {
    if ($Release.draft -or $Release.prerelease -or $Release.tag_name -cnotmatch '^v\d+\.\d+\.\d+$') {
        throw 'Expected a stable public Hammer release.'
    }
    $name = "hammer-mcp-ultimate-$($Release.tag_name)-win-$Architecture-setup.exe"
    $assets = @($Release.assets | Where-Object { $_.name -ceq $name })
    if ($assets.Count -ne 1) { throw "Release must contain exactly one $name." }
    $asset = $assets[0]
    $expected = "https://github.com/Contextary/Hammer-MCP-Ultimate-Download/releases/download/$($Release.tag_name)/$name"
    if ($asset.browser_download_url -cne $expected -or $asset.digest -cnotmatch '^sha256:[a-f0-9]{64}$' -or $asset.size -le 0) {
        throw 'Installer identity, SHA-256 digest or size is missing or invalid in GitHub release metadata.'
    }
    return $asset
}

function Invoke-HammerSetup {
    [CmdletBinding(SupportsShouldProcess)]
    param()
    $install = Get-HammerInstall
    if ($install -and !$Upgrade) {
        Assert-HammerInstall $install.Path
        Write-Host "Using existing full application $($install.Version) at $($install.Path). No installation needed."
        return
    }
    if ($install -and $install.AllUsers) {
        throw 'An all-users installation exists. Use the official installer with administrator approval to upgrade it; this helper does not change install mode.'
    }
    if (!$PSCmdlet.ShouldProcess('Hammer MCP Ultimate', 'Download, verify and silently install the full Windows application for the current user')) { return }
    $architecture = if ([Environment]::Is64BitOperatingSystem) { 'x64' } else { 'x86' }
    $api = 'https://api.github.com/repos/Contextary/Hammer-MCP-Ultimate-Download/releases'
    $endpoint = if ($Tag) { "$api/tags/$Tag" } else { "$api/latest" }
    $release = Invoke-RestMethod -Uri $endpoint -Headers @{ Accept = 'application/vnd.github+json'; 'User-Agent' = 'Contextary-Hammer-Plugin' }
    if ($Tag -and $release.tag_name -cne $Tag) { throw 'GitHub returned a different release tag.' }
    $asset = Get-HammerReleaseAsset $release $architecture
    if ($install) {
        $current = $install.Version.TrimStart('v')
        if ($current -notmatch '^\d+\.\d+\.\d+$') { throw 'Cannot compare installed version; use the official installer.' }
        if ([version]$release.tag_name.Substring(1) -le [version]$current) {
            Assert-HammerInstall $install.Path
            Write-Host 'The installed application is already this version or newer.'
            return
        }
    }
    $downloadDirectory = Join-Path ([IO.Path]::GetTempPath()) ('hammer-plugin-' + [guid]::NewGuid().ToString('N'))
    $null = New-Item -ItemType Directory -Path $downloadDirectory
    try {
        $installer = Join-Path $downloadDirectory $asset.name
        Invoke-WebRequest -UseBasicParsing -Uri $asset.browser_download_url -OutFile $installer
        if ((Get-Item -LiteralPath $installer).Length -ne $asset.size -or
            (Get-FileHash -LiteralPath $installer -Algorithm SHA256).Hash -ine $asset.digest.Substring(7)) {
            throw 'Installer size or SHA-256 mismatch; setup was not started.'
        }
        $log = Join-Path ([IO.Path]::GetTempPath()) ('hammer-plugin-setup-' + [guid]::NewGuid().ToString('N') + '.log')
        $arguments = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /CURRENTUSER /NOCLOSEAPPLICATIONS /LOG="' + $log + '"'
        # No /STARTAPP: silent setup does not open the app. Do not close the editor or another MCP client.
        $process = Start-Process -FilePath $installer -ArgumentList $arguments -WindowStyle Hidden -PassThru
        $null = $process.Handle
        $process.WaitForExit()
        if ($process.ExitCode -eq 7) { throw "Hammer MCP Ultimate is in use; nothing changed. Close Hammer and its MCP clients, then retry. Log: $log" }
        if ($process.ExitCode -ne 0) { throw "Installer failed with exit code $($process.ExitCode). Log: $log" }
        $installed = Get-HammerInstall
        if (!$installed) { throw "Setup exited successfully but its installation was not registered. Log: $log" }
        Assert-HammerInstall $installed.Path
        if ($installed.Version -notmatch '^v?\d+\.\d+\.\d+$' -or
            [version]$installed.Version.TrimStart('v') -lt [version]$release.tag_name.Substring(1)) {
            throw "Setup exited successfully but the requested version was not registered. Log: $log"
        }
        Write-Host "Installed full Hammer MCP Ultimate at $($installed.Path). Reconnect Hammer MCP; sign in using account_sign_in or the app Account page."
    } finally {
        # Only the known installer in our uniquely created directory is removed; logs stay for diagnosis.
        if (Test-Path -LiteralPath $installer) { Remove-Item -LiteralPath $installer -Force }
        Remove-Item -LiteralPath $downloadDirectory
    }
}

if ($MyInvocation.InvocationName -ne '.') { Invoke-HammerSetup }
