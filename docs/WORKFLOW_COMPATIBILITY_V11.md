# SHUO Canvas V11 Workflow Compatibility

V11 validates representative application workflows by executing the recovered **original frontend JavaScript API modules** against the reconstructed Python backend on the original local port (`127.0.0.1:8777`).

## Result

- workflow steps: **32 / 32 passed**
- HTTP requests observed during replay: **50**
- HTTP 200 responses: **50 / 50**
- 404 / 501 / 503 during replay: **0**
- recovery fallback codes during replay: **0**

## Module results

| Module | Replay result | What was actually exercised |
|---|---:|---|
| Startup & Settings | 5/5 | runtime, API config, user settings, shortcuts, prompt presets |
| Project & Canvas | 3/3 | canvas graph save/load, list/rename/reload, delete |
| Project Package | 1/1 | `.aicpkg` binary staging and discard through original `projectPackageApi.js` |
| Assets | 6/6 | metadata save/list/delete, categories, thumbnail, derivatives, grid crop |
| Story Workspace | 2/2 | workspace persistence and real TXT document extraction |
| AI Image | 2/2 | Dreamina status and image submit/query orchestration |
| AI Video | 1/1 | Dreamina video queue submit/query orchestration |
| Media Processing | 6/6 | ffprobe metadata, first frame, storyboard frames, reverse, audio/video separation, Smart Clip |
| ComfyUI Protocol | 2/2 | original connection probe plus prompt/history proxy against a deterministic local mock |
| Person Replacement | 2/2 | workspace persistence and model-pack status |
| Outputs | 2/2 | binary output save and output listing |

## Important boundary

Passing AI Image / AI Video does **not** claim a live Dreamina account was used. V11 validates the recovered request, queue and response orchestration against the deterministic offline runner. Likewise, ComfyUI protocol validation uses a local deterministic mock. The external service/model boundary remains explicit rather than being fabricated.

Person-replacement ONNX inference still requires the recovered model pack to be present. The workspace, Smart Clip/media preparation, model-pack contract and inference preprocessing/postprocessing code are reconstructed, but missing model binaries are not invented.
