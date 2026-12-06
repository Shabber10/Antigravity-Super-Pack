<#
.SYNOPSIS
Installs the Antigravity Super Pack (rules, skills, plugins, MCP configs, and optional CLIs)
into Antigravity IDE/CLI, Claude Code, Codex, or Cursor on Windows.

.EXAMPLE
.\install.ps1
.\install.ps1 -Target antigravity -WithTools
.\install.ps1 -Target all -WithTools
#>
[CmdletBinding()]
param(
  [ValidateSet("antigravity", "claude", "codex", "cursor", "all")]
  [string]$Target = "antigravity",
  [switch]$WithTools,
  [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$PackRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

function Copy-Tree($Src, $Dst) {
  if ($DryRun) { Write-Host "[dry-run] copy $Src -> $Dst"; return }
  New-Item -ItemType Directory -Force -Path $Dst | Out-Null
  Copy-Item -Recurse -Force "$Src\*" $Dst
}

function Backup-IfExists($Path) {
  if ((Test-Path $Path) -and -not $DryRun) {
    Copy-Item -Force $Path "$Path.bak-$Timestamp"
  }
}

function Resolve-CmdPath($CmdName, $FallbackCmd, $FallbackArgsPrefix) {
  $found = Get-Command "$CmdName.cmd" -ErrorAction SilentlyContinue
  if (-not $found) { $found = Get-Command $CmdName -ErrorAction SilentlyContinue }
  if ($found) { return @{ cmd = $found.Source; prefix = @() } }
  return @{ cmd = $FallbackCmd; prefix = $FallbackArgsPrefix }
}

function Merge-McpConfig($McpPath, $SerenaExe, $SemgrepExe) {
  $tpl = Get-Content "$PackRoot\mcp\mcp_config.template.json" -Raw -Encoding UTF8 | ConvertFrom-Json

  if ($SerenaExe) {
    $tpl.mcpServers.serena.command = $SerenaExe
  } else {
    $tpl.mcpServers.serena.command = "uvx"
    $tpl.mcpServers.serena.args = @("--from", "git+https://github.com/oraios/serena", "serena", "start-mcp-server", "--context", "antigravity", "--project-from-cwd", "--open-web-dashboard", "false")
  }

  if ($SemgrepExe) {
    $tpl.mcpServers.semgrep.command = $SemgrepExe
  } else {
    $tpl.mcpServers.semgrep.command = "uvx"
    $tpl.mcpServers.semgrep.args = @("--from", "semgrep", "semgrep", "mcp", "-t", "stdio")
  }

  $cm = Resolve-CmdPath "context-mode" "cmd" @("/c", "npx", "-y", "context-mode")
  $tpl.mcpServers.'context-mode'.command = $cm.cmd
  $tpl.mcpServers.'context-mode'.args = @($cm.prefix + $tpl.mcpServers.'context-mode'.args)

  $qm = Resolve-CmdPath "qmd" "cmd" @("/c", "npx", "-y", "@tobilu/qmd")
  $tpl.mcpServers.qmd.command = $qm.cmd
  $tpl.mcpServers.qmd.args = @($qm.prefix + $tpl.mcpServers.qmd.args)

  $sq = Resolve-CmdPath "mcp-server-sequential-thinking" "cmd" @("/c", "npx", "-y", "@modelcontextprotocol/server-sequential-thinking")
  $tpl.mcpServers.'sequential-thinking'.command = $sq.cmd
  $tpl.mcpServers.'sequential-thinking'.args = @($sq.prefix + $tpl.mcpServers.'sequential-thinking'.args)

  $pw = Resolve-CmdPath "playwright-mcp" "cmd" @("/c", "npx", "-y", "@playwright/mcp@latest")
  $tpl.mcpServers.playwright.command = $pw.cmd
  $tpl.mcpServers.playwright.args = @($pw.prefix + $tpl.mcpServers.playwright.args)

  $existing = [PSCustomObject]@{ mcpServers = [PSCustomObject]@{} }
  if (Test-Path $McpPath) {
    $raw = (Get-Content $McpPath -Raw -Encoding UTF8).Trim()
    if ($raw) {
      Backup-IfExists $McpPath
      $parsed = $raw | ConvertFrom-Json
      if ($parsed.mcpServers) { $existing = $parsed }
    }
  }
  foreach ($prop in $tpl.mcpServers.PSObject.Properties) {
    if (-not ($existing.mcpServers.PSObject.Properties.Name -contains $prop.Name)) {
      $existing.mcpServers | Add-Member -NotePropertyName $prop.Name -NotePropertyValue $prop.Value
    }
  }
  if ($DryRun) {
    Write-Host "[dry-run] write merged MCP config to $McpPath"
    return
  }
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $McpPath) | Out-Null
  $json = $existing | ConvertTo-Json -Depth 10
  [System.IO.File]::WriteAllText($McpPath, $json, [System.Text.UTF8Encoding]::new($false))
}

function Install-OptionalTools($VenvBase) {
  $py313 = Get-Command python3 -ErrorAction SilentlyContinue
  $py = if ($py313) { "python3" } else { "python" }
  $res = @{ serena = $null; semgrep = $null }

  if (Get-Command npm -ErrorAction SilentlyContinue) {
    Write-Host "Installing global npm CLIs & MCP servers..."
    if (-not $DryRun) {
      npm install -g ecc-agentshield repomix context-mode "@tobilu/qmd" agent-browser "@playwright/mcp" "@modelcontextprotocol/server-sequential-thinking" shadcn
    } else {
      Write-Host "[dry-run] npm install -g ecc-agentshield repomix context-mode @tobilu/qmd agent-browser @playwright/mcp @modelcontextprotocol/server-sequential-thinking shadcn"
    }
  } else {
    Write-Warning "npm not found on PATH; skipping global Node CLI/MCP installs."
  }

  if (Get-Command $py -ErrorAction SilentlyContinue) {
    Write-Host "Installing isolated Python tool venvs under $VenvBase..."
    if ($DryRun) {
      $res.serena = "$VenvBase\serena\Scripts\serena.exe"
      $res.semgrep = "$VenvBase\semgrep\Scripts\semgrep.exe"
      return $res
    }
    New-Item -ItemType Directory -Force -Path $VenvBase | Out-Null
    foreach ($spec in @(
      @("serena", "serena.exe", "git+https://github.com/oraios/serena.git"),
      @("speckit", "specify.exe", "git+https://github.com/github/spec-kit.git"),
      @("gravitas", "gravitas.exe", "git+https://github.com/udaysharmadev/Gravitas.git"),
      @("semgrep", "semgrep.exe", "semgrep")
    )) {
      $vDir = "$VenvBase\$($spec[0])"
      if (-not (Test-Path "$vDir\Scripts\$($spec[1])")) {
        & $py -m venv $vDir
        & "$vDir\Scripts\pip.exe" install --upgrade pip -q
        & "$vDir\Scripts\pip.exe" install $spec[2] -q
      }
    }
    $res.serena = "$VenvBase\serena\Scripts\serena.exe"
    $res.semgrep = "$VenvBase\semgrep\Scripts\semgrep.exe"
  } else {
    Write-Warning "Python 3.11+ not found on PATH; skipping Python tool venvs."
  }
  return $res
}

$targets = if ($Target -eq "all") { @("antigravity", "claude", "codex", "cursor") } else { @($Target) }
$serenaExe = $null
$semgrepExe = $null
if ($WithTools) {
  $installed = Install-OptionalTools "$HOME\.gemini\config\venvs"
  $serenaExe = $installed.serena
  $semgrepExe = $installed.semgrep
} else {
  if (Test-Path "$HOME\.gemini\config\venvs\serena\Scripts\serena.exe") { $serenaExe = "$HOME\.gemini\config\venvs\serena\Scripts\serena.exe" }
  if (Test-Path "$HOME\.gemini\config\venvs\semgrep\Scripts\semgrep.exe") { $semgrepExe = "$HOME\.gemini\config\venvs\semgrep\Scripts\semgrep.exe" }
}

foreach ($t in $targets) {
  switch ($t) {
    "antigravity" {
      $dst = "$HOME\.gemini\config"
      Write-Host "==> Installing to Antigravity ($dst)"
      Backup-IfExists "$dst\GEMINI.md"
      if (-not $DryRun) {
        New-Item -ItemType Directory -Force -Path $dst | Out-Null
        Copy-Item -Force "$PackRoot\GEMINI.md" "$dst\GEMINI.md"
      }
      Copy-Tree "$PackRoot\rules" "$dst\rules"
      Copy-Tree "$PackRoot\skills" "$dst\skills"
      Copy-Tree "$PackRoot\plugins\ecc" "$dst\plugins\ecc"
      Merge-McpConfig "$dst\mcp_config.json" $serenaExe $semgrepExe
    }
    "claude" {
      $dst = "$HOME\.claude"
      Write-Host "==> Installing to Claude Code ($dst)"
      Backup-IfExists "$dst\CLAUDE.md"
      if (-not $DryRun) {
        New-Item -ItemType Directory -Force -Path $dst | Out-Null
        Copy-Item -Force "$PackRoot\AGENTS.md" "$dst\CLAUDE.md"
      }
      Copy-Tree "$PackRoot\skills" "$dst\skills"
      Merge-McpConfig "$HOME\.claude.json" $serenaExe $semgrepExe
    }
    "codex" {
      $dst = "$HOME\.agents"
      $codex = "$HOME\.codex"
      Write-Host "==> Installing to Codex / Universal .agents ($dst & $codex)"
      Backup-IfExists "$codex\AGENTS.md"
      if (-not $DryRun) {
        New-Item -ItemType Directory -Force -Path $codex | Out-Null
        Copy-Item -Force "$PackRoot\AGENTS.md" "$codex\AGENTS.md"
      }
      Copy-Tree "$PackRoot\skills" "$dst\skills"
    }
    "cursor" {
      $dst = "$HOME\.cursor"
      Write-Host "==> Installing to Cursor ($dst)"
      Copy-Tree "$PackRoot\skills" "$dst\skills"
      Copy-Tree "$PackRoot\rules" "$dst\rules"
    }
  }
}

Write-Host ""
Write-Host "Done! Installed rules, skills, and MCP configuration."
Write-Host "Verify Archify (Node 18+): node `"$HOME\.gemini\config\skills\archify\bin\archify.mjs`" doctor"
Write-Host "Audit security: agentshield scan --path `"$HOME\.gemini\config`""
Write-Host "Start a new AI session to load all updates."
