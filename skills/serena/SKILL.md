---
name: serena
description: >-
  Semantic symbol-level code retrieval, cross-file reference lookup, and
  LSP-backed editing via oraios/serena MCP to save tokens and avoid brittle
  line-based edits on large codebases. Use when navigating unfamiliar repos,
  tracing symbol callers, or refactoring across multiple files.
---

# Serena — Semantic Symbol Navigation & Editing

Source: `oraios/serena`. Provides IDE-grade LSP symbol tools over MCP so agents read and edit exact symbols instead of dumping full files.

## Core Token-Saving Pattern
1. **Overview before reading**: Call `get_symbols_overview` on a file instead of reading the whole file.
2. **Read only the needed symbol**: Call `find_symbol` with `include_body=True` only on the target class/function.
3. **Trace impact cleanly**: Call `find_referencing_symbols` before changing signatures or deleting code.
4. **Surgical symbol edits**: Use `replace_symbol_body`, `insert_after_symbol`, or `insert_before_symbol` for whole-symbol changes; use targeted diff edits for small single-line tweaks.

## Local Setup (Windows)
- Cloned repo: `~/.gemini/antigravity/scratch/serena`
- Installed binary (Python 3.13 isolated venv): `~/.gemini/config/venvs\serena\Scripts\serena.exe`
- Configured globally in `~/.gemini/config/mcp_config.json` with `--context antigravity --project-from-cwd --open-web-dashboard false`
- Remember: If Serena MCP tools are unavailable in a session, replicate the same token-saving discipline with `rg -n` / `grep` + bounded `StartLine`/`EndLine` reads.
