import AppStoreDefault from "../core/stores/appStore.js";
import { findAvailablePosition, generateId } from "../core/math.js";
import { commit } from "./history.js";
import { calcSafeSpawnPosNearNode, calcSpawnStartFromAnchor, getNodeSpawnPrefs } from "./nodeSpawn.js";
import { cutVideoRangeToLocal } from "../services/videoCutService.js";
import { fetchVideoMetaFromServer } from "../../api/videoMetaApi.js";
import { fetchVideoFirstFrameThumbFromServer } from "../../api/videoThumbApi.js";
import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../services/fileService.js";
import { resolveCanvasVideoPosterUrl, resolveCanvasVideoUrl } from "../services/canvasMediaLocalService.js";
import { SMART_CLIP_DEFAULT_FPS, SMART_CLIP_DEFAULT_SEGMENTS, SMART_CLIP_FPS_OPTIONS, SMART_CLIP_MAX_SEGMENTS, SMART_CLIP_MIN_SEGMENTS, SMART_CLIP_OUTPUT_MODE_KEYFRAMES, SMART_CLIP_OUTPUT_MODE_SEGMENTS, normalizeSmartClipFps, normalizeSmartClipMaxSegments, normalizeSmartClipOutputMode, normalizeSmartClipRunOptions, runSmartClipJob } from "../services/smartClipJobService.js";
import { localPathToUrl, pickResultLocalPath } from "../utils/localMediaPath.js";
import { attachDesktopMediaPlaybackSource } from "../services/desktopMediaBlobSource.js";
import { extractCurrentVideoFrameToImageNode } from "./videoFrameExtraction.js";
import { t } from "../i18n/index.js";
import { captureVideoFrameSnapshot, saveVideoFrameSnapshot, waitForVideoFrame } from "../components/videoFrameCapture.js";
import { playVideoWithRecovery } from "../components/video-node/mediaPlaybackRecovery.js";
import { saveOutputBlob } from "./project.js";
import { renderVideoTimelineThumbnails } from "./videoTimelineThumbnails.js";
import { resolveNodeVideoElement } from "./nodeVideoElement.js";
import { mirrorMediaClipRange, renderMediaClipReverseIcon, resolveMediaClipReverseControlState } from "../components/media-clip/mediaClipReverseControl.js";
import { createVideoRangeTimelineView } from "../components/media-clip/videoRangeTimelineView.js";
export function normalizeVideoCutResultLocalPath(_0x4ff68c) {
  return pickResultLocalPath(_0x4ff68c);
}
export function shouldVideoClipSelectionPointerUpSeek(_0x3ce3c3 = "", _0x54b9fa = false) {
  return String(_0x3ce3c3 || "") === "move" && _0x54b9fa !== true;
}
export function resolveVideoClipSelectionBodyCursor(_0x39f8fd = "grab") {
  if (_0x39f8fd === "pointer") {
    return "var(--pointer-cursor)";
  } else {
    return "var(--grab-cursor)";
  }
}
const SMART_CLIP_IMAGE_EXT_RE = /\.(?:png|jpe?g|webp|bmp|gif)(?:[?#]|$)/i;
const VIDEO_CLIP_SEEK_EPSILON_SEC = 0.035;
const VIDEO_CLIP_PLAY_SEEK_TIMEOUT_MS = 900;
export const SMART_CLIP_KEYFRAME_DEFAULT_OPTIONS = Object.freeze({
  mode: "stable",
  maxSegments: SMART_CLIP_DEFAULT_SEGMENTS,
  fps: SMART_CLIP_DEFAULT_FPS,
  outputMode: SMART_CLIP_OUTPUT_MODE_KEYFRAMES
});
function videoClipText(_0x303250, _0x58a76b = {}) {
  return t("videoClip." + _0x303250, _0x58a76b);
}
function escapeClipHelperHtml(_0x1eda94) {
  return String(_0x1eda94 ?? "").replace(/[&<>"']/g, _0x5b4e18 => {
    if (_0x5b4e18 === "&") {
      return "&amp;";
    }
    if (_0x5b4e18 === "<") {
      return "&lt;";
    }
    if (_0x5b4e18 === ">") {
      return "&gt;";
    }
    if (_0x5b4e18 === "\"") {
      return "&quot;";
    }
    return "&#39;";
  });
}
function clipHelperLabel(_0x2f5262, _0x246618 = {}) {
  return escapeClipHelperHtml(videoClipText(_0x2f5262, _0x246618));
}
export { normalizeSmartClipFps, normalizeSmartClipMaxSegments, normalizeSmartClipOutputMode };
export function isSmartClipImageResult(_0x184666, _0x42bac9 = pickResultLocalPath(_0x184666)) {
  const _0x293131 = String(_0x184666?.outputType || _0x184666?.type || "").trim().toLowerCase();
  const _0x4166d4 = String(_0x184666?.mimeType || _0x184666?.contentType || "").trim().toLowerCase();
  return _0x293131 === "image" || _0x4166d4.startsWith("image/") || SMART_CLIP_IMAGE_EXT_RE.test(String(_0x42bac9 || _0x184666?.url || _0x184666?.path || ""));
}
function resolveSmartClipResultUrl(_0x1873b9, _0x5f4a35) {
  return localPathToUrl(_0x5f4a35) || String(_0x1873b9?.url || _0x1873b9?.src || _0x1873b9?.imageUrl || "").trim();
}
function getWindowTimer(_0x22d47f) {
  const _0x5bf7ba = globalThis.window?.[_0x22d47f] || globalThis[_0x22d47f];
  if (typeof _0x5bf7ba === "function") {
    return _0x5bf7ba.bind(globalThis.window || globalThis);
  } else {
    return null;
  }
}
function waitForSmartClipVideoEvent(element_3953ff, _0x143474, _0x5cf55c = 10000) {
  const windowTimer = getWindowTimer("setTimeout");
  const windowTimer2 = getWindowTimer("clearTimeout");
  if (!element_3953ff || typeof windowTimer !== "function") {
    return Promise.resolve(false);
  }
  return new Promise(_0x1842ab => {
    let _0x571d4c = false;
    let _0x45a724 = null;
    const _0x550ac2 = () => {
      for (const _0x2aad30 of _0x143474) {
        element_3953ff.removeEventListener?.(_0x2aad30, _0x38d0ec);
      }
      element_3953ff.removeEventListener?.("error", _0x50bb00);
      element_3953ff.removeEventListener?.("abort", _0x50bb00);
      if (_0x45a724 && typeof windowTimer2 === "function") {
        windowTimer2(_0x45a724);
      }
    };
    const _0x2d6f9b = _0x2e8284 => {
      if (_0x571d4c) {
        return;
      }
      _0x571d4c = true;
      _0x550ac2();
      _0x1842ab(_0x2e8284 === true);
    };
    const _0x38d0ec = () => _0x2d6f9b(true);
    const _0x50bb00 = () => _0x2d6f9b(false);
    for (const _0x893f2d of _0x143474) {
      element_3953ff.addEventListener?.(_0x893f2d, _0x38d0ec, {
        once: true
      });
    }
    element_3953ff.addEventListener?.("error", _0x50bb00, {
      once: true
    });
    element_3953ff.addEventListener?.("abort", _0x50bb00, {
      once: true
    });
    _0x45a724 = windowTimer(() => _0x2d6f9b(false), _0x5cf55c);
  });
}
async function captureSmartClipVideoFirstFrame(_0x2110b2, _0x56bb52) {
  const document = globalThis.document;
  if (!document || !_0x2110b2) {
    throw new Error("missing video url");
  }
  const element = document.createElement("video");
  element.muted = true;
  element.playsInline = true;
  element.preload = "auto";
  element.crossOrigin = "anonymous";
  element.style.position = "fixed";
  element.style.left = "-10000px";
  element.style.top = "-10000px";
  element.style.width = "1px";
  element.style.height = "1px";
  element.style.opacity = "0";
  document.body?.appendChild(element);
  try {
    element.src = _0x2110b2;
    try {
      element.load?.();
    } catch {}
    const _0x5d55df = await waitForVideoFrame(element, {
      timeoutMs: 10000
    });
    if (!_0x5d55df) {
      throw new Error("video frame is not ready");
    }
    if (Number(element.currentTime || 0) > 0.001) {
      element.currentTime = 0;
      await waitForSmartClipVideoEvent(element, ["seeked", "timeupdate"], 5000);
    }
    return await captureVideoFrameSnapshot(element, {
      fileNamePrefix: _0x56bb52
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
async function extractSmartClipVideoResultFirstFrame(_0xd7a6b7, _0x192a12, _0x566a50) {
  const smartClipResultUrl = resolveSmartClipResultUrl(_0xd7a6b7, _0x192a12);
  if (!smartClipResultUrl) {
    throw new Error("missing video segment url");
  }
  const _0x437713 = await captureSmartClipVideoFirstFrame(smartClipResultUrl, "smart_clip_keyframe_" + (_0x566a50 + 1));
  return saveVideoFrameSnapshot(_0x437713, saveOutputBlob);
}
function emitSmartClipProgress(_0x10c26b, _0x3f5a6f) {
  if (typeof _0x10c26b !== "function") {
    return;
  }
  try {
    _0x10c26b(_0x3f5a6f);
  } catch {}
}
function getSmartClipStageText(_0x2b99b1) {
  if (_0x2b99b1 === "detect") {
    return videoClipText("smartClip.stages.detect");
  }
  if (_0x2b99b1 === "cut") {
    return videoClipText("smartClip.stages.cut");
  }
  if (_0x2b99b1 === "frame") {
    return videoClipText("smartClip.stages.frame");
  }
  return videoClipText("smartClip.stages.processing");
}
function buildSmartClipProgressPayload(_0x2238ac = {}) {
  const _0x42bd6b = Math.max(0, Math.min(1, Number(_0x2238ac.progress || 0)));
  const _0x3f4831 = Math.round(_0x42bd6b * 100);
  const _0x3ce69e = Number(_0x2238ac.doneCount || 0);
  const _0x3954fb = Number(_0x2238ac.total || 0);
  const _0x14feea = String(_0x2238ac.stage || "");
  const smartClipStageText = getSmartClipStageText(_0x14feea);
  return {
    stage: _0x14feea,
    stageText: smartClipStageText,
    progress: _0x42bd6b,
    pct: _0x3f4831,
    doneCount: _0x3ce69e,
    total: _0x3954fb,
    text: _0x3954fb > 0 ? videoClipText("smartClip.progressWithTotal", {
      stage: smartClipStageText,
      done: _0x3ce69e,
      total: _0x3954fb,
      pct: _0x3f4831
    }) : videoClipText("smartClip.progressPercent", {
      stage: smartClipStageText,
      pct: _0x3f4831
    })
  };
}
function pickPositiveNumber(..._0x26db1d) {
  for (const _0x5d90bb of _0x26db1d) {
    const _0x396caa = Number(_0x5d90bb);
    if (Number.isFinite(_0x396caa) && _0x396caa > 0) {
      return _0x396caa;
    }
  }
  return 0;
}
function normalizeVideoClipReverseControl(_0x5a0056) {
  if (!_0x5a0056 || typeof _0x5a0056.onChange !== "function") {
    return null;
  }
  const _0x4f4fc7 = _0x5a0056.isReversed === true;
  return {
    isReversed: _0x4f4fc7,
    materializedIsReversed: typeof _0x5a0056.materializedIsReversed === "boolean" ? _0x5a0056.materializedIsReversed : _0x4f4fc7,
    pending: false,
    onChange: _0x5a0056.onChange
  };
}
function pickSelectedVideoItem(_0x480386) {
  const _0x4dbef3 = Array.isArray(_0x480386?.videos) ? _0x480386.videos : [];
  if (!_0x4dbef3.length) {
    return null;
  }
  const _0x3ad2d7 = Number(_0x480386?.mainVideoIndex);
  const _0x9e3c72 = Number.isFinite(_0x3ad2d7) ? Math.max(0, Math.trunc(_0x3ad2d7)) : 0;
  return _0x4dbef3[Math.min(_0x9e3c72, _0x4dbef3.length - 1)] || _0x4dbef3[0] || null;
}
const DIRECT_VIDEO_SOURCE_RE = /^(?:https?:|blob:|data:)/i;
const BLOCKED_VIDEO_SOURCE_RE = /^(?:file|javascript):/i;
function normalizeDirectVideoSource(_0x221bf0) {
  const _0x2f0dca = String(_0x221bf0 || "").trim();
  if (!_0x2f0dca || BLOCKED_VIDEO_SOURCE_RE.test(_0x2f0dca)) {
    return "";
  }
  const _0x31d3a6 = localPathToUrl(_0x2f0dca);
  if (_0x31d3a6) {
    return _0x31d3a6;
  }
  if (_0x2f0dca.startsWith("/") && !_0x2f0dca.startsWith("//")) {
    return _0x2f0dca;
  }
  if (DIRECT_VIDEO_SOURCE_RE.test(_0x2f0dca)) {
    return _0x2f0dca;
  } else {
    return "";
  }
}
export function resolveVideoClipSourceUrl(_0x1926f4) {
  if (!_0x1926f4) {
    return "";
  }
  const selectedVideoItem = pickSelectedVideoItem(_0x1926f4);
  const _0x5caff8 = selectedVideoItem ? [selectedVideoItem, _0x1926f4] : [_0x1926f4];
  for (const _0x3c3509 of _0x5caff8) {
    const canvasVideoUrl = resolveCanvasVideoUrl(_0x3c3509);
    if (canvasVideoUrl) {
      return canvasVideoUrl;
    }
    for (const _0x5881d7 of ["src", "videoUrl", "url", "resultUrl", "sourceUrl"]) {
      const directVideoSource = normalizeDirectVideoSource(_0x3c3509?.[_0x5881d7]);
      if (directVideoSource) {
        return directVideoSource;
      }
    }
  }
  return "";
}
export function buildVideoCutNodeMeta(_0x22fccc, _0x4574f1, _0xd058cb, _0x3b9d9e) {
  const _0x2c10bd = Number(_0x4574f1);
  const _0x1cbcd9 = Number(_0xd058cb);
  const _0x1af100 = Number.isFinite(_0x2c10bd) && Number.isFinite(_0x1cbcd9) && _0x1cbcd9 > _0x2c10bd ? _0x1cbcd9 - _0x2c10bd : 0;
  const selectedVideoItem = pickSelectedVideoItem(_0x22fccc);
  const positiveNumber = pickPositiveNumber(selectedVideoItem?.videoDuration, selectedVideoItem?.duration, _0x22fccc?.videoDuration, _0x22fccc?.duration);
  const positiveNumber2 = pickPositiveNumber(selectedVideoItem?.videoFrameCount, selectedVideoItem?.frameCount, _0x22fccc?.videoFrameCount, _0x22fccc?.frameCount);
  const positiveNumber5 = pickPositiveNumber(_0x3b9d9e, selectedVideoItem?.videoFps, selectedVideoItem?.fps, _0x22fccc?.videoFps, _0x22fccc?.fps) || (positiveNumber2 > 0 && positiveNumber > 0 ? positiveNumber2 / positiveNumber : 0);
  const positiveNumber3 = pickPositiveNumber(selectedVideoItem?.videoWidth, selectedVideoItem?.width, _0x22fccc?.videoWidth, _0x22fccc?.selectedVideoWidth);
  const positiveNumber4 = pickPositiveNumber(selectedVideoItem?.videoHeight, selectedVideoItem?.height, _0x22fccc?.videoHeight, _0x22fccc?.selectedVideoHeight);
  const _0x579951 = {};
  if (_0x1af100 > 0) {
    _0x579951.videoDuration = _0x1af100;
  }
  if (positiveNumber5 > 0) {
    _0x579951.videoFps = positiveNumber5;
  }
  if (_0x1af100 > 0 && positiveNumber5 > 0) {
    _0x579951.videoFrameCount = Math.max(1, Math.round(_0x1af100 * positiveNumber5));
  }
  if (positiveNumber3 > 0) {
    _0x579951.videoWidth = Math.round(positiveNumber3);
  }
  if (positiveNumber4 > 0) {
    _0x579951.videoHeight = Math.round(positiveNumber4);
  }
  return _0x579951;
}
export function buildVideoCutNodePlaybackFields(_0x31c51c) {
  const resultLocalPath = pickResultLocalPath({
    localPath: _0x31c51c
  });
  const _0x379a05 = localPathToUrl(resultLocalPath);
  return {
    src: _0x379a05,
    videoUrl: _0x379a05,
    localPath: resultLocalPath,
    originalLocalPath: resultLocalPath,
    videoThumbSrc: _0x379a05
  };
}
function applyVideoCutThumbResultToNode(_0x40ce1c, _0x160b8f, _0x43de23 = {}) {
  const _0x4a10dd = String(_0x40ce1c || "").trim();
  const _0x5ea190 = String(_0x160b8f || "").trim();
  if (!_0x4a10dd || !_0x5ea190) {
    return;
  }
  const _0x4d8888 = String(_0x43de23.thumbUrl || _0x43de23.url || "").trim();
  const resultLocalPath = pickResultLocalPath(_0x43de23);
  if (!_0x4d8888 && !resultLocalPath) {
    return;
  }
  const _0x1d356b = AppStoreDefault.getState().nodes?.[_0x4a10dd];
  if (!_0x1d356b) {
    return;
  }
  const canvasVideoUrl = resolveCanvasVideoUrl(_0x1d356b);
  if (canvasVideoUrl && canvasVideoUrl !== _0x5ea190) {
    return;
  }
  const _0x5281c8 = {
    videoThumbSrc: _0x5ea190,
    videoThumbUnavailableSource: ""
  };
  if (_0x4d8888 && !String(_0x1d356b.thumbUrl || "").trim()) {
    _0x5281c8.thumbUrl = _0x4d8888;
  }
  if (resultLocalPath && !String(_0x1d356b.posterLocalPath || "").trim()) {
    _0x5281c8.posterLocalPath = resultLocalPath;
  }
  AppStoreDefault.updateNodeData(_0x4a10dd, _0x5281c8);
}
function ensureVideoCutNodeThumb(_0x1dc147, _0x257b0b) {
  const _0x459ff8 = localPathToUrl(_0x257b0b);
  if (!_0x459ff8) {
    return;
  }
  fetchVideoFirstFrameThumbFromServer(_0x459ff8).then(_0x399d1c => applyVideoCutThumbResultToNode(_0x1dc147, _0x459ff8, _0x399d1c)).catch(() => {});
}
export async function runSmartClipFromVideoNode({
  nodeId: _0xfe5cd7,
  options: _0x6ad3e4,
  onProgress: _0x164319,
  shouldContinue: _0x2f69d7
} = {}) {
  const smartClipRunOptions = normalizeSmartClipRunOptions(_0x6ad3e4);
  const _0x2ca887 = String(_0xfe5cd7 || "").trim();
  const nodes = AppStoreDefault.getState().nodes;
  const _0x34df8c = nodes[_0x2ca887];
  if (!_0x34df8c) {
    throw new Error(videoClipText("errors.videoNodeMissing"));
  }
  const src = localPathToUrl(_0x34df8c.localPath) || _0x34df8c.src || _0x34df8c.videoUrl || _0x34df8c.resultUrl || "";
  if (!src) {
    throw new Error(videoClipText("errors.invalidSource"));
  }
  emitSmartClipProgress(_0x164319, {
    stage: "prepare",
    stageText: videoClipText("smartClip.stages.prepare"),
    text: videoClipText("smartClip.preparing"),
    outputMode: smartClipRunOptions.outputMode
  });
  let _0x51a188;
  try {
    _0x51a188 = await runSmartClipJob({
      src: src,
      options: smartClipRunOptions,
      shouldContinue: _0x2f69d7,
      onProgress: _0x24455a => {
        emitSmartClipProgress(_0x164319, {
          ...buildSmartClipProgressPayload(_0x24455a),
          outputMode: smartClipRunOptions.outputMode
        });
      }
    });
  } catch (error_137950) {
    if (error_137950?.code === "endpoint_unavailable") {
      throw new Error(videoClipText("errors.smartClipEndpointMissing"));
    }
    if (error_137950?.code === "missing_job_id") {
      throw new Error(videoClipText("errors.startMissingJobId"));
    }
    if (error_137950?.code === "cancelled") {
      throw new Error(videoClipText("errors.exitedClipMode"));
    }
    throw error_137950;
  }
  {
    const job = _0x51a188.job || {};
    const segments = _0x51a188.segments;
    if (!segments.length) {
      return {
        ok: false,
        reason: "no-segments",
        nodeIds: [],
        outputMode: smartClipRunOptions.outputMode
      };
    }
    const _0x487350 = AppStoreDefault.getState().nodes[_0x2ca887];
    if (!_0x487350) {
      throw new Error(videoClipText("errors.sourceNodeMissing"));
    }
    const smartClipOutputMode = normalizeSmartClipOutputMode(job.outputMode || smartClipRunOptions.outputMode);
    const _0xc3da3f = smartClipOutputMode === SMART_CLIP_OUTPUT_MODE_KEYFRAMES;
    const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(_0x487350.width || 512, _0x487350.height || 288);
    const {
      spacing: spacing,
      direction: direction,
      avoidOverlap: avoidOverlap
    } = getNodeSpawnPrefs();
    const {
      startX: startX,
      startY: startY
    } = calcSpawnStartFromAnchor(_0x487350, spacing, direction);
    const _0x2369a1 = [];
    const _0x48b0dc = {
      ...(AppStoreDefault.getState().nodes || {})
    };
    for (let _0x2a70c5 = 0; _0x2a70c5 < segments.length; _0x2a70c5++) {
      const _0x4847fb = segments[_0x2a70c5] || {};
      const resultLocalPath = pickResultLocalPath(_0x4847fb);
      if (!resultLocalPath) {
        continue;
      }
      let _0x323a08 = _0x4847fb;
      let _0x5ab946 = resultLocalPath;
      if (_0xc3da3f && !isSmartClipImageResult(_0x4847fb, resultLocalPath)) {
        emitSmartClipProgress(_0x164319, {
          stage: "frame",
          stageText: videoClipText("smartClip.stages.frame"),
          progress: segments.length > 0 ? _0x2a70c5 / segments.length : 0,
          pct: segments.length > 0 ? Math.round(_0x2a70c5 / segments.length * 100) : 0,
          doneCount: _0x2a70c5,
          total: segments.length,
          text: videoClipText("smartClip.extractingFrame", {
            current: _0x2a70c5 + 1,
            total: segments.length
          }),
          outputMode: smartClipOutputMode
        });
        try {
          _0x323a08 = await extractSmartClipVideoResultFirstFrame(_0x4847fb, resultLocalPath, _0x2a70c5);
          _0x5ab946 = pickResultLocalPath(_0x323a08);
        } catch (error_e49f42) {
          console.warn("[VideoClipController] smart clip keyframe fallback failed:", error_e49f42);
          continue;
        }
        if (!_0x5ab946) {
          continue;
        }
      }
      const smartClipFps = normalizeSmartClipFps(_0x4847fb.fps || smartClipRunOptions.fps);
      const _0x643565 = Number(_0x4847fb.duration) > 0 ? Number(_0x4847fb.duration) : 0;
      const positiveNumber = pickPositiveNumber(_0x323a08.width, _0x323a08.imageWidth, _0x323a08.originalWidth, _0x487350.videoWidth, _0x487350.selectedVideoWidth, _0x487350.originalWidth, _0x487350.width, 512);
      const positiveNumber2 = pickPositiveNumber(_0x323a08.height, _0x323a08.imageHeight, _0x323a08.originalHeight, _0x487350.videoHeight, _0x487350.selectedVideoHeight, _0x487350.originalHeight, _0x487350.height, 288);
      const _0x13f607 = _0xc3da3f ? getAutoMediaSizeByShortSide(positiveNumber, positiveNumber2) : autoMediaSizeByShortSide;
      const _0x2663e0 = avoidOverlap ? findAvailablePosition(_0x48b0dc, startX, startY, _0x13f607.width, _0x13f607.height, spacing, direction) : {
        x: startX,
        y: startY
      };
      const id = generateId(_0xc3da3f ? "source-image-smart-frame" : "source-video-scene");
      const _0x13fddd = _0xc3da3f ? null : buildVideoCutNodePlaybackFields(_0x5ab946);
      const sourceMediaNodePayload = _0xc3da3f ? buildSourceMediaNodePayload({
        id: id,
        type: "source-image",
        x: _0x2663e0.x,
        y: _0x2663e0.y,
        width: _0x13f607.width,
        height: _0x13f607.height,
        name: videoClipText("smartClip.keyframeNodeName", {
          index: _0x2a70c5 + 1
        }),
        src: localPathToUrl(_0x5ab946),
        localPath: _0x5ab946,
        originalLocalPath: _0x323a08.originalLocalPath || _0x5ab946,
        displayLocalPath: _0x323a08.displayLocalPath || "",
        thumbLocalPath: _0x323a08.thumbLocalPath || "",
        fileName: _0x323a08.fileName || _0x4847fb.fileName || "",
        naturalWidth: positiveNumber,
        naturalHeight: positiveNumber2,
        originalWidth: positiveNumber,
        originalHeight: positiveNumber2,
        needsAutoResize: false,
        fixedSize: true
      }) : buildSourceMediaNodePayload({
        id: id,
        type: "source-video",
        x: _0x2663e0.x,
        y: _0x2663e0.y,
        width: _0x13f607.width,
        height: _0x13f607.height,
        name: videoClipText("smartClip.segmentNodeName", {
          index: _0x2a70c5 + 1
        }),
        ..._0x13fddd,
        videoDuration: _0x643565 || undefined,
        videoFps: smartClipFps,
        videoFrameCount: _0x643565 > 0 ? Math.max(1, Math.round(_0x643565 * smartClipFps)) : undefined,
        needsAutoResize: false,
        fixedSize: true
      });
      AppStoreDefault.addNode(sourceMediaNodePayload);
      _0x48b0dc[id] = sourceMediaNodePayload;
      _0x2369a1.push(id);
      if (!_0xc3da3f) {
        ensureVideoCutNodeThumb(id, _0x5ab946);
      }
    }
    if (!_0x2369a1.length) {
      return {
        ok: false,
        reason: _0xc3da3f ? "no-keyframes" : "no-results",
        nodeIds: [],
        outputMode: smartClipOutputMode
      };
    }
    AppStoreDefault.setSelectedNodes(_0x2369a1);
    commit();
    window._triggerLocalCacheSave?.();
    return {
      ok: true,
      nodeIds: _0x2369a1,
      outputMode: smartClipOutputMode
    };
  }
}
export function runSmartClipKeyframeExtractionFromVideoNode({
  nodeId: _0x50ed09,
  options: _0x4772fe,
  onProgress: _0x5370a6,
  shouldContinue: _0x10b18e
} = {}) {
  return runSmartClipFromVideoNode({
    nodeId: _0x50ed09,
    options: {
      ...SMART_CLIP_KEYFRAME_DEFAULT_OPTIONS,
      ...(_0x4772fe && typeof _0x4772fe === "object" ? _0x4772fe : {}),
      outputMode: SMART_CLIP_OUTPUT_MODE_KEYFRAMES
    },
    onProgress: _0x5370a6,
    shouldContinue: _0x10b18e
  });
}
const VideoClipController = {
  active: false,
  nodeId: null,
  anchorNodeId: null,
  wrapperEl: null,
  barEl: null,
  trackEl: null,
  selectionEl: null,
  leftHandleEl: null,
  rightHandleEl: null,
  playheadEl: null,
  labelEl: null,
  cancelBtnEl: null,
  reverseBtnEl: null,
  confirmBtnEl: null,
  thumbEls: null,
  videoEl: null,
  durationSec: 0,
  startSec: 0,
  endSec: 0,
  _dragMode: null,
  _dragOffsetPx: 0,
  _onKeyDown: null,
  _onDocClick: null,
  _onLoadedMeta: null,
  _onDurationChange: null,
  _onPointerMove: null,
  _onPointerUp: null,
  _smartClipFps: SMART_CLIP_DEFAULT_FPS,
  _smartClipMaxSegmentDrag: null,
  _onSmartClipMaxSegmentDragMove: null,
  _onSmartClipMaxSegmentDragUp: null,
  _suppressSmartClipMaxSegmentClick: false,
  _retryRaf: 0,
  _retryCount: 0,
  _thumbToken: 0,
  _sourceToken: 0,
  _reverseRequestToken: 0,
  _clipSessionToken: 0,
  _playheadRaf: 0,
  _rangeLoopSeekPending: false,
  _rangePlaybackSeq: 0,
  _pendingPlaybackStartSec: null,
  _hiddenEls: null,
  _sourceOptions: null,
  _reverseControl: null,
  _msgInterval: null,
  _msgEls: null,
  init(_0x36d332) {
    if (!_0x36d332) {
      return;
    }
    if (this.active) {
      this.exit({
        silent: true
      });
    }
    this._sourceOptions = null;
    this._reverseControl = null;
    const _0x1d6c78 = AppStoreDefault.getState().nodes[_0x36d332];
    if (!_0x1d6c78) {
      return;
    }
    this._clipSessionToken++;
    this.active = true;
    this.nodeId = _0x36d332;
    this.anchorNodeId = _0x36d332;
    this._rangeLoopSeekPending = false;
    this._rangePlaybackSeq += 1;
    this._pendingPlaybackStartSec = null;
    AppStoreDefault.setVideoClipState({
      active: true,
      nodeId: _0x36d332
    });
    this._retryCount = 0;
    this._mountWhenReady();
  },
  initForSource(_0x14204c = {}) {
    const wrapperEl = _0x14204c.wrapperEl;
    const _0x2714cc = localPathToUrl(_0x14204c.sourceLocalPath) || String(_0x14204c.sourceUrl || "").trim();
    if (!wrapperEl || !_0x2714cc) {
      window.showToast?.(videoClipText("errors.invalidSource"), "warn");
      return false;
    }
    if (this.active) {
      this.exit({
        silent: true
      });
    }
    this._clipSessionToken++;
    this.active = true;
    this.videoEl = _0x14204c.videoEl || null;
    this.nodeId = String(_0x14204c.anchorId || _0x14204c.nodeId || "video-source-clip");
    this.anchorNodeId = this.nodeId;
    this.wrapperEl = wrapperEl;
    this.durationSec = 0;
    this.startSec = Math.max(0, Number(_0x14204c.initialStartSec) || 0);
    this.endSec = Math.max(this.startSec, Number(_0x14204c.initialEndSec) || this.startSec);
    this._rangeLoopSeekPending = false;
    this._rangePlaybackSeq += 1;
    this._pendingPlaybackStartSec = null;
    this._retryCount = 0;
    this._sourceOptions = {
      ..._0x14204c,
      sourceUrl: _0x2714cc,
      dimMode: _0x14204c.dimMode === true,
      embedded: _0x14204c.embedded === true
    };
    if (!this._sourceOptions.embedded) {
      AppStoreDefault.setVideoClipState({
        active: true,
        nodeId: this.nodeId
      });
    }
    this._reverseControl = normalizeVideoClipReverseControl(_0x14204c.reverseControl);
    if (!this._sourceOptions.embedded) {
      this._applyFrozenUI(true);
      this._applyDimMode(this._sourceOptions.dimMode);
    }
    this._createUI();
    this._bindEvents();
    this._syncDurationAndDefaults();
    this._render();
    return true;
  },
  _applyDimMode(_0xb8923d) {
    const elementById = document.getElementById("v2-wrap");
    if (elementById) {
      if (_0xb8923d) {
        elementById.classList.add("is-video-clip-mode");
      } else {
        elementById.classList.remove("is-video-clip-mode");
      }
    }
    if (this.wrapperEl) {
      if (_0xb8923d) {
        this.wrapperEl.classList.add("is-video-clip-target");
      } else {
        this.wrapperEl.classList.remove("is-video-clip-target");
      }
    }
  },
  _applyFrozenUI(_0x437c49) {
    if (!this.wrapperEl) {
      return;
    }
    const _0x12dd35 = "is-video-clipping";
    if (_0x437c49) {
      this.wrapperEl.classList.add(_0x12dd35);
    } else {
      this.wrapperEl.classList.remove(_0x12dd35);
    }
    this._applyFrozenOverlaysHidden(_0x437c49);
  },
  _applyFrozenOverlaysHidden(_0x5cb6b6) {
    if (!this.wrapperEl) {
      return;
    }
    if (_0x5cb6b6) {
      if (Array.isArray(this._hiddenEls) && this._hiddenEls.length) {
        return;
      }
      const _0x20d964 = [".video-controls", ".video-mute-btn", ".node-upload-hint", ".video-center-indicator", ".gen-video-center-indicator", ".multi-toggle-btn"];
      const _0x582aee = [];
      _0x20d964.forEach(_0x507fd => {
        this.wrapperEl.querySelectorAll(_0x507fd).forEach(_0x6672d8 => {
          _0x582aee.push({
            el: _0x6672d8,
            prevDisplay: _0x6672d8.style.display
          });
          _0x6672d8.style.display = "none";
        });
      });
      this._hiddenEls = _0x582aee;
      return;
    }
    const _0x2577b0 = Array.isArray(this._hiddenEls) ? this._hiddenEls : [];
    this._hiddenEls = null;
    _0x2577b0.forEach(({
      el: _0x56d789,
      prevDisplay: _0x1f4f95
    }) => {
      if (!_0x56d789 || !_0x56d789.isConnected) {
        return;
      }
      _0x56d789.style.display = _0x1f4f95 || "";
    });
  },
  _mountWhenReady() {
    const nodeId = this.nodeId;
    const _0x22d66c = () => {
      if (!this.active || this.nodeId !== nodeId) {
        return;
      }
      const elementById = document.getElementById(nodeId);
      if (!elementById) {
        this._retryCount++;
        if (this._retryCount > 10) {
          this.exit({
            silent: true
          });
          return;
        }
        this._retryRaf = requestAnimationFrame(_0x22d66c);
        return;
      }
      this.wrapperEl = elementById;
      this._applyFrozenUI(true);
      this._applyDimMode(true);
      this._createUI();
      this._bindEvents();
      this._syncDurationAndDefaults();
      this._render();
    };
    this._retryRaf = requestAnimationFrame(_0x22d66c);
  },
  _createUI() {
    if (!this.wrapperEl) {
      return;
    }
    this.wrapperEl.querySelectorAll(".v2-video-clipbar").forEach(_0x2ff3a9 => _0x2ff3a9.remove());
    const element = document.createElement("div");
    element.className = "v2-video-clipbar";
    if (this._sourceOptions) {
      element.classList.add("v2-video-source-clipbar");
    }
    if (this._sourceOptions?.embedded) {
      element.classList.add("v2-video-clipbar--embedded");
    }
    element.addEventListener("pointerdown", event_3a2b31 => event_3a2b31.stopPropagation());
    element.addEventListener("click", event_984a5c => event_984a5c.stopPropagation());
    element.addEventListener("dblclick", event_192ade => {
      event_192ade.preventDefault();
      event_192ade.stopPropagation();
    });
    if (this._sourceOptions?.embedded) {
      const element2 = document.createElement("div");
      element2.className = "v2-video-cliprow";
      const videoRangeTimelineView = createVideoRangeTimelineView({
        documentRef: document
      });
      element2.appendChild(videoRangeTimelineView.trackEl);
      element.appendChild(element2);
      this.wrapperEl.appendChild(element);
      this.barEl = element;
      this.cancelBtnEl = null;
      this.reverseBtnEl = null;
      this.confirmBtnEl = null;
      this.trackEl = videoRangeTimelineView.trackEl;
      this.selectionEl = videoRangeTimelineView.selectionEl;
      this.leftHandleEl = videoRangeTimelineView.leftHandleEl;
      this.rightHandleEl = videoRangeTimelineView.rightHandleEl;
      this.playheadEl = videoRangeTimelineView.playheadEl;
      this.labelEl = videoRangeTimelineView.labelEl;
      this.thumbEls = videoRangeTimelineView.thumbEls;
      this._msgInterval = null;
      this._msgEls = null;
      return;
    }
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "v2-video-clipbtn cancel";
    element2.title = videoClipText("controls.cancel");
    {
      const _0xcab034 = "http://www.w3.org/2000/svg";
      const elementNS = document.createElementNS(_0xcab034, "svg");
      elementNS.setAttribute("width", "20");
      elementNS.setAttribute("height", "20");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "none");
      elementNS.setAttribute("stroke", "currentColor");
      elementNS.setAttribute("stroke-width", "2");
      const elementNS2 = document.createElementNS(_0xcab034, "path");
      elementNS2.setAttribute("d", "M18 6L6 18");
      const elementNS3 = document.createElementNS(_0xcab034, "path");
      elementNS3.setAttribute("d", "M6 6l12 12");
      elementNS.appendChild(elementNS2);
      elementNS.appendChild(elementNS3);
      element2.appendChild(elementNS);
    }
    const element3 = document.createElement("button");
    element3.type = "button";
    element3.className = "v2-video-clipbtn confirm";
    element3.title = videoClipText("controls.done");
    {
      const _0x3d5026 = "http://www.w3.org/2000/svg";
      const elementNS = document.createElementNS(_0x3d5026, "svg");
      elementNS.setAttribute("width", "24");
      elementNS.setAttribute("height", "24");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "none");
      elementNS.setAttribute("stroke", "currentColor");
      elementNS.setAttribute("stroke-width", "2.5");
      const elementNS2 = document.createElementNS(_0x3d5026, "polyline");
      elementNS2.setAttribute("points", "20 6 9 17 4 12");
      elementNS.appendChild(elementNS2);
      element3.appendChild(elementNS);
    }
    let _0x33e100 = null;
    if (this._reverseControl) {
      _0x33e100 = document.createElement("button");
      _0x33e100.type = "button";
      _0x33e100.className = "v2-video-clipbtn reverse";
      _0x33e100.innerHTML = renderMediaClipReverseIcon({
        className: "v2-video-clip-reverse-icon"
      });
    }
    const element4 = document.createElement("div");
    element4.className = "v2-video-cliprow";
    const {
      trackEl: trackEl,
      selectionEl: selectionEl,
      leftHandleEl: leftHandleEl,
      rightHandleEl: rightHandleEl,
      playheadEl: playheadEl,
      labelEl: labelEl,
      thumbEls: thumbEls
    } = createVideoRangeTimelineView({
      documentRef: document
    });
    const element5 = document.createElement("div");
    element5.className = "v2-video-cliphelper-row";
    const element6 = document.createElement("div");
    element6.className = "v2-video-cliphelper-left";
    const _0x4bd5b5 = [{
      html: "<span class=\"v2-video-cliphelperkbd\">Esc</span><span>" + clipHelperLabel("helper.cancel") + "</span>\n               <span style=\"display:flex;align-items:center;margin-left:4px;\">\n                 <svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\"><rect x=\"2\" y=\"4\" width=\"20\" height=\"16\" rx=\"2\" ry=\"2\"></rect><path d=\"M6 8h.001\"></path><path d=\"M10 8h.001\"></path><path d=\"M14 8h.001\"></path><path d=\"M18 8h.001\"></path><path d=\"M8 12h.001\"></path><path d=\"M12 12h.001\"></path><path d=\"M16 12h.001\"></path><path d=\"M7 16h10\"></path></svg>\n               </span>"
    }, {
      html: "<span class=\"v2-video-cliphelperkbd\">Space</span><span>" + clipHelperLabel("helper.rangePlayPause") + "</span>"
    }, {
      html: "<span class=\"v2-video-cliphelperkbd\">←</span> <span class=\"v2-video-cliphelperkbd\">→</span> <span>" + clipHelperLabel("helper.moveSelectionByFrame") + "</span>"
    }, {
      html: "<span class=\"v2-video-cliphelperkbd\">Shift</span> + <span class=\"v2-video-cliphelperkbd\">←</span>/<span class=\"v2-video-cliphelperkbd\">→</span> <span>" + clipHelperLabel("helper.moveSelectionByLargeStep", {
        frames: 10
      }) + "</span>"
    }, {
      html: "<span class=\"v2-video-cliphelperkbd\">I</span>/<span class=\"v2-video-cliphelperkbd\">O</span> <span>" + clipHelperLabel("helper.setInOut") + "</span>"
    }, {
      html: "<span class=\"v2-video-cliphelperkbd\">Ctrl</span> + <span class=\"v2-video-cliphelperkbd\">←</span>/<span class=\"v2-video-cliphelperkbd\">→</span> <span>" + clipHelperLabel("helper.fineTuneInPoint", {
        frames: 1
      }) + "</span>"
    }, {
      html: "<span class=\"v2-video-cliphelperkbd\">Alt</span> + <span class=\"v2-video-cliphelperkbd\">←</span>/<span class=\"v2-video-cliphelperkbd\">→</span> <span>" + clipHelperLabel("helper.fineTuneOutPoint", {
        frames: 1
      }) + "</span>"
    }, {
      html: "<span class=\"v2-video-cliphelperkbd\">" + clipHelperLabel("helper.wheelKey") + "</span><span>" + clipHelperLabel("helper.wheelMove") + "</span>"
    }, {
      html: "<span class=\"v2-video-cliphelperkbd\">" + clipHelperLabel("helper.clickKey") + "</span><span>" + clipHelperLabel("helper.jumpPlayhead") + "</span>"
    }, {
      html: "<span class=\"v2-video-cliphelperkbd\">" + clipHelperLabel("helper.doubleClickRangeKey") + "</span><span>" + clipHelperLabel("helper.resetDefaultRange", {
        seconds: 3
      }) + "</span>"
    }];
    this._msgEls = _0x4bd5b5.map((_0x28d8a8, _0x458706) => {
      const element7 = document.createElement("div");
      element7.className = "v2-video-cliphelper-msg";
      if (_0x458706 !== 0) {
        element7.classList.add("hide-down");
      }
      element7.innerHTML = _0x28d8a8.html;
      element6.appendChild(element7);
      return element7;
    });
    let _0x695f6f = 0;
    this._msgInterval = setInterval(() => {
      if (!this.active || !this._msgEls) {
        return;
      }
      const element_4fc15c = this._msgEls[_0x695f6f];
      _0x695f6f = (_0x695f6f + 1) % this._msgEls.length;
      const element_3e2e7d = this._msgEls[_0x695f6f];
      element_4fc15c.classList.remove("hide-down");
      element_4fc15c.classList.add("hide-up");
      element_3e2e7d.classList.remove("hide-up");
      element_3e2e7d.classList.remove("hide-down");
      setTimeout(() => {
        if (element_4fc15c && element_4fc15c.classList.contains("hide-up")) {
          element_4fc15c.classList.remove("hide-up");
          element_4fc15c.classList.add("hide-down");
        }
      }, 300);
    }, 4000);
    this._smartClipMode = this._smartClipMode || "stable";
    this._smartClipMaxSegments = normalizeSmartClipMaxSegments(this._smartClipMaxSegments);
    this._smartClipFps = normalizeSmartClipFps(this._smartClipFps);
    this._smartClipOutputMode = normalizeSmartClipOutputMode(this._smartClipOutputMode);
    const element7 = document.createElement("div");
    element7.className = "v2-video-clip-actions";
    const element8 = document.createElement("div");
    element8.className = "v2-video-clip-smartwrap";
    const element9 = document.createElement("button");
    element9.className = "v2-video-clip-smartbtn";
    const _0x25d043 = "<svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\"><path d=\"M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z\"></path><polyline points=\"3.27 6.96 12 12.01 20.73 6.96\"></polyline><line x1=\"12\" y1=\"22.08\" x2=\"12\" y2=\"12\"></line></svg>";
    const _0x3d07ef = "<svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><g style=\"animation:spin 1s linear infinite;transform-origin:50% 50%;transform-box:fill-box;\"><path d=\"M21 12a9 9 0 1 1-6.219-8.56\"/></g></svg>";
    const _0x5664dc = () => escapeClipHelperHtml(videoClipText("smartPanel.smartClipButton"));
    element9.innerHTML = _0x25d043 + " " + _0x5664dc();
    const element10 = document.createElement("button");
    element10.type = "button";
    element10.className = "v2-video-clip-smartbtn v2-video-clip-framebtn";
    element10.title = videoClipText("smartPanel.extractFrame");
    element10.setAttribute("aria-label", videoClipText("smartPanel.extractFrame"));
    const _0x14d455 = "<svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\"><path d=\"M23 19a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h4l2-3h6l2 3h4a2 2 0 0 1 2 2z\"></path><circle cx=\"12\" cy=\"13\" r=\"4\"></circle></svg>";
    element10.innerHTML = _0x14d455;
    const element11 = document.createElement("div");
    element11.className = "v2-video-clip-smartpanel";
    const element12 = document.createElement("div");
    element12.className = "v2-video-clip-smartpanel-title";
    element12.textContent = videoClipText("smartPanel.title");
    const element13 = document.createElement("div");
    element13.className = "v2-video-clip-smartpanel-row";
    const element14 = document.createElement("div");
    element14.className = "v2-video-clip-smartpanel-label";
    element14.textContent = videoClipText("smartPanel.output");
    const element15 = document.createElement("span");
    element15.className = "rh-tip";
    element15.setAttribute("data-tooltip", videoClipText("smartPanel.outputTip"));
    element15.textContent = "!";
    element14.appendChild(element15);
    const element16 = document.createElement("div");
    element16.className = "v2-video-clip-modegroup v2-video-clip-outputgroup";
    const element17 = document.createElement("button");
    element17.type = "button";
    element17.className = "v2-video-clip-modebtn";
    element17.dataset.outputMode = SMART_CLIP_OUTPUT_MODE_SEGMENTS;
    element17.textContent = videoClipText("smartPanel.outputSegments");
    const element18 = document.createElement("button");
    element18.type = "button";
    element18.className = "v2-video-clip-modebtn";
    element18.dataset.outputMode = SMART_CLIP_OUTPUT_MODE_KEYFRAMES;
    element18.textContent = videoClipText("smartPanel.outputKeyframes");
    element16.appendChild(element17);
    element16.appendChild(element18);
    element13.appendChild(element14);
    element13.appendChild(element16);
    const element19 = document.createElement("div");
    element19.className = "v2-video-clip-smartpanel-row";
    const element20 = document.createElement("div");
    element20.className = "v2-video-clip-smartpanel-label";
    element20.textContent = videoClipText("smartPanel.mode");
    const element21 = document.createElement("span");
    element21.className = "rh-tip";
    element21.setAttribute("data-tooltip", videoClipText("smartPanel.modeTip"));
    element21.textContent = "!";
    element20.appendChild(element21);
    const element22 = document.createElement("div");
    element22.className = "v2-video-clip-modegroup";
    const element23 = document.createElement("button");
    element23.type = "button";
    element23.className = "v2-video-clip-modebtn";
    element23.dataset.mode = "stable";
    element23.textContent = videoClipText("smartPanel.modeStable");
    const element24 = document.createElement("button");
    element24.type = "button";
    element24.className = "v2-video-clip-modebtn";
    element24.dataset.mode = "balanced";
    element24.textContent = videoClipText("smartPanel.modeBalanced");
    const element25 = document.createElement("button");
    element25.type = "button";
    element25.className = "v2-video-clip-modebtn";
    element25.dataset.mode = "sensitive";
    element25.textContent = videoClipText("smartPanel.modeSensitive");
    element22.appendChild(element23);
    element22.appendChild(element24);
    element22.appendChild(element25);
    element19.appendChild(element20);
    element19.appendChild(element22);
    const element26 = document.createElement("div");
    element26.className = "v2-video-clip-smartpanel-row";
    const element27 = document.createElement("div");
    element27.className = "v2-video-clip-smartpanel-label";
    element27.textContent = videoClipText("smartPanel.fps");
    const element28 = document.createElement("span");
    element28.className = "rh-tip";
    element28.setAttribute("data-tooltip", videoClipText("smartPanel.fpsTip"));
    element28.textContent = "!";
    element27.appendChild(element28);
    const element29 = document.createElement("div");
    element29.className = "v2-video-clip-modegroup v2-video-clip-fpsgroup";
    const _0x332aee = SMART_CLIP_FPS_OPTIONS.map(_0x4b4210 => {
      const element30 = document.createElement("button");
      element30.type = "button";
      element30.className = "v2-video-clip-modebtn v2-video-clip-fpsbtn";
      element30.dataset.fps = String(_0x4b4210);
      element30.textContent = videoClipText("smartPanel.fpsValue", {
        fps: _0x4b4210
      });
      element29.appendChild(element30);
      return element30;
    });
    element26.appendChild(element27);
    element26.appendChild(element29);
    const element30 = document.createElement("div");
    element30.className = "v2-video-clip-smartpanel-row";
    const element31 = document.createElement("div");
    element31.className = "v2-video-clip-smartpanel-label";
    element31.textContent = videoClipText("smartPanel.maxSegments");
    const element32 = document.createElement("span");
    element32.className = "rh-tip";
    element32.setAttribute("data-tooltip", videoClipText("smartPanel.maxSegmentsTip", {
      max: SMART_CLIP_MAX_SEGMENTS
    }));
    element32.textContent = "!";
    element31.appendChild(element32);
    const element33 = document.createElement("div");
    element33.className = "v2-video-clip-maxsegwrap";
    const element34 = document.createElement("div");
    element34.className = "rh-stepper-value v2-video-clip-maxseg";
    element34.setAttribute("role", "spinbutton");
    element34.setAttribute("aria-label", videoClipText("smartPanel.maxSegmentsAria"));
    element34.setAttribute("aria-valuemin", String(SMART_CLIP_MIN_SEGMENTS));
    element34.setAttribute("aria-valuemax", String(SMART_CLIP_MAX_SEGMENTS));
    element34.tabIndex = 0;
    const element35 = document.createElement("span");
    element35.className = "v2-video-clip-maxseg-suffix";
    element35.textContent = videoClipText("smartPanel.segmentUnit");
    element33.appendChild(element34);
    element33.appendChild(element35);
    element30.appendChild(element31);
    element30.appendChild(element33);
    const element36 = document.createElement("div");
    element36.className = "v2-video-clip-smartpanel-hint";
    element36.textContent = videoClipText("smartPanel.hintDefault");
    const element37 = document.createElement("div");
    element37.className = "v2-video-clip-smartpanel-actions";
    const element38 = document.createElement("button");
    element38.type = "button";
    element38.className = "v2-video-clip-panelbtn";
    element38.textContent = videoClipText("controls.cancel");
    const element39 = document.createElement("button");
    element39.type = "button";
    element39.className = "v2-video-clip-panelbtn primary";
    element39.textContent = videoClipText("controls.start");
    element37.appendChild(element38);
    element37.appendChild(element39);
    element11.appendChild(element12);
    element11.appendChild(element13);
    element11.appendChild(element19);
    element11.appendChild(element26);
    element11.appendChild(element30);
    element11.appendChild(element36);
    element11.appendChild(element37);
    const _0x11d402 = [element17, element18];
    const _0x308c8c = () => {
      const smartClipOutputMode = normalizeSmartClipOutputMode(this._smartClipOutputMode);
      this._smartClipOutputMode = smartClipOutputMode;
      _0x11d402.forEach(element_33500d => {
        element_33500d.classList.toggle("is-active", element_33500d.dataset.outputMode === smartClipOutputMode);
      });
      const _0x80f27b = smartClipOutputMode === SMART_CLIP_OUTPUT_MODE_KEYFRAMES;
      element26.classList.toggle("is-disabled", _0x80f27b);
      _0x332aee.forEach(element_48ecdb => {
        element_48ecdb.disabled = _0x80f27b;
        element_48ecdb.setAttribute("aria-disabled", _0x80f27b ? "true" : "false");
      });
      element36.textContent = _0x80f27b ? videoClipText("smartPanel.hintKeyframes") : videoClipText("smartPanel.hintDefault");
      const _smartClipMode = this._smartClipMode || "stable";
      [element23, element24, element25].forEach(element_375634 => {
        if (!element_375634) {
          return;
        }
        if (element_375634.dataset.mode === _smartClipMode) {
          element_375634.classList.add("is-active");
        } else {
          element_375634.classList.remove("is-active");
        }
      });
      const smartClipFps = normalizeSmartClipFps(this._smartClipFps);
      this._smartClipFps = smartClipFps;
      _0x332aee.forEach(element_3077c9 => {
        element_3077c9.classList.toggle("is-active", Number(element_3077c9.dataset.fps) === smartClipFps);
      });
      const smartClipMaxSegments = normalizeSmartClipMaxSegments(this._smartClipMaxSegments);
      this._smartClipMaxSegments = smartClipMaxSegments;
      element34.textContent = String(smartClipMaxSegments);
      element34.setAttribute("aria-valuenow", String(smartClipMaxSegments));
    };
    _0x308c8c();
    const _0x5527f8 = () => {
      if (!this._smartClipMaxSegmentDrag) {
        return;
      }
      this._smartClipMaxSegmentDrag.el?.classList?.remove("is-dragging");
      this._smartClipMaxSegmentDrag.doc?.removeEventListener?.("mousemove", this._onSmartClipMaxSegmentDragMove);
      this._smartClipMaxSegmentDrag.doc?.removeEventListener?.("mouseup", this._onSmartClipMaxSegmentDragUp);
      this._smartClipMaxSegmentDrag = null;
    };
    const _0x4f4ac6 = _0x138035 => {
      this._smartClipMaxSegments = normalizeSmartClipMaxSegments(_0x138035);
      _0x308c8c();
    };
    const _0x535c12 = () => {
      if (!element34?.isConnected) {
        return;
      }
      const smartClipMaxSegments = normalizeSmartClipMaxSegments(this._smartClipMaxSegments);
      const element40 = document.createElement("input");
      element40.className = "rh-stepper-input v2-video-clip-maxseg-input";
      element40.type = "number";
      element40.min = String(SMART_CLIP_MIN_SEGMENTS);
      element40.max = String(SMART_CLIP_MAX_SEGMENTS);
      element40.step = "1";
      element40.value = String(smartClipMaxSegments);
      let _0x20b7e3 = false;
      const _0x35caff = _0x35cb68 => {
        if (_0x20b7e3) {
          return;
        }
        _0x20b7e3 = true;
        _0x4f4ac6(_0x35cb68 ? element40.value : smartClipMaxSegments);
        element40.replaceWith(element34);
        _0x308c8c();
      };
      element40.addEventListener("click", event_5b9327 => event_5b9327.stopPropagation());
      element40.addEventListener("mousedown", event_578985 => event_578985.stopPropagation());
      element40.addEventListener("keydown", event_38f021 => {
        event_38f021.stopPropagation();
        if (event_38f021.key === "Enter") {
          _0x35caff(true);
        }
        if (event_38f021.key === "Escape") {
          _0x35caff(false);
        }
      });
      element40.addEventListener("blur", () => _0x35caff(true));
      element34.replaceWith(element40);
      element40.focus();
      element40.select();
    };
    this._onSmartClipMaxSegmentDragMove = event_4a039f => {
      const _smartClipMaxSegmentDrag = this._smartClipMaxSegmentDrag;
      if (!_smartClipMaxSegmentDrag) {
        return;
      }
      const _0x25783c = event_4a039f.clientX - _smartClipMaxSegmentDrag.x;
      const _0x2a7182 = Math.trunc(_0x25783c / 6);
      const smartClipMaxSegments = normalizeSmartClipMaxSegments(_smartClipMaxSegmentDrag.base + _0x2a7182);
      if (smartClipMaxSegments !== _smartClipMaxSegmentDrag.last) {
        _smartClipMaxSegmentDrag.moved = true;
        _smartClipMaxSegmentDrag.last = smartClipMaxSegments;
        _0x4f4ac6(smartClipMaxSegments);
      }
    };
    this._onSmartClipMaxSegmentDragUp = () => {
      const _smartClipMaxSegmentDrag = this._smartClipMaxSegmentDrag;
      if (!_smartClipMaxSegmentDrag) {
        return;
      }
      _0x5527f8();
      if (_smartClipMaxSegmentDrag.moved) {
        this._suppressSmartClipMaxSegmentClick = true;
        _0x4f4ac6(_smartClipMaxSegmentDrag.last);
      }
    };
    const _0x162e08 = () => {
      element11.classList.remove("is-open");
      if (this._onSmartClipDocDown) {
        document.removeEventListener("pointerdown", this._onSmartClipDocDown, true);
        this._onSmartClipDocDown = null;
      }
    };
    const _0x37d7aa = () => {
      if (element9.dataset.loading === "true") {
        return;
      }
      _0x308c8c();
      element11.classList.add("is-open");
      if (!this._onSmartClipDocDown) {
        this._onSmartClipDocDown = _0x42c842 => {
          if (!this.active) {
            return;
          }
          const target = _0x42c842?.target;
          if (!target) {
            return;
          }
          if (element8.contains(target)) {
            return;
          }
          _0x162e08();
        };
        document.addEventListener("pointerdown", this._onSmartClipDocDown, true);
      }
    };
    const _0x35782b = () => {
      if (element11.classList.contains("is-open")) {
        _0x162e08();
      } else {
        _0x37d7aa();
      }
    };
    const _0xd02d31 = _0x44a35b => {
      this._smartClipMode = _0x44a35b;
      _0x308c8c();
    };
    const _0x2be254 = _0x357f73 => {
      this._smartClipOutputMode = normalizeSmartClipOutputMode(_0x357f73);
      _0x308c8c();
    };
    const _0x2de5b7 = _0x1adeb5 => {
      this._smartClipFps = normalizeSmartClipFps(_0x1adeb5);
      _0x308c8c();
    };
    _0x11d402.forEach(_0x5056cc => {
      _0x5056cc.onclick = event_4f4cb4 => {
        event_4f4cb4.stopPropagation();
        _0x2be254(_0x5056cc.dataset.outputMode);
      };
    });
    [element23, element24, element25].forEach(_0x107dde => {
      _0x107dde.onclick = event_83a896 => {
        event_83a896.stopPropagation();
        _0xd02d31(_0x107dde.dataset.mode || "stable");
      };
    });
    _0x332aee.forEach(_0x1c7439 => {
      _0x1c7439.onclick = event_4bf63e => {
        event_4bf63e.stopPropagation();
        _0x2de5b7(_0x1c7439.dataset.fps);
      };
    });
    element34.onmousedown = event => {
      if (event.button !== 0) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const element_568e53 = document;
      const smartClipMaxSegments = normalizeSmartClipMaxSegments(this._smartClipMaxSegments);
      _0x5527f8();
      this._smartClipMaxSegmentDrag = {
        x: event.clientX,
        base: smartClipMaxSegments,
        last: smartClipMaxSegments,
        moved: false,
        el: element34,
        doc: element_568e53
      };
      element34.classList.add("is-dragging");
      element_568e53.addEventListener("mousemove", this._onSmartClipMaxSegmentDragMove);
      element_568e53.addEventListener("mouseup", this._onSmartClipMaxSegmentDragUp);
    };
    element34.onclick = event_3e9c4b => {
      event_3e9c4b.stopPropagation();
      if (this._suppressSmartClipMaxSegmentClick) {
        this._suppressSmartClipMaxSegmentClick = false;
        return;
      }
      _0x535c12();
    };
    element34.onkeydown = event => {
      event.stopPropagation();
      if (event.key === "Enter" || event.key === " ") {
        event.preventDefault();
        _0x535c12();
        return;
      }
      if (event.key === "ArrowRight" || event.key === "ArrowUp") {
        event.preventDefault();
        _0x4f4ac6(Number(this._smartClipMaxSegments) + 1);
        return;
      }
      if (event.key === "ArrowLeft" || event.key === "ArrowDown") {
        event.preventDefault();
        _0x4f4ac6(Number(this._smartClipMaxSegments) - 1);
      }
    };
    element38.onclick = event_102379 => {
      event_102379.stopPropagation();
      _0x162e08();
    };
    const _0x1fc32d = async ({
      mode: _0x17aba7,
      maxSegments: _0x2e89e9,
      fps: _0x318c1c,
      outputMode: _0x136f4e
    }) => {
      const smartClipOutputMode = normalizeSmartClipOutputMode(_0x136f4e);
      const _0x36ae7c = smartClipOutputMode === SMART_CLIP_OUTPUT_MODE_KEYFRAMES;
      element9.dataset.loading = "true";
      element9.disabled = true;
      element9.innerHTML = _0x3d07ef + " " + escapeClipHelperHtml(videoClipText("smartClip.preparing"));
      window.showToast?.(_0x36ae7c ? videoClipText("smartClip.startedKeyframes") : videoClipText("smartClip.startedSegments"), "info");
      try {
        const _0x377cab = await runSmartClipFromVideoNode({
          nodeId: this.anchorNodeId,
          options: {
            mode: _0x17aba7,
            maxSegments: _0x2e89e9,
            fps: _0x318c1c,
            outputMode: smartClipOutputMode
          },
          shouldContinue: () => this.active,
          onProgress: _0x17becb => {
            if (!element9?.isConnected || !_0x17becb?.text) {
              return;
            }
            element9.innerHTML = _0x3d07ef + " " + _0x17becb.text;
          }
        });
        if (!_0x377cab?.ok) {
          window.showToast?.(_0x377cab?.reason === "no-segments" ? videoClipText("smartClip.noSegments") : _0x36ae7c ? videoClipText("smartClip.noKeyframes") : videoClipText("smartClip.noResults"), _0x377cab?.reason === "no-segments" ? "info" : "error");
          return;
        }
        window.showToast?.(_0x36ae7c ? videoClipText("smartClip.completeKeyframes", {
          count: _0x377cab.nodeIds.length
        }) : videoClipText("smartClip.completeSegments", {
          count: _0x377cab.nodeIds.length
        }), "success");
        this.exit({
          silent: true
        });
      } catch (error_53480b) {
        const _0x5baa92 = error_53480b instanceof Error ? error_53480b.message : String(error_53480b || videoClipText("errors.smartClipFailed"));
        window.showToast?.(videoClipText("smartClip.failedWithError", {
          error: _0x5baa92
        }), "error");
      } finally {
        _0x162e08();
        if (element9 && element9.isConnected) {
          element9.dataset.loading = "false";
          element9.disabled = false;
          element9.innerHTML = _0x25d043 + " " + _0x5664dc();
        }
      }
    };
    element39.onclick = async event_1e070b => {
      event_1e070b.stopPropagation();
      _0x162e08();
      const _smartClipMode = this._smartClipMode || "stable";
      const smartClipMaxSegments = normalizeSmartClipMaxSegments(this._smartClipMaxSegments);
      const smartClipFps = normalizeSmartClipFps(this._smartClipFps);
      const smartClipOutputMode = normalizeSmartClipOutputMode(this._smartClipOutputMode);
      await _0x1fc32d({
        mode: _smartClipMode,
        maxSegments: smartClipMaxSegments,
        fps: smartClipFps,
        outputMode: smartClipOutputMode
      });
    };
    element9.onclick = event_58e3f8 => {
      event_58e3f8.stopPropagation();
      _0x35782b();
    };
    element10.onclick = async event_5e139 => {
      event_5e139.stopPropagation();
      _0x162e08();
      if (element10.dataset.loading === "true") {
        return;
      }
      element10.dataset.loading = "true";
      element10.disabled = true;
      element10.innerHTML = _0x3d07ef;
      try {
        const videoEl = this.videoEl || this._getVideoEl();
        await extractCurrentVideoFrameToImageNode({
          videoEl: videoEl,
          anchorNodeId: this.anchorNodeId,
          fallbackDurationSec: this._readDurationSec(videoEl) || this.durationSec,
          logPrefix: "[VideoClipController]"
        });
      } finally {
        if (element10 && element10.isConnected) {
          element10.dataset.loading = "false";
          element10.disabled = false;
          element10.innerHTML = _0x14d455;
        }
      }
    };
    element8.appendChild(element9);
    element8.appendChild(element11);
    element7.appendChild(element8);
    element7.appendChild(element10);
    element5.appendChild(element6);
    if (!this._sourceOptions) {
      element5.appendChild(element7);
    }
    element4.appendChild(element2);
    element4.appendChild(trackEl);
    if (_0x33e100) {
      element4.appendChild(_0x33e100);
    }
    element4.appendChild(element3);
    element.appendChild(element4);
    element.appendChild(element5);
    this.wrapperEl.appendChild(element);
    this.barEl = element;
    this.cancelBtnEl = element2;
    this.reverseBtnEl = _0x33e100;
    this.confirmBtnEl = element3;
    this.trackEl = trackEl;
    this.selectionEl = selectionEl;
    this.leftHandleEl = leftHandleEl;
    this.rightHandleEl = rightHandleEl;
    this.playheadEl = playheadEl;
    this.labelEl = labelEl;
    this.thumbEls = thumbEls;
  },
  _isSourceReverseEditLocked() {
    const _reverseControl = this._reverseControl;
    return Boolean(_reverseControl && (_reverseControl.pending === true || _reverseControl.isReversed !== _reverseControl.materializedIsReversed));
  },
  _renderSourceReverseControl() {
    const _reverseControl = this._reverseControl;
    const reverseBtnEl = this.reverseBtnEl;
    const _0x4be1d1 = this._isSourceReverseEditLocked();
    if (this.barEl) {
      this.barEl.classList.toggle("is-reverse-locked", _0x4be1d1);
      this.barEl.setAttribute("aria-busy", String(_reverseControl?.pending === true));
    }
    if (this.trackEl) {
      this.trackEl.setAttribute("aria-disabled", String(_0x4be1d1));
    }
    if (!_reverseControl || !reverseBtnEl) {
      return;
    }
    const mediaClipReverseControlState = resolveMediaClipReverseControlState(_reverseControl);
    const _0x334819 = this.confirmBtnEl?.dataset?.loading === "true";
    reverseBtnEl.classList.toggle("is-active", mediaClipReverseControlState.isReversed);
    reverseBtnEl.classList.toggle("is-loading", mediaClipReverseControlState.pending);
    reverseBtnEl.disabled = mediaClipReverseControlState.pending || _0x334819;
    reverseBtnEl.dataset.tooltip = mediaClipReverseControlState.label;
    reverseBtnEl.title = mediaClipReverseControlState.label;
    reverseBtnEl.setAttribute("aria-label", mediaClipReverseControlState.label);
    reverseBtnEl.setAttribute("aria-pressed", mediaClipReverseControlState.ariaPressed);
    reverseBtnEl.setAttribute("aria-busy", mediaClipReverseControlState.ariaBusy);
  },
  async _replaceSourceAfterReverse(_0x5aa4fc = {}) {
    const _sourceOptions = this._sourceOptions;
    if (!_sourceOptions) {
      throw new Error("当前裁剪视频源已失效");
    }
    const _0x247868 = String(_0x5aa4fc.sourceLocalPath || "").trim();
    const _0xb6905b = localPathToUrl(_0x247868) || String(_0x5aa4fc.sourceUrl || "").trim();
    if (!_0xb6905b) {
      throw new Error("倒放完成后未返回可用的视频源");
    }
    const _0x3ffde4 = Number(this.durationSec) || 0;
    const _0x554ffc = {
      startSec: this.startSec,
      endSec: this.endSec
    };
    const _0x21c1a9 = mirrorMediaClipRange({
      startSec: this.startSec,
      endSec: this.endSec,
      durationSec: _0x3ffde4
    });
    this.startSec = _0x21c1a9.startSec;
    this.endSec = _0x21c1a9.endSec;
    if (this.videoEl) {
      if (this._onLoadedMeta) {
        this.videoEl.removeEventListener("loadedmetadata", this._onLoadedMeta);
      }
      if (this._onDurationChange) {
        this.videoEl.removeEventListener("durationchange", this._onDurationChange);
      }
    }
    this._onLoadedMeta = null;
    this._onDurationChange = null;
    this._sourceOptions = {
      ..._sourceOptions,
      sourceLocalPath: _0x247868,
      sourceUrl: _0xb6905b,
      durationSec: _0x3ffde4,
      ...(_0x5aa4fc.posterUrl ? {
        posterUrl: String(_0x5aa4fc.posterUrl).trim()
      } : {}),
      sourceData: {
        ...(_sourceOptions.sourceData || {}),
        localPath: _0x247868,
        videoDuration: _0x3ffde4
      }
    };
    try {
      await this._syncDurationAndDefaults();
    } catch (error_f2fd1b) {
      this._sourceOptions = _sourceOptions;
      this.startSec = _0x554ffc.startSec;
      this.endSec = _0x554ffc.endSec;
      if (this.active) {
        try {
          await this._syncDurationAndDefaults();
        } catch (error_11850d) {}
      }
      throw error_f2fd1b;
    }
    if (!this.active) {
      return false;
    }
    const videoEl = this.videoEl || this._getVideoEl();
    if (videoEl) {
      try {
        videoEl.currentTime = this.startSec;
      } catch (error_136cdf) {}
    }
    this._render();
    return true;
  },
  async _toggleSourceReverse() {
    const _reverseControl = this._reverseControl;
    if (!this.active || !_reverseControl || _reverseControl.pending === true || this.confirmBtnEl?.dataset?.loading === "true") {
      return false;
    }
    const _0x13102f = ++this._reverseRequestToken;
    const _0x1351f8 = {
      isReversed: _reverseControl.isReversed,
      materializedIsReversed: _reverseControl.materializedIsReversed
    };
    const _0x4581e8 = !_reverseControl.isReversed;
    let _0x1a301c = false;
    this._pauseRangePlaybackForRangeEdit();
    _reverseControl.isReversed = _0x4581e8;
    _reverseControl.pending = true;
    this._render();
    try {
      const _0x4e9c86 = await _reverseControl.onChange(_0x4581e8);
      if (!this.active || _0x13102f !== this._reverseRequestToken || _reverseControl !== this._reverseControl) {
        return false;
      }
      _0x1a301c = true;
      const _0x23cdbc = typeof _0x4e9c86?.isReversed === "boolean" ? _0x4e9c86.isReversed : _0x4581e8;
      const _0x1239db = typeof _0x4e9c86?.materializedIsReversed === "boolean" ? _0x4e9c86.materializedIsReversed : _0x4e9c86?.ok === false ? _0x1351f8.materializedIsReversed : _0x23cdbc;
      _reverseControl.isReversed = _0x23cdbc;
      if (_0x4e9c86?.ok === false) {
        _reverseControl.materializedIsReversed = _0x1351f8.materializedIsReversed;
        if (!_0x4e9c86?.suppressToast && _0x4e9c86?.error) {
          window.showToast?.(String(_0x4e9c86.error), "error");
        }
        return false;
      }
      if (_0x23cdbc !== _0x1239db) {
        _reverseControl.materializedIsReversed = _0x1239db;
        return false;
      }
      if (_0x1239db !== _0x1351f8.materializedIsReversed) {
        await this._replaceSourceAfterReverse(_0x4e9c86);
      }
      _reverseControl.materializedIsReversed = _0x1239db;
      return true;
    } catch (error_424d8c) {
      if (this.active && _0x13102f === this._reverseRequestToken && _reverseControl === this._reverseControl) {
        if (!_0x1a301c) {
          _reverseControl.isReversed = _0x1351f8.isReversed;
        }
        _reverseControl.materializedIsReversed = _0x1351f8.materializedIsReversed;
        window.showToast?.(error_424d8c?.message || "视频倒放失败，请重试。", "error");
      }
      return false;
    } finally {
      if (this.active && _0x13102f === this._reverseRequestToken && _reverseControl === this._reverseControl) {
        _reverseControl.pending = false;
        this._render();
      }
    }
  },
  _bindEvents() {
    if (!this.barEl) {
      return;
    }
    const videoClipSelectionBodyCursor = resolveVideoClipSelectionBodyCursor(this._sourceOptions?.selectionBodyCursor);
    if (this.selectionEl) {
      this.selectionEl.style.cursor = videoClipSelectionBodyCursor;
    }
    this.cancelBtnEl?.addEventListener("click", event_5b8166 => {
      event_5b8166.stopPropagation();
      this.exit();
    });
    this.confirmBtnEl?.addEventListener("click", event_54c443 => {
      event_54c443.stopPropagation();
      this._confirm();
    });
    this.reverseBtnEl?.addEventListener("click", event_5b2f6b => {
      event_5b2f6b.stopPropagation();
      this._toggleSourceReverse();
    });
    const _0x3243d6 = event_aa5a0f => {
      if (!this.trackEl || !this.active || this._dragMode || this._isSourceReverseEditLocked()) {
        return;
      }
      const clientX = event_aa5a0f.clientX;
      const boundingClientRect = this.selectionEl.getBoundingClientRect();
      const _0x24debd = 20;
      const _0x520052 = Math.abs(clientX - boundingClientRect.left) < _0x24debd;
      const _0x20a5dd = Math.abs(clientX - boundingClientRect.right) < _0x24debd;
      if (_0x520052) {
        this.leftHandleEl.classList.add("hover-active");
        this.rightHandleEl.classList.remove("hover-active");
        this.selectionEl.style.cursor = "var(--resize-ew-cursor)";
      } else if (_0x20a5dd) {
        this.rightHandleEl.classList.add("hover-active");
        this.leftHandleEl.classList.remove("hover-active");
        this.selectionEl.style.cursor = "var(--resize-ew-cursor)";
      } else {
        this.leftHandleEl.classList.remove("hover-active");
        this.rightHandleEl.classList.remove("hover-active");
        this.selectionEl.style.cursor = videoClipSelectionBodyCursor;
      }
    };
    this.trackEl?.addEventListener("pointermove", _0x3243d6);
    const _0xe68a48 = 30;
    const _0x8c18be = _0x3843d8 => Number(_0x3843d8 || 1) / _0xe68a48 * 1;
    const _0x3c4825 = () => {
      const durationSec = this.durationSec;
      if (!Number.isFinite(durationSec) || durationSec <= 0) {
        return 0.1;
      }
      return Math.min(0.1, durationSec);
    };
    const _0x5a0c73 = (_0x57d589, _0x129ebb, _0x22ad1a) => Math.max(_0x129ebb, Math.min(_0x22ad1a, _0x57d589));
    const _0x5c47d5 = _0x5a3482 => {
      if (!this.trackEl || !this.active) {
        return;
      }
      const durationSec = this.durationSec;
      if (!Number.isFinite(durationSec) || durationSec <= 0) {
        return;
      }
      const videoEl = this.videoEl || this._getVideoEl();
      if (!videoEl) {
        return;
      }
      const boundingClientRect = this.trackEl.getBoundingClientRect();
      if (!boundingClientRect.width) {
        return;
      }
      const _0x2a4948 = _0x5a3482 - boundingClientRect.left;
      const _0x1faf1b = _0x5a0c73(_0x2a4948 / boundingClientRect.width, 0, 1);
      const _0x20015a = _0x1faf1b * durationSec;
      const _0x2247c8 = Math.max(0, durationSec - 0.001);
      const _0x4cbb4a = _0x5a0c73(_0x20015a, 0, _0x2247c8);
      this._pauseRangePlaybackForRangeEdit(videoEl);
      this._pendingPlaybackStartSec = _0x4cbb4a;
      try {
        videoEl.currentTime = _0x4cbb4a;
      } catch (error_1264ed) {}
      this._renderPlayhead();
    };
    const _0x4123bc = () => {
      const videoEl = this.videoEl || this._getVideoEl();
      if (!videoEl) {
        return;
      }
      if (!videoEl.paused) {
        return;
      }
      const _0x4f2bc7 = Number(videoEl.currentTime) || 0;
      if (_0x4f2bc7 >= this.startSec && _0x4f2bc7 <= this.endSec) {
        return;
      }
      try {
        videoEl.currentTime = this.startSec;
      } catch (error_2f3d7e) {}
    };
    const _0x991833 = (_0x338548, _0x4043c2) => {
      const durationSec = this.durationSec;
      if (!Number.isFinite(durationSec) || durationSec <= 0) {
        return;
      }
      const _0x47e874 = this._pauseRangePlaybackForRangeEdit();
      const _0x1bad33 = _0x8c18be(_0x4043c2) * (_0x338548 >= 0 ? 1 : -1);
      const _0x1a85ca = _0x3c4825();
      const _0x483f6a = Math.max(_0x1a85ca, this.endSec - this.startSec);
      let _0x1bfbc1 = this.startSec + _0x1bad33;
      let _0x1f70f7 = this.endSec + _0x1bad33;
      if (_0x1bfbc1 < 0) {
        _0x1bfbc1 = 0;
        _0x1f70f7 = _0x483f6a;
      }
      if (_0x1f70f7 > durationSec) {
        _0x1f70f7 = durationSec;
        _0x1bfbc1 = Math.max(0, durationSec - _0x483f6a);
      }
      this.startSec = _0x1bfbc1;
      this.endSec = _0x1f70f7;
      if (_0x47e874) {
        try {
          _0x47e874.currentTime = _0x1bfbc1;
        } catch (error_14b6da) {}
      } else {
        _0x4123bc();
      }
      this._render();
    };
    const _0x138dbf = _0x47fd61 => {
      const durationSec = this.durationSec;
      if (!Number.isFinite(durationSec) || durationSec <= 0) {
        return;
      }
      const _0x2665a9 = this._pauseRangePlaybackForRangeEdit();
      const _0x12f34d = _0x8c18be(1) * (_0x47fd61 >= 0 ? 1 : -1);
      const _0x3ce176 = _0x3c4825();
      const _0x59d7a4 = Math.max(0, this.endSec - _0x3ce176);
      this.startSec = _0x5a0c73(this.startSec + _0x12f34d, 0, _0x59d7a4);
      if (_0x2665a9) {
        try {
          _0x2665a9.currentTime = this.startSec;
        } catch (error_46c872) {}
      }
      this._render();
    };
    const _0x1e0926 = _0x466622 => {
      const durationSec = this.durationSec;
      if (!Number.isFinite(durationSec) || durationSec <= 0) {
        return;
      }
      const _0x3c5642 = this._pauseRangePlaybackForRangeEdit();
      const _0x2547e7 = _0x8c18be(1) * (_0x466622 >= 0 ? 1 : -1);
      const _0x196b3d = _0x3c4825();
      const _0x1efdcb = Math.min(durationSec, this.startSec + _0x196b3d);
      this.endSec = _0x5a0c73(this.endSec + _0x2547e7, _0x1efdcb, durationSec);
      if (_0x3c5642) {
        try {
          _0x3c5642.currentTime = this.endSec;
        } catch (error_5c4184) {}
      }
      this._render();
    };
    const _0x2c27e8 = _0x4b120a => {
      const durationSec = this.durationSec;
      if (!Number.isFinite(durationSec) || durationSec <= 0) {
        return;
      }
      const videoEl = this.videoEl || this._getVideoEl();
      if (!videoEl) {
        return;
      }
      this._pauseRangePlaybackForRangeEdit(videoEl);
      let _0x324567 = Number(videoEl.currentTime) || 0;
      _0x324567 = _0x5a0c73(_0x324567, 0, durationSec);
      const _0x11d24e = _0x3c4825();
      if (_0x4b120a === "in") {
        const _0x316f67 = Math.max(0, this.endSec - _0x11d24e);
        this.startSec = _0x5a0c73(_0x324567, 0, _0x316f67);
      } else {
        const _0x7722d3 = Math.min(durationSec, this.startSec + _0x11d24e);
        this.endSec = _0x5a0c73(_0x324567, _0x7722d3, durationSec);
      }
      this._render();
    };
    const _0x4455bd = event => {
      if (!this.trackEl || !this.active || this._isSourceReverseEditLocked()) {
        return;
      }
      const _0x138c73 = event.target.closest(".v2-video-cliphandle");
      const _0x2db36f = !!event.target.closest(".v2-video-clipselection");
      const boundingClientRect = this.trackEl.getBoundingClientRect();
      if (!boundingClientRect.width) {
        return;
      }
      const clientX = event.clientX;
      const boundingClientRect2 = this.selectionEl.getBoundingClientRect();
      const _0x18d208 = 20;
      const _0x2cddc9 = Math.abs(clientX - boundingClientRect2.left) < _0x18d208;
      const _0x38487a = Math.abs(clientX - boundingClientRect2.right) < _0x18d208;
      if (_0x2cddc9 || _0x138c73 && _0x138c73.dataset.handle === "left") {
        this._dragMode = "left";
        this.leftHandleEl.classList.add("hover-active");
      } else if (_0x38487a || _0x138c73 && _0x138c73.dataset.handle === "right") {
        this._dragMode = "right";
        this.rightHandleEl.classList.add("hover-active");
      } else if (_0x2db36f) {
        this._dragMode = "move";
      } else {
        this._dragMode = "scrub";
      }
      if (this._dragMode === "move") {
        const boundingClientRect3 = this.selectionEl.getBoundingClientRect();
        this._dragOffsetPx = event.clientX - boundingClientRect3.left;
      } else {
        this._dragOffsetPx = 0;
      }
      event.preventDefault();
      event.stopPropagation();
      const _0x67faa4 = Number(event.clientX || 0);
      let _0x5c9b6a = false;
      if (this._dragMode === "scrub") {
        _0x5c47d5(event.clientX);
      } else if (this._dragMode !== "move") {
        this._handleDragAtClientX(event.clientX);
      }
      this._onPointerMove = event2 => {
        if (!this.active || !this.trackEl) {
          return;
        }
        event2.preventDefault();
        event2.stopPropagation();
        const _0x3043bc = Number(event2.clientX || 0);
        if (this._dragMode === "scrub") {
          _0x5c47d5(_0x3043bc);
          return;
        }
        if (this._dragMode === "move") {
          if (!_0x5c9b6a && Math.abs(_0x3043bc - _0x67faa4) <= 2) {
            return;
          }
          _0x5c9b6a = true;
        }
        this._handleDragAtClientX(_0x3043bc);
      };
      this._onPointerUp = event2 => {
        if (!this.active) {
          return;
        }
        event2.preventDefault();
        event2.stopPropagation();
        const _dragMode = this._dragMode;
        const shouldVideoClipSelectionPointerUpSeek2 = shouldVideoClipSelectionPointerUpSeek(_dragMode, _0x5c9b6a);
        const _0xc8da2a = Number.isFinite(Number(event2.clientX)) ? Number(event2.clientX) : _0x67faa4;
        window.removeEventListener("pointermove", this._onPointerMove, true);
        window.removeEventListener("pointerup", this._onPointerUp, true);
        this._dragMode = null;
        this._dragOffsetPx = 0;
        this.leftHandleEl?.classList.remove("hover-active");
        this.rightHandleEl?.classList.remove("hover-active");
        this._onPointerMove = null;
        this._onPointerUp = null;
        if (shouldVideoClipSelectionPointerUpSeek2) {
          _0x5c47d5(_0xc8da2a);
        } else {
          this._render();
        }
      };
      window.addEventListener("pointermove", this._onPointerMove, true);
      window.addEventListener("pointerup", this._onPointerUp, true);
    };
    this.trackEl?.addEventListener("pointerdown", _0x4455bd);
    this.trackEl?.addEventListener("wheel", event_257aee => {
      if (!this.active || this._isSourceReverseEditLocked()) {
        return;
      }
      event_257aee.preventDefault();
      event_257aee.stopPropagation();
      const _0x46b2c8 = Number(event_257aee.deltaX) || 0;
      const _0x532863 = Number(event_257aee.deltaY) || 0;
      const _0x242819 = Math.abs(_0x46b2c8) > Math.abs(_0x532863) ? _0x46b2c8 : _0x532863;
      if (!_0x242819) {
        return;
      }
      const _0x21b81e = _0x242819 > 0 ? 1 : -1;
      if (event_257aee.ctrlKey || event_257aee.metaKey) {
        _0x138dbf(_0x21b81e);
      } else if (event_257aee.altKey) {
        _0x1e0926(_0x21b81e);
      } else {
        const _0x3d8d1e = event_257aee.shiftKey ? 10 : 1;
        _0x991833(_0x21b81e, _0x3d8d1e);
      }
    }, {
      passive: false
    });
    this.selectionEl?.addEventListener("dblclick", event => {
      if (!this.active || this._isSourceReverseEditLocked()) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const durationSec = this.durationSec;
      if (!durationSec || !Number.isFinite(durationSec) || durationSec <= 0) {
        return;
      }
      const boundingClientRect = this.selectionEl.getBoundingClientRect();
      const clientX = event.clientX;
      const _0x2470e7 = 24;
      if (clientX - boundingClientRect.left < _0x2470e7 || boundingClientRect.right - clientX < _0x2470e7) {
        return;
      }
      const _0xceac5d = Math.min(3, durationSec);
      const _0x51bbf9 = (this.startSec + this.endSec) / 2;
      const _0x4b8b7f = Math.max(0, Math.min(durationSec - _0xceac5d, _0x51bbf9 - _0xceac5d / 2));
      const _0x3bf1e6 = this._pauseRangePlaybackForRangeEdit();
      this.startSec = _0x4b8b7f;
      this.endSec = _0x4b8b7f + _0xceac5d;
      if (_0x3bf1e6 && _0x3bf1e6.paused) {
        _0x3bf1e6.currentTime = this.startSec;
      }
      this._render();
    });
    this._onKeyDown = event => {
      if (!this.active) {
        return;
      }
      const target = event.target;
      if (target?.isContentEditable || ["INPUT", "TEXTAREA", "SELECT"].includes(String(target?.tagName || ""))) {
        return;
      }
      if (event.key === "Escape") {
        if (this._sourceOptions?.embedded) {
          this._sourceOptions?.onEscape?.();
          return;
        }
        event.preventDefault();
        this.exit();
        return;
      }
      if (this._isSourceReverseEditLocked()) {
        return;
      }
      if (event.key === " " || event.code === "Space") {
        this._handlePlaybackShortcutKey(event);
        return;
      }
      if (event.key === "i" || event.key === "I") {
        event.preventDefault();
        _0x2c27e8("in");
        return;
      }
      if (event.key === "o" || event.key === "O") {
        event.preventDefault();
        _0x2c27e8("out");
        return;
      }
      if (event.key === "ArrowLeft" || event.key === "ArrowRight") {
        event.preventDefault();
        const _0x1a0ea0 = event.key === "ArrowRight" ? 1 : -1;
        if (event.ctrlKey || event.metaKey) {
          _0x138dbf(_0x1a0ea0);
          return;
        }
        if (event.altKey) {
          _0x1e0926(_0x1a0ea0);
          return;
        }
        const _0x4cfea3 = event.shiftKey ? 10 : 1;
        _0x991833(_0x1a0ea0, _0x4cfea3);
      }
    };
    window.addEventListener("keydown", this._onKeyDown, true);
    if (this._onDocClick) {
      document.removeEventListener("pointerdown", this._onDocClick, true);
      this._onDocClick = null;
    }
    if (!this._sourceOptions?.embedded) {
      this._onDocClick = _0xa7235d => {
        if (!this.active || !this.barEl) {
          return;
        }
        if (this.barEl.contains(_0xa7235d.target)) {
          return;
        }
        this.exit({
          silent: true,
          reason: "dismiss"
        });
      };
      document.addEventListener("pointerdown", this._onDocClick, true);
    }
  },
  _getVideoEl() {
    if (!this.wrapperEl) {
      return null;
    }
    if (this._sourceOptions && this.videoEl) {
      return this.videoEl;
    }
    const _0xe78bcd = this._resolveActiveVideoData();
    this.videoEl = resolveNodeVideoElement(this.wrapperEl, _0xe78bcd?.mainVideoIndex);
    return this.videoEl;
  },
  _getVideoElementSource(_0x3daf1a) {
    return String(_0x3daf1a?.getAttribute?.("src") || _0x3daf1a?.currentSrc || _0x3daf1a?.src || "").trim();
  },
  _setClipMediaKeepAlive(_0x31873d, _0x44e240) {
    if (!_0x31873d?.dataset) {
      return;
    }
    if (_0x44e240) {
      _0x31873d.dataset.desktopMediaKeepAlive = "video-clip";
      return;
    }
    if (_0x31873d.dataset.desktopMediaKeepAlive === "video-clip") {
      delete _0x31873d.dataset.desktopMediaKeepAlive;
    }
  },
  _readDurationSec(_0x16048f) {
    if (!_0x16048f) {
      return 0;
    }
    const _0x2611f3 = Number(_0x16048f.duration);
    if (Number.isFinite(_0x2611f3) && _0x2611f3 > 0) {
      return _0x2611f3;
    }
    const seekable = _0x16048f.seekable;
    if (seekable && seekable.length) {
      const _0x37b5bb = Number(seekable.end(seekable.length - 1));
      if (Number.isFinite(_0x37b5bb) && _0x37b5bb > 0) {
        return _0x37b5bb;
      }
    }
    return 0;
  },
  _resolveKnownDurationSec(_0x75da9) {
    const selectedVideoItem = pickSelectedVideoItem(_0x75da9);
    const positiveNumber = pickPositiveNumber(selectedVideoItem?.videoDuration, selectedVideoItem?.duration, _0x75da9?.videoDuration, _0x75da9?.duration);
    if (positiveNumber > 0) {
      return positiveNumber;
    }
    const positiveNumber2 = pickPositiveNumber(selectedVideoItem?.videoFrameCount, selectedVideoItem?.frameCount, _0x75da9?.videoFrameCount, _0x75da9?.frameCount);
    const positiveNumber3 = pickPositiveNumber(selectedVideoItem?.videoFps, selectedVideoItem?.fps, _0x75da9?.videoFps, _0x75da9?.fps);
    if (positiveNumber2 > 0 && positiveNumber3 > 0) {
      return positiveNumber2 / positiveNumber3;
    } else {
      return 0;
    }
  },
  _resolveActiveVideoData() {
    if (!this._sourceOptions) {
      return AppStoreDefault.getState().nodes?.[this.nodeId] || null;
    }
    const _0x5943fb = this._sourceOptions.sourceData && typeof this._sourceOptions.sourceData === "object" ? this._sourceOptions.sourceData : {};
    return {
      ..._0x5943fb,
      src: this._sourceOptions.sourceUrl,
      videoUrl: this._sourceOptions.sourceUrl,
      localPath: String(this._sourceOptions.sourceLocalPath || _0x5943fb.localPath || ""),
      videoDuration: pickPositiveNumber(this._sourceOptions.durationSec, _0x5943fb.videoDuration, _0x5943fb.duration),
      videoWidth: pickPositiveNumber(this._sourceOptions.videoWidth, _0x5943fb.videoWidth, _0x5943fb.width),
      videoHeight: pickPositiveNumber(this._sourceOptions.videoHeight, _0x5943fb.videoHeight, _0x5943fb.height),
      thumbUrl: String(this._sourceOptions.posterUrl || _0x5943fb.thumbUrl || _0x5943fb.posterUrl || "")
    };
  },
  _resolveActiveVideoSrc() {
    if (this._sourceOptions) {
      return localPathToUrl(this._sourceOptions.sourceLocalPath) || String(this._sourceOptions.sourceUrl || "").trim();
    }
    return this._resolveVideoSrcFromNode(this._resolveActiveVideoData());
  },
  _applyDurationSec(_0x50b4c5) {
    const _0x3b9175 = Number(_0x50b4c5);
    if (!Number.isFinite(_0x3b9175) || _0x3b9175 <= 0) {
      return false;
    }
    this.durationSec = _0x3b9175;
    if (!(this.endSec > this.startSec)) {
      const _0x56b1fc = Math.min(3, _0x3b9175);
      const _0x54503c = Math.max(0, (_0x3b9175 - _0x56b1fc) / 2);
      this.startSec = _0x54503c;
      this.endSec = _0x54503c + _0x56b1fc;
      return true;
    }
    this.startSec = Math.max(0, Math.min(this.startSec, _0x3b9175));
    this.endSec = Math.max(0, Math.min(this.endSec, _0x3b9175));
    if (this.endSec <= this.startSec) {
      const _0x1e63a0 = Math.min(3, _0x3b9175);
      this.startSec = 0;
      this.endSec = _0x1e63a0;
    }
    return true;
  },
  async _applyVideoMetaDurationFallback(_0x51a754, _0x3e868f) {
    const _0x210aae = String(_0x51a754 || "").trim();
    if (!_0x210aae) {
      return;
    }
    try {
      const videoMetaFromServer = await fetchVideoMetaFromServer(_0x210aae);
      if (!this.active || _0x3e868f !== this._sourceToken) {
        return;
      }
      const _0x3e9226 = videoMetaFromServer && typeof videoMetaFromServer === "object" && videoMetaFromServer.data ? videoMetaFromServer.data : videoMetaFromServer;
      const positiveNumber = pickPositiveNumber(_0x3e9226?.duration, _0x3e9226?.videoDuration, _0x3e9226?.format?.duration, _0x3e9226?.stream?.duration);
      if (this._applyDurationSec(positiveNumber)) {
        this._render();
        this._startPlayheadLoop();
      }
    } catch (error_1ff87e) {}
  },
  async _syncDurationAndDefaults() {
    const _0x4ea1e4 = this._resolveActiveVideoData();
    const _0xe71d96 = this._resolveActiveVideoSrc();
    const _0x4fcb51 = String(_0xe71d96 || "").trim();
    const _0xbc1bcf = ++this._sourceToken;
    this.videoEl = this._getVideoEl();
    if (this._applyDurationSec(this._resolveKnownDurationSec(_0x4ea1e4))) {
      this._render();
    }
    if (this.videoEl) {
      const videoEl = this.videoEl;
      const _sourceOptions = this._sourceOptions;
      const _0x1b71db = () => this.active && _0xbc1bcf === this._sourceToken && this.videoEl === videoEl && this._sourceOptions === _sourceOptions;
      const _0x310b22 = String(this.videoEl.dataset?.videoClipSourceUrl || "").trim();
      this._setClipMediaKeepAlive(this.videoEl, true);
      try {
        this.videoEl.pause();
      } catch (error_5c9a75) {}
      try {
        this.videoEl.loop = false;
      } catch (error_3b7146) {}
      if (_0x4fcb51 && _0x310b22 !== _0x4fcb51) {
        await attachDesktopMediaPlaybackSource(this.videoEl, _0x4fcb51, {
          shouldAssign: _0x1b71db
        });
        if (!_0x1b71db()) {
          return;
        }
        if (!this._getVideoElementSource(this.videoEl)) {
          this.videoEl.preload = "metadata";
          this.videoEl.src = _0x4fcb51;
          try {
            this.videoEl.load?.();
          } catch (error_5a390a) {}
        }
        if (this.videoEl.dataset) {
          this.videoEl.dataset.videoClipSourceUrl = _0x4fcb51;
        }
      }
    }
    const _0x4635cb = this._readDurationSec(this.videoEl);
    if (this._applyDurationSec(_0x4635cb)) {
      this._render();
    } else if (!(this.durationSec > 0) && _0x4fcb51) {
      this._applyVideoMetaDurationFallback(_0x4fcb51, _0xbc1bcf);
    }
    if (this.videoEl) {
      this._onLoadedMeta = () => {
        if (!this.active) {
          return;
        }
        const _0x3cb84a = this._readDurationSec(this.videoEl);
        this._applyDurationSec(_0x3cb84a, this.videoEl);
        this._render();
      };
      this._onDurationChange = () => {
        if (!this.active) {
          return;
        }
        const _0x1d0585 = this._readDurationSec(this.videoEl);
        this._applyDurationSec(_0x1d0585, this.videoEl);
        this._render();
      };
      this.videoEl.addEventListener("loadedmetadata", this._onLoadedMeta, {
        once: true
      });
      this.videoEl.addEventListener("durationchange", this._onDurationChange);
    }
    this._renderThumbs();
    this._startPlayheadLoop();
  },
  _startPlayheadLoop() {
    if (this._playheadRaf) {
      cancelAnimationFrame(this._playheadRaf);
    }
    const _0x22f277 = () => {
      if (!this.active) {
        return;
      }
      this._renderPlayhead();
      this._playheadRaf = requestAnimationFrame(_0x22f277);
    };
    this._playheadRaf = requestAnimationFrame(_0x22f277);
  },
  _renderPlayhead() {
    if (!this.playheadEl || !this.trackEl) {
      return;
    }
    const durationSec = this.durationSec;
    if (!Number.isFinite(durationSec) || durationSec <= 0) {
      this.playheadEl.style.display = "none";
      return;
    }
    const videoEl = this.videoEl || this._getVideoEl();
    if (!videoEl) {
      this.playheadEl.style.display = "none";
      return;
    }
    let _0xd5213 = Number(videoEl.currentTime) || 0;
    const _0xa1093c = Number(this._pendingPlaybackStartSec);
    if (videoEl.paused && videoEl.seeking && this._pendingPlaybackStartSec !== null && Number.isFinite(_0xa1093c)) {
      _0xd5213 = _0xa1093c;
    }
    if (_0xd5213 < this.startSec || _0xd5213 > this.endSec) {
      if (!videoEl.paused && !videoEl.seeking && this._rangeLoopSeekPending !== true) {
        this._rangeLoopSeekPending = true;
        try {
          videoEl.currentTime = this.startSec;
        } catch (error_5143b2) {}
        _0xd5213 = this.startSec;
      }
    } else if (!videoEl.seeking) {
      this._rangeLoopSeekPending = false;
    }
    const _0x98675 = Math.max(0, Math.min(1, _0xd5213 / durationSec));
    this.playheadEl.style.display = "block";
    this.playheadEl.style.left = _0x98675 * 100 + "%";
  },
  _handlePlaybackShortcutKey(event) {
    if (!this.active || this._isSourceReverseEditLocked()) {
      return false;
    }
    if (event?.key !== " " && event?.code !== "Space") {
      return false;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    if (!event.repeat) {
      this._togglePlayRange();
    }
    return true;
  },
  _pauseRangePlaybackForRangeEdit(_0x1ff051 = this.videoEl || this._getVideoEl()) {
    this._rangePlaybackSeq += 1;
    this._rangeLoopSeekPending = false;
    this._pendingPlaybackStartSec = null;
    if (!_0x1ff051) {
      return null;
    }
    try {
      if (!_0x1ff051.paused) {
        _0x1ff051.pause();
      }
    } catch (error_59dd85) {}
    return _0x1ff051;
  },
  async _togglePlayRange() {
    if (this._isSourceReverseEditLocked()) {
      return false;
    }
    const _0x469e2c = ++this._rangePlaybackSeq;
    const _0x3bfe7f = this._getVideoEl();
    if (!_0x3bfe7f) {
      return false;
    }
    await this._ensureVideoPlaybackSource(_0x3bfe7f);
    if (!this.active || _0x469e2c !== this._rangePlaybackSeq) {
      return false;
    }
    let _0x46204a = Number(this.durationSec);
    if (!Number.isFinite(_0x46204a) || _0x46204a <= 0) {
      _0x46204a = this._readDurationSec(_0x3bfe7f);
      if (!Number.isFinite(_0x46204a) || _0x46204a <= 0) {
        return false;
      }
      if (this._applyDurationSec(_0x46204a)) {
        this._render();
      }
    }
    try {
      if (!_0x3bfe7f.paused) {
        _0x3bfe7f.pause();
        this._pendingPlaybackStartSec = null;
        this._renderPlayhead();
        return true;
      }
    } catch (error_2bcd4d) {}
    const _0xd5b819 = Math.max(0, Math.min(this.startSec, _0x46204a));
    const _0x3d1feb = Math.max(_0xd5b819, Math.min(this.endSec, _0x46204a));
    if (!(_0x3d1feb > _0xd5b819)) {
      return false;
    }
    const _0x3337cb = Number(_0x3bfe7f.currentTime) || 0;
    const _pendingPlaybackStartSec = this._pendingPlaybackStartSec;
    const _0x4288d7 = Number(_pendingPlaybackStartSec);
    const isFinite = _pendingPlaybackStartSec !== null && _pendingPlaybackStartSec !== undefined && Number.isFinite(_0x4288d7) && _0x4288d7 >= _0xd5b819 && _0x4288d7 < _0x3d1feb;
    const _0x582ca1 = isFinite ? _0x4288d7 : _0xd5b819;
    if (isFinite || _0x3337cb < _0xd5b819 || _0x3337cb >= _0x3d1feb) {
      await this._seekVideoForRangePlayback(_0x3bfe7f, _0x582ca1);
    }
    if (!this.active || _0x469e2c !== this._rangePlaybackSeq) {
      return false;
    }
    if (this._pendingPlaybackStartSec === _pendingPlaybackStartSec) {
      this._pendingPlaybackStartSec = null;
    }
    const _0xecfa93 = await playVideoWithRecovery(_0x3bfe7f, {
      label: "video-clip:" + (this.nodeId || "unknown") + ":range",
      ensureSrc: () => this._ensureVideoPlaybackSource(_0x3bfe7f),
      minBufferAhead: 0.5,
      readyTimeoutMs: 500,
      recoveryDebounceMs: 150,
      recoveryCooldownMs: 500,
      shouldRecover: _0x510fd9 => this.active === true && this.videoEl === _0x510fd9 && _0x510fd9?.isConnected !== false && !_0x510fd9?.paused,
      shouldContinue: () => this.active === true && _0x469e2c === this._rangePlaybackSeq && this.videoEl === _0x3bfe7f
    });
    if (_0xecfa93) {
      this._rangeLoopSeekPending = false;
      this._renderPlayhead();
    }
    return _0xecfa93;
  },
  async _ensureVideoPlaybackSource(_0x30e234 = this.videoEl) {
    if (!_0x30e234) {
      return false;
    }
    if (this._getVideoElementSource(_0x30e234)) {
      if (_0x30e234.preload !== "auto") {
        _0x30e234.preload = "auto";
      }
      return true;
    }
    const _0x1a6b38 = String(this._resolveActiveVideoSrc() || "").trim();
    if (!_0x1a6b38) {
      return false;
    }
    await attachDesktopMediaPlaybackSource(_0x30e234, _0x1a6b38, {
      preload: "auto"
    });
    if (_0x30e234.dataset) {
      _0x30e234.dataset.videoClipSourceUrl = _0x1a6b38;
    }
    return !!this._getVideoElementSource(_0x30e234);
  },
  async _seekVideoForRangePlayback(_0x38c724, _0x302be7) {
    if (!_0x38c724) {
      return false;
    }
    const _0x547c49 = Math.max(0, Number(_0x302be7) || 0);
    const _0x201666 = Number(_0x38c724.currentTime || 0);
    if (Math.abs(_0x201666 - _0x547c49) <= VIDEO_CLIP_SEEK_EPSILON_SEC && Number(_0x38c724.readyState || 0) >= 2 && !_0x38c724.seeking) {
      return true;
    }
    this._rangeLoopSeekPending = true;
    try {
      _0x38c724.currentTime = _0x547c49;
    } catch (error_4a8ee0) {}
    await this._waitForRangePlaybackSeek(_0x38c724);
    this._rangeLoopSeekPending = false;
    return true;
  },
  _waitForRangePlaybackSeek(element_32f75b) {
    if (!element_32f75b || Number(element_32f75b.readyState || 0) >= 2 && !element_32f75b.seeking) {
      return Promise.resolve(true);
    }
    return new Promise(_0x2b766d => {
      let _0x3a4f10 = false;
      const _0x32cd00 = ["seeked", "canplay", "canplaythrough", "loadeddata", "timeupdate"];
      const _0x53f856 = () => {
        if (_0x3a4f10) {
          return;
        }
        _0x3a4f10 = true;
        clearTimeout(_0x198111);
        _0x32cd00.forEach(_0x36f76c => element_32f75b.removeEventListener?.(_0x36f76c, _0x404cbc));
        element_32f75b.removeEventListener?.("error", _0x404cbc);
        element_32f75b.removeEventListener?.("abort", _0x404cbc);
        _0x2b766d(true);
      };
      const _0x404cbc = () => {
        if (Number(element_32f75b.readyState || 0) >= 2 || !element_32f75b.seeking) {
          _0x53f856();
        }
      };
      const _0x198111 = setTimeout(_0x53f856, VIDEO_CLIP_PLAY_SEEK_TIMEOUT_MS);
      _0x32cd00.forEach(_0x3807aa => element_32f75b.addEventListener?.(_0x3807aa, _0x404cbc));
      element_32f75b.addEventListener?.("error", _0x404cbc);
      element_32f75b.addEventListener?.("abort", _0x404cbc);
    });
  },
  _resolveVideoSrcFromNode(_0x1cb2e8) {
    return resolveVideoClipSourceUrl(_0x1cb2e8);
  },
  async _renderThumbs() {
    const _0x59d93b = ++this._thumbToken;
    const _0x4eb6e3 = Array.isArray(this.thumbEls) ? this.thumbEls : [];
    if (!_0x4eb6e3.length) {
      return;
    }
    const _0x19de93 = this._resolveActiveVideoData();
    const _0x3c7459 = this._resolveActiveVideoSrc();
    const canvasVideoPosterUrl = resolveCanvasVideoPosterUrl(_0x19de93);
    const _0x45ed33 = await renderVideoTimelineThumbnails({
      src: _0x3c7459,
      posterUrl: canvasVideoPosterUrl,
      thumbs: _0x4eb6e3,
      isCurrent: () => this.active && this._thumbToken === _0x59d93b
    });
    if (!this.active || this._thumbToken !== _0x59d93b) {
      return;
    }
    if (this.trackEl?.dataset) {
      this.trackEl.dataset.thumbnailState = _0x45ed33.source;
    }
    if (_0x45ed33.errors.length >= 2 && (_0x45ed33.source === "poster" || _0x45ed33.source === "empty")) {
      console.warn("[VideoClipController] timeline thumbnail extraction fell back:", _0x45ed33.errors.map(_0x4d51ee => _0x4d51ee.message));
    }
  },
  _handleDragAtClientX(_0x118530) {
    if (!this.trackEl || !this.active || this._isSourceReverseEditLocked()) {
      return;
    }
    const durationSec = this.durationSec;
    if (!durationSec || !Number.isFinite(durationSec) || durationSec <= 0) {
      this._render();
      return;
    }
    const boundingClientRect = this.trackEl.getBoundingClientRect();
    if (!boundingClientRect.width) {
      return;
    }
    const _0x4ba8fe = _0x118530 - boundingClientRect.left;
    const _0x5c3708 = Math.max(0, Math.min(1, _0x4ba8fe / boundingClientRect.width));
    const _0x1ce882 = _0x5c3708 * durationSec;
    const _0x3d0f83 = Math.min(0.1, durationSec);
    const _0x3d51b4 = Math.max(_0x3d0f83, this.endSec - this.startSec);
    const _0x134647 = this._dragMode === "left" || this._dragMode === "right" || this._dragMode === "move" || this._dragMode === "set" ? this._pauseRangePlaybackForRangeEdit() : null;
    if (this._dragMode === "left") {
      const _0x117437 = Math.max(0, Math.min(_0x1ce882, this.endSec - _0x3d0f83));
      this.startSec = _0x117437;
      if (_0x134647) {
        try {
          _0x134647.currentTime = _0x117437;
        } catch (error_3a8951) {}
      }
    } else if (this._dragMode === "right") {
      const _0x395ba1 = Math.max(this.startSec + _0x3d0f83, Math.min(durationSec, _0x1ce882));
      this.endSec = _0x395ba1;
    } else if (this._dragMode === "move") {
      const _0x54051b = this.selectionEl.getBoundingClientRect().left - boundingClientRect.left;
      const _0x599066 = _0x118530 - boundingClientRect.left - this._dragOffsetPx;
      const _0x3b60ce = _0x599066 - _0x54051b;
      const _0x540137 = _0x3b60ce / boundingClientRect.width * durationSec;
      const _0xa89e24 = Math.max(0, Math.min(durationSec - _0x3d51b4, this.startSec + _0x540137));
      this.startSec = _0xa89e24;
      this.endSec = _0xa89e24 + _0x3d51b4;
      if (_0x134647) {
        try {
          _0x134647.currentTime = _0xa89e24;
        } catch (error_2a13ce) {}
      }
    } else if (this._dragMode === "set") {
      const _0x178cf3 = Math.min(3, durationSec);
      const _0x17f6c1 = Math.max(0, Math.min(durationSec - _0x178cf3, _0x1ce882 - _0x178cf3 / 2));
      this.startSec = _0x17f6c1;
      this.endSec = _0x17f6c1 + _0x178cf3;
    }
    this._render();
  },
  _render() {
    this._renderSourceReverseControl();
    if (!this.active || !this.trackEl || !this.selectionEl || !this.leftHandleEl || !this.rightHandleEl) {
      return;
    }
    const durationSec = this.durationSec;
    const isFinite = Number.isFinite(durationSec) && durationSec > 0;
    const _0x1d84eb = isFinite ? Math.max(0, Math.min(this.startSec, durationSec)) : 0;
    const _0x5b6e00 = isFinite ? Math.max(0, Math.min(this.endSec, durationSec)) : 0;
    const _0x46a01b = Math.max(0, _0x5b6e00 - _0x1d84eb);
    if (isFinite) {
      const _0x433ad5 = _0x1d84eb / durationSec * 100;
      const _0x57a216 = _0x46a01b / durationSec * 100;
      this.selectionEl.style.left = _0x433ad5 + "%";
      this.selectionEl.style.width = _0x57a216 + "%";
      this.leftHandleEl.style.left = _0x433ad5 + "%";
      this.rightHandleEl.style.left = _0x433ad5 + _0x57a216 + "%";
      if (this.labelEl) {
        this.labelEl.textContent = _0x46a01b.toFixed(2) + "s";
        this.labelEl.style.left = _0x433ad5 + _0x57a216 / 2 + "%";
      }
    } else {
      this.selectionEl.style.left = "0%";
      this.selectionEl.style.width = "0%";
      this.leftHandleEl.style.left = "0%";
      this.rightHandleEl.style.left = "0%";
      if (this.labelEl) {
        this.labelEl.textContent = videoClipText("controls.loading");
        this.labelEl.style.left = "50%";
      }
    }
    this._renderPlayhead();
    if (this.confirmBtnEl) {
      const _0x4f42f6 = isFinite && _0x46a01b >= 0.1 && !this._isSourceReverseEditLocked();
      this.confirmBtnEl.disabled = !_0x4f42f6;
      this.confirmBtnEl.dataset.disabled = _0x4f42f6 ? "false" : "true";
      if (this.confirmBtnEl.dataset.loading !== "true") {
        this.confirmBtnEl.innerHTML = "<svg width=\"24\" height=\"24\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.5\"><polyline points=\"20 6 9 17 4 12\"></polyline></svg>";
      }
    }
    if (isFinite && typeof this._sourceOptions?.onRangeChange === "function") {
      try {
        this._sourceOptions.onRangeChange({
          startSec: _0x1d84eb,
          endSec: _0x5b6e00,
          durationSec: _0x46a01b,
          sourceDurationSec: durationSec,
          transient: Boolean(this._dragMode)
        });
      } catch (error_5b1caa) {}
    }
  },
  setSourceRange(_0x4fcb9, _0x47a625, {
    seek = true
  } = {}) {
    if (!this.active || !this._sourceOptions) {
      return false;
    }
    const _0x249e20 = Number(this.durationSec) || 0;
    if (_0x249e20 <= 0) {
      return false;
    }
    const _0xbe1a97 = Math.max(0, Math.min(_0x249e20, Number(_0x4fcb9) || 0));
    const _0x35d6f6 = Math.max(_0xbe1a97, Math.min(_0x249e20, Number(_0x47a625) || _0x249e20));
    this.startSec = _0xbe1a97;
    this.endSec = _0x35d6f6;
    if (seek) {
      const videoEl = this.videoEl || this._getVideoEl();
      if (videoEl) {
        this._pauseRangePlaybackForRangeEdit(videoEl);
        try {
          videoEl.currentTime = _0xbe1a97;
        } catch (error_2694c3) {}
      }
    }
    this._render();
    return true;
  },
  getSourceTimelineElements() {
    if (!this.active || !this._sourceOptions) {
      return null;
    }
    return {
      barEl: this.barEl,
      trackEl: this.trackEl,
      playheadEl: this.playheadEl,
      selectionEl: this.selectionEl
    };
  },
  async _confirm() {
    if (!this.confirmBtnEl) {
      return;
    }
    const confirmBtnEl = this.confirmBtnEl;
    if (confirmBtnEl.dataset.disabled === "true") {
      return;
    }
    if (this._isSourceReverseEditLocked()) {
      return;
    }
    const _clipSessionToken = this._clipSessionToken;
    const _sourceOptions = this._sourceOptions;
    const nodes = AppStoreDefault.getState().nodes;
    const _0xed8909 = _sourceOptions ? this._resolveActiveVideoData() : nodes[this.anchorNodeId];
    if (!_0xed8909) {
      this.exit({
        silent: true
      });
      return;
    }
    const durationSec = this.durationSec;
    if (!durationSec || !Number.isFinite(durationSec) || durationSec <= 0) {
      return;
    }
    const _0xd848bd = Math.max(0, Math.min(this.startSec, durationSec));
    const _0x1c4a4f = Math.max(0, Math.min(this.endSec, durationSec));
    if (!(_0x1c4a4f > _0xd848bd)) {
      return;
    }
    const _0x4c99b1 = _sourceOptions ? this._resolveActiveVideoSrc() : localPathToUrl(_0xed8909.localPath) || _0xed8909.src || _0xed8909.videoUrl || _0xed8909.resultUrl || "";
    if (!_0x4c99b1) {
      return;
    }
    confirmBtnEl.dataset.disabled = "true";
    confirmBtnEl.dataset.loading = "true";
    confirmBtnEl.innerHTML = "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><g style=\"animation:spin 1s linear infinite;transform-origin:50% 50%;transform-box:fill-box;\"><path d=\"M21 12a9 9 0 1 1-6.219-8.56\"/></g></svg>";
    window.showToast?.(videoClipText("cut.processing"), "info");
    this._renderSourceReverseControl();
    try {
      const _0x8af407 = await cutVideoRangeToLocal({
        src: _0x4c99b1,
        startSec: _0xd848bd,
        endSec: _0x1c4a4f,
        nodeId: this.anchorNodeId
      });
      const data = _0x8af407.data;
      if (_clipSessionToken !== this._clipSessionToken || _sourceOptions !== this._sourceOptions) {
        return;
      }
      const result = _0x8af407.result;
      const localPath = _0x8af407.localPath;
      if (_sourceOptions) {
        if (typeof _sourceOptions.onConfirm === "function") {
          await _sourceOptions.onConfirm({
            startSec: _0xd848bd,
            endSec: _0x1c4a4f,
            durationSec: _0x1c4a4f - _0xd848bd,
            sourceUrl: _0x4c99b1,
            sourceLocalPath: String(_sourceOptions.sourceLocalPath || ""),
            cutLocalPath: localPath,
            videoUrl: localPathToUrl(localPath),
            ...(this._reverseControl ? {
              isReversed: this._reverseControl.isReversed,
              materializedIsReversed: this._reverseControl.materializedIsReversed
            } : {}),
            fps: pickPositiveNumber(result?.fps, data?.fps),
            data: data,
            result: result
          });
        }
        if (_clipSessionToken !== this._clipSessionToken || _sourceOptions !== this._sourceOptions) {
          return;
        }
        window.showToast?.(videoClipText("cut.success"), "success");
        this.exit({
          silent: true,
          reason: "confirm"
        });
        return;
      }
      const {
        width: width,
        height: height
      } = getAutoMediaSizeByShortSide(_0xed8909.width || 512, _0xed8909.height || 288);
      const _0x50888e = calcSafeSpawnPosNearNode(AppStoreDefault.getState().nodes, _0xed8909, width, height);
      const id = generateId("source-video-cut");
      const positiveNumber = pickPositiveNumber(result?.fps, data?.fps);
      const videoCutNodeMeta = buildVideoCutNodeMeta(_0xed8909, _0xd848bd, _0x1c4a4f, positiveNumber);
      const videoCutNodePlaybackFields = buildVideoCutNodePlaybackFields(localPath);
      AppStoreDefault.addNode(buildSourceMediaNodePayload({
        id: id,
        type: "source-video",
        x: _0x50888e.x,
        y: _0x50888e.y,
        width: width,
        height: height,
        name: videoClipText("cut.newNodeName", {
          name: _0xed8909.name || videoClipText("cut.videoFallback")
        }),
        ...videoCutNodePlaybackFields,
        ...videoCutNodeMeta,
        needsAutoResize: false,
        fixedSize: true
      }));
      AppStoreDefault.setSelectedNodes([id]);
      commit();
      ensureVideoCutNodeThumb(id, localPath);
      window._triggerLocalCacheSave?.();
      window.showToast?.(videoClipText("cut.success"), "success");
      this.exit({
        silent: true,
        reason: "confirm"
      });
    } catch (error_58fac6) {
      if (_clipSessionToken !== this._clipSessionToken || _sourceOptions !== this._sourceOptions) {
        return;
      }
      const _0x5d5e0d = error_58fac6 instanceof Error ? error_58fac6.message : String(error_58fac6 || videoClipText("errors.cutFailed"));
      window.showToast?.(videoClipText("cut.failedWithError", {
        error: _0x5d5e0d
      }), "error");
      confirmBtnEl.dataset.loading = "false";
      this._render();
      confirmBtnEl.dataset.loading = "false";
    }
    confirmBtnEl.dataset.loading = "false";
  },
  exit({
    silent = false,
    reason = ""
  } = {}) {
    if (!this.active) {
      return;
    }
    const _sourceOptions = this._sourceOptions;
    const _0x13b9f3 = this._reverseControl ? {
      isReversed: this._reverseControl.isReversed,
      materializedIsReversed: this._reverseControl.materializedIsReversed
    } : null;
    const _0x5c19bd = String(reason || (silent ? "silent" : "cancel"));
    this.active = false;
    this._thumbToken++;
    this._sourceToken++;
    this._reverseRequestToken++;
    this._clipSessionToken++;
    this._rangeLoopSeekPending = false;
    this._rangePlaybackSeq += 1;
    this._pendingPlaybackStartSec = null;
    if (!_sourceOptions?.embedded) {
      AppStoreDefault.setVideoClipState({
        active: false,
        nodeId: null
      });
    }
    if (this._playheadRaf) {
      cancelAnimationFrame(this._playheadRaf);
    }
    this._playheadRaf = 0;
    if (this._retryRaf) {
      cancelAnimationFrame(this._retryRaf);
    }
    this._retryRaf = 0;
    if (this.videoEl) {
      this._setClipMediaKeepAlive(this.videoEl, false);
      if (this._onLoadedMeta) {
        this.videoEl.removeEventListener("loadedmetadata", this._onLoadedMeta);
      }
      if (this._onDurationChange) {
        this.videoEl.removeEventListener("durationchange", this._onDurationChange);
      }
    }
    if (this._onKeyDown) {
      window.removeEventListener("keydown", this._onKeyDown, true);
      this._onKeyDown = null;
    }
    if (this._onSmartClipDocDown) {
      document.removeEventListener("pointerdown", this._onSmartClipDocDown, true);
      this._onSmartClipDocDown = null;
    }
    if (this._smartClipMaxSegmentDrag) {
      this._smartClipMaxSegmentDrag.el?.classList?.remove("is-dragging");
      this._smartClipMaxSegmentDrag.doc?.removeEventListener?.("mousemove", this._onSmartClipMaxSegmentDragMove);
      this._smartClipMaxSegmentDrag.doc?.removeEventListener?.("mouseup", this._onSmartClipMaxSegmentDragUp);
      this._smartClipMaxSegmentDrag = null;
    }
    this._onSmartClipMaxSegmentDragMove = null;
    this._onSmartClipMaxSegmentDragUp = null;
    this._suppressSmartClipMaxSegmentClick = false;
    if (this._onPointerMove) {
      window.removeEventListener("pointermove", this._onPointerMove, true);
    }
    if (this._onPointerUp) {
      window.removeEventListener("pointerup", this._onPointerUp, true);
    }
    this._onLoadedMeta = null;
    this._onDurationChange = null;
    this._onPointerMove = null;
    this._onPointerUp = null;
    this._dragMode = null;
    this._dragOffsetPx = 0;
    if (this._onDocClick) {
      document.removeEventListener("pointerdown", this._onDocClick, true);
      this._onDocClick = null;
    }
    this.durationSec = 0;
    this.startSec = 0;
    this.endSec = 0;
    this.nodeId = null;
    this.anchorNodeId = null;
    this._sourceOptions = null;
    this._reverseControl = null;
    this.videoEl = null;
    this.trackEl = null;
    this.selectionEl = null;
    this.leftHandleEl = null;
    this.rightHandleEl = null;
    this.playheadEl = null;
    this.labelEl = null;
    this.cancelBtnEl = null;
    this.reverseBtnEl = null;
    this.confirmBtnEl = null;
    this.thumbEls = null;
    if (this._msgInterval) {
      clearInterval(this._msgInterval);
      this._msgInterval = null;
    }
    this._msgEls = null;
    this._applyFrozenUI(false);
    this._applyDimMode(false);
    if (this.barEl) {
      this.barEl.remove();
    }
    this.barEl = null;
    this.wrapperEl = null;
    if (!silent) {
      window.showToast?.(videoClipText("cut.cancelled"), "info");
    }
    try {
      _sourceOptions?.onExit?.({
        reason: _0x5c19bd,
        ..._0x13b9f3
      });
    } catch (error_bbb855) {}
  }
};
const VIDEO_CLIP_CONTROLLER_METHOD_KEYS = new Set(Object.entries(VideoClipController).filter(([, _0x422a0a]) => typeof _0x422a0a === "function").map(([_0x591c70]) => _0x591c70));
const VIDEO_CLIP_CONTROLLER_INITIAL_STATE = Object.freeze(Object.fromEntries(Object.entries(VideoClipController).filter(([_0x359388]) => !VIDEO_CLIP_CONTROLLER_METHOD_KEYS.has(_0x359388))));
export default VideoClipController;
export function createVideoClipController() {
  const _0x34f032 = Object.create(VideoClipController);
  for (const _0x37bb9c of Object.keys(VideoClipController)) {
    if (VIDEO_CLIP_CONTROLLER_METHOD_KEYS.has(_0x37bb9c)) {
      continue;
    }
    const _0x13287f = Object.hasOwn(VIDEO_CLIP_CONTROLLER_INITIAL_STATE, _0x37bb9c) ? VIDEO_CLIP_CONTROLLER_INITIAL_STATE[_0x37bb9c] : undefined;
    _0x34f032[_0x37bb9c] = Array.isArray(_0x13287f) ? [..._0x13287f] : _0x13287f && typeof _0x13287f === "object" ? {
      ..._0x13287f
    } : _0x13287f;
  }
  return _0x34f032;
}
