"""Narrow transport for the original renderer's RunningHub API contracts."""
from __future__ import annotations

import json
import mimetypes
from pathlib import Path
from urllib.parse import urlsplit

import requests
from fastapi.responses import JSONResponse

RUNNINGHUB_BASES = {
    "runninghub": "https://www.runninghub.cn",
    "runninghub-international": "https://www.runninghub.ai",
}


def _error(status: int, code: str, message: str) -> JSONResponse:
    return JSONResponse({"success": False, "error": message, "recoveryCode": code}, status_code=status)


def _key(value: str) -> str:
    value = str(value or "").strip()
    return value.removeprefix("Bearer ").strip() if value.lower().startswith("bearer ") else value


def _remote(method: str, url: str, api_key: str, *, body=None, data=None, content_type="", files=None) -> JSONResponse:
    headers = {"Authorization": "Bearer " + api_key}
    if content_type:
        headers["Content-Type"] = content_type
    try:
        response = requests.request(
            method, url, headers=headers, json=body, data=data, files=files,
            timeout=120 if files is not None else 60 if data is not None else 30, allow_redirects=False,
        )
        if 300 <= response.status_code < 400:
            return _error(502, "PROVIDER_REDIRECT_BLOCKED", "RunningHub returned an unexpected redirect")
        payload = response.json()
        if not isinstance(payload, (dict, list)):
            return _error(502, "PROVIDER_INVALID_RESPONSE", "RunningHub returned invalid JSON")
        # A provider error can echo request fields. Never send a supplied key back to the browser.
        redacted = json.loads(json.dumps(payload, ensure_ascii=False).replace(api_key, "[redacted]"))
        return JSONResponse(redacted, status_code=response.status_code)
    except (requests.RequestException, ValueError):
        return _error(502, "PROVIDER_NETWORK_ERROR", "RunningHub request failed")


def _checked_url(raw: str, allowed_paths: set[str], *, prefix: str = "") -> tuple[str, bool]:
    try:
        parsed = urlsplit(str(raw or ""))
        port = parsed.port
        official = parsed.hostname in {"www.runninghub.cn", "www.runninghub.ai"}
    except ValueError:
        return "", False
    if not official:
        return "", False
    if parsed.scheme != "https" or port is not None or parsed.username or parsed.password or parsed.fragment:
        return "", True
    if parsed.path not in allowed_paths and not (prefix and parsed.path.startswith(prefix)):
        return "", True
    return parsed.geturl(), True


def proxy_request(tail: str, request_method: str, api_url: str, authorization: str, payload=None, data=None, content_type="") -> JSONResponse:
    allowed = {
        "task": ({"/openapi/v2/queue/status"}, ""),
        "image": ({"/uc/openapi/accountStatus", "/openapi/v2/query"}, "/openapi/v2/"),
        "upload": ({"/openapi/v2/media/upload/binary"}, ""),
    }
    if tail not in allowed or not api_url:
        return _error(503, "EXTERNAL_NETWORK_DISABLED", "External provider proxy disabled")
    url, official = _checked_url(api_url, allowed[tail][0], prefix=allowed[tail][1])
    if not official:
        try:
            candidate_path = urlsplit(api_url).path
        except ValueError:
            candidate_path = ""
        return _error(400 if candidate_path in allowed[tail][0] else 503, "INVALID_PROVIDER_URL", "Only official RunningHub hosts are allowed")
    if not url:
        return _error(400, "INVALID_PROVIDER_URL", "Invalid RunningHub URL")
    api_key = _key(authorization)
    if isinstance(payload, dict):
        api_key = api_key or _key(payload.get("apiKey") or payload.get("apikey"))
    if not api_key:
        return _error(503, "PROVIDER_NOT_CONFIGURED", "RunningHub API Key is not configured")
    if tail == "task" and request_method == "GET":
        return _remote("GET", url, api_key)
    if tail == "image" and request_method == "POST" and isinstance(payload, dict):
        body = {"apikey": api_key} if urlsplit(url).path == "/uc/openapi/accountStatus" else {key: value for key, value in payload.items() if key != "apiUrl"}
        return _remote("POST", url, api_key, body=body)
    if tail == "upload" and request_method == "POST" and data is not None:
        return _remote("POST", url, api_key, data=data, content_type=content_type)
    return _error(405, "METHOD_NOT_ALLOWED", "Unsupported RunningHub proxy operation")


def local_media_upload(api_url: str, authorization: str, path: Path, filename: str) -> JSONResponse:
    url, official = _checked_url(api_url, {"/openapi/v2/media/upload/binary"})
    if not official or not url:
        return _error(400, "INVALID_PROVIDER_URL", "Invalid RunningHub upload URL")
    api_key = _key(authorization)
    if not api_key:
        return _error(503, "PROVIDER_NOT_CONFIGURED", "RunningHub API Key is not configured")
    content_type = mimetypes.guess_type(filename)[0] or "application/octet-stream"
    with path.open("rb") as source:
        return _remote("POST", url, api_key, files={"file": (filename, source, content_type)})


def workflow_request(action: str, payload: dict) -> JSONResponse:
    api_key = _key(payload.get("apiKey") or payload.get("api_key"))
    if not api_key:
        return _error(503, "PROVIDER_NOT_CONFIGURED", "RunningHub API Key is not configured")
    profile = str(payload.get("providerProfileId") or payload.get("rhProviderProfileId") or "runninghub")
    base = RUNNINGHUB_BASES.get(profile)
    if not base:
        return _error(400, "INVALID_PROVIDER_PROFILE", "Unknown RunningHub site")
    paths = {"run": "create", "query": "outputs", "cancel": "cancel"}
    if action not in paths:
        return _error(404, "UNKNOWN_OPERATION", "Unknown RunningHub operation")
    body = {key: value for key, value in payload.items() if key not in {"providerProfileId", "rhProviderProfileId", "apiUrl"}}
    body["apiKey"] = api_key
    if action == "run" and not str(body.get("workflowId") or "").strip():
        return _error(400, "INVALID_REQUEST", "Missing workflowId")
    if action != "run" and not str(body.get("taskId") or "").strip():
        return _error(400, "INVALID_REQUEST", "Missing taskId")
    if action != "run":
        body = {"apiKey": api_key, "taskId": str(body["taskId"])}
    return _remote("POST", base + "/task/openapi/" + paths[action], api_key, body=body)
