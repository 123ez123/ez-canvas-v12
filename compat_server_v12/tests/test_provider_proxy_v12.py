from __future__ import annotations

import json
import sys
from pathlib import Path

import pytest
import requests
from fastapi.testclient import TestClient

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from app import make_app
from provider_proxy_v12 import PROVIDER_HOSTS


@pytest.mark.parametrize("host", sorted(PROVIDER_HOSTS))
def test_configured_provider_model_list_proxy(host, tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        return type("Remote", (), {"status_code": 200, "headers": {"Content-Type": "application/json"}, "content": b'{"data":[]}'})()

    monkeypatch.setattr(requests, "request", upstream)
    client = TestClient(make_app())
    response = client.get(
        "/api/v2/proxy/task", params={"apiUrl": f"https://{host}/v1/models"},
        headers={"Authorization": "Bearer synthetic-test-key"},
    )
    assert response.status_code == 200 and response.json() == {"data": []}
    assert calls[0][0:2] == ("GET", f"https://{host}/v1/models")
    assert calls[0][2]["headers"]["authorization"] == "Bearer synthetic-test-key"
    assert calls[0][2]["allow_redirects"] is False


def test_provider_json_generation_headers_and_host_safety(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        body = json.dumps({"taskId": "task-1", "echo": "synthetic-test-key"}).encode()
        return type("Remote", (), {"status_code": 200, "headers": {"Content-Type": "application/json"}, "content": body})()

    monkeypatch.setattr(requests, "request", upstream)
    client = TestClient(make_app())
    image = client.post("/api/v2/proxy/image", json={
        "apiUrl": "https://api.apib.ai/v1/images/generations", "apiKey": "synthetic-test-key", "model": "example",
    })
    assert image.status_code == 200 and image.json()["taskId"] == "task-1"
    assert image.json()["echo"] == "[redacted]"
    assert calls[0][2]["json"] == {"model": "example"}
    assert calls[0][2]["headers"]["Authorization"] == "Bearer synthetic-test-key"

    text = client.post("/api/v2/proxy/completions", json={
        "apiUrl": "https://api.openai.com/v1/chat/completions", "apiKey": "synthetic-test-key",
        "model": "gpt-4o-mini", "messages": [{"role": "user", "content": "ping"}],
    })
    assert text.status_code == 200 and calls[-1][1].endswith("/v1/chat/completions")
    text_base = client.post("/api/v2/proxy/completions", json={
        "apiUrl": "https://api.ppio.com/openai/v1", "apiKey": "synthetic-test-key",
        "model": "example", "messages": [{"role": "user", "content": "ping"}],
        "requestTimeoutMs": 90000, "disableRequestTimeout": True,
    })
    assert text_base.status_code == 200
    assert calls[-1][1] == "https://api.ppio.com/openai/v1/chat/completions"
    assert "requestTimeoutMs" not in calls[-1][2]["json"]
    assert "disableRequestTimeout" not in calls[-1][2]["json"]

    speech = client.post(
        "/api/v2/proxy/task", params={"apiUrl": "https://openspeech.bytedance.com/api/v3/tts/create"},
        headers={"X-Api-Key": "synthetic-test-key", "X-Api-Resource-Id": "seed-tts-2.0", "Content-Type": "application/json"},
        json={"req_params": {}},
    )
    assert speech.status_code == 200
    assert calls[-1][2]["headers"]["x-api-resource-id"] == "seed-tts-2.0"
    assert calls[-1][2]["json"] == {"req_params": {}}

    blocked = client.get(
        "/api/v2/proxy/task", params={"apiUrl": "https://api.openai.com.evil.example/v1/models"},
        headers={"Authorization": "Bearer synthetic-test-key"},
    )
    assert blocked.status_code == 503 and len(calls) == 4
    invalid = client.get(
        "/api/v2/proxy/task", params={"apiUrl": "http://api.openai.com/v1/models"},
        headers={"Authorization": "Bearer synthetic-test-key"},
    )
    assert invalid.status_code == 400 and len(calls) == 4


@pytest.mark.parametrize("endpoint", ["https://llm.runninghub.cn/v1/chat/completions", "https://llm.runninghub.ai/v1/chat/completions"])
def test_runninghub_llm_chat_endpoint_is_accepted(endpoint, tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []
    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        return type("Remote", (), {"status_code": 200, "headers": {"Content-Type": "application/json"}, "content": b'{"choices":[]}'})()
    monkeypatch.setattr(requests, "request", upstream)
    response = TestClient(make_app()).post("/api/v2/proxy/completions", json={
        "apiUrl": endpoint, "apiKey": "synthetic-test-key", "model": "anthropic/claude-opus-4.8", "messages": [],
    })
    assert response.status_code == 200 and calls[0][1] == endpoint


def test_apimart_image_upload_contract(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        return type("Remote", (), {"status_code": 200, "json": lambda self: {"data": {"url": "https://cdn.apimart.ai/test.png"}}})()

    monkeypatch.setattr(requests, "request", upstream)
    client = TestClient(make_app())
    response = client.post("/api/v2/proxy/apimart-upload", data={
        "apiUrl": "https://api.apib.ai", "apiKey": "synthetic-test-key",
    }, files={"file": ("test.png", b"png-bytes", "image/png")})
    assert response.status_code == 200 and response.json()["cdnUrl"] == "https://cdn.apimart.ai/test.png"
    assert calls[0][0:2] == ("POST", "https://api.apib.ai/v1/uploads/images")
    assert calls[0][2]["headers"]["Authorization"] == "Bearer synthetic-test-key"
    assert calls[0][2]["files"]["file"][1] == b"png-bytes"


@pytest.mark.parametrize("upload_url", ["https://uguu.se/upload", "https://telegra.ph/upload"])
def test_builtin_reference_image_upload_needs_no_model_key(upload_url, tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        return type("Remote", (), {"status_code": 200, "headers": {"Content-Type": "application/json"},
                                    "content": b'{"files":[{"url":"https://example.invalid/reference.png"}]}'})()

    monkeypatch.setattr(requests, "request", upstream)
    response = TestClient(make_app()).post(
        "/api/v2/proxy/upload", params={"apiUrl": upload_url},
        files={"file": ("reference.png", b"synthetic-image", "image/png")},
    )
    assert response.status_code == 200
    assert calls[0][0:2] == ("POST", upload_url)
    assert b"synthetic-image" in calls[0][2]["data"]
    assert "multipart/form-data" in calls[0][2]["headers"]["content-type"]
    assert "Authorization" not in calls[0][2]["headers"]


def test_text_event_stream_is_forwarded_without_echoing_key(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))

    class Remote:
        status_code = 200
        headers = {"Content-Type": "text/event-stream"}

        def iter_content(self, **_kwargs):
            yield b'data: {"text":"hello syn'
            yield b'thetic-test-key"}\n\n'
            yield b'data: [DONE]\n\n'

        def close(self):
            pass

    monkeypatch.setattr(requests, "request", lambda *_args, **_kwargs: Remote())
    response = TestClient(make_app()).post("/api/v2/proxy/completions", json={
        "apiUrl": "https://api.openai.com/v1/chat/completions", "apiKey": "synthetic-test-key", "stream": True,
        "model": "gpt-4o-mini", "messages": [{"role": "user", "content": "ping"}],
    })
    assert response.status_code == 200
    assert "data: [DONE]" in response.text
    assert "synthetic-test-key" not in response.text

@pytest.mark.parametrize(("endpoint", "expected"), [
    ("https://www.runninghub.cn/openapi/v2/run/ai-app/2047787809091620866", "https://www.runninghub.cn/openapi/v2/run/ai-app/2047787809091620866"),
    ("https://www.runninghub.ai/openapi/v2/run/ai-app/2047787809091620866", "https://www.runninghub.ai/openapi/v2/run/ai-app/2047787809091620866"),
    ("https://api.runninghub.cn/openapi/v2/run/ai-app/2047787809091620866", "https://www.runninghub.cn/openapi/v2/run/ai-app/2047787809091620866"),
    ("https://api.runninghub.ai/openapi/v2/run/ai-app/2047787809091620866", "https://www.runninghub.ai/openapi/v2/run/ai-app/2047787809091620866"),
])
def test_runninghub_ai_app_endpoint_is_accepted_by_generic_proxy(endpoint, expected, tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []

    def upstream(method, url, **kwargs):
        calls.append((method, url, kwargs))
        return type("Remote", (), {
            "status_code": 200,
            "headers": {"Content-Type": "application/json"},
            "content": b'{"code":0,"data":{"taskId":"task-hd"}}',
            "json": lambda self: {"code": 0, "data": {"taskId": "task-hd"}},
        })()

    monkeypatch.setattr(requests, "request", upstream)
    response = TestClient(make_app()).post("/api/v2/proxy/image", json={
        "apiUrl": endpoint,
        "apiKey": "synthetic-test-key",
        "nodeInfoList": [],
        "instanceType": "plus",
    })

    assert response.status_code == 200
    assert response.json()["data"]["taskId"] == "task-hd"
    assert calls[0][0:2] == ("POST", expected)
    assert calls[0][2]["headers"]["Authorization"] == "Bearer synthetic-test-key"
