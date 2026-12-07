---
description: Global token efficiency, context compression, and prompt accuracy standards
always_on: true
---

# Token Efficiency & Context Optimization Rules (Global)

These rules are strictly enforced across all projects, sessions, and tasks to maximize prompt accuracy while minimizing token consumption:

## 1. Zero Context Bloat & Bounded Reads
- **Surgical Line Ranges**: Never read or dump entire files (100+ lines) into context when inspecting or modifying specific functions. Always specify `StartLine` and `EndLine`.
- **Targeted Tool Output**: Avoid running commands that dump massive raw logs into the conversation transcript. Grep, filter, or pipe commands to isolate relevant error lines or status codes.
- **AST-Aware Diffs**: Never rewrite whole files blindly. Use precise string or block replacements that preserve surrounding architecture with minimal diff tokens.

## 2. Reversible Context Compression (CCR Pattern)
- **High-Density Summaries**: When processing large JSON payloads, database dumps, or terminal traces, summarize structured data into condensed representations rather than printing raw arrays.
- **On-Demand Retrieval**: Retain pointers or file paths to large datasets so the agent can inspect full raw details on-demand if a sub-task requires it, rather than carrying the entire payload across subsequent conversation turns.

## 3. Parallel Batching & Single-Turn Execution
- **Eliminate Conversation Roundtrip Bloat**: In agentic AI, every single turn re-sends the entire past transcript. Never execute one search or file read per turn.
- **Batch Independent Operations**: Issue all independent reads, edits, and terminal checks simultaneously in a single turn. Chain dependent commands with `;` (PowerShell) or `&&` (Bash).

## 4. Memory Lease & Fact Invalidation (Tejas Chopra Invalidation Pattern)
- **Evict Stale Hypotheses**: Once a bug diagnosis or fix is confirmed, treat intermediate debug logs, discarded stack traces, and exploratory errors as expired leases.
- **Clean State Focus**: Only carry forward verified truths, active file paths, and current status. Do not re-analyze resolved problems.

## 5. Proactive Context Compaction
- **Recommend `/compact`**: When a session reaches major milestones (feature completion, build success, APK installation, bug resolution), suggest `/compact` to free context space while preserving architectural decisions.
- **Cost-Aware Model Routing**: For trivial tasks, script executions, or syntax checks, route to lightweight models (`flash_lite` / `flash`), reserving heavy models (`pro`) for complex multi-system reasoning.
- **Tool & MCP Schema Pruning**: Disable unused MCP servers, plugins, and tools when not needed (mirroring `CapabilitiesConfig.enabled_tools` / `disabled_tools`) so the model spends zero tokens reading irrelevant tool definitions.

## 6. Anti-Thrashing & Persistent Workspaces (Zero Context Churn)
- **No Clone-Delete-Reclone Cycles**: Never delete and re-clone actively used repositories between tasks. Keep persistent clones in a dedicated GitHub workspace directory and run `git pull` for incremental updates.
- **Direct API Edits for Single-File Tweaks**: For isolated single-file updates (e.g., `README.md`, config, metadata), update directly via API or existing local clone instead of cloning an entire repository.
- **Flag Wasteful Teardown Early**: If a requested action would cause redundant setup/teardown thrashing or context churn, warn the user upfront and propose the incremental alternative before executing.
