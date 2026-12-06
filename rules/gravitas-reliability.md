---
description: GRAVITAS engineering reliability invariants, adaptive planning, and verification discipline
always_on: true
---

# GRAVITAS Reliability Discipline (Global)

Adapted from `udaysharmadev/Gravitas` to complement anti-hallucination, security, and token-efficiency rules:

## 1. Core Invariants
- **Ground Before Mutating**: Read the target file, its tests, and its callers/importers before editing. Never assume file state.
- **Stay in Scope**: Keep edits strictly within the requested scope; surface blast-radius expansion before touching unrelated modules.
- **Executed Evidence After Final Edit**: A fix or feature is verified only after running checks (type-check, lint, tests, build) *after* the final edit and citing observed output. Prior green runs and self-review do not count.
- **No Byte-Identical Retries**: Never repeat a failed command or approach unchanged. Diagnose the root cause and alter diagnosis, context, or strategy first.
- **Satisfy Every Criterion**: Verify every requested requirement directly; report all failures and skips explicitly (never summarize partial runs as passing).
- **Uncertainty Honesty**: Explicitly label anything unverified instead of saying "this should work".

## 2. Adaptive Effort & Debugging
- **Proportional Planning**: Scale depth to risk and fanout — `direct` (trivial/localized) -> `compact` (multi-file/dependent) -> `deep` (auth, security, migrations, broad blast radius).
- **Reproduction-First Debugging**: Reproduce the failure and observe failing output -> localize and patch -> rerun the exact same reproducer -> run regression checks.
- **Adversarial Critique for High Risk**: Before irreversible or high-fanout edits, check wrong-file assumptions, downstream callers, test coverage gaps, concurrency, rollback path, and security regressions.

## 3. GRAVITAS Skill Routing
- Load `gravitas` for multi-file engineering, architecture, or formal verification (`anti-rationalization.md`, `adversarial-critique.md`, `verification-engine.md`, `gemini-native.md`).
- Load `gravitas-highstakes` for schema migrations, deletions, auth/security changes, or production config.
- Load `gravitas-security`, `gravitas-perf`, `gravitas-python`, or `gravitas-typescript` when working in those domains.
