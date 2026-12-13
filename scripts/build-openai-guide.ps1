[CmdletBinding()]
param([string]$OutputDirectory)
$ErrorActionPreference = 'Stop'
if (!$OutputDirectory) { $OutputDirectory = Join-Path $PSScriptRoot '../out' }
$root = (Resolve-Path (Join-Path $PSScriptRoot '../plugins/contextary-hammer-guide')).Path
$manifest = Get-Content -LiteralPath (Join-Path $root 'plugin.json') -Raw | ConvertFrom-Json
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
$destination = Join-Path $OutputDirectory ("contextary-hammer-guide-openai-v{0}.zip" -f $manifest.version)
if (Test-Path -LiteralPath $destination) { throw 'Output already exists; choose a fresh directory or a new package version.' }
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::Open($destination, [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($relative in @('plugin.json','README.md','LICENSE','THIRD-PARTY-NOTICES.md','assets/logo.png',
        'skills/mapping-review/SKILL.md','skills/compile-log-guide/SKILL.md')) {
        $file = Join-Path $root $relative
        if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Required package file missing: $relative" }
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $file, $relative) | Out-Null
    }
} finally { $archive.Dispose() }
$hash = (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash.ToLowerInvariant()
[IO.File]::WriteAllText($destination + '.sha256', "$hash  $([IO.Path]::GetFileName($destination))`n", [Text.UTF8Encoding]::new($false))
Write-Output $destination
