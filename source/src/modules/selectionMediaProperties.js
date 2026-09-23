import { fetchVideoMetaFromServer } from "../../api/videoMetaApi.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { normalizeLocalPath } from "../utils/localMediaPath.js";
import { normalizeNodeType } from "./nodeMeta.js";
import { resolveNodeDisplayedMediaMetrics } from "./nodeMediaMetrics.js";
import { resolveSourceVideoMediaTaskSrc } from "../components/source-video/sourceVideoMediaState.js";
import { scheduleSourceVideoIdleTask } from "../components/source-video/sourceVideoRuntime.js";
const VIDEO_META_RETRY_DELAY_MS = 30000;
const IMAGE_NODE_TYPES = new Set(["source-image", "ai-image"]);
const VIDEO_NODE_TYPES = new Set(["source-video", "ai-video"]);
const AUDIO_NODE_TYPES = new Set(["source-audio", "ai-audio"]);
const TEXT_EDITOR_SELECTOR = ".prompt-textarea, .source-text-content";
function toPositiveNumber(_0x43f789) {
  const _0x218e17 = Number(_0x43f789);
  if (Number.isFinite(_0x218e17) && _0x218e17 > 0) {
    return _0x218e17;
  } else {
    return 0;
  }
}
function pickPositiveNumber(..._0x3032e1) {
  for (const _0x5cd4ff of _0x3032e1) {
    const _0x2f5c98 = toPositiveNumber(_0x5cd4ff);
    if (_0x2f5c98 > 0) {
      return _0x2f5c98;
    }
  }
  return 0;
}
function normalizeMetaSourceIdentity(_0x36c134) {
  return normalizeLocalPath(_0x36c134) || String(_0x36c134 || "").trim();
}
function pickMainItem(_0x5a215b, _0x8a9e55) {
  if (!Array.isArray(_0x5a215b) || _0x5a215b.length === 0) {
    return null;
  }
  const _0x2a9b93 = Number(_0x8a9e55);
  const _0x1e6184 = Number.isFinite(_0x2a9b93) ? Math.max(0, Math.trunc(_0x2a9b93)) : 0;
  return _0x5a215b[_0x1e6184] || _0x5a215b[0] || null;
}
function resolveNodeName(_0x40af98, _0x28f3cd) {
  return String(_0x40af98?.name || _0x40af98?.fileName || _0x28f3cd?.name || _0x28f3cd?.fileName || "").trim();
}
function buildImageModel(_0x3223ed) {
  const _0xdad676 = {
    ..._0x3223ed,
    type: normalizeNodeType(_0x3223ed?.type)
  };
  const mainItem = pickMainItem(_0xdad676.images, _0xdad676.mainImageIndex) || _0xdad676;
  const image = resolveNodeDisplayedMediaMetrics(_0xdad676).image;
  const positiveNumber = pickPositiveNumber(mainItem?.originalWidth, mainItem?.imageWidth, image?.w, _0xdad676.originalWidth, _0xdad676.imageWidth, _0xdad676.naturalWidth);
  const positiveNumber2 = pickPositiveNumber(mainItem?.originalHeight, mainItem?.imageHeight, image?.h, _0xdad676.originalHeight, _0xdad676.imageHeight, _0xdad676.naturalHeight);
  return {
    nodeId: String(_0xdad676.id || ""),
    kind: "image",
    name: resolveNodeName(_0xdad676, mainItem),
    width: positiveNumber,
    height: positiveNumber2,
    duration: 0,
    fps: 0,
    frameCount: 0,
    frameCountApproximate: false,
    metaSource: "",
    needsVideoProbe: false
  };
}
function buildVideoModel(_0x558451) {
  const _0x11f659 = {
    ..._0x558451,
    type: normalizeNodeType(_0x558451?.type)
  };
  const mainItem = pickMainItem(_0x11f659.videos, _0x11f659.mainVideoIndex) || _0x11f659;
  const sourceVideoMediaTaskSrc = resolveSourceVideoMediaTaskSrc(_0x11f659);
  const metaSourceIdentity = normalizeMetaSourceIdentity(sourceVideoMediaTaskSrc);
  const metaSourceIdentity2 = normalizeMetaSourceIdentity(_0x11f659.videoMetaSrc);
  const _0x141179 = !metaSourceIdentity2 || !metaSourceIdentity || metaSourceIdentity2 === metaSourceIdentity;
  const video = resolveNodeDisplayedMediaMetrics(_0x11f659).video;
  const positiveNumber = pickPositiveNumber(mainItem?.videoWidth, mainItem?.originalWidth, mainItem?.width, video?.w, _0x141179 ? _0x11f659.videoWidth : 0, _0x11f659.naturalWidth);
  const positiveNumber2 = pickPositiveNumber(mainItem?.videoHeight, mainItem?.originalHeight, mainItem?.height, video?.h, _0x141179 ? _0x11f659.videoHeight : 0, _0x11f659.naturalHeight);
  const positiveNumber3 = pickPositiveNumber(mainItem?.videoDuration, mainItem?.duration, _0x141179 ? _0x11f659.videoDuration : 0, _0x11f659.duration);
  const positiveNumber4 = pickPositiveNumber(mainItem?.videoFps, mainItem?.fps, _0x141179 ? _0x11f659.videoFps : 0, _0x11f659.fps, _0x11f659.frameRate);
  const positiveNumber5 = pickPositiveNumber(mainItem?.videoFrameCount, mainItem?.frameCount, _0x141179 ? _0x11f659.videoFrameCount : 0, _0x11f659.frameCount);
  const _0x1e2d02 = positiveNumber5 <= 0 && positiveNumber3 > 0 && positiveNumber4 > 0 ? Math.max(1, Math.round(positiveNumber3 * positiveNumber4)) : 0;
  return {
    nodeId: String(_0x11f659.id || ""),
    kind: "video",
    name: resolveNodeName(_0x11f659, mainItem),
    width: positiveNumber,
    height: positiveNumber2,
    duration: positiveNumber3,
    fps: positiveNumber4,
    frameCount: positiveNumber5 || _0x1e2d02,
    frameCountApproximate: positiveNumber5 <= 0 && _0x1e2d02 > 0,
    metaSource: sourceVideoMediaTaskSrc,
    needsVideoProbe: !!sourceVideoMediaTaskSrc && (positiveNumber <= 0 || positiveNumber2 <= 0 || positiveNumber3 <= 0 || positiveNumber4 <= 0 || positiveNumber5 <= 0)
  };
}
function buildAudioModel(_0x1789fc) {
  const _0x5b3b32 = {
    ..._0x1789fc,
    type: normalizeNodeType(_0x1789fc?.type)
  };
  const mainItem = pickMainItem(_0x5b3b32.audios, _0x5b3b32.mainAudioIndex) || _0x5b3b32;
  const positiveNumber = pickPositiveNumber(mainItem?.audioDuration, mainItem?.duration, _0x5b3b32.audioDuration, _0x5b3b32.duration);
  return {
    nodeId: String(_0x5b3b32.id || ""),
    kind: "audio",
    name: resolveNodeName(_0x5b3b32, mainItem),
    width: 0,
    height: 0,
    duration: positiveNumber,
    fps: 0,
    frameCount: 0,
    frameCountApproximate: false,
    metaSource: "",
    needsVideoProbe: false
  };
}
function buildTextEditingModel(_0x38b24f, _0x55d248) {
  return {
    nodeId: String(_0x38b24f?.id || ""),
    kind: "text",
    name: resolveNodeName(_0x38b24f),
    width: 0,
    height: 0,
    duration: 0,
    fps: 0,
    frameCount: 0,
    frameCountApproximate: false,
    characterCount: _0x55d248,
    metaSource: "",
    needsVideoProbe: false
  };
}
export function buildSelectionMediaPropertiesModel(_0x4f16e0) {
  const nodeType = normalizeNodeType(_0x4f16e0?.type);
  if (IMAGE_NODE_TYPES.has(nodeType)) {
    return buildImageModel(_0x4f16e0);
  }
  if (VIDEO_NODE_TYPES.has(nodeType)) {
    return buildVideoModel(_0x4f16e0);
  }
  if (AUDIO_NODE_TYPES.has(nodeType)) {
    return buildAudioModel(_0x4f16e0);
  }
  return null;
}
export function selectSelectionMediaPropertiesModel(_0xbb6985 = {}) {
  const _0x400cff = Array.isArray(_0xbb6985.selectedNodeIds) ? _0xbb6985.selectedNodeIds : [];
  if (_0x400cff.length !== 1) {
    return null;
  }
  const _0x4286ff = _0xbb6985.nodes?.[_0x400cff[0]];
  return buildSelectionMediaPropertiesModel(_0x4286ff);
}
function isSupportedTextEditor(element_2b7214) {
  if (!element_2b7214?.matches?.(TEXT_EDITOR_SELECTOR)) {
    return false;
  }
  if (!element_2b7214.matches(".source-text-content")) {
    return true;
  }
  return element_2b7214.isContentEditable === true || element_2b7214.getAttribute?.("contenteditable") === "true";
}
function readEditorText(_0x18af41) {
  if (typeof _0x18af41?.value === "string") {
    return _0x18af41.value;
  }
  if (typeof _0x18af41?.innerText === "string") {
    return _0x18af41.innerText;
  }
  return String(_0x18af41?.textContent || "");
}
export function selectActiveTextEditingProperties(_0xdaab7d = {}, _0x38040d = globalThis.document) {
  const activeElement = _0x38040d?.activeElement;
  if (!isSupportedTextEditor(activeElement)) {
    return null;
  }
  const _0x1cfeb2 = activeElement.closest?.("[data-node-id]");
  const _0x3dfb64 = String(_0x1cfeb2?.dataset?.nodeId || _0x1cfeb2?.getAttribute?.("data-node-id") || "").trim();
  if (!_0x3dfb64 || !_0xdaab7d.nodes?.[_0x3dfb64]) {
    return null;
  }
  return {
    nodeId: _0x3dfb64,
    characterCount: readEditorText(activeElement).length
  };
}
export function selectSelectionPropertiesDisplayModel(_0x495fa1 = {}, _0x58d70f = globalThis.document) {
  const activeTextEditingProperties = selectActiveTextEditingProperties(_0x495fa1, _0x58d70f);
  if (!activeTextEditingProperties) {
    return selectSelectionMediaPropertiesModel(_0x495fa1);
  }
  const _0x7d4df1 = _0x495fa1.nodes?.[activeTextEditingProperties.nodeId];
  const selectionMediaPropertiesModel = buildSelectionMediaPropertiesModel(_0x7d4df1) || buildTextEditingModel(_0x7d4df1, activeTextEditingProperties.characterCount);
  return {
    ...selectionMediaPropertiesModel,
    characterCount: activeTextEditingProperties.characterCount
  };
}
function formatDecimal(_0x12eba9, _0x51af19 = 2) {
  const _0x46764e = toPositiveNumber(_0x12eba9);
  if (_0x46764e <= 0) {
    return "";
  }
  return new Intl.NumberFormat(undefined, {
    maximumFractionDigits: _0x51af19
  }).format(_0x46764e);
}
function formatDimension(_0x2e0b5c, _0x83fd3) {
  const _0x39051b = Math.round(toPositiveNumber(_0x2e0b5c));
  const _0x1ce060 = Math.round(toPositiveNumber(_0x83fd3));
  if (_0x39051b <= 0 || _0x1ce060 <= 0) {
    return "—";
  }
  return _0x39051b + " × " + _0x1ce060;
}
function formatDuration(_0x7fc9b0) {
  const decimal = formatDecimal(_0x7fc9b0);
  if (decimal) {
    return t("selectionMediaProperties.values.seconds", {
      value: decimal
    });
  } else {
    return "—";
  }
}
function formatFps(_0x16e610) {
  const decimal = formatDecimal(_0x16e610);
  if (decimal) {
    return decimal + " fps";
  } else {
    return "—";
  }
}
function formatFrameCount(_0xadf90c, _0x5756c0) {
  const _0x376f68 = Math.round(toPositiveNumber(_0xadf90c));
  if (_0x376f68 <= 0) {
    return "—";
  }
  return t(_0x5756c0 ? "selectionMediaProperties.values.framesApproximate" : "selectionMediaProperties.values.frames", {
    value: new Intl.NumberFormat().format(_0x376f68)
  });
}
function formatCharacterCount(_0x366413) {
  const _0x5c388d = Number(_0x366413);
  const _0x59b8ba = Number.isFinite(_0x5c388d) ? Math.max(0, Math.trunc(_0x5c388d)) : 0;
  return new Intl.NumberFormat().format(_0x59b8ba);
}
function setText(_0x5ab68b, _0x44e686, _0x465f4f) {
  const _0x2911e7 = _0x5ab68b?.querySelector?.(_0x44e686);
  if (_0x2911e7 && _0x2911e7.textContent !== _0x465f4f) {
    _0x2911e7.textContent = _0x465f4f;
  }
}
function setRowVisible(_0x1c9099, _0x361121, _0x292916) {
  const _0x2ad291 = _0x1c9099?.querySelector?.("[data-selection-media-row=\"" + _0x361121 + "\"]");
  if (_0x2ad291) {
    _0x2ad291.hidden = _0x292916 !== true;
  }
}
export function renderSelectionMediaProperties(element_5a70cd, node) {
  if (!element_5a70cd) {
    return;
  }
  if (!node) {
    element_5a70cd.hidden = true;
    element_5a70cd.removeAttribute?.("data-media-kind");
    return;
  }
  element_5a70cd.hidden = false;
  element_5a70cd.setAttribute?.("data-media-kind", node.kind);
  setText(element_5a70cd, "[data-selection-media-kind]", t("selectionMediaProperties." + node.kind));
  setText(element_5a70cd, "[data-selection-media-name]", node.name || t("selectionMediaProperties." + node.kind));
  setText(element_5a70cd, "[data-selection-media-value=\"dimensions\"]", formatDimension(node.width, node.height));
  const _0x58402f = node.kind === "image" || node.kind === "video";
  const _0x467618 = node.kind === "video";
  const _0xe6c802 = _0x467618 || node.kind === "audio";
  const isFinite = Number.isFinite(node.characterCount);
  setRowVisible(element_5a70cd, "dimensions", _0x58402f);
  setRowVisible(element_5a70cd, "duration", _0xe6c802);
  setRowVisible(element_5a70cd, "fps", _0x467618);
  setRowVisible(element_5a70cd, "frames", _0x467618);
  setRowVisible(element_5a70cd, "characters", isFinite);
  if (_0xe6c802) {
    setText(element_5a70cd, "[data-selection-media-value=\"duration\"]", formatDuration(node.duration));
  }
  if (_0x467618) {
    setText(element_5a70cd, "[data-selection-media-value=\"fps\"]", formatFps(node.fps));
    setText(element_5a70cd, "[data-selection-media-value=\"frames\"]", formatFrameCount(node.frameCount, node.frameCountApproximate === true));
  }
  if (isFinite) {
    setText(element_5a70cd, "[data-selection-media-value=\"characters\"]", formatCharacterCount(node.characterCount));
  }
}
function buildVideoMetaPatch(node, _0x2670c4) {
  const _0x204189 = {
    videoMetaSrc: _0x2670c4
  };
  const _0x2e33b1 = toPositiveNumber(node?.fps);
  const _0x43abe7 = toPositiveNumber(node?.frameCount);
  const _0x5a560d = toPositiveNumber(node?.duration);
  const _0x495271 = toPositiveNumber(node?.width);
  const _0x39ce09 = toPositiveNumber(node?.height);
  if (_0x2e33b1 > 0) {
    _0x204189.videoFps = _0x2e33b1;
  }
  if (_0x43abe7 > 0) {
    _0x204189.videoFrameCount = Math.round(_0x43abe7);
  }
  if (_0x5a560d > 0) {
    _0x204189.videoDuration = _0x5a560d;
  }
  if (_0x495271 > 0) {
    _0x204189.videoWidth = Math.round(_0x495271);
  }
  if (_0x39ce09 > 0) {
    _0x204189.videoHeight = Math.round(_0x39ce09);
  }
  return _0x204189;
}
export function initSelectionMediaProperties({
  graphStore: _0x52a5ce,
  uiStore: _0x17f807,
  element: _0x295363,
  fetchVideoMeta = fetchVideoMetaFromServer,
  scheduleIdleTask = scheduleSourceVideoIdleTask,
  now = () => Date.now(),
  documentObject = globalThis.document
} = {}) {
  if (!_0x52a5ce?.subscribeSelector || !_0x17f807?.subscribeSelector || !_0x295363) {
    return () => {};
  }
  let _0x5198f2 = _0x17f807.getState?.()?.ui?.showSelectionMediaProperties !== false;
  let selectionMediaPropertiesModel = selectSelectionMediaPropertiesModel(_0x52a5ce.getStateRaw?.() || _0x52a5ce.getState?.());
  let _0x112b44 = null;
  let _0x50824f = "";
  let _0x5d7ca7 = false;
  let _0x3261db = false;
  const map = new Map();
  const _0x5a9179 = () => {
    _0x112b44?.();
    _0x112b44 = null;
    _0x50824f = "";
  };
  const _0x3b0001 = _0x2fdb1d => {
    const _0x4dbb81 = String(_0x2fdb1d?.metaSource || "").trim();
    if (!_0x5198f2 || _0x2fdb1d?.kind !== "video" || _0x2fdb1d?.needsVideoProbe !== true || !_0x4dbb81) {
      _0x5a9179();
      return;
    }
    const _0x229265 = map.get(_0x4dbb81);
    if (_0x229265?.status === "success") {
      if (_0x229265.patch && !_0x229265.appliedNodeIds?.has(_0x2fdb1d.nodeId)) {
        _0x229265.appliedNodeIds.add(_0x2fdb1d.nodeId);
        _0x52a5ce.updateNodeData?.(_0x2fdb1d.nodeId, _0x229265.patch);
      }
      return;
    }
    if (_0x229265?.status === "pending" || _0x229265?.status === "failed" && now() - Number(_0x229265.failedAt || 0) < VIDEO_META_RETRY_DELAY_MS) {
      return;
    }
    if (_0x50824f === _0x4dbb81) {
      return;
    }
    _0x5a9179();
    _0x50824f = _0x4dbb81;
    _0x112b44 = scheduleIdleTask(async () => {
      _0x112b44 = null;
      _0x50824f = "";
      if (_0x5d7ca7) {
        return;
      }
      const selectionMediaPropertiesModel2 = selectSelectionMediaPropertiesModel(_0x52a5ce.getStateRaw?.() || _0x52a5ce.getState?.());
      if (!_0x5198f2 || selectionMediaPropertiesModel2?.nodeId !== _0x2fdb1d.nodeId || selectionMediaPropertiesModel2?.metaSource !== _0x4dbb81 || selectionMediaPropertiesModel2?.needsVideoProbe !== true) {
        return;
      }
      map.set(_0x4dbb81, {
        status: "pending"
      });
      try {
        const videoMeta = await fetchVideoMeta(_0x4dbb81);
        if (_0x5d7ca7) {
          return;
        }
        if (!videoMeta || videoMeta.success !== true) {
          throw new Error("video metadata unavailable");
        }
        const videoMetaPatch = buildVideoMetaPatch(videoMeta, _0x4dbb81);
        map.set(_0x4dbb81, {
          status: "success",
          patch: videoMetaPatch,
          appliedNodeIds: new Set([_0x2fdb1d.nodeId])
        });
        const selectionMediaPropertiesModel3 = selectSelectionMediaPropertiesModel(_0x52a5ce.getStateRaw?.() || _0x52a5ce.getState?.());
        if (selectionMediaPropertiesModel3?.nodeId === _0x2fdb1d.nodeId && selectionMediaPropertiesModel3?.metaSource === _0x4dbb81) {
          _0x52a5ce.updateNodeData?.(_0x2fdb1d.nodeId, videoMetaPatch);
        }
      } catch {
        if (_0x5d7ca7) {
          return;
        }
        map.set(_0x4dbb81, {
          status: "failed",
          failedAt: now()
        });
      }
    });
  };
  const _0x270a33 = () => {
    const selectionPropertiesDisplayModel = selectSelectionPropertiesDisplayModel(_0x52a5ce.getStateRaw?.() || _0x52a5ce.getState?.(), documentObject);
    renderSelectionMediaProperties(_0x295363, _0x5198f2 ? selectionPropertiesDisplayModel || selectionMediaPropertiesModel : null);
    _0x3b0001(_0x5198f2 ? selectionPropertiesDisplayModel || selectionMediaPropertiesModel : null);
  };
  const _0x2ee8cf = () => {
    if (_0x3261db || _0x5d7ca7) {
      return;
    }
    _0x3261db = true;
    const _0x48d301 = () => {
      _0x3261db = false;
      if (!_0x5d7ca7) {
        _0x270a33();
      }
    };
    if (typeof queueMicrotask === "function") {
      queueMicrotask(_0x48d301);
    } else {
      Promise.resolve().then(_0x48d301);
    }
  };
  const _0x626858 = _0x1310f4 => {
    if (isSupportedTextEditor(_0x1310f4?.target) || isSupportedTextEditor(_0x1310f4?.relatedTarget)) {
      _0x2ee8cf();
    }
  };
  const _0x2ccb20 = _0x57837c => {
    if (isSupportedTextEditor(_0x57837c?.target)) {
      _0x270a33();
    }
  };
  const _0x16e2c1 = _0x52a5ce.subscribeSelector(selectSelectionMediaPropertiesModel, _0x4dba0d => {
    selectionMediaPropertiesModel = _0x4dba0d;
    _0x270a33();
  });
  const _0x2b8882 = _0x17f807.subscribeSelector(_0x11341e => _0x11341e.ui?.showSelectionMediaProperties !== false, _0x262bb5 => {
    _0x5198f2 = _0x262bb5 !== false;
    _0x270a33();
  });
  const _0x1f1a81 = onLocaleChange(_0x270a33);
  documentObject?.addEventListener?.("focusin", _0x626858, true);
  documentObject?.addEventListener?.("focusout", _0x626858, true);
  documentObject?.addEventListener?.("input", _0x2ccb20, true);
  return () => {
    _0x5d7ca7 = true;
    _0x5a9179();
    _0x16e2c1?.();
    _0x2b8882?.();
    _0x1f1a81?.();
    documentObject?.removeEventListener?.("focusin", _0x626858, true);
    documentObject?.removeEventListener?.("focusout", _0x626858, true);
    documentObject?.removeEventListener?.("input", _0x2ccb20, true);
  };
}
