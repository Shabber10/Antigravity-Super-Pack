# Contributing to Antigravity Super Pack

Contributions that make AI coding agents safer, faster, and more reliable are welcome!

## Guidelines
1. **Zero Secrets:** Never include API keys, tokens, passwords, `.env` files, or personal local paths (`C:\Users\...` or `/Users/...`).
2. **Cross-Platform:** Keep instructions and scripts compatible with both Windows (`install.ps1`) and macOS/Linux (`install.sh`).
3. **Verify Upstream Licenses:** If adding an external skill or MCP template, credit the upstream repository and its license in `README.md`.
4. **Test Before Opening a PR:**
   - Windows: `.\install.ps1 -Target antigravity -DryRun`
   - macOS/Linux: `bash -n install.sh`

## Adding a Skill
- Place new skills in `skills/<skill-name>/SKILL.md` with valid YAML frontmatter (`name` and `description`).
- Keep `SKILL.md` focused and concise so it respects agent context budgets.
