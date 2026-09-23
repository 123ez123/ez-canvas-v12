from __future__ import annotations

import socket
import sys
from pathlib import Path

import requests
from fastapi.testclient import TestClient

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from app import make_app


class Remote:
    status_code = 200
    headers = {"Content-Type": "video/mp4", "Content-Length": "12"}

    def iter_content(self, chunk_size=65536):
        yield b"video-bytes!"

    def close(self):
        pass


def test_provider_video_result_is_saved_without_global_network_switch(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    calls = []
    monkeypatch.setattr(socket, "getaddrinfo", lambda *_args, **_kwargs: [(socket.AF_INET, socket.SOCK_STREAM, 6, "", ("93.184.216.34", 443))])
    monkeypatch.setattr(requests, "get", lambda url, **kwargs: (calls.append((url, kwargs)), Remote())[1])
    response = TestClient(make_app()).post("/api/v2/save_output_from_url", json={
        "url": "https://media.example.com/video.mp4", "ext": "mp4", "maxBytes": 1024,
    })
    assert response.status_code == 200
    saved = tmp_path / response.json()["localPath"]
    assert saved.read_bytes() == b"video-bytes!"
    assert calls[0][0] == "https://media.example.com/video.mp4"
    assert calls[0][1]["allow_redirects"] is False


def test_provider_video_result_rejects_private_download_target(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    monkeypatch.setattr(requests, "get", lambda *_args, **_kwargs: (_ for _ in ()).throw(AssertionError("network must not be used")))
    response = TestClient(make_app()).post("/api/v2/save_output_from_url", json={
        "url": "https://127.0.0.1/private.mp4", "ext": "mp4",
    })
    assert response.status_code == 400


def test_provider_video_result_rejects_private_redirect(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    monkeypatch.setattr(socket, "getaddrinfo", lambda *_args, **_kwargs: [(socket.AF_INET, socket.SOCK_STREAM, 6, "", ("93.184.216.34", 443))])

    class Redirect(Remote):
        status_code = 302
        headers = {"Location": "https://127.0.0.1/private.mp4"}

    calls = []
    monkeypatch.setattr(requests, "get", lambda url, **kwargs: (calls.append(url), Redirect())[1])
    response = TestClient(make_app()).post("/api/v2/save_output_from_url", json={"url": "https://media.example.com/redirect"})
    assert response.status_code == 400
    assert len(calls) == 1
    assert list((tmp_path / "output").iterdir()) == []


def test_provider_video_result_enforces_stream_size(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    monkeypatch.setattr(socket, "getaddrinfo", lambda *_args, **_kwargs: [(socket.AF_INET, socket.SOCK_STREAM, 6, "", ("93.184.216.34", 443))])
    monkeypatch.setattr(requests, "get", lambda *_args, **_kwargs: Remote())
    response = TestClient(make_app()).post("/api/v2/save_output_from_url", json={
        "url": "https://media.example.com/video.mp4", "maxBytes": 2,
    })
    assert response.status_code == 413
    assert list((tmp_path / "output").iterdir()) == []
