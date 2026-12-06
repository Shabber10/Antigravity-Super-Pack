---
name: context-mode
description: >-
  Use Context Mode (mksglu/context-mode) to keep large command outputs, web
  fetches, and verbose logs out of the context window via local SQLite
  FTS5/BM25 sandboxed indexing (`ctx_*` MCP tools and `context-mode` CLI).
---

# Context Mode — Heavy Output Compression

Source: `mksglu/context-mode`. Stores large tool outputs in local per-project SQLite (`~/.context-mode/context.db`) so only queried snippets enter the context window.

## Setup & Diagnostics
- Configured in `~/.gemini/config/mcp_config.json` via `context-mode server --agent gemini`.
- Diagnostic CLI commands:
  - `context-mode doctor` — verify runtime, Git Bash, and agent wiring
  - `context-mode setup` — wire additional agents (Claude Code, Codex, Gemini CLI, OpenCode)
  - `context-mode upgrade` — update npm package and repair hooks/configs

## Usage Discipline
- When running commands or reading feeds/logs expected to exceed a few KB, route through Context Mode's sandboxed execution/search tools (`ctx_*`) when active, or summarize/filter via `rg` / `Select-Object` in shell.
- Store detailed CLI troubleshooting only on demand (`~/.gemini/antigravity/scratch/context-mode/skills/`).
