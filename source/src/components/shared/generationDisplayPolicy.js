import { AI_GENERATION_NODE_SHORT_SIDE } from "../../services/fileService.js";
import { getGenerationRatioSizeWithDom, pickGenerationRatioSourceEdge } from "../../modules/generationRatioSource.js";
import { getModelManifest, resolveModelExecution, resolveModelProvider } from "../../manifests/index.js";
export const AI_IMAGE_MIN_SIZE = 150;
export const GENERATION_MANUAL_DISPLAY_SIZE_FIELD = "manualDisplaySize";
function isAdaptiveImageRatio(_0x3d7e52) {
  const _0x45ee33 = String(_0x3d7e52 || "").trim();
  const _0x4ee8dc = _0x45ee33.toLowerCase();
  return !_0x45ee33 || _0x45ee33 === "自适应" || _0x4ee8dc === "auto" || _0x4ee8dc === "adaptive";
}
export function isAdaptiveImageAspectRatioValue(_0x416984) {
  return isAdaptiveImageRatio(_0x416984);
}
function getPlainObject(_0x4458ee) {
  if (_0x4458ee && typeof _0x4458ee === "object" && !Array.isArray(_0x4458ee)) {
    return {
      ..._0x4458ee
    };
  } else {
    return {};
  }
}
function readStoreState(_0x53c75e) {
  if (typeof _0x53c75e?.getStateRaw === "function") {
    return _0x53c75e.getStateRaw();
  } else {
    return _0x53c75e?.getState?.() || {};
  }
}
function getAspectRatioFieldForModel(_0x5e368c) {
  const modelManifest = getModelManifest(_0x5e368c) || resolveModelExecution(_0x5e368c)?.modelManifest || null;
  const _0x31668b = Array.isArray(modelManifest?.uiSchema?.fields) ? modelManifest.uiSchema.fields : [];
  return _0x31668b.find(_0x214299 => {
    const _0x4c0cd4 = String(_0x214299?.id || "").trim();
    const _0x473a2d = String(_0x214299?.displayRole || "").trim();
    return _0x4c0cd4 === "aspectRatio" || _0x473a2d === "aspectRatio";
  }) || null;
}
export function resolveGenerationModelDisplayAspectRatio({
  modelId = "",
  generationParams = {},
  nodeData = {}
} = {}) {
  const plainObject = getPlainObject(generationParams);
  const aspectRatioFieldForModel = getAspectRatioFieldForModel(modelId);
  const _0x1d6c35 = String(aspectRatioFieldForModel?.id || "").trim();
  if (_0x1d6c35 && Object.prototype.hasOwnProperty.call(plainObject, _0x1d6c35)) {
    return plainObject[_0x1d6c35];
  }
  if (Object.prototype.hasOwnProperty.call(plainObject, "aspectRatio")) {
    return plainObject.aspectRatio;
  }
  if (_0x1d6c35 && Object.prototype.hasOwnProperty.call(nodeData, _0x1d6c35)) {
    return nodeData[_0x1d6c35];
  }
  if (Object.prototype.hasOwnProperty.call(nodeData, "aspectRatio")) {
    return nodeData.aspectRatio;
  }
  return aspectRatioFieldForModel?.defaultValue;
}
export function isGenerationDisplaySizeManual(_0x504b65 = {}) {
  return _0x504b65?.[GENERATION_MANUAL_DISPLAY_SIZE_FIELD] === true;
}
export function buildGenerationModelSelectionDisplayPatch({
  store: _0x536888,
  nodeId = "",
  nodeData = {},
  fallbackNodeData = {},
  modelId = "",
  generationParams = {},
  ratioValue: _0x472115,
  minSide = AI_GENERATION_NODE_SHORT_SIDE,
  getRefKindByNodeType: _0x5333cb,
  inputKinds: _0x4d8597,
  resultMediaElement: _0x457533,
  resultFields: _0x175b36,
  mediaSelector: _0x46ae75,
  respectManualDisplaySize = true
} = {}) {
  if (respectManualDisplaySize && isGenerationDisplaySizeManual(nodeData)) {
    return {};
  }
  const _0x5d547a = _0x472115 !== undefined ? _0x472115 : resolveGenerationModelDisplayAspectRatio({
    modelId: modelId,
    generationParams: generationParams,
    nodeData: nodeData
  });
  const _0x4190ba = String(_0x5d547a || "").trim();
  if (!_0x4190ba) {
    return {};
  }
  const _0x32c1bb = {
    ...(nodeData || {}),
    ...(modelId ? {
      model: modelId
    } : {}),
    ...(modelId ? {
      provider: resolveModelProvider(modelId) || nodeData?.provider
    } : {}),
    generationParams: getPlainObject(generationParams)
  };
  const imageSchemaAspectRatioDisplayPatch = buildImageSchemaAspectRatioDisplayPatch({
    store: _0x536888,
    nodeId: nodeId,
    nodeData: _0x32c1bb,
    fallbackNodeData: fallbackNodeData,
    ratioValue: _0x4190ba,
    minSide: minSide,
    getRefKindByNodeType: _0x5333cb,
    inputKinds: _0x4d8597,
    resultMediaElement: _0x457533,
    resultFields: _0x175b36,
    mediaSelector: _0x46ae75
  });
  if (Object.keys(imageSchemaAspectRatioDisplayPatch).length === 0 && String(nodeData?.aspectRatio || "").trim() === _0x4190ba) {
    return {};
  }
  return {
    aspectRatio: _0x4190ba,
    ...imageSchemaAspectRatioDisplayPatch
  };
}
export function buildGenerationModelSelectionPayload({
  payload = {},
  store: _0x342b1f,
  nodeId = "",
  nodeData = {},
  fallbackNodeData = {},
  modelId = "",
  generationParams: _0x1f0a93,
  minSide = AI_GENERATION_NODE_SHORT_SIDE,
  getRefKindByNodeType: _0x5d5787,
  inputKinds: _0x20a5ff,
  resultMediaElement: _0x4e2eac,
  resultFields: _0x403312,
  mediaSelector: _0x4e068e
} = {}) {
  const plainObject = getPlainObject(payload);
  const _0x47de05 = String(modelId || plainObject.model || nodeData?.model || "").trim();
  const plainObject2 = _0x1f0a93 !== undefined ? getPlainObject(_0x1f0a93) : getPlainObject(plainObject.generationParams || nodeData?.generationParams);
  if (!_0x47de05 || Object.keys(plainObject2).length === 0) {
    return {
      payload: plainObject,
      displayPatch: {}
    };
  }
  const generationModelSelectionDisplayPatch = buildGenerationModelSelectionDisplayPatch({
    store: _0x342b1f,
    nodeId: nodeId,
    nodeData: nodeData,
    fallbackNodeData: fallbackNodeData,
    modelId: _0x47de05,
    generationParams: plainObject2,
    minSide: minSide,
    getRefKindByNodeType: _0x5d5787,
    inputKinds: _0x20a5ff,
    resultMediaElement: _0x4e2eac,
    resultFields: _0x403312,
    mediaSelector: _0x4e068e
  });
  return {
    payload: {
      ...plainObject,
      ...generationModelSelectionDisplayPatch
    },
    displayPatch: generationModelSelectionDisplayPatch
  };
}
export function parseImageDisplayAspectRatio(_0x3d87f0) {
  if (isAdaptiveImageRatio(_0x3d87f0)) {
    return null;
  }
  const _0x1fb108 = String(_0x3d87f0 || "").trim().replace(/[：∶﹕]/g, ":").replace(/\s+/g, "");
  const _0x48da47 = _0x1fb108.match(/^(\d+(?:\.\d+)?):(\d+(?:\.\d+)?)$/);
  if (!_0x48da47) {
    return null;
  }
  const float = Number.parseFloat(_0x48da47[1]);
  const float2 = Number.parseFloat(_0x48da47[2]);
  if (!Number.isFinite(float) || !Number.isFinite(float2)) {
    return null;
  }
  if (float <= 0 || float2 <= 0) {
    return null;
  }
  return {
    width: float,
    height: float2,
    label: float + ":" + float2
  };
}
export function buildImageDisplayRatioResizePatch({
  nodeData = {},
  ratioValue = "",
  minSide = AI_GENERATION_NODE_SHORT_SIDE
} = {}) {
  const imageDisplayAspectRatio = parseImageDisplayAspectRatio(ratioValue);
  if (!imageDisplayAspectRatio) {
    return {};
  }
  const _0x5f5b96 = Math.max(1, Math.round(Number(minSide) || AI_GENERATION_NODE_SHORT_SIDE));
  const _0x3c27d2 = Math.max(1, Math.round(Number(nodeData?.width) || _0x5f5b96));
  const _0x4689d9 = Math.max(1, Math.round(Number(nodeData?.height) || _0x5f5b96));
  const _0xcbd977 = Number.isFinite(Number(nodeData?.x)) ? Number(nodeData.x) : 0;
  const _0x2dd32f = Number.isFinite(Number(nodeData?.y)) ? Number(nodeData.y) : 0;
  let _0x4eee8f;
  let _0x5bcdec;
  if (imageDisplayAspectRatio.width >= imageDisplayAspectRatio.height) {
    _0x5bcdec = _0x5f5b96;
    _0x4eee8f = Math.round(imageDisplayAspectRatio.width / imageDisplayAspectRatio.height * _0x5f5b96);
  } else {
    _0x4eee8f = _0x5f5b96;
    _0x5bcdec = Math.round(imageDisplayAspectRatio.height / imageDisplayAspectRatio.width * _0x5f5b96);
  }
  if (_0x4eee8f === _0x3c27d2 && _0x5bcdec === _0x4689d9) {
    return {};
  }
  const _0x385d5d = _0x4eee8f - _0x3c27d2;
  const _0x9de4c0 = _0x5bcdec - _0x4689d9;
  return {
    width: _0x4eee8f,
    height: _0x5bcdec,
    x: Math.round(_0xcbd977 - _0x385d5d / 2),
    y: Math.round(_0x2dd32f - _0x9de4c0)
  };
}
function buildExactRatioLabelForDisplay(_0x40e4ad, _0x4b2482) {
  const _0x4593d6 = Number(_0x40e4ad) || 0;
  const _0x9ee947 = Number(_0x4b2482) || 0;
  if (_0x4593d6 <= 0 || _0x9ee947 <= 0) {
    return null;
  }
  return _0x4593d6 + ":" + _0x9ee947;
}
function getMediaSizeForRatioDisplay(_0x2c6aff, _0x1cbaf3, _0x186975 = null, _0x45a74b = "img, video") {
  return getGenerationRatioSizeWithDom({
    nodeId: _0x2c6aff,
    nodeData: _0x1cbaf3,
    edge: _0x186975,
    mediaSelector: _0x45a74b,
    includeNodeFrame: true
  }) || {
    width: 0,
    height: 0
  };
}
function isAcceptedRatioInputKind(_0x13e769, _0x20c61b, _0x203a7b, _0x1e3cee) {
  const _0x336ea8 = String(_0x13e769?.refSlot || "").toLowerCase();
  if (_0x336ea8.includes("mask")) {
    return false;
  }
  const _0x22f1ed = _0x20c61b?.[_0x13e769?.sourceId];
  const _0x2be8b6 = String(_0x22f1ed?.type || "");
  const _0x572c8e = typeof _0x1e3cee === "function" ? _0x1e3cee(_0x2be8b6) : "";
  if (_0x572c8e && _0x203a7b.has(_0x572c8e)) {
    return true;
  }
  const _0x3a740d = _0x2be8b6.toLowerCase();
  return Array.from(_0x203a7b).some(_0xa211b4 => _0x3a740d === _0xa211b4 || _0x3a740d === "source-" + _0xa211b4 || _0x3a740d === "ai-" + _0xa211b4);
}
export function resolveImageSchemaAdaptiveRatioDisplayValue({
  store: _0x21389c,
  nodeId: _0x5ff9ce,
  nodeData: _0x384e85,
  fallbackNodeData: _0x4e1c79,
  getRefKindByNodeType: _0x454db1,
  inputKinds = ["image"],
  resultMediaElement = null,
  resultFields = ["images", "localPath", "thumbUrl", "imageUrl", "sourceUrl", "thumbId", "sourceId"],
  mediaSelector = "img, video"
} = {}) {
  const storeState = readStoreState(_0x21389c);
  const nodes = storeState.nodes || {};
  const _0x50e53e = _0x384e85 || nodes?.[_0x5ff9ce] || _0x4e1c79 || {};
  const set = new Set((Array.isArray(inputKinds) ? inputKinds : ["image"]).map(_0x5af66d => String(_0x5af66d || "").trim()).filter(Boolean));
  const _0x5e1bf2 = typeof _0x21389c?.getIncomingEdges === "function" ? _0x21389c.getIncomingEdges(_0x5ff9ce) : [];
  const _0x4b3063 = _0x5e1bf2.filter(_0x35fc51 => isAcceptedRatioInputKind(_0x35fc51, nodes, set, _0x454db1));
  if (_0x4b3063.length > 0) {
    const generationRatioSourceEdge = pickGenerationRatioSourceEdge(_0x4b3063, _0x50e53e);
    const _0x37b344 = nodes?.[generationRatioSourceEdge?.sourceId];
    const mediaSizeForRatioDisplay = getMediaSizeForRatioDisplay(generationRatioSourceEdge?.sourceId, _0x37b344, generationRatioSourceEdge, mediaSelector);
    return buildExactRatioLabelForDisplay(mediaSizeForRatioDisplay.width, mediaSizeForRatioDisplay.height) || "1:1";
  }
  const _0x30a225 = resultFields.some(_0x3dab30 => {
    const _0x6227c7 = _0x50e53e?.[_0x3dab30];
    if (Array.isArray(_0x6227c7)) {
      return _0x6227c7.length > 0;
    } else {
      return Boolean(_0x6227c7);
    }
  });
  if (_0x30a225) {
    const naturalWidth = resultMediaElement?.naturalWidth || resultMediaElement?.videoWidth || Number(_0x50e53e?.width) || 0;
    const naturalHeight = resultMediaElement?.naturalHeight || resultMediaElement?.videoHeight || Number(_0x50e53e?.height) || 0;
    return buildExactRatioLabelForDisplay(naturalWidth, naturalHeight) || "1:1";
  }
  return "1:1";
}
export function buildImageSchemaAspectRatioDisplayPatch({
  store: _0x4d6f13,
  nodeId: _0xbc76a6,
  nodeData: _0x283bcd,
  fallbackNodeData: _0x10826d,
  ratioValue = "",
  minSide = AI_GENERATION_NODE_SHORT_SIDE,
  getRefKindByNodeType: _0x569826,
  inputKinds: _0x49587a,
  resultMediaElement: _0x3364b2,
  resultFields: _0xc9ddb5,
  mediaSelector: _0x14ae53
} = {}) {
  const _0x1b5af1 = readStoreState(_0x4d6f13).nodes?.[_0xbc76a6];
  if (!_0x1b5af1 && !_0x283bcd && !_0x10826d) {
    return {};
  }
  const _0x396af8 = _0x283bcd || _0x1b5af1 || _0x10826d || {};
  const _0x3c3751 = isAdaptiveImageAspectRatioValue(ratioValue) ? resolveImageSchemaAdaptiveRatioDisplayValue({
    store: _0x4d6f13,
    nodeId: _0xbc76a6,
    nodeData: _0x396af8,
    fallbackNodeData: _0x10826d,
    getRefKindByNodeType: _0x569826,
    inputKinds: _0x49587a,
    resultMediaElement: _0x3364b2,
    resultFields: _0xc9ddb5,
    mediaSelector: _0x14ae53
  }) : ratioValue;
  return buildImageDisplayRatioResizePatch({
    nodeData: _0x396af8,
    ratioValue: _0x3c3751,
    minSide: minSide
  });
}
export const GENERATION_RATIO_RESIZE_ANIMATION_MS = 280;
export function armImageSchemaRatioResizeAnimation(_0x4c0bef, _0x2ea418, _0xdd8320 = GENERATION_RATIO_RESIZE_ANIMATION_MS) {
  const element_3613ef = typeof document !== "undefined" && typeof document.getElementById === "function" ? document.getElementById(_0x2ea418) : null;
  if (!element_3613ef || !_0x4c0bef) {
    return;
  }
  const _ratioAnimWrapperEl = _0x4c0bef._ratioAnimWrapperEl;
  if (_ratioAnimWrapperEl && _ratioAnimWrapperEl !== element_3613ef) {
    _ratioAnimWrapperEl.classList?.remove("is-ratio-animating");
  }
  _0x4c0bef._ratioAnimWrapperEl = element_3613ef;
  element_3613ef.classList.add("is-ratio-animating");
  if (_0x4c0bef._ratioAnimTimer) {
    clearTimeout(_0x4c0bef._ratioAnimTimer);
  }
  const _0x4fa034 = setTimeout(() => {
    if (_0x4c0bef._ratioAnimTimer !== _0x4fa034) {
      return;
    }
    element_3613ef.classList.remove("is-ratio-animating");
    _0x4c0bef._ratioAnimTimer = null;
    if (_0x4c0bef._ratioAnimWrapperEl === element_3613ef) {
      _0x4c0bef._ratioAnimWrapperEl = null;
    }
  }, _0xdd8320 + 80);
  _0x4c0bef._ratioAnimTimer = _0x4fa034;
}
function clearRatioResizePreviewTransform(_0x36d8d7) {
  if (!_0x36d8d7?.style) {
    return;
  }
  _0x36d8d7.style.transformOrigin = "";
  _0x36d8d7.style.transform = "";
}
function cancelPendingRatioResizeFlipStart(_0x4d02a3) {
  const _ratioFlipStartCancel = _0x4d02a3?._ratioFlipStartCancel;
  _0x4d02a3._ratioFlipStartCancel = null;
  if (typeof _ratioFlipStartCancel === "function") {
    _ratioFlipStartCancel();
  }
}
export function animateImageSchemaRatioResizeFlip(_0x20ad3d, {
  nodeId: _0x62b506,
  previewEl: _0x404fba,
  nodeData: _0x572a2c,
  patch: _0x5bd814,
  ms = GENERATION_RATIO_RESIZE_ANIMATION_MS,
  deferStart = true,
  forceLayout = true
} = {}) {
  if (!_0x20ad3d || !_0x404fba || typeof _0x404fba.animate !== "function") {
    return;
  }
  const _0x40bbf2 = Math.max(1, Number(_0x572a2c?.width) || Number(_0x5bd814?.width) || 1);
  const _0xba2b11 = Math.max(1, Number(_0x572a2c?.height) || Number(_0x5bd814?.height) || 1);
  const _0x5966d0 = Math.max(1, Number(_0x5bd814?.width) || _0x40bbf2);
  const _0x4d5ae4 = Math.max(1, Number(_0x5bd814?.height) || _0xba2b11);
  if (_0x40bbf2 === _0x5966d0 && _0xba2b11 === _0x4d5ae4) {
    return;
  }
  const _0xa655db = _0x40bbf2 / _0x5966d0;
  const _0x1e02cc = _0xba2b11 / _0x4d5ae4;
  const _0x92dbbe = "scaleX(" + _0xa655db + ") scaleY(" + _0x1e02cc + ")";
  const _0x5f5bfb = (Number(_0x20ad3d._ratioFlipGeneration) || 0) + 1;
  const _ratioFlipPreviewEl = _0x20ad3d._ratioFlipPreviewEl;
  _0x20ad3d._ratioFlipGeneration = _0x5f5bfb;
  cancelPendingRatioResizeFlipStart(_0x20ad3d);
  const _ratioFlipAnim = _0x20ad3d._ratioFlipAnim;
  _0x20ad3d._ratioFlipAnim = null;
  _ratioFlipAnim?.cancel?.();
  if (_ratioFlipPreviewEl && _ratioFlipPreviewEl !== _0x404fba) {
    clearRatioResizePreviewTransform(_ratioFlipPreviewEl);
  }
  _0x20ad3d._ratioFlipPreviewEl = _0x404fba;
  let _0x3212c8 = null;
  const _0x1c317e = () => {
    if (_0x20ad3d._ratioFlipAnim === _0x3212c8) {
      _0x20ad3d._ratioFlipAnim = null;
    }
    if (_0x20ad3d._ratioFlipGeneration !== _0x5f5bfb) {
      return;
    }
    clearRatioResizePreviewTransform(_0x404fba);
    if (_0x20ad3d._ratioFlipPreviewEl === _0x404fba) {
      _0x20ad3d._ratioFlipPreviewEl = null;
    }
  };
  _0x404fba.style.transition = "none";
  _0x404fba.style.transformOrigin = "bottom center";
  _0x404fba.style.transform = _0x92dbbe;
  if (forceLayout) {
    _0x404fba.offsetWidth;
  }
  const _0x4919c0 = () => {
    if (_0x20ad3d._ratioFlipGeneration !== _0x5f5bfb) {
      return;
    }
    _0x20ad3d._ratioFlipStartCancel = null;
    if (typeof document !== "undefined" && typeof document.getElementById === "function" && !document.getElementById(_0x62b506)) {
      _0x1c317e();
      return;
    }
    _0x3212c8 = _0x404fba.animate([{
      transform: _0x92dbbe
    }, {
      transform: "none"
    }], {
      duration: ms,
      easing: "cubic-bezier(0.25, 0.46, 0.45, 0.94)",
      fill: "forwards"
    });
    _0x20ad3d._ratioFlipAnim = _0x3212c8;
    _0x3212c8.onfinish = _0x1c317e;
    _0x3212c8.oncancel = _0x1c317e;
  };
  if (!deferStart) {
    _0x4919c0();
    return;
  }
  if (typeof requestAnimationFrame === "function") {
    const _0x1c5a33 = requestAnimationFrame(_0x4919c0);
    _0x20ad3d._ratioFlipStartCancel = () => {
      if (typeof cancelAnimationFrame === "function") {
        cancelAnimationFrame(_0x1c5a33);
      }
    };
    return;
  }
  const _0x41dd94 = setTimeout(_0x4919c0, 0);
  _0x20ad3d._ratioFlipStartCancel = () => clearTimeout(_0x41dd94);
}
export function disposeImageSchemaRatioResizeAnimation(_0x16ded3, {
  nodeId: _0x1b2c5c,
  previewEl: _0x22c7ac
} = {}) {
  if (!_0x16ded3) {
    return;
  }
  _0x16ded3._ratioFlipGeneration = (Number(_0x16ded3._ratioFlipGeneration) || 0) + 1;
  cancelPendingRatioResizeFlipStart(_0x16ded3);
  const _ratioFlipAnim = _0x16ded3._ratioFlipAnim;
  _0x16ded3._ratioFlipAnim = null;
  _ratioFlipAnim?.cancel?.();
  const _ratioFlipPreviewEl = _0x16ded3._ratioFlipPreviewEl;
  clearRatioResizePreviewTransform(_ratioFlipPreviewEl);
  if (_0x22c7ac && _0x22c7ac !== _ratioFlipPreviewEl) {
    clearRatioResizePreviewTransform(_0x22c7ac);
  }
  _0x16ded3._ratioFlipPreviewEl = null;
  if (_0x16ded3._ratioAnimTimer) {
    clearTimeout(_0x16ded3._ratioAnimTimer);
  }
  _0x16ded3._ratioAnimTimer = null;
  const _ratioAnimWrapperEl = _0x16ded3._ratioAnimWrapperEl;
  _ratioAnimWrapperEl?.classList?.remove("is-ratio-animating");
  const element_52d2d1 = typeof document !== "undefined" && typeof document.getElementById === "function" && _0x1b2c5c ? document.getElementById(_0x1b2c5c) : null;
  if (element_52d2d1 && element_52d2d1 !== _ratioAnimWrapperEl) {
    element_52d2d1.classList?.remove("is-ratio-animating");
  }
  _0x16ded3._ratioAnimWrapperEl = null;
}
export function applyImageSchemaRatioResizeAnimation(_0x68cb93, {
  nodeId: _0x1eeed0,
  previewEl: _0x30a482,
  nodeData: _0x3b1bcb,
  patch: _0x43046b,
  ms = GENERATION_RATIO_RESIZE_ANIMATION_MS
} = {}) {
  if (!_0x43046b || Object.keys(_0x43046b).length === 0) {
    return;
  }
  armImageSchemaRatioResizeAnimation(_0x68cb93, _0x1eeed0, ms);
  animateImageSchemaRatioResizeFlip(_0x68cb93, {
    nodeId: _0x1eeed0,
    previewEl: _0x30a482,
    nodeData: _0x3b1bcb,
    patch: _0x43046b,
    ms: ms
  });
}
