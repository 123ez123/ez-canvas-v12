from __future__ import annotations

import json
import sys
from pathlib import Path

from fastapi.testclient import TestClient

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
from app import app, make_app

client = TestClient(app)


def test_local_entitlements_match_original_gate_manifest():
    gates = json.loads((HERE.parent / "source/src/manifests/subscription/subscriptionGateManifest.json").read_text("utf-8"))["gates"]
    expected = {entry["modelId"] for entry in gates}
    for path in ("/api/v2/runtime/entitlements", "/api/v2/subscription/status?installId=local-test"):
        response = client.get(path)
        assert response.status_code == 200
        body = response.json()
        assert body["success"] and body["active"] and body["authorized"]
        assert body["status"] == "active"
        assert body["plan"] == "local-unrestricted"
        assert body["mode"] == "local_unrestricted"
        assert body["subscriptionRequired"] is False
        assert {"aicanvas", "comfyui"} <= set(body["licensedProductCodes"])
        assert expected <= set(body["entitledModelIds"])
        assert body["features"]["*"] is True


def test_local_entitlement_cannot_be_cleared_or_require_cdkey():
    activated = client.post("/api/v2/subscription/activate", json={"installId": "x"}).json()
    cleared = client.post("/api/v2/subscription/authorization/clear", json={}).json()
    assert activated["status"] == "active"
    assert cleared["status"] == "active" and cleared["cleared"] is False


def test_unconfigured_providers_never_report_generated_success():
    image = client.post("/api/v2/dreamina/text2image", json={"prompt": "test"})
    video = client.post("/api/v2/dreamina/text2video", json={"prompt": "test"})
    login = client.post("/api/v2/dreamina/login", json={})
    query = client.get("/api/v2/dreamina/query_result?submitId=old-id")
    for response in (image, video, login, query):
        assert response.status_code == 503
        assert response.json()["success"] is False
        assert response.json()["recoveryCode"] == "MODEL_RUNTIME_UNAVAILABLE"
        assert not response.json().get("submitId")
    status = client.get("/api/v2/dreamina/status")
    assert status.status_code == 200 and status.json()["loggedIn"] is False
    runninghub = client.post("/api/v2/runninghubwf/definition", json={"resourceId": "1"})
    assert runninghub.status_code == 503
    assert runninghub.json()["recoveryCode"] == "PROVIDER_NOT_CONFIGURED"


def test_local_projects_and_assets_have_no_subscription_count_cap(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    local = TestClient(make_app())
    for index in range(20):
        project = {"projectName": f"Local {index}", "activeCanvasId": "main", "canvases": [{"id": "main", "nodes": [{"id": f"n{index}"}], "edges": []}]}
        assert local.post("/api/v2/projects/save", json=project).status_code == 200
        assert local.post("/api/v2/assets/save", json={"id": f"asset-{index}", "name": f"Asset {index}"}).status_code == 200
    assert len(local.get("/api/v2/projects").json()) == 20
    assert local.get("/api/v2/assets?limit=100").json()["total"] == 20
