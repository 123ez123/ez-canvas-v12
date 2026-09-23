"""V7 behavior reconstruction of ``local_media_processing_route_service``.

The command lines, route names, output directories, error strings and returned metadata
are grounded in the shipped Nuitka constant stream and frontend request contracts.
This file is a forensic source-equivalent, not byte-identical lost source.
"""
from __future__ import annotations

import hashlib
import json
import math
import os
import random
import subprocess
import time
from typing import Any

VIDEO_CLIP_FPS_OPTIONS = (24, 25, 30, 50, 60)
STORYBOARD_FRAME_DEFAULT_COUNT = 20
STORYBOARD_FRAME_MAX_COUNT = 100


def _parse_ratio(value: Any) -> float:
    text = str(value or "").strip()
    if not text or text == "0/0":
        return 0.0
    if "/" in text:
        numerator, denominator = text.split("/", 1)
        try:
            denominator_value = float(denominator)
            return float(numerator) / denominator_value if denominator_value else 0.0
        except (TypeError, ValueError, ZeroDivisionError):
            return 0.0
    try:
        return float(text)
    except (TypeError, ValueError):
        return 0.0


def _normalize_fps_int(value: Any) -> int:
    try:
        fps = _parse_ratio(value) if isinstance(value, str) else float(value or 0)
    except (TypeError, ValueError):
        fps = 0.0
    return int(round(fps)) if fps > 0 else 0


def _normalize_requested_clip_fps(value: Any) -> int:
    fps = _normalize_fps_int(value)
    if fps <= 0:
        return 0
    closest = VIDEO_CLIP_FPS_OPTIONS[0]
    closest_delta = abs(fps - closest)
    for bucket in VIDEO_CLIP_FPS_OPTIONS[1:]:
        delta = abs(fps - bucket)
        if delta < closest_delta:
            closest, closest_delta = bucket, delta
    return int(closest)


def _normalize_storyboard_frame_count(value: Any) -> int:
    try:
        count = int(value)
    except (TypeError, ValueError):
        count = STORYBOARD_FRAME_DEFAULT_COUNT
    return max(1, min(STORYBOARD_FRAME_MAX_COUNT, count))


def _format_storyboard_frame_time(value: Any) -> str:
    return f"{max(0.0, float(value or 0)):.3f}"


def _build_equal_storyboard_segments(duration_sec: float, count: int) -> list[dict[str, float]]:
    duration_sec = max(0.0, float(duration_sec or 0))
    count = _normalize_storyboard_frame_count(count)
    if duration_sec <= 0:
        return []
    step = duration_sec / count
    segments = []
    for index in range(count):
        start = index * step
        end = duration_sec if index == count - 1 else (index + 1) * step
        segments.append({"start": start, "end": end, "duration": end - start})
    return segments


def _merge_storyboard_segments_to_limit(segments, limit):
    out = [dict(x) for x in (segments or []) if float(x.get("end", 0)) > float(x.get("start", 0))]
    limit = max(1, int(limit or 1))
    while len(out) > limit:
        shortest_i = min(range(len(out)), key=lambda i: float(out[i]["end"]) - float(out[i]["start"]))
        if shortest_i == 0:
            neighbour = 1
        elif shortest_i == len(out) - 1:
            neighbour = shortest_i - 1
        else:
            left_d = float(out[shortest_i - 1]["end"]) - float(out[shortest_i - 1]["start"])
            right_d = float(out[shortest_i + 1]["end"]) - float(out[shortest_i + 1]["start"])
            neighbour = shortest_i - 1 if left_d <= right_d else shortest_i + 1
        a, b = sorted((shortest_i, neighbour))
        merged = {"start": float(out[a]["start"]), "end": float(out[b]["end"])}
        merged["duration"] = merged["end"] - merged["start"]
        out[a : b + 1] = [merged]
    return out


def _resolve_storyboard_frame_segments(duration_sec, detected, count, exact_count=False):
    count = _normalize_storyboard_frame_count(count)
    detected = list(detected or [])
    if exact_count:
        # Exact-count mode must be deterministic even if scene detection returns fewer cuts.
        return _build_equal_storyboard_segments(duration_sec, count)
    if detected:
        return _merge_storyboard_segments_to_limit(detected, count)
    return _build_equal_storyboard_segments(duration_sec, count)


def _parse_json_object(body):
    if isinstance(body, (bytes, bytearray)):
        body = bytes(body).decode("utf-8")
    data = json.loads(body or "{}")
    if not isinstance(data, dict):
        raise ValueError("Invalid JSON")
    return data


def _new_filename(prefix, ext):
    ts = int(time.time() * 1000)
    rand_str = random.randint(1000, 9999)
    return f"{prefix}_{ts}_{rand_str}.{str(ext).lstrip('.')}"


def _relative_url(rel_path: str) -> str:
    return "/" + rel_path.replace("\\", "/").lstrip("/")


class LocalMediaProcessingRouteService:
    def __init__(
        self,
        output_dir_getter,
        resolve_local_virtual_path,
        read_body=None,
        path_exists=os.path.exists,
        ffmpeg_getter=lambda: "ffmpeg",
        ffprobe_getter=lambda: "ffprobe",
    ):
        self._get_output_dir = output_dir_getter
        self._resolve_local_virtual_path = resolve_local_virtual_path
        self._read_body = read_body
        self._path_exists = path_exists
        self._get_ffmpeg = ffmpeg_getter
        self._get_ffprobe = ffprobe_getter

    @staticmethod
    def _json_ok(data):
        return {"kind": "json_ok", "data": data}

    @staticmethod
    def _json_err(code, message):
        return {"kind": "json_err", "code": int(code), "message": str(message)}

    @staticmethod
    def _parse_json_object(body):
        return _parse_json_object(body)

    @staticmethod
    def _startupinfo():
        # Native has a Windows startup-info helper; keeping it portable is equivalent.
        if os.name != "nt":
            return None
        info = subprocess.STARTUPINFO()
        info.dwFlags |= subprocess.STARTF_USESHOWWINDOW
        return info

    @staticmethod
    def _parse_ratio(value):
        return _parse_ratio(value)

    @staticmethod
    def _normalize_fps_int(value):
        return _normalize_fps_int(value)

    @staticmethod
    def _normalize_requested_clip_fps(value):
        return _normalize_requested_clip_fps(value)

    def _output_dir(self):
        return os.path.abspath(self._get_output_dir())

    def _ffmpeg(self):
        return self._get_ffmpeg()

    def _ffprobe(self):
        return self._get_ffprobe()

    def _read_json_request(self, handler):
        if self._read_body is None:
            raise ValueError("Invalid JSON")
        return self._parse_json_object(self._read_body(handler))

    def _validate_src_path(self, src, missing_message="Source video not found"):
        src = str(src or "").strip()
        if not src:
            raise ValueError("Missing src")
        safe_src = src.replace("\\", "/")
        norm_src = safe_src.lstrip("/")
        if safe_src.startswith(("../", "..\\")) or ".." in norm_src.split("/"):
            raise ValueError("Invalid src path")
        local_src = self._resolve_local_virtual_path(src)
        if not local_src or not self._path_exists(local_src):
            raise FileNotFoundError(missing_message)
        return os.path.abspath(local_src)

    @staticmethod
    def _new_filename(prefix, ext):
        return _new_filename(prefix, ext)

    @staticmethod
    def _run_process(cmd, timeout=120, startupinfo=None):
        process = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, startupinfo=startupinfo)
        try:
            stdout, stderr = process.communicate(timeout=timeout)
        except subprocess.TimeoutExpired:
            process.kill()
            process.communicate()
            raise TimeoutError("FFmpeg process timeout")
        return process.returncode, stdout.decode("utf-8", "ignore"), stderr.decode("utf-8", "ignore")

    def _read_ffprobe_json(self, path, show_entries, select_streams=None):
        cmd = [self._ffprobe(), "-v", "error"]
        if select_streams:
            cmd += ["-select_streams", select_streams]
        cmd += ["-show_entries", show_entries, "-of", "json", path]
        returncode, stdout, _ = self._run_process(cmd, timeout=30, startupinfo=self._startupinfo())
        if returncode != 0:
            raise RuntimeError("FFprobe failed")
        try:
            data = json.loads(stdout or "{}")
        except json.JSONDecodeError as exc:
            raise RuntimeError("FFprobe failed") from exc
        return data if isinstance(data, dict) else {}

    def _ffprobe_video_fps_int(self, path, startupinfo=None):
        meta = self._read_ffprobe_json(path, "stream=avg_frame_rate,r_frame_rate", "v:0")
        streams = meta.get("streams") or []
        stream = streams[0] if streams else {}
        avg = stream.get("avg_frame_rate")
        fallback = stream.get("r_frame_rate")
        return self._normalize_fps_int(avg or fallback)

    def _ffprobe_has_audio(self, path, startupinfo=None):
        cmd = [self._ffprobe(), "-v", "error", "-select_streams", "a:0", "-show_entries", "stream=codec_type", "-of", "default=nw=1:nk=1", path]
        returncode, stdout, _ = self._run_process(cmd, timeout=30, startupinfo=startupinfo or self._startupinfo())
        return returncode == 0 and "audio" in str(stdout or "").lower()

    def _ffprobe_video_wh(self, path, startupinfo=None):
        meta = self._read_ffprobe_json(path, "stream=width,height", "v:0")
        streams = meta.get("streams") or []
        stream = streams[0] if streams else {}
        width, height = int(stream.get("width") or 0), int(stream.get("height") or 0)
        if width <= 0 or height <= 0:
            raise RuntimeError("FFprobe failed: missing width/height")
        return width, height

    def _extract_video_poster_fields(self, local_src, duration_sec=0, count=1):
        try:
            stat_result = os.stat(local_src)
            norm_src = os.path.abspath(local_src)
            signature = f"{norm_src}|{getattr(stat_result, 'st_mtime_ns', int(stat_result.st_mtime*1e9))}|{stat_result.st_size}"
            digest = hashlib.sha1(signature.encode("utf-8", "ignore")).hexdigest()
            thumb_dir = os.path.join(self._output_dir(), "VideoThumbs")
            os.makedirs(thumb_dir, exist_ok=True)
            filename = f"vthumb_{digest}.jpg"
            out_path = os.path.join(thumb_dir, filename)
            if not os.path.isfile(out_path):
                cmd = [self._ffmpeg(), "-y", "-ss", "0", "-i", local_src, "-frames:v", "1", "-vf", "scale=240:-2", "-q:v", "8", "-an", out_path]
                returncode, _, stderr = self._run_process(cmd, timeout=120, startupinfo=self._startupinfo())
                if returncode != 0:
                    raise RuntimeError("FFmpeg first_frame error: " + (stderr.strip() or "FFmpeg processing failed"))
            rel_path = "output/VideoThumbs/" + filename
            return {"posterLocalPath": rel_path, "thumbLocalPath": rel_path, "posterUrl": _relative_url(rel_path), "thumbUrl": _relative_url(rel_path)}
        except Exception:
            raise

    @staticmethod
    def _normalize_storyboard_frame_count(value):
        return _normalize_storyboard_frame_count(value)

    @staticmethod
    def _format_storyboard_frame_time(value):
        return _format_storyboard_frame_time(value)

    def _ffprobe_duration_sec(self, path, startupinfo=None):
        cmd = [self._ffprobe(), "-v", "error", "-show_entries", "format=duration", "-of", "default=nw=1:nk=1", path]
        try:
            returncode, stdout, _ = self._run_process(cmd, timeout=30, startupinfo=startupinfo or self._startupinfo())
        except TimeoutError as exc:
            raise TimeoutError("FFprobe process timeout") from exc
        if returncode != 0:
            raise RuntimeError("Error reading video duration")
        try:
            duration = float(str(stdout or "0").strip())
        except ValueError:
            duration = 0.0
        return max(0.0, duration)

    @staticmethod
    def _merge_storyboard_segments_to_limit(segments, limit):
        return _merge_storyboard_segments_to_limit(segments, limit)

    @staticmethod
    def _build_equal_storyboard_segments(duration_sec, count):
        return _build_equal_storyboard_segments(duration_sec, count)

    def _detect_storyboard_scene_segments(self, local_src, duration_sec, count):
        try:
            from scenedetect import SceneManager, open_video
            from scenedetect.detectors import ContentDetector
        except Exception:
            return []
        try:
            video = open_video(local_src)
            fps = float(getattr(video, "frame_rate", 0) or 0)
            scene_manager = SceneManager()
            min_scene_len = max(6, int(round(fps * 0.2))) if fps > 0 else 15
            scene_manager.add_detector(ContentDetector(threshold=23.0, min_scene_len=min_scene_len))
            scene_manager.detect_scenes(video, show_progress=False)
            scene_list = scene_manager.get_scene_list()
            segments = []
            for start_tc, end_tc in scene_list:
                start, end = float(start_tc.get_seconds()), float(end_tc.get_seconds())
                if end > start:
                    segments.append({"start": start, "end": end, "duration": end - start})
            return self._merge_storyboard_segments_to_limit(segments, count)
        except Exception:
            return []

    def _resolve_storyboard_frame_segments(self, local_src, duration_sec, count, exact_count=False):
        detected = [] if exact_count else self._detect_storyboard_scene_segments(local_src, duration_sec, count)
        return _resolve_storyboard_frame_segments(duration_sec, detected, count, exact_count)

    def _ensure_out_dir(self, name):
        path = os.path.join(self._output_dir(), name)
        os.makedirs(path, exist_ok=True)
        return path

    @staticmethod
    def _success_path(rel_path, **extra):
        return {"success": True, "localPath": rel_path, "url": _relative_url(rel_path), **extra}

    def _handle_video_storyboard_frames(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        src_path = data.get("src")
        options = data.get("options") if isinstance(data.get("options"), dict) else {}
        count = self._normalize_storyboard_frame_count(options.get("maxFrames", options.get("frameCount", STORYBOARD_FRAME_DEFAULT_COUNT)))
        exact_count = options.get("exactCount") is True
        local_src = self._validate_src_path(src_path, "Source video not found")
        duration_sec = self._ffprobe_duration_sec(local_src, self._startupinfo())
        if duration_sec <= 0:
            raise RuntimeError("No storyboard frames could be resolved")
        stat_result = os.stat(local_src)
        norm_src = os.path.abspath(local_src)
        signature = f"{norm_src}|{getattr(stat_result,'st_mtime_ns',int(stat_result.st_mtime*1e9))}|{stat_result.st_size}|{count}|{exact_count}"
        digest = hashlib.sha1(signature.encode("utf-8", "ignore")).hexdigest()[:16]
        frame_dir = os.path.join(self._ensure_out_dir("StoryboardFrames"), digest)
        os.makedirs(frame_dir, exist_ok=True)
        segments = self._resolve_storyboard_frame_segments(local_src, duration_sec, count, exact_count)
        if not segments:
            raise RuntimeError("No storyboard frames could be resolved")
        frames = []
        for index, segment in enumerate(segments, 1):
            start, end = float(segment["start"]), float(segment["end"])
            duration = max(0.0, end - start)
            capture_time = start + duration * 0.5
            filename = f"frame_{index:03d}-{self._format_storyboard_frame_time(start)}-{self._format_storyboard_frame_time(end)}.jpg"
            out_path = os.path.join(frame_dir, filename)
            if not os.path.isfile(out_path):
                cmd = [self._ffmpeg(), "-y", "-ss", self._format_storyboard_frame_time(capture_time), "-i", local_src, "-frames:v", "1", "-vf", "scale=480:-2", "-q:v", "5", "-an", out_path]
                returncode, _, stderr = self._run_process(cmd, timeout=120, startupinfo=self._startupinfo())
                if returncode != 0:
                    raise RuntimeError("FFmpeg storyboard frame error: " + stderr.strip())
            rel_path = f"output/StoryboardFrames/{digest}/{filename}"
            frames.append({"index": index, "start": start, "end": end, "duration": duration, "captureTime": capture_time, "localPath": rel_path, "url": _relative_url(rel_path)})
        return {"success": True, "src": src_path, "duration": duration_sec, "frames": frames}

    def _handle_video_cut(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        src_path = str(data.get("src") or "").strip()
        start_sec, end_sec = float(data.get("start") or 0), float(data.get("end") or 0)
        if not src_path or end_sec <= start_sec:
            raise ValueError("Invalid parameters")
        local_src = self._validate_src_path(src_path, "Source video not found")
        cut_dir = self._ensure_out_dir("CutVideo")
        filename = self._new_filename("cut", "mp4")
        out_path = os.path.join(cut_dir, filename)
        cmd = [self._ffmpeg(), "-y", "-ss", str(start_sec), "-i", local_src, "-t", str(end_sec-start_sec), "-c:v", "libx264", "-preset", "fast", "-c:a", "aac"]
        fps_int = self._normalize_requested_clip_fps(data.get("fps", data.get("frameRate")))
        if fps_int:
            cmd += ["-r", str(fps_int)]
        cmd += [out_path]
        returncode, _, stderr = self._run_process(cmd, timeout=300, startupinfo=self._startupinfo())
        if returncode != 0:
            raise RuntimeError("FFmpeg error: " + stderr.strip())
        rel_path = "output/CutVideo/" + filename
        return self._success_path(rel_path, filename=filename, durationSec=end_sec-start_sec)

    def _handle_audio_cut(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        src_path = str(data.get("src") or "").strip()
        start_sec, end_sec = float(data.get("start") or 0), float(data.get("end") or 0)
        if not src_path or end_sec <= start_sec:
            raise ValueError("Invalid parameters")
        local_src = self._validate_src_path(src_path, "Source audio not found")
        out_dir = self._ensure_out_dir("CutAudio")
        filename = self._new_filename("cut", "mp3")
        out_path = os.path.join(out_dir, filename)
        cmd = [self._ffmpeg(), "-y", "-ss", str(start_sec), "-i", local_src, "-t", str(end_sec-start_sec), "-vn", "-c:a", "libmp3lame", "-b:a", "192k", out_path]
        returncode, _, stderr = self._run_process(cmd, timeout=300, startupinfo=self._startupinfo())
        if returncode != 0:
            raise RuntimeError("FFmpeg error: " + stderr.strip())
        rel_path = "output/CutAudio/" + filename
        return self._success_path(rel_path, filename=filename, durationSec=end_sec-start_sec)

    def _handle_video_clip_export(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        src_path = str(data.get("src") or data.get("videoSrc") or "").strip()
        audio_src_path = str(data.get("audioSrc") or "").strip()
        start_sec, end_sec = float(data.get("start", data.get("videoStart", 0)) or 0), float(data.get("end", data.get("videoEnd", 0)) or 0)
        audio_start_sec = float(data.get("audioStart") or 0)
        audio_end_sec = float(data.get("audioEnd") or max(0, end_sec-start_sec))
        if not src_path or end_sec <= start_sec:
            raise ValueError("Invalid parameters")
        if audio_src_path and audio_end_sec <= audio_start_sec:
            raise ValueError("Invalid audio parameters")
        local_src = self._validate_src_path(src_path, "Source video not found")
        local_audio_src = self._validate_src_path(audio_src_path, "Source audio not found") if audio_src_path else ""
        out_dir = self._ensure_out_dir("ClipVideo")
        filename = self._new_filename("clip", "mp4")
        out_path = os.path.join(out_dir, filename)
        startupinfo = self._startupinfo()
        width, height = self._ffprobe_video_wh(local_src, startupinfo)
        video_duration = end_sec - start_sec
        fps_int = self._normalize_requested_clip_fps(data.get("fps")) or self._ffprobe_video_fps_int(local_src, startupinfo)
        cmd = [self._ffmpeg(), "-y", "-ss", str(start_sec), "-i", local_src, "-t", str(video_duration)]
        if local_audio_src:
            audio_duration = max(0.0, min(audio_end_sec-audio_start_sec, video_duration))
            cmd += ["-ss", str(audio_start_sec), "-i", local_audio_src, "-filter_complex", "[1:a]aformat=sample_rates=44100:channel_layouts=stereo,asetpts=PTS-STARTPTS,apad[a]", "-map", "0:v:0", "-map", "[a]"]
            cmd += ["-t", str(audio_duration or video_duration)]
        else:
            cmd += ["-map", "0:v:0", "-map", "0:a?"]
        cmd += ["-c:v", "libx264", "-pix_fmt", "yuv420p", "-profile:v", "high", "-preset", "fast", "-c:a", "aac"]
        if fps_int:
            cmd += ["-r", str(fps_int)]
        cmd += ["-movflags", "+faststart", out_path]
        returncode, _, stderr = self._run_process(cmd, timeout=600, startupinfo=startupinfo)
        if returncode != 0:
            raise RuntimeError("FFmpeg clip export failed: " + (stderr.strip() or "unknown error"))
        rel_path = "output/ClipVideo/" + filename
        payload = self._success_path(rel_path, videoDuration=video_duration, videoWidth=width, videoHeight=height, videoFps=fps_int, fps=fps_int)
        try:
            payload.update(self._extract_video_poster_fields(out_path, video_duration, 1))
        except Exception:
            pass
        return payload

    def _handle_audio_compose(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        sources = data.get("srcs", data.get("sources"))
        if not isinstance(sources, list) or len(sources) < 2:
            raise ValueError("Invalid srcs")
        if len(sources) > 100:
            raise ValueError("Too many clips")
        abs_sources = [self._validate_src_path(source, "Source audio not found") for source in sources]
        startupinfo = self._startupinfo()
        for source in abs_sources:
            if not self._ffprobe_has_audio(source, startupinfo):
                raise ValueError("Source audio has no audio stream")
        out_dir = self._ensure_out_dir("ComposeAudio")
        filename = self._new_filename("compose", "mp3")
        out_path = os.path.join(out_dir, filename)
        cmd = [self._ffmpeg(), "-y"]
        for path in abs_sources:
            cmd += ["-i", path]
        parts = [f"[{index}:a]aformat=sample_rates=44100:channel_layouts=stereo,asetpts=PTS-STARTPTS[a{index}]" for index in range(len(abs_sources))]
        parts.append("".join(f"[a{index}]" for index in range(len(abs_sources))) + f"concat=n={len(abs_sources)}:v=0:a=1[a]")
        cmd += ["-filter_complex", ";".join(parts), "-map", "[a]", "-c:a", "libmp3lame", "-b:a", "192k", out_path]
        returncode, _, stderr = self._run_process(cmd, timeout=600, startupinfo=startupinfo)
        if returncode != 0:
            raise RuntimeError("FFmpeg audio compose failed: " + stderr.strip())
        rel_path = "output/ComposeAudio/" + filename
        return self._success_path(rel_path)

    def _handle_video_reverse(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        local_src = self._validate_src_path(data.get("src"), "Source video not found")
        startupinfo = self._startupinfo()
        if self._ffprobe_video_wh(local_src, startupinfo)[0] <= 0:
            raise ValueError("Source video has no video stream")
        has_audio = self._ffprobe_has_audio(local_src, startupinfo)
        out_dir = self._ensure_out_dir("ReverseVideo")
        filename = self._new_filename("reverse", "mp4")
        out_path = os.path.join(out_dir, filename)
        filters = "[0:v]reverse,setpts=PTS-STARTPTS,format=yuv420p[v]"
        if has_audio:
            filters += ";[0:a]areverse,asetpts=PTS-STARTPTS[a]"
        cmd = [self._ffmpeg(), "-y", "-i", local_src, "-filter_complex", filters, "-map", "[v]"]
        if has_audio:
            cmd += ["-map", "[a]"]
        cmd += ["-c:v", "libx264", "-pix_fmt", "yuv420p", "-profile:v", "high", "-preset", "fast"]
        if has_audio:
            cmd += ["-c:a", "aac"]
        cmd += [out_path]
        returncode, _, stderr = self._run_process(cmd, timeout=900, startupinfo=startupinfo)
        if returncode != 0:
            raise RuntimeError("FFmpeg video reverse failed: " + stderr.strip())
        rel_path = "output/ReverseVideo/" + filename
        return self._success_path(rel_path)

    def _handle_video_separate_audio_video(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        local_src = self._validate_src_path(data.get("src"), "Source video not found")
        startupinfo = self._startupinfo()
        if not self._ffprobe_has_audio(local_src, startupinfo):
            raise ValueError("当前视频没有可分离的音频")
        video_dir, audio_dir = self._ensure_out_dir("SeparateVideo"), self._ensure_out_dir("SeparateAudio")
        video_filename, audio_filename = self._new_filename("video", "mp4"), self._new_filename("audio", "mp3")
        video_path, audio_path = os.path.join(video_dir, video_filename), os.path.join(audio_dir, audio_filename)
        video_cmd = [self._ffmpeg(), "-y", "-i", local_src, "-map", "0:v:0", "-an", "-c:v", "copy", video_path]
        returncode, _, stderr = self._run_process(video_cmd, timeout=300, startupinfo=startupinfo)
        if returncode != 0:
            raise RuntimeError("FFmpeg video separation failed: " + stderr.strip())
        audio_cmd = [self._ffmpeg(), "-y", "-i", local_src, "-map", "0:a:0", "-vn", "-c:a", "libmp3lame", "-b:a", "192k", audio_path]
        returncode, _, stderr = self._run_process(audio_cmd, timeout=300, startupinfo=startupinfo)
        if returncode != 0:
            raise RuntimeError("FFmpeg audio separation failed: " + stderr.strip())
        video_rel_path, audio_rel_path = "output/SeparateVideo/" + video_filename, "output/SeparateAudio/" + audio_filename
        return {"success": True, "video": {"localPath": video_rel_path, "url": _relative_url(video_rel_path)}, "audio": {"localPath": audio_rel_path, "url": _relative_url(audio_rel_path)}}

    def _handle_video_compose(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        sources = data.get("srcs", data.get("sources"))
        if not isinstance(sources, list) or len(sources) < 2:
            raise ValueError("Invalid srcs")
        if len(sources) > 100:
            raise ValueError("Too many clips")
        abs_sources = [self._validate_src_path(source, "Source video not found") for source in sources]
        startupinfo = self._startupinfo()
        wh = [self._ffprobe_video_wh(path, startupinfo) for path in abs_sources]
        target_w = max(width for width, _ in wh)
        target_h = max(height for _, height in wh)
        fps_int = max([self._ffprobe_video_fps_int(path, startupinfo) for path in abs_sources] + [30])
        fps_int = self._normalize_requested_clip_fps(fps_int) or 30
        has_audio = [self._ffprobe_has_audio(path, startupinfo) for path in abs_sources]
        out_dir = self._ensure_out_dir("ComposeVideo")
        filename = self._new_filename("compose", "mp4")
        out_path = os.path.join(out_dir, filename)
        cmd = [self._ffmpeg(), "-y"]
        for path in abs_sources:
            cmd += ["-i", path]
        parts = []
        concat_inputs = []
        for index, path in enumerate(abs_sources):
            parts.append(f"[{index}:v]scale={target_w}:{target_h}:force_original_aspect_ratio=decrease,pad={target_w}:{target_h}:(ow-iw)/2:(oh-ih)/2,setsar=1,fps={fps_int},format=yuv420p,setpts=PTS-STARTPTS[v{index}]")
            if has_audio[index]:
                parts.append(f"[{index}:a]aformat=sample_rates=44100:channel_layouts=stereo,asetpts=PTS-STARTPTS[a{index}]")
            else:
                # Native constructs concat with optional audio.  Generate silence for deterministic A/V concat.
                duration = max(0.001, self._ffprobe_duration_sec(path, startupinfo))
                parts.append(f"anullsrc=channel_layout=stereo:sample_rate=44100,atrim=duration={duration},asetpts=PTS-STARTPTS[a{index}]")
            concat_inputs.append(f"[v{index}][a{index}]")
        parts.append("".join(concat_inputs) + f"concat=n={len(abs_sources)}:v=1:a=1[v][a]")
        cmd += ["-filter_complex", ";".join(parts), "-map", "[v]", "-map", "[a]", "-c:v", "libx264", "-pix_fmt", "yuv420p", "-profile:v", "high", "-preset", "fast", "-c:a", "aac", "-movflags", "+faststart", out_path]
        returncode, _, stderr = self._run_process(cmd, timeout=900, startupinfo=startupinfo)
        if returncode != 0:
            raise RuntimeError("FFmpeg compose failed: " + stderr.strip())
        rel_path = "output/ComposeVideo/" + filename
        duration = self._ffprobe_duration_sec(out_path, startupinfo)
        payload = self._success_path(rel_path, videoDuration=duration, videoWidth=target_w, videoHeight=target_h, videoFps=fps_int, fps=fps_int)
        try:
            payload.update(self._extract_video_poster_fields(out_path, duration, 1))
        except Exception:
            pass
        return payload

    def _handle_video_meta(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        local_src = self._validate_src_path(data.get("src"), "Source video not found")
        meta = self._read_ffprobe_json(local_src, "format=duration:stream=avg_frame_rate,r_frame_rate,nb_frames,duration,width,height")
        streams = meta.get("streams") or []
        stream = streams[0] if streams else {}
        fmt = meta.get("format") or {}
        duration = _parse_ratio(fmt.get("duration") or stream.get("duration"))
        fps = _parse_ratio(stream.get("avg_frame_rate") or stream.get("r_frame_rate"))
        try:
            frame_count = int(stream.get("nb_frames") or 0)
        except (TypeError, ValueError):
            frame_count = 0
        if not frame_count and duration > 0 and fps > 0:
            frame_count = int(round(duration * fps))
        return {"success": True, "duration": duration, "fps": fps, "frameCount": frame_count, "width": int(stream.get("width") or 0), "height": int(stream.get("height") or 0)}

    def _handle_video_first_frame(self, handler):
        data = handler if isinstance(handler, dict) else self._read_json_request(handler)
        local_src = self._validate_src_path(data.get("src"), "Source video not found")
        poster_fields = self._extract_video_poster_fields(local_src, 0, 1)
        return {"success": True, **poster_fields}

    def handle_post(self, path, body):
        data = self._parse_json_object(body)
        routes = {
            "/api/v2/video/cut": self._handle_video_cut,
            "/api/v2/audio/cut": self._handle_audio_cut,
            "/api/v2/video/clip_export": self._handle_video_clip_export,
            "/api/v2/audio/compose": self._handle_audio_compose,
            "/api/v2/video/reverse": self._handle_video_reverse,
            "/api/v2/video/separate_audio_video": self._handle_video_separate_audio_video,
            "/api/v2/video/compose": self._handle_video_compose,
            "/api/v2/video/meta": self._handle_video_meta,
            "/api/v2/video/first_frame": self._handle_video_first_frame,
            "/api/v2/video/storyboard_frames": self._handle_video_storyboard_frames,
        }
        handler = routes.get(path)
        if handler is None:
            return None
        try:
            return self._json_ok(handler(data))
        except FileNotFoundError as exc:
            return self._json_err(404, str(exc))
        except (ValueError, TypeError) as exc:
            return self._json_err(400, str(exc))
        except TimeoutError as exc:
            return self._json_err(504, str(exc))
        except Exception as exc:
            return self._json_err(500, str(exc))
