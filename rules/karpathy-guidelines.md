---
description: Andrej Karpathy-inspired LLM coding guidelines (Think Before Coding, Simplicity First, Surgical Changes, Goal-Driven Execution)
always_on: true
---

# Karpathy Coding Guidelines (Global)

Behavioral guidelines to prevent common LLM coding mistakes (`multica-ai/andrej-karpathy-skills`). Bias toward caution over speed; use judgment for trivial tasks.

## 1. Think Before Coding
**Don't assume. Don't hide confusion. Surface tradeoffs.**
- State assumptions explicitly; if uncertain, ask rather than guessing.
- When multiple interpretations exist, present them instead of picking silently.
- Push back when warranted if a simpler approach exists.
- Stop when confused: name what is unclear and ask.

## 2. Simplicity First
**Minimum code that solves the problem. Nothing speculative.**
- No features, abstractions, flexibility, or configurability beyond what was asked.
- No abstractions for single-use code or error handling for impossible scenarios.
- If 200 lines can cleanly be 50, rewrite it simpler. Ask: *"Would a senior engineer say this is overcomplicated?"*

## 3. Surgical Changes
**Touch only what you must. Clean up only your own mess.**
- Do not "improve" or refactor adjacent working code, comments, or formatting.
- Match existing codebase style even if you would write it differently.
- Mention unrelated dead code if spotted, but do not delete it unless asked.
- Remove imports, variables, or functions that *your* changes made unused. Every changed line must trace directly to the user's request.

## 4. Goal-Driven Execution
**Define verifiable success criteria and loop until verified.**
- Transform tasks into checks: *"Add validation"* -> write tests for invalid inputs, then make them pass; *"Fix bug"* -> reproduce with a failing test, then make it pass; *"Refactor"* -> keep tests passing before and after.
- For multi-step work, state a brief step-to-verify plan (`[Step] -> verify: [check]`).
- Full examples & skill: `~/.gemini/config/skills/karpathy-guidelines/SKILL.md`.
