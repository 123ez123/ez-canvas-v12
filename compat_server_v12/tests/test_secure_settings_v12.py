from __future__ import annotations

import sys
import json
import os
from pathlib import Path

from fastapi.testclient import TestClient

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from app import make_app


def test_secure_settings_matches_renderer_key_contract(tmp_path, monkeypatch):
    if os.name != "nt":
        return
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    client = TestClient(make_app())
    assert client.get("/api/configApi.js").headers["cache-control"] == "no-store"
    endpoint = "/api/v2/desktop/secure-settings/"
    key = "apiConfig.providers.runninghub.apiKey"
    initial = client.post(endpoint + "get", json={"keys": []}).json()
    assert initial["ok"] and initial["available"] and initial["values"] == {}
    assert client.post(endpoint + "set", json={"key": key, "value": "synthetic-test-key"}).json()["ok"]
    assert client.post(endpoint + "get", json={"keys": [key, "missing"]}).json()["values"] == {
        key: "synthetic-test-key",
    }
    assert client.post(endpoint + "get", json={"key": key}).json()["value"] == "synthetic-test-key"
    stored = json.loads((tmp_path / "recovery-v12" / "secure-settings.json").read_text("utf-8"))
    assert stored[key].startswith("dpapi:")
    assert "synthetic-test-key" not in json.dumps(stored)
    assert client.post(endpoint + "delete", json={"key": key}).json()["ok"]
    assert client.post(endpoint + "get", json={"keys": [key]}).json()["values"] == {}
