---
name: agnes-video-generator
description: >-
  Generate free AI videos, multi-shot narrated stories with subtitles, digital
  anchors, poetry videos, and images using the local Agnes Video Generator
  (lcy362/agnes-video-generator) on localhost:8765 or video.lichuanyang.top.
  Use whenever the user asks to generate, create, or edit AI videos.
---

# Agnes Video Generator

Local repo cloned at: `~/.gemini/antigravity/scratch/agnes-video-generator`
Data root (default): `~/.agnes-video` (override with `AGNES_HOME` or `--home <dir>`).
Official browser version (zero-install): `https://video.lichuanyang.top`

## Stored References
- [api.md](./references/api.md) — Full REST endpoints, multi-reference-image slots, preview, artifacts, and curl examples
- [getting-started.md](./references/getting-started.md) — Setup, `AGNES_API_KEY` config, domain (`com` vs `cn`), Docker/npm/manual options
- [usage.md](./references/usage.md) — Task types, fast retry, long task mode, checkpoint resume
- [manual_mode_guide.md](./references/manual_mode_guide.md) — Pause checkpoints (`manifest.json`) for editing scenes/narration mid-run
- [features.md](./references/features.md) — Six pipelines and model capabilities
- [agent-operations.md](./references/agent-operations.md) — Agent workflow (Install -> Create -> Deliver -> Diagnose -> Fix)
- [.env.example](./references/.env.example) — Supported environment variables

## Quick Start (Local Service on `http://localhost:8765`)

1. **Check if already running**:
   ```powershell
   curl.exe -s http://localhost:8765/api/config
   ```
2. **Start if not running** (uses Node launcher with bundled `imageio-ffmpeg` + managed venv in `~/.agnes-video`):
   ```powershell
   node "~/.gemini/antigravity/scratch/agnes-video-generator\bin\cli.js" --detach --no-open
   ```
   (Or run `npx free-short-video --detach --no-open`, or `python server.py` inside a venv with `requirements.txt` + `ffmpeg`.)
3. **API Key**: Requires a free Agnes AI key from `https://platform.agnes-ai.com`. Never echo or commit the key. Ask the user to set `AGNES_API_KEY` in env or enter it in the Web UI / `POST /api/config`.
   - Note domain matching: global keys use `apihub.agnes-ai.com` (`com`); China keys use `api.agnes-ai.cn` (`cn`).

## Six Task Endpoints

| Task Type | Endpoint | Key Inputs |
|---|---|---|
| Single-shot clip (`simple`) | `POST /api/tasks/simple` | `prompt` (required), `mode` (`t2v`/`i2v`/`ti2vid`/`keyframes`), `duration` (`4/5/6/8/10/12`), `video_width`/`video_height` (default `1280x720`), `video_size` (`720P`/`1080P`/`1K`/`2K`), `reference_images`, `first_frame_image`/`last_frame_image` |
| Multi-shot story (`creative`) | `POST /api/tasks/creative` | `idea`, `video_width`/`video_height`, `scene_reference_images`, `style_images` |
| Manuscript video | `POST /api/tasks/manuscript` | `manuscript_text`, `character_images`, `style_images`, `reference_images` + `reference_images_map`, `link_shots`, `pause_for_scene_refs` |
| Digital anchor | `POST /api/tasks/anchor` | `anchor_reference_images` (up to 5) |
| Poetry video | `POST /api/tasks/poetry` | Poem text + scene/style refs |
| Simple image | `POST /api/image/generate` | Prompt + up to 5 `reference_images` |

## Poll, Retry, and Deliver
- **Poll progress** (no WebSocket): `GET /api/tasks/{task_id}` until `status=completed`.
- **Download video**: `GET /api/video/{task_id}` -> save and report absolute path, duration, and resolution.
- **Busy queue (`503 video_queue_full`)**: Trigger `POST /api/tasks/{id}/fast-retry` or `POST /api/tasks/{id}/long-task` (or configure defaults via `AGNES_LONG_TASK_ENABLED` / `AGNES_FAST_RETRY_PER_MINUTE`).
- **Portrait 9:16 note**: Known upstream 9:16 rotation defect on 2.5-series models; `16:9` and `3:4` are safe unless `AGNES_FIX_V25_PORTRAIT_ROTATION` is enabled.
