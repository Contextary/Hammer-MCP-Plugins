$ErrorActionPreference = 'Stop'
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$pluginRoot = Join-Path $repoRoot 'plugins/hammer-mcp-ultimate'
$portable = Get-Content (Join-Path $pluginRoot 'plugin.json') -Raw | ConvertFrom-Json
$compatibility = Get-Content (Join-Path $pluginRoot '.claude-plugin/plugin.json') -Raw | ConvertFrom-Json
if ($portable.name -cne 'hammer-mcp-ultimate' -or $portable.version -cne $compatibility.version -or $portable.name -cne $compatibility.name) { throw 'Host manifest identities differ.' }
$catalog = Get-Content (Join-Path $repoRoot '.agents/plugins/marketplace.json') -Raw | ConvertFrom-Json
$claudeCatalog = Get-Content (Join-Path $repoRoot '.claude-plugin/marketplace.json') -Raw | ConvertFrom-Json
if ($catalog.name -cne 'contextary-hammer' -or $claudeCatalog.name -cne $catalog.name -or
    $catalog.plugins[0].source.path -cne './plugins/hammer-mcp-ultimate' -or $claudeCatalog.plugins[0].source -cne $catalog.plugins[0].source.path) { throw 'Catalog paths or marketplace names differ.' }
$mcp = Get-Content (Join-Path $pluginRoot 'mcp.json') -Raw | ConvertFrom-Json
$claudeMcp = Get-Content (Join-Path $pluginRoot '.mcp.json') -Raw | ConvertFrom-Json
if ($mcp.mcpServers.hammer.type -cne 'stdio' -or $mcp.mcpServers.hammer.args[-1] -cne '${PLUGIN_ROOT}/scripts/start-hammer.ps1' -or
    $claudeMcp.mcpServers.hammer.args[-1] -cne '${CLAUDE_PLUGIN_ROOT}/scripts/start-hammer.ps1') { throw 'Client launcher declarations are invalid.' }
if (!$portable.extensions.'com.openai'.requires_local_executor) { throw 'Plugin must require local execution.' }
foreach ($file in 'scripts/start-hammer.ps1', 'scripts/setup.ps1', 'scripts/doctor.ps1', 'scripts/install-location.ps1',
    'skills/hammer-setup/SKILL.md', 'skills/hammer-mapping/SKILL.md', 'skills/hammer-map-review/SKILL.md',
    'skills/hammer-compile-doctor/SKILL.md', 'assets/logo.png', 'LICENSE', 'THIRD-PARTY-NOTICES.md') {
    if (!(Test-Path -LiteralPath (Join-Path $pluginRoot $file) -PathType Leaf)) { throw "Required distribution file missing: $file" }
}
foreach ($file in Get-ChildItem -LiteralPath $pluginRoot -Recurse -File -Force) {
    if ($file.Extension -in '.exe', '.dll', '.pfx', '.key', '.cs', '.csproj', '.env') { throw 'Unexpected product source, credential or binary in plugin tree.' }
}
Write-Host "Validated Hammer MCP Ultimate plugin $($portable.version), catalogs and distribution files. No server, installer or account accessed."

$guideRoot = Join-Path $repoRoot 'plugins/hammer-mapping-guide'
$guide = Get-Content (Join-Path $guideRoot '.claude-plugin/plugin.json') -Raw | ConvertFrom-Json
if ($guide.name -cne 'hammer-mapping-guide') { throw 'Unexpected companion identity.' }
foreach ($file in Get-ChildItem -LiteralPath $guideRoot -Recurse -File -Force) {
    if ($file.Extension -notin '.md', '.json' -and $file.Name -ne 'LICENSE') { throw 'Instruction-only guide contains a binary or unexpected file.' }
    if ($file.Name -in '.mcp.json','mcp.json','hooks.json') { throw 'Instruction-only guide must not register executable integrations.' }
}
if ($guide.PSObject.Properties.Name -contains 'mcpServers' -or $guide.PSObject.Properties.Name -contains 'hooks') { throw 'Instruction-only guide must not declare servers/hooks.' }
Write-Host 'Validated the instruction-only Hammer Mapping Guide companion.'

$gemini = Get-Content (Join-Path $repoRoot 'gemini-extension.json') -Raw | ConvertFrom-Json
if ($gemini.name -cne 'hammer-mcp-ultimate' -or $gemini.mcpServers.hammer.command -cne 'node' -or
    $gemini.mcpServers.hammer.args[0] -cne '${extensionPath}/server/gemini-stdio.cjs') { throw 'Invalid Gemini extension launch configuration.' }
foreach ($name in 'hammer-setup','hammer-mapping','hammer-map-review','hammer-compile-doctor') {
    if (!(Test-Path -LiteralPath (Join-Path $repoRoot "skills/$name/SKILL.md"))) { throw 'Missing Gemini skill.' }
}
$openaiRoot = Join-Path $repoRoot 'plugins/contextary-hammer-guide'
$openai = Get-Content (Join-Path $openaiRoot 'plugin.json') -Raw | ConvertFrom-Json
$ui = $openai.extensions.'com.openai'.interface
if ($ui.displayName.Length -gt 30 -or $ui.shortDescription.Length -gt 30 -or $ui.longDescription.Length -gt 4000) { throw 'OpenAI listing text exceeds public submission limits.' }
foreach ($file in Get-ChildItem -LiteralPath $openaiRoot -Recurse -File -Force) {
    if ($file.Extension -notin '.md','.json','.png' -and $file.Name -ne 'LICENSE') { throw 'Unexpected executable in skills-only OpenAI package.' }
    if ($file.Name -in 'mcp.json','.mcp.json','hooks.json') { throw 'Skills-only package must not register an executable integration.' }
}
if ($openai.extensions.'com.openai'.requires_local_executor) { throw 'The conversational guide must not require local execution.' }
Write-Host 'Validated Gemini extension and the separate skills-only OpenAI guide.'
