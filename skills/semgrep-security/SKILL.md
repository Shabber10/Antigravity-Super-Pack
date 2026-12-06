---
name: semgrep-security
description: >-
  Deterministic static security analysis (SAST) via Semgrep CLI and Semgrep MCP
  (`semgrep mcp`) for detecting SQLi, XSS, SSRF, auth flaws, hardcoded secrets,
  and insecure patterns across 30+ languages. Use on security reviews or before
  shipping code.
---

# Semgrep Static Security Analysis

Source: `semgrep/semgrep` (note: standalone `semgrep/mcp` was merged into the main `semgrep` binary).

## MCP & CLI
- Isolated Python 3.13 venv: `~/.gemini/config/venvs/semgrep/` (`semgrep` `1.187.0`).
- MCP server command: `semgrep mcp -t stdio` (configured in `~/.gemini/config/mcp_config.json`).
- Direct CLI scan (local rules / auto config):
  ```powershell
  semgrep scan --config auto .
  ```
- Combine with `gravitas-security` and `coderabbit-review` for defense-in-depth; verify every finding against real runtime reachability before reporting.
