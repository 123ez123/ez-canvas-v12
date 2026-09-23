# SHUO Canvas Source Recovery V6

## Stage goal
V6 converts selected V5 CFG/symbol evidence into a larger behavior-oriented Python reference layer. It deliberately does **not** replace the shipped native backend and does not claim byte-for-byte recovery of original Python.

## Current recovery estimate
Two different percentages matter:

- Published DMG/application contents preserved/extracted: **~99–100%**.
- Maintainable-source-equivalent recovery of the overall project: **~77–80%** (midpoint ~78%).

Breakdown estimate:

| Area | V6 estimate |
|---|---:|
| Frontend / Electron / API maintainability | 88–92% |
| UI / static resources / configuration | 95–100% |
| Backend module/API/function structure | 94–97% |
| Backend signature/variable evidence | 78–86% |
| Backend function-body maintainability | 48–56% |
| Overall source-equivalent recovery | 77–80% |

The dominant remaining loss is exact original Python function bodies, comments, formatting, original local names, and portions of native-only media/AI control flow compiled by Nuitka.

## V6 behavior reconstruction
`forensics/backend/reconstructed_behavior_v6/` now contains **214 Python functions/methods and 8 classes** across 11 files; every file compiles.

V5 had 57 functions/methods and 4 classes, so V6 materially expands the readable behavior layer while preserving earlier evidence.

### Deepened modules

1. `backend.services.comfyui_route_service`
   - 26 native implementation function names
   - 26/26 represented by name in the V6 readable service
   - baseUrl validation, local-address guard, prompt/history/view/upload/stats/queue dispatch, proxy behavior

2. `backend.services.local_media_processing_route_service`
   - 38 native implementation function names
   - 22 represented by name in V6
   - FPS/rational parsing, storyboard segmentation, path validation, ffprobe metadata helpers, FFmpeg command construction and route map

3. `backend.services.person_replacement_model_pack_route_service`
   - 47 native implementation function names
   - 19 represented by name in V6
   - pack IDs/hashes, manifest validation, progress/status shape, model paths, bbox normalization/expansion
   - neural inference remains native-authoritative

4. `backend.services.dreamina_cli_service`
   - 150 native implementation function names
   - 41 represented by name in V6
   - JSON candidate extraction, generation status, transient/final failure classification, output traversal, inline-image verification, media-path safety, queue IDs/retry rules, login runtime helpers, OAuth/manual-login link extraction, persistent JSON index helpers

5. `backend.services.canvas_collaboration.room_service`
   - 14 native implementation function names
   - 14/14 represented by name in the contract reconstruction
   - digest/local asset checks, public method surface, RPC classification, presence/invite normalization
   - exact SQLite transaction semantics remain native-authoritative except where explicitly reconstructed

See `docs/BEHAVIOR_COVERAGE_V6.json` for machine-readable coverage.

## Validation
- Behavior Python compilation: all 11 files pass.
- V6 smoke tests: **14/14 pass**.
- `source/`: 2386 files, byte-for-byte tree hash identical to V5.
- `runtime/`: byte-for-byte tree hash identical to V5.

See:
- `docs/BEHAVIOR_SMOKE_TEST_V6.json`
- `docs/V6_INHERITANCE_VALIDATION.json`
- `forensics/backend/reconstructed_behavior_v6/VALIDATION_V6.json`

## Confidence rule
V6 favors conservative, evidence-supported reconstruction. A native function name being represented does not mean its body is exactly recovered. Where behavior remains uncertain, the reconstruction returns a forensic/native-required marker or confines itself to deterministic helpers rather than inventing implementation details.

## Recommended V7 targets
Highest-value next targets:
1. Dreamina submit/query/queue state machine (`_submit_generation_task*`, `query_result`, queue worker and login flow).
2. Local media concrete handlers (`video compose`, `clip export`, `reverse`, `separate audio/video`, metadata/thumbnail).
3. Person-replacement YOLOX decoding + ReID/orientation preprocessing and post-processing.
4. Canvas collaboration `rpc/apply/sync/claimTask/finishTask` SQLite transaction behavior.
5. Cross-check reconstructed behavior against captured frontend request/response contracts to generate executable compatibility tests.
