import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../../services/fileService.js";
import { createDropTargetSpatialQuery } from "./dropTargetSpatialQuery.js";
import { computeSingleNodeSnapGuides, computeMultiNodeSnapGuides, createNodeSpatialIndex, snapToCanvasGrid, worldToScreen } from "../../core/math.js";
import { markRendererNodeDragCommitHint } from "../../core/rendererCommitHints.js";
import { setNodeGeometryPreview, clearNodeGeometryPreview } from "../../core/nodeGeometryPreview.js";
import { beginNodeEditInteraction, deferNodeEditCompletion } from "../../core/nodeEditInteraction.js";
import { buildConnectionPathGeometry, resolveConnectionEndpoints } from "../../core/edgePathGeometry.js";
import { getStoryboardCellPixelBounds, getStoryboardCellIndexAtWorldPoint, getStoryboardCellMetrics, getStoryboardNearestCellIndexAtWorldPoint, isStoryboardCellEmpty, resolveStoryboardCellSourceIndex } from "../../core/storyboardCellUtils.js";
import { isPerfProbeEnabled, recordEdgeRedrawSample } from "../perf/perfProbe.js";
import { collectGroupContainmentReparentOps } from "../groupMembership.js";
import { saveOutputBlob } from "../project.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../../utils/localMediaPath.js";
import { getCollageItemIndexAtWorldPoint, resolveCollageItemFrames } from "../collage/collageFactory.js";
import { buildEmptyStoryboardCellForSlot, buildFrozenStoryboardCellFromSnapshot, buildStoryboardSourceCropExtract, buildStoryboardSourceCropExtractFromImage, dataImageUrlToBlob, getDataImageExtension, getImageElementDisplaySrc, getStoryboardCellDisplaySrc, getStoryboardNodeSourceContext, getStoryboardNodeSourceImageUrl, getStoryboardPieceSourceImageUrl, isDataImageRef, loadStoryboardSourceImage, normalizeStoryboardImageUrl, resolveCollagePayloadDisplaySnapshot, resolveStoryboardCellDisplaySnapshot, resolveStoryboardPayloadDisplaySnapshot, swapStoryboardCellsWithDisplaySnapshots, trimStoryboardImageRef } from "../storyboard/storyboardDisplaySnapshot.js";
const MINIMAP_LIVE_DRAG_DOT_LIMIT = 16;
function _looksLikeImageRef(_0x2a9c1d) {
  if (!_0x2a9c1d) {
    return false;
  }
  const _0x22e007 = String(_0x2a9c1d);
  if (_0x22e007.startsWith("data:image/")) {
    return true;
  }
  const _0x2650bd = _0x22e007.split("#")[0].split("?")[0];
  const _0x4b0cb6 = _0x2650bd.toLowerCase();
  if (_0x4b0cb6.endsWith(".mp4") || _0x4b0cb6.endsWith(".webm") || _0x4b0cb6.endsWith(".mov") || _0x4b0cb6.endsWith(".mkv") || _0x4b0cb6.endsWith(".mp3") || _0x4b0cb6.endsWith(".wav") || _0x4b0cb6.endsWith(".m4a") || _0x4b0cb6.endsWith(".aac") || _0x4b0cb6.endsWith(".ogg")) {
    return false;
  }
  if (_0x4b0cb6.endsWith(".png") || _0x4b0cb6.endsWith(".jpg") || _0x4b0cb6.endsWith(".jpeg") || _0x4b0cb6.endsWith(".webp") || _0x4b0cb6.endsWith(".gif") || _0x4b0cb6.endsWith(".bmp") || _0x4b0cb6.endsWith(".svg")) {
    return true;
  }
  return _0x22e007.startsWith("http://") || _0x22e007.startsWith("https://") || _0x22e007.startsWith("/") || _0x22e007.startsWith("aic-local-preview:") || _0x22e007.startsWith("blob:");
}
function _toPositiveNumber(_0x4a77a5, _0x3d5df9 = null) {
  const _0x434441 = Number(_0x4a77a5);
  if (Number.isFinite(_0x434441) && _0x434441 > 0) {
    return _0x434441;
  } else {
    return _0x3d5df9;
  }
}
function _getImagePayloadFromNode(_0x55aa83, asset) {
  if (!asset) {
    return null;
  }
  let _0x128d4e = "";
  let _0x3131d6 = null;
  let _0x3f8fc2 = null;
  let _0x3415e2 = null;
  let _0x591831 = null;
  let _0xcc95d = "";
  let _0x139fc5 = null;
  let _0x3e5765 = null;
  let _0x57a3f4 = null;
  let _0x4fcf13 = "";
  let _0x39c26e = null;
  let _0x17193e = null;
  let _0xe179c6 = null;
  let _0x48c6ba = null;
  let _0x45e109 = false;
  let _0x421f62 = false;
  let _0x30efe8 = "";
  let _0x3b1cf2 = null;
  let _0x1a261a = "";
  let _0xbf050e = null;
  let _0x4642d5 = "";
  if (Array.isArray(asset.images) && asset.images.length > 0) {
    let _0x40b60f = typeof asset.mainImageIndex === "number" ? asset.mainImageIndex : 0;
    if (_0x40b60f < 0 || _0x40b60f >= asset.images.length) {
      _0x40b60f = 0;
    }
    const _0x169fb4 = asset.images[_0x40b60f] || {};
    _0x45e109 = _0x169fb4.storyboardSourceCrop === true || !!_0x169fb4.sourceLocalPath || !!_0x169fb4.sourceUrl;
    _0x421f62 = _0x169fb4.storyboardExtractedCell === true || asset.storyboardExtractedCell === true;
    const storyboardSourceIndex = _0x169fb4.storyboardSourceIndex ?? asset.storyboardSourceIndex;
    const _0x5752da = Number(storyboardSourceIndex);
    if (Number.isInteger(_0x5752da) && _0x5752da >= 0) {
      _0x3b1cf2 = _0x5752da;
    }
    _0x1a261a = String(_0x169fb4.storyboardSourceNodeId || asset.storyboardSourceNodeId || "").trim();
    _0xbf050e = _0x169fb4.storyboardSourceLocalPath || asset.storyboardSourceLocalPath || null;
    _0x4642d5 = _0x169fb4.storyboardSourceUrl || asset.storyboardSourceUrl || "";
    _0x30efe8 = _0x169fb4.capturePreviewUrl || asset.capturePreviewUrl || "";
    _0x128d4e = _0x169fb4.imageUrl || _0x169fb4.url || _0x30efe8 || "";
    _0x3131d6 = _0x169fb4.localPath || asset.localPath || null;
    _0x3f8fc2 = _0x169fb4.originalLocalPath || asset.originalLocalPath || null;
    _0x3415e2 = _0x169fb4.displayLocalPath || asset.displayLocalPath || null;
    _0x591831 = _0x169fb4.thumbLocalPath || null;
    _0xcc95d = _0x169fb4.thumbUrl || "";
    _0x139fc5 = _0x169fb4.thumbId || null;
    _0x3e5765 = _0x169fb4.sourceId || null;
    _0xe179c6 = _0x169fb4.imageWidth || _0x169fb4.width || asset.imageWidth || null;
    _0x48c6ba = _0x169fb4.imageHeight || _0x169fb4.height || asset.imageHeight || null;
    if (_0x45e109) {
      _0x57a3f4 = _0x169fb4.sourceLocalPath || null;
      _0x4fcf13 = _0x169fb4.sourceUrl || "";
      _0x39c26e = _0x169fb4.sourceWidth || null;
      _0x17193e = _0x169fb4.sourceHeight || null;
    }
  } else {
    _0x45e109 = asset.storyboardSourceCrop === true || !!asset.sourceLocalPath || !!asset.sourceUrl;
    _0x421f62 = asset.storyboardExtractedCell === true;
    const _0x7f6ede = Number(asset.storyboardSourceIndex);
    if (Number.isInteger(_0x7f6ede) && _0x7f6ede >= 0) {
      _0x3b1cf2 = _0x7f6ede;
    }
    _0x1a261a = String(asset.storyboardSourceNodeId || "").trim();
    _0xbf050e = asset.storyboardSourceLocalPath || null;
    _0x4642d5 = asset.storyboardSourceUrl || "";
    _0x30efe8 = asset.capturePreviewUrl || (String(asset.src || "").startsWith("data:image/") ? asset.src : "");
    _0x128d4e = asset.imageUrl || asset.src || _0x30efe8 || "";
    _0x3131d6 = asset.localPath || null;
    _0x3f8fc2 = asset.originalLocalPath || null;
    _0x3415e2 = asset.displayLocalPath || null;
    _0x591831 = asset.thumbLocalPath || null;
    _0xcc95d = asset.thumbUrl || "";
    _0x139fc5 = asset.thumbId || null;
    _0x3e5765 = asset.sourceId || null;
    _0xe179c6 = asset.imageWidth || null;
    _0x48c6ba = asset.imageHeight || null;
    if (_0x45e109) {
      _0x57a3f4 = asset.sourceLocalPath || null;
      _0x4fcf13 = asset.sourceUrl || "";
      _0x39c26e = asset.sourceWidth || null;
      _0x17193e = asset.sourceHeight || null;
    }
  }
  if (!_0x128d4e && !_0x3131d6 && !_0x591831 && !_0xcc95d && !_0x139fc5 && !_0x3e5765 && !_0x30efe8 && !_0x57a3f4 && !_0x4fcf13) {
    return null;
  }
  if (_0x55aa83(asset, "source-image")) {
    if (_0x139fc5 || _0x3e5765) {
      return {
        url: _0x128d4e,
        localPath: _0x3131d6,
        originalLocalPath: _0x3f8fc2,
        displayLocalPath: _0x3415e2,
        thumbLocalPath: _0x591831,
        thumbUrl: _0xcc95d,
        thumbId: _0x139fc5,
        sourceId: _0x3e5765,
        sourceLocalPath: _0x57a3f4,
        sourceUrl: _0x4fcf13,
        sourceWidth: _0x39c26e,
        sourceHeight: _0x17193e,
        imageWidth: _0xe179c6,
        imageHeight: _0x48c6ba,
        storyboardSourceCrop: _0x45e109,
        storyboardExtractedCell: _0x421f62,
        capturePreviewUrl: _0x30efe8,
        storyboardSourceIndex: _0x3b1cf2,
        storyboardSourceNodeId: _0x1a261a,
        storyboardSourceLocalPath: _0xbf050e,
        storyboardSourceUrl: _0x4642d5
      };
    }
  }
  if (!_looksLikeImageRef(_0xcc95d) && !_looksLikeImageRef(_0x591831) && !_looksLikeImageRef(_0x3131d6) && !_looksLikeImageRef(_0x128d4e) && !_looksLikeImageRef(_0x30efe8) && !_looksLikeImageRef(_0x57a3f4) && !_looksLikeImageRef(_0x4fcf13)) {
    return null;
  }
  return {
    url: _0x128d4e,
    localPath: _0x3131d6,
    originalLocalPath: _0x3f8fc2,
    displayLocalPath: _0x3415e2,
    thumbLocalPath: _0x591831,
    thumbUrl: _0xcc95d,
    thumbId: _0x139fc5,
    sourceId: _0x3e5765,
    sourceLocalPath: _0x57a3f4,
    sourceUrl: _0x4fcf13,
    sourceWidth: _0x39c26e,
    sourceHeight: _0x17193e,
    imageWidth: _0xe179c6,
    imageHeight: _0x48c6ba,
    storyboardSourceCrop: _0x45e109,
    storyboardExtractedCell: _0x421f62,
    capturePreviewUrl: _0x30efe8,
    storyboardSourceIndex: _0x3b1cf2,
    storyboardSourceNodeId: _0x1a261a,
    storyboardSourceLocalPath: _0xbf050e,
    storyboardSourceUrl: _0x4642d5
  };
}
function _isCellEmpty(_0x215c8f) {
  return isStoryboardCellEmpty(_0x215c8f);
}
function _resolveStoryboardReplayDropContext(_0x503a29, _0x43b852) {
  if (!_0x503a29 || !_0x43b852) {
    return {
      isReplay: false
    };
  }
  const _0x58bda7 = Number(_0x503a29.storyboardSourceIndex);
  if (!Number.isInteger(_0x58bda7) || _0x58bda7 < 0) {
    return {
      isReplay: false
    };
  }
  const _0xf2d17d = String(_0x503a29.storyboardSourceNodeId || "").trim();
  const storyboardImageUrl = normalizeStoryboardImageUrl(_0x503a29.storyboardSourceLocalPath) || normalizeStoryboardImageUrl(_0x503a29.storyboardSourceUrl);
  const storyboardNodeSourceImageUrl = getStoryboardNodeSourceImageUrl(_0x43b852);
  const _0x1406c9 = !!_0xf2d17d && _0xf2d17d === String(_0x43b852.id);
  const _0x5e9fa8 = !!storyboardImageUrl && !!storyboardNodeSourceImageUrl && storyboardImageUrl === storyboardNodeSourceImageUrl;
  if (!_0x1406c9 && !_0x5e9fa8) {
    return {
      isReplay: false
    };
  }
  const storyboardNodeSourceContext = getStoryboardNodeSourceContext(_0x43b852);
  return {
    isReplay: true,
    sourceIndex: _0x58bda7,
    sourceLocalPath: storyboardNodeSourceContext.sourceLocalPath,
    sourceUrl: storyboardNodeSourceContext.sourceUrl,
    sourceWidth: Number(_0x43b852.storyboardSourceWidth || _0x43b852.sourceWidth) || null,
    sourceHeight: Number(_0x43b852.storyboardSourceHeight || _0x43b852.sourceHeight) || null
  };
}
function findStoryboardCellInfoAt(_0x6cdee, _0x1a868c, _0x2c76a5, _0x134411 = {}) {
  for (const _0x189909 of _0x2c76a5) {
    if (_0x189909.type !== "storyboard") {
      continue;
    }
    let storyboardCellIndexAtWorldPoint = getStoryboardCellIndexAtWorldPoint(_0x189909, _0x6cdee, _0x1a868c);
    if (storyboardCellIndexAtWorldPoint < 0 && _0x134411.nearestInGap === true) {
      storyboardCellIndexAtWorldPoint = getStoryboardNearestCellIndexAtWorldPoint(_0x189909, _0x6cdee, _0x1a868c);
    }
    if (storyboardCellIndexAtWorldPoint >= 0) {
      return {
        nodeId: _0x189909.id,
        cellIndex: storyboardCellIndexAtWorldPoint
      };
    }
  }
  return null;
}
function _getLastHoveredStoryboardCellInfo(_0x16bd4d, _0x3c9529, _0x40420d, _0xb00157) {
  const lastHoverNodeId = _0x16bd4d?.lastHoverNodeId || null;
  const _0x43bb7b = Number(_0x16bd4d?.lastHoverCellIndex);
  if (!lastHoverNodeId || !Number.isInteger(_0x43bb7b) || _0x43bb7b < 0) {
    return null;
  }
  if (_0x16bd4d?.lastHoverKind && _0x16bd4d.lastHoverKind !== "storyboard") {
    return null;
  }
  const _0x5dfb21 = _0xb00157?.[lastHoverNodeId];
  if (!_0x5dfb21 || _0x5dfb21.type !== "storyboard") {
    return null;
  }
  const storyboardCellMetrics = getStoryboardCellMetrics(_0x5dfb21);
  const _0x414e1a = storyboardCellMetrics.cols * storyboardCellMetrics.rows;
  if (_0x43bb7b >= _0x414e1a) {
    return null;
  }
  const _0x39e933 = Number(_0x5dfb21.x) || 0;
  const _0x114844 = Number(_0x5dfb21.y) || 0;
  const _0x246e06 = Math.max(8, Math.min(40, (Number(_0x5dfb21.gridGap) || 0) / 2 + 8));
  if (_0x3c9529 < _0x39e933 - _0x246e06 || _0x3c9529 > _0x39e933 + storyboardCellMetrics.width + _0x246e06 || _0x40420d < _0x114844 - _0x246e06 || _0x40420d > _0x114844 + storyboardCellMetrics.height + _0x246e06) {
    return null;
  }
  return {
    nodeId: lastHoverNodeId,
    cellIndex: _0x43bb7b
  };
}
function findCollageSlotInfoAt(_0x354279, _0x1f8db7, _0x47dca8) {
  for (const _0x5202f4 of _0x47dca8) {
    if (_0x5202f4.type !== "collage") {
      continue;
    }
    const collageItemIndexAtWorldPoint = getCollageItemIndexAtWorldPoint(_0x5202f4, _0x354279, _0x1f8db7);
    if (collageItemIndexAtWorldPoint >= 0) {
      return {
        nodeId: _0x5202f4.id,
        itemIndex: collageItemIndexAtWorldPoint
      };
    }
  }
  return null;
}
function _getCollageItemFrameInfo(_0x52b423, _0x1aceb5) {
  return resolveCollageItemFrames(_0x52b423).find(_0x4ecd69 => _0x4ecd69.index === _0x1aceb5) || null;
}
function _getCollageItemCenterWorldPoint(node, _0x251fa8) {
  const _0x4b2429 = _getCollageItemFrameInfo(node, _0x251fa8);
  const frame = _0x4b2429?.frame;
  if (!frame) {
    return {
      x: (Number(node?.x) || 0) + (Number(node?.width) || 1) / 2,
      y: (Number(node?.y) || 0) + (Number(node?.height) || 1) / 2
    };
  }
  return {
    x: (Number(node?.x) || 0) + frame.x + frame.width / 2,
    y: (Number(node?.y) || 0) + frame.y + frame.height / 2
  };
}
function _clearStoryboardHighlight(_0x554032) {
  if (!_0x554032) {
    return;
  }
  window.v2Renderer?.highlightDropSlot?.(_0x554032, {
    kind: "storyboard",
    index: -1
  });
}
function _clearDropSlotHighlight(_0x40db68) {
  if (!_0x40db68) {
    return;
  }
  window.v2Renderer?.clearDropSlotHighlight?.(_0x40db68);
}
function _highlightDropSlot(_0x5aa4ac, _0x2b781f, _0x30bf68) {
  if (!_0x5aa4ac) {
    return;
  }
  window.v2Renderer?.highlightDropSlot?.(_0x5aa4ac, {
    kind: _0x2b781f,
    index: _0x30bf68
  });
}
function _getStoryboardCellCenterWorldPoint(_0x4d233a, _0x42b72f) {
  const storyboardCellMetrics = getStoryboardCellMetrics(_0x4d233a);
  const storyboardCellPixelBounds = getStoryboardCellPixelBounds(_0x4d233a, _0x42b72f);
  if (storyboardCellPixelBounds) {
    return {
      x: (Number(_0x4d233a?.x) || 0) + storyboardCellPixelBounds.x0 + storyboardCellPixelBounds.width / 2,
      y: (Number(_0x4d233a?.y) || 0) + storyboardCellPixelBounds.y0 + storyboardCellPixelBounds.height / 2
    };
  }
  const _0x581f17 = _0x42b72f % storyboardCellMetrics.cols;
  const _0x1e1527 = Math.floor(_0x42b72f / storyboardCellMetrics.cols);
  return {
    x: (Number(_0x4d233a?.x) || 0) + storyboardCellMetrics.inset + _0x581f17 * (storyboardCellMetrics.cellWidth + storyboardCellMetrics.gap) + storyboardCellMetrics.cellWidth / 2,
    y: (Number(_0x4d233a?.y) || 0) + storyboardCellMetrics.inset + _0x1e1527 * (storyboardCellMetrics.cellHeight + storyboardCellMetrics.gap) + storyboardCellMetrics.cellHeight / 2
  };
}
function _canvasToJpegBlob(_0x4720b8) {
  if (!_0x4720b8 || typeof _0x4720b8.toBlob !== "function") {
    return Promise.resolve(null);
  }
  return new Promise(_0xa37d61 => _0x4720b8.toBlob(_0xa37d61, "image/jpeg", 0.9));
}
function _buildExtractNodeCropPatch(node) {
  if (!node?.dataUrl) {
    return null;
  }
  return {
    src: "",
    capturePreviewUrl: node.dataUrl,
    localPath: "",
    fileName: node.fileName,
    originalWidth: node.width,
    originalHeight: node.height,
    imageWidth: node.width,
    imageHeight: node.height,
    needsAutoResize: false,
    sourceLocalPath: null,
    sourceUrl: "",
    sourceWidth: null,
    sourceHeight: null,
    storyboardSourceCrop: false,
    storyboardExtractedCell: true
  };
}
async function _saveStoryboardDataImageSnapshot(_0x447b4a, _0x46c2dc, _0x133456) {
  const _0x5e3a5b = trimStoryboardImageRef(_0x447b4a?.capturePreviewUrl);
  if (!isDataImageRef(_0x5e3a5b)) {
    return null;
  }
  const _0x592ecb = dataImageUrlToBlob(_0x5e3a5b);
  if (!_0x592ecb) {
    return null;
  }
  const dataImageExtension = getDataImageExtension(_0x5e3a5b);
  const fileName = _0x46c2dc || _0x447b4a?.fileName || "storyboard_extract." + dataImageExtension;
  const _0x2ae2f1 = typeof File === "function" ? new File([_0x592ecb], fileName, {
    type: _0x592ecb.type || "image/" + (dataImageExtension === "jpg" ? "jpeg" : dataImageExtension)
  }) : _0x592ecb;
  const _0x338fcb = await _0x133456(_0x2ae2f1, {
    ext: dataImageExtension
  });
  const resultLocalPath = pickResultLocalPath(_0x338fcb);
  const _0x3cf3ef = String(_0x338fcb?.url || "").trim() || localPathToUrl(resultLocalPath);
  if (!_0x3cf3ef || !resultLocalPath) {
    return null;
  }
  return {
    saved: _0x338fcb,
    localPath: resultLocalPath,
    src: _0x3cf3ef
  };
}
function _buildPersistedStoryboardImagePatch(node, _0x5aea85) {
  const saved = _0x5aea85?.saved || {};
  const localPath = _0x5aea85?.localPath || "";
  const src = _0x5aea85?.src || localPathToUrl(localPath);
  const _0x3850ef = _toPositiveNumber(saved.originalWidth) || _toPositiveNumber(node?.width) || null;
  const _0x3aa907 = _toPositiveNumber(saved.originalHeight) || _toPositiveNumber(node?.height) || null;
  return {
    src: src,
    url: "",
    localPath: localPath,
    originalLocalPath: normalizeLocalPath(saved.originalLocalPath || localPath),
    displayLocalPath: normalizeLocalPath(saved.displayLocalPath),
    thumbLocalPath: normalizeLocalPath(saved.thumbLocalPath),
    capturePreviewUrl: "",
    fileName: saved.filename || node?.fileName || "",
    originalWidth: _0x3850ef,
    originalHeight: _0x3aa907,
    imageWidth: _0x3850ef,
    imageHeight: _0x3aa907
  };
}
async function _persistStoryboardSnapshotPreviewToNode(_0x95bc1b, _0x126c68, _0x1f09ce, _0x230460, _0x1281bc = saveOutputBlob) {
  if (!isDataImageRef(_0x1f09ce?.capturePreviewUrl)) {
    return;
  }
  try {
    const _0x3d904a = await _saveStoryboardDataImageSnapshot(_0x1f09ce, _0x230460, _0x1281bc);
    if (!_0x3d904a) {
      return;
    }
    if (!_0x95bc1b.getStateRaw().nodes?.[_0x126c68]) {
      return;
    }
    _0x95bc1b.updateNodeData(_0x126c68, _buildPersistedStoryboardImagePatch(_0x1f09ce, _0x3d904a));
  } catch (error_4bf6a9) {
    console.warn("[DragController] 分镜临时预览落盘失败:", error_4bf6a9);
  }
}
async function _persistStoryboardSnapshotPreviewToCell(_0x29bd82, _0x55d415, _0x28d5f5, _0x22b8bc, _0x154767, _0x48e7b8, _0x54da89 = saveOutputBlob) {
  const _0x1462b5 = trimStoryboardImageRef(_0x154767?.capturePreviewUrl);
  if (!isDataImageRef(_0x1462b5)) {
    return;
  }
  try {
    const _0x15f356 = await _saveStoryboardDataImageSnapshot(_0x154767, _0x48e7b8, _0x54da89);
    if (!_0x15f356) {
      return;
    }
    const _0x6a5700 = _0x29bd82.getStateRaw().nodes?.[_0x55d415];
    const _0x23f501 = Array.isArray(_0x6a5700?.cells) ? _0x6a5700.cells : [];
    const _0xa8d8f = _0x23f501[_0x28d5f5];
    if (!_0xa8d8f || _isCellEmpty(_0xa8d8f)) {
      return;
    }
    if (_0x22b8bc && String(_0xa8d8f.id || "") !== String(_0x22b8bc)) {
      return;
    }
    if (trimStoryboardImageRef(_0xa8d8f.capturePreviewUrl) !== _0x1462b5) {
      return;
    }
    const _0x2d6804 = [..._0x23f501];
    _0x2d6804[_0x28d5f5] = {
      ..._0xa8d8f,
      ..._buildPersistedStoryboardImagePatch(_0x154767, _0x15f356),
      sourceLocalPath: null,
      sourceUrl: "",
      sourceWidth: null,
      sourceHeight: null,
      storyboardSourceCrop: false,
      storyboardPiece: false,
      isEmpty: false
    };
    _0x29bd82.updateNodeData(_0x55d415, {
      cells: _0x2d6804
    });
  } catch (error_5171d6) {
    console.warn("[DragController] 分镜宫格临时预览落盘失败:", error_5171d6);
  }
}
async function _persistStoryboardSourceCropExtract(_0x18050a, _0x39d572, node, _0x4c204f = saveOutputBlob) {
  if (typeof window === "undefined") {
    return;
  }
  if (!node?.canvas || !node.dataUrl || !_0x39d572) {
    return;
  }
  try {
    const _0x1c5171 = await _canvasToJpegBlob(node.canvas);
    if (!_0x1c5171) {
      return;
    }
    const _0x4f677d = typeof File === "function" ? new File([_0x1c5171], node.fileName, {
      type: "image/jpeg"
    }) : _0x1c5171;
    const _0x253f3e = await _0x4c204f(_0x4f677d, {
      ext: "jpg"
    });
    const resultLocalPath = pickResultLocalPath(_0x253f3e);
    const _0x2cec51 = String(_0x253f3e?.url || "").trim() || localPathToUrl(resultLocalPath);
    if (!_0x2cec51 || !resultLocalPath) {
      return;
    }
    if (!_0x18050a.getStateRaw().nodes?.[_0x39d572]) {
      return;
    }
    _0x18050a.updateNodeData(_0x39d572, {
      src: _0x2cec51,
      localPath: resultLocalPath,
      originalLocalPath: normalizeLocalPath(_0x253f3e?.originalLocalPath || resultLocalPath),
      displayLocalPath: normalizeLocalPath(_0x253f3e?.displayLocalPath),
      thumbLocalPath: normalizeLocalPath(_0x253f3e?.thumbLocalPath),
      fileName: _0x253f3e?.filename || node.fileName,
      originalWidth: Number(_0x253f3e?.originalWidth || node.width) || node.width,
      originalHeight: Number(_0x253f3e?.originalHeight || node.height) || node.height,
      imageWidth: node.width,
      imageHeight: node.height,
      needsAutoResize: false
    });
  } catch (error_112adb) {
    console.warn("[DragController] 保存自定义分镜提取结果失败:", error_112adb);
  }
}
function _refreshStoryboardSourceCropExtractInBackground(_0x224d9e, _0x300af0, node, _0x29125e, _0x5c5625, _0x11de40) {
  const storyboardPieceSourceImageUrl = getStoryboardPieceSourceImageUrl(_0x5c5625, node);
  if (!storyboardPieceSourceImageUrl || !_0x300af0) {
    return;
  }
  const _0x4206c7 = {
    cols: node?.cols,
    rows: node?.rows,
    width: node?.width,
    height: node?.height,
    gridGap: node?.gridGap,
    gridLayout: node?.gridLayout
  };
  loadStoryboardSourceImage(storyboardPieceSourceImageUrl).then(_0x31c112 => {
    if (!_0x31c112 || !_0x224d9e.getStateRaw().nodes?.[_0x300af0]) {
      return;
    }
    const storyboardCellSourceIndex = resolveStoryboardCellSourceIndex(_0x5c5625, _0x29125e, node);
    const storyboardSourceCropExtractFromImage = buildStoryboardSourceCropExtractFromImage(_0x4206c7, _0x29125e, _0x31c112, _0x11de40, storyboardCellSourceIndex);
    const _0x18cca7 = _buildExtractNodeCropPatch(storyboardSourceCropExtractFromImage);
    if (!_0x18cca7 || !_0x224d9e.getStateRaw().nodes?.[_0x300af0]) {
      return;
    }
    _0x224d9e.updateNodeData(_0x300af0, _0x18cca7);
    _persistStoryboardSourceCropExtract(_0x224d9e, _0x300af0, storyboardSourceCropExtractFromImage);
  }).catch(_0xff7373 => {
    console.warn("[DragController] 异步刷新自定义分镜提取预览失败:", _0xff7373);
  });
}
let _cachedMultiSelectBoxEl = null;
const TITLE_DRAG_ACTIVATE_THRESHOLD_PX = 5;
const DRAG_SNAP_GUIDE_NODE_LIMIT = 160;
const _dragSnapSpatialIndexCache = {
  nodes: null,
  persistRev: -1,
  index: null
};
const _dragHitSpatialIndexCache = {
  nodes: null,
  persistRev: -1,
  index: null
};
function _resolveDragSnapNodeRect(node) {
  if (!node || typeof node !== "object") {
    return null;
  }
  return {
    x: node.x,
    y: node.y,
    width: node.width || 200,
    height: node.height || 200
  };
}
function _getDragSnapSpatialIndex(_0x465f87) {
  const nodes = _0x465f87?.nodes;
  if (!nodes || typeof nodes !== "object") {
    return null;
  }
  const _nodeGeometryRev = _0x465f87?._nodeGeometryRev ?? _0x465f87?._persistRev ?? -1;
  if (_dragSnapSpatialIndexCache.nodes === nodes && _dragSnapSpatialIndexCache.persistRev === _nodeGeometryRev) {
    return _dragSnapSpatialIndexCache.index;
  }
  const nodeSpatialIndex = createNodeSpatialIndex(nodes, {
    resolveRect: _resolveDragSnapNodeRect
  });
  _dragSnapSpatialIndexCache.nodes = nodes;
  _dragSnapSpatialIndexCache.persistRev = _nodeGeometryRev;
  _dragSnapSpatialIndexCache.index = nodeSpatialIndex;
  return nodeSpatialIndex;
}
function _getDragHitSpatialIndex(_0x513188) {
  const nodes = _0x513188?.nodes;
  if (!nodes || typeof nodes !== "object") {
    return null;
  }
  const _nodeGeometryRev = _0x513188?._nodeGeometryRev ?? _0x513188?._persistRev ?? -1;
  if (_dragHitSpatialIndexCache.nodes === nodes && _dragHitSpatialIndexCache.persistRev === _nodeGeometryRev) {
    return _dragHitSpatialIndexCache.index;
  }
  const nodeSpatialIndex = createNodeSpatialIndex(nodes);
  _dragHitSpatialIndexCache.nodes = nodes;
  _dragHitSpatialIndexCache.persistRev = _nodeGeometryRev;
  _dragHitSpatialIndexCache.index = nodeSpatialIndex;
  return nodeSpatialIndex;
}
function _shouldUseDragSnapGuides(_0x51d61d, _0x169d4d) {
  if (_0x51d61d?.ui?.snapGuidesEnabled === false || _0x169d4d) {
    return false;
  }
  const _0x19b6f3 = Number.isFinite(_0x51d61d?._nodeCount) ? _0x51d61d._nodeCount : Object.keys(_0x51d61d?.nodes || {}).length;
  return _0x19b6f3 <= DRAG_SNAP_GUIDE_NODE_LIMIT;
}
function _collectAffectedEdgesForTargets(_0xdd9a1b, _0x19d884) {
  const v2Renderer = window.v2Renderer;
  if (v2Renderer && typeof v2Renderer.getEdgeIdsForNode === "function") {
    const set = new Set();
    for (const _0x1d8239 of _0xdd9a1b || []) {
      const edgeIdsForNode = v2Renderer.getEdgeIdsForNode(_0x1d8239);
      if (!Array.isArray(edgeIdsForNode) || edgeIdsForNode.length === 0) {
        continue;
      }
      for (const _0x46d0a4 of edgeIdsForNode) {
        set.add(_0x46d0a4);
      }
    }
    return Array.from(set).map(_0xf562c5 => _0x19d884?.[_0xf562c5]).filter(Boolean);
  }
  const _0x56164f = _0xdd9a1b instanceof Set ? _0xdd9a1b : new Set(_0xdd9a1b || []);
  return Object.values(_0x19d884 || {}).filter(_0x5044fb => _0x56164f.has(_0x5044fb?.sourceId) || _0x56164f.has(_0x5044fb?.targetId));
}
function _flushStoryboardNodesNow(..._0xa3c15a) {
  const _0x123359 = typeof window !== "undefined" ? window.v2Renderer : null;
  if (!_0x123359 || typeof _0x123359.flushNodes !== "function") {
    return false;
  }
  return _0x123359.flushNodes(Array.from(new Set(_0xa3c15a.filter(Boolean))));
}
function _flushMovedGroupPositionsNow(_0x4fdffe, _0x2f74b4, _0x130cdb) {
  if (typeof _0x130cdb !== "function") {
    return false;
  }
  const _0x29c8fb = Array.from(new Set(_0x2f74b4 || [])).filter(_0x493c79 => _0x130cdb(_0x4fdffe?.[_0x493c79], "group"));
  if (_0x29c8fb.length === 0) {
    return false;
  }
  const _0x5e5806 = typeof window !== "undefined" ? window.v2Renderer : null;
  if (!_0x5e5806 || typeof _0x5e5806.flushNodes !== "function") {
    return false;
  }
  return _0x5e5806.flushNodes(_0x29c8fb);
}
function _flushSelectionFeedbackNow(_0x4af259) {
  const _0x2f4161 = typeof window !== "undefined" ? window.v2Renderer : null;
  if (!_0x2f4161 || typeof _0x2f4161.flushSelection !== "function") {
    return false;
  }
  return _0x2f4161.flushSelection(Array.from(new Set((_0x4af259 || []).filter(Boolean))));
}
function _applyImmediateCellSwapPreview(_0x41d992, _0x318a2d, _0x1d0e4c) {
  const _0x3f9430 = typeof window !== "undefined" ? window.v2Renderer : null;
  if (!_0x3f9430 || typeof _0x3f9430.applyImmediateCellSwapPreview !== "function") {
    return {
      ok: false,
      revert() {}
    };
  }
  return _0x3f9430.applyImmediateCellSwapPreview(_0x41d992, {
    sourceIndex: _0x318a2d,
    targetIndex: _0x1d0e4c
  });
}
function _getDragEdgePreviewState(_0x5c34c7) {
  if (!_0x5c34c7._dragEdgePreviewState) {
    _0x5c34c7._dragEdgePreviewState = {
      transformedEdgeIds: new Set()
    };
  }
  return _0x5c34c7._dragEdgePreviewState;
}
function _formatEdgeTranslate(_0x58c8dc, _0x2f20f0) {
  return "translate(" + (Number(_0x58c8dc) || 0) + " " + (Number(_0x2f20f0) || 0) + ")";
}
function _collectDraggedEdgeUpdates(_0x49b38d) {
  const {
    affectedEdges: affectedEdges,
    edgeDomCache: edgeDomCache,
    nodes: nodes,
    targetSet: targetSet,
    pendingDx: pendingDx,
    pendingDy: pendingDy,
    connectionLineStyle: connectionLineStyle,
    useEdgeGroupTransform = false
  } = _0x49b38d;
  const _0x3ec350 = [];
  const _0x20da02 = [];
  affectedEdges.forEach(_0x515917 => {
    const _0xb0d1d5 = edgeDomCache.get(_0x515917.id);
    if (!_0xb0d1d5) {
      return;
    }
    const sourceId = _0x515917.sourceId;
    const targetId = _0x515917.targetId;
    const _0xc1270a = nodes[sourceId];
    const _0x1a4072 = nodes[targetId];
    if (!_0xc1270a || !_0x1a4072) {
      return;
    }
    const _0x1bf241 = targetSet.has(sourceId);
    const _0x2d62bb = targetSet.has(targetId);
    const _0x2d7603 = _0x1bf241 ? _0xc1270a.x + pendingDx : _0xc1270a.x;
    const _0x4b8df0 = _0x1bf241 ? _0xc1270a.y + pendingDy : _0xc1270a.y;
    const _0x76be53 = _0x2d62bb ? _0x1a4072.x + pendingDx : _0x1a4072.x;
    const _0x33834d = _0x2d62bb ? _0x1a4072.y + pendingDy : _0x1a4072.y;
    const connectionEndpoints = resolveConnectionEndpoints({
      sourceX: _0x2d7603,
      sourceY: _0x4b8df0,
      sourceWidth: _0xc1270a.width || 260,
      sourceHeight: _0xc1270a.height || 100,
      targetX: _0x76be53,
      targetY: _0x33834d,
      targetWidth: _0x1a4072.width || 260,
      targetHeight: _0x1a4072.height || 100
    });
    const {
      startX: startX,
      startY: startY,
      endX: endX,
      endY: endY
    } = connectionEndpoints;
    if (useEdgeGroupTransform && _0x1bf241 && _0x2d62bb) {
      _0x20da02.push({
        edgeId: _0x515917.id,
        domCache: _0xb0d1d5,
        transform: _formatEdgeTranslate(pendingDx, pendingDy)
      });
      return;
    }
    const {
      d: d
    } = buildConnectionPathGeometry({
      ...connectionEndpoints,
      style: connectionLineStyle
    });
    _0x3ec350.push({
      domCache: _0xb0d1d5,
      d: d
    });
  });
  return {
    pathsToUpdate: _0x3ec350,
    transformsToUpdate: _0x20da02
  };
}
function _applyDraggedEdgePathUpdates(_0x40c30a) {
  for (const _0x181d69 of _0x40c30a) {
    _0x181d69.domCache.hoverPath?.setAttribute?.("d", _0x181d69.d);
    _0x181d69.domCache.pathEl?.setAttribute?.("d", _0x181d69.d);
  }
}
function _applyDraggedEdgeTransformUpdates(_0x141fd5, _0x4fb408 = null) {
  for (const _0x4b77a9 of _0x141fd5) {
    if (!_0x4b77a9?.domCache?.groupEl) {
      continue;
    }
    if (_0x4b77a9.transform) {
      _0x4b77a9.domCache.groupEl.setAttribute?.("transform", _0x4b77a9.transform);
      _0x4fb408?.transformedEdgeIds?.add?.(_0x4b77a9.edgeId);
    } else {
      _0x4b77a9.domCache.groupEl.removeAttribute?.("transform");
      _0x4fb408?.transformedEdgeIds?.delete?.(_0x4b77a9.edgeId);
    }
  }
}
function _clearDragEdgeTransformPreview(_0x31cd92) {
  const _dragEdgePreviewState = _0x31cd92?._dragEdgePreviewState;
  if (!_dragEdgePreviewState?.transformedEdgeIds?.size) {
    return;
  }
  const _0x4e4126 = typeof window !== "undefined" ? window._edgeDomCache : null;
  if (!_0x4e4126 || typeof _0x4e4126.get !== "function") {
    _dragEdgePreviewState.transformedEdgeIds.clear();
    return;
  }
  for (const _0xb4d8b9 of _dragEdgePreviewState.transformedEdgeIds) {
    _0x4e4126.get(_0xb4d8b9)?.groupEl?.removeAttribute?.("transform");
  }
  _dragEdgePreviewState.transformedEdgeIds.clear();
}
function _trackMinimapDragDot(_0x2c02f5, _0x48e156) {
  if (!_0x2c02f5 || !_0x48e156) {
    return;
  }
  if (!_0x2c02f5._minimapDragDots) {
    _0x2c02f5._minimapDragDots = new Set();
  }
  _0x2c02f5._minimapDragDots.add(_0x48e156);
}
function _deferMinimapDragDotRefresh(_0x2876c4) {
  if (_0x2876c4) {
    _0x2876c4._minimapDragDotsDeferred = true;
  }
}
function _finishMinimapDragPreview(_0x2489ce) {
  if (!_0x2489ce) {
    return;
  }
  const _0x57a439 = _0x2489ce._minimapDragDots instanceof Set ? _0x2489ce._minimapDragDots : null;
  if (_0x57a439) {
    _0x57a439.forEach(_0x2a5bd5 => {
      if (_0x2a5bd5?.style) {
        _0x2a5bd5.style.transform = "";
      }
    });
    _0x57a439.clear();
  }
  const _0x132531 = Boolean(_0x2489ce._minimapDragDotsDeferred || _0x57a439);
  _0x2489ce._minimapDragDotsDeferred = false;
  if (_0x132531 && typeof window !== "undefined" && typeof window._v2ScheduleMinimapNodeRefresh === "function") {
    window._v2ScheduleMinimapNodeRefresh();
  }
}
function _paintDraggedEdges(_0x2ebbfc, _0x34b90a) {
  const isPerfProbeEnabled2 = isPerfProbeEnabled();
  const _0x239b44 = isPerfProbeEnabled2 && typeof performance !== "undefined" && typeof performance.now === "function" ? performance.now() : 0;
  const {
    pathsToUpdate: pathsToUpdate,
    transformsToUpdate: transformsToUpdate
  } = _collectDraggedEdgeUpdates(_0x2ebbfc);
  _applyDraggedEdgeTransformUpdates(transformsToUpdate, _0x34b90a);
  _applyDraggedEdgePathUpdates(pathsToUpdate);
  if (isPerfProbeEnabled2) {
    const _0x3bf6dd = typeof performance !== "undefined" && typeof performance.now === "function" ? performance.now() : Date.now();
    const _0x57f283 = Array.isArray(_0x2ebbfc?.affectedEdges) ? _0x2ebbfc.affectedEdges.length : 0;
    const _0x539a66 = pathsToUpdate.length + transformsToUpdate.length;
    recordEdgeRedrawSample("partial", _0x3bf6dd - _0x239b44, {
      reason: "drag-controller",
      edgeCount: _0x57f283,
      visibleEdgeCount: _0x539a66,
      updatedCount: _0x539a66,
      createdCount: 0,
      removedCount: 0,
      reusedCount: _0x539a66,
      skippedInvisibleCount: Math.max(0, _0x57f283 - _0x539a66),
      cacheSize: Number.isFinite(_0x2ebbfc?.edgeDomCache?.size) ? _0x2ebbfc.edgeDomCache.size : 0
    });
  }
  return true;
}
function _updateDraggedEdges(_0x23b777, _0x4715d9) {
  _paintDraggedEdges(_0x4715d9, _getDragEdgePreviewState(_0x23b777));
}
function _getMountedNodeWrapperEl(_0x19f104) {
  if (!_0x19f104) {
    return null;
  }
  if (typeof window === "undefined") {
    return null;
  }
  return window.v2Renderer?.getMountedWrapper?.(_0x19f104) || null;
}
function _getNodeWrapperEl(_0x75826) {
  if (!_0x75826) {
    return null;
  }
  if (typeof window === "undefined") {
    return null;
  }
  const v2Renderer = window.v2Renderer;
  if (typeof v2Renderer?.getDragSurfaceWrapper === "function") {
    return v2Renderer.getDragSurfaceWrapper(_0x75826);
  }
  return _getMountedNodeWrapperEl(_0x75826);
}
function _syncNodeDragPreview(_0x46db41, _0x1e48f6) {
  if (!_0x46db41) {
    return;
  }
  window.v2Renderer?.syncNodeDragPreview?.(_0x46db41, _0x1e48f6);
}
function _trackNodeDragPreviewProxy(_0x4c1c3f, _0x16e6f1) {
  if (!_0x4c1c3f || !_0x16e6f1) {
    return;
  }
  if (!_0x4c1c3f._nodeDragPreviewProxyIds) {
    _0x4c1c3f._nodeDragPreviewProxyIds = new Set();
  }
  _0x4c1c3f._nodeDragPreviewProxyIds.add(String(_0x16e6f1));
}
function _clearNodeDragPreviewProxies(_0x7ea326, {
  settle = false,
  dx = 0,
  dy = 0
} = {}) {
  const _0xdb3ba6 = _0x7ea326?._nodeDragPreviewProxyIds instanceof Set ? Array.from(_0x7ea326._nodeDragPreviewProxyIds) : [];
  const _0x50428b = Number(dx);
  const _0x441af5 = Number(dy);
  const isFinite = settle === true && Number.isFinite(_0x50428b) && Number.isFinite(_0x441af5);
  _0xdb3ba6.forEach(_0x42e5b3 => {
    _syncNodeDragPreview(_0x42e5b3, isFinite ? {
      dx: _0x50428b,
      dy: _0x441af5,
      active: false,
      settle: true
    } : {
      dx: 0,
      dy: 0,
      active: false
    });
  });
  _0x7ea326?._nodeDragPreviewProxyIds?.clear?.();
}
function _settleNodeDragPreviewProxiesOnCommit(_0x48eb31, _0x42ffc9, _0x11f2d6) {
  if (!_0x48eb31?._nodeDragPreviewProxyIds?.size) {
    return;
  }
  _0x48eb31._nodeDragPreviewProxySettle = {
    dx: _0x42ffc9,
    dy: _0x11f2d6
  };
}
function _getMultiSelectBoxEl() {
  if (_cachedMultiSelectBoxEl && _cachedMultiSelectBoxEl.isConnected) {
    return _cachedMultiSelectBoxEl;
  }
  _cachedMultiSelectBoxEl = document.getElementById("v2-multi-select-box");
  return _cachedMultiSelectBoxEl;
}
function _collectDragTargetIds(_0x427049, _0x66ae08) {
  const set = new Set(_0x66ae08 || []);
  const _parentToChildren = _0x427049._parentToChildren || {};
  const _0x4cbbfb = Array.from(set);
  while (_0x4cbbfb.length > 0) {
    const _0x3d5615 = _0x4cbbfb.pop();
    const _0x13d79f = _parentToChildren[_0x3d5615];
    if (_0x13d79f && typeof _0x13d79f[Symbol.iterator] === "function") {
      for (const _0x11f4e6 of _0x13d79f) {
        if (!set.has(_0x11f4e6)) {
          set.add(_0x11f4e6);
          _0x4cbbfb.push(_0x11f4e6);
        }
      }
      continue;
    }
    for (const _0x15a2e0 of Object.values(_0x427049.nodes || {})) {
      if (_0x15a2e0?.parentId === _0x3d5615 && !set.has(_0x15a2e0.id)) {
        set.add(_0x15a2e0.id);
        _0x4cbbfb.push(_0x15a2e0.id);
      }
    }
  }
  return set;
}
function _getNodeDragSessionCache(_0x58ae6e, _0x56eaf7, _0x2b5902, _0x2bd13b, _0x4cc0ed) {
  const _0x3e7720 = Array.isArray(_0x2b5902) ? _0x2b5902.join("") : "";
  const nodes = _0x56eaf7?.nodes || {};
  const edges = _0x56eaf7?.edges || {};
  const _parentToChildren = _0x56eaf7?._parentToChildren || null;
  const _nodeDragSessionCache = _0x58ae6e?._nodeDragSessionCache;
  if (_nodeDragSessionCache && _nodeDragSessionCache.targetNodeId === _0x58ae6e.targetNodeId && _nodeDragSessionCache.selectionKey === _0x3e7720 && _nodeDragSessionCache.nodes === nodes && _nodeDragSessionCache.edges === edges && _nodeDragSessionCache.parentToChildren === _parentToChildren && _nodeDragSessionCache.isGroupDrag === _0x2bd13b) {
    return _nodeDragSessionCache;
  }
  const set = new Set(_0x2b5902 || []);
  const _0xa648b = _collectDragTargetIds(_0x56eaf7, _0x2b5902 || []);
  const _0x525baa = Array.from(_0xa648b);
  const _0x41ee8a = _0x525baa.map(_0x1aef35 => ({
    id: _0x1aef35,
    origNode: nodes[_0x1aef35],
    minimapDot: !_0x2bd13b || set.has(_0x1aef35) ? window._v2MinimapDotMap?.get(_0x1aef35) || document.getElementById("minimap-node-" + _0x1aef35) : null
  })).filter(_0xa74774 => _0xa74774.origNode);
  const _0x1616ad = {
    targetNodeId: _0x58ae6e.targetNodeId,
    selectionKey: _0x3e7720,
    nodes: nodes,
    edges: edges,
    parentToChildren: _parentToChildren,
    isGroupDrag: _0x2bd13b,
    directTargetSet: set,
    targetSet: _0xa648b,
    targets: _0x525baa,
    targetEntries: _0x41ee8a,
    affectedEdges: _collectAffectedEdgesForTargets(_0xa648b, edges),
    dragPayload: Array.isArray(_0x2b5902) && _0x2b5902.length === 1 && typeof _0x4cc0ed === "function" ? _getImagePayloadFromNode(_0x4cc0ed, nodes[_0x58ae6e.targetNodeId]) : null
  };
  _0x58ae6e._nodeDragSessionCache = _0x1616ad;
  return _0x1616ad;
}
function _markNodeDraggingUiHidden(_0x2d1035, element_5a937c, _0x38e296) {
  if (!_0x2d1035 || !element_5a937c || !_0x38e296) {
    return;
  }
  if (!_0x2d1035._draggingClassAppliedElements) {
    _0x2d1035._draggingClassAppliedElements = new Map();
  }
  if (_0x2d1035._draggingClassAppliedElements.get(_0x38e296) === element_5a937c) {
    return;
  }
  element_5a937c.classList.add("is-ui-hidden");
  element_5a937c.classList.add("is-dragging");
  _0x2d1035._draggingClassAppliedElements.set(_0x38e296, element_5a937c);
}
function _waitForCollageItemImage(_0x15ded5, _0x8c44a4, _0x1ced42, _0x674b2f) {
  if (typeof document === "undefined") {
    _0x674b2f();
    return;
  }
  const queryMountedNodeElement = window.v2Renderer?.queryMountedNodeElement;
  if (typeof queryMountedNodeElement !== "function") {
    _0x674b2f();
    return;
  }
  const _0x30b229 = performance.now();
  const _0x42f6d8 = 1800;
  const _0xb01ed6 = () => {
    const element_6122c1 = queryMountedNodeElement(_0x15ded5, ".collage-item[data-collage-slot-index=\"" + _0x8c44a4 + "\"]");
    const _0x5c2680 = element_6122c1 ? element_6122c1.querySelector("img") : null;
    if (_0x5c2680 && _0x5c2680.complete && _0x5c2680.naturalWidth > 0) {
      const attribute = _0x5c2680.getAttribute("src") || "";
      if (!_0x1ced42 || attribute === _0x1ced42) {
        _0x674b2f();
        return;
      }
    }
    if (performance.now() - _0x30b229 >= _0x42f6d8) {
      _0x674b2f();
      return;
    }
    requestAnimationFrame(_0xb01ed6);
  };
  requestAnimationFrame(_0xb01ed6);
}
function _fadeOutGhost(_0x27e7ce, _0x103d0f = 160) {
  if (!_0x27e7ce) {
    return;
  }
  const _0x92a510 = "opacity " + _0x103d0f / 1000 + "s cubic-bezier(0.4, 0, 0.2, 1)";
  const _0x39d1b5 = String(_0x27e7ce.style.transition || "").trim();
  _0x27e7ce.style.transition = _0x39d1b5 && _0x39d1b5 !== "none" ? _0x39d1b5 + ", " + _0x92a510 : _0x92a510;
  _0x27e7ce.style.opacity = "0";
  setTimeout(() => _0x27e7ce.remove(), _0x103d0f);
}
function _drawImageCover(_0x2cb94a, node, _0x3dfe89, _0x22ec78) {
  const _0xa953e0 = Math.max(1, Number(node?.naturalWidth || node?.width) || 1);
  const _0x3fa41d = Math.max(1, Number(node?.naturalHeight || node?.height) || 1);
  const _0x372bae = Math.max(1, Number(_0x3dfe89) || 1);
  const _0x437736 = Math.max(1, Number(_0x22ec78) || 1);
  const _0x59445f = _0xa953e0 / _0x3fa41d;
  const _0x1c33c1 = _0x372bae / _0x437736;
  let _0x306fcd = 0;
  let _0x14643f = 0;
  let _0x16e7bc = _0xa953e0;
  let _0x255180 = _0x3fa41d;
  if (_0x59445f > _0x1c33c1) {
    _0x16e7bc = Math.max(1, _0x3fa41d * _0x1c33c1);
    _0x306fcd = (_0xa953e0 - _0x16e7bc) / 2;
  } else if (_0x59445f < _0x1c33c1) {
    _0x255180 = Math.max(1, _0xa953e0 / _0x1c33c1);
    _0x14643f = (_0x3fa41d - _0x255180) / 2;
  }
  _0x2cb94a.drawImage(node, _0x306fcd, _0x14643f, _0x16e7bc, _0x255180, 0, 0, _0x372bae, _0x437736);
}
function _createGhostFromImage(_0x4cfa17, _0x4438b3, _0xeac778, _0xaef0a4) {
  const element = document.createElement("div");
  element.className = "v2-ghost-image";
  Object.assign(element.style, {
    position: "fixed",
    left: "0",
    top: "0",
    width: _0x4438b3 + "px",
    height: _0xeac778 + "px",
    opacity: "0.92",
    pointerEvents: "none",
    zIndex: "10000",
    borderRadius: "8px",
    border: "none",
    boxShadow: "0 0 0 2px var(--white-80), 0 0 30px 0 var(--white-40), 0 12px 40px var(--black-60)",
    overflow: "hidden",
    willChange: "transform, opacity",
    transition: "none",
    background: "var(--bg-node)"
  });
  if (_0x4cfa17 && _0x4cfa17.complete && _0x4cfa17.naturalWidth > 0 && _0x4cfa17.naturalHeight > 0) {
    const element2 = document.createElement("canvas");
    element2.width = Math.max(1, Math.round(_0x4438b3));
    element2.height = Math.max(1, Math.round(_0xeac778));
    Object.assign(element2.style, {
      width: "100%",
      height: "100%",
      display: "block"
    });
    const context = element2.getContext("2d", {
      alpha: false
    });
    if (context) {
      try {
        context.imageSmoothingEnabled = true;
        context.imageSmoothingQuality = "high";
        _drawImageCover(context, _0x4cfa17, element2.width, element2.height);
        element.appendChild(element2);
        return element;
      } catch {}
    }
  }
  const element2 = document.createElement("img");
  const currentSrc = _0x4cfa17 && (_0x4cfa17.currentSrc || _0x4cfa17.src) || _0xaef0a4 || "";
  if (currentSrc) {
    element2.setAttribute("src", currentSrc);
  }
  Object.assign(element2.style, {
    width: "100%",
    height: "100%",
    objectFit: "cover",
    display: "block",
    transition: "none"
  });
  element.appendChild(element2);
  return element;
}
export function createDragController({
  store: _0x5e0ecf,
  isNodeType: _0x2701ea,
  getShortcuts: _0x71c1a7,
  hitTestNode: _0x54c291,
  screenToWorld: _0xb59064,
  generateId: _0xd44278,
  cloneNodesWithEdges: _0xe31c28,
  commit: _0x3fabe6,
  saveOutputBlobImpl = saveOutputBlob
}) {
  const dropTargetSpatialQuery = createDropTargetSpatialQuery();
  const _0x3dd2be = (_0x5ea64e, _0x424ebb, _0x76c137) => dropTargetSpatialQuery({
    ..._0x5e0ecf.getStateRaw(),
    nodes: _0x76c137
  }, _0x5ea64e, _0x424ebb);
  const _0x27d7c3 = (_0x28b924, _0x169bdf, _0x4cfd84, _0x2cdbf3) => findStoryboardCellInfoAt(_0x28b924, _0x169bdf, _0x3dd2be(_0x28b924, _0x169bdf, _0x4cfd84), _0x2cdbf3);
  const _0x360803 = (_0x40af9f, _0x564936, _0x1d45eb) => findCollageSlotInfoAt(_0x40af9f, _0x564936, _0x3dd2be(_0x40af9f, _0x564936, _0x1d45eb));
  function _0x57ac2f(_0xced7ae, _0x53db00 = null) {
    const _0x530c63 = _0x5e0ecf.getStateRaw?.() || {};
    const _0x2f20c0 = Array.isArray(_0x530c63.selectedNodeIds) ? [..._0x530c63.selectedNodeIds] : [];
    const _0x432cc4 = () => {
      if (_0x53db00 && typeof _0x5e0ecf.setSelectionMeta === "function") {
        _0x5e0ecf.setSelectionMeta(_0x53db00);
      }
      _0x5e0ecf.setSelectedNodes(_0xced7ae);
    };
    if (typeof _0x5e0ecf.batch === "function") {
      _0x5e0ecf.batch(_0x432cc4);
    } else {
      _0x432cc4();
    }
    _flushSelectionFeedbackNow([..._0x2f20c0, ...(Array.isArray(_0xced7ae) ? _0xced7ae : [])]);
  }
  function _0x1d0346(_0x21c4e0, event, _0x5e39b4, _0xcee3ab) {
    if (!event || !event.target) {
      return false;
    }
    const _0x26a75d = event.target.closest(".node-label");
    if (!_0x26a75d || _0x26a75d.contentEditable === "true") {
      return false;
    }
    const nodeId = _0x26a75d.dataset.nodeId || _0x26a75d.parentElement && _0x26a75d.parentElement.id;
    if (!nodeId) {
      return false;
    }
    const selectedNodeIds = _0x5e0ecf.getStateRaw().selectedNodeIds || [];
    const _0x21ae0c = selectedNodeIds.includes(nodeId);
    _0x21c4e0.isDragging = true;
    _0x21c4e0.dragSource = "title";
    _0x21c4e0.targetNodeId = nodeId;
    _0x21c4e0.lastWorldX = _0x5e39b4;
    _0x21c4e0.lastWorldY = _0xcee3ab;
    _0x21c4e0.pendingDx = 0;
    _0x21c4e0.pendingDy = 0;
    _0x21c4e0.hasMoved = false;
    _0x21c4e0.wasSelectedOnDown = _0x21ae0c;
    _0x21c4e0.titleDragStartScreenX = Number.isFinite(event.clientX) ? event.clientX : 0;
    _0x21c4e0.titleDragStartScreenY = Number.isFinite(event.clientY) ? event.clientY : 0;
    _0x21c4e0.titleDragActivated = false;
    _0x21c4e0.titleDragPendingSelectNodeId = _0x21ae0c ? null : nodeId;
    return true;
  }
  function _0x3de61a(_0x115a36, _0x12dc7b, _0x3f3a56, _0x7e0eca, _0x56c13e, _0x270211, _0x51741b) {
    const stateRaw = _0x5e0ecf.getStateRaw();
    const {
      viewport: viewport,
      nodes: nodes
    } = stateRaw;
    const _0x5c580f = nodes[_0x51741b?.target?.closest?.(".v2-node")?.id];
    const _0x1d5641 = _0x5c580f && !_0x2701ea(_0x5c580f, "group") ? _0x5c580f.id : _0x54c291(_0x12dc7b, _0x3f3a56, nodes, viewport, null, false, {
      spatialIndex: _getDragHitSpatialIndex(stateRaw)
    });
    const _0x2b154a = _0x1d5641 ? nodes[_0x1d5641] : null;
    if (!_0x2b154a) {
      return false;
    }
    const _0x214d57 = _0x2b154a;
    if (_0x2701ea(_0x214d57, "group")) {
      const _0x138000 = typeof _0x51741b?.target?.closest === "function" ? _0x51741b.target.closest("[data-group-drag-handle-for]") : null;
      if (String(_0x138000?.dataset?.groupDragHandleFor || "") !== String(_0x214d57.id)) {
        return false;
      }
    }
    if (_0x270211) {
      const selectedNodeIds = _0x5e0ecf.getStateRaw().selectedNodeIds;
      const _0x1ad6e7 = selectedNodeIds.includes(_0x214d57.id) ? [...selectedNodeIds] : [_0x214d57.id];
      const _0x41178b = _0xe31c28(_0x1ad6e7, 0, 0);
      const _0x562649 = Object.values(_0x41178b);
      _0x5e0ecf.setSelectedNodes(_0x562649);
      const _0x5aa01a = _0x41178b[_0x214d57.id] || _0x562649[0];
      _0x115a36.isDragging = true;
      _0x115a36.dragSource = "node";
      _0x115a36.targetNodeId = _0x5aa01a;
      _0x115a36.lastWorldX = _0x7e0eca;
      _0x115a36.lastWorldY = _0x56c13e;
      _0x115a36.titleDragPendingSelectNodeId = null;
      _0x115a36.titleDragActivated = false;
      _0x115a36.titleDragStartScreenX = 0;
      _0x115a36.titleDragStartScreenY = 0;
      document.body.classList.add("is-dragging");
      return true;
    }
    if (_0x2701ea(_0x214d57, "storyboard") && _0x214d57.isEditing) {
      const storyboardCellMetrics = getStoryboardCellMetrics(_0x214d57);
      const storyboardCellIndexAtWorldPoint = getStoryboardCellIndexAtWorldPoint(_0x214d57, _0x7e0eca, _0x56c13e);
      const cells = _0x214d57.cells && _0x214d57.cells[storyboardCellIndexAtWorldPoint];
      if (storyboardCellIndexAtWorldPoint >= 0 && cells && !_isCellEmpty(cells)) {
        const storyboardCellPixelBounds = getStoryboardCellPixelBounds(_0x214d57, storyboardCellIndexAtWorldPoint);
        const _0x37e98c = (storyboardCellPixelBounds?.width || storyboardCellMetrics.cellWidth) * viewport.zoom;
        const _0x468e81 = (storyboardCellPixelBounds?.height || storyboardCellMetrics.cellHeight) * viewport.zoom;
        const _0x1a5a81 = _0x12dc7b - _0x37e98c / 2;
        const _0x6fbb5e = _0x3f3a56 - _0x468e81 / 2;
        const element = document.createElement("div");
        element.className = "v2-ghost-image";
        Object.assign(element.style, {
          position: "fixed",
          left: "0",
          top: "0",
          width: _0x37e98c + "px",
          height: _0x468e81 + "px",
          transform: "translate(" + _0x1a5a81 + "px, " + _0x6fbb5e + "px)",
          opacity: "0.85",
          pointerEvents: "none",
          zIndex: "10000",
          borderRadius: "8px",
          border: "none",
          boxShadow: "0 0 0 2px var(--white-80), 0 0 30px 0 var(--white-40), 0 12px 40px var(--black-60)",
          overflow: "hidden",
          willChange: "transform",
          transition: "none"
        });
        const elementById = document.getElementById("cell-" + _0x214d57.id + "-" + storyboardCellIndexAtWorldPoint);
        const _0x249056 = elementById?.querySelector("img.storyboard-cell-img--source-crop") || null;
        const _0x5dfe34 = elementById?.querySelector(".storyboard-cell-img") || null;
        const storyboardCellDisplaySrc = getStoryboardCellDisplaySrc(cells);
        const _0x247c72 = _0x249056 ? buildStoryboardSourceCropExtract(_0x214d57, storyboardCellIndexAtWorldPoint, cells, "storyboard_drag_" + _0x214d57.id + "_" + storyboardCellIndexAtWorldPoint + ".jpg") : null;
        if (_0x247c72?.dataUrl) {
          const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(_0x247c72.width, _0x247c72.height);
          const _0x5b85c7 = autoMediaSizeByShortSide.width * viewport.zoom;
          const _0x81b50e = autoMediaSizeByShortSide.height * viewport.zoom;
          Object.assign(element.style, {
            width: _0x5b85c7 + "px",
            height: _0x81b50e + "px",
            transform: "translate(" + _0x12dc7b + "px, " + _0x3f3a56 + "px) translate(-50%, -50%)"
          });
          const element2 = document.createElement("img");
          element2.setAttribute("src", _0x247c72.dataUrl);
          Object.assign(element2.style, {
            width: "100%",
            height: "100%",
            objectFit: "contain",
            display: "block",
            pointerEvents: "none",
            transition: "none"
          });
          element.appendChild(element2);
        } else if (_0x5dfe34) {
          const _0x3d1ac3 = Math.max(1, Math.round(_0x37e98c));
          const _0x3eb8b6 = Math.max(1, Math.round(_0x468e81));
          const element2 = document.createElement("canvas");
          element2.width = _0x3d1ac3;
          element2.height = _0x3eb8b6;
          Object.assign(element2.style, {
            width: "100%",
            height: "100%",
            display: "block"
          });
          const context = element2.getContext("2d", {
            alpha: false
          });
          if (context && _0x5dfe34.complete && _0x5dfe34.naturalWidth > 0) {
            try {
              context.imageSmoothingEnabled = true;
              context.imageSmoothingQuality = "high";
              context.drawImage(_0x5dfe34, 0, 0, _0x3d1ac3, _0x3eb8b6);
              element.appendChild(element2);
            } catch {
              const element3 = document.createElement("img");
              const currentSrc = _0x5dfe34.currentSrc || _0x5dfe34.src || storyboardCellDisplaySrc;
              if (currentSrc) {
                element3.setAttribute("src", currentSrc);
              }
              Object.assign(element3.style, {
                width: "100%",
                height: "100%",
                objectFit: "cover",
                display: "block",
                transition: "none"
              });
              element.appendChild(element3);
            }
          } else {
            const element3 = document.createElement("img");
            const currentSrc = _0x5dfe34.currentSrc || _0x5dfe34.src || storyboardCellDisplaySrc;
            if (currentSrc) {
              element3.setAttribute("src", currentSrc);
            }
            Object.assign(element3.style, {
              width: "100%",
              height: "100%",
              objectFit: "cover",
              display: "block",
              transition: "none"
            });
            element.appendChild(element3);
          }
        } else {
          const element2 = document.createElement("img");
          if (storyboardCellDisplaySrc) {
            element2.setAttribute("src", storyboardCellDisplaySrc);
          }
          Object.assign(element2.style, {
            width: "100%",
            height: "100%",
            objectFit: "cover",
            display: "block",
            transition: "none"
          });
          element.appendChild(element2);
        }
        document.body.appendChild(element);
        const element_2ab0d6 = _0x51741b?.target?.closest(".sb-cell") || null;
        if (element_2ab0d6) {
          element_2ab0d6.classList.add("is-drag-source");
        }
        _0x115a36.isDraggingCell = true;
        _0x115a36.dragSource = "cell";
        _0x115a36.targetNodeId = _0x214d57.id;
        _0x115a36.sourceCellIndex = storyboardCellIndexAtWorldPoint;
        _0x115a36.draggedCellData = {
          ...cells
        };
        _0x115a36.ghostEl = element;
        _0x115a36.sourceCellEl = element_2ab0d6;
        _0x115a36.lastWorldX = _0x7e0eca;
        _0x115a36.lastWorldY = _0x56c13e;
        _0x115a36.titleDragPendingSelectNodeId = null;
        _0x115a36.titleDragActivated = false;
        _0x115a36.titleDragStartScreenX = 0;
        _0x115a36.titleDragStartScreenY = 0;
        document.body.classList.add("is-dragging");
        return true;
      }
    }
    const selectedNodeIds = _0x5e0ecf.getStateRaw().selectedNodeIds;
    const _0x354ed9 = selectedNodeIds.includes(_0x214d57.id);
    _0x115a36.isDragging = true;
    _0x115a36.dragSource = "node";
    _0x115a36.targetNodeId = _0x214d57.id;
    _0x115a36.lastWorldX = _0x7e0eca;
    _0x115a36.lastWorldY = _0x56c13e;
    _0x115a36.titleDragPendingSelectNodeId = null;
    _0x115a36.titleDragActivated = false;
    _0x115a36.titleDragStartScreenX = 0;
    _0x115a36.titleDragStartScreenY = 0;
    _0x115a36.wasSelectedOnDown = _0x354ed9;
    document.body.classList.add("is-dragging");
    const _0x1b3d96 = _0x71c1a7();
    const _0x3c9630 = _0x1b3d96["multi-select"] ? _0x1b3d96["multi-select"].keys[0] : "Shift";
    let _0x38df7c = false;
    if (_0x3c9630 === "Ctrl") {
      _0x38df7c = _0x51741b?.ctrlKey || _0x51741b?.metaKey;
    } else if (_0x3c9630 === "Shift") {
      _0x38df7c = _0x51741b?.shiftKey;
    } else if (_0x3c9630 === "Alt") {
      _0x38df7c = _0x51741b?.altKey;
    }
    if (_0x38df7c) {
      if (selectedNodeIds.includes(_0x214d57.id)) {
        _0x57ac2f(selectedNodeIds.filter(_0x3d68df => _0x3d68df !== _0x214d57.id), {
          source: "shift"
        });
        _0x115a36.isDragging = false;
        _0x115a36.dragSource = null;
        _0x115a36.targetNodeId = null;
      } else {
        _0x57ac2f([...selectedNodeIds, _0x214d57.id], {
          source: "shift"
        });
      }
    } else if (!selectedNodeIds.includes(_0x214d57.id)) {
      _0x57ac2f([_0x214d57.id], {
        source: "click"
      });
    }
    return true;
  }
  function _0x42be9e(_0x1cbd05, _0x16e889, _0x726026, _0x26c9bd, _0x1da403, _0x755cc3) {
    if (_0x1cbd05.ghostEl) {
      _0x1cbd05.ghostEl.style.transform = "translate(" + _0x16e889 + "px, " + _0x726026 + "px) translate(-50%, -50%)";
    }
    const _0x52d68b = _0x27d7c3(_0x26c9bd, _0x1da403, _0x755cc3, {
      nearestInGap: true
    });
    const _0x4205a0 = _0x52d68b ? _0x52d68b.nodeId : null;
    const lastHoverNodeId = _0x1cbd05.lastHoverNodeId || null;
    if (_0x4205a0 !== lastHoverNodeId || _0x52d68b && _0x52d68b.cellIndex !== _0x1cbd05.lastHoverCellIndex) {
      if (lastHoverNodeId) {
        window.v2Renderer?.highlightDropSlot?.(lastHoverNodeId, {
          kind: "storyboard",
          index: -1
        });
      }
      if (_0x4205a0) {
        window.v2Renderer?.highlightDropSlot?.(_0x4205a0, {
          kind: "storyboard",
          index: _0x52d68b.cellIndex
        });
      }
      _0x1cbd05.lastHoverNodeId = _0x4205a0;
      _0x1cbd05.lastHoverCellIndex = _0x52d68b ? _0x52d68b.cellIndex : -1;
    }
    _0x1cbd05.lastWorldX = _0x26c9bd;
    _0x1cbd05.lastWorldY = _0x1da403;
  }
  function _0x5a6de5(_0x9c00c0, _0x7a7cd, _0xcb6ee7, _0x4cbf80, _0x5e6aa7, _0x44b16e, _0x52fd9c, _0x2d2609) {
    if (_0x9c00c0.editRejected) {
      return;
    }
    const {
      viewport: viewport,
      nodes: nodes,
      selectedNodeIds: selectedNodeIds,
      edges: edges
    } = _0x2d2609;
    const _0x483665 = selectedNodeIds.includes(_0x9c00c0.targetNodeId) ? selectedNodeIds : [_0x9c00c0.targetNodeId];
    const _0x2895cb = nodes[_0x9c00c0.targetNodeId];
    const _0x557f7b = _0x483665.length === 1 && _0x2701ea(_0x2895cb, "group");
    const {
      targetSet: targetSet,
      targets: targets,
      targetEntries: targetEntries,
      affectedEdges: affectedEdges,
      dragPayload: dragPayload
    } = _getNodeDragSessionCache(_0x9c00c0, _0x2d2609, _0x483665, _0x557f7b, _0x2701ea);
    if (_0x9c00c0.dragSource === "title" && _0x9c00c0.titleDragActivated !== true) {
      const _0x482258 = Number.isFinite(_0x9c00c0.titleDragStartScreenX) ? _0x9c00c0.titleDragStartScreenX : _0x7a7cd;
      const _0x224943 = Number.isFinite(_0x9c00c0.titleDragStartScreenY) ? _0x9c00c0.titleDragStartScreenY : _0xcb6ee7;
      const _0x4a626c = Math.hypot(_0x7a7cd - _0x482258, _0xcb6ee7 - _0x224943);
      if (_0x4a626c <= TITLE_DRAG_ACTIVATE_THRESHOLD_PX) {
        return;
      }
      _0x9c00c0.titleDragActivated = true;
      document.body.classList.add("is-dragging");
      const titleDragPendingSelectNodeId = _0x9c00c0.titleDragPendingSelectNodeId;
      if (titleDragPendingSelectNodeId && !selectedNodeIds.includes(titleDragPendingSelectNodeId)) {
        _0x57ac2f([titleDragPendingSelectNodeId], {
          source: "click"
        });
      }
      _0x9c00c0.titleDragPendingSelectNodeId = null;
    }
    _0x9c00c0.editPointer = [_0x7a7cd, _0xcb6ee7, _0x4cbf80, _0x5e6aa7, _0x44b16e, _0x52fd9c];
    if (!_0x9c00c0.editInteraction) {
      if (_0x4cbf80 === _0x9c00c0.lastWorldX && _0x5e6aa7 === _0x9c00c0.lastWorldY) {
        return;
      }
      const _0x25a47e = targets.map(_0x20014b => [_0x20014b, nodes[_0x20014b]?.x, nodes[_0x20014b]?.y, nodes[_0x20014b]?.width, nodes[_0x20014b]?.height]);
      const _0x562b7c = _0x9c00c0.editInteraction = beginNodeEditInteraction(_0x5e0ecf, targets);
      if (!_0x562b7c.ready) {
        _0x562b7c.wait.then(_0x16410b => {
          if (_0x9c00c0.editInteraction !== _0x562b7c || !_0x9c00c0.isDragging) {
            return;
          }
          const nodes2 = _0x5e0ecf.getStateRaw().nodes;
          _0x16410b = _0x16410b && _0x25a47e.every(([_0x52734b, _0x12cc16, _0x583302, _0x5a6443, _0x12616c]) => nodes2[_0x52734b]?.x === _0x12cc16 && nodes2[_0x52734b]?.y === _0x583302 && nodes2[_0x52734b]?.width === _0x5a6443 && nodes2[_0x52734b]?.height === _0x12616c);
          if (!_0x16410b) {
            _0x9c00c0.editRejected = true;
            _0x48379e(_0x9c00c0, _0x9c00c0.editPointer[0], _0x9c00c0.editPointer[1], true);
            return;
          }
          _0x5a6de5(_0x9c00c0, ..._0x9c00c0.editPointer, _0x5e0ecf.getStateRaw());
        });
      }
    }
    if (!(_0x9c00c0.editInteraction.canPreview?.() ?? _0x9c00c0.editInteraction.allowed())) {
      if (_0x9c00c0.nodeGeometryPreviewIds?.length) {
        _0x9c00c0.editRejected = true;
        _0x48379e(_0x9c00c0, _0x7a7cd, _0xcb6ee7, true);
      }
      return;
    }
    if (_0x483665.length === 1) {
      const _0x3b57df = dragPayload;
      if (_0x3b57df) {
        const _0x54c357 = _0x27d7c3(_0x44b16e, _0x52fd9c, nodes);
        const _0x1887e1 = _0x54c357 ? nodes[_0x54c357.nodeId] : null;
        const _0x4370a0 = !!_0x3b57df && !!_0x1887e1 && _0x1887e1.isEditing === true;
        let _0x254967 = _0x4370a0 ? _0x54c357.nodeId : null;
        let _0x2698f6 = _0x4370a0 ? _0x54c357.cellIndex : -1;
        let _0x1988e1 = _0x4370a0 ? "storyboard" : "";
        if (!_0x4370a0) {
          const _0x4149c6 = _0x360803(_0x44b16e, _0x52fd9c, nodes);
          const _0x2e7be0 = _0x4149c6 ? nodes[_0x4149c6.nodeId] : null;
          const _0x46f4b4 = !!_0x3b57df && !!_0x2e7be0 && _0x2e7be0.isEditing === true;
          _0x254967 = _0x46f4b4 ? _0x4149c6.nodeId : null;
          _0x2698f6 = _0x46f4b4 ? _0x4149c6.itemIndex : -1;
          _0x1988e1 = _0x46f4b4 ? "collage" : "";
        }
        const lastHoverNodeId = _0x9c00c0.lastHoverNodeId || null;
        if (_0x254967 !== lastHoverNodeId || _0x2698f6 !== (_0x9c00c0.lastHoverCellIndex ?? -1) || _0x1988e1 !== (_0x9c00c0.lastHoverKind || "")) {
          if (lastHoverNodeId) {
            _clearDropSlotHighlight(lastHoverNodeId);
          }
          if (_0x254967) {
            _highlightDropSlot(_0x254967, _0x1988e1, _0x2698f6);
          }
          _0x9c00c0.lastHoverNodeId = _0x254967;
          _0x9c00c0.lastHoverCellIndex = _0x2698f6;
          _0x9c00c0.lastHoverKind = _0x1988e1;
        }
      } else if (_0x9c00c0.lastHoverNodeId) {
        _clearDropSlotHighlight(_0x9c00c0.lastHoverNodeId);
        _0x9c00c0.lastHoverNodeId = null;
        _0x9c00c0.lastHoverCellIndex = -1;
        _0x9c00c0.lastHoverKind = "";
      }
    }
    let _0x46058b = _0x4cbf80;
    let _0x158c3f = _0x5e6aa7;
    if (window.v2SnapToGrid) {
      const pendingDx = _0x9c00c0.pendingDx || 0;
      const pendingDy = _0x9c00c0.pendingDy || 0;
      const _0x1e0039 = _0x46058b - _0x9c00c0.lastWorldX;
      const _0x4692f8 = _0x158c3f - _0x9c00c0.lastWorldY;
      if (_0x483665.length === 1) {
        const _0xe97be3 = nodes[_0x9c00c0.targetNodeId];
        if (_0xe97be3) {
          const _0x267165 = _0xe97be3.x + pendingDx + _0x1e0039;
          const _0x26aca8 = _0xe97be3.y + pendingDy + _0x4692f8;
          _0x46058b += snapToCanvasGrid(_0x267165) - _0x267165;
          _0x158c3f += snapToCanvasGrid(_0x26aca8) - _0x26aca8;
        }
      } else {
        let _0x119300 = Infinity;
        let _0xd4497f = Infinity;
        targets.forEach(_0x394110 => {
          const _0x5a8258 = nodes[_0x394110];
          if (!_0x5a8258) {
            return;
          }
          _0x119300 = Math.min(_0x119300, (_0x5a8258.x || 0) + pendingDx);
          _0xd4497f = Math.min(_0xd4497f, (_0x5a8258.y || 0) + pendingDy);
        });
        if (Number.isFinite(_0x119300) && Number.isFinite(_0xd4497f)) {
          const _0x9b9b07 = _0x119300 + _0x1e0039;
          const _0x30ec8a = _0xd4497f + _0x4692f8;
          _0x46058b += snapToCanvasGrid(_0x9b9b07) - _0x9b9b07;
          _0x158c3f += snapToCanvasGrid(_0x30ec8a) - _0x30ec8a;
        }
      }
    }
    const _0x1e51e8 = _shouldUseDragSnapGuides(_0x2d2609, _0x557f7b);
    const _0x40427e = _0x1e51e8 ? _getDragSnapSpatialIndex(_0x2d2609) : null;
    if (_0x1e51e8 && _0x483665.length === 1) {
      const _0x3b5de3 = _0x2895cb;
      if (_0x3b5de3) {
        const pendingDx = _0x9c00c0.pendingDx || 0;
        const pendingDy = _0x9c00c0.pendingDy || 0;
        const _0x2f4600 = _0x3b5de3.x + pendingDx + (_0x46058b - _0x9c00c0.lastWorldX);
        const _0x75176c = _0x3b5de3.y + pendingDy + (_0x158c3f - _0x9c00c0.lastWorldY);
        const singleNodeSnapGuides = computeSingleNodeSnapGuides({
          nodesById: _0x2d2609.nodes,
          dragNodeId: _0x9c00c0.targetNodeId,
          proposedX: _0x2f4600,
          proposedY: _0x75176c,
          width: _0x3b5de3.width || 200,
          height: _0x3b5de3.height || 200,
          viewport: viewport,
          thresholdPx: 8,
          spatialIndex: _0x40427e
        });
        if (Number.isFinite(singleNodeSnapGuides.snappedX)) {
          _0x46058b += singleNodeSnapGuides.snappedX - _0x2f4600;
        }
        if (Number.isFinite(singleNodeSnapGuides.snappedY)) {
          _0x158c3f += singleNodeSnapGuides.snappedY - _0x75176c;
        }
        if (Array.isArray(singleNodeSnapGuides.guideLines) && singleNodeSnapGuides.guideLines.length > 0) {
          window._showSnapGuideLines?.(singleNodeSnapGuides.guideLines);
        } else {
          window._clearSnapGuideLines?.();
        }
      } else {
        window._clearSnapGuideLines?.();
      }
    } else if (_0x1e51e8 && _0x483665.length >= 2) {
      const pendingDx = _0x9c00c0.pendingDx || 0;
      const pendingDy = _0x9c00c0.pendingDy || 0;
      const _0x8ca21c = _0x46058b - _0x9c00c0.lastWorldX;
      const _0x5ac071 = _0x158c3f - _0x9c00c0.lastWorldY;
      let _0x122ddb = Infinity;
      let _0x4d78b4 = Infinity;
      let _0x510ae3 = -Infinity;
      let _0x4e52ae = -Infinity;
      let _0x49b630 = 0;
      targets.forEach(_0x2c7abc => {
        const _0x283c5d = nodes[_0x2c7abc];
        if (!_0x283c5d) {
          return;
        }
        _0x49b630 += 1;
        const _0x2e61f2 = (_0x283c5d.x || 0) + pendingDx;
        const _0x38e02e = (_0x283c5d.y || 0) + pendingDy;
        const width = _0x283c5d.width || 200;
        const height = _0x283c5d.height || 200;
        _0x122ddb = Math.min(_0x122ddb, _0x2e61f2);
        _0x4d78b4 = Math.min(_0x4d78b4, _0x38e02e);
        _0x510ae3 = Math.max(_0x510ae3, _0x2e61f2 + width);
        _0x4e52ae = Math.max(_0x4e52ae, _0x38e02e + height);
      });
      if (_0x49b630 > 0 && Number.isFinite(_0x122ddb) && Number.isFinite(_0x4d78b4)) {
        const _0x511006 = _0x122ddb + _0x8ca21c;
        const _0x17ce2a = _0x4d78b4 + _0x5ac071;
        const multiNodeSnapGuides = computeMultiNodeSnapGuides({
          nodesById: _0x2d2609.nodes,
          movingNodeIds: targets,
          proposedBounds: {
            minX: _0x511006,
            minY: _0x17ce2a,
            width: _0x510ae3 - _0x122ddb,
            height: _0x4e52ae - _0x4d78b4
          },
          viewport: viewport,
          thresholdPx: 8,
          spatialIndex: _0x40427e
        });
        if (Number.isFinite(multiNodeSnapGuides.snappedX)) {
          _0x46058b += multiNodeSnapGuides.snappedX - _0x511006;
        }
        if (Number.isFinite(multiNodeSnapGuides.snappedY)) {
          _0x158c3f += multiNodeSnapGuides.snappedY - _0x17ce2a;
        }
        if (Array.isArray(multiNodeSnapGuides.guideLines) && multiNodeSnapGuides.guideLines.length > 0) {
          window._showSnapGuideLines?.(multiNodeSnapGuides.guideLines);
        } else {
          window._clearSnapGuideLines?.();
        }
      } else {
        window._clearSnapGuideLines?.();
      }
    } else {
      window._clearSnapGuideLines?.();
    }
    const _0x9f7d0d = _0x46058b - _0x9c00c0.lastWorldX;
    const _0x2d318b = _0x158c3f - _0x9c00c0.lastWorldY;
    if (_0x9f7d0d !== 0 || _0x2d318b !== 0) {
      _0x9c00c0.pendingDx = (_0x9c00c0.pendingDx || 0) + _0x9f7d0d;
      _0x9c00c0.pendingDy = (_0x9c00c0.pendingDy || 0) + _0x2d318b;
      if (!_0x9c00c0.hasMoved && Math.hypot(_0x9c00c0.pendingDx, _0x9c00c0.pendingDy) > 3) {
        _0x9c00c0.hasMoved = true;
      }
      const _0x44b437 = [];
      const _0x348c3e = [];
      const _0x378ac2 = [];
      targetEntries.forEach(({
        id: _0xcdbc20,
        origNode: _0x371326,
        minimapDot: _0x3e9f8d
      }) => {
        const _0x3b34d9 = _getNodeWrapperEl(_0xcdbc20);
        const _0x148af1 = _0x3b34d9 ? null : _getMountedNodeWrapperEl(_0xcdbc20);
        if (_0x9c00c0.hasMoved) {
          if (_0x3b34d9) {
            if (_0x2701ea(_0x371326, "group")) {
              _trackNodeDragPreviewProxy(_0x9c00c0, _0xcdbc20);
              _syncNodeDragPreview(_0xcdbc20, {
                remove: true,
                dx: _0x9c00c0.pendingDx,
                dy: _0x9c00c0.pendingDy,
                active: true
              });
            } else {
              _syncNodeDragPreview(_0xcdbc20, {
                remove: true
              });
            }
          } else {
            _0x348c3e.push({
              id: _0xcdbc20,
              pendingDx: _0x9c00c0.pendingDx,
              pendingDy: _0x9c00c0.pendingDy
            });
          }
        }
        const _0x4634ce = _0x3b34d9 || _0x148af1;
        if (_0x4634ce) {
          _0x44b437.push({
            id: _0xcdbc20,
            el: _0x4634ce,
            origNode: _0x371326,
            pendingDx: _0x9c00c0.pendingDx,
            pendingDy: _0x9c00c0.pendingDy,
            hasMoved: _0x9c00c0.hasMoved
          });
        }
        if (_0x3e9f8d && window._v2MinimapScale) {
          if (_0x378ac2.length >= MINIMAP_LIVE_DRAG_DOT_LIMIT) {
            _deferMinimapDragDotRefresh(_0x9c00c0);
            return;
          }
          _0x378ac2.push({
            minimapDot: _0x3e9f8d,
            pendingDx: _0x9c00c0.pendingDx,
            pendingDy: _0x9c00c0.pendingDy,
            scale: window._v2MinimapScale
          });
        }
      });
      _0x9c00c0.nodeGeometryPreviewIds = targetEntries.map(({
        id: _0x5ed962
      }) => _0x5ed962);
      setNodeGeometryPreview(targetEntries.map(({
        id: _0x1db08b,
        origNode: _0x1605af
      }) => [_0x1db08b, {
        x: _0x1605af.x + _0x9c00c0.pendingDx,
        y: _0x1605af.y + _0x9c00c0.pendingDy
      }]));
      _0x44b437.forEach(({
        id: _0x4eeddd,
        el: _0x513732,
        origNode: _0x15be74,
        pendingDx: _0x5268da,
        pendingDy: _0x353e7b,
        hasMoved: _0x41474b
      }) => {
        const _0x54602b = _0x15be74.x + _0x5268da;
        const _0x6a6501 = _0x15be74.y + _0x353e7b;
        _0x513732.style.transform = "translate(" + _0x54602b + "px, " + _0x6a6501 + "px)";
        if (_0x41474b) {
          _markNodeDraggingUiHidden(_0x9c00c0, _0x513732, _0x4eeddd);
        }
      });
      _0x348c3e.forEach(({
        id: _0x36a32c,
        pendingDx: _0x3c0214,
        pendingDy: _0x1276d3
      }) => {
        _trackNodeDragPreviewProxy(_0x9c00c0, _0x36a32c);
        _syncNodeDragPreview(_0x36a32c, {
          dx: _0x3c0214,
          dy: _0x1276d3,
          active: true
        });
      });
      _0x378ac2.forEach(({
        minimapDot: _0x37ce55,
        pendingDx: _0x522f4e,
        pendingDy: _0x3ed9a4,
        scale: _0x38da37
      }) => {
        _0x37ce55.style.transform = "translate(" + _0x522f4e * _0x38da37 + "px, " + _0x3ed9a4 * _0x38da37 + "px)";
        _trackMinimapDragDot(_0x9c00c0, _0x37ce55);
      });
      window.v2Renderer?.prepareDynamicEdges?.(affectedEdges.map(_0x1d6515 => _0x1d6515?.id).filter(Boolean));
      const _edgeDomCache = window._edgeDomCache;
      if (_edgeDomCache && _edgeDomCache.size > 0) {
        _updateDraggedEdges(_0x9c00c0, {
          affectedEdges: affectedEdges,
          edgeDomCache: _edgeDomCache,
          nodes: _0x2d2609.nodes,
          targetSet: targetSet,
          pendingDx: _0x9c00c0.pendingDx,
          pendingDy: _0x9c00c0.pendingDy,
          connectionLineStyle: _0x2d2609.ui?.connectionLineStyle,
          useEdgeGroupTransform: _0x557f7b
        });
      }
      _0x9c00c0.lastWorldX = _0x46058b;
      _0x9c00c0.lastWorldY = _0x158c3f;
      const _0x4b6087 = _getMultiSelectBoxEl();
      if (_0x483665.length >= 2 && _0x4b6087 && _0x4b6087.style.display !== "none") {
        const _0x1e1112 = selectedNodeIds.length > 0 ? selectedNodeIds : [_0x9c00c0.targetNodeId];
        let _0x380581 = Infinity;
        let _0x6c5b81 = Infinity;
        let _0x828d50 = -Infinity;
        let _0x4ab1eb = -Infinity;
        let _0x41d506 = 0;
        _0x1e1112.forEach(_0x1fbcb6 => {
          const _0x3cdae3 = _0x2d2609.nodes[_0x1fbcb6];
          if (!_0x3cdae3) {
            return;
          }
          _0x41d506++;
          const _0x2ca098 = _0x3cdae3.x + (targetSet.has(_0x1fbcb6) ? _0x9c00c0.pendingDx : 0);
          const _0x190601 = _0x3cdae3.y + (targetSet.has(_0x1fbcb6) ? _0x9c00c0.pendingDy : 0);
          const width = _0x3cdae3.width || 260;
          const height = _0x3cdae3.height || 100;
          const _0x210191 = _0x3cdae3.type !== "group" ? _0x190601 - 30 : _0x190601;
          _0x380581 = Math.min(_0x380581, _0x2ca098);
          _0x6c5b81 = Math.min(_0x6c5b81, _0x210191);
          _0x828d50 = Math.max(_0x828d50, _0x2ca098 + width);
          _0x4ab1eb = Math.max(_0x4ab1eb, _0x190601 + height);
        });
        if (_0x41d506 >= 2) {
          const _0x27857f = 18;
          _0x4b6087.style.left = _0x380581 - _0x27857f + "px";
          _0x4b6087.style.top = _0x6c5b81 - _0x27857f + "px";
          _0x4b6087.style.width = _0x828d50 - _0x380581 + _0x27857f * 2 + "px";
          _0x4b6087.style.height = _0x4ab1eb - _0x6c5b81 + _0x27857f * 2 + "px";
        }
      }
    }
  }
  function _0x2af955(_0x51120b, _0x140ce8, _0x461e67) {
    const stateRaw = _0x5e0ecf.getStateRaw();
    const {
      viewport: viewport,
      nodes: nodes
    } = stateRaw;
    const {
      x: x,
      y: y
    } = _0xb59064(_0x140ce8, _0x461e67, viewport);
    const ghostEl = _0x51120b.ghostEl;
    if (_0x51120b.sourceCellEl) {
      _0x51120b.sourceCellEl.classList.remove("is-drag-source");
      _0x51120b.sourceCellEl = null;
    }
    const _0x1ee5f1 = nodes[_0x51120b.targetNodeId];
    const sourceCellIndex = _0x51120b.sourceCellIndex;
    const draggedCellData = _0x51120b.draggedCellData;
    if (!_0x1ee5f1) {
      if (ghostEl) {
        ghostEl.remove();
      }
      _0x51120b.ghostEl = null;
      return {
        didAct: false,
        committed: false
      };
    }
    const _0x57c16d = _0x27d7c3(x, y, nodes, {
      nearestInGap: true
    }) || _getLastHoveredStoryboardCellInfo(_0x51120b, x, y, nodes);
    let _0x3c138e = false;
    if (_0x57c16d) {
      const _0x3a6ec1 = nodes[_0x57c16d.nodeId];
      const cellIndex = _0x57c16d.cellIndex;
      if (_0x3a6ec1.id === _0x1ee5f1.id && cellIndex === sourceCellIndex) {
        if (ghostEl) {
          ghostEl.remove();
        }
        _0x3c138e = false;
      } else {
        const _0x1bbe3d = _0x1ee5f1.cells?.[sourceCellIndex] || draggedCellData;
        const _0x32a404 = _0x3a6ec1.cells?.[cellIndex];
        const storyboardCellDisplaySnapshot = resolveStoryboardCellDisplaySnapshot(_0x1ee5f1, _0x1bbe3d, sourceCellIndex);
        const _0x41bce8 = _0x32a404 && !_isCellEmpty(_0x32a404) ? resolveStoryboardCellDisplaySnapshot(_0x3a6ec1, _0x32a404, cellIndex) : null;
        if (!storyboardCellDisplaySnapshot || _0x32a404 && !_isCellEmpty(_0x32a404) && !_0x41bce8) {
          if (ghostEl) {
            ghostEl.remove();
          }
          _0x3c138e = false;
        } else {
          const response_15ef19 = _0x3a6ec1.id === _0x1ee5f1.id ? _applyImmediateCellSwapPreview(_0x1ee5f1.id, sourceCellIndex, cellIndex) : {
            ok: false,
            revert() {}
          };
          if (response_15ef19.ok && ghostEl) {
            ghostEl.remove();
          }
          _0x3c138e = swapStoryboardCellsWithDisplaySnapshots({
            store: _0x5e0ecf,
            sourceNode: _0x1ee5f1,
            sourceCellIndex: sourceCellIndex,
            targetNode: _0x3a6ec1,
            targetCellIndex: cellIndex,
            sourceSnapshot: storyboardCellDisplaySnapshot,
            targetSnapshot: _0x41bce8
          });
          if (!_0x3c138e && response_15ef19.ok) {
            response_15ef19.revert();
          }
          if (_0x3c138e) {
            _flushStoryboardNodesNow(_0x1ee5f1.id, _0x3a6ec1.id);
            if (!response_15ef19.ok && ghostEl) {
              ghostEl.remove();
            }
          } else if (ghostEl) {
            ghostEl.remove();
          }
        }
      }
    } else {
      const storyboardCellMetrics = getStoryboardCellMetrics(_0x1ee5f1);
      const _0x5c9cee = _0x1ee5f1?.cells?.[sourceCellIndex];
      const _0x1635e4 = _0x5c9cee && !_isCellEmpty(_0x5c9cee) ? _0x5c9cee : draggedCellData;
      const _0x212d90 = _0x1635e4 || {};
      const _0x5184e4 = _0xd44278("source-image");
      const storyboardCellDisplaySnapshot = resolveStoryboardCellDisplaySnapshot(_0x1ee5f1, _0x212d90, sourceCellIndex, {
        fileName: "storyboard_extract_" + _0x5184e4 + ".jpg"
      });
      if (!storyboardCellDisplaySnapshot?.src) {
        if (ghostEl) {
          ghostEl.remove();
        }
        _0x3c138e = false;
      } else {
        const _0x148b7c = Number(storyboardCellDisplaySnapshot.storyboardSourceIndex);
        const _0x2f937a = Number.isInteger(_0x148b7c) && _0x148b7c >= 0 ? _0x148b7c : resolveStoryboardCellSourceIndex(_0x212d90, sourceCellIndex, _0x1ee5f1);
        const storyboardCellPixelBounds = getStoryboardCellPixelBounds(_0x1ee5f1, _0x2f937a);
        const storyboardNodeSourceContext = getStoryboardNodeSourceContext(_0x1ee5f1);
        _0x5e0ecf.batch(() => {
          const _0x32f391 = sourceCellIndex % _0x1ee5f1.cols + 1;
          const _0x119bbb = Math.floor(sourceCellIndex / _0x1ee5f1.cols) + 1;
          const width = storyboardCellDisplaySnapshot.width || storyboardCellPixelBounds?.width || storyboardCellMetrics.cellWidth;
          const height = storyboardCellDisplaySnapshot.height || storyboardCellPixelBounds?.height || storyboardCellMetrics.cellHeight;
          const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(width, height);
          _0x5e0ecf.addNode(buildSourceMediaNodePayload({
            id: _0x5184e4,
            type: "source-image",
            src: storyboardCellDisplaySnapshot.capturePreviewUrl ? "" : storyboardCellDisplaySnapshot.src,
            capturePreviewUrl: storyboardCellDisplaySnapshot.capturePreviewUrl || "",
            localPath: storyboardCellDisplaySnapshot.capturePreviewUrl ? null : storyboardCellDisplaySnapshot.localPath,
            thumbUrl: null,
            fileName: storyboardCellDisplaySnapshot.fileName || _0x212d90.fileName || "",
            originalWidth: storyboardCellDisplaySnapshot.width || _0x212d90.originalWidth,
            originalHeight: storyboardCellDisplaySnapshot.height || _0x212d90.originalHeight,
            imageWidth: storyboardCellDisplaySnapshot.width || _0x212d90.imageWidth,
            imageHeight: storyboardCellDisplaySnapshot.height || _0x212d90.imageHeight,
            sourceLocalPath: null,
            sourceUrl: "",
            sourceWidth: null,
            sourceHeight: null,
            storyboardSourceCrop: false,
            storyboardExtractedCell: true,
            storyboardSourceIndex: _0x2f937a,
            storyboardSourceNodeId: _0x1ee5f1.id,
            storyboardSourceLocalPath: storyboardNodeSourceContext.sourceLocalPath,
            storyboardSourceUrl: storyboardNodeSourceContext.sourceUrl,
            naturalWidth: storyboardCellDisplaySnapshot.width,
            naturalHeight: storyboardCellDisplaySnapshot.height,
            x: x - autoMediaSizeByShortSide.width / 2,
            y: y - autoMediaSizeByShortSide.height / 2,
            width: autoMediaSizeByShortSide.width,
            height: autoMediaSizeByShortSide.height,
            name: "提取分镜" + _0x119bbb + "-" + _0x32f391,
            fixedSize: true,
            needsAutoResize: false
          }));
          _0x5e0ecf.setSelectedNodes([_0x5184e4]);
          const _0x54558c = [..._0x1ee5f1.cells];
          _0x54558c[sourceCellIndex] = buildEmptyStoryboardCellForSlot(_0x54558c[sourceCellIndex], _0x1ee5f1, sourceCellIndex);
          _0x5e0ecf.updateNodeData(_0x1ee5f1.id, {
            cells: _0x54558c
          });
        });
        if (storyboardCellDisplaySnapshot.crop) {
          _persistStoryboardSourceCropExtract(_0x5e0ecf, _0x5184e4, storyboardCellDisplaySnapshot.crop, saveOutputBlobImpl);
        } else {
          _persistStoryboardSnapshotPreviewToNode(_0x5e0ecf, _0x5184e4, storyboardCellDisplaySnapshot, storyboardCellDisplaySnapshot.fileName || "storyboard_extract_" + _0x5184e4 + ".jpg", saveOutputBlobImpl);
        }
        if (ghostEl && _0x5184e4) {
          const _0x2015b8 = performance.now();
          const _0x65487a = 1600;
          const _0x528905 = () => {
            const element_8fd845 = _getNodeWrapperEl(_0x5184e4);
            const _0x4bfb66 = element_8fd845 ? element_8fd845.querySelector("img") : null;
            if (_0x4bfb66 && _0x4bfb66.complete && _0x4bfb66.naturalWidth > 0) {
              ghostEl.style.transition = "opacity 0.18s cubic-bezier(0.4, 0, 0.2, 1)";
              ghostEl.style.opacity = "0";
              setTimeout(() => ghostEl.remove(), 180);
              return;
            }
            if (performance.now() - _0x2015b8 >= _0x65487a) {
              ghostEl.remove();
              return;
            }
            requestAnimationFrame(_0x528905);
          };
          requestAnimationFrame(_0x528905);
        } else if (ghostEl) {
          ghostEl.remove();
        }
        _0x3c138e = true;
      }
    }
    _0x51120b.ghostEl = null;
    if (_0x51120b.lastHoverNodeId) {
      window.v2Renderer?.highlightDropSlot?.(_0x51120b.lastHoverNodeId, {
        kind: "storyboard",
        index: -1
      });
    }
    return {
      didAct: _0x3c138e,
      committed: _0x3c138e
    };
  }
  function _0x48379e(_0x3d68db, _0x2e5ef5, _0x12cac8, _0x361585 = false) {
    _0x361585 = _0x361585 || _0x3d68db.editRejected === true;
    if (!_0x361585 && _0x3d68db.editInteraction && !_0x3d68db.editInteraction.ready && _0x3d68db.editPointer) {
      const _0x581848 = {
        ..._0x3d68db
      };
      const stateRaw = _0x5e0ecf.getStateRaw();
      const _0x23cae5 = JSON.stringify(stateRaw.selectedNodeIds);
      const _0x555820 = JSON.stringify((stateRaw.selectedNodeIds || []).map(_0x455639 => [_0x455639, stateRaw.nodes[_0x455639]?.x, stateRaw.nodes[_0x455639]?.y]));
      if (deferNodeEditCompletion(_0x581848.editInteraction, _0x3ac9cc => {
        try {
          if (_0x3ac9cc) {
            _0x5a6de5(_0x581848, ..._0x581848.editPointer, _0x5e0ecf.getStateRaw());
          }
        } catch {
          _0x3ac9cc = false;
        }
        const _0x52eb9f = _0x48379e(_0x581848, _0x2e5ef5, _0x12cac8, !_0x3ac9cc);
        if (_0x52eb9f.didAct && !_0x52eb9f.earlyCommit) {
          _0x3fabe6();
        }
      }, () => {
        const stateRaw2 = _0x5e0ecf.getStateRaw();
        return !!stateRaw2.nodes[_0x581848.targetNodeId] && JSON.stringify(stateRaw2.selectedNodeIds) === _0x23cae5 && JSON.stringify((stateRaw2.selectedNodeIds || []).map(_0x591410 => [_0x591410, stateRaw2.nodes[_0x591410]?.x, stateRaw2.nodes[_0x591410]?.y])) === _0x555820;
      })) {
        delete _0x3d68db.editInteraction;
        delete _0x3d68db.editPointer;
        return {
          earlyCommit: false,
          didAct: false
        };
      }
    }
    const _0x469e6d = () => {
      const nodeGeometryPreviewIds = _0x3d68db.nodeGeometryPreviewIds || [];
      const nodes = _0x5e0ecf.getStateRaw().nodes;
      for (const _0x56ae07 of nodeGeometryPreviewIds) {
        const _0x387270 = nodes[_0x56ae07];
        const element_43fb35 = _getNodeWrapperEl(_0x56ae07);
        if (_0x387270 && element_43fb35) {
          element_43fb35.style.transform = "translate(" + _0x387270.x + "px, " + _0x387270.y + "px)";
          element_43fb35.classList?.remove("is-ui-hidden", "is-dragging");
          delete element_43fb35._posKey;
        }
      }
      _0x3d68db.pendingDx = 0;
      _0x3d68db.pendingDy = 0;
      _clearDragEdgeTransformPreview(_0x3d68db);
      globalThis.window?.v2Renderer?.flushNodes?.(nodeGeometryPreviewIds);
    };
    try {
      if (_0x361585 || _0x3d68db.editInteraction && !_0x3d68db.editInteraction.allowed()) {
        _0x469e6d();
        return {
          earlyCommit: false,
          didAct: false
        };
      }
      return _0x548fff(_0x3d68db, _0x2e5ef5, _0x12cac8);
    } catch (error_2c2440) {
      _0x469e6d();
      globalThis.window?.showToast?.(error_2c2440.message || "节点暂时无法编辑", "warning");
      return {
        earlyCommit: false,
        didAct: false
      };
    } finally {
      _0x3d68db.editInteraction?.finish();
      delete _0x3d68db.editInteraction;
      delete _0x3d68db.editPointer;
      _0x3d68db.isCommittingDrag = false;
      globalThis.window?._clearSnapGuideLines?.();
      const _nodeDragPreviewProxySettle = _0x3d68db?._nodeDragPreviewProxySettle;
      clearNodeGeometryPreview(_0x3d68db.nodeGeometryPreviewIds || []);
      delete _0x3d68db.nodeGeometryPreviewIds;
      _clearNodeDragPreviewProxies(_0x3d68db, _nodeDragPreviewProxySettle ? {
        settle: true,
        dx: _nodeDragPreviewProxySettle.dx,
        dy: _nodeDragPreviewProxySettle.dy
      } : undefined);
      delete _0x3d68db._nodeDragPreviewProxySettle;
      _finishMinimapDragPreview(_0x3d68db);
    }
  }
  function _0x548fff(_0x4663e8, _0x4da926, _0x4ed388) {
    if (_0x4663e8.dragSource === "title" && _0x4663e8.titleDragActivated !== true) {
      const titleDragPendingSelectNodeId = _0x4663e8.titleDragPendingSelectNodeId;
      if (titleDragPendingSelectNodeId) {
        const selectedNodeIds2 = _0x5e0ecf.getStateRaw().selectedNodeIds || [];
        if (!selectedNodeIds2.includes(titleDragPendingSelectNodeId)) {
          _0x57ac2f([titleDragPendingSelectNodeId], {
            source: "click"
          });
        }
      }
      _0x4663e8.titleDragPendingSelectNodeId = null;
      _0x4663e8.titleDragActivated = false;
      _0x4663e8.titleDragStartScreenX = 0;
      _0x4663e8.titleDragStartScreenY = 0;
      return {
        earlyCommit: false,
        didAct: false
      };
    }
    const stateRaw = _0x5e0ecf.getStateRaw();
    const {
      viewport: viewport,
      nodes: nodes
    } = stateRaw;
    const {
      x: x,
      y: y
    } = _0xb59064(_0x4da926, _0x4ed388, viewport);
    const {
      selectedNodeIds: selectedNodeIds
    } = stateRaw;
    const _0x2e37b0 = selectedNodeIds.includes(_0x4663e8.targetNodeId) ? Array.from(selectedNodeIds) : [_0x4663e8.targetNodeId];
    if (_0x2e37b0.length === 1) {
      const _0x201dc9 = nodes[_0x2e37b0[0]];
      const _0x4bb7d3 = _getImagePayloadFromNode(_0x2701ea, _0x201dc9);
      if (_0x4bb7d3) {
        const _0x4c7c11 = _0x27d7c3(x, y, nodes);
        if (_0x4c7c11) {
          const _0x9fc657 = nodes[_0x4c7c11.nodeId];
          const _0x1662bd = (_0x9fc657?.cells || [])[_0x4c7c11.cellIndex];
          const _0x34171b = !!_0x4bb7d3 && !!_0x9fc657 && _0x9fc657.isEditing === true;
          if (_0x34171b) {
            const element_3df099 = _getNodeWrapperEl(_0x201dc9.id);
            const _0x3a88b6 = element_3df099 ? element_3df099.querySelector("img") : null;
            const storyboardPayloadDisplaySnapshot = resolveStoryboardPayloadDisplaySnapshot(_0x4bb7d3, {
              visibleSrc: getImageElementDisplaySrc(_0x3a88b6)
            });
            if (!storyboardPayloadDisplaySnapshot?.src) {
              return {
                earlyCommit: false,
                didAct: false
              };
            }
            const _0x180e48 = [...(_0x9fc657.cells || [])];
            const _0xff5703 = _0x4bb7d3.storyboardExtractedCell === true;
            const _0x44e628 = _0xff5703 && _isCellEmpty(_0x1662bd);
            const _0x280c94 = _0x44e628 ? {
              ...(_0x1662bd?.residualImageLocalPath ? {
                residualImageLocalPath: _0x1662bd.residualImageLocalPath
              } : {}),
              ...(_0x1662bd?.residualImageUrl ? {
                residualImageUrl: _0x1662bd.residualImageUrl
              } : {}),
              ...(_0x1662bd?.residualImageWidth ? {
                residualImageWidth: _0x1662bd.residualImageWidth
              } : {}),
              ...(_0x1662bd?.residualImageHeight ? {
                residualImageHeight: _0x1662bd.residualImageHeight
              } : {}),
              ...(_0x1662bd?.residualImageMode ? {
                residualImageMode: _0x1662bd.residualImageMode
              } : {})
            } : {};
            const storyboardCellMetrics = getStoryboardCellMetrics(_0x9fc657);
            const storyboardCellPixelBounds = getStoryboardCellPixelBounds(_0x9fc657, _0x4c7c11.cellIndex);
            const _0x172d5a = Math.max(1, Math.round((storyboardCellPixelBounds?.width || storyboardCellMetrics.cellWidth) * viewport.zoom));
            const _0x1a2392 = Math.max(1, Math.round((storyboardCellPixelBounds?.height || storyboardCellMetrics.cellHeight) * viewport.zoom));
            const _0x2170bb = _getStoryboardCellCenterWorldPoint(_0x9fc657, _0x4c7c11.cellIndex);
            const _0x42b6f7 = worldToScreen(_0x2170bb.x, _0x2170bb.y, viewport);
            const _0x211bca = _createGhostFromImage(_0x3a88b6, _0x172d5a, _0x1a2392, storyboardPayloadDisplaySnapshot.src || _0x4bb7d3.thumbUrl || _0x4bb7d3.url || "");
            _0x211bca.style.transform = "translate(" + _0x4da926 + "px, " + _0x4ed388 + "px) translate(-50%, -50%)";
            document.body.appendChild(_0x211bca);
            requestAnimationFrame(() => {
              _0x211bca.style.transition = "transform 0.18s cubic-bezier(0.4, 0, 0.2, 1)";
              _0x211bca.style.transform = "translate(" + _0x42b6f7.x + "px, " + _0x42b6f7.y + "px) translate(-50%, -50%)";
            });
            const frozenStoryboardCellFromSnapshot = buildFrozenStoryboardCellFromSnapshot(storyboardPayloadDisplaySnapshot, _0x9fc657, _0x4c7c11.cellIndex, {
              id: _0xd44278("cell")
            });
            _0x180e48[_0x4c7c11.cellIndex] = {
              ...frozenStoryboardCellFromSnapshot,
              ..._0x280c94
            };
            _0x5e0ecf.updateNodeData(_0x9fc657.id, {
              cells: _0x180e48
            });
            _flushStoryboardNodesNow(_0x9fc657.id);
            _persistStoryboardSnapshotPreviewToCell(_0x5e0ecf, _0x9fc657.id, _0x4c7c11.cellIndex, frozenStoryboardCellFromSnapshot?.id, storyboardPayloadDisplaySnapshot, storyboardPayloadDisplaySnapshot.fileName || "storyboard_cell_" + _0x9fc657.id + "_" + _0x4c7c11.cellIndex + ".jpg", saveOutputBlobImpl);
            const _0x4ab290 = () => {
              _0x5e0ecf.setSelectedNodes([]);
              _0x5e0ecf.deleteNodes([_0x201dc9.id]);
            };
            if (typeof _0x5e0ecf.batch === "function") {
              _0x5e0ecf.batch(_0x4ab290);
            } else {
              _0x4ab290();
            }
            requestAnimationFrame(() => {
              setTimeout(() => _0x3fabe6(), 0);
            });
            _fadeOutGhost(_0x211bca, 0);
            return {
              earlyCommit: true,
              didAct: true
            };
          }
        }
        const _0xcda097 = _0x360803(x, y, nodes);
        if (_0xcda097) {
          const _0x8861b7 = nodes[_0xcda097.nodeId];
          const _0x3b74f5 = (_0x8861b7?.items || [])[_0xcda097.itemIndex];
          if (_0x8861b7 && _0x8861b7.isEditing === true) {
            const element_470c26 = _getNodeWrapperEl(_0x201dc9.id);
            const _0xa8a34a = element_470c26 ? element_470c26.querySelector("img") : null;
            const collagePayloadDisplaySnapshot = resolveCollagePayloadDisplaySnapshot(_0x4bb7d3, {
              visibleSrc: getImageElementDisplaySrc(_0xa8a34a)
            });
            if (!collagePayloadDisplaySnapshot?.src) {
              return {
                earlyCommit: false,
                didAct: false
              };
            }
            const localPath = collagePayloadDisplaySnapshot.localPath || "";
            const src = collagePayloadDisplaySnapshot.src;
            if (src) {
              let _0x5f02a8 = null;
              const _0x2ed7db = _getCollageItemFrameInfo(_0x8861b7, _0xcda097.itemIndex);
              if (typeof document !== "undefined" && document.body && _0x2ed7db?.frame) {
                const _0x335308 = Math.max(1, Math.round(_0x2ed7db.frame.width * viewport.zoom));
                const _0x3ccc29 = Math.max(1, Math.round(_0x2ed7db.frame.height * viewport.zoom));
                const _0x1b7da3 = _getCollageItemCenterWorldPoint(_0x8861b7, _0xcda097.itemIndex);
                const _0x42a98d = worldToScreen(_0x1b7da3.x, _0x1b7da3.y, viewport);
                _0x5f02a8 = _createGhostFromImage(_0xa8a34a, _0x335308, _0x3ccc29, src);
                _0x5f02a8.style.transform = "translate(" + _0x4da926 + "px, " + _0x4ed388 + "px) translate(-50%, -50%)";
                document.body.appendChild(_0x5f02a8);
                requestAnimationFrame(() => {
                  _0x5f02a8.style.transition = "transform 0.18s cubic-bezier(0.4, 0, 0.2, 1)";
                  _0x5f02a8.style.transform = "translate(" + _0x42a98d.x + "px, " + _0x42a98d.y + "px) translate(-50%, -50%)";
                });
              }
              const _0x10ccbd = [...(_0x8861b7.items || [])];
              _0x10ccbd[_0xcda097.itemIndex] = {
                ...(_0x3b74f5 || {}),
                id: _0xd44278("collage-item"),
                sourceNodeId: _0x201dc9.id,
                url: src,
                localPath: normalizeLocalPath(localPath),
                thumbLocalPath: normalizeLocalPath(collagePayloadDisplaySnapshot.thumbLocalPath),
                sourceLocalPath: "",
                sourceUrl: "",
                sourceWidth: null,
                sourceHeight: null,
                imageWidth: collagePayloadDisplaySnapshot.width || null,
                imageHeight: collagePayloadDisplaySnapshot.height || null,
                sourceDisplayWidth: _toPositiveNumber(_0x201dc9.width),
                sourceDisplayHeight: _toPositiveNumber(_0x201dc9.height),
                label: _0x201dc9.name || _0x201dc9.fileName || "拼图图片",
                fit: "cover",
                focusX: 0.5,
                focusY: 0.5,
                isEmpty: false
              };
              window.v2Renderer?.previewCollageItems?.(_0x8861b7.id, _0x10ccbd);
              const _0x516fd7 = () => {
                _0x5e0ecf.updateNodeData(_0x8861b7.id, {
                  items: _0x10ccbd
                });
                _0x5e0ecf.setSelectedNodes([_0x8861b7.id]);
                _0x5e0ecf.deleteNodes([_0x201dc9.id]);
              };
              if (typeof _0x5e0ecf.batch === "function") {
                _0x5e0ecf.batch(_0x516fd7);
              } else {
                _0x516fd7();
              }
              requestAnimationFrame(() => {
                _0x3fabe6();
              });
              if (_0x5f02a8) {
                _waitForCollageItemImage(_0x8861b7.id, _0xcda097.itemIndex, src, () => _fadeOutGhost(_0x5f02a8));
              }
              window.v2Renderer?.clearDropSlotHighlight?.(_0x8861b7.id);
              return {
                earlyCommit: true,
                didAct: true
              };
            }
          }
        }
      }
    }
    let _0x52a904 = false;
    if (_0x4663e8.pendingDx || _0x4663e8.pendingDy) {
      _0x4663e8.isCommittingDrag = true;
      markRendererNodeDragCommitHint();
      const map = new Map();
      _0x2e37b0.forEach(_0x4c2b29 => {
        const _0x2b37d8 = nodes[_0x4c2b29];
        const _0x5527ff = Number(_0x2b37d8?.x);
        const _0x4d2c8d = Number(_0x2b37d8?.y);
        if (!Number.isFinite(_0x5527ff) || !Number.isFinite(_0x4d2c8d)) {
          return;
        }
        map.set(_0x4c2b29, "translate(" + (_0x5527ff + _0x4663e8.pendingDx) + "px, " + (_0x4d2c8d + _0x4663e8.pendingDy) + "px)");
      });
      if (selectedNodeIds.includes(_0x4663e8.targetNodeId)) {
        _0x5e0ecf.moveNodes(selectedNodeIds, _0x4663e8.pendingDx, _0x4663e8.pendingDy);
      } else {
        _0x5e0ecf.updateNodePosition(_0x4663e8.targetNodeId, _0x4663e8.pendingDx, _0x4663e8.pendingDy);
      }
      _flushMovedGroupPositionsNow(nodes, _0x2e37b0, _0x2701ea);
      _0x2e37b0.forEach(_0x378e71 => {
        const element_5ceca2 = _getNodeWrapperEl(_0x378e71) || _getMountedNodeWrapperEl(_0x378e71);
        if (element_5ceca2) {
          element_5ceca2.classList.remove("is-ui-hidden");
          element_5ceca2.classList.remove("is-dragging");
          const _0x8c27b5 = map.get(_0x378e71);
          if (_0x8c27b5) {
            const _0x192007 = () => {
              if (element_5ceca2.isConnected !== false) {
                element_5ceca2.style.transform = _0x8c27b5;
              }
            };
            _0x192007();
            if (typeof queueMicrotask === "function") {
              queueMicrotask(_0x192007);
            } else {
              Promise.resolve().then(_0x192007);
            }
          }
          delete element_5ceca2._posKey;
        }
      });
      _settleNodeDragPreviewProxiesOnCommit(_0x4663e8, _0x4663e8.pendingDx, _0x4663e8.pendingDy);
      _0x4663e8.pendingDx = 0;
      _0x4663e8.pendingDy = 0;
      _clearDragEdgeTransformPreview(_0x4663e8);
      _0x52a904 = true;
    }
    const stateRaw2 = _0x5e0ecf.getStateRaw();
    const groupContainmentReparentOps = collectGroupContainmentReparentOps(stateRaw2.nodes, _0x2e37b0);
    if (groupContainmentReparentOps.length > 0) {
      _0x5e0ecf.batch(() => {
        groupContainmentReparentOps.forEach(({
          nodeId: _0x35c17a,
          parentId: _0xf972c5
        }) => {
          _0x5e0ecf.groupNodes([_0x35c17a], _0xf972c5);
        });
      });
      _0x52a904 = true;
    }
    return {
      earlyCommit: false,
      didAct: _0x52a904
    };
  }
  return {
    tryStartTitleDrag: _0x1d0346,
    tryStartNodeDrag: _0x3de61a,
    updateDraggingCell: _0x42be9e,
    updateDraggingNodes: _0x5a6de5,
    finishDraggingCell: _0x2af955,
    finishDraggingNodes: _0x48379e
  };
}
