function normalizeResults(_0x113fc9) {
  return (Array.isArray(_0x113fc9) ? _0x113fc9 : []).filter(_0x1ee410 => _0x1ee410?.blob instanceof Blob || _0x1ee410?.blob?.type).filter(response_3ab4f8 => /^(image|video)\//.test(String(response_3ab4f8.blob.type || "")));
}
export function installStoryboard3DExportCanvasBridge({
  windowObject = globalThis.window,
  createMediaNodeFromBlob: _0x2c3a40,
  showToast: _0x5ea256
} = {}) {
  if (!windowObject?.addEventListener || typeof _0x2c3a40 !== "function") {
    return () => {};
  }
  const _0x5357c3 = async _0x444c8a => {
    const detail = _0x444c8a?.detail || {};
    if (detail.options?.returnToCanvas === false) {
      return;
    }
    const results = normalizeResults(detail.results);
    if (results.length === 0) {
      return;
    }
    let _0x477e66 = 0;
    for (const [_0x20fdf6, response_12c984] of results.entries()) {
      const _0x5da9e7 = await _0x2c3a40(response_12c984.blob, response_12c984.blob.type || "image/png", {
        name: results.length > 1 ? (detail.projectName || "3D 分镜") + " " + (_0x20fdf6 + 1) : detail.projectName || "3D 分镜",
        placement: "viewport-center-sequence",
        sequenceKey: "storyboard-3d-export:" + (detail.projectId || "project")
      });
      if (_0x5da9e7) {
        _0x477e66 += 1;
      }
    }
    const _0x3999cb = results.some(response_575784 => response_575784.blob.type.startsWith("video/"));
    if (_0x477e66 > 0) {
      _0x5ea256?.(_0x3999cb ? "已将 " + _0x477e66 + " 个 3D 预演结果添加到画布" : "已将 " + _0x477e66 + " 张 3D 分镜添加到画布", "success");
    }
  };
  windowObject.addEventListener("storyboard-3d:export-complete", _0x5357c3);
  return () => windowObject.removeEventListener("storyboard-3d:export-complete", _0x5357c3);
}
