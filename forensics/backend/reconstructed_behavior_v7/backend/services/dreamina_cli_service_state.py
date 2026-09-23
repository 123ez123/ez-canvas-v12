"""V7 forensic reconstruction of DreaminaCliService state/queue/submit behavior.

This file is evidence-oriented, not claimed byte-for-byte original source.  It combines:
- Nuitka native symbol names and recovered constants/co_varnames
- ARM64 CFG/call evidence
- frontend API contracts shipped in the same app

External Dreamina CLI execution is dependency-injected via ``command_runner`` so behavior can be
validated without touching a real account.
"""
from __future__ import annotations

import copy
import json
import os
import threading
import time
import uuid
from collections import deque
from pathlib import Path

from dreamina_cli_service_helpers import (
    _build_login_runtime,
    _build_video_queue_submit_id,
    _extract_fail_reason,
    _extract_gen_status,
    _extract_outputs,
    _get_video_queue_retry_delay_sec,
    _is_terminal_query_fail_reason,
    _is_transient_query_error,
    _is_video_concurrency_error,
    _is_video_queue_submit_id,
    _normalize_gen_status,
    _normalize_image_generate_num,
    _normalize_login_mode,
    _normalize_video_model_version_for_queue,
    _resolve_multimodal_input_limits,
)

VIDEO_QUEUE_PREFIX = "local-dreamina-video-"
TERMINAL = {"success", "failed", "cancelled"}
VIDEO_MODELS = {
    "seedance-2.0", "seedance2.0", "seedance-2.0-fast", "seedance2.0fast",
    "seedance-2.5", "seedance2.5",
}


def _now():
    return time.time()


def _clone(value):
    return copy.deepcopy(value)


def _as_payload(value):
    if not isinstance(value, dict):
        raise ValueError("Request body must be a JSON object")
    return dict(value)


def _require_text(payload, key, message):
    value = str(payload.get(key) or "").strip()
    if not value:
        raise ValueError(message)
    return value


def _normalize_media_inputs(payload, keys, *, required=False, max_count=None):
    values = []
    for key in keys:
        raw = payload.get(key)
        if raw is None:
            continue
        if isinstance(raw, str):
            raw = [raw]
        if isinstance(raw, (list, tuple)):
            values.extend(str(item).strip() for item in raw if str(item).strip())
    # stable de-duplication
    values = list(dict.fromkeys(values))
    if required and not values:
        raise ValueError(f"{keys[0]} 为必填项")
    if max_count is not None and len(values) > int(max_count):
        raise ValueError(f"最多支持 {int(max_count)} 个输入")
    return values


class DreaminaCliServiceReconstruction:
    """Stateful V7 behavior reconstruction.

    ``command_runner`` receives ``(subcommand, args, payload)`` and returns a dict/string.
    ``query_runner`` receives ``(submit_id, auto_download)`` and returns a dict/string.
    """

    def __init__(self, command_runner=None, query_runner=None, *, queue_index_path=None, login_runner=None):
        self.command_runner = command_runner or self._default_command_runner
        self.query_runner = query_runner or self._default_query_runner
        self.login_runner = login_runner
        self._lock = threading.RLock()
        self._queue_cv = threading.Condition(self._lock)
        self._video_queues = {"default": deque(), "vip": deque()}
        self._queue_workers = {}
        self._video_queue_items = {}
        self._registered_tasks = {}
        self._queue_index_path = str(queue_index_path or "")
        self._video_queue_index = self._load_video_queue_index()
        self._login_runtime = _build_login_runtime()
        self._login_proc = None
        self._status_cache = {"loggedIn": False, "credit": None, "checkedAt": 0.0}

    @staticmethod
    def _default_command_runner(subcommand, args, payload):
        raise RuntimeError(f"Dreamina native CLI runner not attached: {subcommand}")

    @staticmethod
    def _default_query_runner(submit_id, auto_download=False):
        raise RuntimeError(f"Dreamina native query runner not attached: {submit_id}")

    # ---------- persistent local queue index ----------
    def _load_video_queue_index(self):
        if not self._queue_index_path:
            return {}
        try:
            data = json.loads(Path(self._queue_index_path).read_text(encoding="utf-8"))
            return data if isinstance(data, dict) else {}
        except (OSError, json.JSONDecodeError):
            return {}

    def _save_video_queue_index(self):
        if not self._queue_index_path:
            return
        path = Path(self._queue_index_path)
        path.parent.mkdir(parents=True, exist_ok=True)
        tmp = path.with_suffix(path.suffix + ".tmp")
        tmp.write_text(json.dumps(self._video_queue_index, ensure_ascii=False, indent=2), encoding="utf-8")
        os.replace(tmp, path)

    def _build_video_queue_index_entry(self, item):
        return {
            "submitId": item.get("submitId", ""),
            "remoteSubmitId": item.get("remote_submit_id", ""),
            "taskType": item.get("task_type", ""),
            "lane": item.get("lane", "default"),
            "queueStatus": item.get("queueStatus", item.get("status", "queued")),
            "status": item.get("status", "queued"),
            "createdAt": float(item.get("createdAt") or _now()),
            "updatedAt": float(item.get("updatedAt") or _now()),
            "message": item.get("message", ""),
            "result": _clone(item.get("result")),
        }

    def _remember_video_queue_index_entry(self, item):
        sid = str(item.get("submitId") or "")
        if not sid:
            return
        self._video_queue_index[sid] = self._build_video_queue_index_entry(item)
        self._save_video_queue_index()

    def _remember_video_queue_item(self, item):
        sid = str(item.get("submitId") or "")
        if sid:
            self._video_queue_items[sid] = item
            self._remember_video_queue_index_entry(item)

    # ---------- task registry / query helpers ----------
    def _register_submit_task(self, submit_id, task_type):
        if submit_id:
            self._registered_tasks[str(submit_id)] = {"taskType": str(task_type), "queryCalled": False}

    def _get_registered_task_type(self, submit_id):
        return (self._registered_tasks.get(str(submit_id)) or {}).get("taskType", "")

    def _mark_query_called(self, submit_id):
        record = self._registered_tasks.setdefault(str(submit_id), {"taskType": ""})
        record["queryCalled"] = True

    @staticmethod
    def _extract_submit_id(result):
        if isinstance(result, dict):
            for key in ("submitId", "submit_id", "taskId", "task_id", "id"):
                value = str(result.get(key) or "").strip()
                if value:
                    return value
            for key in ("data", "result"):
                nested = result.get(key)
                if isinstance(nested, dict):
                    value = DreaminaCliServiceReconstruction._extract_submit_id(nested)
                    if value:
                        return value
        return ""

    @staticmethod
    def _coerce_runner_result(result):
        if isinstance(result, dict):
            return _clone(result)
        if isinstance(result, str):
            text = result.strip()
            try:
                parsed = json.loads(text)
                return parsed if isinstance(parsed, dict) else {"raw": parsed}
            except Exception:
                return {"raw": text}
        return {"raw": result}

    # ---------- submit ----------
    def _submit_generation_task_direct(self, subcommand, payload, args_builder):
        payload = _as_payload(payload)
        args = list(args_builder(payload) or [])
        raw = self.command_runner(subcommand, args, payload)
        result = self._coerce_runner_result(raw)
        submit_id = self._extract_submit_id(result)
        if submit_id:
            result.setdefault("submitId", submit_id)
            self._register_submit_task(submit_id, subcommand)
        return result

    @staticmethod
    def _build_video_queue_submit_id():
        return _build_video_queue_submit_id(uuid.uuid4().hex)

    @staticmethod
    def _resolve_video_queue_lane(payload):
        model = _normalize_video_model_version_for_queue((payload or {}).get("modelVersion") or (payload or {}).get("model_version"))
        return "vip" if model == "seedance-2.5" else "default"

    @staticmethod
    def _should_queue_video_generation_task(subcommand, payload):
        return str(subcommand or "").lower().endswith("video") or "video" in str(subcommand or "").lower()

    def _get_video_queue_locked(self, lane):
        return self._video_queues.setdefault(str(lane or "default"), deque())

    def _get_video_queue_index_locked(self, submit_id):
        return self._video_queue_index.get(str(submit_id))

    def _retire_video_queue_worker_locked(self, lane):
        worker = self._queue_workers.get(lane)
        if worker and not worker.is_alive():
            self._queue_workers.pop(lane, None)

    def _queue_position_locked(self, item):
        lane = item.get("lane", "default")
        queue = list(self._get_video_queue_locked(lane))
        try:
            return queue.index(item)
        except ValueError:
            return 0

    def _enqueue_video_generation_task(self, task_type, subcommand, payload, args_builder):
        payload = _as_payload(payload)
        sid = self._build_video_queue_submit_id()
        lane = self._resolve_video_queue_lane(payload)
        now = _now()
        item = {
            "submitId": sid,
            "localQueueSubmitId": sid,
            "task_type": task_type,
            "subcommand": subcommand,
            "payload": payload,
            "argsBuilder": args_builder,
            "status": "queued",
            "queueStatus": "queued",
            "localQueue": True,
            "lane": lane,
            "createdAt": now,
            "updatedAt": now,
            "remote_submit_id": "",
            "result": None,
            "message": "",
        }
        with self._queue_cv:
            queue = self._get_video_queue_locked(lane)
            queue.append(item)
            self._remember_video_queue_item(item)
            self._retire_video_queue_worker_locked(lane)
            worker = self._queue_workers.get(lane)
            if worker is None:
                worker = threading.Thread(target=self._run_video_queue_worker, args=(lane,), name=f"DreaminaVideoQueue-{lane}", daemon=True)
                self._queue_workers[lane] = worker
                worker.start()
            queue_index = max(0, len(queue) - 1)
            queue_length = len(queue)
            self._queue_cv.notify_all()
        return {
            "submitId": sid,
            "localQueue": True,
            "queueStatus": "queued",
            "queueIndex": queue_index,
            "queue_index": queue_index,
            "queueLength": queue_length,
            "queue_length": queue_length,
            "lane": lane,
        }

    def _run_video_queue_worker(self, lane):
        while True:
            with self._queue_cv:
                queue = self._get_video_queue_locked(lane)
                if not queue:
                    self._queue_workers.pop(lane, None)
                    self._queue_cv.notify_all()
                    return
                item = queue[0]
                if item.get("status") == "cancelled":
                    queue.popleft(); self._finish_video_queue_item(item); continue
                item.update(status="submitting", queueStatus="submitting", updatedAt=_now())
                self._remember_video_queue_item(item)
            try:
                submitted = self._submit_generation_task_direct(item["subcommand"], item["payload"], item["argsBuilder"])
                remote_sid = self._extract_submit_id(submitted)
                if not remote_sid:
                    raise RuntimeError("Dreamina submit response missing submitId")
                with self._queue_cv:
                    item["remote_submit_id"] = remote_sid
                    item["status"] = "running"
                    item["queueStatus"] = "waiting_official"
                    item["message"] = ""
                    item["updatedAt"] = _now()
                    self._remember_video_queue_item(item)
                # Native constants explicitly show worker calls query_result(auto_download=...).
                result = self.query_result(remote_sid, auto_download=True)
                with self._queue_cv:
                    item["result"] = result
                    status = _normalize_gen_status(_extract_gen_status(result))
                    item["status"] = status if status in TERMINAL else "success"
                    item["queueStatus"] = item["status"]
            except Exception as exc:
                if _is_video_concurrency_error(exc):
                    with self._queue_cv:
                        item["status"] = "running"
                        item["queueStatus"] = "waiting_official"
                        item["message"] = "Dreamina official account is busy; waiting to retry"
                        self._remember_video_queue_item(item)
                    time.sleep(_get_video_queue_retry_delay_sec())
                    continue
                with self._queue_cv:
                    item["status"] = "failed"
                    item["queueStatus"] = "failed"
                    item["message"] = str(exc)
                    item["result"] = {"genStatus": "failed", "failReason": str(exc)}
            with self._queue_cv:
                queue = self._get_video_queue_locked(lane)
                if queue and queue[0] is item:
                    queue.popleft()
                else:
                    try: queue.remove(item)
                    except ValueError: pass
                self._finish_video_queue_item(item)
                self._queue_cv.notify_all()

    def _finish_video_queue_item(self, item):
        item["updatedAt"] = _now()
        self._remember_video_queue_item(item)
        return self._build_video_queue_cached_result(item)

    def _wait_video_queue_item_done(self, item, timeout=None):
        deadline = None if timeout is None else time.monotonic() + float(timeout)
        with self._queue_cv:
            while item.get("status") not in TERMINAL:
                remaining = None if deadline is None else deadline - time.monotonic()
                if remaining is not None and remaining <= 0:
                    break
                self._queue_cv.wait(timeout=remaining)
        return self._build_video_queue_cached_result(item)

    def wait_for_video_queue_idle(self, timeout=None):
        deadline = None if timeout is None else time.monotonic() + float(timeout)
        with self._queue_cv:
            while any(self._video_queues.get(k) for k in self._video_queues) or any(w.is_alive() for w in self._queue_workers.values()):
                remaining = None if deadline is None else deadline - time.monotonic()
                if remaining is not None and remaining <= 0:
                    return False
                self._queue_cv.wait(timeout=remaining)
        return True

    def cancel_video_queue_task(self, data):
        sid = str((data or {}).get("submitId") or "").strip()
        if not sid:
            raise ValueError("submitId is required")
        if not _is_video_queue_submit_id(sid):
            raise ValueError("Only local Dreamina video queue tasks can be cancelled")
        with self._queue_cv:
            item = self._video_queue_items.get(sid)
            if not item:
                raise ValueError("Task not found")
            if item.get("status") not in TERMINAL:
                item.update(status="cancelled", queueStatus="cancelled", message="Cancelled by user", updatedAt=_now())
                self._remember_video_queue_item(item)
            self._queue_cv.notify_all()
            return self._build_video_queue_cached_result(item)

    def _build_video_queue_cached_result(self, item):
        result = _clone(item.get("result")) if isinstance(item.get("result"), dict) else {}
        result.update({
            "submitId": item.get("submitId"),
            "localQueueSubmitId": item.get("submitId"),
            "remoteSubmitId": item.get("remote_submit_id", ""),
            "genStatus": item.get("status", "queued"),
            "queue_status": item.get("queueStatus", item.get("status", "queued")),
            "queue_lane": item.get("lane", "default"),
            "localQueue": True,
        })
        if item.get("message"):
            result.setdefault("message", item["message"])
        return result

    def _query_video_queue_index_item(self, submit_id):
        entry = self._video_queue_index.get(str(submit_id))
        if not entry:
            return {"submitId": submit_id, "queue_status": "missing", "genStatus": "missing", "message": "Dreamina local queue item not found"}
        result = _clone(entry.get("result")) if isinstance(entry.get("result"), dict) else {}
        result.update({
            "submitId": submit_id,
            "localQueueSubmitId": submit_id,
            "remoteSubmitId": entry.get("remoteSubmitId", ""),
            "genStatus": entry.get("status", entry.get("queueStatus", "unknown")),
            "queue_status": entry.get("queueStatus", "unknown"),
            "queue_lane": entry.get("lane", "default"),
            "restoredFromLocalQueueIndex": True,
            "restored": True,
        })
        if not entry.get("remoteSubmitId") and result.get("genStatus") not in TERMINAL:
            result["message"] = "即梦本地队列已中断，且尚未记录官方 submitId，请重新提交任务"
        return result

    def _query_video_queue_item(self, submit_id):
        with self._queue_cv:
            item = self._video_queue_items.get(str(submit_id))
            if item:
                cached = self._build_video_queue_cached_result(item)
                lane_queue = list(self._get_video_queue_locked(item.get("lane", "default")))
                try: idx = lane_queue.index(item)
                except ValueError: idx = 0
                cached.update(queue_idx=idx, queue_index=idx, queue_length=len(lane_queue))
                return cached
        return self._query_video_queue_index_item(submit_id)

    def _submit_generation_task(self, task_type, subcommand, payload, args_builder):
        if self._should_queue_video_generation_task(task_type, payload):
            return self._enqueue_video_generation_task(task_type, subcommand, payload, args_builder)
        return self._submit_generation_task_direct(subcommand, payload, args_builder)

    # ---------- CLI argument builders reconstructed from native constants ----------
    @staticmethod
    def _append_video_submit_common_args(args, data, *, allow_ratio=True, allow_model_version=True):
        duration = data.get("duration")
        ratio = str(data.get("ratio") or "").strip()
        video_resolution = str(data.get("videoResolution") or data.get("video_resolution") or "").strip()
        model_version = str(data.get("modelVersion") or data.get("model_version") or "").strip()
        if duration not in (None, ""): args += ["--duration", str(duration)]
        if allow_ratio and ratio: args += ["--ratio", ratio]
        if video_resolution: args += ["--video_resolution", video_resolution]
        if allow_model_version and model_version: args += ["--model_version", model_version]
        return args

    def submit_text2image(self, data):
        data = _as_payload(data); prompt = _require_text(data, "prompt", "prompt 为必填项")
        def build_args(p):
            args=["--prompt",prompt]
            if p.get("ratio"): args += ["--ratio",str(p["ratio"])]
            if p.get("resolutionType"): args += ["--resolution_type",str(p["resolutionType"])]
            if p.get("modelVersion"): args += ["--model_version",str(p["modelVersion"])]
            args += ["--generate_num",str(_normalize_image_generate_num(p))]
            return args
        return self._submit_generation_task("text2image", "text2image", data, build_args)

    def submit_image2image(self, data):
        data=_as_payload(data); images=_normalize_media_inputs(data,("images",),required=True,max_count=10)
        def build_args(p):
            args=["--images",','.join(images)]
            if p.get("prompt"): args += ["--prompt",str(p["prompt"])]
            if p.get("ratio"): args += ["--ratio",str(p["ratio"])]
            if p.get("resolutionType"): args += ["--resolution_type",str(p["resolutionType"])]
            if p.get("modelVersion"): args += ["--model_version",str(p["modelVersion"])]
            args += ["--generate_num",str(_normalize_image_generate_num(p))]
            return args
        return self._submit_generation_task("image2image","image2image",data,build_args)

    def submit_image_upscale(self, data):
        data=_as_payload(data); images=_normalize_media_inputs(data,("image","inputUrls"),required=True,max_count=1)
        resolution=str(data.get("resolution_type") or data.get("resolutionType") or "2k").lower()
        if resolution not in {"2k","4k","8k"}: raise ValueError("resolution_type 必须是 2k、4k 或 8k")
        def build_args(p): return ["--image",images[0],"--resolution_type",resolution]
        return self._submit_generation_task("image_upscale","image_upscale",data,build_args)

    def submit_text2video(self, data):
        data=_as_payload(data); prompt=_require_text(data,"prompt","prompt 为必填项")
        def build_args(p): return self._append_video_submit_common_args(["--prompt",prompt],p,allow_ratio=True,allow_model_version=True)
        return self._submit_generation_task("text2video","text2video",data,build_args)

    def submit_image2video(self, data):
        data=_as_payload(data); images=_normalize_media_inputs(data,("images","image","inputUrls"),required=True,max_count=10)
        def build_args(p):
            args=["--images",','.join(images)]
            if p.get("prompt"):args += ["--prompt",str(p["prompt"])]
            return self._append_video_submit_common_args(args,p,allow_ratio=False,allow_model_version=True)
        return self._submit_generation_task("image2video","image2video",data,build_args)

    def submit_frames2video(self, data):
        data=_as_payload(data); first=_require_text(data,"first","first 为必填项"); last=_require_text(data,"last","last 为必填项")
        def build_args(p):
            args=["--first",first,"--last",last]
            if p.get("prompt"):args += ["--prompt",str(p["prompt"])]
            return self._append_video_submit_common_args(args,p,allow_ratio=False,allow_model_version=True)
        return self._submit_generation_task("frames2video","frames2video",data,build_args)

    def submit_multiframe2video(self, data):
        data=_as_payload(data); images=_normalize_media_inputs(data,("images",),required=True,max_count=20)
        if len(images)<2: raise ValueError("多帧叙事至少需要 2 张图片")
        prompt=str(data.get("prompt") or "").strip()
        if len(images)==2 and not prompt: raise ValueError("两张图的多帧叙事需要 prompt")
        transitions=list(data.get("transitionPrompts") or [])
        durations=list(data.get("transitionDurations") or [])
        if transitions and len(transitions)<len(images)-1: raise ValueError("transitionPrompts 数量不足")
        if any(not str(x or '').strip() for x in transitions): raise ValueError("transitionPrompts 不能为空")
        def build_args(p):
            args=["--images",','.join(images)]
            if prompt:args += ["--prompt",prompt]
            for t in transitions:args += ["--transition-prompt",str(t)]
            for d in durations:args += ["--transition-duration",str(d)]
            return self._append_video_submit_common_args(args,p,allow_ratio=True,allow_model_version=True)
        return self._submit_generation_task("multiframe2video","multiframe2video",data,build_args)

    def submit_multimodal2video(self, data):
        data=_as_payload(data)
        images=_normalize_media_inputs(data,("images",),required=False)
        videos=_normalize_media_inputs(data,("videos",),required=False)
        audios=_normalize_media_inputs(data,("audios",),required=False)
        if not images and not videos and not audios and not str(data.get("prompt") or "").strip():
            raise ValueError("多模态视频生成缺少输入")
        limits=_resolve_multimodal_input_limits(data.get("modelVersion") or data.get("model_version"))
        def build_args(p):
            args=[]
            if p.get("prompt"):args += ["--prompt",str(p["prompt"])]
            if images:args += ["--images",','.join(images)]
            if videos:args += ["--videos",','.join(videos)]
            if audios:args += ["--audios",','.join(audios)]
            return self._append_video_submit_common_args(args,p,allow_ratio=True,allow_model_version=True)
        result=self._submit_generation_task("multimodal2video","multimodal2video",data,build_args)
        if isinstance(result,dict):result.setdefault("inputLimits",limits)
        return result

    # ---------- query ----------
    def query_result(self, submit_id, auto_download=False):
        submit_id=str(submit_id or "").strip()
        if not submit_id: raise ValueError("submitId is required")
        if _is_video_queue_submit_id(submit_id):
            return self._query_video_queue_item(submit_id)
        self._mark_query_called(submit_id)
        try:
            raw=self.query_runner(submit_id,bool(auto_download))
            result=self._coerce_runner_result(raw)
        except Exception as exc:
            if _is_transient_query_error(exc):
                return {"submitId":submit_id,"genStatus":"querying","message":str(exc)}
            raise
        status=_normalize_gen_status(_extract_gen_status(result))
        fail_reason=_extract_fail_reason(result)
        result.setdefault("submitId",submit_id)
        result["genStatus"]=status or result.get("genStatus") or "querying"
        if fail_reason: result.setdefault("failReason",fail_reason)
        if _is_terminal_query_fail_reason(fail_reason): result["genStatus"]="failed"
        outputs=_extract_outputs(result)
        if outputs: result.setdefault("outputs",outputs)
        return result

    # ---------- login/status runtime ----------
    def _runtime_snapshot(self):
        with self._lock:return _clone(self._login_runtime)

    def _reset_runtime_locked(self, *, mode="headless"):
        self._login_runtime=_build_login_runtime();self._login_runtime.update(active=True,phase="starting",startedAt=_now(),loginMode=mode)

    def _set_runtime_failure(self, message, exit_code=None):
        with self._lock:
            self._login_runtime.update(active=False,phase="failed",message=str(message),error=str(message),completedAt=_now(),exitCode=exit_code)
        return self._runtime_snapshot()

    def _mark_login_success(self, message="即梦登录成功"):
        with self._lock:
            self._login_runtime.update(active=False,phase="success",message=message,error="",completedAt=_now(),exitCode=0)
            self._status_cache.update(loggedIn=True,checkedAt=_now())
        return self._runtime_snapshot()

    def _run_login_sequence(self, mode="headless"):
        try:
            if self.login_runner is None:
                return self._set_runtime_failure("Dreamina login runner not attached")
            result=self.login_runner(mode)
            if isinstance(result,dict) and result.get("success") is False:
                return self._set_runtime_failure(result.get("message") or "即梦登录失败，请重试",result.get("exitCode"))
            return self._mark_login_success((result or {}).get("message","即梦登录成功") if isinstance(result,dict) else "即梦登录成功")
        except Exception as exc:return self._set_runtime_failure(str(exc))

    def start_login(self, force=False, mode="headless"):
        mode=_normalize_login_mode(mode)
        with self._lock:
            if self._login_runtime.get("active") and not force:return self._runtime_snapshot()
            self._reset_runtime_locked(mode=mode)
        worker=threading.Thread(target=self._run_login_sequence,args=(mode,),daemon=True,name="DreaminaLogin")
        worker.start()
        return self._runtime_snapshot()

    def logout(self):
        with self._lock:
            self._status_cache.update(loggedIn=False,credit=None,checkedAt=_now())
            self._login_runtime=_build_login_runtime();self._login_runtime.update(phase="idle",message="已退出即梦登录")
        return {"success":True,"loggedIn":False}

    def get_status(self, force_refresh=False):
        # Native code caches status; reconstruction deliberately keeps the external credit call injectable.
        with self._lock:
            status=_clone(self._status_cache)
            runtime=_clone(self._login_runtime)
        status["runtime"]=runtime
        status.setdefault("message","即梦已登录" if status.get("loggedIn") else "未登录，点击登录即可使用")
        return status

    def get_login_runtime(self): return self._runtime_snapshot()

    def get_qr_png(self):
        path=str(self._runtime_snapshot().get("qrPath") or "")
        try:return Path(path).read_bytes() if path and Path(path).is_file() else b""
        except OSError:return b""

    @staticmethod
    def _normalize_login_response_payload(value):
        if isinstance(value,dict):return value
        if isinstance(value,str):
            text=value.strip()
            if not text:raise ValueError("登录态 JSON 不能为空")
            try:value=json.loads(text)
            except json.JSONDecodeError as exc:raise ValueError("登录态 JSON 格式无效") from exc
            if isinstance(value,dict):return value
        raise ValueError("登录态 JSON 格式无效")

    def import_login_response(self, value):
        payload=self._normalize_login_response_payload(value)
        # Native implementation writes a temp JSON and invokes `import_login_response --file`.
        # We preserve the data/control contract but keep I/O delegated to the injected runner.
        raw=self.command_runner("import_login_response", ["--json", json.dumps(payload,ensure_ascii=False)], payload)
        result=self._coerce_runner_result(raw)
        if result.get("success") is False:
            raise RuntimeError(result.get("message") or "即梦登录态导入失败")
        self._mark_login_success("手动登录态导入成功，正在同步登录状态...")
        result.setdefault("success",True);result.setdefault("loggedIn",True)
        return result
