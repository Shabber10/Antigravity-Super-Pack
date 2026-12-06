---
name: spec-kit
description: >-
  Spec-Driven Development (SDD) workflow combining github/spec-kit templates &
  PowerShell helpers with alfredoperez/speckit-companion step skills
  (constitution -> specify -> clarify -> plan -> tasks -> analyze -> checklist ->
  implement -> converge). Use when building projects or features from formal
  specifications with reviewable artifacts.
---

# Spec Kit + SpecKit Companion — Spec-Driven Development

Combines `github/spec-kit` (`spec-driven.md`, templates, PowerShell scripts) and `alfredoperez/speckit-companion` (step workflows, reviewable spec artifacts).

## Stored Assets (Load Only the Step Needed)
- **Methodology**: [references/spec-driven.md](./references/spec-driven.md)
- **Templates** (`./references/templates/`): `constitution-template.md`, `spec-template.md`, `plan-template.md`, `tasks-template.md`, `checklist-template.md`
- **PowerShell Helpers** (`./scripts/powershell/`): `create-new-feature.ps1`, `setup-plan.ps1`, `setup-tasks.ps1`, `check-prerequisites.ps1`, `resolve-template.ps1`
- **Step Workflows** (`./references/commands/`):
  - `speckit-constitution.md` — Define project engineering principles once
  - `speckit-specify.md` — Turn feature prompt into structured `spec.md` with Given/When/Then scenarios
  - `speckit-clarify.md` — Surface ambiguities and edge cases before planning
  - `speckit-plan.md` — Produce architecture, data model, contracts, and implementation plan
  - `speckit-tasks.md` & `speckit-taskstoissues.md` — Derive dependency-ordered, parallelizable `[P]` tasks
  - `speckit-analyze.md` & `speckit-checklist.md` — Cross-check consistency and readiness gates
  - `speckit-implement.md` & `speckit-converge.md` — Execute tasks and verify spec-to-implementation convergence

## Core Workflow
1. Create or check project constitution (`constitution-template.md`).
2. Write the spec artifact (`spec.md`), clarify ambiguities, and let the user review before coding.
3. Generate `plan.md` + `tasks.md`, review diffs/decisions, implement in small steps, and verify convergence (`speckit-converge.md`).
4. CLI installed in isolated venv: `~/.gemini/config/venvs\speckit\Scripts\specify.exe` (e.g. `specify init . --here`).
5. Optional VS Code UI Companion: `code --install-extension alfredoperez.speckit-companion`.
