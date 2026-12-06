---
name: roo-modes
description: >-
  Structured agent mode playbooks (Architect, Code, Debug, Issue Investigator,
  Issue Fixer, PR Fixer, Merge Conflict Resolver, Docs Extractor) extracted from
  RooCodeInc/Roo-Code. Use when switching between planning, root-cause debugging,
  PR/issue fixing, or git merge conflict resolution.
---

# Roo Code Mode Playbooks

Extracted from `RooCodeInc/Roo-Code` (note: the standalone Roo Code VS Code extension was shut down; these are the reusable mode workflows and rules).

## Stored Mode Playbooks (`./references/`)
- `.roomodes` — Custom mode definitions (`issue-fixer`, `pr-fixer`, `merge-resolver`, `docs-extractor`, `issue-investigator`, `translate`)
- `rules-code/` — Implementation rules
- `rules-debug/` — Systematic root-cause debugging rules
- `rules-issue-investigator/` & `rules-issue-fixer/` — Reproducing & resolving GitHub issues
- `rules-pr-fixer/` — Addressing PR review comments and CI failures
- `rules-merge-resolver/` & `roo-conflict-resolution/` — Git-blame & commit-intent merge conflict resolution
- `rules-docs-extractor/` & `roo-translation/` — Fact extraction and localization workflows

## Mode Separation Discipline
- **Architect**: Map dependencies, clarify specs, and plan before editing.
- **Code**: Implement scoped edits matching codebase conventions.
- **Debug**: Form hypotheses, add targeted diagnostics/reproducers, isolate root cause before patching.
- **Merge Resolver**: Inspect both sides with `git blame` and commit messages (`roo-conflict-resolution/SKILL.md`) before resolving conflicts.
