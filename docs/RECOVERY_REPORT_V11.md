# SHUO Canvas Source Recovery V11

## Stage goal

V11 moves from route-level compatibility to **representative real workflow replay**. It runs the recovered original frontend JavaScript modules against the reconstructed Python backend, records request telemetry, fixes local compatibility gaps hit by those workflows, and separates local application readiness from external-provider/model-runtime dependencies.

## Current recovery estimate

These figures are engineering estimates, not claims of line-for-line source recovery:

| Area | V11 estimate |
|---|---:|
| Published DMG/application contents preserved | 99–100% |
| Frontend / Electron / API maintainable source | 88–92% |
| UI / resources / configuration | 95–100% |
| Backend module/API/function structure | 96–98% |
| Backend signatures / variable evidence | 86–92% |
| Backend readable/executable replacement behavior | 80–85% |
| Whole-app local API contract surface captured | 100% |
| Method-specific calls with executable behavior | **62/74 = 83.8%** |
| Representative local workflow replay | **32/32 = 100%** |
| **Overall maintainable/functionally-equivalent recovery** | **~90–92%** |

Working midpoint: **~91%**.

The overall estimate does not mean 91% of the original Python text was recovered. Nuitka removed original formatting/comments and compiled many function bodies to ARM64. V11 measures the combination of preserved source, recovered structure, behavior reconstruction and validated functional equivalence.

## New V11 results

### Real workflow replay

The original recovered frontend modules executed 32 representative workflow steps against the V11 backend. All 32 passed. Telemetry recorded 50 local API requests, all returning HTTP 200 with no structured recovery fallback code.

### Project package recovery

`/api/v2/desktop/project/stage-package` and `/api/v2/desktop/project/discard-staged-package` are no longer Desktop-only gaps. V11 reconstructs them as safe binary staging operations and validates them through the original `api/projectPackageApi.js`.

This improves method-specific executable coverage from V10's 60/74 (81.1%) to **62/74 (83.8%)**.

### ComfyUI bridge

The recovered ComfyUI route service is validated end-to-end against a deterministic local mock:

- original provider connection probe -> V11 -> `/system_stats`
- prompt submission -> V11 -> mock `/prompt`
- history query -> V11 -> mock `/history/{prompt_id}`

This validates protocol shape and local-address security behavior without claiming a user's real ComfyUI installation was exercised.

## Remaining method-specific gaps

All 12 remaining limited method calls are concentrated at external/model boundaries:

1. CLI provider image/text generation (2)
2. SAM3 runtime prepare/segment operations (3)
3. external provider proxy/upload/task operations (5)
4. RunningHub live run/cancel (2)

No method-specific project, asset, settings, Story document, local media, output, project-package or Dreamina orchestration call remains as a bare missing route.

## Validation

- full V11 validation pipeline: 7 stages (includes workflow replay)
- workflow replay: 32/32
- workflow telemetry: 50/50 HTTP 200
- whole frontend route literals: 198/198 contract-covered
- method-specific routes: 74/74 contract-covered
- executable method-specific routes: 62/74
- recovered original `source/`: unchanged from preserved baseline
- preserved native `runtime/`: unchanged from preserved baseline

## Important files

- `compat_server_v11/app.py`
- `compat_server_v11/v11_extensions.py`
- `compat_server_v11/workflow_replay_v11.mjs`
- `compat_server_v11/run_workflow_replay_v11.py`
- `compat_server_v11/mock_comfyui_v11.py`
- `docs/WORKFLOW_REPLAY_V11.json`
- `docs/WORKFLOW_COMPATIBILITY_V11.md`
- `docs/WEB_MIGRATION_READINESS_V11.md`
- `docs/WHOLE_APP_COVERAGE_V11.json`
- `docs/V11_VALIDATION_SUMMARY.json`
- `docs/V11_INHERITANCE_VALIDATION.json`

## Recommended next engineering step

At this point the highest-value work is no longer blind reverse engineering. The recovered project can be treated as a development codebase. A Web/React branch can be created while preserving the recovered source tree as the reference baseline. External Provider/SAM3 functionality should be reattached behind explicit adapters rather than fabricated inside the recovery layer.
