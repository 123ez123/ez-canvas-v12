import { captureVideoFrameSnapshot, waitForVideoFrame } from "../../components/videoFrameCapture.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../../utils/localMediaPath.js";
const STORY_CLIP_VIDEO_LOCALIZE_MAX_BYTES = 536870912;
const STORY_CLIP_FRAME_READY_TIMEOUT_MS = 10000;
const STORY_CLIP_FRAME_SEEK_TIMEOUT_MS = 8000;
function normalizeText(_0x284be7) {
  return String(_0x284be7 || "").trim();
}
function seekVideoToTime(element_4c92f5, _0x46c717, _0x3354f8 = STORY_CLIP_FRAME_SEEK_TIMEOUT_MS) {
  return new Promise(_0x9b7970 => {
    let _0x3dbee0 = false;
    let _0x250803 = null;
    const _0x121657 = _0x425fc5 => {
      if (_0x3dbee0) {
        return;
      }
      _0x3dbee0 = true;
      if (_0x250803) {
        clearTimeout(_0x250803);
      }
      element_4c92f5.removeEventListener?.("seeked", _0x2e8073);
      element_4c92f5.removeEventListener?.("error", _0x26b33e);
      element_4c92f5.removeEventListener?.("abort", _0x26b33e);
      _0x9b7970(_0x425fc5 === true);
    };
    const _0x2e8073 = () => _0x121657(true);
    const _0x26b33e = () => _0x121657(false);
    element_4c92f5.addEventListener?.("seeked", _0x2e8073, {
      once: true
    });
    element_4c92f5.addEventListener?.("error", _0x26b33e, {
      once: true
    });
    element_4c92f5.addEventListener?.("abort", _0x26b33e, {
      once: true
    });
    _0x250803 = setTimeout(() => _0x121657(!element_4c92f5.seeking && Math.abs(Number(element_4c92f5.currentTime) - Number(_0x46c717)) <= 0.05), _0x3354f8);
    try {
      element_4c92f5.currentTime = _0x46c717;
    } catch {
      _0x121657(false);
      return;
    }
    if (!element_4c92f5.seeking && Math.abs(Number(element_4c92f5.currentTime) - Number(_0x46c717)) <= 0.01) {
      queueMicrotask(() => _0x121657(true));
    }
  });
}
function resolveCaptureTime(_0x5490d6, _0x324f32) {
  const _0x1656c5 = Math.max(0, Number(_0x324f32) || 0);
  const _0x197b18 = Number(_0x5490d6?.duration);
  if (!Number.isFinite(_0x197b18) || _0x197b18 <= 0) {
    return _0x1656c5;
  }
  return Math.min(_0x1656c5, Math.max(0, _0x197b18 - 0.001));
}
function inferVideoExtension(_0x4f4334, _0x12f9d6 = {}) {
  const _0x38ac68 = normalizeText(_0x12f9d6.mimeType || _0x12f9d6.contentType).toLowerCase();
  if (_0x38ac68.includes("webm")) {
    return "webm";
  }
  if (_0x38ac68.includes("quicktime")) {
    return "mov";
  }
  if (_0x38ac68.includes("mp4")) {
    return "mp4";
  }
  try {
    const pathname = new URL(_0x4f4334, globalThis.location?.href || "http://localhost/").pathname;
    const _0x4f0d94 = normalizeText(pathname.match(/\.([a-z0-9]{2,5})$/i)?.[1]).toLowerCase();
    if (["mp4", "m4v", "mov", "webm"].includes(_0x4f0d94)) {
      return _0x4f0d94;
    }
  } catch {}
  return "mp4";
}
function resolveRemoteVideoUrl(_0x45644d = {}, _0x3cbdac = "") {
  return [_0x45644d.videoUrl, _0x45644d.url, _0x45644d.displayUrl, _0x3cbdac].map(normalizeText).find(_0x3bdedc => /^https?:\/\//i.test(_0x3bdedc)) || "";
}
function normalizeLocalizedVideoResult(_0x2847a3 = {}) {
  const resultLocalPath = pickResultLocalPath(_0x2847a3);
  const text = localPathToUrl(resultLocalPath) || normalizeText(_0x2847a3.url);
  if (!resultLocalPath || !text) {
    return null;
  }
  return {
    url: text,
    localPath: resultLocalPath,
    originalLocalPath: normalizeLocalPath(_0x2847a3.originalLocalPath || resultLocalPath),
    displayLocalPath: normalizeLocalPath(_0x2847a3.displayLocalPath)
  };
}
export function isStoryClipFrameCanvasSecurityError(_0x5ca085) {
  const _0x4ebb35 = normalizeText(_0x5ca085?.name).toLowerCase();
  const _0x1ae719 = normalizeText(_0x5ca085?.message).toLowerCase();
  return _0x4ebb35 === "securityerror" || _0x1ae719.includes("tainted canvas") || _0x1ae719.includes("tainted canvases") || _0x1ae719.includes("insecure");
}
export async function captureStoryClipFrameFromSource({
  sourceUrl: _0xafd283,
  currentTimeSec = 0,
  documentObject = globalThis.document,
  fileNamePrefix = "story_clip_frame",
  crop: _0x59528a
} = {}) {
  const text = normalizeText(_0xafd283);
  if (!text || !documentObject?.createElement) {
    throw new Error("片段视频本地源不可用");
  }
  const element = documentObject.createElement("video");
  element.muted = true;
  element.playsInline = true;
  element.preload = "auto";
  element.style.position = "fixed";
  element.style.left = "-10000px";
  element.style.top = "-10000px";
  element.style.width = "1px";
  element.style.height = "1px";
  element.style.opacity = "0";
  documentObject.body?.appendChild(element);
  try {
    element.src = text;
    element.load?.();
    const _0x492707 = await waitForVideoFrame(element, {
      timeoutMs: STORY_CLIP_FRAME_READY_TIMEOUT_MS
    });
    if (!_0x492707) {
      throw new Error("片段视频本地画面加载失败");
    }
    const captureTime = resolveCaptureTime(element, currentTimeSec);
    if (captureTime > 0.001 && Math.abs(Number(element.currentTime) - captureTime) > 0.01) {
      if (!(await seekVideoToTime(element, captureTime))) {
        throw new Error("片段视频定位当前时间失败");
      }
      if (!(await waitForVideoFrame(element, {
        timeoutMs: STORY_CLIP_FRAME_READY_TIMEOUT_MS
      }))) {
        throw new Error("片段视频当前画面加载失败");
      }
    }
    return captureVideoFrameSnapshot(element, {
      type: "image/png",
      fileNamePrefix: fileNamePrefix,
      crop: _0x59528a
    });
  } finally {
    try {
      element.pause?.();
      element.removeAttribute?.("src");
      element.load?.();
    } catch {}
    element.remove?.();
  }
}
export async function captureStoryClipFrameSnapshot({
  videoEl: _0x321188,
  sourceResult = {},
  sourceUrl = "",
  currentTimeSec = 0,
  saveOutputFromUrl: _0x2894a5,
  documentObject = globalThis.document,
  fileNamePrefix = "story_clip_frame"
} = {}) {
  if (!_0x321188) {
    throw new Error("当前片段视频不可用");
  }
  if (!(await waitForVideoFrame(_0x321188, {
    timeoutMs: STORY_CLIP_FRAME_READY_TIMEOUT_MS
  }))) {
    throw new Error("视频画面尚未加载完成，请稍后重试");
  }
  try {
    return {
      snapshot: await captureVideoFrameSnapshot(_0x321188, {
        type: "image/png",
        fileNamePrefix: fileNamePrefix
      }),
      localizedVideo: null
    };
  } catch (error_4a395a) {
    if (!isStoryClipFrameCanvasSecurityError(error_4a395a)) {
      throw error_4a395a;
    }
    const remoteVideoUrl = resolveRemoteVideoUrl(sourceResult, sourceUrl);
    if (!remoteVideoUrl || typeof _0x2894a5 !== "function") {
      throw error_4a395a;
    }
    const localizedVideoResult = normalizeLocalizedVideoResult(await _0x2894a5(remoteVideoUrl, {
      ext: inferVideoExtension(remoteVideoUrl, sourceResult),
      maxBytes: STORY_CLIP_VIDEO_LOCALIZE_MAX_BYTES,
      dedupeKey: "story-clip-video:" + remoteVideoUrl
    }));
    if (!localizedVideoResult) {
      throw new Error("片段视频本地保存失败");
    }
    return {
      snapshot: await captureStoryClipFrameFromSource({
        sourceUrl: localizedVideoResult.url,
        currentTimeSec: currentTimeSec,
        documentObject: documentObject,
        fileNamePrefix: fileNamePrefix
      }),
      localizedVideo: localizedVideoResult
    };
  }
}
