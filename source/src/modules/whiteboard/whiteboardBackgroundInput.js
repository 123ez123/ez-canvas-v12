import { resolveCanvasImageDisplayUrl, resolveCanvasImageSourceUrl, resolveCanvasImageThumbUrl, toCanvasLocalUrl } from "../../services/canvasMediaLocalService.js";
import { WHITEBOARD_DEFAULT_SIZE, WHITEBOARD_DEFAULT_VIEW } from "./whiteboardNodeData.js";
export const WHITEBOARD_BACKGROUND_SOURCE_TYPES = Object.freeze(["source-image", "ai-image"]);
const BACKGROUND_SOURCE_TYPE_SET = new Set(WHITEBOARD_BACKGROUND_SOURCE_TYPES);
function normalizeText(_0x70b010) {
  return String(_0x70b010 ?? "").trim();
}
function positiveNumber(..._0x528afa) {
  for (const _0x4bab30 of _0x528afa) {
    const _0x5e43c1 = Number(_0x4bab30);
    if (Number.isFinite(_0x5e43c1) && _0x5e43c1 > 0) {
      return _0x5e43c1;
    }
  }
  return 0;
}
function resolveAiImagePrimaryItem(_0x189f59) {
  if (normalizeText(_0x189f59?.type) !== "ai-image") {
    return null;
  }
  const _0x55303c = Array.isArray(_0x189f59?.images) ? _0x189f59.images : [];
  if (_0x55303c.length === 0) {
    return null;
  }
  const _0x362954 = Number(_0x189f59?.mainImageIndex);
  const _0xe72ec3 = Number.isFinite(_0x362954) ? Math.max(0, Math.min(_0x55303c.length - 1, Math.trunc(_0x362954))) : 0;
  return _0x55303c[_0xe72ec3] || _0x55303c[0] || null;
}
function uniqueUrls(_0x428562) {
  return Array.from(new Set((_0x428562 || []).map(normalizeText).filter(Boolean)));
}
function resolveRenderableImageSourceGroups(asset) {
  if (!asset || typeof asset !== "object") {
    return {
      previewUrls: [],
      fullUrls: [],
      compositionUrls: [],
      thumbnailCacheRefs: []
    };
  }
  const _0x20c996 = Boolean(normalizeText(asset.thumbLocalPath || asset.previewLocalPath || asset.thumbnailLocalPath || asset.thumbUrl || asset.previewUrl || asset.thumbnailUrl));
  const _0x84c21e = Boolean(normalizeText(asset.thumbLocalPath || asset.thumbUrl));
  return {
    previewUrls: _0x20c996 ? uniqueUrls([_0x84c21e ? resolveCanvasImageThumbUrl(asset) : "", toCanvasLocalUrl(asset.previewLocalPath), toCanvasLocalUrl(asset.thumbnailLocalPath), asset.thumbUrl, asset.previewUrl, asset.thumbnailUrl]) : [],
    fullUrls: uniqueUrls([resolveCanvasImageDisplayUrl(asset), resolveCanvasImageSourceUrl(asset), asset.displayUrl, asset.imageUrl, asset.sourceUrl, asset.url, asset.resultUrl, asset.src]),
    compositionUrls: uniqueUrls([resolveCanvasImageSourceUrl(asset), toCanvasLocalUrl(asset.originalLocalPath), asset.originalUrl, asset.sourceUrl, asset.imageUrl, asset.url, asset.resultUrl, asset.src]),
    thumbnailCacheRefs: uniqueUrls([asset.localPath, asset.originalLocalPath, asset.displayLocalPath, asset.src, asset.imageUrl, asset.sourceUrl])
  };
}
function appendIdentityParts(_0x2b2961, _0x460e4d, _0x53fc6c) {
  if (!_0x53fc6c || typeof _0x53fc6c !== "object") {
    return;
  }
  ["assetId", "sourceId", "thumbId", "imageUrl", "sourceUrl", "thumbUrl", "url", "resultUrl", "src", "localPath", "originalLocalPath", "displayLocalPath", "thumbLocalPath", "previewLocalPath", "thumbnailLocalPath", "previewUrl", "thumbnailUrl", "derivativeStatus", "generationStartTime", "generationDuration", "taskId", "submitId", "mediaTaskId", "updatedAt"].forEach(_0x3e64c1 => {
    const text = normalizeText(_0x53fc6c[_0x3e64c1]);
    if (text) {
      _0x2b2961.push(_0x460e4d + "." + _0x3e64c1 + "=" + text);
    }
  });
}
function hashIdentity(_0x171c7a) {
  const text = normalizeText(_0x171c7a);
  let _0x1cf8a7 = 5381;
  for (let _0x48a851 = 0; _0x48a851 < text.length; _0x48a851 += 1) {
    _0x1cf8a7 = (_0x1cf8a7 << 5) + _0x1cf8a7 ^ text.charCodeAt(_0x48a851);
    _0x1cf8a7 >>>= 0;
  }
  return _0x1cf8a7.toString(36);
}
function versionLocalImageUrl(_0xb05c96, _0x17d330) {
  const text = normalizeText(_0xb05c96);
  if (!text || !text.startsWith("/")) {
    return text;
  }
  const [_0x34f720, _0x5b3c75 = ""] = text.split("#", 2);
  const _0x2d4145 = _0x34f720.includes("?") ? "&" : "?";
  return "" + _0x34f720 + _0x2d4145 + "aicv=" + hashIdentity(_0x17d330) + (_0x5b3c75 ? "#" + _0x5b3c75 : "");
}
function edgeCreatedAt(_0x4ae84b) {
  const _0x7e15a8 = Number(_0x4ae84b?.createdAt);
  if (Number.isFinite(_0x7e15a8)) {
    return _0x7e15a8;
  } else {
    return 0;
  }
}
function findLatestBackgroundEdge(_0x2ff8c1, _0x324b44, _0x4d9dd6) {
  const text = normalizeText(_0x2ff8c1);
  if (!text) {
    return null;
  }
  return Object.values(_0x4d9dd6 || {}).filter(_0x3b018e => {
    if (normalizeText(_0x3b018e?.targetId) !== text) {
      return false;
    }
    const _0x2dfc76 = _0x324b44?.[_0x3b018e?.sourceId];
    return BACKGROUND_SOURCE_TYPE_SET.has(normalizeText(_0x2dfc76?.type));
  }).sort((_0x336374, _0x53dabb) => {
    const _0x2e4ca3 = edgeCreatedAt(_0x336374) - edgeCreatedAt(_0x53dabb);
    if (_0x2e4ca3 !== 0) {
      return _0x2e4ca3;
    }
    return normalizeText(_0x336374?.id).localeCompare(normalizeText(_0x53dabb?.id));
  }).at(-1) || null;
}
export function isWhiteboardBackgroundSourceType(_0x9b0d55) {
  return BACKGROUND_SOURCE_TYPE_SET.has(normalizeText(_0x9b0d55));
}
export function resolveWhiteboardBackgroundInput({
  whiteboardId: _0x40e767,
  nodes: _0xebbb57,
  edges: _0x6bad15
} = {}) {
  const latestBackgroundEdge = findLatestBackgroundEdge(_0x40e767, _0xebbb57, _0x6bad15);
  if (!latestBackgroundEdge) {
    return null;
  }
  const _0x478c28 = _0xebbb57?.[latestBackgroundEdge.sourceId];
  if (!_0x478c28) {
    return null;
  }
  const aiImagePrimaryItem = resolveAiImagePrimaryItem(_0x478c28);
  const _0x37f0f2 = aiImagePrimaryItem || _0x478c28;
  const renderableImageSourceGroups = resolveRenderableImageSourceGroups(_0x37f0f2);
  const renderableImageSourceGroups2 = resolveRenderableImageSourceGroups(_0x478c28);
  const _0xd985f4 = uniqueUrls([...renderableImageSourceGroups.previewUrls, ...renderableImageSourceGroups2.previewUrls]);
  const _0x43c5a5 = uniqueUrls([...renderableImageSourceGroups.fullUrls, ...renderableImageSourceGroups2.fullUrls]);
  const _0x16b130 = uniqueUrls([...renderableImageSourceGroups.compositionUrls, ...renderableImageSourceGroups2.compositionUrls]);
  const _0x31dbe4 = uniqueUrls([...renderableImageSourceGroups.thumbnailCacheRefs, ...renderableImageSourceGroups2.thumbnailCacheRefs]);
  const _0x531c99 = uniqueUrls([..._0x43c5a5, ..._0xd985f4]);
  const _0x177ef = _0x531c99[0] || "";
  const _0x3e78a0 = ["edge=" + normalizeText(latestBackgroundEdge.id), "edgeCreatedAt=" + edgeCreatedAt(latestBackgroundEdge), "node=" + normalizeText(_0x478c28.id), "type=" + normalizeText(_0x478c28.type), "mainImageIndex=" + normalizeText(_0x478c28.mainImageIndex)];
  appendIdentityParts(_0x3e78a0, "node", _0x478c28);
  appendIdentityParts(_0x3e78a0, "primary", aiImagePrimaryItem);
  const _0x13144b = _0x3e78a0.join("|");
  const _0x271470 = _0xd985f4.map(_0x4f3b60 => versionLocalImageUrl(_0x4f3b60, _0x13144b));
  const _0x99bb0c = _0x43c5a5.map(_0x163efe => versionLocalImageUrl(_0x163efe, _0x13144b));
  const _0x2d2a2e = _0x16b130.map(_0x45386f => versionLocalImageUrl(_0x45386f, _0x13144b));
  const _0x17a24d = uniqueUrls([..._0x99bb0c, ..._0x271470]);
  const _0x12ffa9 = positiveNumber(_0x37f0f2?.originalWidth, _0x37f0f2?.imageWidth, _0x37f0f2?.naturalWidth, _0x478c28.originalWidth, _0x478c28.imageWidth, _0x478c28.naturalWidth);
  const _0x152b52 = positiveNumber(_0x37f0f2?.originalHeight, _0x37f0f2?.imageHeight, _0x37f0f2?.naturalHeight, _0x478c28.originalHeight, _0x478c28.imageHeight, _0x478c28.naturalHeight);
  const _0x3324bc = Array.from(new Set([_0x37f0f2?.thumbId, _0x478c28.thumbId].map(normalizeText).filter(Boolean)));
  return {
    edgeId: normalizeText(latestBackgroundEdge.id),
    sourceId: normalizeText(_0x478c28.id),
    sourceType: normalizeText(_0x478c28.type),
    identity: _0x13144b,
    url: _0x17a24d[0] || "",
    urls: _0x17a24d,
    previewUrls: _0x271470,
    fullUrls: _0x99bb0c,
    compositionUrls: _0x2d2a2e,
    rawUrl: _0x177ef,
    width: _0x12ffa9,
    height: _0x152b52,
    thumbIds: _0x3324bc,
    thumbnailCacheRefs: _0x31dbe4
  };
}
export function getWhiteboardBackgroundInputSignature(node) {
  if (!node) {
    return "";
  }
  return [node.identity, ...(node.previewUrls || []), ...(node.fullUrls || node.urls || []), ...(node.compositionUrls || []), node.width, node.height, ...node.thumbIds, ...(node.thumbnailCacheRefs || [])].join("|");
}
export function getWhiteboardBackgroundWorldRect({
  imageWidth: _0x6d5075,
  imageHeight: _0x17fe51,
  frameWidth: _0x23db4d,
  frameHeight: _0x1ee075
} = {}) {
  const _0x29cb60 = positiveNumber(_0x23db4d, WHITEBOARD_DEFAULT_SIZE.width / WHITEBOARD_DEFAULT_VIEW.zoom);
  const _0x1ca97f = positiveNumber(_0x1ee075, WHITEBOARD_DEFAULT_SIZE.height / WHITEBOARD_DEFAULT_VIEW.zoom);
  const _0x112bff = positiveNumber(_0x6d5075, _0x29cb60);
  const _0x420947 = positiveNumber(_0x17fe51, _0x1ca97f);
  const _0x174ad0 = Math.min(_0x29cb60 / _0x112bff, _0x1ca97f / _0x420947);
  const _0x547882 = _0x112bff * _0x174ad0;
  const _0x1562b9 = _0x420947 * _0x174ad0;
  return {
    x: (_0x29cb60 - _0x547882) / 2,
    y: (_0x1ca97f - _0x1562b9) / 2,
    width: _0x547882,
    height: _0x1562b9
  };
}
export function drawWhiteboardBackgroundImage({
  ctx: _0x5aaf61,
  image: _0xfdd1d5,
  viewport: _0x4ad5da,
  imageWidth: _0x711bc1,
  imageHeight: _0x11e8da,
  frameWidth: _0x37ed48,
  frameHeight: _0x13ae22
} = {}) {
  if (!_0x5aaf61 || !_0xfdd1d5 || !_0x4ad5da) {
    return false;
  }
  const _0x4916d0 = Number(_0x4ad5da.zoom);
  if (!Number.isFinite(_0x4916d0) || _0x4916d0 <= 0) {
    return false;
  }
  const whiteboardBackgroundWorldRect = getWhiteboardBackgroundWorldRect({
    imageWidth: _0x711bc1,
    imageHeight: _0x11e8da,
    frameWidth: _0x37ed48,
    frameHeight: _0x13ae22
  });
  const _0x4a67bb = (whiteboardBackgroundWorldRect.x - Number(_0x4ad5da.x || 0)) * _0x4916d0;
  const _0x19683b = (whiteboardBackgroundWorldRect.y - Number(_0x4ad5da.y || 0)) * _0x4916d0;
  _0x5aaf61.save();
  _0x5aaf61.globalAlpha = 1;
  _0x5aaf61.drawImage(_0xfdd1d5, _0x4a67bb, _0x19683b, whiteboardBackgroundWorldRect.width * _0x4916d0, whiteboardBackgroundWorldRect.height * _0x4916d0);
  _0x5aaf61.restore();
  return true;
}
export function getWhiteboardSizeForBackground({
  imageWidth: _0x126ba9,
  imageHeight: _0x370806,
  currentWidth = WHITEBOARD_DEFAULT_SIZE.width,
  currentHeight = WHITEBOARD_DEFAULT_SIZE.height,
  minWidth = 1,
  minHeight = 1
} = {}) {
  const _0x161092 = positiveNumber(_0x126ba9);
  const _0x139a13 = positiveNumber(_0x370806);
  if (!_0x161092 || !_0x139a13) {
    return null;
  }
  const _0x7fc973 = positiveNumber(currentWidth, WHITEBOARD_DEFAULT_SIZE.width);
  const _0x43f97c = positiveNumber(currentHeight, WHITEBOARD_DEFAULT_SIZE.height);
  const _0x53f2c2 = positiveNumber(minWidth, 1);
  const _0x3916a1 = positiveNumber(minHeight, 1);
  const _0x12c9ce = Math.max(_0x7fc973 * _0x43f97c, _0x53f2c2 * _0x3916a1);
  const _0x49d639 = _0x161092 / _0x139a13;
  let _0x2e4a0a = Math.sqrt(_0x12c9ce * _0x49d639);
  let _0x21e351 = _0x2e4a0a / _0x49d639;
  const _0x286549 = Math.max(1, _0x53f2c2 / _0x2e4a0a, _0x3916a1 / _0x21e351);
  _0x2e4a0a *= _0x286549;
  _0x21e351 *= _0x286549;
  return {
    width: Math.max(1, Math.round(_0x2e4a0a)),
    height: Math.max(1, Math.round(_0x21e351))
  };
}
