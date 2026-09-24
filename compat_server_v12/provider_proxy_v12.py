"""Allowlisted HTTP transport for the renderer's configured cloud model providers."""
from __future__ import annotations

import json
from urllib.parse import urlsplit

import requests
from fastapi.responses import JSONResponse, Response, StreamingResponse


PROVIDER_HOSTS = frozenset({
    "dashscope.aliyuncs.com", "api.openai.com", "api.ppio.com",
    "api.apib.ai", "api.aishuch.com", "api.apimart.ai",
    "api.minimaxi.com", "api.minimax.io", "api.agnes-ai.cn",
    "apihub.agnes-ai.com", "api.7tai.cc", "ark.cn-beijing.volces.com",
    "openspeech.bytedance.com", "grsai.dakka.com.cn", "grsaiapi.com",
    "llm.runninghub.cn", "llm.runninghub.ai",
})
PUBLIC_IMAGE_UPLOAD_URLS = frozenset({"https://uguu.se/upload", "https://telegra.ph/upload"})


def _error(status: int, code: str, message: str) -> JSONResponse:
    return JSONResponse({"success": False, "error": message, "recoveryCode": code}, status_code=status)


def _allowed_url(raw: str) -> bool:
    try:
        parsed = urlsplit(str(raw or ""))
        return (
            parsed.scheme == "https" and parsed.hostname in PROVIDER_HOSTS
            and parsed.port is None and not parsed.username and not parsed.password
            and not parsed.fragment and bool(parsed.path)
        )
    except ValueError:
        return False


def provider_request(tail: str, method: str, api_url: str, headers: dict[str, str], *, payload=None, data=None) -> Response:
    if tail not in {"task", "image", "completions", "upload"}:
        return _error(503, "EXTERNAL_NETWORK_DISABLED", "Provider proxy is unavailable")
    public_image_upload = tail == "upload" and method == "POST" and api_url in PUBLIC_IMAGE_UPLOAD_URLS
    if not _allowed_url(api_url) and not public_image_upload:
        try:
            known_host = urlsplit(api_url).hostname in PROVIDER_HOSTS
        except ValueError:
            known_host = False
        return _error(400 if known_host else 503, "INVALID_PROVIDER_URL", "Provider URL is not an allowed official HTTPS endpoint")
    if tail == "completions" and urlsplit(api_url).path.rstrip("/").endswith(("/v1", "/api")):
        base = api_url.rstrip("/")
        api_url = base + ("/v1/chat/completions" if base.endswith("/api") else "/chat/completions")
    if method not in {"GET", "POST"} or (tail in {"image", "completions", "upload"} and method != "POST"):
        return _error(405, "METHOD_NOT_ALLOWED", "Unsupported provider operation")
    forwarded = {}
    for name, value in headers.items():
        if name.lower() in {"authorization", "content-type", "accept"} or name.lower().startswith("x-api-"):
            forwarded[name] = value
    if public_image_upload:
        if data is None or not any(name.lower() == "content-type" and value.lower().startswith("multipart/form-data;") for name, value in forwarded.items()):
            return _error(400, "INVALID_REQUEST", "Image upload requires multipart form data")
        forwarded = {name: value for name, value in forwarded.items() if name.lower() in {"content-type", "accept"}}
    api_key = str((payload or {}).get("apiKey") or (payload or {}).get("apikey") or "") if isinstance(payload, dict) else ""
    if api_key and not any(name.lower() == "authorization" for name in forwarded):
        forwarded["Authorization"] = "Bearer " + api_key
    if not api_key:
        api_key = next((value.removeprefix("Bearer ").strip() for name, value in forwarded.items() if name.lower() == "authorization"), "")
    if not public_image_upload and not api_key and not any(name.lower() == "x-api-key" for name in forwarded):
        return _error(503, "PROVIDER_NOT_CONFIGURED", "Provider API Key is not configured")
    host = urlsplit(api_url).hostname
    body = (
        {key: value for key, value in payload.items()
         if key not in {"apiUrl", "requestTimeoutMs", "disableRequestTimeout"}
         and (host in {"grsai.dakka.com.cn", "grsaiapi.com"} or key not in {"apiKey", "apikey"})}
        if isinstance(payload, dict) else None
    )
    try:
        remote = requests.request(
            method, api_url, headers=forwarded,
            json=body if method == "POST" and body is not None else None,
            data=data if method == "POST" and body is None else None,
            timeout=120 if tail in {"image", "completions", "upload"} else 60,
            allow_redirects=False,
            stream=bool(tail == "completions" and body and body.get("stream")),
        )
        if 300 <= remote.status_code < 400:
            return _error(502, "PROVIDER_REDIRECT_BLOCKED", "Provider returned an unexpected redirect")
        content_type = remote.headers.get("Content-Type", "application/json")
        if "text/event-stream" in content_type and remote.status_code < 300:
            def events():
                needle = api_key.encode("utf-8") if api_key else b""
                pending = b""
                try:
                    for chunk in remote.iter_content(chunk_size=4096):
                        pending += chunk or b""
                        if needle:
                            pending = pending.replace(needle, b"[redacted]")
                        ready = max(0, len(pending) - max(0, len(needle) - 1))
                        if ready:
                            yield pending[:ready]
                            pending = pending[ready:]
                    if pending:
                        yield pending
                finally:
                    remote.close()
            return StreamingResponse(events(), status_code=remote.status_code, media_type=content_type)
        content = remote.content
        if ("json" in content_type or content_type.startswith("text/")) and api_key:
            content = content.replace(api_key.encode("utf-8"), b"[redacted]")
        if "json" in content_type:
            try:
                json.loads(content)
            except ValueError:
                return _error(502, "PROVIDER_INVALID_RESPONSE", "Provider returned invalid JSON")
        return Response(content, status_code=remote.status_code, media_type=content_type)
    except requests.RequestException:
        return _error(502, "PROVIDER_NETWORK_ERROR", "Provider request failed")


def apimart_image_upload(api_url: str, api_key: str, filename: str, content_type: str, content: bytes) -> Response:
    try:
        parsed = urlsplit(api_url.rstrip("/"))
        valid = parsed.scheme == "https" and parsed.hostname in {"api.apib.ai", "api.aishuch.com", "api.apimart.ai"}
        valid = valid and parsed.port is None and not parsed.username and not parsed.password and not parsed.fragment
    except ValueError:
        valid = False
    if not valid:
        return _error(400, "INVALID_PROVIDER_URL", "Invalid APIMart API URL")
    if not api_key:
        return _error(503, "PROVIDER_NOT_CONFIGURED", "APIMart API Key is not configured")
    if not content_type.startswith("image/") or not content:
        return _error(400, "INVALID_REQUEST", "APIMart requires an image file")
    url = api_url.rstrip("/").removesuffix("/v1") + "/v1/uploads/images"
    try:
        remote = requests.request(
            "POST", url, headers={"Authorization": "Bearer " + api_key},
            files={"file": (filename, content, content_type)}, timeout=60, allow_redirects=False,
        )
        if 300 <= remote.status_code < 400:
            return _error(502, "PROVIDER_REDIRECT_BLOCKED", "APIMart returned an unexpected redirect")
        result = remote.json()
        if not isinstance(result, dict):
            return _error(502, "PROVIDER_INVALID_RESPONSE", "APIMart returned invalid JSON")
        data = result.get("data") if isinstance(result.get("data"), dict) else result
        cdn_url = data.get("cdnUrl") or data.get("url") or data.get("fileUrl") or ""
        result = json.loads(json.dumps(result, ensure_ascii=False).replace(api_key, "[redacted]"))
        if cdn_url and remote.status_code < 300:
            return JSONResponse({**result, "cdnUrl": cdn_url}, status_code=remote.status_code)
        return JSONResponse(result, status_code=remote.status_code)
    except (requests.RequestException, ValueError):
        return _error(502, "PROVIDER_NETWORK_ERROR", "APIMart upload failed")
