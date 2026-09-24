"""Reuse a locally installed, verified person-replacement model pack in Web mode."""
from __future__ import annotations

import hashlib
import json
import os
import shutil
from pathlib import Path

PACK_ID = "person-replacement-model-pack"
PACK_VERSION = "2"
MODEL_SPECS = (
    ("object_detection_yolox_2022nov.onnx", "c5c2d13e59ae883e6af3b45daea64af4833a4951c92d116ec270d9ddbe998063"),
    ("osnet_x0_25_msmt17.onnx", "e78604f4ccda49b8f41cd0f8f7303800ce75d2361895ebb0729513c1bf53d277"),
)


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def legacy_pack_candidates() -> list[Path]:
    roots: list[Path] = []
    configured = str(os.environ.get("SHUO_V12_LEGACY_DATA_DIR") or "").strip()
    if configured:
        roots.append(Path(configured).expanduser())
    local_app_data = str(os.environ.get("LOCALAPPDATA") or "").strip()
    if local_app_data:
        local = Path(local_app_data)
        roots.extend((local / "AI-CanvasPro" / "files" / "data", local / "SHUO Canvas" / "files" / "data"))
    candidates: list[Path] = []
    for root in roots:
        candidates.extend((root / "assets" / PACK_ID / "v2", root / "assets" / PACK_ID))
    return candidates


def _valid_source(pack_dir: Path) -> bool:
    return all((pack_dir / "models" / filename).is_file() and sha256(pack_dir / "models" / filename) == expected for filename, expected in MODEL_SPECS)


def _manifest() -> dict:
    return {"packId": PACK_ID, "version": PACK_VERSION, "models": [{"filename": name, "sha256": digest} for name, digest in MODEL_SPECS]}


def migrate_legacy_pack(assets_dir: Path) -> dict:
    destination = assets_dir / PACK_ID
    if _valid_source(destination):
        manifest = destination / "manifest.json"
        manifest.write_text(json.dumps(_manifest(), ensure_ascii=False, indent=2), encoding="utf-8")
        return {"success": True, "installed": True, "migrated": False, "source": "existing"}
    source = next((candidate for candidate in legacy_pack_candidates() if _valid_source(candidate)), None)
    if source is None:
        return {"success": False, "installed": False, "error": "未找到已验证的人物识别模型包。请先安装桌面端模型，或设置 SHUO_V12_LEGACY_DATA_DIR 指向桌面端 data 目录。", "recoveryCode": "MODEL_PACK_NOT_FOUND"}
    target_models = destination / "models"
    target_models.mkdir(parents=True, exist_ok=True)
    for filename, expected in MODEL_SPECS:
        source_file = source / "models" / filename
        target_file = target_models / filename
        temporary = target_file.with_name(target_file.name + ".copying")
        shutil.copy2(source_file, temporary)
        if sha256(temporary) != expected:
            temporary.unlink(missing_ok=True)
            return {"success": False, "installed": False, "error": "人物识别模型校验失败", "recoveryCode": "MODEL_PACK_INVALID"}
        os.replace(temporary, target_file)
    (destination / "manifest.json").write_text(json.dumps(_manifest(), ensure_ascii=False, indent=2), encoding="utf-8")
    return {"success": True, "installed": True, "migrated": True, "source": "legacy-desktop"}
