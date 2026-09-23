import { getAutoMediaSizeByShortSide } from "../../services/fileService.js";
function normalizeUploadMediaDimensions(_0x116f0b, _0x482c65) {
  const _0x32dbf1 = Math.round(Number(_0x116f0b) || 0);
  const _0x4f1777 = Math.round(Number(_0x482c65) || 0);
  if (_0x32dbf1 <= 0 || _0x4f1777 <= 0) {
    return null;
  }
  return {
    width: _0x32dbf1,
    height: _0x4f1777
  };
}
export function buildSourceVideoUploadSizePatch(..._0x836e82) {
  for (const _0xfb5c45 of _0x836e82) {
    const uploadMediaDimensions = normalizeUploadMediaDimensions(_0xfb5c45?.width, _0xfb5c45?.height);
    if (!uploadMediaDimensions) {
      continue;
    }
    const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(uploadMediaDimensions.width, uploadMediaDimensions.height);
    return {
      width: autoMediaSizeByShortSide.width,
      height: autoMediaSizeByShortSide.height,
      videoWidth: uploadMediaDimensions.width,
      videoHeight: uploadMediaDimensions.height,
      needsAutoResize: false
    };
  }
  return {
    needsAutoResize: true
  };
}
export function readVideoFileNaturalSize(_0x1abe5d) {
  const document = globalThis.document;
  if (!_0x1abe5d || typeof document?.createElement !== "function") {
    return Promise.resolve(null);
  }
  const URL = globalThis.window?.URL || globalThis.URL;
  if (typeof URL?.createObjectURL !== "function") {
    return Promise.resolve(null);
  }
  let _0xe11020 = "";
  try {
    _0xe11020 = URL.createObjectURL(_0x1abe5d);
  } catch {
    return Promise.resolve(null);
  }
  return new Promise(_0x4536db => {
    const element = document.createElement("video");
    let _0x26cbbb = false;
    let _0x262431 = null;
    const _0x1bce3a = _0x4627db => {
      if (_0x26cbbb) {
        return;
      }
      _0x26cbbb = true;
      if (_0x262431) {
        clearTimeout(_0x262431);
      }
      _0x4ce709();
      _0x4536db(_0x4627db);
    };
    const _0x4ce709 = () => {
      element.removeAttribute?.("src");
      try {
        element.load?.();
      } catch {}
      try {
        URL.revokeObjectURL(_0xe11020);
      } catch {}
    };
    element.preload = "metadata";
    element.muted = true;
    element.onloadedmetadata = () => {
      const uploadMediaDimensions = normalizeUploadMediaDimensions(element.videoWidth, element.videoHeight);
      const _0x59c137 = Number(element.duration || 0);
      const _0x107691 = Number.isFinite(_0x59c137) && _0x59c137 > 0 ? {
        duration: _0x59c137
      } : {};
      _0x1bce3a(uploadMediaDimensions ? {
        ...uploadMediaDimensions,
        ..._0x107691
      } : _0x107691.duration ? _0x107691 : null);
    };
    element.onerror = () => _0x1bce3a(null);
    _0x262431 = setTimeout(() => _0x1bce3a(null), 3000);
    element.src = _0xe11020;
  });
}
export function createVideoCapturePreviewUrl(_0x5ccfba) {
  if (!_0x5ccfba || !String(_0x5ccfba.type || "").startsWith("video/")) {
    return "";
  }
  const URL = globalThis.window?.URL || globalThis.URL;
  if (typeof URL?.createObjectURL !== "function") {
    return "";
  }
  try {
    return URL.createObjectURL(_0x5ccfba);
  } catch {
    return "";
  }
}
export function waitForNextPaint() {
  const requestAnimationFrame = globalThis.window?.requestAnimationFrame || globalThis.requestAnimationFrame;
  if (typeof requestAnimationFrame === "function") {
    return new Promise(_0x3744a6 => {
      let _0xc91458 = false;
      let _0x773bab = null;
      const _0x110a8b = () => {
        if (_0xc91458) {
          return;
        }
        _0xc91458 = true;
        if (_0x773bab) {
          clearTimeout(_0x773bab);
        }
        _0x3744a6();
      };
      _0x773bab = setTimeout(_0x110a8b, 50);
      requestAnimationFrame(_0x110a8b);
    });
  }
  return new Promise(_0x48ad95 => setTimeout(_0x48ad95, 0));
}
