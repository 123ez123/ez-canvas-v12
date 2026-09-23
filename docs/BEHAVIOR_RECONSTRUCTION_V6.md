# Behavior Reconstruction V6

V6 is a conservative executable-reference layer built from four evidence sources:

1. Nuitka ARM64 implementation symbols and exact function boundaries.
2. V5 CFG/control-flow evidence.
3. Decoded Nuitka constant streams and original route/error literals.
4. Recovered frontend API request/response contracts.

The implementation is intentionally isolated under `forensics/backend/reconstructed_behavior_v6/` and is not wired into `source/` or `runtime/`.

## Key gains
- Complete readable ComfyUI service surface.
- Deterministic media helpers and FFmpeg command builders.
- Person-replacement model-pack manifest/status/geometry behavior.
- Dreamina parsing/output/login/queue helper behavior.
- Canvas collaboration room public-contract reconstruction.

## Important limitation
For Nuitka-compiled functions involving complex external state, neural inference, subprocess timing, network retries, or SQLite transactions, exact source-level reconstruction requires additional per-function ARM64 data-flow work. V6 marks those boundaries rather than fabricating an exact body.
