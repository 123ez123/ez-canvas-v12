import { isCollageImageNode, resolveCollageNodeImage } from "./collage/collageFactory.js";
import { resolveCanvasNodePlayableVideoEntry } from "./videoSyncPlayback.js";
import { resolveCanvasVideoPosterUrl } from "../services/canvasMediaLocalService.js";
import { t } from "../i18n/index.js";
export const MATERIAL_COMPARISON_KIND_IMAGE = "image";
export const MATERIAL_COMPARISON_KIND_VIDEO = "video";
function getEntryLabel(_0x26b605, _0x5698fa, _0x4b734e, _0x31d32c) {
  return String(_0x5698fa?.label || _0x26b605?.name || _0x26b605?.fileName || _0x31d32c("canvasInteraction.materialComparison.untitled", {
    index: _0x4b734e + 1
  })).trim();
}
function getEntryAspectRatio(_0x2e7f53, node) {
  const _0x2679cb = Number(node?.originalWidth || node?.videoWidth || node?.imageWidth || node?.sourceWidth || node?.width || _0x2e7f53?.originalWidth || _0x2e7f53?.videoWidth || _0x2e7f53?.imageWidth || _0x2e7f53?.sourceWidth || 0);
  const _0x39864f = Number(node?.originalHeight || node?.videoHeight || node?.imageHeight || node?.sourceHeight || node?.height || _0x2e7f53?.originalHeight || _0x2e7f53?.videoHeight || _0x2e7f53?.imageHeight || _0x2e7f53?.sourceHeight || 0);
  if (_0x2679cb <= 0 || _0x39864f <= 0) {
    return 0;
  }
  return _0x2679cb / _0x39864f;
}
function resolveImageEntry(_0x4e940e, _0x2d5a9d, _0x35c771) {
  if (!isCollageImageNode(_0x4e940e)) {
    return null;
  }
  const collageNodeImage = resolveCollageNodeImage(_0x4e940e);
  const _0x5bb657 = String(collageNodeImage?.url || "").trim();
  if (!_0x5bb657) {
    return null;
  }
  return {
    id: String(_0x4e940e?.id || "comparison-image-" + _0x2d5a9d),
    node: _0x4e940e,
    kind: MATERIAL_COMPARISON_KIND_IMAGE,
    label: getEntryLabel(_0x4e940e, collageNodeImage, _0x2d5a9d, _0x35c771),
    thumbnailUrl: _0x5bb657,
    sourceUrl: "",
    aspectRatio: getEntryAspectRatio(_0x4e940e, collageNodeImage),
    originalPromise: null,
    originalUrl: "",
    revokeUrlOnClose: false
  };
}
function resolveVideoEntry(_0x1b7644, _0x38ede5, _0x1daf52) {
  const canvasNodePlayableVideoEntry = resolveCanvasNodePlayableVideoEntry(_0x1b7644);
  if (!canvasNodePlayableVideoEntry?.source) {
    return null;
  }
  const record = canvasNodePlayableVideoEntry.record || _0x1b7644;
  return {
    id: String(_0x1b7644?.id || "comparison-video-" + _0x38ede5),
    node: _0x1b7644,
    kind: MATERIAL_COMPARISON_KIND_VIDEO,
    label: getEntryLabel(_0x1b7644, record, _0x38ede5, _0x1daf52),
    thumbnailUrl: String(resolveCanvasVideoPosterUrl(record) || resolveCanvasVideoPosterUrl(_0x1b7644) || "").trim(),
    sourceUrl: String(canvasNodePlayableVideoEntry.source || "").trim(),
    videoIndex: Number(canvasNodePlayableVideoEntry.videoIndex) || 0,
    aspectRatio: getEntryAspectRatio(_0x1b7644, record),
    originalPromise: null,
    originalUrl: "",
    revokeUrlOnClose: false
  };
}
export function resolveMaterialComparisonEntries(_0x3e7d28 = [], _0x11c764 = {}) {
  const _0x53171e = typeof _0x11c764.translate === "function" ? _0x11c764.translate : t;
  return (Array.isArray(_0x3e7d28) ? _0x3e7d28 : []).map((_0x3b7aff, _0x2ae158) => resolveImageEntry(_0x3b7aff, _0x2ae158, _0x53171e) || resolveVideoEntry(_0x3b7aff, _0x2ae158, _0x53171e)).filter(Boolean);
}
export function getMaterialComparisonKindCounts(_0x32466a = []) {
  const map = new Map();
  for (const _0xf22492 of Array.isArray(_0x32466a) ? _0x32466a : []) {
    const _0x207ef8 = String(_0xf22492?.kind || "").trim();
    if (!_0x207ef8) {
      continue;
    }
    map.set(_0x207ef8, (map.get(_0x207ef8) || 0) + 1);
  }
  return map;
}
export function findInitialMaterialComparisonPair(_0x3181e0 = []) {
  const _0x826bf0 = Array.isArray(_0x3181e0) ? _0x3181e0 : [];
  const materialComparisonKindCounts = getMaterialComparisonKindCounts(_0x826bf0);
  const index = _0x826bf0.findIndex(_0x17661f => (materialComparisonKindCounts.get(_0x17661f?.kind) || 0) >= 2);
  if (index < 0) {
    return null;
  }
  const index2 = _0x826bf0.findIndex((_0x414be0, _0x233e6a) => _0x233e6a !== index && _0x414be0?.kind === _0x826bf0[index]?.kind);
  if (index2 < 0) {
    return null;
  }
  return {
    leftIndex: index,
    rightIndex: index2
  };
}
export function hasMaterialComparisonPair(_0x286b69 = []) {
  return !!findInitialMaterialComparisonPair(resolveMaterialComparisonEntries(_0x286b69));
}
