<div align="center">

# 🚀 Antigravity Super Pack

**Turn any AI coding agent into a disciplined, security-hardened, token-efficient senior engineer in 30 seconds.**

A complete, sanitized, portable bundle of **5,420 skills**, **10 core engineering rules**, **7 pre-wired MCP servers**, and **cross-platform installers** for **Antigravity**, **Claude Code**, **Codex**, **Cursor**, **OpenCode**, and **Gemini CLI**.

[![Validate Pack](https://github.com/Shabber10/Antigravity-Super-Pack/actions/workflows/validate.yml/badge.svg)](https://github.com/Shabber10/Antigravity-Super-Pack/actions/workflows/validate.yml)
[![Skills](https://img.shields.io/badge/Skills-5420-6366f1?style=for-the-badge)](./SKILLS_INDEX.md)
[![Rules](https://img.shields.io/badge/Core_Rules-10-10b981?style=for-the-badge)](./rules)
[![MCP Servers](https://img.shields.io/badge/MCP_Servers-7_Pre--Wired-f59e0b?style=for-the-badge)](./mcp/mcp_config.template.json)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](./LICENSE)
[![Platform](https://img.shields.io/badge/OS-Windows_%7C_macOS_%7C_Linux-334155?style=for-the-badge)](#-quick-start-30-seconds)

_Zero personal secrets • Zero `config.json` state • Zero hardcoded user paths • Automatic config backups_

<br/>

<img src="./assets/demo-preview.svg" alt="Antigravity Super Pack Installer Preview" width="800"/>

</div>

---

<!-- DEMO_START -->
## 🎬 Demo

![Demo](assets/demo.gif)

> [Watch HD Video (MP4)](assets/demo.mp4)
<!-- DEMO_END -->

## 🔍 Verify & Compare (Before vs. After Installing)

After installing **Antigravity Super Pack** and starting a new AI session, paste this prompt into your agent to see a full **Before vs. After** breakdown of everything that changed:

```text
Compare my previous AI setup with my current Antigravity Super Pack setup and give me a measurable Before vs. After scorecard (including percentages):
1. Check my config directory (e.g., ~/.gemini/config, ~/.claude, ~/.codex, or ~/.cursor) for any `.bak-*` backup files and diff them against the active `mcp_config.json`, `GEMINI.md` / `AGENTS.md`, `rules/`, `skills/`, and `plugins/` folders. If no `.bak-*` backups exist, use a default blank setup (0 rules, 0 skills, 0 MCPs, 0 plugins) as the "Before Pack" baseline (and note any pre-existing/extra local items separately).
2. Calculate exact installed coverage percentages (rules active vs. 10 pack rules, skills active vs. 5,420 pack skills, core MCP servers active vs. 7 core pack MCPs, optional MCPs active vs. 8 optional pack MCPs, and plugins active vs. 2 pack plugins) and show a Before vs. After table with % changes.
3. Score my setup (0% to 100%) across 5 dimensions — Anti-Hallucination, Security Guardrails, Token Efficiency, Semantic/Tool Capability, and Verification Rigor — clearly separating exact measured counts from estimated impact.
4. Estimate my **Token Consumption Impact (%)**: show the small startup context overhead vs. estimated **% reduction in total token consumption** during multi-step coding/debugging sessions (from bounded `StartLine`/`EndLine` reads, Context Mode output compression, Serena / codebase-memory-mcp / Trail-Code symbol & graph lookups, and parallel tool batching), clearly marked as estimates.
```

---

## ✨ Why Antigravity Super Pack?

Most AI coding setups start blank—meaning your agent guesses APIs, dumps huge logs into context, forgets verification, and skips security checks. **Antigravity Super Pack** installs a battle-tested engineering operating system in one command:

| Pillar                            | What It Solves                                       | How It Works                                                                                               |
| --------------------------------- | ---------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| 🛡️ **Zero Hallucination**         | Agents inventing non-existent packages or APIs       | Enforces manifest checks, live docs via **Context7**, and mandatory post-edit build/test verification      |
| ⚡ **Token & Context Efficiency** | Context window bloat and wasted roundtrips           | Bounded `StartLine`/`EndLine` reads, parallel tool batching, and **Context Mode** SQLite FTS5 compression  |
| 🔒 **Security Hardened**          | Leaked secrets, path traversal, and prompt injection | **AgentShield** guardrails + deterministic **Semgrep** SAST scanning across 30+ languages                  |
| 🔌 **Cross-Agent Portable**       | Maintaining separate configs for every IDE/CLI       | Single source of truth (`GEMINI.md`, `AGENTS.md`, `rules/`, `skills/`, `mcp/`) with one-command installers |

---

## 🏗️ How It Works

```mermaid
flowchart LR
    Pack["Antigravity Super Pack"] --> Installer["install.ps1 / install.sh"]
    Installer --> Rules["10 Core Rules + GEMINI.md / AGENTS.md"]
    Installer --> Skills["5,420 Curated Skills"]
    Installer --> MCP["7 Pre-Wired MCP Servers"]
    Installer --> Targets["Antigravity · Claude Code · Codex · Cursor"]
```

---

## ⚡ Quick Start (30 Seconds)

### 1. Clone the Repository

```bash
git clone https://github.com/Shabber10/Antigravity-Super-Pack.git
cd Antigravity-Super-Pack
```

### 2. Run the Installer

#### Windows (PowerShell)

```powershell
# Preview changes safely without modifying anything
.\install.ps1 -Target antigravity -DryRun

# Install rules, skills, plugins, and merge MCP config for Antigravity
.\install.ps1

# Install + set up isolated Python venvs (Serena, Spec-Kit, Gravitas, Semgrep)
# and global npm CLIs/MCPs (AgentShield, Context Mode, QMD, Repomix, Playwright MCP, etc.)
.\install.ps1 -Target antigravity -WithTools

# Or install into Claude Code, Codex, Cursor, or all targets at once
.\install.ps1 -Target claude
.\install.ps1 -Target codex
.\install.ps1 -Target cursor
.\install.ps1 -Target all -WithTools
```

#### macOS / Linux (Bash)

```bash
chmod +x install.sh
./install.sh --target antigravity --with-tools
# Supported targets: antigravity | claude | codex | cursor | all
```

> **Tip:** Start a new AI session after installing so the updated rules, skills, and MCP servers load. Existing configs are automatically backed up with a `.bak-<timestamp>` suffix before merging.

---

## 📦 What's Inside

### 1. Core Engineering Rules (`rules/` + `GEMINI.md` + `AGENTS.md`)

- **`GEMINI.md` / `AGENTS.md`** — Unified super-agent standards (also bundled as `AGENTS.md` for non-Antigravity agents).
- **`rules/anti-hallucination.md`** — Verify dependencies in manifests, never guess APIs, inspect diagnostics after edits.
- **`rules/agent-shield-security.md`** — Secret protection, MCP path boundaries, and prompt-injection defense.
- **`rules/token-efficiency.md`** — Bounded file reads, parallel batching, memory-lease invalidation, and strategic compaction.
- **`rules/gravitas-reliability.md`** — Ground before mutating, stay strictly in scope, require verification evidence, no blind retries.
- **`rules/karpathy-guidelines.md`** — Think before coding, simplicity first, surgical diffs, goal-driven verification.
- **`rules/project-workflow.md`** — Roo modes + GSD/Ralph decomposition + CodeRabbit pre-merge review.
- **`rules/unslop-ui-craft.md`** — Product-specific UI direction and elimination of generic AI-slop patterns.
- **`rules/mobile-testing.md`** — Route mobile QA workflows to `mobile-agent-testers`.
- **`rules/artifacts-and-tools.md`** — Architecture diagrams (`archify`), live docs (`context7`), symbol lookup (`serena`), output compression (`context-mode`), local search (`qmd`), and SAST (`semgrep`).
- **`rules/global-skills-and-3tier-optin.md`** — Proactively apply all global skills, MCPs, and specialist agents across every project, while keeping 3-tier delegation (`OpenCode` / `Nemotron` / `Freefall`) strictly opt-in.

---

### 2. 5,420 Curated Skills (`skills/`)

> 📖 **[Browse the full searchable Skills Index (all 5,420 skills) →](./SKILLS_INDEX.md)**

Combines the **ECC (Everything Claude Code)** catalog with top open-source agent skills across software engineering, security, UI/UX, DevOps, and research:

| Category                              | Highlighted Skills                                                                                                                                                                                                                                                                     | Upstream Sources                                                                                                                                                                                                                          |
| ------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Reliability & Checkpoints**         | `gravitas`, `gravitas-highstakes`, `gravitas-security`, `gravitas-perf`, `gravitas-python`, `gravitas-typescript`, `karpathy-guidelines`                                                                                                                                               | `udaysharmadev/Gravitas`, `multica-ai/andrej-karpathy-skills`                                                                                                                                                                             |
| **Specs, PRDs & Workflows**           | `spec-kit`, `get-shit-done`, `prd`, `ralph`, `roo-modes`, `para-memory-files`                                                                                                                                                                                                          | `github/spec-kit`, `alfredoperez/speckit-companion`, `gsd-build/get-shit-done`, `snarktank/ralph`, `RooCodeInc/Roo-Code`, `paperclipai/paperclip`                                                                                         |
| **Code Review, Security & QA**        | `coderabbit-review`, `simplify-codebase`, `test-value`, `qa-acceptance`, `semgrep-security`, `agent-shield`, `blind-llm-agents`                                                                                                                                                        | `coderabbitai/awesome-coderabbit`, `tt-a1i/archify`, `paperclipai/paperclip`, `semgrep/semgrep`, `affaan-m/agentshield`, `qybaihe/bla`                                                                                                    |
| **UI/UX, React, Diagrams & Video**    | `unslop`, `ui-ux-pro-max`, `shadcn-ui`, `wireframe`, `design-critique`, `archify`, `archify-pr`, `vercel-react-best-practices`, `web-design-guidelines`, `vercel-composition-patterns`, `vercel-react-native-skills`, `vercel-optimize`, `writing-guidelines`, `agnes-video-generator` | `heydamir/unslop`, `nextlevelbuilder/ui-ux-pro-max-skill`, `shadcn-ui/ui`, `paperclipai/paperclip`, `tt-a1i/archify`, `vercel-labs/agent-skills`, `lcy362/agnes-video-generator`                                                          |
| **Live Docs, Symbols, Search & QA**   | `context7`, `serena`, `context-mode`, `qmd`, `repomix-explorer`, `agent-browser`, `mobile-agent-testers`, `free-for-dev`, `claude-mem`, `paperclip`                                                                                                                                    | `upstash/context7`, `oraios/serena`, `mksglu/context-mode`, `tobi/qmd`, `yamadashy/repomix`, `vercel-labs/agent-browser`, `pierridotite/mobile-agent-testers`, `ripienaar/free-for-dev`, `thedotmack/claude-mem`, `paperclipai/paperclip` |
| **Agent Personas, Video & Discovery** | `agency-*` (283 specialist personas), `find-skills`, `ai-video-gen`, `remotion-video`, `hyperframes`                                                                                                                                                                                   | `msitarzewski/agency-agents`, `vercel-labs/skills`, `OpenMontageInc/OpenMontage`, `benjaminasterA/antigravity-awesome-skills`, `ComposioHQ/awesome-claude-skills`, `sickn33/agentic-awesome-skills`                                       |

---

### 3. Pre-Wired MCP Servers (`mcp/`)

`mcp/mcp_config.template.json` is automatically resolved and merged into your target IDE/CLI config:

| Server                    | Purpose                                                                    |
| ------------------------- | -------------------------------------------------------------------------- |
| **`context7`**            | Fetch up-to-date, version-specific library & framework documentation       |
| **`serena`**              | Semantic LSP symbol lookup, reference tracing, and surgical symbol editing |
| **`context-mode`**        | Local SQLite FTS5/BM25 sandboxing to keep massive outputs out of context   |
| **`qmd`**                 | Hybrid BM25 + vector search across local Markdown docs and PARA memory     |
| **`sequential-thinking`** | Structured step-by-step reasoning scratchpad for complex debugging         |
| **`playwright`**          | Accessibility-tree browser automation and E2E verification                 |
| **`semgrep`**             | Deterministic static security analysis (SAST) across 30+ languages         |

Also includes **`mcp/mcp_config.optional.json`** (and [`.env.example`](./.env.example)) with ready-to-use templates for `shadcn`, `claude-mem`, `github`, `postgres`, `memory`, `fetch`, `trail` (`trailhq/Trail-Code`), and `codebase-memory-mcp` (`DeusData/codebase-memory-mcp`).

---

### 4. Plugins (`plugins/`)

- **`plugins/ecc/`** — ECC helper shim (`node.bat`, `node.cmd`).
- **`plugins/gravitas-antigravity-optional/`** — Optional native Antigravity hook enforcement (`PreToolUse`, `PostToolUse`, `PostInvocation`, `Stop`). Not enabled by default since it fails closed unless `.gravitas/sessions/.../contract.json` is initialized. Install manually when needed:
  ```bash
  agy plugin install "./plugins/gravitas-antigravity-optional"
  ```

---

## 🤝 Contributing & Support

- Found a useful skill or rule improvement? Check out [CONTRIBUTING.md](./CONTRIBUTING.md) and open a Pull Request!
- If this pack saves you hours of setup and tokens, **consider giving it a ⭐ Star** so other developers can find it too.

---

## 📄 License & Upstream Credits

This repository is released under the [MIT License](./LICENSE). All bundled upstream skills, plugins, and tools remain under their respective open-source licenses (`MIT`, `Apache-2.0`, `ELv2` for `context-mode`, `GPL-3.0-or-later` for `Serena`, `CC BY 4.0` for `unslop` by `@heydamir`, `LGPL-2.1` for `Semgrep`).
