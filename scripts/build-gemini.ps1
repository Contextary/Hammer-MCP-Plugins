[CmdletBinding()]
param([string]$OutputDirectory)
$ErrorActionPreference = 'Stop'
if (!$OutputDirectory) { $OutputDirectory = Join-Path $PSScriptRoot '../out/gemini' }
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$manifest = Get-Content -LiteralPath (Join-Path $root 'gemini-extension.json') -Raw | ConvertFrom-Json
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
$destination = Join-Path $OutputDirectory 'win32.hammer-mcp-ultimate.zip'
if (Test-Path -LiteralPath $destination) { throw 'Output exists; choose a fresh directory or a new release.' }
$files = @('gemini-extension.json','GEMINI.md','server/gemini-stdio.cjs','LICENSE','THIRD-PARTY-NOTICES.md',
    'plugins/hammer-mcp-ultimate/scripts/doctor.ps1','plugins/hammer-mcp-ultimate/scripts/setup.ps1',
    'plugins/hammer-mcp-ultimate/scripts/install-location.ps1')
foreach ($name in 'hammer-setup','hammer-mapping','hammer-map-review','hammer-compile-doctor') { $files += "skills/$name/SKILL.md" }
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::Open($destination, [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($relative in $files) {
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, (Join-Path $root $relative), $relative) | Out-Null
    }
    [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, (Join-Path $root 'docs/gemini.md'), 'README.md') | Out-Null
} finally { $archive.Dispose() }
$hash = (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash.ToLowerInvariant()
[IO.File]::WriteAllText($destination + '.sha256', "$hash  $([IO.Path]::GetFileName($destination))`n", [Text.UTF8Encoding]::new($false))
Write-Output $destination
