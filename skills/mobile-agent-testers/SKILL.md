---
name: mobile-agent-testers
description: >-
  Mobile app QA testing methodology, 24 device/accessibility/locale personas
  (10 Android, 10 iOS, 4 web), screen & accessibility inspection scripts
  (Android ADB, iOS, mobile web), repro/improvement briefs, and parallel GitHub
  Actions mobile fleet setup from pierridotite/mobile-agent-testers. Use
  whenever testing any Android, iOS, Flutter, React Native, Expo, KMP,
  Capacitor, MAUI, or mobile web app.
---

# Mobile Agent Testers — Mobile App QA Toolkit

Source: `pierridotite/mobile-agent-testers`. Combines local device/emulator testing workflows with optional parallel GitHub Actions execution.

## Assets Included
- [AGENT_BRIEF.md](./references/AGENT_BRIEF.md) — Core tester loop, rules, and `report.md` + `findings.json` format
- [personas.json](./references/personas.json) — 24 personas (10 Android, 10 iOS, 4 web) covering screen sizes, font scaling (`1.0` to `2.0` / `accessibility-extra-large`), dark mode, RTL (`ar-EG`), 14+ locales, color blindness, flaky network, and permission refusal
- Briefs in `./references/briefs/`:
  - [reproduce.md](./references/briefs/reproduce.md) — Strict bug reproduction (`yes` / `no` / `unclear` + crash logs)
  - [improve.md](./references/briefs/improve.md) — First-time UX walkthrough + top 7 prioritized improvements
  - [map.md](./references/briefs/map.md) — App screen/flow mapping
  - [repair.md](./references/briefs/repair.md) — Repairing broken flows/traces
- Scripts in `./scripts/`:
  - Android: `scripts/android/screen.py` (captures half-size PNG + element tree with tap centers + crash logs + `a11y.py` check), `scripts/android/type.py`, `scripts/android/crawl.py`
  - Accessibility & device state: `scripts/a11y.py` (flags unlabeled controls and touch targets `< 48 dp` Android / `< 44 pt` iOS), `scripts/color_filter.py`, `scripts/device_state.py`
  - Web mobile viewport: `scripts/web/screen.py`, `scripts/web/gesture.sh`, `scripts/web/type.py`
  - Replay & reporting: `scripts/ecr_trace.py`, `scripts/ecr_replay.py`, `scripts/dashboard.py`, `scripts/summarize.py`, `scripts/compare.py`, `scripts/build/detect.sh`
- Full docs in `./references/docs/` (`configuration.md`, `dashboard.md`, `replay.md`, `compare.md`, `cheaper-models.md`, `examples.md`, `faq.md`)

---

## Mode 1: Local Mobile App Testing (Emulator / Device / Mobile Web)

Whenever testing a mobile app locally, follow these rules from `AGENT_BRIEF.md` and `personas.json`:

1. **Observe After Every Action**: Capture screenshot + UI hierarchy before deciding the next tap (`python scripts/android/screen.py results/<persona> <NN>` when ADB is available, or inspect screenshots + UI dump). Never act blind.
2. **Test Across High-Signal Persona Dimensions** (adapt from `references/personas.json` to the app):
   - **Layout & Density**: Small screen (`Nexus 5` / `iPhone SE`), Tablet (`Pixel Tablet` / `iPad`), keyboard covering action buttons, notch/nav-bar overlap.
   - **Accessibility & Typography**: Large font (`font_scale: 1.3` and `2.0`, iOS `accessibility-extra-large`), missing TalkBack/VoiceOver labels, touch targets `< 48 dp` / `< 44 pt` (using `scripts/a11y.py`), dark-mode contrast, color-blindness (`deuteranopia`).
   - **Input & Edge Cases**: Special characters & Unicode (`İ`, `ş`, `ğ`, emoji, very long strings), empty/error states, flaky/offline network, permission denials, app background/relaunch persistence.
   - **Localization & RTL**: Right-to-left layout (`ar-EG`), truncated translations, untranslated strings.
3. **Verify Settings Persistence Properly**: Leave the settings screen back to the main screen and reopen before claiming a setting did or did not apply.
4. **Crash & Bug Reproduction**:
   - On Android crashes, capture `adb logcat -b crash -d | tail -40`.
   - Use `references/briefs/reproduce.md` when verifying a bug report (`yes` / `no` / `unclear` with screenshot evidence).
   - Never use real emails or credentials in tests (`success+<persona>@simulator.amazonses.com` or `<persona>@example.com`).
5. **Structured Output (`report.md` + `findings.json`)**:
   - Group issues most severe first (`blocker` / `major` / `minor` / `cosmetic`) with screenshot numbers, exact repro steps, actual vs expected result, and device/persona config.

---

## Mode 2: Parallel GitHub Actions Mobile Fleet (CI)

When setting up automated multi-device runs across GitHub Actions:
- **Runner & Cost Rules**: GitHub hosted runners are free only for **public** repos (macOS minutes count 10x in private repos). Keep batches to 6-10 personas if quota-constrained. Logs in public repos are public—the template encrypts artifacts (`setup.ps1` / `setup.sh` + `results_public.pem`). Never print or read credentials under `~/.mobile-agent-testers/`.
- **Setup**:
  ```powershell
  gh repo create <name> --public --template pierridotite/mobile-agent-testers --clone
  cd <name>; .\setup.ps1   # Run in user's own terminal
  ```
- **Run & Collect**:
  ```bash
  gh workflow run agent-testers.yml -f source_repo=<owner/app> -f app_id=<com.example.app> -f android_personas=anna,malik -f ios_personas=clara,jonas
  bash scripts/collect.sh <run_id>
  python scripts/dashboard.py runs/<run_id>
  ```
- See `references/docs/configuration.md` for `framework`, `build_args`, `block_hosts` (analytics/ads), `replay_path=true`, and custom briefs.
