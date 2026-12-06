---
description: Unified project execution workflow combining GSD phases, Ralph iterative story loops, Roo mode discipline, and CodeRabbit pre-merge review
always_on: true
---

# Project Execution & Review Workflow (Global)

Apply across every project:

1. **Mode Clarity (Roo Modes)**: Separate *Architect/Plan* (clarify & design before edits) -> *Code* (scoped implementation) -> *Debug* (reproduce & isolate root cause before patching) -> *Review/Verify*.
2. **Spec-Driven Decomposition (GSD + Ralph Loop)**:
   - For new features or multi-file work, clarify scope first (`prd` skill for PRDs, `get-shit-done` for phased `discuss -> plan -> execute -> verify`).
   - Split large tasks into small, dependency-ordered, single-pass units with verifiable acceptance criteria (`prd.json` / `progress.txt` pattern via `ralph` skill) and consolidate reusable codebase patterns discovered along the way.
3. **CodeRabbit Pre-Merge Self-Review**: Before declaring work done, inspect the diff against `coderabbit-review` checks:
   - Single-responsibility cohesion and clear naming;
   - Public signature/caller consistency across the repo;
   - No swallowed errors, bare catches, or silent failure paths;
   - Security, input validation, and proportionate tests verified after the final edit.
4. **Skills Available**: Load `get-shit-done`, `prd`, `ralph`, `coderabbit-review`, or `roo-modes` on demand for templates, scripts, and `.coderabbit.yaml` packs.
