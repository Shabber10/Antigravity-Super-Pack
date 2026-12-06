---
description: Enforce artifact-backed review, live Context7 docs, symbol-first token saving, SAST security, and progressive skill loading
always_on: true
---

# Artifacts, Live Docs & Token-Saving Workflow (Global)

1. **Reviewable Artifacts (Never Trust Blindly)**: For non-trivial specs, plans, refactors, or UI builds, produce clear reviewable artifacts (spec/plan, diff summary, test/lint evidence, visual preview, or interactive HTML diagrams/explainers via `archify` / `archify-pr`) and wait for confirmation on irreversible or ambiguous decisions.
2. **Live Docs & UI Primitives (Context7 + shadcn)**: When writing or debugging code using external libraries, frameworks, SDKs, or APIs, fetch current version-specific docs via `context7` MCP (or `ctx7` CLI) instead of guessing. For Tailwind/Radix UI primitives, check `shadcn-ui` (`shadcn`) and `ui-ux-pro-max` alongside `unslop`.
3. **Token Saving & Local Search (Serena + Context Mode + QMD + Repomix)**:
   - Prefer symbol lookup (`serena` MCP) or `rg`/bounded `StartLine`/`EndLine` reads over dumping whole files; use `context-mode` for heavy logs/web dumps, `qmd` for local Markdown/PARA memory search, and `repomix-explorer` for unfamiliar repo overviews.
   - Keep instructions focused: load detailed `references/` inside skills only when needed; use `simplify-codebase` for complexity cuts and `test-value` when auditing tests.
4. **Security & Browser Verification (`semgrep` + `agentshield` + `playwright`/`agent-browser`)**:
   - Run `semgrep-security` (`semgrep`) on security-sensitive code and `agentshield scan` on agent config changes; use `playwright` MCP or `agent-browser` when scripted web/Electron verification is needed.
