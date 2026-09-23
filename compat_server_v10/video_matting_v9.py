from __future__ import annotations
from typing import Any
from urllib.parse import urlparse

DEFAULT_VIDEO_MATTING_APP_ID=''


def normalize_base_url(value:str)->str:
    raw=str(value or '').strip().rstrip('/')
    if not raw:return 'https://www.runninghub.cn'
    p=urlparse(raw)
    if p.scheme not in {'http','https'} or not p.netloc:raise ValueError('Invalid RunningHub base URL')
    return raw


def validate_payload(payload:dict[str,Any])->None:
    if not isinstance(payload,dict):raise ValueError('Invalid JSON')
    if not str(payload.get('apiKey') or '').strip():raise ValueError('Missing apiKey')
    app_id=str(payload.get('appId') or DEFAULT_VIDEO_MATTING_APP_ID).strip()
    if not app_id:raise ValueError('Missing appId')
    nodes=payload.get('nodeInfoList')
    if not isinstance(nodes,list) or not nodes:raise ValueError('Missing nodeInfoList')


def safe_response(payload:dict[str,Any],allow_external:bool=False)->tuple[int,dict[str,Any]]:
    validate_payload(payload)
    base=normalize_base_url(str(payload.get('apiUrl') or ''))
    if not allow_external:
        return 503,{'error':'V10 safe mode blocks external video matting calls','recoveryCode':'EXTERNAL_NETWORK_DISABLED','apiUrl':base,'appId':str(payload.get('appId') or '')}
    # Network execution is deliberately not implemented in the recovery sandbox. The preserved
    # native evidence documents upload/binary and /openapi/v2/run/ai-app/ behavior for Mac A/B.
    return 501,{'error':'External video matting proxy requires native differential validation','recoveryCode':'NATIVE_DIFF_REQUIRED'}
