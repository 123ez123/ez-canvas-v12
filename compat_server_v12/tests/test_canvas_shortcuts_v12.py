from __future__ import annotations

import sys
from pathlib import Path

from fastapi.testclient import TestClient

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from app import make_app


def test_first_run_shortcuts_use_renderer_default(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    with TestClient(make_app()) as client:
        body = client.get("/api/v2/canvas-shortcuts").json()
        # The original renderer treats null as its default catalog. {} is an
        # invalid schema and prevents the catalog store from finishing its load.
        assert body["catalog"] is None
        assert body["revision"] == ""


def test_saved_shortcut_catalog_is_preserved_after_restart(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    payload = {"catalog": {"schemaVersion": 1, "items": []}, "revision": "audit-1", "developerMode": True}
    with TestClient(make_app()) as client:
        assert client.post("/api/v2/canvas-shortcuts", json=payload).status_code == 200
    with TestClient(make_app()) as client:
        assert client.get("/api/v2/canvas-shortcuts").json() == payload
