# SHUO Canvas Source Recovery V8

## Stage goal
V8 changes the recovery strategy from primarily *static reconstruction* to *integration equivalence validation*.

The preserved native backend is macOS arm64 Mach-O. The recovery environment used for this stage is Linux x86_64, so the original binary cannot be executed here for live A/B response comparison. V8 therefore does three things now:

1. builds an independent recovered HTTP compatibility backend on port 8778,
2. runs the recovered original frontend API modules directly against that backend,
3. ships a native-vs-recovered replay harness that can be run on Apple Silicon against native 8777 and recovered 8778.

## Current engineering recovery estimate
These remain engineering estimates, not byte percentages:

| Area | V8 estimate |
|---|---:|
| Published DMG/application contents preserved | 99–100% |
| Frontend / Electron / API maintainability | 88–92% |
| UI / resources / configuration | 95–100% |
| Backend module/API/function structure | 95–98% |
| Backend signatures / variable evidence | 82–89% |
| Backend readable function-body reconstruction | 60–68% |
| Key recovered backend HTTP integration confidence | 75–85% |
| **Overall source-equivalent recovery** | **82–85%** |

Midpoint estimate: **~83%**.

V8 raises confidence more than raw recovered-source volume: it demonstrates that selected recovered backend behavior is compatible with the recovered original frontend call sites.

## Compatibility server
`compat_server_v8/app.py` is a separate FastAPI server. It does not modify or replace the preserved native backend.

Defaults:

- recovered compatibility backend: `127.0.0.1:8778`
- original native backend: `127.0.0.1:8777`
- external RunningHub access blocked unless `SHUO_V8_ALLOW_EXTERNAL_NETWORK=1`
- Dreamina provider execution uses a deterministic offline injected runner for validation
- response header `X-SHUO-Recovery: V8` identifies reconstructed responses

### Explicit reconstructed HTTP surface
V8 maps **40 exact shipped backend route literals** into the compatibility layer.

Within the selected high-value route families there are 46 native literals. Three are dispatch/prefix literals (`/api/v2/dreamina`, `/api/v2/dreamina/`, `/api/v2/comfyui`) rather than concrete operations. Excluding those prefixes, V8 currently covers **40/43 concrete selected endpoints = 93.0%**.

The three concrete selected endpoints not yet wired are:

- `/api/v2/video/matting/run`
- `/api/v2/video/smart_clip`
- `/api/v2/video/smart_clip/status`

See `docs/COMPAT_ROUTE_COVERAGE_V8.json`.

## HTTP contract validation
Recovered backend HTTP tests: **12/12 pass**.

Validated behavior includes:

- recovery health and response markers
- Dreamina status/runtime/query validation
- Dreamina invalid submit rejection
- ComfyUI prompt/history validation
- person-replacement model-pack status
- native-required install marking
- local media validation semantics
- Story Workspace TXT multipart extraction
- RunningHub safe-network policy

See `docs/COMPAT_HTTP_TESTS_V8.json`.

## Recovered original frontend -> recovered backend
V8 starts the compatibility backend on the original local port in an isolated test and imports the actual recovered original JS modules from `source/api/`.

Integration result: **5/5 pass**.

Tested original frontend functions:

- `fetchDreaminaCliStatusFromServer`
- `fetchDreaminaCliLoginRuntimeFromServer`
- `getPersonReplacementModelPackStatus`
- `submitDreaminaText2Image`
- `queryDreaminaResult`

This verifies the real recovered request wrappers, URL construction, JSON parsing and returned payload shapes against the recovered Python server.

See `docs/FRONTEND_INTEGRATION_V8.json`.

## Native differential replay
`compat_server_v8/native_diff_replay.py` contains a safe, non-billing contract replay set.

On Apple Silicon it can compare:

- HTTP status
- content type
- JSON/text body

between:

- original native backend `http://127.0.0.1:8777`
- V8 compatibility backend `http://127.0.0.1:8778`

The Linux x86_64 recovery environment cannot execute the preserved macOS arm64 Mach-O directly, so live native-vs-recovered results are not fabricated in this report.

## What V8 proves
V8 establishes that the project has moved beyond decompilation artifacts:

- recovered frontend can actually talk to a recovered backend,
- selected route semantics are executable over HTTP,
- compatibility mismatches can now be measured instead of guessed,
- migration toward a React/Web shell can target a stable backend interface rather than the Nuitka binary.

## Recommended V9
1. reconstruct/wire `smart_clip` and `video/matting` so the selected media route family becomes effectively complete,
2. add projects/assets/output-files compatibility because those are central to Web extraction,
3. add config/user-settings persistence endpoints,
4. expand original-frontend integration tests from 5 calls to project/asset workflows,
5. run the native differential harness on Apple Silicon when an executable macOS environment is available.
