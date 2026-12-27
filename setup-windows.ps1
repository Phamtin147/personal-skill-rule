<#
.SYNOPSIS
  One-command self-contained Windows bootstrap for Phamtin147/personal-skill-rule.
  Installs all global rules, Antigravity plugin skills/rules/assets, Node.js LTS (if missing),
  and the bundled offline REA MCP server tarball (mcp-servers/rea/rea-agents-*.tgz).
#>
param(
  [switch]$SkipMcp,
  [switch]$WithRea,
  [switch]$LatestOnline
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$geminiDir = Join-Path $env:USERPROFILE '.gemini'
$pluginDir = Join-Path $geminiDir 'config\plugins\personal-skill-rule'
$mcpCfgPath = Join-Path $geminiDir 'config\mcp_config.json'

Write-Host '[1/4] Syncing global rule -> ~/.gemini/GEMINI.md'
New-Item -ItemType Directory -Path $geminiDir -Force | Out-Null
$repoGemini = Get-Content -LiteralPath (Join-Path $repoRoot 'rules\GEMINI_GLOBAL_RULES.md') -Raw -Encoding UTF8
$targetGemini = Join-Path $geminiDir 'GEMINI.md'
$localSuffix = ''
if (Test-Path -LiteralPath $targetGemini) {
  $existing = Get-Content -LiteralPath $targetGemini -Raw -Encoding UTF8
  $marker = '# Operator Override'
  $idx = $existing.IndexOf($marker)
  if ($idx -ge 0) {
    $localSuffix = "`r`n`r`n" + $existing.Substring($idx).Trim()
  }
}
($repoGemini.TrimEnd() + $localSuffix + "`r`n") | Set-Content -LiteralPath $targetGemini -Encoding UTF8

Write-Host '[2/4] Syncing standalone skills, rules, assets & plugin.json -> Antigravity plugin'
New-Item -ItemType Directory -Path $pluginDir -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $repoRoot 'plugin.json') -Destination (Join-Path $pluginDir 'plugin.json') -Force
Copy-Item -LiteralPath (Join-Path $repoRoot 'README.md') -Destination (Join-Path $pluginDir 'README.md') -Force

# Sync assets & skills (full standalone mirror so archived skills are not left stale in plugin)
foreach ($sub in @('assets', 'skills')) {
  $src = Join-Path $repoRoot $sub
  $dst = Join-Path $pluginDir $sub
  New-Item -ItemType Directory -Path $dst -Force | Out-Null
  & robocopy $src $dst /MIR /R:2 /W:1 /NFL /NDL /NJH /NJS /NC /NS | Out-Null
  if ($LASTEXITCODE -ge 8) { throw "robocopy failed for $sub (exit $LASTEXITCODE)" }
}

# Install bundled offline rtk (Rust Token Killer) binary -> %LOCALAPPDATA%\Programs\rtk
$rtkZip = Join-Path $repoRoot 'tools\rtk\rtk-oss-x86_64-pc-windows-msvc.zip'
if (Test-Path -LiteralPath $rtkZip) {
  $rtkDir = Join-Path $env:LOCALAPPDATA 'Programs\rtk'
  New-Item -ItemType Directory -Path $rtkDir -Force | Out-Null
  Expand-Archive -Path $rtkZip -DestinationPath $rtkDir -Force
  $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
  if ($userPath -notlike "*$rtkDir*") {
    [Environment]::SetEnvironmentVariable('Path', "$userPath;$rtkDir", 'User')
  }
  Write-Host "Installed bundled rtk -> $rtkDir"
}

# Sync rules (excluding GEMINI_GLOBAL_RULES.md, preserving existing plugin YAML frontmatter if repo file lacks it)
$dstRules = Join-Path $pluginDir 'rules'
New-Item -ItemType Directory -Path $dstRules -Force | Out-Null
Get-ChildItem -LiteralPath (Join-Path $repoRoot 'rules') -File | Where-Object { $_.Name -ne 'GEMINI_GLOBAL_RULES.md' } | ForEach-Object {
  $dstFile = Join-Path $dstRules $_.Name
  $srcText = Get-Content -LiteralPath $_.FullName -Raw -Encoding UTF8
  if (-not $srcText.TrimStart().StartsWith('---') -and (Test-Path -LiteralPath $dstFile)) {
    $oldText = Get-Content -LiteralPath $dstFile -Raw -Encoding UTF8
    if ($oldText -match '(?s)^(\s*---\r?\n.*?\r?\n---\r?\n\r?\n)') {
      $srcText = $Matches[1] + $srcText.TrimStart()
    }
  }
  $srcText | Set-Content -LiteralPath $dstFile -Encoding UTF8
}

if ($SkipMcp) {
  Write-Host '[DONE] Skills and rules synced (MCP setup skipped via -SkipMcp).'
  exit 0
}

Write-Host '[3/4] Checking Node.js & optional REA MCP server'
$env:Path = "C:\Program Files\nodejs;$env:APPDATA\npm;" + $env:Path
$nodeExe = 'C:\Program Files\nodejs\node.exe'
if (-not (Test-Path -LiteralPath $nodeExe) -and -not (Get-Command node -ErrorAction SilentlyContinue)) {
  if (Get-Command choco -ErrorAction SilentlyContinue) {
    Write-Host 'Installing nodejs-lts via elevated Chocolatey...'
    $p = Start-Process -FilePath 'powershell.exe' -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command "choco install nodejs-lts -y --no-progress"' -Verb RunAs -WindowStyle Hidden -PassThru -Wait
    if ($p.ExitCode -ne 0) { throw "choco install nodejs-lts failed (exit $($p.ExitCode))" }
  } else {
    throw 'Node.js not found and Chocolatey is unavailable. Install Node.js LTS first.'
  }
}

if ($WithRea) {
  $npmCmd = if (Test-Path 'C:\Program Files\nodejs\npm.cmd') { 'C:\Program Files\nodejs\npm.cmd' } else { 'npm.cmd' }
  $tarball = Get-ChildItem -LiteralPath (Join-Path $repoRoot 'mcp-servers\rea') -Filter 'rea-agents-*.tgz' -ErrorAction SilentlyContinue | Sort-Object Name -Descending | Select-Object -First 1

  if (-not $LatestOnline -and $tarball) {
    Write-Host "Installing REA MCP server from bundled local package: $($tarball.Name)"
    & $npmCmd install -g $tarball.FullName --offline 2>&1 | Out-Host
    if ($LASTEXITCODE -ne 0) {
      Write-Host 'Retrying bundled tarball install with online fallback for optional peer deps...'
      & $npmCmd install -g $tarball.FullName 2>&1 | Out-Host
      if ($LASTEXITCODE -ne 0) { throw "npm install -g $($tarball.Name) failed" }
    }
  } else {
    Write-Host 'Installing latest rea-agents from npm registry...'
    & $npmCmd install -g rea-agents@latest 2>&1 | Out-Host
    if ($LASTEXITCODE -ne 0) { throw 'npm install -g rea-agents@latest failed' }
  }
}

Write-Host '[4/4] Registering MCP servers in Antigravity'
New-Item -ItemType Directory -Path (Split-Path -Parent $mcpCfgPath) -Force | Out-Null
if (-not (Test-Path -LiteralPath $mcpCfgPath) -or ((Get-Item -LiteralPath $mcpCfgPath).Length -eq 0)) {
  '{"mcpServers":{}}' | Set-Content -LiteralPath $mcpCfgPath -Encoding UTF8
}

if ($WithRea) {
  $reaCmd = Join-Path $env:APPDATA 'npm\rea.cmd'
  if (-not (Test-Path -LiteralPath $reaCmd)) { throw "rea.cmd not found at $reaCmd" }
  Push-Location $env:USERPROFILE
  try {
    & $reaCmd setup --client antigravity --skill=false --yes
    & $reaCmd mcp doctor --json
  } finally {
    Pop-Location
  }
} else {
  Write-Host 'REA MCP left disabled by default (~1,650 tokens saved). Run .\toggle-rea-mcp.ps1 -Enable when needed.'
}

# Register Uberdesigner MCP via mcp-remote (OAuth browser login on first run)
$npxCmd = if (Test-Path 'C:\Program Files\nodejs\npx.cmd') { 'C:\Program Files\nodejs\npx.cmd' } else { 'npx.cmd' }
$mcpJson = Get-Content -LiteralPath $mcpCfgPath -Raw -Encoding UTF8 | ConvertFrom-Json
if (-not $mcpJson.mcpServers) { $mcpJson | Add-Member -NotePropertyName mcpServers -NotePropertyValue ([PSCustomObject]@{}) }
$uberEntry = [PSCustomObject]@{
  command = $npxCmd
  args    = @('-y', 'mcp-remote', 'https://uberdesigner.ai/api/mcp')
}
if ($mcpJson.mcpServers.PSObject.Properties.Name -contains 'uberdesigner') {
  $mcpJson.mcpServers.uberdesigner = $uberEntry
} else {
  $mcpJson.mcpServers | Add-Member -NotePropertyName uberdesigner -NotePropertyValue $uberEntry
}
$mcpJson | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $mcpCfgPath -Encoding UTF8
Write-Host '[DONE] Full self-contained setup complete. Restart Antigravity to load updated skills, rules, REA MCP, and Uberdesigner MCP.'
