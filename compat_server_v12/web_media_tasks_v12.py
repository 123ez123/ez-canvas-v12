"""Small Web replacement for the Electron media-task queue used by Voice Studio."""
from __future__ import annotations

import base64
import json
import math
import subprocess
import threading
import time
import uuid
from pathlib import Path

import requests


class WebMediaTasksV12:
    def __init__(self, *, state_dir: Path, output_dir: Path, resolve_path, read_secret, read_config, local_media_operation=None):
        self.state_dir, self.output_dir = state_dir, output_dir
        self.resolve_path, self.read_secret, self.read_config = resolve_path, read_secret, read_config
        self.local_media_operation = local_media_operation
        self._tasks: dict[str, dict] = {}
        self._lock = threading.Lock()

    def enqueue(self, payload: dict) -> dict:
        kind = str(payload.get("kind") or "").strip()
        if kind not in {"audioVoiceAnalyze", "audioCut", "audioCompose", "audioVoiceCompose", "mediaClipExport", "videoReverse"}:
            return {"success": False, "error": f"Unsupported media task kind: {kind}"}
        task_id = str(payload.get("taskId") or f"media-task-{uuid.uuid4().hex}")
        task = {"id": task_id, "taskId": task_id, "kind": kind, "nodeId": str(payload.get("nodeId") or ""),
                "status": "waiting", "progress": 0.0, "stage": "", "message": "Waiting", "error": "",
                "result": None, "createdAt": int(time.time() * 1000), "startedAt": 0, "finishedAt": 0,
                "payload": payload, "cancelRequested": False}
        with self._lock:
            self._tasks[task_id] = task
        threading.Thread(target=self._run, args=(task_id,), daemon=True, name=f"ez-media-{task_id[-8:]}").start()
        return {"success": True, **self._snapshot(task)}

    def list(self, payload: dict) -> dict:
        limit = max(1, min(500, int(payload.get("limit") or 100)))
        with self._lock:
            items = sorted(self._tasks.values(), key=lambda item: item["createdAt"], reverse=True)[:limit]
            return {"success": True, "items": [self._snapshot(item) for item in items], "tasks": [self._snapshot(item) for item in items]}

    def cancel(self, payload: dict) -> dict:
        task_id = str(payload.get("taskId") or "").strip()
        with self._lock:
            task = self._tasks.get(task_id)
            if task is None:
                return {"success": False, "ok": False, "error": "Task not found"}
            task["cancelRequested"] = True
            if task["status"] == "waiting":
                task.update(status="cancelled", message="Cancelled", finishedAt=int(time.time() * 1000))
            return {"success": True, "ok": True, "task": self._snapshot(task)}

    @staticmethod
    def _snapshot(task: dict) -> dict:
        return {key: value for key, value in task.items() if key not in {"payload", "cancelRequested"}}

    def _update(self, task_id: str, **updates) -> dict | None:
        with self._lock:
            task = self._tasks.get(task_id)
            if task is not None:
                task.update(updates)
            return task

    def _cancelled(self, task_id: str) -> bool:
        with self._lock:
            return bool(self._tasks.get(task_id, {}).get("cancelRequested"))

    @staticmethod
    def _run_command(args: list[str], *, timeout: int = 300) -> subprocess.CompletedProcess:
        startupinfo = subprocess.STARTUPINFO() if hasattr(subprocess, "STARTUPINFO") else None
        if startupinfo is not None:
            startupinfo.dwFlags |= subprocess.STARTF_USESHOWWINDOW
        return subprocess.run(args, capture_output=True, timeout=timeout, startupinfo=startupinfo, check=True)

    def _probe_duration(self, source: Path) -> float:
        process = self._run_command(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "json", str(source)], timeout=30)
        return float(json.loads(process.stdout.decode("utf-8", "replace")).get("format", {}).get("duration") or 0)

    def _asr_config(self) -> dict:
        config = self.read_config()
        providers = config.get("providers") if isinstance(config, dict) else {}
        providers = providers if isinstance(providers, dict) else {}
        speech = providers.get("volcengine-speech") if isinstance(providers.get("volcengine-speech"), dict) else {}
        volcengine = providers.get("volcengine") if isinstance(providers.get("volcengine"), dict) else {}
        key = self.read_secret("apiConfig.providers.volcengine-speech.apiKey") or self.read_secret("apiConfig.providers.volcengine.apiKey")
        return {"apiKey": key, "baseUrl": str(speech.get("asrApiUrl") or speech.get("apiUrl") or volcengine.get("asrApiUrl") or "https://openspeech.bytedance.com/api/v3/auc/bigmodel").rstrip("/"),
                "appKey": str(volcengine.get("asrAppKey") or ""), "accessKey": str(volcengine.get("asrAccessKey") or "")}

    @staticmethod
    def _post_doubao(url: str, *, headers: dict, payload: dict, attempts: int = 4):
        """Retry transient AUC connection resets with the same idempotent request id."""
        last_error = None
        for attempt in range(max(1, attempts)):
            try:
                response = requests.post(url, headers=headers, json=payload, timeout=60)
                if response.status_code in {429, 500, 502, 503, 504} and attempt + 1 < attempts:
                    response.close()
                    time.sleep(0.6 * (attempt + 1))
                    continue
                return response
            except (requests.ConnectionError, requests.Timeout) as exc:
                last_error = exc
                if attempt + 1 < attempts:
                    time.sleep(0.6 * (attempt + 1))
                    continue
        raise RuntimeError(f"Doubao ASR network connection failed after {attempts} attempts") from last_error

    @staticmethod
    def _segments(payload: dict, duration_sec: float) -> list[dict]:
        data = payload.get("result") if isinstance(payload.get("result"), dict) else payload.get("data") if isinstance(payload.get("data"), dict) else payload
        rows = data.get("utterances") or data.get("segments") or [] if isinstance(data, dict) else []
        result = []
        for index, row in enumerate(rows if isinstance(rows, list) else []):
            start = row.get("start_time", row.get("startMs", row.get("start", 0)))
            end = row.get("end_time", row.get("endMs", row.get("end", 0)))
            start, end = float(start or 0), float(end or 0)
            if start <= duration_sec + 5: start *= 1000
            if end <= duration_sec + 5: end *= 1000
            if end <= start: continue
            text = str(row.get("text") or "").strip()
            result.append({"id": f"audio-voice-segment-{index + 1}", "startMs": round(start), "endMs": round(end), "sourceText": text})
        return result

    def _transcribe_doubao(self, audio: Path, duration_sec: float) -> list[dict]:
        config = self._asr_config()
        if not config["apiKey"] and not (config["appKey"] and config["accessKey"]):
            raise RuntimeError("火山语音 ASR Key 未配置或无权限")
        request_id = str(uuid.uuid4())
        headers = {"Content-Type": "application/json", "X-Api-Resource-Id": "volc.seedasr.auc", "X-Api-Request-Id": request_id, "X-Api-Sequence": "-1"}
        if config["apiKey"]: headers["X-Api-Key"] = config["apiKey"]
        else: headers.update({"X-Api-App-Key": config["appKey"], "X-Api-Access-Key": config["accessKey"]})
        body = {"user": {"uid": "ez-canvas"}, "audio": {"data": base64.b64encode(audio.read_bytes()).decode("ascii"), "format": "mp3", "codec": "mp3", "rate": 16000}, "request": {"model_name": "bigmodel", "show_utterances": True, "enable_speaker_info": True, "enable_itn": True, "enable_punc": True, "enable_ddc": False}}
        base = config["baseUrl"].removesuffix("/submit").removesuffix("/query")
        submit = self._post_doubao(base + "/submit", headers=headers, payload=body)
        submit.raise_for_status()
        # AUC v3 reports submit success in headers and intentionally has an
        # empty body.  Treating it as JSON either hides an authorization error
        # or raises a JSON decoder error before the actual task can be polled.
        submit_status = str(submit.headers.get("X-Api-Status-Code") or "").strip()
        submit_message = str(submit.headers.get("X-Api-Message") or "").strip()
        if submit_status != "20000000":
            detail = submit_message or (f"status={submit_status}" if submit_status else f"HTTP {submit.status_code}")
            raise RuntimeError(f"Doubao ASR submit failed: {detail}")
        log_id = str(submit.headers.get("X-Tt-Logid") or "").strip()
        query_headers = dict(headers)
        # The provider associates the query with this trace id.  Without it a
        # request may remain in the queued/processing state forever.
        if log_id:
            query_headers["X-Tt-Logid"] = log_id
        deadline = time.monotonic() + 600
        while time.monotonic() < deadline:
            query = self._post_doubao(base + "/query", headers=query_headers, payload={})
            query.raise_for_status()
            query_status = str(query.headers.get("X-Api-Status-Code") or "").strip()
            query_message = str(query.headers.get("X-Api-Message") or "").strip()
            if query_status == "20000000":
                try:
                    data = query.json()
                except ValueError as exc:
                    raise RuntimeError("Doubao ASR completed without a recognition result") from exc
                return self._segments(data, duration_sec)
            if query_status in {"20000001", "20000002", ""}:
                time.sleep(2)
                continue
            detail = query_message or (f"status={query_status}" if query_status else f"HTTP {query.status_code}")
            if query_status == "20000003":
                detail = "the audio contains no recognizable speech"
            raise RuntimeError(f"Doubao ASR query failed: {detail}")
        raise RuntimeError("Doubao ASR recognition timed out")

    def _run(self, task_id: str) -> None:
        task = self._update(task_id, status="running", progress=0.02, stage="model-prepare", message="Preparing audio for subtitles", startedAt=int(time.time() * 1000))
        try:
            if not task or self._cancelled(task_id): raise RuntimeError("Cancelled")
            if task["kind"] != "audioVoiceAnalyze":
                result = self._run_edit(task["kind"], task["payload"])
                if self._cancelled(task_id): raise RuntimeError("Cancelled")
                self._update(task_id, status="complete", progress=1.0, message="Complete", result=result, finishedAt=int(time.time() * 1000))
                return
            source = Path(self.resolve_path(task["payload"].get("src")))
            if not source.is_file(): raise FileNotFoundError("Source media not found")
            duration = self._probe_duration(source)
            if duration <= 0: raise RuntimeError("Source media duration is unavailable")
            work_dir = self.output_dir / "AudioVoiceAnalyze"; segment_dir = self.output_dir / "AudioVoiceSegments"
            work_dir.mkdir(parents=True, exist_ok=True); segment_dir.mkdir(parents=True, exist_ok=True)
            asr_audio = work_dir / f"source_asr_{uuid.uuid4().hex}.mp3"
            self._run_command(["ffmpeg", "-y", "-i", str(source), "-map", "0:a:0", "-vn", "-ac", "1", "-ar", "16000", "-c:a", "libmp3lame", "-b:a", "64k", str(asr_audio)])
            self._update(task_id, progress=0.18, stage="transcribe", message="Recognizing subtitles")
            segments = self._transcribe_doubao(asr_audio, duration)
            if self._cancelled(task_id):
                raise RuntimeError("Cancelled")
            if not segments: segments = [{"id": "audio-voice-segment-1", "startMs": 0, "endMs": round(duration * 1000), "sourceText": ""}]
            source_audio = work_dir / f"source_audio_{uuid.uuid4().hex}.mp3"
            self._run_command(["ffmpeg", "-y", "-i", str(source), "-map", "0:a:0", "-vn", "-c:a", "libmp3lame", "-b:a", "192k", str(source_audio)])
            for index, segment in enumerate(segments):
                if self._cancelled(task_id): raise RuntimeError("Cancelled")
                clip = segment_dir / f"segment_{index + 1}_{uuid.uuid4().hex}.mp3"
                self._run_command(["ffmpeg", "-y", "-ss", str(segment["startMs"] / 1000), "-i", str(source_audio), "-t", str((segment["endMs"] - segment["startMs"]) / 1000), "-vn", "-c:a", "libmp3lame", "-b:a", "192k", str(clip)])
                segment["sourceAudioLocalPath"] = clip.relative_to(self.state_dir).as_posix(); segment["sourceAudioUrl"] = "/" + segment["sourceAudioLocalPath"]
                self._update(task_id, progress=min(0.96, 0.56 + index / max(1, len(segments)) * .4), stage="slice", message="Cutting sentence audio")
            source_local = source_audio.relative_to(self.state_dir).as_posix()
            result = {"success": True, "durationSec": duration, "sourceAudio": {"localPath": source_local, "url": "/" + source_local}, "asr": {"provider": "doubao", "baseUrl": self._asr_config()["baseUrl"], "fallbackReason": ""}, "segments": segments}
            self._update(task_id, status="complete", progress=1.0, message="Complete", result=result, finishedAt=int(time.time() * 1000))
        except Exception as exc:
            cancelled = self._cancelled(task_id) or str(exc) == "Cancelled"
            self._update(task_id, status="cancelled" if cancelled else "failed", message="Cancelled" if cancelled else "Failed", error="" if cancelled else str(exc)[:1000], finishedAt=int(time.time() * 1000))

    def _local_operation(self, route: str, payload: dict) -> dict:
        if self.local_media_operation is None:
            raise RuntimeError("Local media operation is unavailable")
        response = self.local_media_operation(route, json.dumps(payload).encode("utf-8"))
        if not response or response.get("kind") != "json_ok":
            raise RuntimeError(str((response or {}).get("message") or "Local media processing failed"))
        return response["data"]

    def _run_edit(self, kind: str, payload: dict) -> dict:
        args = payload.get("args") or {}
        if kind == "audioCut":
            return self._local_operation("/api/v2/audio/cut", {**args, "src": payload.get("src")})
        if kind == "audioCompose":
            return self._local_operation("/api/v2/audio/compose", {**args, "srcs": payload.get("srcs") or args.get("srcs")})
        if kind == "mediaClipExport":
            return self._local_operation("/api/v2/video/clip_export", {**args, "src": payload.get("src")})
        if kind == "videoReverse":
            return self._local_operation("/api/v2/video/reverse", {"src": payload.get("src")})

        # Port the desktop audioVoiceCompose timeline rules: each clip starts at
        # its own time, gaps are silent, overlaps mix without normalization, and
        # the source video is retained with only its audio replaced.
        source = Path(self.resolve_path(payload.get("src") or args.get("src")))
        if not source.is_file(): raise FileNotFoundError("Source media not found")
        source_kind = args.get("sourceKind", payload.get("sourceKind", "video"))
        output_kind = args.get("outputKind", payload.get("outputKind", source_kind))
        if source_kind not in {"audio", "video"} or output_kind not in {"audio", "video"} or (source_kind == "audio" and output_kind == "video"):
            raise ValueError("Invalid voice compose media kind")
        raw_clips = args.get("clips", payload.get("clips"))
        if not isinstance(raw_clips, list) or not 1 <= len(raw_clips) <= 100:
            raise ValueError("Voice composition requires 1-100 clips")
        clips = []
        for clip in raw_clips:
            local = Path(self.resolve_path(clip.get("src") or clip.get("localPath") or clip.get("path") or clip.get("audioUrl")))
            if not local.is_file(): raise FileNotFoundError("Voice clip not found")
            start = max(0, float(clip.get("startMs", clip.get("timelineStartMs", 0))) / 1000)
            explicit = float(clip.get("durationMs") or 0) / 1000 or float(clip.get("durationSec") or 0)
            duration = explicit or self._probe_duration(local) or (float(clip.get("endMs", clip.get("timelineEndMs", 0))) / 1000 - start)
            if not math.isfinite(start) or not math.isfinite(duration) or duration <= 0:
                raise ValueError("Invalid voice clip timing")
            clips.append((local, start, duration))
        duration = float(args.get("durationSec", payload.get("durationSec", 0)) or 0) or float(args.get("durationMs", payload.get("durationMs", 0)) or 0) / 1000 or self._probe_duration(source)
        if not math.isfinite(duration) or duration <= 0: raise ValueError("Invalid voice composition duration")
        video = output_kind == "video"
        folder = self.output_dir / ("AudioVoiceVideo" if video else "AudioVoiceAudio")
        folder.mkdir(parents=True, exist_ok=True)
        target = folder / f"voice_compose_{uuid.uuid4().hex}.{'mp4' if video else 'm4a' if source_kind == 'video' else 'mp3'}"
        command = ["ffmpeg", "-y"] + (["-i", str(source)] if video else [])
        for local, _, _ in clips: command += ["-i", str(local)]
        filters = []
        for i, (_, start, length) in enumerate(clips):
            offset = round(start * 1000)
            filters.append(f"[{i + int(video)}:a]aformat=sample_rates=44100:channel_layouts=stereo,atrim=0:{length},asetpts=PTS-STARTPTS,adelay={offset}|{offset}[av{i}]")
        mix = "[av0]apad" if len(clips) == 1 else "".join(f"[av{i}]" for i in range(len(clips))) + f"amix=inputs={len(clips)}:duration=longest:normalize=0,apad"
        filters.append(mix + f",atrim=0:{duration}[a]")
        command += ["-filter_complex", ";".join(filters)]
        if video: command += ["-map", "0:v:0", "-c:v", "libx264", "-pix_fmt", "yuv420p", "-preset", "fast", "-movflags", "+faststart"]
        command += ["-map", "[a]", "-t", str(duration), "-c:a", "aac" if source_kind == "video" else "libmp3lame", "-b:a", "192k", str(target)]
        self._run_command(command)
        local = target.resolve().relative_to(self.state_dir.resolve()).as_posix()
        result = {"success": True, "filename": target.name, "localPath": local, "path": local, "url": "/" + local, "audioDuration": duration}
        if video:
            meta = self._local_operation("/api/v2/video/meta", {"src": local})
            result.update(videoDuration=duration, videoWidth=meta.get("width", 0), videoHeight=meta.get("height", 0), fps=meta.get("fps", 0))
            result.update(self._local_operation("/api/v2/video/first_frame", {"src": local}))
        return result
