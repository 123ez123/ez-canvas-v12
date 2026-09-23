"""Forensic reconstruction of DreaminaRouteService routing/validation.

Based on shipped native constants, exact route literals, recovered signatures and frontend contracts.
NOT byte-for-byte original source; not wired into runtime.
"""
from __future__ import annotations
import json
from urllib.parse import urlparse, parse_qs

FORENSIC_ONLY = True
TRUE_VALUES = {"1", "true", "yes", "on"}
SUBMIT_ROUTES = {
    "/api/v2/dreamina/text2image": ("submit_text2image", False),
    "/api/v2/dreamina/image2image": ("submit_image2image", False),
    "/api/v2/dreamina/image_upscale": ("submit_image_upscale", False),
    "/api/v2/dreamina/text2video": ("submit_text2video", True),
    "/api/v2/dreamina/image2video": ("submit_image2video", True),
    "/api/v2/dreamina/frames2video": ("submit_frames2video", True),
    "/api/v2/dreamina/multiframe2video": ("submit_multiframe2video", True),
    "/api/v2/dreamina/multimodal2video": ("submit_multimodal2video", True),
}


class DreaminaRouteService:
    def __init__(self, cli_service, subscription_gate_service, video_required_model_id):
        self.cli_service = cli_service
        self.subscription_gate_service = subscription_gate_service
        self.video_required_model_id = str(video_required_model_id or "").strip()

    @staticmethod
    def _json_ok(data):
        return {"kind": "json_ok", "data": data}

    @staticmethod
    def _json_err(code, message):
        return {"kind": "json_err", "code": int(code), "message": str(message)}

    @staticmethod
    def _binary(status, body, content_type="application/octet-stream", headers=None):
        return {"kind": "binary", "status": int(status), "body": body, "contentType": content_type, "headers": headers or {}}

    @classmethod
    def _parse_query(cls, raw_path, max_num_fields=20):
        parsed = urlparse(str(raw_path or ""))
        return parsed.path, parse_qs(parsed.query, keep_blank_values=True, max_num_fields=max_num_fields)

    @classmethod
    def _parse_query_flag(cls, query, key, default=False):
        raw = (query.get(key) or [None])[-1]
        if raw is None:
            return bool(default)
        return str(raw).strip().lower() in TRUE_VALUES

    @classmethod
    def _parse_payload_flag(cls, value):
        if isinstance(value, bool):
            return value
        return str(value or "").strip().lower() in TRUE_VALUES

    @staticmethod
    def _parse_json_object(body):
        if isinstance(body, (bytes, bytearray)):
            body = body.decode("utf-8")
        try:
            data = json.loads(body or "{}") if not isinstance(body, dict) else body
        except json.JSONDecodeError as exc:
            raise ValueError("Invalid JSON") from exc
        if not isinstance(data, dict):
            raise ValueError("Invalid JSON")
        return data

    def _start_login_response(self, force, mode):
        try:
            runtime = self.cli_service.start_login(force=bool(force), mode=mode)
            return self._json_ok({"success": True, "runtime": runtime})
        except Exception as exc:
            return self._json_err(500, str(exc))

    def _import_login_response(self, data):
        try:
            imported = self.cli_service.import_login_response(data.get("loginResponse"))
            return self._json_ok(imported)
        except Exception as exc:
            return self._json_err(500, str(exc))

    def _logout_response(self):
        try:
            return self._json_ok(self.cli_service.logout())
        except Exception as exc:
            return self._json_err(500, str(exc))

    def _video_gate_denial_response(self, handler, data):
        decision = self.subscription_gate_service.check_vip_subscription_gate(required_model_id=self.video_required_model_id)
        if isinstance(decision, dict) and decision.get("allowed") is False:
            denial = self.subscription_gate_service.build_subscription_denial_payload(decision)
            return self._json_err(400, denial if isinstance(denial, str) else json.dumps(denial, ensure_ascii=False))
        return None

    def handle_get(self, handler, path):
        route, qs = self._parse_query(path)
        try:
            if route == "/api/v2/dreamina/status":
                return self._json_ok(self.cli_service.get_status(force_refresh=self._parse_query_flag(qs, "refresh", False)))
            if route == "/api/v2/dreamina/login/runtime":
                return self._json_ok(self.cli_service.get_login_runtime())
            if route == "/api/v2/dreamina/login/qr":
                png_bytes = self.cli_service.get_qr_png()
                if not png_bytes:
                    return self._json_err(404, "Dreamina QR code not ready")
                return self._binary(200, png_bytes, "image/png", {"Cache-Control": "no-store, no-cache, must-revalidate, max-age=0"})
            if route == "/api/v2/dreamina/query_result":
                submit_id = (qs.get("submitId") or [""])[-1]
                if not submit_id:
                    return self._json_err(400, "Missing submitId")
                return self._json_ok(self.cli_service.query_result(submit_id=submit_id, auto_download=self._parse_query_flag(qs, "autoDownload", False)))
        except Exception as exc:
            return self._json_err(500, str(exc))
        return None

    def handle_post(self, handler, path, body):
        try:
            data = self._parse_json_object(body)
        except ValueError:
            return self._json_err(400, "Invalid JSON")

        if path == "/api/v2/dreamina/login":
            return self._start_login_response(False, data.get("mode") or "headless")
        if path == "/api/v2/dreamina/relogin":
            return self._start_login_response(True, data.get("mode") or "headless")
        if path == "/api/v2/dreamina/login/web":
            return self._start_login_response(self._parse_payload_flag(data.get("force")), "oauth")
        if path == "/api/v2/dreamina/login/import":
            return self._import_login_response(data)
        if path == "/api/v2/dreamina/logout":
            return self._logout_response()
        if path == "/api/v2/dreamina/video_queue/cancel":
            try:
                return self._json_ok(self.cli_service.cancel_video_queue_task(data))
            except Exception as exc:
                return self._json_err(500, str(exc))

        route = SUBMIT_ROUTES.get(path)
        if not route:
            return None
        submitter_name, requires_video_gate = route
        submitter = getattr(self.cli_service, submitter_name, None)
        if not callable(submitter):
            return self._json_err(501, "Dreamina submitter unavailable: " + submitter_name)
        if requires_video_gate:
            denial = self._video_gate_denial_response(handler, data)
            if denial is not None:
                return denial
        try:
            return self._json_ok(submitter(data))
        except Exception as exc:
            return self._json_err(500, str(exc))
