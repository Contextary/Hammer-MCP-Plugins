[CmdletBinding()]
param([string]$OutDir)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
if (!$OutDir) { $OutDir = Join-Path $repoRoot 'out' }
$null = New-Item -ItemType Directory -Force -Path $OutDir
$OutDir = (Resolve-Path -LiteralPath $OutDir).Path
$manifest = Get-Content (Join-Path $repoRoot 'mcpb/manifest.json') -Raw | ConvertFrom-Json
$plugin = Get-Content (Join-Path $repoRoot 'plugins/hammer-mcp-ultimate/plugin.json') -Raw | ConvertFrom-Json
if ($manifest.version -cne $plugin.version -or $manifest.version -notmatch '^\d+\.\d+\.\d+$') { throw 'Bundle and plugin versions must match.' }
$name = "hammer-mcp-ultimate-v$($manifest.version)-win.mcpb"
$bundle = Join-Path $OutDir $name
if ((Test-Path -LiteralPath $bundle) -or (Test-Path -LiteralPath (Join-Path $OutDir 'server.json'))) { throw 'Refusing to overwrite an existing bundle/registry manifest.' }
$entries = @(
    @{Name='manifest.json'; Source='mcpb/manifest.json'},
    @{Name='server/index.cjs'; Source='mcpb/server/index.cjs'},
    @{Name='README.md'; Source='docs/mcpb.md'},
    @{Name='LICENSE'; Source='LICENSE'},
    @{Name='THIRD-PARTY-NOTICES.md'; Source='THIRD-PARTY-NOTICES.md'},
    @{Name='assets/logo.png'; Source='plugins/hammer-mcp-ultimate/assets/logo.png'}
)
foreach ($file in 'start-hammer.ps1', 'setup.ps1', 'doctor.ps1', 'install-location.ps1') {
    $entries += @{Name="scripts/$file"; Source="plugins/hammer-mcp-ultimate/scripts/$file"}
}
$stream = [IO.File]::Open($bundle, [IO.FileMode]::CreateNew)
try {
    $zip = New-Object IO.Compression.ZipArchive($stream, [IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        foreach ($entry in $entries) {
            $null = [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, (Join-Path $repoRoot $entry.Source), $entry.Name)
        }
    } finally { $zip.Dispose() }
} finally { $stream.Dispose() }
$hash = (Get-FileHash -LiteralPath $bundle -Algorithm SHA256).Hash.ToLowerInvariant()
$registry = [ordered]@{
    '$schema' = 'https://static.modelcontextprotocol.io/schemas/2025-12-11/server.schema.json'
    name = 'io.github.Contextary/hammer-mcp-ultimate'
    title = 'Hammer MCP Ultimate'
    description = 'Local Windows MCP for GMod Hammer/Hammer++; requires the full desktop app and active trial/license.'
    version = $manifest.version
    websiteUrl = 'https://github.com/Contextary/Hammer-MCP-Plugins/blob/main/docs/mcpb.md'
    repository = @{ url = 'https://github.com/Contextary/Hammer-MCP-Plugins'; source = 'github' }
    packages = @(@{
        registryType = 'mcpb'
        identifier = "https://github.com/Contextary/Hammer-MCP-Plugins/releases/download/v$($manifest.version)/$name"
        fileSha256 = $hash
        transport = @{ type = 'stdio' }
    })
}
$encoding = New-Object Text.UTF8Encoding($false)
[IO.File]::WriteAllText((Join-Path $OutDir 'server.json'), ($registry | ConvertTo-Json -Depth 10), $encoding)
[IO.File]::WriteAllText((Join-Path $OutDir "$name.sha256"), "$hash  $name`n", $encoding)
Write-Host "Built $name with SHA-256 $hash and registry manifest."
