# SHUO Canvas Source Recovery V10

## Stage goal

V10 is the **whole-application replacement validation** stage. Instead of selecting a small set of endpoints manually, V10 scans the recovered original frontend for local API usage, compares that surface against the recovered Python compatibility backend, registers explicit compatibility behavior for high-value missing infrastructure, and turns any remaining gap into a structured recovery response rather than an opaque 404.

The recovered original `source/` tree and the preserved Nuitka `runtime/backend/aicanvas-backend` remain byte-for-byte unchanged.

## Current recovery estimate

These percentages measure different things and should not be conflated:

| Area | V10 estimate |
|---|---:|
| Published DMG/application contents preserved | 99–100% |
| Frontend / Electron / API maintainable source | 88–92% |
| UI / resources / configuration | 95–100% |
| Backend module/API/function structure | 96–98% |
| Backend signatures / variable evidence | 86–92% |
| Backend readable/executable replacement behavior | 74–80% |
| Whole-app local API contract surface captured | **100%** |
| Method-specific local API calls with executable implementation | **60/74 = 81.1%** |
| **Overall maintainable/functionally-equivalent recovery** | **88–90%** |

Working midpoint: **~89%**.

The ~89% figure is a source-equivalent/functional engineering estimate. It does **not** mean 89% of the original Nuitka-compiled Python source text has been reproduced line-for-line. Exact original comments, formatting, some variable names, and many compiled Python function bodies remain irrecoverable or only behaviorally reconstructed.

## Whole-frontend API inventory

V10 statically scans the recovered original `source/api`, `source/src`, and `source/electron` JavaScript.

- unique local API route literals: **198**
- contract-covered route literals: **198/198 = 100.0%**
- route literals with reconstructed executable behavior: **108**
- explicitly limited route literals: **90**
- missing / bare 404 route literals: **0**
- unique method-specific call surfaces: **74**
- implemented method-specific calls: **60**
- explicitly limited method-specific calls: **14**
- missing method-specific calls: **0**

The large limited-route count is dominated by Electron-only desktop bridge operations and external/provider/model runtimes. V10 returns structured `DESKTOP_ONLY`, `EXTERNAL_NETWORK_DISABLED`, `MODEL_RUNTIME_UNAVAILABLE`, or `NOT_RECONSTRUCTED` responses instead of silently fabricating success.

## New V10 executable compatibility

V10 adds executable or safe Web-compatible behavior for:

- `/api/config` persistence
- `/api/v2/runtime/info`
- heartbeat SSE (`/api/v2/heartbeat_stream`)
- app startup activity logging
- canvas shortcuts persistence
- recovery-mode subscription compatibility
- update check/local-preview safe behavior
- model catalog response surface
- CLI provider status/models/logout contract
- local collaboration configuration/control contract
- storyboard director-camera pairing/read/close
- storyboard 3D model-pack status
- real Pillow grid-tile cropping
- real image derivative generation (display + thumbnail)
- structured SAM3/model-runtime limitations
- structured Canvas MCP limitation
- external provider proxy/RunningHub safe-mode contracts
- legacy `/api/projects` create/delete
- selected desktop bridge equivalents: version, device ID, diagnostics, secure settings, virtual clipboard, custom AI app data, recovery snapshots
- request telemetry for every local API call
- structured generic catch-all for still-unreconstructed local API behavior

## Drop-in backend replacement

`compat_server_v10/launch_v10.py` supports two modes:

```bash
python launch_v10.py
```

Safe parallel mode on port 8778.

```bash
python launch_v10.py --drop-in
```

Drop-in mode on the original renderer port 8777. The recovered frontend's existing `file:` API-base logic can then connect without modifying the original source.

## Validation results

- HTTP contract tests: **35/35 pass**
- recovered original frontend -> V10 integration: **12/12 pass**
- inherited compatibility unit tests: **11/11 pass**
- V10 validation pipeline: **6/6 stages pass**

Original frontend integration now directly validates runtime info, API config, canvas shortcuts, subscription compatibility, update check, director camera, legacy project CRUD, Dreamina status/submit/query, person model-pack status, user settings, and V2 project CRUD.

## Source/runtime preservation

- source files: **2386**
- V10 source identical to V9: **true**
- V10 runtime identical to V9: **true**
- source tree SHA-256: `b3efcb1c816dbf5c7f82bb019f11379fee38edc9d15d3e7e1565c27b7a26eb06`
- runtime tree SHA-256: `96bc3139429481f957b1d2244fcbe887a27f80691aaf0f9cd2d5fa6840912617`

## Important V10 files

- `compat_server_v10/app.py` — compatibility backend entry point
- `compat_server_v10/v10_extensions.py` — whole-app compatibility extensions and telemetry
- `compat_server_v10/launch_v10.py` — safe / drop-in launcher
- `compat_server_v10/run_v10_validation.py` — one-command complete validation
- `docs/FRONTEND_API_INVENTORY_V10.json` — static original-frontend API inventory
- `docs/WHOLE_APP_COVERAGE_V10.json` — implemented/limited/captured compatibility matrix
- `docs/COMPAT_HTTP_TESTS_V10.json` — HTTP contract results
- `docs/FRONTEND_INTEGRATION_V10.json` — original JS integration results
- `docs/V10_INHERITANCE_VALIDATION.json` — byte-equivalence validation
- `docs/V10_VALIDATION_SUMMARY.json` — combined validation pipeline

## Remaining high-value gaps

The remaining gaps are now concentrated rather than broad:

1. External AI/provider proxy execution and RunningHub live task lifecycle.
2. SAM3 and other model runtimes that require model files / specialized native dependencies.
3. Desktop-only operations that do not map directly to a browser (system dialogs, OS clipboard files, screenshots, shell reveal/open, updater installation).
4. External collaboration identity/LAN host transport.
5. Remaining Dreamina/compiled-backend edge-case fidelity against the original Apple-Silicon binary.
6. Native-vs-recovered differential replay on a Mac, which is still the strongest way to tighten response-schema fidelity.

## Recommended V11

V11 should focus on **real workflow replay rather than route count**: instrument the original recovered UI through representative project workflows, consume V10 request telemetry, rank 501/503 calls by actual frequency, and implement only the gaps the real UI hits. This will produce a workflow compatibility score for Project/Assets/Canvas/Story/AI Image/AI Video/Person Replacement/ComfyUI/Dreamina rather than relying primarily on static endpoint counts.
