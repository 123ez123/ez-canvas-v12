from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import person_replacement_migration_v12 as migration


def test_migrates_only_hash_verified_legacy_models(tmp_path, monkeypatch):
    source = tmp_path / "legacy" / "assets" / migration.PACK_ID / "v2" / "models"
    source.mkdir(parents=True)
    files = {"detector.onnx": b"detector", "reid.onnx": b"reid"}
    for name, content in files.items():
        (source / name).write_bytes(content)
    specs = tuple((name, hashlib.sha256(content).hexdigest()) for name, content in files.items())
    monkeypatch.setattr(migration, "MODEL_SPECS", specs)
    monkeypatch.setenv("SHUO_V12_LEGACY_DATA_DIR", str(tmp_path / "legacy"))
    result = migration.migrate_legacy_pack(tmp_path / "web-assets")
    assert result == {"success": True, "installed": True, "migrated": True, "source": "legacy-desktop"}
    destination = tmp_path / "web-assets" / migration.PACK_ID
    assert json.loads((destination / "manifest.json").read_text("utf-8"))["version"] == "2"
    assert (destination / "models" / "detector.onnx").read_bytes() == b"detector"


def test_rejects_a_legacy_pack_when_any_model_hash_is_wrong(tmp_path, monkeypatch):
    source = tmp_path / "legacy" / "assets" / migration.PACK_ID / "v2" / "models"
    source.mkdir(parents=True)
    (source / "model.onnx").write_bytes(b"wrong")
    monkeypatch.setattr(migration, "MODEL_SPECS", (("model.onnx", "0" * 64),))
    monkeypatch.setenv("SHUO_V12_LEGACY_DATA_DIR", str(tmp_path / "legacy"))
    result = migration.migrate_legacy_pack(tmp_path / "web-assets")
    assert result["success"] is False and result["recoveryCode"] == "MODEL_PACK_NOT_FOUND"
