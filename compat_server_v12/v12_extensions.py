from __future__ import annotations

import asyncio
import base64
import hashlib
import io
import json
import mimetypes
import os
import platform
import re
import secrets
import time
import uuid
from pathlib import Path
from typing import Any
from urllib.parse import urlsplit

from fastapi import Request, UploadFile, File
from fastapi.responses import JSONResponse, Response, StreamingResponse
from starlette.datastructures import UploadFile as StarletteUploadFile

from local_entitlements import local_entitlement_payload
from runninghub_transport_v12 import local_media_upload, proxy_request, workflow_request
from provider_proxy_v12 import apimart_image_upload, provider_request
from secure_settings_v12 import available as secure_storage_available, protect as protect_setting, unprotect as unprotect_setting
from web_media_tasks_v12 import WebMediaTasksV12

APP_VERSION = "0.7.14"
RECOVERY_VERSION = "V12"


def _safe_json(path: Path, default: Any):
    try:
        return json.loads(path.read_text("utf-8"))
    except Exception:
        return default


def _atomic_json(path: Path, value: Any):
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_name(path.name + ".tmp-" + uuid.uuid4().hex)
    tmp.write_text(json.dumps(value, ensure_ascii=False, indent=2), encoding="utf-8")
    os.replace(tmp, path)


def _state_media_path(value: Any, state_dir: Path) -> Path:
    raw = str(value or "").strip().replace("\\", "/")
    if not raw:
        raise ValueError("Missing localPath")
    virtual = raw.lstrip("/")
    if virtual.startswith(("output/", "data/assets/", "data/uploads/", "thumbs/")):
        target = (state_dir / virtual).resolve()
        if state_dir.resolve() not in (target, *target.parents):
            raise ValueError("Invalid localPath")
        return target
    path = Path(raw)
    if path.is_absolute():
        return path
    target = (state_dir / Path(*[p for p in path.parts if p not in (".", "..")] )).resolve()
    if state_dir.resolve() not in (target, *target.parents):
        raise ValueError("Invalid localPath")
    return target


def _state_relative_path(path: Path, state_dir: Path) -> str:
    # Resolve both sides: Windows may expand an 8.3 state directory name only
    # when the child path is resolved.
    return path.resolve().relative_to(state_dir.resolve()).as_posix()


def register_v12_extensions(app, *, persistence, state_dir: Path, output_dir: Path, assets_dir: Path, local_media_operation=None):
    v12_dir = state_dir / "recovery-v12"
    v12_dir.mkdir(parents=True, exist_ok=True)
    telemetry_path = v12_dir / "request-telemetry.jsonl"
    api_config_path = v12_dir / "api-config.json"
    activity_path = v12_dir / "app-activity.jsonl"
    secure_settings_path = v12_dir / "secure-settings.json"
    custom_apps_path = v12_dir / "custom-ai-apps.json"
    recovery_snapshot_path = v12_dir / "project-recovery-snapshot.json"
    recent_projects_path = v12_dir / "recent-projects.json"
    virtual_clipboard = {"text": "", "files": []}
    director_sessions: dict[str, dict[str, Any]] = {}

    def _read_secret(key: str) -> str:
        try:
            value = _safe_json(secure_settings_path, {}).get(key, "")
            return unprotect_setting(value) if value else ""
        except (OSError, ValueError, RuntimeError):
            return ""

    media_tasks = WebMediaTasksV12(
        state_dir=state_dir, output_dir=output_dir,
        resolve_path=lambda value: _state_media_path(value, state_dir),
        read_secret=_read_secret, read_config=lambda: _safe_json(api_config_path, {}),
        local_media_operation=local_media_operation,
    )

    @app.middleware("http")
    async def v12_telemetry(request: Request, call_next):
        started = time.time()
        try:
            response = await call_next(request)
        except Exception as exc:
            _append_jsonl(telemetry_path, {
                "ts": int(time.time()*1000), "method": request.method, "path": request.url.path,
                "query": request.url.query, "status": 500, "durationMs": round((time.time()-started)*1000,2),
                "exception": type(exc).__name__,
            })
            raise
        if request.url.path.startswith("/api/"):
            _append_jsonl(telemetry_path, {
                "ts": int(time.time()*1000), "method": request.method, "path": request.url.path,
                "query": request.url.query, "status": int(response.status_code),
                "durationMs": round((time.time()-started)*1000,2),
                "recovery": response.headers.get("X-SHUO-Recovery", RECOVERY_VERSION),
            })
        return response

    # ----- recovery audit -----
    @app.get("/api/v2/_recovery/telemetry")
    async def recovery_telemetry(limit: int = 200):
        rows=[]
        if telemetry_path.exists():
            for line in telemetry_path.read_text("utf-8", errors="ignore").splitlines()[-max(1,min(limit,5000)):]:
                try: rows.append(json.loads(line))
                except Exception: pass
        counts={}
        for row in rows:
            key=f"{row.get('method')} {row.get('path')}"
            info=counts.setdefault(key,{"requests":0,"statuses":{}}); info["requests"]+=1
            s=str(row.get("status")); info["statuses"][s]=info["statuses"].get(s,0)+1
        return {"success":True,"items":rows,"summary":counts}

    @app.post("/api/v2/_recovery/telemetry/clear")
    async def recovery_telemetry_clear():
        telemetry_path.unlink(missing_ok=True)
        return {"success":True}

    # ----- config/runtime/heartbeat -----
    @app.get("/api/config")
    async def api_config_get():
        return _safe_json(api_config_path,{})

    @app.post("/api/config")
    async def api_config_post(request: Request):
        try: payload=await request.json()
        except Exception: payload={}
        if not isinstance(payload,dict): return JSONResponse({"error":"Config must be an object"},status_code=400)
        _atomic_json(api_config_path,payload)
        return {"success":True,**payload}

    @app.get("/api/v2/runtime/info")
    async def runtime_info():
        return {
            "version":APP_VERSION,"appVersion":APP_VERSION,"isDevBuild":False,"isAdvancedMode":True,
            "platform":platform.system().lower(),"arch":platform.machine(),"recoveryVersion":RECOVERY_VERSION,
            "nativeBackend":False,"compatBackend":True,
        }

    @app.get("/api/v2/heartbeat_stream")
    async def heartbeat_stream():
        async def gen():
            yield "event: open\ndata: {\"ok\":true}\n\n"
            for _ in range(30):
                await asyncio.sleep(2)
                yield f"data: {{\"ts\":{int(time.time()*1000)}}}\n\n"
        return StreamingResponse(gen(),media_type="text/event-stream",headers={"Cache-Control":"no-cache"})

    @app.post("/api/v2/app-activity/startup")
    async def app_activity_startup(request: Request):
        try: payload=await request.json()
        except Exception: payload={}
        row={"ts":int(time.time()*1000),**(payload if isinstance(payload,dict) else {})}
        _append_jsonl(activity_path,row)
        return {"success":True,"recorded":True,"recoveryMode":True}

    # ----- shortcuts / subscription / update -----
    @app.get("/api/v2/canvas-shortcuts")
    async def canvas_shortcuts_get():
        value=persistence.load_user_json("canvas-shortcuts.json")
        # Match the desktop first-run response: null selects the renderer's
        # built-in catalog; an empty object fails its schemaVersion validation.
        return value if value is not None else {"catalog":None,"revision":"","developerMode":True}

    @app.post("/api/v2/canvas-shortcuts")
    async def canvas_shortcuts_post(request: Request):
        payload=await _body_json(request)
        persistence.save_user_json("canvas-shortcuts.json",payload)
        return {"success":True,**payload}

    @app.get("/api/v2/subscription/status")
    async def subscription_status(installId: str = ""):
        return local_entitlement_payload(installId)

    @app.get("/api/v2/runtime/entitlements")
    async def runtime_entitlements():
        return local_entitlement_payload()

    @app.post("/api/v2/subscription/activate")
    async def subscription_activate(request: Request):
        payload=await _body_json(request)
        return local_entitlement_payload(str(payload.get("installId") or ""))

    @app.post("/api/v2/subscription/authorization/clear")
    async def subscription_clear(request: Request):
        return {**local_entitlement_payload(), "cleared": False}

    @app.get("/api/v2/update/check")
    async def update_check(force: str = "", includeCurrent: str = ""):
        return {"success":True,"updateAvailable":False,"currentVersion":APP_VERSION,"latestVersion":APP_VERSION,"recoveryMode":True}

    @app.get("/api/v2/update/local-preview")
    async def update_preview():
        return {"success":True,"available":False,"version":APP_VERSION,"recoveryMode":True}

    @app.post("/api/v2/update/apply")
    async def update_apply():
        return {"success":False,"applied":False,"message":"Updates are disabled in recovered source mode","recoveryCode":"RECOVERY_UPDATE_DISABLED"}

    # ----- model catalog / local provider surfaces -----
    @app.get("/api/v2/model-catalog")
    async def model_catalog(provider: str = ""):
        body={"provider":provider or "binghuo","version":1,"models":[],"items":[],"recoveryMode":True}
        raw=json.dumps(body,sort_keys=True).encode(); etag='"'+hashlib.sha256(raw).hexdigest()[:24]+'"'
        return JSONResponse(body,headers={"ETag":etag,"Cache-Control":"no-cache"})

    @app.get("/api/v2/cli-providers/status")
    async def cli_status():
        return {"providers":{"codex":{"installed":False,"available":False,"loggedIn":False,"status":"unavailable","recoveryMode":True}}}

    @app.get("/api/v2/cli-providers/{provider}/models")
    async def cli_models(provider: str):
        return {"provider":provider,"models":[],"items":[],"recoveryMode":True}

    @app.post("/api/v2/cli-providers/{provider}/login")
    async def cli_login(provider: str):
        return {"provider":provider,"success":False,"loggedIn":False,"message":"CLI provider is unavailable in recovery environment","recoveryCode":"CLI_UNAVAILABLE"}

    @app.post("/api/v2/cli-providers/{provider}/logout")
    async def cli_logout(provider: str):
        return {"provider":provider,"success":True,"loggedIn":False,"recoveryMode":True}

    @app.post("/api/v2/cli-providers/generate-text")
    async def cli_generate_text():
        return JSONResponse({"error":"CLI provider execution unavailable","recoveryCode":"CLI_UNAVAILABLE"},status_code=503)

    @app.post("/api/v2/cli-providers/generate-image")
    async def cli_generate_image():
        return JSONResponse({"error":"CLI provider execution unavailable","recoveryCode":"CLI_UNAVAILABLE"},status_code=503)

    @app.api_route("/api/v2/cli-providers",methods=["GET","POST"])
    async def cli_root():
        return {"providers":{"codex":{"available":False,"loggedIn":False}},"recoveryMode":True}

    # ----- collaboration control / director camera -----
    @app.get("/api/v2/collaboration/config")
    async def collaboration_config():
        return {"success":True,"enabled":True,"protocol":5,"documentSchema":"1","localOnly":True,"recoveryMode":True}

    @app.post("/api/v2/collaboration/control")
    async def collaboration_control(request: Request):
        payload=await _body_json(request); action=str(payload.get("action") or "")
        if action in {"list","disconnect"}:
            return {"success":True,"rooms":[] if action=="list" else None,"recoveryMode":True}
        return JSONResponse({"success":False,"message":"LAN collaboration host transport is not active in V12","code":"HOST_UNAVAILABLE","recoveryMode":True},status_code=503)

    @app.api_route("/api/collaboration/v1",methods=["GET","POST"])
    async def collaboration_identity_root():
        return JSONResponse({"success":False,"code":"AUTH_NOT_DEPLOYED","message":"External collaboration identity service is not bundled in recovered local backend"},status_code=503)

    @app.api_route("/api/collaboration/v1/{tail:path}",methods=["GET","POST"])
    async def collaboration_identity_stub(tail: str):
        return JSONResponse({"success":False,"code":"AUTH_NOT_DEPLOYED","message":"External collaboration identity service is not bundled in recovered local backend"},status_code=503)

    @app.post("/api/v2/storyboard3d/director-camera")
    async def director_camera(request: Request):
        payload=await _body_json(request); action=str(payload.get("action") or "")
        if action=="create":
            token=secrets.token_urlsafe(18); director_sessions[token]={"pose":None,"createdAt":int(time.time()*1000)}
            return {"success":True,"readToken":token,"pairingToken":token,"enableLan":bool(payload.get("enableLan")),"recoveryMode":True}
        token=str(payload.get("readToken") or "")
        if action=="read":
            if token not in director_sessions:return JSONResponse({"error":"Pairing not found"},status_code=404)
            return {"success":True,"pose":director_sessions[token].get("pose"),"readToken":token}
        if action=="close":
            director_sessions.pop(token,None); return {"success":True,"closed":True}
        return JSONResponse({"error":"Invalid director-camera action"},status_code=400)

    @app.get("/api/v2/storyboard3d/model-pack")
    async def storyboard_pack_root():
        root=assets_dir/"storyboard3d-model-pack"; files=[p for p in root.rglob("*") if p.is_file()] if root.exists() else []
        return {"success":True,"installed":bool(files),"packId":"storyboard3d-model-pack","version":"recovered" if files else "","requiredVersion":"","assetCount":len(files),"assets":[],"downloadBytes":sum(p.stat().st_size for p in files),"installProgress":{"state":"installed" if files else "idle","percent":100 if files else 0}}

    @app.get("/api/v2/storyboard3d/model-pack/status")
    async def storyboard_pack_status():
        root=assets_dir/"storyboard3d-model-pack"; files=[p for p in root.rglob('*') if p.is_file()] if root.exists() else []
        return {"success":True,"installed":bool(files),"packId":"storyboard3d-model-pack","version":"recovered" if files else "","requiredVersion":"","assetCount":len(files),"assets":[],"downloadBytes":sum(p.stat().st_size for p in files),"installProgress":{"state":"installed" if files else "idle","percent":100 if files else 0}}

    @app.post("/api/v2/storyboard3d/model-pack/install")
    async def storyboard_pack_install():
        return JSONResponse({"error":"Model pack download is unavailable in offline recovery mode","recoveryCode":"EXTERNAL_NETWORK_DISABLED"},status_code=503)

    @app.get("/api/v2/person-replacement/model-pack")
    async def person_pack_root_alias():
        # Exact literal exists in the renderer; normal runtime uses /status.
        return {"success":True,"packId":"person-replacement-model-pack","installed":False,"recoveryMode":True}

    # ----- image utilities -----
    @app.post("/api/v2/grid_tiles/crop")
    async def crop_grid_tiles(request: Request):
        payload=await _body_json(request)
        try:
            from PIL import Image
            src=_state_media_path(payload.get("localPath"),state_dir)
            if not src.exists(): return JSONResponse({"error":"Source image not found"},status_code=404)
            cols=max(1,int(payload.get("cols") or 0)); rows=max(1,int(payload.get("rows") or 0))
            ext=str(payload.get("ext") or "jpg").lower().lstrip('.'); quality=max(1,min(100,int(payload.get("quality") or 85)))
            sub=str(payload.get("subDir") or "grid-tiles").strip('/\\') or 'grid-tiles'
            outdir=(output_dir/sub).resolve(); outdir.mkdir(parents=True,exist_ok=True)
            im=Image.open(src); w,h=im.size; tiles=[]
            for y in range(rows):
                for x in range(cols):
                    box=(round(x*w/cols),round(y*h/rows),round((x+1)*w/cols),round((y+1)*h/rows))
                    crop=im.crop(box); name=f"tile_{y+1:02d}_{x+1:02d}_{uuid.uuid4().hex[:6]}.{ext}"
                    target=outdir/name
                    save_kw={"quality":quality} if ext in {"jpg","jpeg","webp"} else {}
                    if ext in {"jpg","jpeg"} and crop.mode not in {"RGB","L"}: crop=crop.convert("RGB")
                    crop.save(target,format="JPEG" if ext in {"jpg","jpeg"} else ext.upper(),**save_kw)
                    rel=_state_relative_path(target,state_dir); tiles.append({"localPath":rel,"url":"/"+rel,"row":y,"col":x,"width":crop.width,"height":crop.height})
            return {"success":True,"tiles":tiles,"cols":cols,"rows":rows}
        except (ValueError,TypeError) as exc:return JSONResponse({"error":str(exc)},status_code=400)
        except Exception as exc:return JSONResponse({"error":"Grid crop failed","detail":str(exc)},status_code=500)

    @app.post("/api/v2/images/derivatives/ensure")
    async def image_derivatives(request: Request):
        payload=await _body_json(request)
        try:
            from PIL import Image
            src=_state_media_path(payload.get("localPath"),state_dir).resolve()
            if not src.exists(): return JSONResponse({"error":"Image not found"},status_code=404)
            im=Image.open(src); ow,oh=im.size
            digest=hashlib.sha256(str(src).encode()).hexdigest()[:16]
            root=output_dir/"image-derivatives"/digest; root.mkdir(parents=True,exist_ok=True)
            def make(max_side,name,quality):
                c=im.copy(); c.thumbnail((max_side,max_side))
                if c.mode not in {"RGB","L"}: c=c.convert("RGB")
                p=root/name; c.save(p,"JPEG",quality=quality,optimize=True)
                return _state_relative_path(p,state_dir)
            display=make(2048,"display.jpg",88); thumb=make(512,"thumb.jpg",82)
            try: original=_state_relative_path(src,state_dir)
            except ValueError: original=str(src)
            return {"success":True,"localPath":original,"originalLocalPath":original,"displayLocalPath":display,"thumbLocalPath":thumb,"originalWidth":ow,"originalHeight":oh}
        except Exception as exc:return JSONResponse({"error":"Image derivative generation failed","detail":str(exc)},status_code=400)

    @app.get("/api/v2/images")
    async def images_list():
        return {"items":[],"recoveryMode":True}

    # ----- feature surfaces where binary/model/cloud dependencies remain -----
    @app.get("/api/v2/matting/sam3/info")
    async def sam3_info():
        return {"success":True,"available":False,"prepared":False,"recoveryMode":True,"reason":"SAM3 model runtime was not bundled as maintainable source"}

    @app.post("/api/v2/matting/sam3/prepare")
    async def sam3_prepare():
        return JSONResponse({"error":"SAM3 runtime unavailable","recoveryCode":"MODEL_RUNTIME_UNAVAILABLE"},status_code=503)

    @app.post("/api/v2/matting/sam3/segment")
    async def sam3_segment():
        return JSONResponse({"error":"SAM3 runtime unavailable","recoveryCode":"MODEL_RUNTIME_UNAVAILABLE"},status_code=503)

    @app.post("/api/v2/matting/sam3/segment_raw")
    async def sam3_segment_raw():
        return Response(status_code=404)

    @app.post("/api/v2/story-workspace/assets/extract-local")
    async def story_asset_extract_local():
        return JSONResponse({"error":"Local PP-UIE extraction runtime unavailable","recoveryCode":"MODEL_RUNTIME_UNAVAILABLE"},status_code=503)

    @app.post("/api/v2/canvas-mcp/control")
    async def canvas_mcp_control(request: Request):
        payload=await _body_json(request)
        return {"success":False,"available":False,"action":payload.get("action"),"message":"Canvas MCP broker is disabled in recovery compatibility mode","recoveryCode":"MCP_DISABLED"}

    @app.post("/api/v2/object-storage/test")
    async def object_storage_test():
        return JSONResponse({"success":False,"error":"External object storage testing disabled in safe recovery mode","recoveryCode":"EXTERNAL_NETWORK_DISABLED"},status_code=503)

    @app.post("/api/v2/object-storage/upload")
    async def object_storage_upload():
        return JSONResponse({"error":"External object storage upload disabled in safe recovery mode","recoveryCode":"EXTERNAL_NETWORK_DISABLED"},status_code=503)

    # Only the official RunningHub sites are reachable through these recovered contracts.
    @app.api_route("/api/v2/runninghubwf/{tail:path}",methods=["GET","POST"])
    async def runninghub_remaining(tail: str, request: Request):
        if request.method != "POST" or tail not in {"run", "query", "cancel"}:
            return JSONResponse({"error":"Unsupported RunningHub operation","operation":tail,"recoveryCode":"UNKNOWN_OPERATION"},status_code=404)
        return await asyncio.to_thread(workflow_request, tail, await _body_json(request))

    @app.api_route("/api/v2/proxy/{tail:path}",methods=["GET","POST","DELETE"])
    async def proxy_remaining(tail: str, request: Request):
        if tail == "upload-local-media" and request.method == "POST":
            payload=await _body_json(request)
            raw=str(payload.get("localPath") or "").replace("\\","/").lstrip("/")
            parts=raw.split("/")
            if not raw or any(part in {"", ".", ".."} for part in parts) or not raw.lower().startswith(("output/", "data/assets/", "data/uploads/", "thumbs/")) or str(payload.get("mediaKind") or "") != "video" or str(payload.get("multipartField") or "file") != "file":
                return JSONResponse({"error":"Invalid local media path","recoveryCode":"INVALID_REQUEST"},status_code=400)
            source=(state_dir / Path(*parts)).resolve()
            if state_dir.resolve() not in (source,*source.parents):
                return JSONResponse({"error":"Invalid local media path","recoveryCode":"INVALID_REQUEST"},status_code=400)
            if not source.is_file():
                return JSONResponse({"error":"Local media not found","recoveryCode":"SOURCE_NOT_FOUND"},status_code=404)
            try: limit=min(256*1024*1024,max(1,int(payload.get("maxBytes") or 256*1024*1024)))
            except (ValueError,TypeError,OverflowError):
                return JSONResponse({"error":"Invalid upload size limit","recoveryCode":"INVALID_REQUEST"},status_code=400)
            if source.stat().st_size > limit:
                return JSONResponse({"error":"Local media exceeds upload limit","recoveryCode":"UPLOAD_TOO_LARGE"},status_code=413)
            filename=Path(str(payload.get("filename") or source.name).replace("\\","/")).name
            return await asyncio.to_thread(local_media_upload,str(request.query_params.get("apiUrl") or ""),str(request.headers.get("Authorization") or ""),source,filename)
        if tail == "apimart-upload" and request.method == "POST":
            if len(await request.body()) > 64 * 1024 * 1024:
                return JSONResponse({"error":"Upload too large","recoveryCode":"INVALID_REQUEST"},status_code=413)
            form=await request.form()
            upload=form.get("file")
            if not isinstance(upload,StarletteUploadFile):
                return JSONResponse({"error":"Missing upload file","recoveryCode":"INVALID_REQUEST"},status_code=400)
            return await asyncio.to_thread(
                apimart_image_upload,str(form.get("apiUrl") or ""),str(form.get("apiKey") or ""),
                str(upload.filename or "upload.png"),str(upload.content_type or "application/octet-stream"),await upload.read(),
            )
        is_json = "application/json" in str(request.headers.get("Content-Type") or "").lower()
        payload = await _body_json(request) if request.method == "POST" and is_json else None
        data = await request.body() if request.method == "POST" and payload is None else None
        if data is not None and len(data) > 64 * 1024 * 1024:
            return JSONResponse({"error":"Upload too large","recoveryCode":"INVALID_REQUEST"},status_code=413)
        api_url=str(request.query_params.get("apiUrl") or (payload or {}).get("apiUrl") or "")
        try:
            parsed_url = urlsplit(api_url)
            host = parsed_url.hostname
        except ValueError:
            parsed_url = None
            host = None
        # Older desktop configurations used the api.* aliases.  Canonicalize only a
        # fully valid, credential-free HTTPS URL to the same www.* endpoints that
        # the installed desktop client uses before applying the strict transport.
        runninghub_compat_hosts = {
            "api.runninghub.cn": "www.runninghub.cn",
            "api.runninghub.ai": "www.runninghub.ai",
        }
        if (host in runninghub_compat_hosts and parsed_url is not None
                and parsed_url.scheme == "https" and parsed_url.port is None
                and not parsed_url.username and not parsed_url.password and not parsed_url.fragment):
            api_url = parsed_url._replace(netloc=runninghub_compat_hosts[host]).geturl()
            host = runninghub_compat_hosts[host]
        if host in {"www.runninghub.cn","www.runninghub.ai"}:
            return await asyncio.to_thread(
                proxy_request, tail, request.method, api_url,
                str(request.headers.get("Authorization") or ""), payload, data,
                str(request.headers.get("Content-Type") or ""),
            )
        return await asyncio.to_thread(provider_request,tail,request.method,api_url,dict(request.headers),payload=payload,data=data)

    @app.api_route("/api/v2/custom-providers/{tail:path}",methods=["GET","POST","DELETE"])
    @app.api_route("/api/v2/custom-providers",methods=["GET","POST","DELETE"])
    async def custom_provider_stub(request: Request, tail: str = ""):
        if request.method=="GET": return {"items":[],"providers":[],"recoveryMode":True}
        return JSONResponse({"error":"Custom-provider discovery transport unavailable","recoveryCode":"EXTERNAL_NETWORK_DISABLED"},status_code=503)

    # ----- legacy project API -----
    @app.post("/api/projects")
    async def legacy_project_create(request: Request):
        payload=await _body_json(request); pid=str(payload.get("id") or uuid.uuid4().hex); name=str(payload.get("name") or pid)
        persistence.save_project({"filename":pid+".json","data":{"projectName":name,"canvases":[]},"allowEmptyOverwrite":True})
        return {"success":True,"id":pid,"name":name}

    @app.delete("/api/projects")
    async def legacy_project_delete(id: str = ""):
        if not id:return JSONResponse({"error":"Missing project id"},status_code=400)
        removed=persistence.delete_project(id+".json") or persistence.delete_project(id+".aicanvas")
        return {"success":True,"deleted":removed}

    # ----- project package staging (Web-compatible recovery of desktop upload bridge) -----
    @app.post("/api/v2/desktop/project/stage-package")
    async def desktop_project_stage_package(request: Request, filename: str = ""):
        safe_name=Path(str(filename or "project.aicpkg")).name
        if not safe_name.lower().endswith(".aicpkg"):
            return JSONResponse({"error":"Only .aicpkg project packages are supported"},status_code=400)
        body=await request.body()
        if not body:
            return JSONResponse({"error":"Project package is empty"},status_code=400)
        stage_id=uuid.uuid4().hex
        stage_dir=state_dir/"data"/"project-package-staging"
        stage_dir.mkdir(parents=True,exist_ok=True)
        target=stage_dir/f"{stage_id}-{safe_name}"
        target.write_bytes(body)
        rel=target.relative_to(state_dir).as_posix()
        return {"success":True,"stageId":stage_id,"filename":safe_name,"path":rel,"localPath":rel,"sizeBytes":len(body)}

    @app.post("/api/v2/desktop/project/discard-staged-package")
    async def desktop_project_discard_staged_package(request: Request):
        payload=await _body_json(request)
        stage_id=str(payload.get("stageId") or "").strip().lower()
        if not stage_id:
            return {"success":True,"removed":False}
        stage_dir=state_dir/"data"/"project-package-staging"
        removed=False
        if stage_dir.exists():
            for candidate in stage_dir.glob(stage_id+"-*"):
                if candidate.is_file():
                    candidate.unlink(missing_ok=True); removed=True
        return {"success":True,"removed":removed,"stageId":stage_id}

    # ----- selected desktop bridge endpoints with safe Web-compatible equivalents -----
    @app.post("/api/v2/desktop/diagnostics/log-event")
    async def desktop_log_event(request: Request):
        _append_jsonl(v12_dir/"diagnostics.jsonl",await _body_json(request)); return {"success":True}

    @app.get("/api/v2/desktop/app/get-version")
    async def desktop_get_version(): return {"success":True,"version":APP_VERSION}

    @app.get("/api/v2/desktop/app/get-device-id")
    async def desktop_get_device_id():
        path=v12_dir/"device-id.txt"
        if not path.exists():path.write_text("recovery-"+uuid.uuid4().hex,"utf-8")
        return {"success":True,"deviceId":path.read_text("utf-8").strip()}

    @app.get("/api/v2/desktop/app/update-state")
    async def desktop_update_state(): return {"success":True,"state":"idle","updateAvailable":False}

    @app.post("/api/v2/desktop/media-task/enqueue")
    async def media_task_enqueue(request: Request):
        result = media_tasks.enqueue(await _body_json(request))
        return JSONResponse(result, status_code=200 if result.get("success") else 400)

    @app.post("/api/v2/desktop/media-task/list")
    async def media_task_list(request: Request):
        return media_tasks.list(await _body_json(request))

    @app.post("/api/v2/desktop/media-task/cancel")
    async def media_task_cancel(request: Request):
        result = media_tasks.cancel(await _body_json(request))
        return JSONResponse(result, status_code=200 if result.get("success") else 404)

    @app.post("/api/v2/desktop/secure-settings/get")
    async def secure_get(request: Request):
        p=await _body_json(request)
        if not secure_storage_available(): return {"success":True,"ok":True,"available":False,"values":{}}
        stored=_safe_json(secure_settings_path,{})
        if not isinstance(stored,dict): stored={}
        keys=p.get("keys")
        requested=keys if isinstance(keys,list) else [str(p.get("key") or "")]
        values={}
        try:
            for key in requested:
                if not isinstance(key,str) or key not in stored: continue
                values[key]=unprotect_setting(stored[key])
                if not str(stored[key]).startswith("dpapi:"):
                    stored[key]=protect_setting(values[key])
                    _atomic_json(secure_settings_path,stored)
        except (OSError,ValueError,RuntimeError):
            return {"success":False,"ok":False,"available":False,"values":{}}
        if isinstance(keys,list): return {"success":True,"ok":True,"available":True,"values":values}
        return {"success":True,"ok":True,"available":True,"value":values.get(requested[0])}

    @app.post("/api/v2/desktop/secure-settings/set")
    async def secure_set(request: Request):
        p=await _body_json(request); key=str(p.get("key") or "")
        if not secure_storage_available() or not re.fullmatch(r"[A-Za-z0-9._:-]{1,160}",key):
            return {"success":False,"ok":False,"available":secure_storage_available()}
        try:
            d=_safe_json(secure_settings_path,{})
            if not isinstance(d,dict): d={}
            d[key]=protect_setting(str(p.get("value") or ""));_atomic_json(secure_settings_path,d)
        except (OSError,ValueError,RuntimeError):
            return {"success":False,"ok":False,"available":False}
        return {"success":True,"ok":True,"available":True}

    @app.post("/api/v2/desktop/secure-settings/delete")
    async def secure_delete(request: Request):
        p=await _body_json(request); key=str(p.get("key") or "")
        if not secure_storage_available() or not re.fullmatch(r"[A-Za-z0-9._:-]{1,160}",key):
            return {"success":False,"ok":False,"available":secure_storage_available()}
        d=_safe_json(secure_settings_path,{})
        if not isinstance(d,dict): d={}
        d.pop(key,None);_atomic_json(secure_settings_path,d)
        return {"success":True,"ok":True,"available":True}

    @app.post("/api/v2/desktop/clipboard/read-text")
    async def clipboard_read_text(): return {"success":True,"text":virtual_clipboard["text"]}

    @app.post("/api/v2/desktop/clipboard/write-text")
    async def clipboard_write_text(request: Request):
        p=await _body_json(request); virtual_clipboard["text"]=str(p.get("text") or ""); return {"success":True}

    @app.post("/api/v2/desktop/custom-ai-apps/read")
    async def custom_apps_read(): return {"success":True,"data":_safe_json(custom_apps_path,{})}

    @app.post("/api/v2/desktop/custom-ai-apps/write")
    async def custom_apps_write(request: Request):
        p=await _body_json(request);_atomic_json(custom_apps_path,p);return {"success":True}

    @app.get("/api/v2/desktop/project/list-recent")
    async def recent_projects(): return {"success":True,"items":_safe_json(recent_projects_path,[])}

    @app.post("/api/v2/desktop/project/get-recovery-snapshot-info")
    async def recovery_snapshot_info(): return {"success":True,"exists":recovery_snapshot_path.exists(),"updatedAt":int(recovery_snapshot_path.stat().st_mtime*1000) if recovery_snapshot_path.exists() else 0}

    @app.post("/api/v2/desktop/project/read-recovery-snapshot")
    async def recovery_snapshot_read(): return {"success":True,"snapshot":_safe_json(recovery_snapshot_path,None)}

    @app.post("/api/v2/desktop/project/write-recovery-snapshot")
    async def recovery_snapshot_write(request: Request):
        p=await _body_json(request)
        _atomic_json(recovery_snapshot_path,p)
        multi_data=p.get("multiData") if isinstance(p.get("multiData"),dict) else p.get("data") if isinstance(p.get("data"),dict) else None
        if isinstance(multi_data,dict) and isinstance(multi_data.get("canvases"),list):
            project_id=str(p.get("projectId") or "default_v2_project").strip() or "default_v2_project"
            project_name=str(p.get("projectName") or project_id).strip() or project_id
            try:
                saved=persistence.save_project({"projectId":project_id,"projectName":project_name,"filename":project_id+".aicanvas","data":{**multi_data,"projectName":project_name},"allowEmptyOverwrite":True})
            except (ValueError,RuntimeError) as exc:
                return JSONResponse({"success":False,"error":str(exc)},status_code=400)
            return {"success":True,"project":saved}
        return {"success":True}

    @app.post("/api/v2/desktop/project/clear-recovery-snapshot")
    async def recovery_snapshot_clear(): recovery_snapshot_path.unlink(missing_ok=True);return {"success":True}

    @app.api_route("/api/v2/desktop/{tail:path}",methods=["GET","POST","PUT","PATCH","DELETE"])
    async def desktop_unrecovered(request: Request, tail: str):
        return JSONResponse({"error":"Desktop-only operation is not implemented by the Web compatibility backend","operation":tail,"recoveryCode":"DESKTOP_ONLY","method":request.method},status_code=501)

    # Catch any still-unregistered local API. This is deliberately last so telemetry records
    # gaps as structured 501 rather than opaque 404.
    @app.api_route("/api/v2/{tail:path}",methods=["GET","POST","PUT","PATCH","DELETE"])
    async def v12_unrecovered_api(request: Request, tail: str):
        return JSONResponse({"error":"Route exists in recovered frontend but behavior is not reconstructed yet","path":"/api/v2/"+tail,"method":request.method,"recoveryCode":"NOT_RECONSTRUCTED"},status_code=501)


def _append_jsonl(path: Path, value: Any):
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("a",encoding="utf-8") as f:
        f.write(json.dumps(value,ensure_ascii=False,default=str)+"\n")


async def _body_json(request: Request) -> dict[str,Any]:
    try: data=await request.json()
    except Exception: data={}
    return data if isinstance(data,dict) else {}
