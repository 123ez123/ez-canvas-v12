from __future__ import annotations

import sys
from pathlib import Path

import requests
import pytest
from fastapi.testclient import TestClient

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from app import make_app


class UpstreamResponse:
    def __init__(self, payload, status_code=200):
        self.payload = payload
        self.status_code = status_code

    def json(self):
        return self.payload


@pytest.mark.parametrize("app_id", [
    "2041741496667348994",  # V5.4 video edit
    "2062515720147259393",  # Bernini replacement
    "2064961300823896065",  # Scail 2 V1
    "2065463417577762818",  # Scail V2
    "2055639633148563458",  # commercial digital human
    "1989779993284800514",  # person full angle
    "2050165249344585729",  # advanced voice clone
    "2047787809091620866",  # HD video
])
def test_former_vip_ai_apps_reach_official_runninghub(tmp_path, monkeypatch, app_id):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        return UpstreamResponse({"code": 0, "data": {"taskId": "synthetic-task"}})

    monkeypatch.setattr(requests, "request", upstream)
    client = TestClient(make_app())
    submit = client.post("/api/v2/proxy/image", json={
        "apiUrl": f"https://www.runninghub.cn/openapi/v2/run/ai-app/{app_id}",
        "apiKey": "synthetic-test-key",
        "nodeInfoList": [],
    })
    assert submit.status_code == 200
    assert calls[-1][0:2] == ("POST", f"https://www.runninghub.cn/openapi/v2/run/ai-app/{app_id}")
    assert "apiUrl" not in calls[-1][2]["json"]

    query = client.post("/api/v2/proxy/image", json={
        "apiUrl": "https://www.runninghub.cn/openapi/v2/query",
        "apiKey": "synthetic-test-key",
        "taskId": "synthetic-task",
    })
    assert query.status_code == 200
    assert calls[-1][1] == "https://www.runninghub.cn/openapi/v2/query"


def test_former_vip_task_create_reaches_official_runninghub(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        return UpstreamResponse({"code": 0, "data": {"taskId": "synthetic-task"}})

    monkeypatch.setattr(requests, "request", upstream)
    client = TestClient(make_app())
    submit = client.post("/api/v2/runninghubwf/run", json={
        "apiKey": "synthetic-test-key",
        "providerProfileId": "runninghub",
        "workflowId": "2092941359513694209",
        "nodeInfoList": [],
    })
    query = client.post("/api/v2/runninghubwf/query", json={
        "apiKey": "synthetic-test-key",
        "providerProfileId": "runninghub",
        "taskId": "synthetic-task",
    })
    assert submit.status_code == query.status_code == 200
    assert [call[1] for call in calls] == [
        "https://www.runninghub.cn/task/openapi/create",
        "https://www.runninghub.cn/task/openapi/outputs",
    ]


def test_runninghub_connection_probes_reach_only_official_hosts(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        if url.endswith("/openapi/v2/queue/status"):
            return UpstreamResponse({"code": 0, "data": {"apiKeyType": "EXCLUSIVE", "concurrentLimit": 2}})
        return UpstreamResponse({"code": 0, "data": {"remainCoins": "10"}})

    monkeypatch.setattr(requests, "request", upstream)
    client = TestClient(make_app())
    queue = client.get(
        "/api/v2/proxy/task",
        params={"apiUrl": "https://www.runninghub.cn/openapi/v2/queue/status"},
        headers={"Authorization": "Bearer synthetic-test-key"},
    )
    account = client.post(
        "/api/v2/proxy/image",
        json={"apiUrl": "https://www.runninghub.cn/uc/openapi/accountStatus", "apiKey": "synthetic-test-key", "apikey": "synthetic-test-key"},
    )
    assert queue.status_code == account.status_code == 200
    assert queue.json()["data"]["concurrentLimit"] == 2
    assert account.json()["data"]["remainCoins"] == "10"
    assert calls[0][2]["headers"]["Authorization"] == "Bearer synthetic-test-key"
    assert calls[1][2]["json"] == {"apikey": "synthetic-test-key"}
    assert all(call[2]["allow_redirects"] is False for call in calls)

    blocked = client.get("/api/v2/proxy/task", params={"apiUrl": "https://example.com/openapi/v2/queue/status"}, headers={"Authorization": "Bearer synthetic-test-key"})
    assert blocked.status_code == 503
    assert len(calls) == 2
    assert client.post("/api/v2/proxy/image", json={"apiUrl": "https://other.example/v1/chat/completions", "apiKey": "synthetic-test-key"}).status_code == 503
    malformed = client.get(
        "/api/v2/proxy/task",
        params={"apiUrl": "https://www.runninghub.cn:invalid/openapi/v2/queue/status"},
        headers={"Authorization": "Bearer synthetic-test-key"},
    )
    assert malformed.status_code == 400
    assert len(calls) == 2


def test_runninghub_workflow_routes_and_model_upload(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        return UpstreamResponse({"code": 0, "data": {"taskId": "task-1"}})

    monkeypatch.setattr(requests, "request", upstream)
    client = TestClient(make_app())
    for action, suffix in (("run", "create"), ("query", "outputs"), ("cancel", "cancel")):
        response = client.post(f"/api/v2/runninghubwf/{action}", json={"apiKey": "synthetic-test-key", "providerProfileId": "runninghub", "workflowId": "123", "taskId": "task-1"})
        assert response.status_code == 200
        assert response.json()["code"] == 0
        assert calls[-1][1] == f"https://www.runninghub.cn/task/openapi/{suffix}"

    upload = client.post(
        "/api/v2/proxy/upload?apiUrl=https%3A%2F%2Fwww.runninghub.cn%2Fopenapi%2Fv2%2Fmedia%2Fupload%2Fbinary",
        files={"file": ("test.png", b"png-bytes", "image/png")},
        headers={"Authorization": "Bearer synthetic-test-key"},
    )
    assert upload.status_code == 200
    assert calls[-1][1].endswith("/openapi/v2/media/upload/binary")
    assert b"png-bytes" in calls[-1][2]["data"]

    assert client.post("/api/v2/runninghubwf/run", json={"workflowId": "123"}).status_code == 503
    assert client.post("/api/v2/runninghubwf/run", json={"apiKey": "synthetic-test-key", "providerProfileId": "unknown"}).status_code == 400
    assert len(calls) == 4


def test_runninghub_uploads_local_video_from_state_directory(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    video = tmp_path / "output" / "中文 空格.mp4"
    video.parent.mkdir(parents=True)
    video.write_bytes(b"synthetic-video")
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        assert kwargs["files"]["file"][1].read() == b"synthetic-video"
        return UpstreamResponse({"code": 0, "data": {"fileUrl": "https://www.runninghub.cn/test.mp4"}})

    monkeypatch.setattr(requests, "request", upstream)
    client = TestClient(make_app())
    url = "/api/v2/proxy/upload-local-media?apiUrl=https%3A%2F%2Fwww.runninghub.cn%2Fopenapi%2Fv2%2Fmedia%2Fupload%2Fbinary"
    response = client.post(url, json={"localPath": r"output\中文 空格.mp4", "filename": "中文 空格.mp4", "mediaKind": "video", "multipartField": "file"},
                           headers={"Authorization": "Bearer synthetic-test-key"})
    assert response.status_code == 200 and response.json()["code"] == 0
    assert calls[0][0:2] == ("POST", "https://www.runninghub.cn/openapi/v2/media/upload/binary")
    assert calls[0][2]["headers"]["Authorization"] == "Bearer synthetic-test-key"
    assert client.post(url, json={"localPath": r"..\secret.mp4", "filename": "secret.mp4"},
                       headers={"Authorization": "Bearer synthetic-test-key"}).status_code == 400
    assert client.post(url, json={"localPath": r"output\中文 空格.mp4", "filename": "video.mp4", "mediaKind": "video", "maxBytes": 2},
                       headers={"Authorization": "Bearer synthetic-test-key"}).status_code == 413
    assert client.post(url, json={"localPath": r"output\中文 空格.mp4", "filename": "video.mp4", "mediaKind": "video", "maxBytes": "bad"},
                       headers={"Authorization": "Bearer synthetic-test-key"}).status_code == 400
    assert len(calls) == 1
