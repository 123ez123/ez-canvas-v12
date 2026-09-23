"""V7 high-confidence reconstruction of ``backend.services.canvas_collaboration.document``.

Evidence sources:
- shipped Nuitka ARM64 function symbols/signatures,
- decoded constant stream from the native backend,
- frontend collaborationDocument.js protocol implementation.

This is a forensic source-equivalent, not a byte-identical copy of the lost Python.
"""
from __future__ import annotations

import copy
import json
import math
import re
from typing import Any, Iterable

ID_PATTERN = re.compile(r"^[A-Za-z0-9_.:-]{1,128}$")
ASSET_PATTERN = re.compile(r"^aic-asset:[a-f0-9]{64}$")
LOCAL_MEDIA_PATTERN = re.compile(
    r"^(?:file:|blob:|[A-Za-z]:[\\/]|\\\\|https?://(?:localhost|127\.0\.0\.1)(?::|/))",
    re.I,
)
MAX_DEPTH = 24
MAX_DOCUMENT_BYTES = 8 * 1024 * 1024
MAX_CHANGES = 400
MAX_GRAPH_ENTITIES = 100_000_000  # native constant is present; practical limit is byte-bound first.

UNSAFE_FIELDS = frozenset({"__proto__", "prototype", "constructor"})
SECRET_KEYS = frozenset(
    {
        "authorization",
        "cookie",
        "cookies",
        "password",
        "secret",
        "apikey",
        "accesstoken",
        "refreshtoken",
        "cdkey",
        "providerprofileid",
        "rhproviderprofileid",
        "providerassetrefs",
    }
)
# Native constants expose the private-field rejection text, while frontend protocol
# enumerates the exact transient execution fields.  The backend normalises _/- before matching.
PRIVATE_FIELDS = frozenset(
    {
        "selected", "isselected", "isgenerating", "isloading", "loading", "progress",
        "generationstarttime", "generationendtime", "generationduration", "generationprogress",
        "generationerror", "generationhistory", "generationrecover", "generationqueue",
        "generationtask", "generationrequest", "rhtask", "rhstatus", "taskid", "taskstatus",
        "asynctask", "job", "error", "statusmessage", "hydratedat", "waveformlocalpath",
        "waveformurl",
    }
)


class CollaborationError(ValueError):
    def __init__(self, code: str, message: str, status: int = 400, details: Any = None):
        super().__init__(message)
        self.code = str(code)
        self.status = int(status)
        self.details = details

    def as_dict(self) -> dict[str, Any]:
        out = {"code": self.code, "message": str(self), "status": self.status}
        if self.details is not None:
            out["details"] = self.details
        return out


def require(condition: Any, code: str, message: str, status: int = 400) -> None:
    if not condition:
        raise CollaborationError(code, message, status)


def valid_id(value: Any) -> bool:
    return bool(ID_PATTERN.fullmatch(str(value or "")))


def _normalise_key(value: Any) -> str:
    return re.sub(r"[_-]", "", str(value or "")).lower()


def _is_secret_key(key: Any) -> bool:
    normalized = _normalise_key(key)
    return normalized in SECRET_KEYS or normalized.endswith("apikey")


def _is_private_field(key: Any) -> bool:
    normalized = _normalise_key(key)
    if normalized in PRIVATE_FIELDS:
        return True
    # Match frontend execution-state field families conservatively.
    return normalized.startswith(("generationqueue", "generationtask", "generationrequest", "rhstatus", "rhtask", "asynctask"))


def validate_value(value: Any, depth: int = 0) -> Any:
    """Validate and normalise a collaboration-safe JSON value.

    Native evidence establishes the depth/private/local-media/error rules.  Returning a
    newly normalised object matches the observed ``normalized`` local variable.
    """
    require(depth <= MAX_DEPTH, "INVALID_DOCUMENT", "画布数据层级过深")

    if value is None or isinstance(value, (bool, str)):
        if isinstance(value, str):
            require(not LOCAL_MEDIA_PATTERN.match(value), "LOCAL_MEDIA", "请先上传本地素材")
        return value

    if isinstance(value, (int, float)) and not isinstance(value, bool):
        require(math.isfinite(float(value)), "INVALID_DOCUMENT", "画布包含无效数值")
        return value

    if isinstance(value, (list, tuple)):
        return [validate_value(item, depth + 1) for item in value]

    if isinstance(value, dict):
        normalized: dict[str, Any] = {}
        for key, item in value.items():
            require(isinstance(key, str), "INVALID_DOCUMENT", "不支持的数据字段")
            require(key not in UNSAFE_FIELDS, "INVALID_DOCUMENT", "不支持的数据字段")
            require(not _is_secret_key(key), "PRIVATE_DATA", "协作画布不能包含凭据或个人模型配置")
            require(not _is_private_field(key), "PRIVATE_DATA", "协作画布不能写入其他成员的本地执行状态")
            normalized[key] = validate_value(item, depth + 1)
        return normalized

    raise CollaborationError("INVALID_DOCUMENT", "画布包含不支持的数据", 400)


def _require_graph_shape(graph: Any) -> tuple[dict[str, Any], dict[str, Any]]:
    require(isinstance(graph, dict), "INVALID_DOCUMENT", "画布结构无效")
    nodes = graph.get("nodes")
    edges = graph.get("edges")
    require(isinstance(nodes, dict) and isinstance(edges, dict), "INVALID_DOCUMENT", "画布结构无效")
    require(len(nodes) + len(edges) <= MAX_GRAPH_ENTITIES, "ROOM_LIMIT", "超过协作画布容量")
    return nodes, edges


def validate_graph(graph: Any) -> dict[str, dict[str, Any]]:
    nodes, edges = _require_graph_shape(graph)
    normalized = {"nodes": {}, "edges": {}}

    # Validate nodes first so parent/edge references can be checked against a complete set.
    for key, entity in nodes.items():
        require(valid_id(key), "INVALID_DOCUMENT", "节点或连线身份无效")
        require(isinstance(entity, dict), "INVALID_DOCUMENT", "画布结构无效")
        item = validate_value(entity)
        require(valid_id(item.get("id", key)), "INVALID_DOCUMENT", "节点或连线身份无效")
        require(bool(str(item.get("type") or "").strip()), "INVALID_DOCUMENT", "节点缺少类型")
        for field in ("x", "y", "width", "height"):
            if field in item:
                try:
                    number = float(item[field])
                except (TypeError, ValueError):
                    number = math.nan
                require(math.isfinite(number), "INVALID_DOCUMENT", "节点尺寸或位置无效")
        normalized["nodes"][key] = item

    # Detect parent cycles / dangling parent IDs.
    for key, entity in normalized["nodes"].items():
        parent = entity.get("parentId")
        seen = {key}
        while parent:
            require(valid_id(parent) and parent in normalized["nodes"], "INVALID_DOCUMENT", "分组引用无效")
            require(parent not in seen, "INVALID_DOCUMENT", "分组引用无效")
            seen.add(parent)
            parent = normalized["nodes"][parent].get("parentId")

    for key, entity in edges.items():
        require(valid_id(key), "INVALID_DOCUMENT", "节点或连线身份无效")
        require(isinstance(entity, dict), "INVALID_DOCUMENT", "画布结构无效")
        item = validate_value(entity)
        require(valid_id(item.get("id", key)), "INVALID_DOCUMENT", "节点或连线身份无效")
        source = item.get("sourceId")
        target = item.get("targetId")
        require(source in normalized["nodes"] and target in normalized["nodes"], "INVALID_DOCUMENT", "连线端点已不存在")
        normalized["edges"][key] = item

    encoded = json.dumps(normalized, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
    require(len(encoded) <= MAX_DOCUMENT_BYTES, "ROOM_LIMIT", "协作画布数据超过 8 MiB")
    return normalized


def _same(left: Any, right: Any) -> bool:
    # JSON-equivalence mirrors the frontend graphChanges logic and avoids object identity.
    return left == right


def _merge_fields(current: Any, after: Any) -> Any:
    """Conservative reconstruction of field_merge behavior for partial node updates.

    Native document.apply_changes references ``merge_fields``.  Exact conflict metadata is
    implemented in a separate native module; this equivalent recursively merges dictionaries.
    """
    if isinstance(current, dict) and isinstance(after, dict):
        out = copy.deepcopy(current)
        for key, value in after.items():
            if isinstance(value, dict) and isinstance(out.get(key), dict):
                out[key] = _merge_fields(out[key], value)
            else:
                out[key] = copy.deepcopy(value)
        return out
    return copy.deepcopy(after)


def apply_changes(graph: Any, changes: Iterable[dict[str, Any]]) -> dict[str, dict[str, Any]]:
    """Apply a bounded, optimistic transaction to a graph.

    Recovered locals: ``result,touched,change,kind,key,before,after,current``.  Native error
    constants prove duplicate-target and missing-version checks.  A change therefore requires
    ``before`` and ``after`` fields, even when either is ``None``.
    """
    base = validate_graph(graph)
    changes = list(changes or [])
    require(0 < len(changes) <= MAX_CHANGES, "INVALID_OPERATION", "操作为空或过大")

    result = copy.deepcopy(base)
    touched: set[tuple[str, str]] = set()
    for change in changes:
        require(isinstance(change, dict), "INVALID_OPERATION", "操作格式无效")
        kind = change.get("kind")
        key = change.get("id", change.get("key"))
        require(kind in ("nodes", "edges") and valid_id(key), "INVALID_OPERATION", "操作目标无效")
        target = (kind, str(key))
        require(target not in touched, "INVALID_OPERATION", "重复操作目标")
        touched.add(target)
        require("before" in change and "after" in change, "INVALID_OPERATION", "缺少操作版本")
        before = change.get("before")
        after = change.get("after")
        current = result[kind].get(str(key))
        require(_same(current, before), "INVALID_OPERATION", "缺少操作版本", 409)

        if after is None:
            result[kind].pop(str(key), None)
        else:
            # If a caller marks a merge-style change, preserve unspecified fields.
            value = _merge_fields(current, after) if change.get("merge") and current is not None else copy.deepcopy(after)
            result[kind][str(key)] = value

    return validate_graph(result)


def asset_ids(value: Any):
    """Yield all ``aic-asset:<sha256>`` references recursively."""
    if isinstance(value, str):
        if ASSET_PATTERN.fullmatch(value):
            yield value[len("aic-asset:") :]
        return
    if isinstance(value, dict):
        for child in value.values():
            yield from asset_ids(child)
    elif isinstance(value, (list, tuple, set)):
        for child in value:
            yield from asset_ids(child)
