import { resolveCanvasImageDisplayUrl, resolveCanvasImagePreviewUrl, resolveCanvasImageSourceUrl, resolveCanvasImageThumbUrl, resolveCanvasVideoDisplayUrl, resolveCanvasVideoPosterUrl } from "../services/canvasMediaLocalService.js";
import { localPathToUrl } from "../utils/localMediaPath.js";
const IMAGE_NODE_TYPES = new Set(["image", "source-image", "ai-image"]);
const VIDEO_NODE_TYPES = new Set(["video", "source-video", "ai-video"]);
const NON_IMAGE_MEDIA_RE = /\.(?:mp4|webm|mov|mkv|m4v|mp3|wav|m4a|aac|flac|ogg|opus|wma)(?:[?#].*)?$/i;
const ASSET_MATERIAL_THUMB_RE = /(?:^|\/)data\/assets\/thumbs\//i;
export const ASSET_MATERIAL_VIDEO_THUMB_MAX_EDGE = 960;
const ASSET_MATERIAL_VIDEO_THUMB_VERSION = "video-v2-" + ASSET_MATERIAL_VIDEO_THUMB_MAX_EDGE;
function normalizeText(_0x33352d) {
  return String(_0x33352d || "").trim();
}
function firstUsableCoverUrl(..._0x16f5b6) {
  for (const _0x4cd1bb of _0x16f5b6) {
    const text = normalizeText(_0x4cd1bb);
    if (!text || /^data:(?:video|audio)\//i.test(text) || NON_IMAGE_MEDIA_RE.test(text)) {
      continue;
    }
    return text;
  }
  return "";
}
function pickIndexedItem(_0x8679c8, _0x2b9abc) {
  if (!Array.isArray(_0x8679c8) || _0x8679c8.length === 0) {
    return null;
  }
  const _0xbb9d86 = Number(_0x2b9abc);
  const _0x295e5a = Number.isFinite(_0xbb9d86) ? Math.max(0, Math.trunc(_0xbb9d86)) : 0;
  return _0x8679c8[_0x295e5a] || _0x8679c8[0] || null;
}
function resolveImageCoverUrl(asset = {}) {
  if (!asset || typeof asset !== "object") {
    return "";
  }
  return firstUsableCoverUrl(resolveCanvasImageThumbUrl(asset), resolveCanvasImageDisplayUrl(asset), resolveCanvasImageSourceUrl(asset), localPathToUrl(asset.thumbLocalPath), localPathToUrl(asset.thumbnailLocalPath), localPathToUrl(asset.previewLocalPath), localPathToUrl(asset.displayLocalPath), localPathToUrl(asset.localPath), localPathToUrl(asset.originalLocalPath), asset.thumbUrl, asset.thumbnailUrl, asset.previewUrl, asset.displayUrl, asset.imageUrl, asset.sourceUrl, asset.src, asset.url, asset.resultUrl);
}
function resolveImagePreviewUrl(asset = {}) {
  if (!asset || typeof asset !== "object") {
    return "";
  }
  return firstUsableCoverUrl(resolveCanvasImageDisplayUrl(asset), resolveCanvasImagePreviewUrl(asset), resolveCanvasImageSourceUrl(asset), localPathToUrl(asset.displayLocalPath), localPathToUrl(asset.previewLocalPath), localPathToUrl(asset.originalLocalPath), localPathToUrl(asset.localPath), asset.displayUrl, asset.previewUrl, asset.imageUrl, asset.sourceUrl, asset.src, asset.url, asset.resultUrl, asset.thumbUrl, asset.thumbnailUrl);
}
function resolveVideoCoverUrl(_0x7f70c0 = {}) {
  if (!_0x7f70c0 || typeof _0x7f70c0 !== "object") {
    return "";
  }
  return firstUsableCoverUrl(resolveCanvasVideoPosterUrl(_0x7f70c0), localPathToUrl(_0x7f70c0.posterLocalPath), localPathToUrl(_0x7f70c0.coverLocalPath), localPathToUrl(_0x7f70c0.previewLocalPath), localPathToUrl(_0x7f70c0.thumbLocalPath), localPathToUrl(_0x7f70c0.thumbnailLocalPath), _0x7f70c0.posterUrl, _0x7f70c0.coverUrl, _0x7f70c0.previewUrl, _0x7f70c0.thumbUrl, _0x7f70c0.thumbnailUrl);
}
function resolveGenericCoverUrl(_0x51cd07 = {}) {
  return firstUsableCoverUrl(localPathToUrl(_0x51cd07.coverLocalPath), localPathToUrl(_0x51cd07.posterLocalPath), localPathToUrl(_0x51cd07.thumbLocalPath), localPathToUrl(_0x51cd07.thumbnailLocalPath), _0x51cd07.coverUrl, _0x51cd07.posterUrl, _0x51cd07.thumbUrl, _0x51cd07.thumbnailUrl, _0x51cd07.imageUrl, _0x51cd07.sourceUrl);
}
function resolveNodeMediaKind(_0x4988e5 = {}) {
  const _0x1a65e7 = normalizeText(_0x4988e5.type).toLowerCase();
  if (VIDEO_NODE_TYPES.has(_0x1a65e7)) {
    return "video";
  }
  if (IMAGE_NODE_TYPES.has(_0x1a65e7)) {
    return "image";
  }
  if (Array.isArray(_0x4988e5.videos) && _0x4988e5.videos.length > 0) {
    return "video";
  }
  if (Array.isArray(_0x4988e5.images) && _0x4988e5.images.length > 0 || Array.isArray(_0x4988e5.outputImages) && _0x4988e5.outputImages.length > 0) {
    return "image";
  }
  return "other";
}
function getCurrentImage(_0x493b76 = {}) {
  return pickIndexedItem(Array.isArray(_0x493b76.images) ? _0x493b76.images : _0x493b76.outputImages, _0x493b76.mainImageIndex);
}
function getCurrentVideo(_0xb026f1 = {}) {
  return pickIndexedItem(_0xb026f1.videos, _0xb026f1.mainVideoIndex);
}
function resolvePositiveDimension(..._0x18896b) {
  for (const _0x537754 of _0x18896b) {
    const _0x6f7958 = Number(_0x537754);
    if (Number.isFinite(_0x6f7958) && _0x6f7958 > 0) {
      return _0x6f7958;
    }
  }
  return 0;
}
function resolveSourceAspectRatio(node = {}) {
  if (!node || typeof node !== "object") {
    return 0;
  }
  const positiveDimension = resolvePositiveDimension(node.originalWidth, node.imageWidth, node.videoWidth, node.naturalWidth, node.mediaWidth, node.width);
  const positiveDimension2 = resolvePositiveDimension(node.originalHeight, node.imageHeight, node.videoHeight, node.naturalHeight, node.mediaHeight, node.height);
  const _0x1c7491 = positiveDimension > 0 && positiveDimension2 > 0 ? positiveDimension / positiveDimension2 : 0;
  if (_0x1c7491 >= 0.1 && _0x1c7491 <= 10) {
    return _0x1c7491;
  } else {
    return 0;
  }
}
export function resolveAssetNodeCoverUrl(_0x45a0ae = {}) {
  const nodeMediaKind = resolveNodeMediaKind(_0x45a0ae);
  if (nodeMediaKind === "image") {
    if (normalizeText(_0x45a0ae.type).toLowerCase() === "source-image") {
      const _0x2cb19b = firstUsableCoverUrl(localPathToUrl(_0x45a0ae.thumbLocalPath), localPathToUrl(_0x45a0ae.thumbnailLocalPath), _0x45a0ae.thumbUrl, _0x45a0ae.thumbnailUrl);
      if (_0x2cb19b) {
        return _0x2cb19b;
      }
    }
    return resolveImageCoverUrl(getCurrentImage(_0x45a0ae)) || resolveImageCoverUrl(_0x45a0ae);
  }
  if (nodeMediaKind === "video") {
    return resolveVideoCoverUrl(getCurrentVideo(_0x45a0ae)) || resolveVideoCoverUrl(_0x45a0ae);
  }
  return resolveGenericCoverUrl(_0x45a0ae);
}
export function resolveAssetNodePreviewUrl(_0x696216 = {}) {
  const nodeMediaKind = resolveNodeMediaKind(_0x696216);
  if (nodeMediaKind === "image") {
    return resolveImagePreviewUrl(getCurrentImage(_0x696216)) || resolveImagePreviewUrl(_0x696216);
  }
  if (nodeMediaKind === "video") {
    return resolveVideoCoverUrl(getCurrentVideo(_0x696216)) || resolveVideoCoverUrl(_0x696216);
  }
  return resolveGenericCoverUrl(_0x696216);
}
export function resolveAssetNodePreviewAspectRatio(_0x56505d = {}) {
  const nodeMediaKind = resolveNodeMediaKind(_0x56505d);
  const _0x52b490 = nodeMediaKind === "image" ? getCurrentImage(_0x56505d) : nodeMediaKind === "video" ? getCurrentVideo(_0x56505d) : null;
  return resolveSourceAspectRatio(_0x52b490) || resolveSourceAspectRatio(_0x56505d) || 4 / 3;
}
export function resolveAssetNodeCoverThumbId(_0x1f4abe = {}) {
  if (resolveNodeMediaKind(_0x1f4abe) !== "image") {
    return "";
  }
  const currentImage = getCurrentImage(_0x1f4abe);
  return normalizeText(currentImage?.thumbId || currentImage?.sourceId || _0x1f4abe.thumbId || _0x1f4abe.sourceId);
}
export function isAssetMaterialThumbnailUrl(_0x4391ae) {
  return ASSET_MATERIAL_THUMB_RE.test(normalizeText(_0x4391ae));
}
export function getAssetMaterialVideoThumbnailKey(_0x5ab1da) {
  const _0x5d77c1 = Number.isFinite(Number(_0x5ab1da)) ? Math.max(0, Math.trunc(Number(_0x5ab1da))) : 0;
  return ASSET_MATERIAL_VIDEO_THUMB_VERSION + "-" + _0x5d77c1;
}
export function isAssetMaterialVideoThumbnailUrl(_0x1e002f) {
  const text = normalizeText(_0x1e002f);
  return isAssetMaterialThumbnailUrl(text) && text.includes("_" + ASSET_MATERIAL_VIDEO_THUMB_VERSION + "-");
}
export function resolveMaterialItemThumbUrl(_0x207e98 = {}) {
  const nodeData = _0x207e98?.nodeData || {};
  const nodeMediaKind = resolveNodeMediaKind({
    ...nodeData,
    type: nodeData?.type || _0x207e98?.type
  });
  const text = normalizeText(_0x207e98?.thumbSrc);
  if (nodeMediaKind === "video" && isAssetMaterialThumbnailUrl(text)) {
    return text;
  }
  return resolveAssetNodeCoverUrl(nodeData) || text;
}
export function resolveMaterialItemPreviewUrl(_0x4dad13 = {}) {
  const nodeData = _0x4dad13?.nodeData || {};
  const nodeMediaKind = resolveNodeMediaKind({
    ...nodeData,
    type: nodeData?.type || _0x4dad13?.type
  });
  const text = normalizeText(_0x4dad13?.thumbSrc);
  if (nodeMediaKind === "video" && isAssetMaterialThumbnailUrl(text)) {
    return text;
  }
  return resolveAssetNodePreviewUrl(nodeData) || resolveMaterialItemThumbUrl(_0x4dad13);
}
export function resolveAssetMaterialVideoSourceUrl(_0xa48739 = {}) {
  if (resolveNodeMediaKind(_0xa48739) !== "video") {
    return "";
  }
  const currentVideo = getCurrentVideo(_0xa48739);
  return resolveCanvasVideoDisplayUrl(currentVideo || {}) || resolveCanvasVideoDisplayUrl(_0xa48739);
}
export function fitAssetMaterialVideoThumbnail(_0x16319a, _0x60a831, _0x1200c6 = ASSET_MATERIAL_VIDEO_THUMB_MAX_EDGE) {
  const _0x3d4e88 = Number(_0x16319a) || 0;
  const _0xc5318b = Number(_0x60a831) || 0;
  const _0x1d087c = Math.max(1, Number(_0x1200c6) || ASSET_MATERIAL_VIDEO_THUMB_MAX_EDGE);
  if (_0x3d4e88 <= 0 || _0xc5318b <= 0) {
    return {
      width: 0,
      height: 0
    };
  }
  const _0xbc0b0f = Math.min(1, _0x1d087c / _0x3d4e88, _0x1d087c / _0xc5318b);
  return {
    width: Math.max(1, Math.round(_0x3d4e88 * _0xbc0b0f)),
    height: Math.max(1, Math.round(_0xc5318b * _0xbc0b0f))
  };
}
