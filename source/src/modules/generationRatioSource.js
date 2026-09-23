import { getModelManifest } from "../manifests/index.js";
function toPositiveDimension(_0x5c894d) {
  const _0x4b81aa = Number(_0x5c894d);
  if (Number.isFinite(_0x4b81aa) && _0x4b81aa > 0) {
    return _0x4b81aa;
  } else {
    return 0;
  }
}
function pickPositiveDimension(..._0x546502) {
  for (const _0x5167a2 of _0x546502) {
    const _0x4dc371 = toPositiveDimension(_0x5167a2);
    if (_0x4dc371 > 0) {
      return _0x4dc371;
    }
  }
  return 0;
}
function pickIndexedItem(_0x2434a4, _0x20c48d, _0xfcff17 = "") {
  const _0x449b17 = Array.isArray(_0x2434a4) ? _0x2434a4 : [];
  if (_0x449b17.length === 0) {
    return null;
  }
  const _0x4ee80f = String(_0xfcff17 || "").trim();
  if (_0x4ee80f) {
    const _0x36a535 = _0x449b17.find(asset => {
      const _0x560683 = String(asset?.originalLocalPath || "").trim() || String(asset?.localPath || "").trim() || String(asset?.videoUrl || "").trim() || String(asset?.imageUrl || "").trim() || String(asset?.sourceUrl || "").trim() || String(asset?.thumbUrl || "").trim();
      return _0x560683 === _0x4ee80f;
    });
    if (_0x36a535) {
      return _0x36a535;
    }
  }
  const _0x4e6418 = Number(_0x20c48d);
  const _0x2ec757 = Number.isFinite(_0x4e6418) ? Math.max(0, Math.trunc(_0x4e6418)) : 0;
  return _0x449b17[Math.min(_0x2ec757, _0x449b17.length - 1)] || null;
}
function normalizeSourceIndex(_0x8a8c9f) {
  const _0x3274af = Number(_0x8a8c9f);
  if (Number.isFinite(_0x3274af) && _0x3274af >= 0) {
    return Math.trunc(_0x3274af);
  } else {
    return null;
  }
}
export function getGenerationDisplayRatioSourceConfig(_0x21204c = {}) {
  const _0x39717e = typeof _0x21204c === "string" ? _0x21204c : _0x21204c?.model || _0x21204c?.modelId;
  const modelManifest = getModelManifest(_0x39717e);
  const displayAspectRatioSource = modelManifest?.inputSlots?.displayAspectRatioSource;
  if (!displayAspectRatioSource || typeof displayAspectRatioSource !== "object" || Array.isArray(displayAspectRatioSource)) {
    return null;
  }
  const _0x3d5a3e = Array.from(new Set([String(displayAspectRatioSource.slot || displayAspectRatioSource.refSlot || "").trim(), ...(Array.isArray(displayAspectRatioSource.slots) ? displayAspectRatioSource.slots : [])].map(_0x6d2289 => String(_0x6d2289 || "").trim()).filter(Boolean)));
  const _0x2a9d27 = String(displayAspectRatioSource.kind || "").trim();
  const sourceIndex = normalizeSourceIndex(displayAspectRatioSource.inputIndex ?? displayAspectRatioSource.index);
  const sourceIndex2 = normalizeSourceIndex(displayAspectRatioSource.fallbackIndex ?? displayAspectRatioSource.inputIndex ?? displayAspectRatioSource.index);
  if (_0x3d5a3e.length === 0 && sourceIndex === null && sourceIndex2 === null) {
    return null;
  }
  return {
    ...(_0x2a9d27 ? {
      kind: _0x2a9d27
    } : {}),
    ...(_0x3d5a3e.length ? {
      slot: _0x3d5a3e[0],
      slots: _0x3d5a3e
    } : {}),
    ...(sourceIndex !== null ? {
      inputIndex: sourceIndex
    } : {}),
    ...(sourceIndex2 !== null ? {
      fallbackIndex: sourceIndex2
    } : {})
  };
}
export function getGenerationMediaItemSize(_0x4449b7 = {}) {
  const _0x2dce85 = _0x4449b7 && typeof _0x4449b7 === "object" ? _0x4449b7 : {};
  const _0x5ecc47 = _0x2dce85.metadata && typeof _0x2dce85.metadata === "object" ? _0x2dce85.metadata : {};
  const positiveDimension = pickPositiveDimension(_0x2dce85.originalWidth, _0x2dce85.imageWidth, _0x2dce85.videoWidth, _0x2dce85.naturalWidth, _0x2dce85.mediaWidth, _0x2dce85.width, _0x5ecc47.originalWidth, _0x5ecc47.imageWidth, _0x5ecc47.videoWidth, _0x5ecc47.width);
  const positiveDimension2 = pickPositiveDimension(_0x2dce85.originalHeight, _0x2dce85.imageHeight, _0x2dce85.videoHeight, _0x2dce85.naturalHeight, _0x2dce85.mediaHeight, _0x2dce85.height, _0x5ecc47.originalHeight, _0x5ecc47.imageHeight, _0x5ecc47.videoHeight, _0x5ecc47.height);
  if (positiveDimension > 0 && positiveDimension2 > 0) {
    return {
      width: positiveDimension,
      height: positiveDimension2
    };
  } else {
    return null;
  }
}
export function pickGenerationRatioSourceInput(_0x462fdb = {}, _0x17e7a3 = {}) {
  const _0x3c1f71 = _0x462fdb && typeof _0x462fdb === "object" && !Array.isArray(_0x462fdb) ? _0x462fdb : {};
  const _0xea45a6 = ["image", "video"].flatMap(_0x634d1a => {
    const _0x277d5a = _0x3c1f71[_0x634d1a] ?? _0x3c1f71[_0x634d1a + "s"] ?? [];
    const _0x32fc1d = Array.isArray(_0x277d5a) ? _0x277d5a : _0x277d5a ? [_0x277d5a] : [];
    return _0x32fc1d.filter(Boolean).map(_0x4340fd => ({
      item: _0x4340fd,
      kind: _0x634d1a
    }));
  });
  if (_0xea45a6.length === 0) {
    return null;
  }
  const generationDisplayRatioSourceConfig = getGenerationDisplayRatioSourceConfig(_0x17e7a3);
  const _0x3fba16 = generationDisplayRatioSourceConfig?.kind ? _0xea45a6.filter(({
    kind: _0xd6da6d
  }) => _0xd6da6d === generationDisplayRatioSourceConfig.kind) : _0xea45a6;
  const _0x1ece67 = _0x3fba16.length > 0 ? _0x3fba16 : _0xea45a6;
  const _0x4b76fd = Array.isArray(generationDisplayRatioSourceConfig?.slots) ? generationDisplayRatioSourceConfig.slots : generationDisplayRatioSourceConfig?.slot ? [generationDisplayRatioSourceConfig.slot] : [];
  for (const _0x69f2e4 of _0x4b76fd) {
    const _0xd908e1 = _0x1ece67.find(({
      item: _0x4027d0
    }) => String(_0x4027d0?.slotId || _0x4027d0?.refSlot || "").trim() === _0x69f2e4);
    if (_0xd908e1) {
      return _0xd908e1.item;
    }
  }
  const _0x3052e6 = generationDisplayRatioSourceConfig?.inputIndex !== undefined ? generationDisplayRatioSourceConfig.inputIndex : generationDisplayRatioSourceConfig?.fallbackIndex;
  if (Number.isInteger(_0x3052e6) && _0x3052e6 >= 0 && _0x3052e6 < _0x1ece67.length) {
    return _0x1ece67[_0x3052e6]?.item || null;
  }
  return _0x1ece67[0]?.item || null;
}
export function getGenerationInputRatioMediaSize(_0x281ec3 = {}, _0x529fed = {}) {
  return getGenerationMediaItemSize(pickGenerationRatioSourceInput(_0x281ec3, _0x529fed));
}
export function pickGenerationRatioSourceEdge(_0x25c3c5 = [], _0x3d8415 = {}) {
  const _0x54904e = Array.isArray(_0x25c3c5) ? _0x25c3c5.filter(Boolean) : [];
  if (_0x54904e.length === 0) {
    return null;
  }
  const generationDisplayRatioSourceConfig = getGenerationDisplayRatioSourceConfig(_0x3d8415);
  if (!generationDisplayRatioSourceConfig) {
    return _0x54904e[0] || null;
  }
  const _0x301c0d = Array.isArray(generationDisplayRatioSourceConfig.slots) ? generationDisplayRatioSourceConfig.slots : generationDisplayRatioSourceConfig.slot ? [generationDisplayRatioSourceConfig.slot] : [];
  for (const _0x295e8a of _0x301c0d) {
    const _0x14e7c5 = _0x54904e.find(_0x592348 => String(_0x592348?.refSlot || "").trim() === _0x295e8a);
    if (_0x14e7c5) {
      return _0x14e7c5;
    }
  }
  const _0x5d0616 = generationDisplayRatioSourceConfig.inputIndex !== undefined ? generationDisplayRatioSourceConfig.inputIndex : generationDisplayRatioSourceConfig.fallbackIndex;
  if (Number.isInteger(_0x5d0616) && _0x5d0616 >= 0 && _0x5d0616 < _0x54904e.length) {
    return _0x54904e[_0x5d0616] || null;
  }
  return _0x54904e[0] || null;
}
function getMainImageItem(_0x3157f8, _0x2e402c = null) {
  return pickIndexedItem(_0x3157f8?.images, _0x3157f8?.mainImageIndex, _0x2e402c?.sourceMediaKey);
}
function getMainVideoItem(_0x921f84, _0x40b980 = null) {
  return pickIndexedItem(_0x921f84?.videos, _0x921f84?.mainVideoIndex, _0x40b980?.sourceMediaKey);
}
function getDomMediaSizeByNodeId(_0x129dbb, _0x5bb0c6 = "img, video") {
  const _0x1e37a0 = typeof document !== "undefined" && typeof document.getElementById === "function" && _0x129dbb ? document.getElementById(_0x129dbb) : null;
  const _0x264e1f = _0x1e37a0?.querySelector?.(_0x5bb0c6);
  const positiveDimension = pickPositiveDimension(_0x264e1f?.naturalWidth, _0x264e1f?.videoWidth, _0x264e1f?.width);
  const positiveDimension2 = pickPositiveDimension(_0x264e1f?.naturalHeight, _0x264e1f?.videoHeight, _0x264e1f?.height);
  if (positiveDimension > 0 && positiveDimension2 > 0) {
    return {
      width: positiveDimension,
      height: positiveDimension2
    };
  } else {
    return null;
  }
}
export function getGenerationRatioMediaSize(node = {}, _0x49afd1 = null, {
  includeNodeFrame = false
} = {}) {
  const mainImageItem = getMainImageItem(node, _0x49afd1);
  const mainVideoItem = getMainVideoItem(node, _0x49afd1);
  const positiveDimension = pickPositiveDimension(_0x49afd1?.sourceMediaW, _0x49afd1?.sourceWidth, _0x49afd1?.mediaWidth, mainImageItem?.originalWidth, mainImageItem?.imageWidth, mainImageItem?.width, mainVideoItem?.videoWidth, mainVideoItem?.originalWidth, mainVideoItem?.width, node?.originalWidth, node?.naturalWidth, node?.imageWidth, node?.selectedVideoWidth, node?.videoWidth, node?.mediaWidth, includeNodeFrame ? node?.width : 0);
  const positiveDimension2 = pickPositiveDimension(_0x49afd1?.sourceMediaH, _0x49afd1?.sourceHeight, _0x49afd1?.mediaHeight, mainImageItem?.originalHeight, mainImageItem?.imageHeight, mainImageItem?.height, mainVideoItem?.videoHeight, mainVideoItem?.originalHeight, mainVideoItem?.height, node?.originalHeight, node?.naturalHeight, node?.imageHeight, node?.selectedVideoHeight, node?.videoHeight, node?.mediaHeight, includeNodeFrame ? node?.height : 0);
  if (positiveDimension > 0 && positiveDimension2 > 0) {
    return {
      width: positiveDimension,
      height: positiveDimension2
    };
  } else {
    return null;
  }
}
export function getGenerationRatioSizeWithDom({
  nodeId = "",
  nodeData = {},
  edge = null,
  mediaSelector = "img, video",
  includeNodeFrame = false
} = {}) {
  return getGenerationRatioMediaSize(nodeData, edge, {
    includeNodeFrame: false
  }) || getDomMediaSizeByNodeId(nodeId || nodeData?.id, mediaSelector) || getGenerationRatioMediaSize(nodeData, edge, {
    includeNodeFrame: includeNodeFrame
  });
}
