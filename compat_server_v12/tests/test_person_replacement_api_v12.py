from __future__ import annotations

import json
import sys
from pathlib import Path

from fastapi.testclient import TestClient

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import app


def test_detection_route_maps_renderer_confidence_to_native_threshold(tmp_path: Path, monkeypatch) -> None:
    captured: dict[str, object] = {}

    def fake_detect(_self, body: bytes):
        captured.update(json.loads(body.decode("utf-8")))
        return {"success": True, "people": []}

    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    monkeypatch.setattr(app.PersonReplacementInferenceReconstruction, "_detect_people", fake_detect)
    with TestClient(app.make_app()) as client:
        response = client.post(
            "/api/v2/person-replacement/detect",
            json={"imageRef": "data/assets/source.jpg", "confidence": 0.73},
        )

    assert response.status_code == 200
    assert captured["confidence"] == 0.73
    assert captured["confidenceThreshold"] == 0.73


def test_detection_route_keeps_explicit_native_threshold(tmp_path: Path, monkeypatch) -> None:
    captured: dict[str, object] = {}

    def fake_detect(_self, body: bytes):
        captured.update(json.loads(body.decode("utf-8")))
        return {"success": True, "people": []}

    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    monkeypatch.setattr(app.PersonReplacementInferenceReconstruction, "_detect_people", fake_detect)
    with TestClient(app.make_app()) as client:
        response = client.post(
            "/api/v2/person-replacement/detect",
            json={"imageRef": "data/assets/source.jpg", "confidence": 0.73, "confidenceThreshold": 0.91},
        )

    assert response.status_code == 200
    assert captured["confidenceThreshold"] == 0.91
