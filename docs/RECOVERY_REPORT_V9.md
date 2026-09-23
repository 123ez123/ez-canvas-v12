# SHUO Canvas Source Recovery V9

## Stage goal

V9 focuses on the infrastructure required for the recovered application to behave like a real project-based Web/local application rather than a collection of reconstructed AI endpoints. The main targets are Projects, Assets, Output Files, User Settings, Smart Clip, and the media path semantics used by person replacement.

The original `source/` tree and the preserved Nuitka `runtime/backend/aicanvas-backend` are retained byte-for-byte. New work is isolated under `compat_server_v9/`, `forensics/backend/reconstructed_behavior_v9/`, and V9 documentation.

## Current engineering recovery estimate

These values estimate maintainable source equivalence rather than byte recovery:

| Area | V9 estimate |
|---|---:|
| Published DMG/application contents preserved | 99–100% |
| Frontend / Electron / API maintainability | 88–92% |
| UI / resources / configuration | 95–100% |
| Backend module/API/function structure | 96–98% |
| Backend signatures / variable evidence | 84–90% |
| Backend readable/executable function-body replacement | 68–75% |
| Key local backend HTTP workflow compatibility | 88–93% |
| **Overall source-equivalent recovery** | **85–88%** |

Working midpoint: **~87%**.

V9 raises the estimate mainly because project persistence, asset/output storage, and the Smart Clip/person-replacement workflow are now executable through the recovered original frontend rather than existing only as static reverse-engineering evidence.

## Project and persistence compatibility

`compat_server_v9/persistence_v9.py` reconstructs the high-confidence behavior surface corresponding to the shipped `JsonFileRouteService` and selected media-file responsibilities.

Recovered behavior includes project CRUD/rename, `.aicanvas` and JSON persistence, rotating backups, protection against replacing a meaningful project with an empty snapshot, generic user settings, shortcuts and prompt presets, asset metadata and staged upload behavior, workflow persistence, output-file handling, legacy upload, and virtual asset/output paths.

## Virtual filesystem compatibility

A significant V9 correction is the treatment of `/output/...`, `/data/assets/...`, `/data/uploads/...`, and `/thumbs/...`. The original frontend uses these as application virtual paths, not operating-system root paths. V9 maps them under the compatibility state root. This was required for the recovered original person-replacement Smart Clip chain to resolve generated media correctly.

## Smart Clip reconstruction

V9 reconstructs `/api/v2/video/smart_clip` and `/api/v2/video/smart_clip/status` with the recovered constraints: 2–25 segments, default 20, FPS 16/24/30, default 24, maximum segment duration 600 seconds, and `analysis`, `keyframes`, and `videoSegments` modes.

Executable behavior includes FFprobe duration inspection, deterministic segment planning fallback, real FFmpeg JPG keyframe extraction, real FFmpeg video-segment generation, and async job/status handling. The original scene-boundary detector is not claimed as byte-equivalent yet; the fallback is explicitly treated as a recovery approximation.

## Person-replacement workflow integration

The recovered original frontend service chain now runs end-to-end against V9:

`personReplacementSmartClipService.js` -> `smartClipJobService.js` -> V9 backend -> FFmpeg -> `output/smartclip/.../*.jpg`

The integration returns `ready` with real generated keyframe references. This is a stronger equivalence signal than isolated Python tests.

## Video matting

`/api/v2/video/matting/run` now has the recovered validation/contract surface, including API key, app ID, node list and RunningHub base URL validation. External live execution remains intentionally gated until native differential validation; safe mode returns `EXTERNAL_NETWORK_DISABLED` rather than fabricating success.

## Route coverage

For the selected V9 project/storage/media infrastructure set:

- selected native route literals: **33**
- contract-covered: **33/33 = 100%**
- locally executable: **29/33 = 87.9%**

The limited/deferred operations are cloud presign URL creation, desktop file-save-path migration start/status, and live external video-matting execution. See `docs/COMPAT_ROUTE_COVERAGE_V9.json`.

## Validation

Recovered backend HTTP contract tests: **24/24 pass**.

Recovered original frontend -> V9 backend integration: **10/10 pass**.

Legacy FastAPI compatibility unit suite: **11/11 pass**.

The frontend integration covers Dreamina status/submit/query, person model-pack status, user settings, project save/load/list/rename/delete, asset save/list/delete, output save/list/stat/delete, Smart Clip, and person-replacement Smart Clip with real keyframe output.

See `docs/COMPAT_HTTP_TESTS_V9.json` and `docs/FRONTEND_INTEGRATION_V9.json`.

## Preserved-source validation

V9 does not rewrite the recovered original application source or the preserved native backend. Tree-hash validation confirms V9 `source/` and `runtime/` match V8 exactly. Python cache files are excluded from the tree hash. See `docs/V9_INHERITANCE_VALIDATION.json`.

## Remaining limits

The main gaps are no longer package extraction. They are behavior equivalence in compiled backend areas whose Python bodies were turned into ARM64 machine code. Highest-value remaining work is native-vs-recovered replay on Apple Silicon, exact Smart Clip scene detection, live video-matting behavior, remaining media/desktop handlers, Dreamina edge cases, and broad whole-application regression with the native backend disabled.

## Recommended V10

V10 should move to **whole-application replacement validation**: run the recovered frontend/Electron application with the native backend disabled, route calls to the recovered Python backend, log every 404/501/schema mismatch, automatically prioritize missing routes from real UI usage, and derive compatibility from actual workflows rather than manually selected route sets.
