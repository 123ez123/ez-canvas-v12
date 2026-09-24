from __future__ import annotations

import os
import sys
import tempfile
from pathlib import Path

import numpy as np
import pytest

HERE = Path(__file__).resolve().parents[1]
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import app


@pytest.mark.skipif(os.name != "nt", reason="The Unicode OpenCV path issue is specific to Windows")
def test_orientation_model_staged_from_unicode_workspace_runs_in_opencv(monkeypatch: pytest.MonkeyPatch) -> None:
    import cv2

    source = ROOT / "source" / "assets" / "person-replacement-orientation" / "pp_lcnet_x1_0_pedestrian_attribute.aicmodel"
    assert source.is_file()
    # The workspace path includes Chinese characters.  Put the runtime copy in
    # an ASCII directory, which is the condition the compatibility server needs.
    with tempfile.TemporaryDirectory(prefix="ez-orientation-", dir=ROOT.anchor) as folder:
        cache = Path(folder) / "cache"
        monkeypatch.setenv("SHUO_V12_MODEL_CACHE_DIR", str(cache))
        staged = Path(app._stage_orientation_model(source, Path(folder) / "state"))
        assert staged.is_file()
        assert staged.suffix == ".onnx"
        assert staged.read_bytes() == source.read_bytes()

        network = cv2.dnn.readNetFromONNX(str(staged))
        network.setInput(np.zeros((1, 3, 256, 192), dtype=np.float32))
        output = network.forward()
        assert output.shape == (1, 26)
        assert np.isfinite(output).all()
