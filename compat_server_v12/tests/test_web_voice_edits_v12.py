from __future__ import annotations

import array
import io
import json
import math
import shutil
import sys
import time
import wave
from pathlib import Path

import pytest
from fastapi.testclient import TestClient

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
from app import make_app
from web_media_tasks_v12 import WebMediaTasksV12

pytestmark = pytest.mark.skipif(not shutil.which("ffmpeg") or not shutil.which("ffprobe"), reason="FFmpeg is required")


@pytest.fixture
def media_client(tmp_path, monkeypatch):
    monkeypatch.setenv("SHUO_V12_STATE_DIR", str(tmp_path))
    folder = tmp_path / "output" / "中文 空格"
    folder.mkdir(parents=True)
    with wave.open(str(folder / "tone.wav"), "wb") as wav:
        wav.setparams((1, 2, 16000, 0, "NONE", "not compressed"))
        wav.writeframes(array.array("h", (int(9000 * math.sin(2 * math.pi * 440 * i / 16000)) for i in range(16000))).tobytes())
    WebMediaTasksV12._run_command(["ffmpeg", "-y", "-f", "lavfi", "-i", "color=c=blue:s=160x120:r=24", "-t", "2", "-c:v", "libx264", "-pix_fmt", "yuv420p", str(folder / "source.mp4")])
    with TestClient(make_app()) as client:
        yield client, tmp_path


def run_task(client, payload, expected="complete"):
    response = client.post("/api/v2/desktop/media-task/enqueue", json=payload)
    assert response.status_code == 200, response.text
    task_id = response.json()["taskId"]
    deadline = time.monotonic() + 30
    while time.monotonic() < deadline:
        task = next(t for t in client.post("/api/v2/desktop/media-task/list", json={}).json()["items"] if t["taskId"] == task_id)
        if task["status"] in {"complete", "failed", "cancelled"}:
            assert task["status"] == expected, task["error"]
            return task
        time.sleep(.05)
    pytest.fail("Local media task did not finish")


def probe(path):
    return json.loads(WebMediaTasksV12._run_command(["ffprobe", "-v", "error", "-show_streams", "-show_format", "-of", "json", str(path)]).stdout)


def test_sentence_cut_merge_and_timeline_audio(media_client):
    client, state = media_client
    cut = run_task(client, {"kind": "audioCut", "src": "output/中文 空格/tone.wav", "args": {"start": .1, "end": .6}})["result"]
    assert (state / cut["localPath"]).is_file()
    assert abs(float(probe(state / cut["localPath"])["format"]["duration"]) - .5) < .12
    merged = run_task(client, {"kind": "audioCompose", "srcs": [cut["localPath"], cut["localPath"]]})["result"]
    assert abs(float(probe(state / merged["localPath"])["format"]["duration"]) - 1) < .12
    composed = run_task(client, {"kind": "audioVoiceCompose", "src": "output/中文 空格/tone.wav", "args": {
        "sourceKind": "audio", "durationSec": 2, "clips": [{"src": cut["localPath"], "startMs": 700, "endMs": 1200, "durationMs": 500}]
    }})["result"]
    path = state / composed["localPath"]
    assert client.get(composed["url"]).status_code == 200
    assert abs(float(probe(path)["format"]["duration"]) - 2) < .12
    raw = WebMediaTasksV12._run_command(["ffmpeg", "-i", str(path), "-f", "s16le", "-ac", "1", "-ar", "16000", "pipe:1"]).stdout
    samples = array.array("h"); samples.frombytes(raw)
    def rms(start, end):
        values = samples[int(start * 16000):int(end * 16000)]
        return math.sqrt(sum(v * v for v in values) / len(values))
    assert rms(.1, .4) < 20  # delay must preserve a silent gap
    assert rms(.8, 1.0) > 1000
    assert rms(1.5, 1.8) < 20  # pad to the source timeline duration


def test_video_voice_composition_returns_playable_video_and_poster(media_client):
    client, state = media_client
    result = run_task(client, {"kind": "audioVoiceCompose", "src": "output/中文 空格/source.mp4", "args": {
        "sourceKind": "video", "clips": [{"src": "output/中文 空格/tone.wav", "startMs": 400, "endMs": 1400}]
    }})["result"]
    meta = probe(state / result["localPath"])
    assert {s["codec_type"] for s in meta["streams"]} == {"audio", "video"}
    assert (result["videoWidth"], result["videoHeight"]) == (160, 120)
    assert result["videoDuration"] == pytest.approx(2, abs=.1)
    assert client.get(result["url"]).status_code == 200
    from PIL import Image
    poster = client.get(result["posterUrl"])
    assert poster.status_code == 200
    with Image.open(io.BytesIO(poster.content)) as image:
        image.load()


def test_invalid_edit_fails_without_publishing_result(media_client):
    client, _ = media_client
    task = run_task(client, {"kind": "audioCut", "src": "output/中文 空格/tone.wav", "args": {"start": 1, "end": .2}}, expected="failed")
    assert task["result"] is None and task["error"]


def test_replacement_shot_export_and_reverse_return_real_video(media_client):
    client, state = media_client
    clip = run_task(client, {"kind": "mediaClipExport", "src": "output/中文 空格/source.mp4", "args": {"videoStart": .2, "videoEnd": 1.2, "fps": 24}})["result"]
    assert clip["videoDuration"] == pytest.approx(1, abs=.1)
    assert client.get(clip["posterUrl"]).status_code == 200
    result = run_task(client, {"kind": "videoReverse", "src": clip["localPath"]})["result"]
    assert client.get(result["url"]).status_code == 200
    assert float(probe(state / result["localPath"])["format"]["duration"]) == pytest.approx(1, abs=.1)
