---
description: Anti-slop UI/UX craft discipline from heydamir/unslop — use on every UI, dashboard, landing page, or frontend build/review
always_on: true
---

# Unslop UI/UX Craft Discipline (Global)

Adapted from `heydamir/unslop` (Damir Sokolovsky, `@heydamir`, CC BY 4.0). Apply on every frontend, dashboard, app screen, or landing page so UI looks designed rather than AI-generated:

1. **Derive a Real Direction First**: Define Product, Character (concrete adjectives—never "clean, modern, sleek, minimal, premium"), World (material/tint), 1–2 rich content Moments, and 1 Signature detail.
2. **Ban AI Slop Tells**:
   - **Color/Surfaces**: No purple/violet-to-blue gradients, gradient text, colored glows (`shadow-[0_0_...]`), neon borders, radial color blobs behind content, or 10 shades of one hue. Keep app/dashboard surfaces on one quiet tinted neutral ramp, 3 text roles, 6–10% hairline borders, and 1 accent.
   - **Icons/Emoji**: Never use emojis as UI icons, nav markers, card headers, or status badges (`New ✨`, `👋`). Use one line-icon set (`16–18px`, `1.5` stroke) in text-role colors.
   - **Copy/Type**: No exclamation marks, greeting headlines (`Welcome back!`), hype words (`supercharge`, `seamless`, `unlock`, `AI-powered`), or trailing periods on labels/buttons. Use sentence case (no `UPPERCASE` tracked labels), weights `400/500/600`, `tabular-nums`, and realistic mock data.
   - **Spacing/Layout/Motion**: Everything on a `4px` scale (`4, 8, 12, 16, 20, 24, 32...`); aligned icon/label/number columns; nested radius (`inner = outer - padding`); no `animate-pulse`/`ping` on non-live items, `transition-all`, or `hover:scale` on cards.
3. **Full Audit & 9-Pass Workflow**: Load `~/.gemini/config/skills/unslop/SKILL.md` (`references/signs.md`, `tokens.md`, `visuals.md`, `rtl.md`) whenever designing, building, or polishing UI/UX.
