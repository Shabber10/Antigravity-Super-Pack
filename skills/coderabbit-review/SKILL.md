---
name: coderabbit-review
description: >-
  CodeRabbit pre-merge review checklists, custom review recipes, and
  language/framework .coderabbit.yaml templates from coderabbitai/awesome-coderabbit.
  Use before finishing any PR/feature, during code reviews, or when adding
  .coderabbit.yaml to a project.
---

# CodeRabbit Pre-Merge & PR Review Toolkit

Source: `coderabbitai/awesome-coderabbit`. Full config templates, custom recipes, and pre-merge check packs are stored in `./references/configs/` (plus `schema.v2.json`).

## Stored Assets
- **Pre-Merge Check Packs** (`./references/configs/pre-mergechecks/`):
  - `.coderabbit-quality.yaml` (module cohesion, public API contract consistency, direct module imports, failure-path robustness, Conventional Commits)
  - `.coderabbit-security.yaml` (injection, exposed secrets, BOLA/authz, dependency risk)
  - `.coderabbit-testing.yaml` (proportionate coverage, test isolation, validation evidence)
  - `.coderabbit-performance.yaml` (algorithmic complexity, N+1 queries, allocations, hot-path regressions)
  - `.coderabbit-pr-hygiene.yaml` (breaking changes, design context, stale docs)
  - Domain packs: `.coderabbit-multi-tenant-saas.yaml`, `.coderabbit-fintech.yaml`, `.coderabbit-health-tech.yaml`, `.coderabbit-data-privacy.yaml`, `.coderabbit-infrastructure.yaml`
- **Custom Recipes** (`./references/configs/custom-recipes/`): `a11y`, `api`, `cleanup`, `confidence`, `db`, `docs`, `env`, `imports`, `security`, `testing`
- **Language/Stack Configs** (`./references/configs/`): `typescript`, `javascript`, `react`, `python`, `django`, `go`, `rust`, `java`, `kotlin`, `cpp`, `flutter`, `nestjs`, `nuxt`, `monorepo`, `fullstack`, `starter`

## Pre-Merge Review Checklist (Run Before Reporting Done)
1. **Module Cohesion & Naming**: Single responsibility per module/function; no vague `Manager`/`Util`/`Handler` dumping grounds.
2. **API Contract & Import Hygiene**: Any signature/rename change updates every caller; prefer direct module imports over bloated barrels.
3. **Failure-Path Robustness**: No swallowed errors or bare catches; null-safe error access; typed/coded errors; top-level entry points exit non-zero on failure.
4. **Security & Privacy**: Parameterized queries, auth checks before data access, no hardcoded secrets/PII in logs, tenant isolation where applicable.
5. **Tests & PR Hygiene**: Proportionate tests run after final edit; docs/comments match behavior; Conventional Commit scope matches changed files.
6. **Generating `.coderabbit.yaml`**: Pick the matching stack template from `references/configs/` and start copied pre-merge checks in `warning` mode before promoting to `error`.
