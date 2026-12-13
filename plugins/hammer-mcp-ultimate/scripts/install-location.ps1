# Shared by setup and the stdio launcher. Never search PATH for a similarly named executable.
function Get-HammerInstall {
    $key = '{B6F1E0C4-7A2D-4C39-9E55-2D8A1F6C3B71}_is1'
    foreach ($hive in [Microsoft.Win32.RegistryHive]::CurrentUser, [Microsoft.Win32.RegistryHive]::LocalMachine) {
        foreach ($view in [Microsoft.Win32.RegistryView]::Registry64, [Microsoft.Win32.RegistryView]::Registry32) {
            $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey($hive, $view)
            try {
                $entry = $base.OpenSubKey("Software\Microsoft\Windows\CurrentVersion\Uninstall\$key")
                if ($entry) {
                    try {
                        $location = [string]$entry.GetValue('InstallLocation')
                        if (!$location) { throw 'Hammer installation has no InstallLocation. Repair with the official installer.' }
                        return [pscustomobject]@{
                            Path = $location
                            Version = [string]$entry.GetValue('DisplayVersion')
                            AllUsers = $hive -eq [Microsoft.Win32.RegistryHive]::LocalMachine
                        }
                    } finally { $entry.Dispose() }
                }
            } finally { $base.Dispose() }
        }
    }
}

function Get-HammerRequiredFiles {
    return @('hammer-mcp.exe', 'hammer-mcp-cli.exe', 'native\hmcp-injector32.exe', 'native\hmcp-adapter-x86.dll',
        'native\hmcp-injector64.exe', 'native\hmcp-adapter-x64.dll')
}

function Assert-HammerInstall([string]$Path) {
    # hammers.json is embedded in the published executables, not a required loose file.
    foreach ($relative in Get-HammerRequiredFiles) {
        if (!(Test-Path -LiteralPath (Join-Path $Path $relative) -PathType Leaf)) {
            throw "Incomplete Hammer MCP Ultimate installation ($relative missing). Repair with the full official installer."
        }
    }
}
