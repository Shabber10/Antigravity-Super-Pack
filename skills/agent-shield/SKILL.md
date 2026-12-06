---
name: agent-shield
description: Audits and enforces AI agent security, secret protection, MCP tool boundaries, and configuration integrity using AgentShield standards.
metadata:
  origin: Affaan Mustafa / AgentShield & ECC Security Suite
---

# AgentShield Security Audit Skill

Use this skill when auditing repository configurations, reviewing tool permissions, preventing credential leaks, or verifying that agent rules and MCP integrations are safe from injection.

---

## 1. Capabilities

1. **Config Security Scanning**: Inspects `.gemini`, `.claude`, `.cursor`, and `.vscode` configurations for insecure command permissions or exposed credentials.
2. **MCP Tool Verification**: Audits Model Context Protocol server declarations to prevent path traversal or uncontrolled code execution.
3. **Secret Redaction Check**: Verifies that `.env` files are in `.gitignore` and that no live API keys exist in git tracking.
4. **Prompt Injection Hardening**: Ensures system prompts reject instruction overrides originating from untrusted web pages or external API responses.

---

## 2. CLI Execution

To run a full AgentShield security scan on the current project:
```bash
agentshield scan
```

To continuously watch configurations for regressions during active development:
```bash
agentshield watch
```

To generate a secure baseline configuration:
```bash
agentshield init
```
