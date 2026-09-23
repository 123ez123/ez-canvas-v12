const LOW_ZOOM_BODY_CLASS = "is-zoom-low";
export const CANVAS_LOW_ZOOM_LOD_THRESHOLD = 0.45;
export const CANVAS_IMAGE_THUMB_MAX_EDGE_PX = 320;
export const CANVAS_IMAGE_LOD_DOWNGRADE_RATIO = 0.82;
export const MEDIA_LOD_MODE_ATTR = "mediaLodMode";
export const MEDIA_LOD_MODE_THUMB = "thumb";
export const MEDIA_LOD_MODE_FULL = "full";
export const MEDIA_LOD_HOVER_PROMOTED_CLASS = "media-lod-hover-promoted";
const PROMOTED_NODE_CLASSES = ["selected", "v2-selected", "selection-related", "conn-src", "conn-hoverTarget", MEDIA_LOD_HOVER_PROMOTED_CLASS];
function hashImageDisplayVersionKey(_0x19a7e8 = "") {
  const _0x1384eb = String(_0x19a7e8 || "");
  let _0x5e418e = 2166136261;
  for (let _0x2b7c7d = 0; _0x2b7c7d < _0x1384eb.length; _0x2b7c7d += 1) {
    _0x5e418e ^= _0x1384eb.charCodeAt(_0x2b7c7d);
    _0x5e418e = Math.imul(_0x5e418e, 16777619);
  }
  return (_0x5e418e >>> 0).toString(36);
}
export function versionCanvasImageDisplayUrl(_0x5190ab = "", _0x2d2cf1 = "") {
  const _0x313597 = String(_0x5190ab || "").trim();
  const _0x5cfaad = String(_0x2d2cf1 || "").trim();
  if (!_0x313597 || !_0x5cfaad) {
    return _0x313597;
  }
  if (/^(?:https?:\/\/|\/\/|data:image\/|blob:|aic-local-preview:)/i.test(_0x313597)) {
    return _0x313597;
  }
  const _0x13c79f = _0x313597.indexOf("#");
  const _0x180480 = _0x13c79f >= 0 ? _0x313597.slice(0, _0x13c79f) : _0x313597;
  const _0x2fa467 = _0x13c79f >= 0 ? _0x313597.slice(_0x13c79f) : "";
  const _0x58e7f6 = _0x180480.includes("?") ? "&" : "?";
  return "" + _0x180480 + _0x58e7f6 + "aicv=" + hashImageDisplayVersionKey(_0x5cfaad) + _0x2fa467;
}
export function buildCanvasImageResultIdentityKey(asset = {}, _0x49d41d = {}, _0x4eb7cb = 0) {
  return [_0x4eb7cb, asset?.assetId, asset?.sourceId, asset?.thumbId, asset?.localPath, asset?.originalLocalPath, asset?.displayLocalPath, asset?.thumbLocalPath, asset?.sourceUrl, asset?.imageUrl, asset?.thumbUrl, asset?.url, asset?.resultUrl, asset?.remoteFallbackUrl, asset?.metadata?.taskId, asset?.metadata?.requestId, _0x49d41d?.generationStartTime, _0x49d41d?.generationDuration, _0x49d41d?.rhTaskId, _0x49d41d?.asyncTaskId, _0x49d41d?.dreaminaSubmitId].map(_0x1a52e0 => String(_0x1a52e0 ?? "").trim()).join("|");
}
function getStateSnapshot(_0x100fc0) {
  if (!_0x100fc0) {
    return {};
  }
  if (typeof _0x100fc0.getStateRaw === "function") {
    return _0x100fc0.getStateRaw() || {};
  }
  if (typeof _0x100fc0.getState === "function") {
    return _0x100fc0.getState() || {};
  }
  return {};
}
function getNodeElement({
  nodeId = "",
  rootEl = null,
  documentRef = globalThis.document
} = {}) {
  const _0xa32458 = rootEl?.closest?.(".v2-node");
  if (_0xa32458) {
    return _0xa32458;
  }
  const _0x3b99c4 = String(nodeId || "").trim();
  if (_0x3b99c4) {
    return documentRef?.getElementById?.(_0x3b99c4) || null;
  } else {
    return null;
  }
}
export function isCanvasLowZoomActive(_0x350520 = globalThis.document) {
  return !!_0x350520?.body?.classList?.contains(LOW_ZOOM_BODY_CLASS);
}
export function setNodeMediaLodHoverPromoted(_0x1f681f = null, _0x12cc43 = false) {
  const nodeElement = getNodeElement({
    rootEl: _0x1f681f
  });
  if (!nodeElement?.classList) {
    return false;
  }
  if (typeof nodeElement.classList.toggle === "function") {
    nodeElement.classList.toggle(MEDIA_LOD_HOVER_PROMOTED_CLASS, !!_0x12cc43);
    return true;
  }
  if (_0x12cc43) {
    nodeElement.classList.add?.(MEDIA_LOD_HOVER_PROMOTED_CLASS);
  } else {
    nodeElement.classList.remove?.(MEDIA_LOD_HOVER_PROMOTED_CLASS);
  }
  return true;
}
function isNodeMediaLodThumbActive({
  nodeId = "",
  rootEl = null,
  documentRef = globalThis.document
} = {}) {
  const nodeElement = getNodeElement({
    nodeId: nodeId,
    rootEl: rootEl,
    documentRef: documentRef
  });
  const _0x5dd958 = String(nodeElement?.dataset?.[MEDIA_LOD_MODE_ATTR] || "").trim();
  if (_0x5dd958) {
    return _0x5dd958 === MEDIA_LOD_MODE_THUMB;
  }
  return isCanvasLowZoomActive(documentRef);
}
export function isNodePromotedForFullImage({
  nodeId = "",
  rootEl = null,
  store = null,
  documentRef = globalThis.document
} = {}) {
  const _0x588d7b = String(nodeId || "").trim();
  const stateSnapshot = getStateSnapshot(store);
  const _0x1d7300 = Array.isArray(stateSnapshot?.selectedNodeIds) ? stateSnapshot.selectedNodeIds : [];
  if (_0x588d7b && _0x1d7300.some(_0x5ccf95 => String(_0x5ccf95 || "") === _0x588d7b)) {
    return true;
  }
  const nodeElement = getNodeElement({
    nodeId: _0x588d7b,
    rootEl: rootEl,
    documentRef: documentRef
  });
  if (!nodeElement) {
    return false;
  }
  return PROMOTED_NODE_CLASSES.some(_0x6dbb18 => nodeElement.classList?.contains(_0x6dbb18));
}
export function shouldUseLowZoomImageThumbnail({
  nodeId = "",
  rootEl = null,
  documentRef = globalThis.document
} = {}) {
  return isNodeMediaLodThumbActive({
    nodeId: nodeId,
    rootEl: rootEl,
    documentRef: documentRef
  });
}
function toPositiveNumber(_0x148dd1) {
  const _0x4575d1 = Number(_0x148dd1);
  if (Number.isFinite(_0x4575d1) && _0x4575d1 > 0) {
    return _0x4575d1;
  } else {
    return 0;
  }
}
function getPrimaryImageMetadata(_0x1c808d = {}) {
  const _0x31c39c = Array.isArray(_0x1c808d?.images) ? _0x1c808d.images : [];
  const _0x5013a5 = Number(_0x1c808d?.mainImageIndex);
  const _0x204a75 = Number.isFinite(_0x5013a5) ? Math.max(0, Math.min(_0x31c39c.length - 1, Math.trunc(_0x5013a5))) : 0;
  return _0x31c39c[_0x204a75] || _0x31c39c[0] || {};
}
function pickPositiveNumber(..._0x46dd57) {
  for (const _0x4afdb4 of _0x46dd57) {
    const _0x582e03 = toPositiveNumber(_0x4afdb4);
    if (_0x582e03 > 0) {
      return _0x582e03;
    }
  }
  return 0;
}
export function getCanvasImageIntrinsicPixelSize(_0x8b670c = {}) {
  const primaryImageMetadata = getPrimaryImageMetadata(_0x8b670c);
  return {
    width: pickPositiveNumber(primaryImageMetadata.originalWidth, primaryImageMetadata.naturalWidth, primaryImageMetadata.imageWidth, _0x8b670c.originalWidth, _0x8b670c.naturalWidth, _0x8b670c.imageWidth),
    height: pickPositiveNumber(primaryImageMetadata.originalHeight, primaryImageMetadata.naturalHeight, primaryImageMetadata.imageHeight, _0x8b670c.originalHeight, _0x8b670c.naturalHeight, _0x8b670c.imageHeight)
  };
}
export function getCanvasImageThumbPixelSize(node = {}) {
  const primaryImageMetadata = getPrimaryImageMetadata(node);
  const positiveNumber = pickPositiveNumber(primaryImageMetadata.thumbWidth, primaryImageMetadata.thumbnailWidth, node.thumbWidth, node.thumbnailWidth);
  const positiveNumber2 = pickPositiveNumber(primaryImageMetadata.thumbHeight, primaryImageMetadata.thumbnailHeight, node.thumbHeight, node.thumbnailHeight);
  if (positiveNumber > 0 && positiveNumber2 > 0) {
    return {
      width: positiveNumber,
      height: positiveNumber2
    };
  }
  const canvasImageIntrinsicPixelSize = getCanvasImageIntrinsicPixelSize(node);
  const width = canvasImageIntrinsicPixelSize.width || toPositiveNumber(node?.width);
  const height = canvasImageIntrinsicPixelSize.height || toPositiveNumber(node?.height);
  if (!(width > 0) || !(height > 0)) {
    return {
      width: 0,
      height: 0
    };
  }
  const _0x79db27 = Math.min(1, CANVAS_IMAGE_THUMB_MAX_EDGE_PX / Math.max(width, height));
  return {
    width: width * _0x79db27,
    height: height * _0x79db27
  };
}
export function getCanvasImageRequiredPixelSize(node = {}, _0x146982 = {}, {
  devicePixelRatio: _0x5f5379
} = {}) {
  const _0x4edea6 = toPositiveNumber(_0x146982?.zoom) || 1;
  const _0x5c29e7 = toPositiveNumber(_0x5f5379) || toPositiveNumber(_0x146982?.devicePixelRatio) || toPositiveNumber(_0x146982?.dpr) || toPositiveNumber(globalThis.devicePixelRatio) || 1;
  return {
    width: toPositiveNumber(node?.width) * _0x4edea6 * _0x5c29e7,
    height: toPositiveNumber(node?.height) * _0x4edea6 * _0x5c29e7,
    zoom: _0x4edea6,
    devicePixelRatio: _0x5c29e7
  };
}
export function resolveCanvasImageLodMode({
  node = {},
  viewport = {},
  previousMode = "",
  devicePixelRatio: _0x4ef2e3,
  interactionBusy = false
} = {}) {
  const _0xb10ab2 = previousMode === MEDIA_LOD_MODE_THUMB ? MEDIA_LOD_MODE_THUMB : previousMode === MEDIA_LOD_MODE_FULL ? MEDIA_LOD_MODE_FULL : "";
  if (interactionBusy && _0xb10ab2 === MEDIA_LOD_MODE_FULL) {
    return MEDIA_LOD_MODE_FULL;
  }
  const canvasImageRequiredPixelSize = getCanvasImageRequiredPixelSize(node, viewport, {
    devicePixelRatio: _0x4ef2e3
  });
  const canvasImageThumbPixelSize = getCanvasImageThumbPixelSize(node);
  if (!(canvasImageRequiredPixelSize.width > 0) || !(canvasImageRequiredPixelSize.height > 0) || !(canvasImageThumbPixelSize.width > 0) || !(canvasImageThumbPixelSize.height > 0)) {
    return MEDIA_LOD_MODE_FULL;
  }
  const _0x1a1a82 = _0xb10ab2 === MEDIA_LOD_MODE_FULL ? CANVAS_IMAGE_LOD_DOWNGRADE_RATIO : 1;
  const _0x463fc5 = canvasImageRequiredPixelSize.width <= canvasImageThumbPixelSize.width * _0x1a1a82 && canvasImageRequiredPixelSize.height <= canvasImageThumbPixelSize.height * _0x1a1a82;
  if (_0x463fc5) {
    return MEDIA_LOD_MODE_THUMB;
  } else {
    return MEDIA_LOD_MODE_FULL;
  }
}
export function pickImageLodUrl({
  mainUrl = "",
  thumbUrl = "",
  lowZoomThumbnail = false
} = {}) {
  const _0x25279c = String(mainUrl || "").trim();
  const _0x45853c = String(thumbUrl || "").trim();
  if (lowZoomThumbnail && _0x45853c) {
    return {
      url: _0x45853c,
      lod: _0x45853c && _0x45853c !== _0x25279c ? "thumb" : "full"
    };
  }
  return {
    url: _0x25279c || _0x45853c,
    lod: "full"
  };
}
