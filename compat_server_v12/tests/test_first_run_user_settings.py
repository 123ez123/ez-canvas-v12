from __future__ import annotations

import sys
from pathlib import Path

from fastapi.testclient import TestClient

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from app import make_app


def test_first_run_user_settings_are_empty_and_can_be_saved(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    client = TestClient(make_app())

    initial = client.get("/api/v2/user/settings.json")
    assert initial.status_code == 200
    assert initial.json() == {}
    assert client.get("/api/v2/user/other.json").status_code == 404

    settings = {"fileSavePaths": {"rootDir": "D:/项目 空格/图片"}, "completionSound": {"enabled": False}}
    assert client.post("/api/v2/user/settings.json", json=settings).status_code == 200
    assert client.get("/api/v2/user/settings.json").json() == settings
