#!/usr/bin/env bash
# Installs the Antigravity Super Pack (rules, skills, plugins, MCP config, optional CLIs)
# for Antigravity, Claude Code, Codex/.agents, or Cursor on macOS/Linux.
set -euo pipefail

PACK_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="antigravity"
WITH_TOOLS=0
TS="$(date +%Y%m%d-%H%M%S)"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="$2"; shift 2 ;;
    --with-tools) WITH_TOOLS=1; shift ;;
    -h|--help)
      echo "Usage: ./install.sh [--target antigravity|claude|codex|cursor|all] [--with-tools]"
      exit 0
      ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

backup_if_exists() {
  [[ -f "$1" ]] && cp "$1" "$1.bak-$TS"
}

merge_mcp() {
  local mcp_path="$1"
  local serena_cmd="$2"
  local semgrep_cmd="$3"
  mkdir -p "$(dirname "$mcp_path")"
  backup_if_exists "$mcp_path"
  python3 - "$PACK_ROOT/mcp/mcp_config.template.json" "$mcp_path" "$serena_cmd" "$semgrep_cmd" <<'PY'
import json, shutil, sys
from pathlib import Path

tpl = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
dst = Path(sys.argv[2])
serena_cmd = sys.argv[3]
semgrep_cmd = sys.argv[4]

if serena_cmd:
    tpl["mcpServers"]["serena"]["command"] = serena_cmd
else:
    tpl["mcpServers"]["serena"]["command"] = "uvx"
    tpl["mcpServers"]["serena"]["args"] = [
        "--from", "git+https://github.com/oraios/serena",
        "serena", "start-mcp-server", "--context", "antigravity",
        "--project-from-cwd", "--open-web-dashboard", "false"
    ]

if semgrep_cmd:
    tpl["mcpServers"]["semgrep"]["command"] = semgrep_cmd
else:
    tpl["mcpServers"]["semgrep"]["command"] = "uvx"
    tpl["mcpServers"]["semgrep"]["args"] = ["--from", "semgrep", "semgrep", "mcp", "-t", "stdio"]

def resolve_bin(cmd, pkg):
    p = shutil.which(cmd)
    if p:
        return p, []
    return "npx", ["-y", pkg]

for key, bin_name, pkg in [
    ("context-mode", "context-mode", "context-mode"),
    ("qmd", "qmd", "@tobilu/qmd"),
    ("sequential-thinking", "mcp-server-sequential-thinking", "@modelcontextprotocol/server-sequential-thinking"),
    ("playwright", "playwright-mcp", "@playwright/mcp@latest"),
]:
    c, prefix = resolve_bin(bin_name, pkg)
    tpl["mcpServers"][key]["command"] = c
    tpl["mcpServers"][key]["args"] = prefix + tpl["mcpServers"][key]["args"]

data = {"mcpServers": {}}
if dst.is_file() and dst.read_text(encoding="utf-8").strip():
    loaded = json.loads(dst.read_text(encoding="utf-8"))
    if isinstance(loaded, dict) and isinstance(loaded.get("mcpServers"), dict):
        data = loaded

for k, v in tpl["mcpServers"].items():
    data["mcpServers"].setdefault(k, v)

dst.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
PY
}

SERENA_BIN=""
SEMGREP_BIN=""
if [[ "$WITH_TOOLS" -eq 1 ]]; then
  if command -v npm >/dev/null 2>&1; then
    npm install -g ecc-agentshield repomix context-mode @tobilu/qmd agent-browser @playwright/mcp @modelcontextprotocol/server-sequential-thinking shadcn
  fi
  VENV_BASE="$HOME/.gemini/config/venvs"
  mkdir -p "$VENV_BASE"
  if command -v python3 >/dev/null 2>&1; then
    for pair in "serena|serena|git+https://github.com/oraios/serena.git" "speckit|specify|git+https://github.com/github/spec-kit.git" "gravitas|gravitas|git+https://github.com/udaysharmadev/Gravitas.git" "semgrep|semgrep|semgrep"; do
      IFS='|' read -r vname binname pkg <<<"$pair"
      if [[ ! -x "$VENV_BASE/$vname/bin/$binname" ]]; then
        python3 -m venv "$VENV_BASE/$vname"
        "$VENV_BASE/$vname/bin/pip" install --upgrade pip -q
        "$VENV_BASE/$vname/bin/pip" install "$pkg" -q
      fi
    done
    SERENA_BIN="$VENV_BASE/serena/bin/serena"
    SEMGREP_BIN="$VENV_BASE/semgrep/bin/semgrep"
  fi
else
  [[ -x "$HOME/.gemini/config/venvs/serena/bin/serena" ]] && SERENA_BIN="$HOME/.gemini/config/venvs/serena/bin/serena"
  [[ -x "$HOME/.gemini/config/venvs/semgrep/bin/semgrep" ]] && SEMGREP_BIN="$HOME/.gemini/config/venvs/semgrep/bin/semgrep"
fi

install_one() {
  case "$1" in
    antigravity)
      local dst="$HOME/.gemini/config"
      echo "==> Installing to Antigravity ($dst)"
      mkdir -p "$dst/rules" "$dst/skills" "$dst/plugins/ecc"
      backup_if_exists "$dst/GEMINI.md"
      cp "$PACK_ROOT/GEMINI.md" "$dst/GEMINI.md"
      cp -R "$PACK_ROOT/rules/." "$dst/rules/"
      cp -R "$PACK_ROOT/skills/." "$dst/skills/"
      cp -R "$PACK_ROOT/plugins/ecc/." "$dst/plugins/ecc/"
      merge_mcp "$dst/mcp_config.json" "$SERENA_BIN" "$SEMGREP_BIN"
      ;;
    claude)
      local dst="$HOME/.claude"
      echo "==> Installing to Claude Code ($dst)"
      mkdir -p "$dst/skills"
      backup_if_exists "$dst/CLAUDE.md"
      cp "$PACK_ROOT/AGENTS.md" "$dst/CLAUDE.md"
      cp -R "$PACK_ROOT/skills/." "$dst/skills/"
      merge_mcp "$HOME/.claude.json" "$SERENA_BIN" "$SEMGREP_BIN"
      ;;
    codex)
      echo "==> Installing to Codex / Universal .agents"
      mkdir -p "$HOME/.agents/skills" "$HOME/.codex"
      backup_if_exists "$HOME/.codex/AGENTS.md"
      cp "$PACK_ROOT/AGENTS.md" "$HOME/.codex/AGENTS.md"
      cp -R "$PACK_ROOT/skills/." "$HOME/.agents/skills/"
      ;;
    cursor)
      echo "==> Installing to Cursor ($HOME/.cursor)"
      mkdir -p "$HOME/.cursor/skills" "$HOME/.cursor/rules"
      cp -R "$PACK_ROOT/skills/." "$HOME/.cursor/skills/"
      cp -R "$PACK_ROOT/rules/." "$HOME/.cursor/rules/"
      ;;
  esac
}

if [[ "$TARGET" == "all" ]]; then
  for t in antigravity claude codex cursor; do install_one "$t"; done
else
  install_one "$TARGET"
fi

echo "Done! Start a new AI session to load all rules, skills, and MCP servers."
