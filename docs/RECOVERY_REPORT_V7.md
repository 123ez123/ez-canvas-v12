# SHUO Canvas Source Recovery V7

## Stage goal
V7 moves selected native-backend areas from symbol/CFG/contract reconstruction into executable, evidence-oriented Python behavior. It does **not** claim byte-for-byte recovery of the lost Python source.

## Current recovery estimate
Two percentages must remain separate:

- Published DMG/application contents preserved/extracted: **~99–100%**.
- Maintainable-source-equivalent recovery of the overall project: **~81–84%** (midpoint ~82%).

Estimated breakdown:

| Area | V7 estimate |
|---|---:|
| Frontend / Electron / API maintainability | 88–92% |
| UI / static resources / configuration | 95–100% |
| Backend module/API/function structure | 95–98% |
| Backend signature/variable evidence | 82–89% |
| Backend function-body maintainability | 60–68% |
| Overall source-equivalent recovery | 81–84% |

These are engineering estimates, not byte percentages. Exact original Python formatting/comments and some local names cannot be recovered from the Nuitka ARM64 binary.

## V7 readable behavior layer
`forensics/backend/reconstructed_behavior_v7/` now contains:

- **16 Python service files**
- **402 function/method definitions**
- **14 class definitions**
- **321 unique function names**
- all Python files compile
- V7 smoke tests: **15/15 pass**

A name match means there is a readable behavior counterpart; it does not imply the function body is byte-identical to the original.

## Major V7 advances

### 1. Dreamina CLI state machine
New stateful reconstruction covers:

- submit path and CLI argument construction
- text2image / image2image / upscale
- text2video / image2video / frames2video / multiframe / multimodal
- local video queue IDs and lane selection
- queue worker lifecycle
- concurrency retry state
- local/remote submit ID mapping
- query normalization and cached local queue result
- cancellation
- login runtime, login state, logout/status, imported login response
- config/settings/command discovery
- OAuth text extraction
- local media/output paths and query fallback helpers

Function-name coverage against unique non-helper native names: **114 / 132 (86.4%)**.

External Dreamina execution is dependency-injected in the reconstruction so tests never touch a real account.

### 2. Canvas Collaboration database transactions
V7 reconstructs the shipped SQLite schema and high-confidence transaction behavior:

- rooms / members / colors / invites / invitation links
- operations / receipts
- assets / asset sources
- generation jobs
- WAL mode and immediate transactions
- 100 owner-room limit
- 20 member room limit
- create/join/leave/close room
- invite create/reuse/revoke
- member role updates/removal
- optimistic graph operation receipts / deduplication
- operation history pruning
- claimTask / finishTask ownership rules

`room_service`, `document`, and `assets` all have **100% unique named native-function surface coverage** in the behavior layer (ignoring compiler-created lambdas/helpers).

### 3. Collaboration document and assets
Document reconstruction includes:

- 8 MiB graph bound
- depth bound
- private/secret field rejection
- local media rejection until uploaded
- normalized nodes/edges and parent-cycle checks
- optimistic `before` / `after` changes
- asset reference traversal

Asset reconstruction includes:

- SHA-256 addressing
- 2 GiB single asset cap
- 5 GiB room cap
- 256 KiB resumable chunks
- partial upload offset checks
- final digest verification
- assetGet / assetStatus / assetPut behavior

### 4. Local media processing
The readable V7/V6 service now covers **37/37 unique named native functions (100%)** including ffprobe/FFmpeg command behavior, storyboard extraction, metadata, first frame, cuts, reverse, audio separation and composition routes.

### 5. Person replacement inference
V7 reconstructs deterministic neural-network pre/post-processing:

- YOLOX 640x640 grid decode, strides 8/16/32
- objectness/person confidence and NMS
- bounding-box normalization/crop rules
- OSNet crop 128x256, BGR→RGB, ImageNet normalization, CHW input
- embedding L2 normalization
- PP-LCNet orientation attribute extraction and confidence handling
- identify flow limits: 256 shots / 512 people
- identity-association integration

Unique named function coverage for the model-pack service is **33 / 41 (80.5%)**. Download/install and video-keyframe extraction remain lower-confidence/native-authoritative areas.

### 6. Other completed high-value surfaces
- ComfyUI route service: **26/26 (100%)** unique named native functions represented.
- Story document import from V5 remains available.
- RunningHub definition behavior remains available.

## Validation
- V7 behavior smoke tests: **15/15 pass**.
- Behavior layer Python compilation: all files pass.
- `source/`: 2386 files, tree hash unchanged from the preserved V5/V6 source.
- `runtime/`: 2 files, tree hash unchanged; original native backend remains untouched.

See:
- `docs/BEHAVIOR_COVERAGE_V7.json`
- `docs/BEHAVIOR_SMOKE_TEST_V7.json`
- `docs/V7_INHERITANCE_VALIDATION.json`

## Remaining major gaps
1. Dreamina process-management internals (`_monitor_login_process`, managed binary install/update and a few flatten-output helpers).
2. Person-replacement model download/install and exact video keyframe selector.
3. Native-only details in other lower-priority backend modules not yet lifted from CFG to readable Python.
4. Exact original source comments, formatting, Git history, and some original local variable names are fundamentally absent from the compiled release.

## Recommended V8
V8 should stop prioritizing function-count growth and instead focus on **integration equivalence**:

1. wire reconstructed backend behavior into a separate compatibility server (without replacing native runtime),
2. replay frontend API contracts against native and reconstructed services,
3. diff JSON responses / status codes / side effects,
4. close behavior mismatches in Dreamina, collaboration, media and person replacement,
5. produce a migration-ready backend interface for the future React Web extraction.
