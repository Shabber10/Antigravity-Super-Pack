---
description: Route mobile app testing tasks to mobile-agent-testers skill, personas, and accessibility/screenshot checks
always_on: true
---

# Mobile App Testing Standard (Global)

Whenever building, verifying, or testing a mobile app (Android, iOS, Flutter, React Native, Expo, Kotlin Multiplatform, Capacitor, .NET MAUI, or mobile web):
- Load the `mobile-agent-testers` skill (`~/.gemini/config/skills/mobile-agent-testers/SKILL.md`) and use its personas (`personas.json`), briefs (`AGENT_BRIEF.md`, `reproduce.md`, `improve.md`), and scripts (`android/screen.py`, `a11y.py`, `web/screen.py`, `dashboard.py`).
- Verify screenshots/UI hierarchy after every interactive action, check accessibility (`< 48 dp` / `< 44 pt` touch targets and unlabeled controls), large-font/dark-mode/keyboard/nav-bar overlap, state persistence across relaunch, and crash logs (`adb logcat -b crash -d`), and report findings with severity, repro steps, and actual vs expected results.
