$ErrorActionPreference = 'Stop'
try {
    . "$PSScriptRoot/install-location.ps1"
    $install = Get-HammerInstall
    if (!$install) { throw 'Run the hammer-setup skill to install the full Hammer MCP Ultimate application first, then reconnect this MCP server.' }
    Assert-HammerInstall $install.Path
    # Keep stdin/stdout attached to the MCP transport; diagnostics belong on stderr.
    & (Join-Path $install.Path 'hammer-mcp-cli.exe') --stdio --auto
    exit $LASTEXITCODE
} catch {
    [Console]::Error.WriteLine($_.Exception.Message)
    exit 1
}
