"""Forensic V5 reconstruction. Not original source."""
from __future__ import annotations
import re

def fetch_runninghub_definition(data, requests_module, json_ok, json_err, base_urls):
    resource_id = str((data or {}).get("resourceId") or "").strip()
    source_type = str((data or {}).get("sourceType") or "").strip()
    profile_id = str((data or {}).get("providerProfileId") or "").strip()
    api_key = str((data or {}).get("apiKey") or "").strip()
    if not re.fullmatch(r"[0-9]{1,30}", resource_id):
        return json_err(400, "请输入有效的 RunningHub ID")
    if source_type not in ("runninghub-ai-app", "runninghub-workflow"):
        return json_err(400, "不支持的 RunningHub 来源类型")
    base_url = (base_urls or {}).get(profile_id)
    if not base_url:
        return json_err(400, "请选择 RunningHub 国内或国际站")
    if not api_key:
        return json_err(400, "请先配置对应站点的 RunningHub API Key")
    headers={"Authorization": "Bearer " + api_key}
    try:
        if source_type == "runninghub-ai-app":
            response=requests_module.post(
                base_url + "/api/webapp/apiCallDemo",
                params={"apiKey": api_key, "webappId": resource_id}, headers=headers, timeout=30, allow_redirects=False)
        else:
            response=requests_module.post(
                base_url + "/api/openapi/getJsonApiFormat",
                json={"apiKey": api_key, "workflowId": resource_id}, headers=headers, timeout=30, allow_redirects=False)
        if response.status_code != 200:
            return json_err(502, f"RunningHub 获取失败（HTTP {response.status_code}），请检查站点、密钥和资源权限")
        payload=response.json()
        if str((payload or {}).get("code")) != "0":
            message=(payload or {}).get("msg") or (payload or {}).get("message") or "获取失败"
            message=str(message).replace(api_key, "[redacted]")
            return json_err(502, "RunningHub：" + message)
        definition=(payload or {}).get("data")
        if not isinstance(definition, dict):
            return json_err(502, "RunningHub 未返回有效配置")
        fields={k:definition.get(k) for k in ("webappName","nodeInfoList","covers","accessEncrypted") if k in definition}
        if "prompt" in definition: fields["prompt"]=definition.get("prompt")
        return json_ok({"code": payload.get("code"), "data": fields})
    except Exception:
        return json_err(502, "RunningHub 配置获取失败，请检查网络后重试")
