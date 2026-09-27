from __future__ import annotations

import argparse
import json
import mimetypes
import os
import shutil
import sys
import tempfile
import time
import uuid
from pathlib import Path
from typing import Any

from fastapi import FastAPI, Request, UploadFile, File
from fastapi.responses import JSONResponse, Response
from fastapi.staticfiles import StaticFiles

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
BEHAVIOR_ROOT = ROOT / "forensics" / "backend" / "reconstructed_behavior_v7"
if str(BEHAVIOR_ROOT) not in sys.path:
    sys.path.insert(0, str(BEHAVIOR_ROOT))
SERVICES_ROOT = BEHAVIOR_ROOT / "backend" / "services"
if str(SERVICES_ROOT) not in sys.path:
    sys.path.insert(0, str(SERVICES_ROOT))

from backend.services.comfyui_route_service import ComfyUiRouteService
from backend.services.dreamina_cli_service_state import DreaminaCliServiceReconstruction
from backend.services.dreamina_route_service import DreaminaRouteService
from backend.services.local_media_processing_route_service import LocalMediaProcessingRouteService
from backend.services.person_replacement_model_pack_route_service import PersonReplacementModelPackRouteService
from backend.services.person_replacement_inference_helpers import PersonReplacementInferenceReconstruction
from backend.services.runninghub_definition_service import fetch_runninghub_definition
from backend.services.story_document_route_service import StoryDocumentRouteService

from persistence_v9 import CompatPersistenceV9
from smart_clip_v9 import SmartClipCompatV9
from video_matting_v9 import safe_response as video_matting_safe_response
from v12_extensions import register_v12_extensions
from output_download_v12 import download_public_media, UnsafeOutputUrl, OutputTooLarge, OutputDownloadFailed
from person_replacement_migration_v12 import migrate_legacy_pack

RECOVERY_VERSION = "V12"
APP_VERSION = "0.7.14"
DEFAULT_PORT = 8778

class AllowAllSubscriptionGate:
    def check_vip_subscription_gate(self, required_model_id=""):
        return {"allowed": True, "requiredModelId": required_model_id}
    def build_subscription_denial_payload(self, decision):
        return decision

class SafeDreaminaRunner:
    """Unavailable runner; never fabricate a provider login or generation."""
    def submit(self, subcommand, args, payload):
        return {"success": False, "recoveryCode": "MODEL_RUNTIME_UNAVAILABLE", "message": "Dreamina runtime is not configured"}
    def query(self, submit_id, auto_download=False):
        return {"success": False, "submitId": submit_id, "genStatus": "failed", "recoveryCode": "MODEL_RUNTIME_UNAVAILABLE", "message": "Dreamina runtime is not configured"}
    def login(self, mode="headless"):
        return {"success": False, "loggedIn": False, "phase": "failed", "recoveryCode": "MODEL_RUNTIME_UNAVAILABLE", "message": "Dreamina runtime is not configured"}

class SimpleHandler:
    def __init__(self, headers=None):
        self.headers = headers or {}


def _default_state_dir() -> Path:
    # Electron V12 provides AIC_DATA_DIR=<storageRoot>/data. Reuse that storage root
    # so projects/assets/output survive restarts. Browser-only mode falls back to a
    # stable per-user directory instead of a temporary folder.
    aic_data = str(os.environ.get("AIC_DATA_DIR") or "").strip()
    if aic_data:
        try:
            return Path(aic_data).expanduser().resolve().parent
        except Exception:
            pass
    if os.name == "nt":
        base = Path(os.environ.get("LOCALAPPDATA") or Path.home() / "AppData" / "Local")
    else:
        base = Path(os.environ.get("XDG_DATA_HOME") or (Path.home() / ".local" / "share"))
    return base / "SHUO Canvas Recovery" / "data-v12"


def _external_network_enabled() -> bool:
    value = os.environ.get("SHUO_V12_ALLOW_EXTERNAL_NETWORK")
    if value is None:
        value = os.environ.get("SHUO_V12_ALLOW_EXTERNAL_NETWORK")
    return str(value or "").strip().lower() in {"1", "true", "yes", "on"}


def make_app() -> FastAPI:
    app = FastAPI(title="EZ Canvas V12 Compatibility Backend", version=f"{APP_VERSION}-{RECOVERY_VERSION}")
    state_dir = Path(os.environ.get("SHUO_V12_STATE_DIR") or _default_state_dir()).expanduser().resolve()
    state_dir.mkdir(parents=True, exist_ok=True)
    output_dir = state_dir / "output"
    output_dir.mkdir(parents=True, exist_ok=True)
    assets_dir = state_dir / "assets"
    assets_dir.mkdir(parents=True, exist_ok=True)

    safe_runner = SafeDreaminaRunner()
    dreamina_cli = DreaminaCliServiceReconstruction(
        command_runner=safe_runner.submit,
        query_runner=safe_runner.query,
        login_runner=safe_runner.login,
        queue_index_path=str(state_dir / "dreamina_video_queue.json"),
    )
    dreamina = DreaminaRouteService(dreamina_cli, AllowAllSubscriptionGate(), "seedance-2.5")
    comfy = ComfyUiRouteService()
    orientation_model_source = ROOT / "source" / "assets" / "person-replacement-orientation" / "pp_lcnet_x1_0_pedestrian_attribute.aicmodel"
    person_pack = PersonReplacementModelPackRouteService(lambda: str(assets_dir), str(orientation_model_source))
    person_inference = PersonReplacementInferenceReconstruction(
        model_path=str(assets_dir / "person-replacement-model-pack" / "models" / "object_detection_yolox_2022nov.onnx"),
        reid_model_path=str(assets_dir / "person-replacement-model-pack" / "models" / "osnet_x0_25_msmt17.onnx"),
        # The bundled model contains an ONNX graph despite its .aicmodel suffix.
        # Stage it outside a Unicode workspace path: some Windows OpenCV builds only
        # fail when parsing the model file lazily at the first forward pass.
        orientation_model_path=_stage_orientation_model(orientation_model_source, state_dir),
        media_resolver=lambda value: _resolve_media_path(value, state_dir),
    )
    media = LocalMediaProcessingRouteService(
        output_dir_getter=lambda: str(output_dir),
        resolve_local_virtual_path=lambda value: _resolve_media_path(value, state_dir),
    )
    persistence = CompatPersistenceV9(state_dir)
    smart_clip = SmartClipCompatV9(state_dir, lambda value: _resolve_media_path(value, state_dir))

    def read_body_from_handler(handler, _max_bytes=None):
        return getattr(handler, "body", b"")
    story = StoryDocumentRouteService(read_body_from_handler)

    @app.middleware("http")
    async def recovery_headers(request: Request, call_next):
        response = await call_next(request)
        response.headers["X-SHUO-Recovery"] = RECOVERY_VERSION
        response.headers["X-SHUO-Recovery-Source"] = "evidence-reconstructed"
        # Required by the recovered Electron startup probe.
        response.headers["X-AICanvas-Server"] = "AI CanvasPro"
        if request.url.path == "/" or request.url.path.endswith((".html", ".js", ".mjs", ".css")):
            response.headers["Cache-Control"] = "no-store"
        return response

    @app.get("/api/v2/_recovery/health")
    async def recovery_health():
        return {
            "success": True,
            "version": APP_VERSION,
            "recoveryVersion": RECOVERY_VERSION,
            "nativeRuntimePreserved": True,
            "providerMode": "unconfigured",
            "pid": os.getpid(),
        }

    @app.get("/api/v2/_recovery/routes")
    async def recovery_routes():
        return {"success": True, "routes": sorted(_route_inventory(app))}

    @app.api_route("/api/v2/dreamina/{tail:path}", methods=["GET", "POST"])
    async def dreamina_route(request: Request, tail: str):
        unavailable = {"success": False, "error": "Dreamina runtime is not configured", "recoveryCode": "MODEL_RUNTIME_UNAVAILABLE"}
        if request.method == "POST" and tail in {
            "text2image", "image2image", "image_upscale", "text2video", "image2video",
            "frames2video", "multiframe2video", "multimodal2video",
            "login", "relogin", "login/web", "login/import",
        }:
            return JSONResponse(unavailable, status_code=503)
        if request.method == "GET" and tail == "query_result" and request.query_params.get("submitId"):
            return JSONResponse(unavailable, status_code=503)
        path = request.url.path
        if request.url.query:
            raw_path = path + "?" + request.url.query
        else:
            raw_path = path
        if request.method == "GET":
            result = dreamina.handle_get(SimpleHandler(request.headers), raw_path)
        else:
            body = await request.body()
            result = dreamina.handle_post(SimpleHandler(request.headers), path, body)
        return _adapt_result(result)

    @app.api_route("/api/v2/comfyui/{tail:path}", methods=["GET", "POST"])
    async def comfyui_route(request: Request, tail: str):
        path = request.url.path
        raw_path = path + (("?" + request.url.query) if request.url.query else "")
        if request.method == "GET":
            result = comfy.handle_get(path, raw_path)
        else:
            result = comfy.handle_post(path, await request.body())
        return _adapt_result(result)

    @app.post("/api/v2/runninghubwf/definition")
    async def runninghub_definition(request: Request):
        payload = await _json_body(request)
        if not str(payload.get("apiKey") or payload.get("api_key") or "").strip():
            return JSONResponse({"success": False, "error": "RunningHub API Key is not configured", "recoveryCode": "PROVIDER_NOT_CONFIGURED"}, status_code=503)
        import requests
        result = fetch_runninghub_definition(
            payload,
            requests,
            lambda data: {"kind": "json_ok", "data": data},
            lambda code, msg: {"kind": "json_err", "code": code, "message": msg},
            {
                "runninghub": "https://www.runninghub.cn",
                "runninghub-international": "https://www.runninghub.ai",
            },
        )
        return _adapt_result(result)

    @app.get("/api/v2/person-replacement/model-pack/status")
    async def person_pack_status():
        return _adapt_result(person_pack.handle_get("/api/v2/person-replacement/model-pack/status"))

    @app.post("/api/v2/person-replacement/model-pack/install")
    async def person_pack_install(request: Request):
        result = migrate_legacy_pack(assets_dir)
        if not result["success"]:
            return JSONResponse(result, status_code=404)
        status = _adapt_result(person_pack.handle_get("/api/v2/person-replacement/model-pack/status"))
        status.headers["X-SHUO-Model-Migrated"] = "true" if result.get("migrated") else "false"
        return status

    @app.post("/api/v2/person-replacement/detect")
    async def person_detect(request: Request):
        try:
            return person_inference._detect_people(_normalize_person_detection_request(await request.body()))
        except FileNotFoundError as exc:
            return JSONResponse({"error": str(exc)}, status_code=404)
        except (ValueError, RuntimeError) as exc:
            return JSONResponse({"error": str(exc)}, status_code=400)

    @app.post("/api/v2/person-replacement/identify")
    async def person_identify(request: Request):
        try:
            return person_inference._identify_people(await request.body())
        except FileNotFoundError as exc:
            return JSONResponse({"error": str(exc)}, status_code=404)
        except (ValueError, RuntimeError) as exc:
            return JSONResponse({"error": str(exc)}, status_code=400)

    for media_path in (
        "/api/v2/video/cut", "/api/v2/audio/cut", "/api/v2/video/clip_export", "/api/v2/audio/compose",
        "/api/v2/video/reverse", "/api/v2/video/separate_audio_video", "/api/v2/video/compose",
        "/api/v2/video/meta", "/api/v2/video/first_frame", "/api/v2/video/storyboard_frames",
    ):
        app.add_api_route(media_path, _make_media_endpoint(media, media_path), methods=["POST"])

    @app.post("/api/v2/story-workspace/document/extract")
    async def story_document_extract(request: Request):
        body = await request.body()
        handler = SimpleHandler(request.headers)
        handler.body = body
        result = story.handle_post(handler, "/api/v2/story-workspace/document/extract")
        return _adapt_result(result)

    # --- V9: recovered JsonFileRouteService / MediaFileRouteService persistence ---
    @app.get("/api/v2/projects")
    async def projects_list():
        return persistence.list_projects()

    @app.get("/api/projects")
    async def projects_list_legacy():
        return persistence.list_projects()

    @app.get("/api/v2/projects/{filename}")
    async def project_get(filename: str):
        try:
            value = persistence.load_project(filename)
        except ValueError as exc:
            return JSONResponse({"error": str(exc)}, status_code=500)
        if value is None:
            # The renderer starts at this identity when no project is selected.
            # Materialize it once so startup does not enter its persistence-blocked
            # path after a 404 and discard future automatic snapshots.
            if Path(filename).stem == "default_v2_project":
                value = {
                    "projectName": "default_v2_project",
                    "activeCanvasId": "canvas_1",
                    "canvases": [{"id": "canvas_1", "name": "默认画布", "nodes": [], "edges": [], "viewport": {"x": 0, "y": 0, "zoom": 1.1}}],
                }
                persistence.save_project({"filename": "default_v2_project.aicanvas", "data": value, "allowEmptyOverwrite": True})
                return value
            return JSONResponse({"error": "Project not found"}, status_code=404)
        return value

    @app.post("/api/v2/projects/save")
    async def project_save(request: Request):
        try:
            return persistence.save_project(await _json_body(request))
        except RuntimeError as exc:
            return JSONResponse({"error": str(exc)}, status_code=409)
        except ValueError as exc:
            return JSONResponse({"error": str(exc)}, status_code=400)
        except Exception as exc:
            return JSONResponse({"error": "Failed to save project data", "detail": str(exc)}, status_code=500)

    @app.delete("/api/v2/projects/{filename}")
    async def project_delete(filename: str):
        try:
            if not persistence.delete_project(filename):
                return JSONResponse({"error": "Project not found"}, status_code=404)
            return {"success": True}
        except ValueError as exc:
            return JSONResponse({"error": str(exc)}, status_code=400)

    @app.patch("/api/v2/projects/{filename}")
    async def project_patch(filename: str, request: Request):
        payload = await _json_body(request)
        try:
            return persistence.rename_project(filename, str(payload.get("name") or ""))
        except FileNotFoundError as exc:
            return JSONResponse({"error": str(exc)}, status_code=404)
        except FileExistsError as exc:
            return JSONResponse({"error": str(exc)}, status_code=409)
        except ValueError as exc:
            return JSONResponse({"error": str(exc)}, status_code=400)

    @app.get("/api/v2/assets")
    async def assets_list(request: Request):
        return persistence.list_assets(dict(request.query_params))

    @app.post("/api/v2/assets/save")
    async def asset_save(request: Request):
        try: return persistence.save_asset(await _json_body(request))
        except ValueError as exc: return JSONResponse({"error": str(exc)}, status_code=400)

    @app.delete("/api/v2/assets/{filename}")
    async def asset_delete(filename: str):
        try:
            if not persistence.delete_asset(filename): return JSONResponse({"error": "Asset not found"}, status_code=404)
            return {"success": True}
        except ValueError as exc: return JSONResponse({"error": str(exc)}, status_code=400)

    @app.post("/api/v2/assets/stage")
    async def asset_stage(request: Request, filename: str = "file"):
        try:return persistence.stage_asset(await request.body(), filename)
        except ValueError as exc:return JSONResponse({"error": str(exc)}, status_code=400)

    @app.post("/api/upload")
    async def upload_file(file: UploadFile = File(...), filename: str = ""):
        raw=await file.read(); safe_name=filename or file.filename or "file"
        staged=persistence.stage_asset(raw,safe_name)
        # Legacy upload returns a directly consumable local-path result.
        return {**staged,"success":True,"url":"/"+staged["localPath"]}

    @app.post("/api/upload/presign")
    async def upload_presign(request: Request):
        # Desktop native service exposes this route, but local Web extraction does not need
        # cloud presigning. Keep the contract explicit instead of silently fabricating a URL.
        return JSONResponse({"error":"Upload presign is unavailable in local recovery mode","recoveryCode":"LOCAL_ONLY"},status_code=501)

    @app.post("/api/v2/assets/stage/discard")
    async def asset_stage_discard(request: Request):
        payload=await _json_body(request);return persistence.discard_stage(str(payload.get("stageId") or ""))

    @app.post("/api/v2/assets/thumb/save")
    async def asset_thumb(request: Request):
        payload=await _json_body(request)
        try:return persistence.save_thumb("assets", str(payload.get("assetId") or payload.get("id") or ""), str(payload.get("dataUrl") or ""))
        except Exception as exc:return JSONResponse({"error": str(exc)}, status_code=400)

    @app.post("/api/v2/assets/resolve-files")
    async def asset_resolve(request: Request):
        return persistence.resolve_files(await _json_body(request))

    @app.get("/api/v2/workflows")
    async def workflows_list(): return persistence.list_workflows()

    @app.post("/api/v2/workflows/save")
    async def workflow_save(request: Request):
        try:return persistence.save_workflow(await _json_body(request))
        except ValueError as exc:return JSONResponse({"error":str(exc)},status_code=400)

    @app.delete("/api/v2/workflows/{filename}")
    async def workflow_delete(filename: str):
        try:
            if not persistence.delete_workflow(filename):return JSONResponse({"error":"Workflow not found"},status_code=404)
            return {"success":True}
        except ValueError as exc:return JSONResponse({"error":str(exc)},status_code=400)

    @app.post("/api/v2/workflows/thumb/save")
    async def workflow_thumb(request: Request):
        payload=await _json_body(request)
        try:return persistence.save_thumb("workflows", str(payload.get("workflowId") or payload.get("id") or ""), str(payload.get("dataUrl") or ""))
        except Exception as exc:return JSONResponse({"error":str(exc)},status_code=400)

    @app.get("/api/v2/user")
    async def user_root_get():
        return {"success":True,"storage":"json-files","recoveryVersion":RECOVERY_VERSION}

    @app.get("/api/v2/user/presets")
    async def presets_get():
        return persistence.load_user_json("presets.json") or {}

    @app.get("/api/v2/user/presets/settings")
    async def preset_settings_get():
        return persistence.load_user_json("presets/settings.json") or {}

    @app.post("/api/v2/user/presets/settings")
    async def preset_settings_save(request: Request):
        return persistence.save_user_json("presets/settings.json", await request.json())

    @app.post("/api/v2/user/presets/save")
    async def preset_save(request: Request):
        payload=await _json_body(request);store=persistence.load_user_json("presets.json") or {}
        items=store.get("items") if isinstance(store,dict) else None
        if not isinstance(items,list):items=[]
        node_type=str(payload.get("nodeType") or "");title=str(payload.get("title") or "")
        kept=[x for x in items if not (isinstance(x,dict) and str(x.get("nodeType") or "")==node_type and str(x.get("title") or "")==title)]
        kept.append(payload);persistence.save_user_json("presets.json",{"items":kept});return {"success":True}

    @app.post("/api/v2/user/presets/delete")
    async def preset_delete(request: Request):
        payload=await _json_body(request);store=persistence.load_user_json("presets.json") or {};items=store.get("items") if isinstance(store,dict) else []
        node_type=str(payload.get("nodeType") or "");title=str(payload.get("title") or "")
        kept=[x for x in (items if isinstance(items,list) else []) if not (isinstance(x,dict) and str(x.get("nodeType") or "")==node_type and str(x.get("title") or "")==title)]
        persistence.save_user_json("presets.json",{"items":kept});return {"success":True}

    @app.get("/api/v2/user/{user_path:path}")
    async def user_json_get(user_path: str):
        # special migration status stays explicit in the native API, but is not required for Web extraction.
        if user_path.startswith("file-save-paths/migration/status"):
            return JSONResponse({"error":"File save migration is unavailable"},status_code=404)
        try:
            value=persistence.load_user_json(user_path)
            if value is None:
                if user_path == "settings.json": return {}
                return JSONResponse({"error":"Not found"},status_code=404)
            return value
        except ValueError as exc:return JSONResponse({"error":str(exc)},status_code=400)

    @app.post("/api/v2/user/{user_path:path}")
    async def user_json_post(user_path: str, request: Request):
        if user_path=="file-save-paths/migration/start":
            return JSONResponse({"error":"File save migration is unavailable"},status_code=404)
        try:return persistence.save_user_json(user_path, await request.json())
        except ValueError as exc:return JSONResponse({"error":str(exc)},status_code=400)

    @app.get("/api/v2/output-files")
    async def output_files_list(request: Request):
        try:return persistence.list_output_files(dict(request.query_params))
        except ValueError as exc:return JSONResponse({"error":str(exc)},status_code=400)

    @app.post("/api/v2/output-files/delete")
    async def output_files_delete(request: Request): return persistence.delete_output_files(await _json_body(request))

    @app.post("/api/v2/output-files/video-thumbnail")
    async def output_video_thumbnail(request: Request):
        try:return persistence.save_video_thumbnail(await _json_body(request))
        except ValueError as exc:return JSONResponse({"error":str(exc)},status_code=400)

    @app.post("/api/v2/save_output")
    async def save_output(request: Request, ext: str = "bin", subDir: str = "", kind: str = ""):
        safe_ext="".join(ch for ch in str(ext).lower() if ch.isalnum())[:12] or "bin"
        target_dir=(persistence.output_dir / str(subDir or "").strip("/\\")).resolve()
        if persistence.output_dir.resolve() not in (target_dir,*target_dir.parents):return JSONResponse({"error":"Invalid output directory"},status_code=400)
        target_dir.mkdir(parents=True,exist_ok=True);name=f"output_{int(time.time()*1000)}_{uuid.uuid4().hex[:8]}.{safe_ext}";path=target_dir/name;body=await request.body();path.write_bytes(body)
        rel=path.relative_to(state_dir).as_posix();return {"success":True,"filename":name,"localPath":rel,"url":"/"+rel,"sizeBytes":len(body),"kind":kind}

    @app.post("/api/v2/save_output_from_url")
    async def save_output_from_url(request: Request):
        payload=await _json_body(request);url=str(payload.get("url") or "").strip()
        if not url:return JSONResponse({"error":"保存到 output 失败: 缺少 url"},status_code=400)
        try:max_bytes=int(payload.get("maxBytes") or 256*1024*1024)
        except Exception:max_bytes=256*1024*1024
        max_bytes=max(1,min(max_bytes,1024*1024*1024))
        blob=None;download_path=None;content_type="application/octet-stream"
        if url.startswith('/'):
            local=(state_dir/url.lstrip('/')).resolve()
            if state_dir.resolve() not in (local,*local.parents) or not local.exists():return JSONResponse({"error":"Output source not found"},status_code=404)
            if local.stat().st_size>max_bytes:return JSONResponse({"error":"File too large"},status_code=413)
            blob=local.read_bytes();content_type=mimetypes.guess_type(local.name)[0] or content_type
        elif url.startswith(('https://','http://')):
            try:download_path,content_type=download_public_media(url,persistence.output_dir,max_bytes)
            except UnsafeOutputUrl as exc:return JSONResponse({"error":str(exc)},status_code=400)
            except OutputTooLarge as exc:return JSONResponse({"error":str(exc)},status_code=413)
            except OutputDownloadFailed as exc:return JSONResponse({"error":str(exc)},status_code=502)
        else:return JSONResponse({"error":"Invalid output URL"},status_code=400)
        ext=str(payload.get("ext") or "").strip().lstrip('.').lower()
        if not ext:
            ext=(mimetypes.guess_extension(content_type) or '.bin').lstrip('.')
        ext=''.join(ch for ch in ext if ch.isalnum())[:12] or 'bin'
        name=f"output_{int(time.time()*1000)}_{uuid.uuid4().hex[:8]}.{ext}";path=persistence.output_dir/name
        if download_path is not None:download_path.replace(path)
        else:path.write_bytes(blob)
        rel=path.relative_to(state_dir).as_posix();return {"success":True,"filename":name,"localPath":rel,"url":"/"+rel,"sizeBytes":path.stat().st_size}

    # --- V9: complete selected media route family ---
    @app.post("/api/v2/video/smart_clip")
    async def smart_clip_start(request: Request):
        result=smart_clip.start(await _json_body(request));return JSONResponse(result["body"],status_code=result["status_code"])

    @app.get("/api/v2/video/smart_clip/status")
    async def smart_clip_status(jobId: str = ""):
        result=smart_clip.status(jobId);return JSONResponse(result["body"],status_code=result["status_code"])

    @app.post("/api/v2/video/matting/run")
    async def video_matting_run(request: Request):
        try:
            status,body=video_matting_safe_response(await _json_body(request), _external_network_enabled())
            return JSONResponse(body,status_code=status)
        except ValueError as exc:return JSONResponse({"error":str(exc)},status_code=400)

    # Serve recovery-state media so original HEAD/GET local media checks work.
    @app.api_route("/output/{rel:path}", methods=["GET","HEAD"])
    async def serve_output(rel: str, request: Request): return _serve_state_file(persistence.output_dir, rel, request.method)

    @app.api_route("/data/assets/{rel:path}", methods=["GET","HEAD"])
    async def serve_asset(rel: str, request: Request): return _serve_state_file(persistence.assets_dir, rel, request.method)

    @app.api_route("/thumbs/{rel:path}", methods=["GET","HEAD"])
    async def serve_thumb(rel: str, request: Request): return _serve_state_file(persistence.thumb_dir, rel, request.method)

    register_v12_extensions(app, persistence=persistence, state_dir=state_dir, output_dir=output_dir, assets_dir=assets_dir, local_media_operation=media.handle_post)

    # V12: serve the recovered original renderer from the same origin as the API.
    # Mount last so every explicit /api, /output, /data/assets and /thumbs route keeps priority.
    frontend_root = ROOT / "source"
    if frontend_root.is_dir():
        app.mount("/", StaticFiles(directory=str(frontend_root), html=True), name="recovered-frontend")
    return app


def _resolve_media_path(value: Any, state_dir: Path) -> str:
    raw = str(value or "").strip().replace("\\", "/")
    if not raw:
        return ""
    # The shipped renderer uses URL-like virtual local paths.  They are absolute in URL
    # syntax but are relative to the application data root, not the OS filesystem root.
    virtual = raw.lstrip("/")
    if virtual.startswith(("output/", "data/assets/", "data/uploads/", "thumbs/")):
        parts = [p for p in Path(virtual).parts if p not in ("..", ".")]
        return str((state_dir / Path(*parts)).resolve())
    path = Path(raw)
    if path.is_absolute():
        return str(path)
    safe = Path(*[part for part in path.parts if part not in ("..", ".")])
    return str((state_dir / safe).resolve())


def _stage_orientation_model(source: Path, state_dir: Path) -> str:
    """Copy the bundled ONNX-compatible orientation model to a Windows-safe cache.

    Python can copy the original file from a Unicode workspace path, but some
    OpenCV Windows builds cannot reopen that path when they parse the network.
    ``PROGRAMDATA`` is normally ASCII and gives the cache a stable lifetime;
    callers may override it with ``SHUO_V12_MODEL_CACHE_DIR``.
    """
    if not source.is_file():
        return ""
    configured = str(os.environ.get("SHUO_V12_MODEL_CACHE_DIR") or "").strip()
    if configured:
        cache_root = Path(configured).expanduser()
    elif os.name == "nt":
        cache_root = Path(os.environ.get("PROGRAMDATA") or (Path(tempfile.gettempdir()) / "EZCanvas")) / "EZCanvas" / "model-cache"
    else:
        cache_root = state_dir / "model-cache"
    try:
        cache_root.mkdir(parents=True, exist_ok=True)
        target = cache_root / "paddleclas-pp-lcnet-x1-0-pedestrian-attribute.onnx"
        if not target.is_file() or target.stat().st_size != source.stat().st_size:
            temporary = target.with_suffix(".tmp")
            shutil.copy2(source, temporary)
            temporary.replace(target)
        return str(target)
    except OSError:
        return ""


def _normalize_person_detection_request(body: bytes) -> bytes:
    """Accept the restored renderer's ``confidence`` field used by the V12 UI.

    The recovered inference helper uses the native service name
    ``confidenceThreshold``.  Translating only when that canonical field is
    absent keeps callers that already use it unchanged.
    """
    try:
        payload = json.loads((body or b"").decode("utf-8"))
    except (UnicodeDecodeError, json.JSONDecodeError):
        return body
    if not isinstance(payload, dict) or "confidenceThreshold" in payload or "confidence" not in payload:
        return body
    payload["confidenceThreshold"] = payload["confidence"]
    return json.dumps(payload, ensure_ascii=False).encode("utf-8")



def _serve_state_file(root: Path, rel: str, method: str):
    base=Path(root).resolve(); target=(base/str(rel or '')).resolve()
    if base not in (target,*target.parents) or not target.exists() or not target.is_file():
        return Response(status_code=404)
    stat=target.stat(); media_type=mimetypes.guess_type(target.name)[0] or 'application/octet-stream'
    headers={'Content-Length':str(stat.st_size),'Last-Modified':str(int(stat.st_mtime))}
    if method=='HEAD': return Response(status_code=200,media_type=media_type,headers=headers)
    return Response(content=target.read_bytes(),status_code=200,media_type=media_type,headers=headers)


def _adapt_result(result):
    if result is None:
        return JSONResponse({"error": "Route not recovered"}, status_code=404)
    if not isinstance(result, dict) or "kind" not in result:
        return JSONResponse(result if isinstance(result, (dict, list)) else {"data": result})
    kind = result.get("kind")
    if kind == "json_ok":
        return JSONResponse(result.get("data"))
    if kind == "json_err":
        message = result.get("message")
        payload = message if isinstance(message, dict) else {"error": message}
        return JSONResponse(payload, status_code=int(result.get("code") or 500))
    if kind == "binary":
        body = result.get("body") or b""
        if isinstance(body, str):
            body = body.encode("utf-8")
        return Response(content=body, status_code=int(result.get("status") or 200), media_type=result.get("contentType") or "application/octet-stream", headers=result.get("headers") or {})
    if kind == "forensic_native_required":
        return JSONResponse({"error": "Operation still requires preserved native backend", "operation": result.get("operation"), "recoveryCode": "NATIVE_REQUIRED"}, status_code=501)
    return JSONResponse(result)


async def _json_body(request: Request):
    try:
        data = await request.json()
    except Exception:
        return {}
    return data if isinstance(data, dict) else {}


def _make_media_endpoint(service, path):
    async def endpoint(request: Request):
        return _adapt_result(service.handle_post(path, await request.body()))
    endpoint.__name__ = "media_" + path.rsplit("/", 1)[-1].replace("-", "_")
    return endpoint


def _route_inventory(app: FastAPI):
    out = set()
    for route in app.routes:
        path = getattr(route, "path", None)
        methods = getattr(route, "methods", None) or []
        if path and path.startswith("/api/"):
            for method in methods:
                if method not in {"HEAD", "OPTIONS"}:
                    out.add(f"{method} {path}")
    return out

app = make_app()

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=DEFAULT_PORT)
    args = parser.parse_args()
    import uvicorn
    uvicorn.run(app, host=args.host, port=args.port)
