---
name: token-optimization
description: Optimizes AI prompt accuracy, context window capacity, and token efficiency using Headroom compression techniques, memory lease invalidation, bounded tool execution, and strategic compaction.
metadata:
  origin: Tejas Chopra / Headroom & Antigravity Optimization Suite
---

# Token Optimization & Context Compression Skill

Use this skill when you need to reduce token consumption, prevent context bloat, accelerate AI agent execution, or maintain razor-sharp prompt accuracy across long coding sessions.

---

## 1. Core Principles: The Headroom Compression Model

Based on Tejas Chopra's **Headroom** architecture (`headroomlabs-ai/headroom`):

### A. Reversible Context Compression (CCR - Content-Compressed Retrieval)
- **Do Not Discard; Compress & Reference**: Instead of keeping 5,000 lines of terminal logs or JSON payloads in context, store full raw output in a local scratch file and keep only a 5-10 line high-density summary in the active prompt.
- **On-Demand Retrieval**: Provide the agent with the pointer (e.g. `file:///.../output.txt`) so it can read specific slices only if a specific sub-task requires deeper details.
- **AST-Aware Code Slices**: When analyzing source code, inspect targeted symbol definitions, interfaces, and methods rather than reading the entire file top-to-bottom.

### B. SmartCrusher for Structured Data
- When dealing with large database tables, JSON arrays, or API manifests:
  - Collapse repeating structures into schema summaries + sample items.
  - Drop null/default fields from payloads.
  - Reduces tokens by **60%–95%** on database queries and API inspections.

### C. Cache Alignment
- Stabilize dynamic values (random IDs, floating timestamps) at the prefix of prompts so provider-level KV caching (Google Gemini, Anthropic, OpenAI) hits at 90%+ efficiency, cutting billable input tokens.

---

## 2. Memory Lease & Fact Invalidation (Chopra Invalidation Pattern)

In long-running sessions, intermediate debugging theories quickly pollute context and cause hallucination or degraded accuracy:

1. **Lease-Based Knowledge**: Every exploratory theory or temporary debug error has a short lease.
2. **Eviction on Resolution**: Once an issue is solved and confirmed, mark all intermediate error traces and superseded diffs as **invalidated**.
3. **Carry Forward Only Grounded Truths**:
   - Active files modified.
   - Verified test results or endpoints.
   - Next concrete step.

---

## 3. Antigravity-Native Token Minimization Workflows

### A. Single-Turn Batching (Zero Transcript Duplication)
In agent chat architectures, every roundtrip re-sends the complete conversation history.
- **Anti-pattern**: 1 turn to search -> 1 turn to read file A -> 1 turn to read file B -> 1 turn to write file A -> 1 turn to write file B (5 full transcript re-transmissions).
- **Optimal Pattern**: Batch all independent searches, reads, and writes into **1 turn**.
- **PowerShell / Bash Chaining**: Combine commands using `;` or `&&` so execution, validation, and diff checks happen in one command.

### B. Bounded Tool Slicing
- Never call `read_file` without `StartLine` and `EndLine` unless the file is known to be under 100 lines.
- Pipe shell commands to `Select-Object -First N`, `grep`, or `Select-String` to avoid printing thousands of lines into the transcript.

### C. Strategic Compaction (`/compact`)
- Trigger context compaction at natural phase milestones:
  - Phase 1: Research & Discovery -> `/compact`
  - Phase 2: Implementation & Tests -> `/compact`
  - Phase 3: Final Deployment
- This drops dead logs while retaining architectural decisions.

### D. Model Routing
- **Trivial lookups, syntax checks, test runs**: Route to `flash_lite` or `flash` subagents (10x-20x cheaper).
- **Core multi-file architecture, logic, and diff review**: Keep on your primary reasoning model (`pro`).

---

## 4. Headroom CLI & Proxy Commands

When `headroom-ai` is installed locally:
- **Run local compression proxy**:
  ```bash
  headroom proxy --port 8787
  ```
- **Inspect token breakdown (Tokview)**:
  ```bash
  headroom stats --session
  ```
- **Evaluate compression accuracy**:
  ```bash
  python -m headroom.evals
  ```
