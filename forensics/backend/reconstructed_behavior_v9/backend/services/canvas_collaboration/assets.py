"""V7 high-confidence reconstruction of collaboration asset storage/transfer.

Recovered from native SQL/string constants, function signatures and the frontend
``createCollaborationMedia`` protocol.  This is intended as a readable forensic
equivalent; authorization remains the caller's responsibility, as in the native docstring.
"""
from __future__ import annotations

import base64
import binascii
import hashlib
import mimetypes
import os
import re
from typing import Any

CHUNK_BYTES = 262_144
MAX_ASSET_BYTES = 2_147_483_648
MAX_ROOM_BYTES = 5_368_709_120
MIMES = {
    "image/png": "png", "image/jpeg": "jpg", "image/webp": "webp", "image/gif": "gif", "image/avif": "avif",
    "video/mp4": "mp4", "video/webm": "webm", "video/quicktime": "mov",
    "audio/mpeg": "mp3", "audio/wav": "wav", "audio/x-wav": "wav", "audio/vnd.wave": "wav", "audio/x-pn-wav": "wav",
    "audio/ogg": "ogg", "audio/mp4": "m4a", "audio/x-m4a": "m4a", "audio/webm": "webm", "audio/aac": "aac",
    "audio/vnd.dlna.adts": "aac", "audio/flac": "flac", "audio/x-flac": "flac",
    "image/bmp": "bmp", "image/x-ms-bmp": "bmp", "image/svg+xml": "svg",
    "video/x-msvideo": "avi", "video/avi": "avi", "video/x-matroska": "mkv", "video/x-m4v": "m4v",
}
EXTENSIONS = {
    ".jpeg": "image/jpeg", ".bmp": "image/bmp", ".avi": "video/x-msvideo", ".m4v": "video/mp4",
    ".wav": "audio/wav", ".m4a": "audio/mp4", ".aac": "audio/aac", ".flac": "audio/flac", ".webm": "video/webm",
}
LOCAL_MIMES = {"." + ext: mime for mime, ext in MIMES.items()}
LOCAL_MIMES.update(EXTENSIONS)
HASH_RE = re.compile(r"^[a-f0-9]{64}$")


class AssetError(ValueError):
    def __init__(self, code: str, message: str, status: int = 400):
        super().__init__(message)
        self.code = code
        self.status = status


def require(condition: Any, code: str, message: str, status: int = 400) -> None:
    if not condition:
        raise AssetError(code, message, status)


def _row(record: Any) -> dict[str, Any] | None:
    if record is None:
        return None
    if isinstance(record, dict):
        return dict(record)
    try:
        return dict(record)
    except Exception:
        return None


def source_mime(path: str) -> str | None:
    ext = os.path.splitext(str(path or ""))[1].lower()
    return LOCAL_MIMES.get(ext) or mimetypes.guess_type(path)[0]


def validate_media(size: int, mime: str) -> None:
    require(isinstance(size, int) and size > 0, "ASSET_EMPTY", "素材文件为空或大小无效，请等待文件写入完成后重试")
    require(size <= MAX_ASSET_BYTES, "ASSET_LIMIT", "协作素材单文件不能超过 2 GiB")
    require(mime in MIMES, "ASSET_TYPE", "无法识别协作素材类型，请使用支持的图片、视频或音频")


def file_hash(path: str) -> str:
    hasher = hashlib.sha256()
    with open(path, "rb") as source:
        for block in iter(lambda: source.read(CHUNK_BYTES), b""):
            hasher.update(block)
    return hasher.hexdigest()


def describe_source(path: str) -> dict[str, Any]:
    stat = os.stat(path)
    mime = source_mime(path)
    validate_media(int(stat.st_size), mime)
    return {
        "path": os.path.abspath(path),
        "size": int(stat.st_size),
        "mtime": int(getattr(stat, "st_mtime_ns", int(stat.st_mtime * 1_000_000_000))),
        "mime": mime,
        "hash": file_hash(path),
    }


def asset_source(db, directory: str, room: str, key: str) -> dict[str, Any]:
    """Resolve a host-owned source and verify it has not changed since registration."""
    require(bool(room) and bool(HASH_RE.fullmatch(str(key or ""))), "INVALID_ASSET", "素材身份无效")
    record = _row(db.execute("SELECT * FROM asset_sources WHERE room=? AND hash=?", (room, key)).fetchone())
    require(record is not None, "ASSET_MISSING", "房主原文件已移动或删除", 404)
    path = str(record.get("path") or "")
    require(path and os.path.isfile(path), "ASSET_MISSING", "房主原文件已移动或删除", 404)
    stat = os.stat(path)
    size = int(record.get("size") or 0)
    mtime = int(record.get("mtime") or 0)
    current_mtime = int(getattr(stat, "st_mtime_ns", int(stat.st_mtime * 1_000_000_000)))
    require(int(stat.st_size) == size and current_mtime == mtime, "ASSET_CHANGED", "房主原文件已修改，请重新共享", 409)
    out = dict(record)
    out.update({"path": path, "size": size, "mtime": mtime, "hash": key, "mime": source_mime(path)})
    return out


def _room_occupied(db, room: str, exclude_hash: str = "") -> int:
    if exclude_hash:
        row = db.execute("SELECT COALESCE(SUM(size),0) FROM assets WHERE room=? AND hash!=?", (room, exclude_hash)).fetchone()
    else:
        row = db.execute("SELECT COALESCE(SUM(size),0) FROM assets WHERE room=?", (room,)).fetchone()
    if row is None:
        return 0
    try:
        return int(row[0] or 0)
    except Exception:
        values = list(dict(row).values())
        return int(values[0] or 0) if values else 0


def register_source(db, room: str, path: str, prepared: dict[str, Any] | None = None) -> dict[str, Any]:
    """Register a trusted local source for a room.

    Native SQL shows a fast lookup by ``room,path,size,mtime`` and then INSERT OR
    REPLACE into both ``assets`` and ``asset_sources``.
    """
    require(bool(room), "INVALID_ASSET", "素材身份无效")
    path = os.path.abspath(str(path or ""))
    require(os.path.isfile(path), "ASSET_MISSING", "本机素材不存在", 404)
    stat = os.stat(path)
    size = int(stat.st_size)
    mtime = int(getattr(stat, "st_mtime_ns", int(stat.st_mtime * 1_000_000_000)))
    mime = source_mime(path)
    validate_media(size, mime)

    previous = db.execute(
        "SELECT hash FROM asset_sources WHERE room=? AND path=? AND size=? AND mtime=?",
        (room, path, size, mtime),
    ).fetchone()
    key = ""
    if previous:
        try:
            key = str(previous[0] or "")
        except Exception:
            key = str(dict(previous).get("hash") or "")
    if not HASH_RE.fullmatch(key):
        if prepared and prepared.get("hash") and int(prepared.get("size") or 0) == size:
            candidate = str(prepared.get("hash") or "").lower()
            key = candidate if HASH_RE.fullmatch(candidate) else file_hash(path)
        else:
            key = file_hash(path)
        # Guard against files still being written between stat and hashing.
        after = os.stat(path)
        after_mtime = int(getattr(after, "st_mtime_ns", int(after.st_mtime * 1_000_000_000)))
        require(int(after.st_size) == size and after_mtime == mtime, "ASSET_CHANGED", "文件正在写入，请稍后共享", 409)

    occupied = _room_occupied(db, room, key)
    require(occupied + size <= MAX_ROOM_BYTES, "ROOM_STORAGE_FULL", "协作素材容量已达到 5 GiB", 409)

    # Recovered native statements use positional INSERT OR REPLACE with these arities.
    db.execute("INSERT OR REPLACE INTO assets VALUES(?,?,?,?)", (room, key, size, mime))
    db.execute("INSERT OR REPLACE INTO asset_sources VALUES(?,?,?,?,?)", (room, key, path, size, mtime))
    return {"hash": key, "size": size, "mime": mime, "path": path}


def _asset_target(directory: str, room: str, key: str, mime: str) -> str:
    ext = MIMES[mime]
    room_dir = os.path.join(directory, room)
    os.makedirs(room_dir, exist_ok=True)
    return os.path.join(room_dir, f"{key}.{ext}")


def _asset_record(db, room: str, key: str) -> dict[str, Any] | None:
    return _row(db.execute("SELECT * FROM assets WHERE room=? AND hash=?", (room, key)).fetchone())


def transfer_asset(db, directory: str, data: dict[str, Any]) -> dict[str, Any]:
    """Bounded, resumable room media transfers. Never fetch a client supplied URL.

    Supported native actions: ``assetGet``, ``assetStatus`` and ``assetPut``.
    """
    require(isinstance(data, dict), "INVALID_ASSET", "素材身份无效")
    room = str(data.get("roomId") or data.get("room") or "").strip()
    key = str(data.get("hash") or data.get("key") or "").strip().lower()
    action = str(data.get("action") or "").strip()
    require(room and HASH_RE.fullmatch(key), "INVALID_ASSET", "素材身份无效")

    record = _asset_record(db, room, key)

    if action == "assetGet":
        require(record is not None, "ASSET_MISSING", "共享素材不存在", 404)
        mime = str(record.get("mime") or "")
        size = int(record.get("size") or 0)
        target = _asset_target(directory, room, key, mime)
        if not os.path.isfile(target):
            # Room owner can serve the original trusted file if a copied target is absent.
            source_record = db.execute("SELECT * FROM asset_sources WHERE room=? AND hash=?", (room, key)).fetchone()
            source_record = _row(source_record)
            target = str((source_record or {}).get("path") or target)
        require(os.path.isfile(target), "ASSET_MISSING", "共享素材不存在", 404)
        offset = data.get("offset", 0)
        length = data.get("length", CHUNK_BYTES)
        require(isinstance(offset, int) and 0 <= offset <= size, "INVALID_OFFSET", "素材偏移无效")
        require(isinstance(length, int) and 0 < length <= CHUNK_BYTES, "INVALID_CHUNK", "素材读取范围无效")
        with open(target, "rb") as source:
            source.seek(offset)
            chunk = source.read(min(length, max(0, size - offset)))
        output = offset + len(chunk)
        return {
            "hash": key, "size": size, "mime": mime, "offset": output,
            "complete": output >= size,
            "data": base64.b64encode(chunk).decode("ascii"), "binary": True,
        }

    if action == "assetStatus":
        if record is None:
            # An in-progress upload can exist before the final assets row is created.
            partials = []
            room_dir = os.path.join(directory, room)
            if os.path.isdir(room_dir):
                partials = [e.path for e in os.scandir(room_dir) if e.is_file() and e.name.startswith(key + ".") and e.name.endswith(".part")]
            current = os.path.getsize(partials[0]) if partials else 0
            return {"hash": key, "offset": current, "complete": False}
        mime = str(record.get("mime") or "")
        size = int(record.get("size") or 0)
        target = _asset_target(directory, room, key, mime)
        complete = os.path.isfile(target) and os.path.getsize(target) == size
        partial = target + ".part"
        current = size if complete else (os.path.getsize(partial) if os.path.isfile(partial) else 0)
        return {"hash": key, "size": size, "mime": mime, "offset": current, "complete": complete}

    require(action == "assetPut", "UNKNOWN_ACTION", "不支持的素材操作")
    size = data.get("size")
    mime = str(data.get("mime") or "").split(";", 1)[0].strip().lower()
    validate_media(size, mime)
    occupied = _room_occupied(db, room, key)
    require(occupied + int(size) <= MAX_ROOM_BYTES, "ROOM_STORAGE_FULL", "协作素材容量已达到 5 GiB", 409)
    target = _asset_target(directory, room, key, mime)
    partial = target + ".part"

    # Already complete: idempotent success.
    if os.path.isfile(target) and os.path.getsize(target) == size and file_hash(target) == key:
        db.execute("INSERT OR REPLACE INTO assets VALUES(?,?,?,?)", (room, key, size, mime))
        return {"hash": key, "size": size, "mime": mime, "offset": size, "complete": True}

    offset = data.get("offset", 0)
    require(isinstance(offset, int) and 0 <= offset <= size, "INVALID_OFFSET", "素材偏移无效")
    raw = data.get("data")
    require(isinstance(raw, str), "INVALID_CHUNK", "素材分片无效")
    try:
        chunk = base64.b64decode(raw, validate=True)
    except (binascii.Error, ValueError, TypeError) as exc:
        raise AssetError("INVALID_CHUNK", "素材分片无效") from exc
    require(0 < len(chunk) <= CHUNK_BYTES and offset + len(chunk) <= size, "INVALID_CHUNK", "素材读取范围无效")

    current = os.path.getsize(partial) if os.path.isfile(partial) else 0
    # If caller retries an already-written chunk, verify content instead of duplicating it.
    if offset < current:
        require(offset + len(chunk) <= current, "INVALID_OFFSET", "素材分片顺序不正确", 409)
        with open(partial, "rb") as source:
            source.seek(offset)
            existing = source.read(len(chunk))
        require(existing == chunk, "INVALID_CHUNK", "素材分片内容冲突", 409)
        output = current
    else:
        require(offset == current, "INVALID_OFFSET", "素材分片顺序不正确", 409)
        with open(partial, "ab") as output_file:
            output_file.write(chunk)
        output = offset + len(chunk)

    complete = output == size
    if complete:
        if file_hash(partial) != key:
            try:
                os.remove(partial)
            except OSError:
                pass
            raise AssetError("ASSET_HASH_MISMATCH", "素材校验失败，请重新上传", 409)
        os.replace(partial, target)
        db.execute("INSERT OR REPLACE INTO assets VALUES(?,?,?,?)", (room, key, size, mime))

    return {
        "hash": key, "size": int(size), "mime": mime, "offset": int(output),
        "complete": bool(complete), "needsFinalize": not complete,
    }
