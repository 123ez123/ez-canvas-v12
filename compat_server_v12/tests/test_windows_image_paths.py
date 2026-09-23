from __future__ import annotations

import io
import os
import sys
import tempfile
from pathlib import Path
from urllib.parse import quote

import pytest
from fastapi.testclient import TestClient
from PIL import Image

HERE = Path(__file__).resolve().parents[1]
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from app import make_app


pytestmark = pytest.mark.skipif(os.name != "nt", reason="Windows path aliases are required")


def _write_image(path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    Image.new("RGB", (1200, 800), (42, 91, 173)).save(path)


def _assert_served_image(client: TestClient, state: Path, local_path: str, max_side: int) -> None:
    path = state / local_path
    assert path.is_file(), local_path
    with Image.open(path) as image:
        image.load()
        assert image.format == "JPEG"
        assert max(image.size) <= max_side
    response = client.get("/" + quote(local_path, safe="/"))
    assert response.status_code == 200
    with Image.open(io.BytesIO(response.content)) as image:
        image.load()
        assert image.format == "JPEG"


def test_virtual_image_paths_with_windows_temp_alias(monkeypatch: pytest.MonkeyPatch) -> None:
    # Windows tempdir may use USERNA~1 while Path.resolve() expands it.
    with tempfile.TemporaryDirectory(prefix="SHUO 图片 空格 ") as folder:
        state = Path(folder)
        source = state / "output" / "原始 图片.png"
        _write_image(source)
        monkeypatch.setenv("SHUO_V12_STATE_DIR", str(state))
        with TestClient(make_app()) as client:
            for local_path in ("output/原始 图片.png", r"output\原始 图片.png", "/output/原始 图片.png", "OUTPUT/原始 图片.PNG"):
                response = client.post("/api/v2/images/derivatives/ensure", json={"localPath": local_path})
                assert response.status_code == 200, response.text
                body = response.json()
                assert body["originalLocalPath"].casefold() == "output/原始 图片.png".casefold()
                assert (body["originalWidth"], body["originalHeight"]) == (1200, 800)
                _assert_served_image(client, state, body["displayLocalPath"], 2048)
                _assert_served_image(client, state, body["thumbLocalPath"], 512)

            crop = client.post("/api/v2/grid_tiles/crop", json={"localPath": r"output\原始 图片.png", "cols": 3, "rows": 2})
            assert crop.status_code == 200, crop.text
            assert len(crop.json()["tiles"]) == 6
            for tile in crop.json()["tiles"]:
                _assert_served_image(client, state, tile["localPath"], 400)


def test_absolute_image_paths_with_drive_unicode_spaces_and_case(monkeypatch: pytest.MonkeyPatch) -> None:
    with tempfile.TemporaryDirectory(prefix="SHUO 图片 状态 ") as state_folder:
        state = Path(state_folder)
        monkeypatch.setenv("SHUO_V12_STATE_DIR", str(state))
        # Use this workspace's drive, D: on the target Windows machine.
        with tempfile.TemporaryDirectory(prefix="SHUO 图片 来源 ", dir=ROOT) as source_folder:
            source = Path(source_folder) / "子 目录" / "Sample Image.PNG"
            _write_image(source)
            with TestClient(make_app()) as client:
                for local_path in (str(source), str(source).replace("\\", "/"), str(source).swapcase()):
                    response = client.post("/api/v2/images/derivatives/ensure", json={"localPath": local_path})
                    assert response.status_code == 200, response.text
                    body = response.json()
                    assert Path(body["originalLocalPath"]).samefile(source)
                    _assert_served_image(client, state, body["displayLocalPath"], 2048)
                    _assert_served_image(client, state, body["thumbLocalPath"], 512)
