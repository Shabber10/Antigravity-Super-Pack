---
description: Proactively use all installed global skills, MCPs, and specialist agents across every project, while keeping 3-tier delegation (OpenCode/Nemotron/Freefall) strictly opt-in
always_on: true
---

# Global Skills, Agents & Opt-In 3-Tier Delegation

1. **Global Skills & Specialist Agents (Always Available)**:
   - Apply all installed global rules, MCP servers (`context7`, `serena`, `codebase-memory-mcp`, `trail`, `context-mode`, `qmd`, `semgrep`, `playwright`), and skills (`~/.gemini/config/skills/`) proactively across every project whenever relevant to the task.
   - Load matching specialist skills (`agency-*`, `unslop`, `ui-ux-pro-max`, `shadcn-ui`, `vercel-react-best-practices`, `reverse-api-engineer`, `find-skills`, etc.) on demand via progressive disclosure before implementing, reviewing, or verifying.
   - For websites/web apps, follow the senior 4-stage pipeline: Architecture/Spec → `unslop` + `shadcn-ui` + `context7` implementation → `playwright`/browser visual & accessibility QA → `semgrep` + build/test verification.

2. **3-Tier Delegation (Opt-In Only)**:
   - **Do NOT** automatically delegate tasks to the 3-tier setup (**OpenCode + NVIDIA Nemotron** / **Freefall**) by default.
   - **Only** activate 3-tier delegation when the user explicitly requests it (e.g., *"use 3-tier"*, *"use opencode"*, *"delegate to nemotron"*, or *"use freefall"*).
   - When explicitly requested:
     - **Antigravity (Monitor/Architect):** Writes bounded briefs, reviews diffs, runs final build/test verification, and directs fixes.
     - **OpenCode (`opencode run --pure --auto`):** Executes heavy multi-file coding/refactoring (use `nvidia/nvidia/nemotron-3.5-lightning-30b-a3b` for fast multi-step tool loops, or `nvidia/nvidia/nemotron-3-ultra-550b-a55b` for deep single-step reasoning).
     - **Freefall:** Handles requested OS-level Windows GUI/voice automation.
