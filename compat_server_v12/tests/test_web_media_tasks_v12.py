from __future__ import annotations

import sys
import time
from pathlib import Path
import requests

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from web_media_tasks_v12 import WebMediaTasksV12


class _Response:
    def __init__(self, *, headers=None, payload=None, status_code=200):
        self.headers = headers or {}
        self.payload = payload
        self.status_code = status_code

    def raise_for_status(self):
        if self.status_code >= 400:
            raise RuntimeError(f"HTTP {self.status_code}")

    def json(self):
        if self.payload is None:
            raise ValueError("empty body")
        return self.payload


def test_audio_voice_task_returns_renderer_compatible_result(tmp_path, monkeypatch):
    state = tmp_path / "state"; output = state / "output"; source = state / "data" / "assets" / "voice.wav"
    source.parent.mkdir(parents=True); source.write_bytes(b"source")
    queue = WebMediaTasksV12(state_dir=state, output_dir=output, resolve_path=lambda value: state / str(value), read_secret=lambda _key: "key", read_config=lambda: {})
    monkeypatch.setattr(queue, "_probe_duration", lambda _source: 1.0)
    monkeypatch.setattr(queue, "_transcribe_doubao", lambda _audio, _duration: [{"id": "audio-voice-segment-1", "startMs": 0, "endMs": 1000, "sourceText": "测试"}])

    def fake_run(args, **_kwargs):
        Path(args[-1]).parent.mkdir(parents=True, exist_ok=True); Path(args[-1]).write_bytes(b"audio")
    monkeypatch.setattr(queue, "_run_command", fake_run)
    task = queue.enqueue({"kind": "audioVoiceAnalyze", "src": "data/assets/voice.wav"})
    for _ in range(100):
        item = queue.list({})["items"][0]
        if item["status"] in {"complete", "failed", "cancelled"}: break
        time.sleep(.01)
    assert item["status"] == "complete"
    assert item["result"]["sourceAudio"]["localPath"].startswith("output/AudioVoiceAnalyze/")
    assert item["result"]["segments"][0]["sourceText"] == "测试"


def test_unsupported_web_media_task_is_rejected(tmp_path):
    queue = WebMediaTasksV12(state_dir=tmp_path, output_dir=tmp_path / "output", resolve_path=lambda value: value, read_secret=lambda _key: "", read_config=lambda: {})
    result = queue.enqueue({"kind": "unavailable"})
    assert result["success"] is False and "Unsupported" in result["error"]


def test_cancelled_task_does_not_publish_a_late_result(tmp_path, monkeypatch):
    state = tmp_path / "state"; source = state / "data" / "assets" / "voice.wav"
    source.parent.mkdir(parents=True); source.write_bytes(b"source")
    queue = WebMediaTasksV12(state_dir=state, output_dir=state / "output", resolve_path=lambda value: state / str(value), read_secret=lambda _key: "key", read_config=lambda: {})
    monkeypatch.setattr(queue, "_probe_duration", lambda _source: 1.0)
    started = __import__("threading").Event(); release = __import__("threading").Event()
    def transcribe(*_args):
        started.set(); release.wait(1); return []
    monkeypatch.setattr(queue, "_transcribe_doubao", transcribe)
    monkeypatch.setattr(queue, "_run_command", lambda args, **_kwargs: Path(args[-1]).parent.mkdir(parents=True, exist_ok=True) or Path(args[-1]).write_bytes(b"audio"))
    task = queue.enqueue({"kind": "audioVoiceAnalyze", "src": "data/assets/voice.wav"})
    assert started.wait(1)
    assert queue.cancel({"taskId": task["taskId"]})["success"]
    release.set()
    for _ in range(100):
        item = queue.list({})["items"][0]
        if item["status"] in {"complete", "failed", "cancelled"}: break
        time.sleep(.01)
    assert item["status"] == "cancelled" and item["result"] is None


def test_doubao_asr_uses_provider_status_headers_and_trace_id(tmp_path, monkeypatch):
    audio = tmp_path / "voice.mp3"; audio.write_bytes(b"audio")
    queue = WebMediaTasksV12(state_dir=tmp_path, output_dir=tmp_path / "output", resolve_path=lambda value: value, read_secret=lambda _key: "key", read_config=lambda: {})
    calls = []
    def fake_post(url, *, headers, json, timeout):
        calls.append((url, headers, json))
        if url.endswith("/submit"):
            return _Response(headers={"X-Api-Status-Code": "20000000", "X-Tt-Logid": "trace-1"})
        return _Response(headers={"X-Api-Status-Code": "20000000"}, payload={"result": {"utterances": [{"start_time": 0, "end_time": 1, "text": "你好"}]}})
    monkeypatch.setattr("web_media_tasks_v12.requests.post", fake_post)
    segments = queue._transcribe_doubao(audio, 1)
    assert segments[0]["sourceText"] == "你好"
    assert calls[1][1]["X-Tt-Logid"] == "trace-1"


def test_doubao_asr_surfaces_header_failure_without_parsing_empty_body(tmp_path, monkeypatch):
    audio = tmp_path / "voice.mp3"; audio.write_bytes(b"audio")
    queue = WebMediaTasksV12(state_dir=tmp_path, output_dir=tmp_path / "output", resolve_path=lambda value: value, read_secret=lambda _key: "key", read_config=lambda: {})
    monkeypatch.setattr("web_media_tasks_v12.requests.post", lambda *_args, **_kwargs: _Response(headers={"X-Api-Status-Code": "45000001", "X-Api-Message": "permission denied"}))
    import pytest
    with pytest.raises(RuntimeError, match="permission denied"):
        queue._transcribe_doubao(audio, 1)


def test_doubao_asr_retries_connection_reset_with_same_request_id(tmp_path, monkeypatch):
    audio = tmp_path / "voice.mp3"; audio.write_bytes(b"audio")
    queue = WebMediaTasksV12(state_dir=tmp_path, output_dir=tmp_path / "output", resolve_path=lambda value: value, read_secret=lambda _key: "key", read_config=lambda: {})
    calls = []
    def fake_post(url, *, headers, json, timeout):
        calls.append((url, headers.copy(), json))
        if len(calls) == 1:
            raise requests.ConnectionError("connection reset")
        if url.endswith("/submit"):
            return _Response(headers={"X-Api-Status-Code": "20000000", "X-Tt-Logid": "trace-2"})
        return _Response(headers={"X-Api-Status-Code": "20000000"}, payload={"result": {"utterances": [{"start_time": 0, "end_time": 1, "text": "重试成功"}]}})
    monkeypatch.setattr("web_media_tasks_v12.requests.post", fake_post)
    monkeypatch.setattr("web_media_tasks_v12.time.sleep", lambda _seconds: None)
    segments = queue._transcribe_doubao(audio, 1)
    assert len(calls) == 3
    assert calls[0][1]["X-Api-Request-Id"] == calls[1][1]["X-Api-Request-Id"]
    assert segments[0]["sourceText"] == "重试成功"
