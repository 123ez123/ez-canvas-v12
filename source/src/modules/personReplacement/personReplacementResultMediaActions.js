import { runWorkspaceImageDownloadAction } from "../workspaceImageDownload.js";
import { runWorkspaceVideoDownloadAction } from "../workspaceVideoDownload.js";
function normalizeText(_0x65ada2) {
  return String(_0x65ada2 ?? "").trim();
}
function getSelectedShot(_0x156660 = {}) {
  return _0x156660.shots?.find(_0x3e0847 => _0x3e0847.id === _0x156660.workspace?.selectedShotId) || null;
}
function buildShotFilenameBase(_0x446351, _0x19482a, _0x3b4d63) {
  const _0x1c18e2 = Math.max(0, _0x446351.shots.findIndex(_0x3ec65d => _0x3ec65d.id === _0x19482a.id));
  return "镜头片段" + String(_0x1c18e2 + 1).padStart(2, "0") + "-" + _0x3b4d63;
}
function resolveOriginalVideoRef(_0x5c8c5c = {}) {
  const _0x4c52f8 = Array.isArray(_0x5c8c5c?.replacementVideo?.results) ? _0x5c8c5c.replacementVideo.results : [];
  const _0x2c294c = Math.max(0, Math.min(_0x4c52f8.length - 1, Math.trunc(Number(_0x5c8c5c?.replacementVideo?.activeIndex) || 0)));
  const _0x1bbc2f = _0x4c52f8[_0x2c294c] || {};
  return normalizeText(_0x1bbc2f.originalLocalPath || _0x1bbc2f.localPath || _0x1bbc2f.videoUrl || _0x1bbc2f.url || _0x5c8c5c.resultVideoRef);
}
export function createPersonReplacementResultMediaActions({
  getProject: _0x95cf9b,
  runIntent: _0x464675,
  downloadImageIntent: _0x599815,
  downloadVideoIntent: _0x3a0b8b
} = {}) {
  const _0x1f8364 = () => {
    const _0x113829 = _0x95cf9b();
    const selectedShot = getSelectedShot(_0x113829);
    const text = normalizeText(selectedShot?.replacementImageRef);
    if (selectedShot && text) {
      return {
        imageRef: text,
        filenameBase: buildShotFilenameBase(_0x113829, selectedShot, "替换图"),
        title: "下载替换图片"
      };
    } else {
      return null;
    }
  };
  const _0x389219 = () => {
    const _0x285fc8 = _0x95cf9b();
    const selectedShot = getSelectedShot(_0x285fc8);
    const originalVideoRef = resolveOriginalVideoRef(selectedShot);
    if (selectedShot && originalVideoRef) {
      return {
        videoRef: originalVideoRef,
        filenameBase: buildShotFilenameBase(_0x285fc8, selectedShot, "替换视频"),
        title: "下载替换视频"
      };
    } else {
      return null;
    }
  };
  const _0x24ebb6 = (_0x12d175, _0x5d1f7f, _0x584e46, _0xfce1b) => {
    if (!_0xfce1b) {
      return false;
    }
    _0x12d175(_0x584e46, () => Promise.resolve(_0x464675(_0x5d1f7f, _0xfce1b, {}, {
      applyCallbackResult: false
    })));
    return true;
  };
  return {
    getSelectedReplacementImageDownloadRequest: _0x1f8364,
    getSelectedReplacementVideoDownloadRequest: _0x389219,
    requestImageDownload: (_0x8415e6, _0x554833) => _0x24ebb6(runWorkspaceImageDownloadAction, _0x599815, _0x8415e6, _0x554833),
    requestVideoDownload: (_0x12db71, _0x9cc5c8) => _0x24ebb6(runWorkspaceVideoDownloadAction, _0x3a0b8b, _0x12db71, _0x9cc5c8)
  };
}
