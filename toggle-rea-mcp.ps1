<#
.SYNOPSIS
  Toggle the offline REA (reverse-engineer-anything) MCP server in Antigravity mcp_config.json.
  Disabled by default to save ~1,650 system-prompt tokens (288 lazy tools) during normal coding.
.EXAMPLE
  .\toggle-rea-mcp.ps1 -Enable
  .\toggle-rea-mcp.ps1 -Disable
#>
param(
  [switch]$Enable,
  [switch]$Disable
)

$ErrorActionPreference = 'Stop'
$mcpPath = Join-Path $env:USERPROFILE '.gemini\config\mcp_config.json'
if (-not (Test-Path -LiteralPath $mcpPath)) {
  '{"mcpServers":{}}' | Set-Content -LiteralPath $mcpPath -Encoding UTF8
}

$cfg = Get-Content -LiteralPath $mcpPath -Raw -Encoding UTF8 | ConvertFrom-Json
if (-not $cfg.mcpServers) {
  $cfg | Add-Member -NotePropertyName mcpServers -NotePropertyValue ([PSCustomObject]@{})
}

if ($Enable) {
  $nodeExe = if (Test-Path 'C:\Program Files\nodejs\node.exe') { 'C:\Program Files\nodejs\node.exe' } else { (Get-Command node).Source }
  $reaMjs = Join-Path $env:APPDATA 'npm\node_modules\rea-agents\scripts\rea.mjs'
  if (-not (Test-Path -LiteralPath $reaMjs)) {
    throw "rea-agents not installed at $reaMjs. Run .\setup-windows.ps1 -WithRea first."
  }
  $reaEntry = [PSCustomObject]@{
    command        = $nodeExe
    args           = @($reaMjs, 'mcp')
    env            = [PSCustomObject]@{ JAVA_HOME = 'C:\Users\Amtia\AndroidToolchain\jdk-17' }
    timeoutSeconds = 450
  }
  if ($cfg.mcpServers.PSObject.Properties.Name -contains 'rea') {
    $cfg.mcpServers.rea = $reaEntry
  } else {
    $cfg.mcpServers | Add-Member -NotePropertyName rea -NotePropertyValue $reaEntry
  }
  $cfg | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $mcpPath -Encoding UTF8
  Write-Host '[ON] REA MCP enabled in mcp_config.json. Restart/Refresh MCP in Antigravity.' -ForegroundColor Green
} else {
  if ($cfg.mcpServers.PSObject.Properties.Name -contains 'rea') {
    $cfg.mcpServers.PSObject.Properties.Remove('rea')
  }
  $cfg | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $mcpPath -Encoding UTF8
  Write-Host '[OFF] REA MCP disabled in mcp_config.json (~1,650 tokens saved). Restart/Refresh MCP in Antigravity.' -ForegroundColor Yellow
}
