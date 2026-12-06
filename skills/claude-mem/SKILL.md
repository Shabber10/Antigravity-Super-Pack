---
name: claude-mem
description: >-
  Persistent cross-session memory compression and search (`thedotmack/claude-mem`)
  plus local memory-search patterns. Use when setting up automated session memory
  compression across Claude Code, Codex, Cursor, or OpenClaw, or alongside
  `para-memory-files` and `qmd`.
---

# Claude-Mem — Persistent Cross-Session Memory

Source: `thedotmack/claude-mem`. Captures session activity, compresses observations, and serves historical recall over MCP (`mcp-search`).

## When to Use vs Lightweight Alternatives
- **Lightweight default (recommended for Antigravity)**: Use `para-memory-files` + `qmd` (zero background daemon, pure local Markdown + SQLite/BM25/vector search).
- **Full automated hook/daemon mode (Claude Code / Codex / Cursor)**: Install the `claude-mem` plugin in the target agent (`claude-mem` repo cloned at `~/.gemini/antigravity/scratch/claude-mem`), which starts its local worker + `mcp-server.cjs`.
