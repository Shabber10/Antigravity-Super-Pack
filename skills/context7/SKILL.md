---
name: context7
description: >-
  Fetch up-to-date, version-specific library and framework documentation via
  Context7 MCP (resolve-library-id, query-docs) or ctx7 CLI instead of relying
  on training data. Use whenever configuring, coding with, or debugging any
  external library, SDK, framework, or API.
---

# Context7 — Live Library Documentation

Source: `upstash/context7`. Configured globally in `~/.gemini/config/mcp_config.json` (`https://mcp.context7.com/mcp`).

## Stored References
- [context7-mcp-rule.md](./references/context7-mcp-rule.md) — Querying discipline
- [docs.md](./references/docs.md) — `ctx7` CLI usage
- [setup.md](./references/setup.md) — Client setup and optional API key notes

## MCP Workflow (Preferred)
1. Call `resolve-library-id` with `libraryName` and full question `query` (skip if exact `/org/project` ID is known).
2. Pick best match by exact name, source reputation, benchmark score, and matching `version`.
3. Call `query-docs` with `libraryId`, single-concept `query`, and optional `version`. Split multi-concept questions into separate `query-docs` calls (max 3 calls per question).

## CLI Fallback (When MCP Is Unavailable)
```powershell
npx ctx7@latest library <name> "<query>"
npx ctx7@latest docs <libraryId> "<query>"
```
Note: Library IDs require a leading `/` (e.g., `/vercel/next.js`, `/reactjs/react.dev`).
