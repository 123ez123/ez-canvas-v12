# SHUO Canvas V9 Compatibility Backend

Evidence-oriented HTTP compatibility server reconstructed from the shipped frontend contracts, Nuitka constants/symbols and recovered behavior.

- Default port: `8778`, kept separate from the original native `8777`.
- State root: `SHUO_V9_STATE_DIR` or a temporary local V9 directory.
- External provider/network execution is disabled unless `SHUO_V9_ALLOW_EXTERNAL_NETWORK=1`.
- Reconstructed responses carry `X-SHUO-Recovery: V9`.
- The preserved native runtime is never replaced or modified.

Run:

```bash
python app.py --host 127.0.0.1 --port 8778
```

Validation:

```bash
python run_contract_tests.py
python run_frontend_integration_v9.py
python build_route_coverage.py
```

`native_diff_replay.py` is intended for an Apple Silicon Mac where the shipped native backend can be executed on `8777` while this recovered server runs on `8778`.
