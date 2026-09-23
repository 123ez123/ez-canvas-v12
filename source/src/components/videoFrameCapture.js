import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../utils/localMediaPath.js";
import { resolveNormalizedMediaCrop } from "../core/math.js";
export const DEFAULT_VIDEO_FRAME_CAPTURE_FPS = 24;
export function getVideoFrameSource(_0x415220) {
  return String(_0x415220?.currentSrc || _0x415220?.src || _0x415220?.getAttribute?.("src") || "").trim();
}
export function isVideoFrameReady(_0xb8dbcf) {
  return !!getVideoFrameSource(_0xb8dbcf) && _0xb8dbcf?.seeking !== true && Number(_0xb8dbcf?.readyState || 0) >= 2 && Number(_0xb8dbcf?.videoWidth || 0) > 0 && Number(_0xb8dbcf?.videoHeight || 0) > 0;
}
function drawVideoFrameToCanvas(_0x384b95, _0x477b62) {
  if (!isVideoFrameReady(_0x384b95)) {
    throw new Error("video frame is not ready");
  }
  const _0x51ca4d = Math.max(1, Math.trunc(Number(_0x384b95.videoWidth) || 0));
  const _0x3c70a9 = Math.max(1, Math.trunc(Number(_0x384b95.videoHeight) || 0));
  const element = document.createElement("canvas");
  const normalizedMediaCrop = resolveNormalizedMediaCrop(_0x477b62, _0x51ca4d, _0x3c70a9);
  element.width = normalizedMediaCrop.width;
  element.height = normalizedMediaCrop.height;
  const context = element.getContext("2d");
  if (!context) {
    throw new Error("canvas context is unavailable");
  }
  if (_0x477b62) {
    context.drawImage(_0x384b95, normalizedMediaCrop.x, normalizedMediaCrop.y, normalizedMediaCrop.width, normalizedMediaCrop.height, 0, 0, normalizedMediaCrop.width, normalizedMediaCrop.height);
  } else {
    context.drawImage(_0x384b95, 0, 0, _0x51ca4d, _0x3c70a9);
  }
  return {
    canvas: element,
    width: normalizedMediaCrop.width,
    height: normalizedMediaCrop.height
  };
}
function dataUrlToBlob(_0x35acde) {
  const _0x359ac6 = String(_0x35acde || "");
  const _0x5b752b = _0x359ac6.match(/^data:([^;,]+)?(;base64)?,(.*)$/);
  if (!_0x5b752b) {
    throw new Error("invalid data url");
  }
  const _0x1ea9ac = _0x5b752b[1] || "application/octet-stream";
  const _0x494f67 = _0x5b752b[3] || "";
  const _0x1c38ba = _0x5b752b[2] ? atob(_0x494f67) : decodeURIComponent(_0x494f67);
  const uint8Array = new Uint8Array(_0x1c38ba.length);
  for (let _0x55b8ad = 0; _0x55b8ad < _0x1c38ba.length; _0x55b8ad += 1) {
    uint8Array[_0x55b8ad] = _0x1c38ba.charCodeAt(_0x55b8ad);
  }
  return new Blob([uint8Array], {
    type: _0x1ea9ac
  });
}
function extFromImageType(_0x1adc5b) {
  const _0x1f8bf7 = String(_0x1adc5b || "").toLowerCase();
  if (_0x1f8bf7.includes("jpeg") || _0x1f8bf7.includes("jpg")) {
    return "jpg";
  }
  if (_0x1f8bf7.includes("webp")) {
    return "webp";
  }
  return "png";
}
function normalizeFrameIndex(_0x7524b2) {
  const _0x4b2820 = Number(_0x7524b2);
  if (!Number.isFinite(_0x4b2820) || _0x4b2820 <= 0) {
    return 1;
  }
  return Math.max(1, Math.round(_0x4b2820));
}
export function resolveVideoFrameCaptureIndex(_0x1be913, {
  currentTimeSec = 0,
  fallbackDurationSec = 0,
  fallbackFrameRate = 0
} = {}) {
  const _0x2c961b = Number(_0x1be913?.videoFps);
  const _0x554a3b = Number(_0x1be913?.videoFrameCount);
  const _0x3259d1 = Number(_0x1be913?.videoDuration);
  const _0x4215a5 = Number.isFinite(_0x3259d1) && _0x3259d1 > 0 ? _0x3259d1 : Number(fallbackDurationSec);
  const _0x1aa312 = Number(fallbackFrameRate);
  const _0x3425a7 = Number.isFinite(_0x2c961b) && _0x2c961b > 0 ? _0x2c961b : Number.isFinite(_0x554a3b) && _0x554a3b > 0 && Number.isFinite(_0x4215a5) && _0x4215a5 > 0 ? _0x554a3b / _0x4215a5 : Number.isFinite(_0x1aa312) && _0x1aa312 > 0 ? _0x1aa312 : 0;
  if (Number.isFinite(_0x3425a7) && _0x3425a7 > 0) {
    let _0x5c456c = Math.floor(Math.max(0, Number(currentTimeSec) || 0) * _0x3425a7) + 1;
    if (Number.isFinite(_0x554a3b) && _0x554a3b > 0) {
      _0x5c456c = Math.max(1, Math.min(Math.round(_0x554a3b), _0x5c456c));
    } else {
      _0x5c456c = Math.max(1, _0x5c456c);
    }
    return {
      frameIndex: _0x5c456c,
      nextSnapSeq: null,
      usedSequence: false
    };
  }
  const _0x233361 = Math.max(1, Math.floor(Number(_0x1be913?.snapSeq) || 0) + 1);
  return {
    frameIndex: _0x233361,
    nextSnapSeq: _0x233361,
    usedSequence: true
  };
}
export function buildVideoFrameCaptureNodeName(_0x589f7e, {
  frameIndex: _0x5998ea,
  fallbackName = "",
  formatSourceFrameName: _0x2de09a
} = {}) {
  const frameIndex = normalizeFrameIndex(_0x5998ea);
  const _0x5efe79 = String(fallbackName || "").trim();
  const _0x4bd32d = String(_0x589f7e?.name || "").trim();
  if (!_0x4bd32d) {
    return _0x5efe79;
  }
  if (typeof _0x2de09a === "function") {
    const _0x1d9ddd = String(_0x2de09a({
      sourceName: _0x4bd32d,
      frameIndex: frameIndex
    }) || "").trim();
    if (_0x1d9ddd) {
      return _0x1d9ddd;
    }
  }
  return _0x5efe79 || _0x4bd32d + "." + frameIndex;
}
export function waitForVideoFrame(element_1afa29, {
  timeoutMs = 2500
} = {}) {
  if (isVideoFrameReady(element_1afa29)) {
    return Promise.resolve(true);
  }
  if (!getVideoFrameSource(element_1afa29)) {
    return Promise.resolve(false);
  }
  return new Promise(_0x5acf04 => {
    let _0x2c0c3a = false;
    const _0x4b5b7f = ["loadeddata", "canplay", "canplaythrough", "seeked", "timeupdate"];
    const _0x19f1b3 = _0x1362ea => {
      if (_0x2c0c3a) {
        return;
      }
      _0x2c0c3a = true;
      clearTimeout(_0x4f5637);
      for (const _0x124a82 of _0x4b5b7f) {
        element_1afa29.removeEventListener?.(_0x124a82, _0x379559);
      }
      element_1afa29.removeEventListener?.("error", _0x472086);
      element_1afa29.removeEventListener?.("abort", _0x472086);
      _0x5acf04(_0x1362ea === true);
    };
    const _0x379559 = () => {
      if (isVideoFrameReady(element_1afa29)) {
        _0x19f1b3(true);
      }
    };
    const _0x472086 = () => _0x19f1b3(false);
    const _0x4f5637 = setTimeout(() => _0x19f1b3(isVideoFrameReady(element_1afa29)), timeoutMs);
    for (const _0x1af3f0 of _0x4b5b7f) {
      element_1afa29.addEventListener?.(_0x1af3f0, _0x379559);
    }
    element_1afa29.addEventListener?.("error", _0x472086);
    element_1afa29.addEventListener?.("abort", _0x472086);
    if (Number(element_1afa29.readyState || 0) < 1) {
      try {
        element_1afa29.load?.();
      } catch {}
    }
  });
}
export function captureVideoFrameDataUrl(_0x119b7e, {
  type = "image/png",
  quality: _0x47f310
} = {}) {
  const {
    canvas: canvas
  } = drawVideoFrameToCanvas(_0x119b7e);
  return canvas.toDataURL(type, _0x47f310);
}
export async function captureVideoFrameBlob(_0x249529, {
  type = "image/png",
  quality: _0xacf8c,
  crop: _0x5091a7
} = {}) {
  const {
    canvas: canvas
  } = drawVideoFrameToCanvas(_0x249529, _0x5091a7);
  if (typeof canvas.toBlob === "function") {
    const promise = await new Promise(_0x4b5477 => {
      canvas.toBlob(_0x4b5477, type, _0xacf8c);
    });
    if (!promise) {
      throw new Error("video frame blob export failed");
    }
    return promise;
  }
  return dataUrlToBlob(canvas.toDataURL(type, _0xacf8c));
}
export async function captureVideoFrameSnapshot(_0x233d2a, {
  type = "image/png",
  quality: _0x364733,
  fileNamePrefix = "video_frame",
  crop: _0x4fd887
} = {}) {
  const _0x1d197d = Math.max(1, Math.trunc(Number(_0x233d2a?.videoWidth) || 0));
  const _0x11c7e7 = Math.max(1, Math.trunc(Number(_0x233d2a?.videoHeight) || 0));
  const _0x12254b = extFromImageType(type);
  const _0x544206 = fileNamePrefix + "_" + Date.now() + "." + _0x12254b;
  const _0x39b307 = await captureVideoFrameBlob(_0x233d2a, {
    type: type,
    quality: _0x364733,
    crop: _0x4fd887
  });
  const normalizedMediaCrop = resolveNormalizedMediaCrop(_0x4fd887, _0x1d197d, _0x11c7e7);
  return {
    blob: _0x39b307,
    width: normalizedMediaCrop.width,
    height: normalizedMediaCrop.height,
    originalWidth: normalizedMediaCrop.width,
    originalHeight: normalizedMediaCrop.height,
    type: _0x39b307.type || type,
    ext: _0x12254b,
    fileName: _0x544206
  };
}
export async function captureAnnotatedVideoFrameSnapshot(_0x1c1944, node, {
  type = "image/png",
  quality: _0x405e55,
  fileNamePrefix = "video_annotation",
  strokeStyle = "CanvasText"
} = {}) {
  const {
    canvas: canvas,
    width: width,
    height: height
  } = drawVideoFrameToCanvas(_0x1c1944);
  const context = canvas.getContext("2d");
  if (!context) {
    throw new Error("canvas context is unavailable");
  }
  const _0x224b40 = Math.max(0, Number(node?.x) || 0);
  const _0x789b60 = Math.max(0, Number(node?.y) || 0);
  const _0x570a20 = Math.max(1, Number(node?.width) || 1);
  const _0x58067d = Math.max(1, Number(node?.height) || 1);
  context.save();
  context.strokeStyle = strokeStyle;
  context.lineWidth = Math.max(3, Math.round(Math.min(width, height) / 180));
  context.setLineDash([Math.max(6, context.lineWidth * 2.5), Math.max(4, context.lineWidth * 1.5)]);
  context.strokeRect(_0x224b40, _0x789b60, _0x570a20, _0x58067d);
  context.restore();
  const promise = await new Promise(_0x5e3bd7 => canvas.toBlob(_0x5e3bd7, type, _0x405e55));
  if (!promise) {
    throw new Error("annotated video frame blob export failed");
  }
  const _0x399206 = extFromImageType(type);
  return {
    blob: promise,
    width: width,
    height: height,
    originalWidth: width,
    originalHeight: height,
    type: promise.type || type,
    ext: _0x399206,
    fileName: fileNamePrefix + "_" + Date.now() + "." + _0x399206
  };
}
export async function saveVideoFrameSnapshot(node, _0x221718) {
  if (typeof _0x221718 !== "function") {
    throw new Error("saveOutputBlob is required");
  }
  if (!node?.blob) {
    throw new Error("video frame snapshot is required");
  }
  const _0x25a701 = String(node.type || node.blob.type || "image/png");
  const _0x1f5d26 = String(node.ext || extFromImageType(_0x25a701));
  const _0x30278f = String(node.fileName || "video_frame_" + Date.now() + "." + _0x1f5d26);
  const _0x399b1f = Math.max(1, Math.trunc(Number(node.width || node.originalWidth) || 0));
  const _0x270ec5 = Math.max(1, Math.trunc(Number(node.height || node.originalHeight) || 0));
  const _0x4a90fa = typeof File === "function" ? new File([node.blob], _0x30278f, {
    type: _0x25a701
  }) : node.blob;
  const _0x1894d1 = await _0x221718(_0x4a90fa, {
    ext: _0x1f5d26
  });
  const resultLocalPath = pickResultLocalPath(_0x1894d1);
  const _0x594286 = String(_0x1894d1?.url || "").trim() || localPathToUrl(resultLocalPath);
  if (!_0x594286 || !resultLocalPath) {
    throw new Error("saved video frame did not return a local image path");
  }
  const localPath = normalizeLocalPath(_0x1894d1?.originalLocalPath || resultLocalPath);
  const localPath2 = normalizeLocalPath(_0x1894d1?.displayLocalPath);
  const localPath3 = normalizeLocalPath(_0x1894d1?.thumbLocalPath);
  return {
    src: _0x594286,
    localPath: resultLocalPath,
    originalLocalPath: localPath,
    displayLocalPath: localPath2,
    thumbLocalPath: localPath3,
    originalWidth: Number(_0x1894d1?.originalWidth || _0x399b1f) || _0x399b1f,
    originalHeight: Number(_0x1894d1?.originalHeight || _0x270ec5) || _0x270ec5,
    fileName: _0x1894d1?.filename || _0x30278f
  };
}
export function createVideoFrameCapturePreviewUrl(_0x31679e, {
  urlApi = globalThis.window?.URL || globalThis.URL
} = {}) {
  if (!_0x31679e || typeof urlApi?.createObjectURL !== "function") {
    return "";
  }
  try {
    return urlApi.createObjectURL(_0x31679e);
  } catch {
    return "";
  }
}
export function startVideoFrameSnapshotPersistence(response_456832, _0x3591e7, {
  onPreview: _0x2b205b
} = {}) {
  if (!response_456832?.blob) {
    throw new Error("video frame snapshot is required");
  }
  const videoFrameCapturePreviewUrl = createVideoFrameCapturePreviewUrl(response_456832.blob);
  if (typeof _0x2b205b === "function") {
    _0x2b205b({
      previewUrl: videoFrameCapturePreviewUrl,
      snapshot: response_456832
    });
  }
  const _0xd05b32 = Promise.resolve().then(() => saveVideoFrameSnapshot(response_456832, _0x3591e7));
  return {
    previewUrl: videoFrameCapturePreviewUrl,
    savePromise: _0xd05b32
  };
}
export async function saveVideoFrameCapture(_0x30d337, _0x187fb4, {
  type = "image/png",
  quality: _0x5c817d,
  fileNamePrefix = "video_frame"
} = {}) {
  const _0xe6f614 = await captureVideoFrameSnapshot(_0x30d337, {
    type: type,
    quality: _0x5c817d,
    fileNamePrefix: fileNamePrefix
  });
  return saveVideoFrameSnapshot(_0xe6f614, _0x187fb4);
}
