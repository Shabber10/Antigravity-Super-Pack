---
name: get-shit-done
description: >-
  Spec-driven multi-phase project workflow from gsd-build/get-shit-done
  (discuss -> plan -> execute -> verify -> code-review -> ship) with SPIDR
  story splitting, TDD gates, and codebase mapping. Use for building projects,
  new milestones, phased roadmaps, or structured feature execution.
---

# Get Shit Done (GSD) — Spec-Driven Project Execution

Adapted from `gsd-build/get-shit-done` (upstream active continuation: `open-gsd/gsd-core`).

## Stored Assets
- **Workflows** (`./references/workflows/`): `new-project.md`, `map-codebase.md`, `discuss-phase.md`, `plan-phase.md`, `execute-phase.md`, `verify-work.md`, `verify-phase.md`, `code-review.md`, `code-review-fix.md`, `quick.md`, `debug.md`, `ship.md`, `ui-phase.md`, `ui-review.md`
- **Guides** (`./references/guides/`): `spidr-splitting.md`, `tdd.md`, `gates.md`, `checkpoints.md`, `universal-anti-patterns.md`, `verification-patterns.md`, `thinking-models-*.md`, `debugger-philosophy.md`, `context-budget.md`
- **Templates** (`./references/templates/`) and **Specialist Role Prompts** (`./references/agents/`)

## Core Lifecycle
1. **Map / New Project** (`map-codebase.md`, `new-project.md`): Understand existing architecture/conventions or establish project goals, scope, and roadmap.
2. **Discuss Phase** (`discuss-phase.md`): Surface assumptions, constraints, and edge cases before planning.
3. **Plan Phase** (`plan-phase.md` + `spidr-splitting.md`): Break work into small, independent, dependency-ordered plans with explicit verification steps (`gates.md`).
4. **Execute Phase** (`execute-phase.md` + `tdd.md`): Implement wave by wave; use `quick.md` for small standalone fixes.
5. **Verify & Review** (`verify-work.md`, `code-review.md`, `ui-review.md`): Verify acceptance criteria with executed checks, review diffs, then `ship.md`.
