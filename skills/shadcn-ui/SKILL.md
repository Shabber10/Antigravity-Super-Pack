---
name: shadcn-ui
description: >-
  Use the official shadcn/ui CLI and registry MCP (`npx shadcn@latest mcp`) to
  inspect, add, and update exact Radix + Tailwind UI components instead of
  guessing component markup or props. Pairs with `unslop` for visual craft.
---

# shadcn/ui Registry & MCP

Source: `shadcn-ui/ui` (`shadcn` CLI `4.23.1`).

## Commands (Project Root with `components.json`)
```powershell
npx shadcn@latest init
npx shadcn@latest add button card dialog table
npx shadcn@latest mcp init   # Configure project-scoped shadcn MCP in a web repo
```

## Workflow
1. Inspect existing `components.json` and `src/components/ui/` before adding new primitives.
2. Fetch exact component code via `shadcn add` or `shadcn mcp` instead of hand-writing outdated Radix/Tailwind wrappers.
3. Apply `unslop` (`unslop-ui-craft.md`) tokens/direction afterward so components match the product's neutral ramp, spacing, and typography rather than default template styling.
