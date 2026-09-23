# SHUO Canvas V11 Compatibility Backend

V11 is the whole-application replacement validation stage. It does not modify the recovered original `source/` tree or preserved native backend.

## Run safely beside the native backend

```bash
python launch_v11.py
```

Default: `127.0.0.1:8778`.

## Drop-in replacement mode

The recovered renderer uses `http://127.0.0.1:8777` when loaded from `file:`. To run without the original native backend:

```bash
python launch_v11.py --drop-in
```

Do not run the original native backend on 8777 at the same time.

## Full validation

```bash
python run_v11_validation.py
```

This runs static frontend route inventory, whole-app route coverage, HTTP contract tests, original-frontend integration tests, inherited unit tests, and V9→V11 source/runtime identity checks.

## Compatibility semantics

V11 differentiates three categories:

- **implemented**: local behavior is reconstructed and executable;
- **limited**: route/response contract is explicit, but external cloud, desktop-only, or unavailable model runtime is required;
- **captured**: an unreconstructed request is returned as structured `501 NOT_RECONSTRUCTED` instead of an opaque 404.

Request telemetry is available at `/api/v2/_recovery/telemetry`.
