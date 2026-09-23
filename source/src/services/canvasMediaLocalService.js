import { buildImageNodeStorageFields, pickCanvasImageLocalPath, pickCanvasThumbLocalPath, pickPreviewFallbackLocalPath, pickPreviewImageLocalPath, toLocalPathUrl } from "./imageDerivativeService.js";
import { isSafeVirtualLocalPath, localPathToUrl, normalizeLocalPath } from "../utils/localMediaPath.js";
const REMOTE_HTTP_RE = /^https?:\/\//i;
const IMAGE_NODE_TYPES = new Set(["source-image", "image", "ai-image"]);
const VIDEO_NODE_TYPES = new Set(["source-video", "video", "ai-video"]);
const AUDIO_NODE_TYPES = new Set(["source-audio", "audio", "ai-audio"]);
export const VIDEO_PROXY_VERSION_V2_1280 = "v2-1280";
const IMAGE_TRIGGER_KEYS = ["src", "imageUrl", "sourceUrl", "thumbUrl", "url", "resultUrl", "localPath", "originalLocalPath", "displayLocalPath", "thumbLocalPath"];
const VIDEO_TRIGGER_KEYS = ["src", "videoUrl", "thumbUrl", "url", "resultUrl", "localPath", "originalLocalPath", "displayLocalPath", "posterLocalPath", "videoThumbSrc", "videoMetaSrc", "videoProxyVersion", "pendingVideoProxyLocalPath", "pendingVideoProxyVersion"];
const AUDIO_TRIGGER_KEYS = ["src", "audioUrl", "url", "resultUrl", "localPath"];
function hasOwn(_0x3543e2, _0x5beef8) {
  return !!_0x3543e2 && Object.prototype.hasOwnProperty.call(_0x3543e2, _0x5beef8);
}
function normalizeText(_0x858b6c) {
  return String(_0x858b6c || "").trim();
}
function firstNonEmptyString(..._0x57d2f3) {
  for (const _0x3e1887 of _0x57d2f3) {
    const text = normalizeText(_0x3e1887);
    if (text) {
      return text;
    }
  }
  return "";
}
function touchesAnyKey(_0x5d1903, _0x3fb4da) {
  return Array.isArray(_0x3fb4da) && _0x3fb4da.some(_0x5a0659 => hasOwn(_0x5d1903, _0x5a0659));
}
function normalizeLocalUrlText(_0x1ad898) {
  const canvasLocalPath = normalizeCanvasLocalPath(_0x1ad898);
  return localPathToUrl(canvasLocalPath);
}
function pickLocalPath(_0x362968, _0x94b66c) {
  for (const _0x5be12a of _0x94b66c) {
    const canvasLocalPath = normalizeCanvasLocalPath(_0x362968?.[_0x5be12a]);
    if (canvasLocalPath) {
      return canvasLocalPath;
    }
  }
  return "";
}
function copyCommonImageMeta(_0x3c4d94, _0x4ece4c) {
  const {
    originalWidth: originalWidth,
    originalHeight: originalHeight
  } = buildImageNodeStorageFields(_0x4ece4c);
  if (originalWidth) {
    _0x3c4d94.originalWidth = originalWidth;
  }
  if (originalHeight) {
    _0x3c4d94.originalHeight = originalHeight;
  }
  if (hasOwn(_0x4ece4c, "assetId")) {
    _0x3c4d94.assetId = normalizeText(_0x4ece4c.assetId);
  }
  if (hasOwn(_0x4ece4c, "sourceId")) {
    _0x3c4d94.sourceId = normalizeText(_0x4ece4c.sourceId);
  }
  if (hasOwn(_0x4ece4c, "thumbId")) {
    _0x3c4d94.thumbId = normalizeText(_0x4ece4c.thumbId);
  }
  if (hasOwn(_0x4ece4c, "fileName")) {
    _0x3c4d94.fileName = _0x4ece4c.fileName;
  }
  if (hasOwn(_0x4ece4c, "error")) {
    _0x3c4d94.error = _0x4ece4c.error;
  }
  if (hasOwn(_0x4ece4c, "derivativeStatus")) {
    _0x3c4d94.derivativeStatus = normalizeText(_0x4ece4c.derivativeStatus);
  }
}
function copyCommonVideoMeta(_0x15970f, _0x1245b3) {
  if (hasOwn(_0x1245b3, "assetId")) {
    _0x15970f.assetId = normalizeText(_0x1245b3.assetId);
  }
  if (hasOwn(_0x1245b3, "fileName")) {
    _0x15970f.fileName = _0x1245b3.fileName;
  }
  if (hasOwn(_0x1245b3, "thumbId")) {
    _0x15970f.thumbId = normalizeText(_0x1245b3.thumbId);
  }
  if (hasOwn(_0x1245b3, "videoProxyStatus")) {
    _0x15970f.videoProxyStatus = normalizeText(_0x1245b3.videoProxyStatus);
  }
  if (hasOwn(_0x1245b3, "videoProxyVersion")) {
    _0x15970f.videoProxyVersion = normalizeText(_0x1245b3.videoProxyVersion);
  }
  if (hasOwn(_0x1245b3, "pendingVideoProxyLocalPath")) {
    _0x15970f.pendingVideoProxyLocalPath = normalizeCanvasLocalPath(_0x1245b3.pendingVideoProxyLocalPath);
  }
  if (hasOwn(_0x1245b3, "pendingVideoProxyVersion")) {
    _0x15970f.pendingVideoProxyVersion = normalizeText(_0x1245b3.pendingVideoProxyVersion);
  }
  if (hasOwn(_0x1245b3, "videoCodec")) {
    _0x15970f.videoCodec = normalizeText(_0x1245b3.videoCodec);
  }
  if (hasOwn(_0x1245b3, "videoWidth")) {
    _0x15970f.videoWidth = Number(_0x1245b3.videoWidth || 0) || 0;
  }
  if (hasOwn(_0x1245b3, "videoHeight")) {
    _0x15970f.videoHeight = Number(_0x1245b3.videoHeight || 0) || 0;
  }
  if (hasOwn(_0x1245b3, "videoDuration")) {
    _0x15970f.videoDuration = Number(_0x1245b3.videoDuration || 0) || 0;
  }
  if (hasOwn(_0x1245b3, "videoFps")) {
    _0x15970f.videoFps = Number(_0x1245b3.videoFps || 0) || 0;
  }
  if (hasOwn(_0x1245b3, "derivativeStatus")) {
    _0x15970f.derivativeStatus = normalizeText(_0x1245b3.derivativeStatus);
  }
}
function buildNormalizedImageStorage(_0x163ace = {}) {
  const localPath = pickLocalPath(_0x163ace, ["localPath", "originalLocalPath", "displayLocalPath", "imageUrl", "sourceUrl", "src", "url", "resultUrl"]);
  const localPath2 = pickLocalPath(_0x163ace, ["originalLocalPath", "localPath", "originalUrl", "sourceUrl", "imageUrl", "src", "url", "resultUrl"]);
  const localPath3 = pickLocalPath(_0x163ace, ["displayLocalPath", "displayUrl", "imageUrl", "src", "url", "resultUrl"]);
  const localPath4 = pickLocalPath(_0x163ace, ["thumbLocalPath", "thumbUrl"]);
  return buildImageNodeStorageFields({
    ..._0x163ace,
    localPath: localPath,
    originalLocalPath: localPath2,
    displayLocalPath: localPath3,
    thumbLocalPath: localPath4
  });
}
export function resolveCanvasImageSourceUrl(_0x226ec7 = {}) {
  const normalizedImageStorage = buildNormalizedImageStorage(_0x226ec7);
  const previewImageLocalPath = pickPreviewImageLocalPath(normalizedImageStorage) || normalizedImageStorage.originalLocalPath || normalizedImageStorage.localPath;
  return toLocalPathUrl(previewImageLocalPath);
}
function resolveCanvasImageDisplayPath(_0x401938 = {}) {
  return pickCanvasImageLocalPath(buildNormalizedImageStorage(_0x401938));
}
function resolveCanvasImageThumbPath(_0x234712 = {}) {
  return pickCanvasThumbLocalPath(buildNormalizedImageStorage(_0x234712));
}
export function isRemoteHttpUrl(_0x1ad97b) {
  return REMOTE_HTTP_RE.test(normalizeText(_0x1ad97b));
}
export function normalizeCanvasLocalPath(_0xe6db2) {
  return normalizeLocalPath(_0xe6db2);
}
export function toCanvasLocalUrl(_0x5885c1) {
  return localPathToUrl(_0x5885c1);
}
export function resolveCanvasImageDisplayUrl(_0xa6a715 = {}) {
  return toLocalPathUrl(resolveCanvasImageDisplayPath(_0xa6a715));
}
export function resolveCanvasImageThumbUrl(_0x1866bc = {}) {
  return toLocalPathUrl(resolveCanvasImageThumbPath(_0x1866bc));
}
export function resolveCanvasImageLowZoomUrl(_0x547bf6 = {}) {
  return resolveCanvasImageThumbUrl(_0x547bf6) || resolveCanvasImageDisplayUrl(_0x547bf6) || resolveCanvasImageSourceUrl(_0x547bf6);
}
export function resolveCanvasImagePreviewUrl(_0x52d1c6 = {}) {
  const normalizedImageStorage = buildNormalizedImageStorage(_0x52d1c6);
  const _0x4b871b = firstNonEmptyString(pickPreviewImageLocalPath(normalizedImageStorage), pickPreviewFallbackLocalPath(normalizedImageStorage));
  return toLocalPathUrl(_0x4b871b);
}
export function resolveCanvasVideoLocalPath(_0x210e4e = {}) {
  const localPath = pickLocalPath(_0x210e4e, ["displayLocalPath"]);
  if (localPath) {
    return localPath;
  }
  const text = normalizeText(_0x210e4e?.videoProxyStatus);
  if (text === "processing" || text === "waiting") {
    return "";
  }
  return pickLocalPath(_0x210e4e, ["src", "videoUrl", "url", "resultUrl", "localPath"]);
}
export function resolveCanvasVideoUrl(_0x450175 = {}) {
  return toCanvasLocalUrl(resolveCanvasVideoLocalPath(_0x450175));
}
export function resolveCanvasVideoDisplayUrl(_0x236eff = {}) {
  return resolveCanvasVideoUrl(_0x236eff);
}
export function buildCanvasVideoProxyPromotionPatch(_0x4ebf43 = {}) {
  const localPath = pickLocalPath(_0x4ebf43, ["pendingVideoProxyLocalPath"]);
  const text = normalizeText(_0x4ebf43?.pendingVideoProxyVersion);
  if (!localPath || text !== VIDEO_PROXY_VERSION_V2_1280) {
    return null;
  }
  return {
    ...buildCanvasLocalVideoFields({
      displayLocalPath: localPath,
      videoProxyStatus: "generated",
      videoProxyVersion: text
    }),
    pendingVideoProxyLocalPath: "",
    pendingVideoProxyVersion: "",
    videoProxyMigrationStatus: "promoted",
    videoProxyMigrationError: ""
  };
}
function normalizeCanvasVideoPosterUrl(_0x162550, {
  localOnly = false
} = {}) {
  const text = normalizeText(_0x162550);
  if (!text) {
    return "";
  }
  if (/^data:image\//i.test(text) || /^blob:/i.test(text) || /^aic-local-preview:/i.test(text)) {
    return text;
  }
  if (/^(?:https?:|file:)/i.test(text)) {
    return "";
  }
  const _0x2da0e7 = localPathToUrl(text);
  if (_0x2da0e7) {
    return _0x2da0e7;
  }
  if (localOnly) {
    return "";
  } else {
    return text;
  }
}
export function resolveCanvasVideoPosterUrl(_0x1a0ae5 = {}) {
  const _0x37c2e9 = Array.isArray(_0x1a0ae5?.videos) ? _0x1a0ae5.videos : [];
  const _0x4afb52 = Math.max(0, Number(_0x1a0ae5?.mainVideoIndex) || 0);
  const _0x17e0c8 = _0x37c2e9[_0x4afb52] || _0x37c2e9[0] || null;
  const _0x1d5810 = [[_0x17e0c8?.posterLocalPath, true], [_0x17e0c8?.previewLocalPath, true], [_0x17e0c8?.thumbLocalPath, true], [_0x17e0c8?.thumbnailLocalPath, true], [_0x17e0c8?.posterUrl, false], [_0x17e0c8?.previewUrl, false], [_0x17e0c8?.thumbUrl, false], [_0x17e0c8?.thumbnailUrl, false], [_0x1a0ae5?.posterLocalPath, true], [_0x1a0ae5?.previewLocalPath, true], [_0x1a0ae5?.thumbLocalPath, true], [_0x1a0ae5?.thumbnailLocalPath, true], [_0x1a0ae5?.posterUrl, false], [_0x1a0ae5?.previewUrl, false], [_0x1a0ae5?.thumbUrl, false], [_0x1a0ae5?.thumbnailUrl, false]];
  for (const [_0xfda386, _0x2a928b] of _0x1d5810) {
    const canvasVideoPosterUrl = normalizeCanvasVideoPosterUrl(_0xfda386, {
      localOnly: _0x2a928b
    });
    if (canvasVideoPosterUrl) {
      return canvasVideoPosterUrl;
    }
  }
  return "";
}
export function resolveCanvasAudioLocalPath(_0xb72c5c = {}) {
  const _0x5ca33b = Array.isArray(_0xb72c5c?.audios) ? _0xb72c5c.audios : [];
  const _0x56f4a8 = Number.isFinite(Number(_0xb72c5c?.mainAudioIndex)) ? Math.max(0, Math.trunc(Number(_0xb72c5c.mainAudioIndex))) : 0;
  const _0x10ed45 = _0x5ca33b[_0x56f4a8] || _0x5ca33b[0] || null;
  const localPath = pickLocalPath(_0x10ed45, ["localPath", "audioUrl", "src", "url", "resultUrl"]);
  if (localPath) {
    return localPath;
  }
  return pickLocalPath(_0xb72c5c, ["localPath", "audioUrl", "src", "url", "resultUrl"]);
}
export function resolveCanvasAudioUrl(_0x3e36d3 = {}) {
  return toCanvasLocalUrl(resolveCanvasAudioLocalPath(_0x3e36d3));
}
export function buildCanvasLocalImageFields(_0x480230 = {}, _0x3d16f2 = {}) {
  const normalizedImageStorage = buildNormalizedImageStorage(_0x480230);
  const _0x22766d = toLocalPathUrl(pickCanvasImageLocalPath(normalizedImageStorage));
  const canvasImageSourceUrl = resolveCanvasImageSourceUrl(normalizedImageStorage);
  const _0x3436bb = toLocalPathUrl(pickCanvasThumbLocalPath(normalizedImageStorage));
  const hasOwn2 = _0x3d16f2.includeSrc === true || hasOwn(_0x480230, "src");
  const hasOwn3 = _0x3d16f2.includeCanonicalUrl === true || hasOwn(_0x480230, "url");
  const hasOwn4 = _0x3d16f2.includeResultUrl === true || hasOwn(_0x480230, "resultUrl");
  const _0x3b82d9 = {};
  if (hasOwn(_0x480230, "localPath") || normalizedImageStorage.localPath || normalizedImageStorage.originalLocalPath) {
    _0x3b82d9.localPath = normalizedImageStorage.localPath || "";
    _0x3b82d9.originalLocalPath = normalizedImageStorage.originalLocalPath || "";
  }
  if (hasOwn(_0x480230, "displayLocalPath") || normalizedImageStorage.displayLocalPath) {
    _0x3b82d9.displayLocalPath = normalizedImageStorage.displayLocalPath || "";
  }
  if (hasOwn(_0x480230, "thumbLocalPath") || hasOwn(_0x480230, "thumbUrl") || normalizedImageStorage.thumbLocalPath) {
    _0x3b82d9.thumbLocalPath = normalizedImageStorage.thumbLocalPath || "";
  }
  if (touchesAnyKey(_0x480230, ["imageUrl", "sourceUrl", "thumbUrl", "localPath", "originalLocalPath", "displayLocalPath", "thumbLocalPath", "src", "url", "resultUrl"]) || _0x22766d || canvasImageSourceUrl || _0x3436bb) {
    _0x3b82d9.imageUrl = _0x22766d || "";
    _0x3b82d9.sourceUrl = canvasImageSourceUrl || "";
    _0x3b82d9.thumbUrl = _0x3436bb || "";
  }
  if (hasOwn2) {
    _0x3b82d9.src = _0x22766d || "";
  }
  if (hasOwn3) {
    _0x3b82d9.url = _0x22766d || "";
  }
  if (hasOwn4) {
    _0x3b82d9.resultUrl = _0x22766d || "";
  }
  copyCommonImageMeta(_0x3b82d9, _0x480230);
  return _0x3b82d9;
}
export function buildCanvasLocalVideoFields(_0x2cd7f0 = {}, _0x57c1d2 = {}) {
  const localPath = pickLocalPath(_0x2cd7f0, ["localPath", "originalLocalPath", "videoUrl", "src", "url", "resultUrl"]);
  const localPath2 = pickLocalPath(_0x2cd7f0, ["originalLocalPath"]);
  const localPath3 = pickLocalPath(_0x2cd7f0, ["displayLocalPath"]);
  const canvasVideoLocalPath = resolveCanvasVideoLocalPath(_0x2cd7f0);
  const _0x47e4ee = toLocalPathUrl(canvasVideoLocalPath);
  const _0x368b22 = toCanvasLocalUrl(_0x2cd7f0?.thumbUrl);
  const localPath4 = pickLocalPath(_0x2cd7f0, ["posterLocalPath"]);
  const _0x10db21 = toLocalPathUrl(localPath4);
  const _0x1da50a = toCanvasLocalUrl(_0x2cd7f0?.videoThumbSrc || canvasVideoLocalPath);
  const hasOwn2 = _0x57c1d2.includeCanonicalUrl === true || hasOwn(_0x2cd7f0, "url");
  const hasOwn3 = _0x57c1d2.includeResultUrl === true || hasOwn(_0x2cd7f0, "resultUrl");
  const _0x48ebbe = {};
  if (hasOwn(_0x2cd7f0, "localPath") || hasOwn(_0x2cd7f0, "videoUrl") || hasOwn(_0x2cd7f0, "src") || hasOwn(_0x2cd7f0, "url") || hasOwn(_0x2cd7f0, "resultUrl") || hasOwn(_0x2cd7f0, "displayLocalPath") || canvasVideoLocalPath) {
    if (hasOwn(_0x2cd7f0, "localPath") || hasOwn(_0x2cd7f0, "videoUrl") || hasOwn(_0x2cd7f0, "src") || hasOwn(_0x2cd7f0, "url") || hasOwn(_0x2cd7f0, "resultUrl") || localPath) {
      _0x48ebbe.localPath = localPath || "";
    }
    if (hasOwn(_0x2cd7f0, "originalLocalPath") || localPath2) {
      _0x48ebbe.originalLocalPath = localPath2 || "";
    }
    if (hasOwn(_0x2cd7f0, "displayLocalPath") || localPath3) {
      _0x48ebbe.displayLocalPath = localPath3 || "";
    }
    _0x48ebbe.videoUrl = _0x47e4ee || "";
    _0x48ebbe.src = _0x47e4ee || "";
  }
  if (hasOwn(_0x2cd7f0, "thumbUrl") || _0x368b22) {
    _0x48ebbe.thumbUrl = _0x368b22 || _0x10db21 || "";
  }
  if (hasOwn(_0x2cd7f0, "posterLocalPath") || localPath4) {
    _0x48ebbe.posterLocalPath = localPath4 || "";
    if (!_0x48ebbe.thumbUrl) {
      _0x48ebbe.thumbUrl = _0x10db21 || "";
    }
  }
  if (hasOwn(_0x2cd7f0, "videoThumbSrc")) {
    _0x48ebbe.videoThumbSrc = _0x1da50a || "";
  }
  if (hasOwn(_0x2cd7f0, "videoMetaSrc")) {
    _0x48ebbe.videoMetaSrc = toCanvasLocalUrl(_0x2cd7f0.videoMetaSrc || canvasVideoLocalPath);
  }
  if (hasOwn2) {
    _0x48ebbe.url = _0x47e4ee || "";
  }
  if (hasOwn3) {
    _0x48ebbe.resultUrl = _0x47e4ee || "";
  }
  copyCommonVideoMeta(_0x48ebbe, _0x2cd7f0);
  return _0x48ebbe;
}
export function buildCanvasLocalAudioFields(_0xddfb36 = {}, _0x171308 = {}) {
  const canvasAudioLocalPath = resolveCanvasAudioLocalPath(_0xddfb36);
  const _0x1ae0b7 = toLocalPathUrl(canvasAudioLocalPath);
  const localPath = pickLocalPath(_0xddfb36, ["waveformLocalPath"]);
  const hasOwn2 = _0x171308.includeCanonicalUrl === true || hasOwn(_0xddfb36, "url");
  const hasOwn3 = _0x171308.includeResultUrl === true || hasOwn(_0xddfb36, "resultUrl");
  const _0x45c2fb = {};
  if (hasOwn(_0xddfb36, "localPath") || hasOwn(_0xddfb36, "audioUrl") || hasOwn(_0xddfb36, "src") || hasOwn(_0xddfb36, "url") || hasOwn(_0xddfb36, "resultUrl") || canvasAudioLocalPath) {
    _0x45c2fb.localPath = canvasAudioLocalPath || "";
    _0x45c2fb.audioUrl = _0x1ae0b7 || "";
    _0x45c2fb.src = _0x1ae0b7 || "";
  }
  if (hasOwn2) {
    _0x45c2fb.url = _0x1ae0b7 || "";
  }
  if (hasOwn3) {
    _0x45c2fb.resultUrl = _0x1ae0b7 || "";
  }
  if (hasOwn(_0xddfb36, "waveformLocalPath") || localPath) {
    _0x45c2fb.waveformLocalPath = localPath || "";
  }
  if (hasOwn(_0xddfb36, "assetId")) {
    _0x45c2fb.assetId = normalizeText(_0xddfb36.assetId);
  }
  if (hasOwn(_0xddfb36, "derivativeStatus")) {
    _0x45c2fb.derivativeStatus = normalizeText(_0xddfb36.derivativeStatus);
  }
  if (hasOwn(_0xddfb36, "fileName")) {
    _0x45c2fb.fileName = _0xddfb36.fileName;
  }
  return _0x45c2fb;
}
function normalizeRemoteMediaFallback() {
  return "";
}
function normalizeImageCollection(_0x5e5957) {
  if (!Array.isArray(_0x5e5957)) {
    return _0x5e5957;
  }
  return _0x5e5957.map(_0x45be9a => {
    if (!_0x45be9a || typeof _0x45be9a !== "object") {
      return _0x45be9a;
    }
    return {
      ..._0x45be9a,
      ...buildCanvasLocalImageFields(_0x45be9a, {
        includeSrc: hasOwn(_0x45be9a, "src"),
        includeCanonicalUrl: hasOwn(_0x45be9a, "url"),
        includeResultUrl: hasOwn(_0x45be9a, "resultUrl")
      }),
      remoteFallbackUrl: normalizeRemoteMediaFallback(_0x45be9a)
    };
  });
}
function normalizeVideoCollection(_0xd8e8c8) {
  if (!Array.isArray(_0xd8e8c8)) {
    return _0xd8e8c8;
  }
  return _0xd8e8c8.map(_0x1f81ea => {
    if (!_0x1f81ea || typeof _0x1f81ea !== "object") {
      return _0x1f81ea;
    }
    return {
      ..._0x1f81ea,
      ...buildCanvasLocalVideoFields(_0x1f81ea, {
        includeCanonicalUrl: hasOwn(_0x1f81ea, "url"),
        includeResultUrl: hasOwn(_0x1f81ea, "resultUrl")
      }),
      remoteFallbackUrl: normalizeRemoteMediaFallback(_0x1f81ea)
    };
  });
}
function normalizeAudioCollection(_0x1b2644) {
  if (!Array.isArray(_0x1b2644)) {
    return _0x1b2644;
  }
  return _0x1b2644.map(_0x56750b => {
    if (!_0x56750b || typeof _0x56750b !== "object") {
      return _0x56750b;
    }
    return {
      ..._0x56750b,
      ...buildCanvasLocalAudioFields(_0x56750b, {
        includeCanonicalUrl: hasOwn(_0x56750b, "url"),
        includeResultUrl: hasOwn(_0x56750b, "resultUrl")
      })
    };
  });
}
function validateUrlField(_0x3ba13b, _0x5c60f9) {
  const text = normalizeText(_0x5c60f9);
  if (!text) {
    return;
  }
  if (normalizeLocalUrlText(text) !== text) {
    throw new Error("[canvasMediaLocalService] " + _0x3ba13b + " 必须是本地 URL");
  }
}
function validatePathField(_0x114bb5, _0xbc123e) {
  const text = normalizeText(_0xbc123e);
  if (!text) {
    return;
  }
  const canvasLocalPath = normalizeCanvasLocalPath(text);
  if (!canvasLocalPath || !isSafeVirtualLocalPath(canvasLocalPath)) {
    throw new Error("[canvasMediaLocalService] " + _0x114bb5 + " 必须是本地路径");
  }
}
export function assertCanvasMediaPatchLocalOnly(_0x4c51db = {}) {
  if (!_0x4c51db || typeof _0x4c51db !== "object") {
    return;
  }
  const _0x28eb0f = _0x100dcd => {
    if (!_0x100dcd || typeof _0x100dcd !== "object") {
      return;
    }
    for (const _0x20c2a0 of ["src", "imageUrl", "sourceUrl", "thumbUrl", "videoUrl", "audioUrl", "url", "resultUrl", "videoThumbSrc", "videoMetaSrc"]) {
      if (hasOwn(_0x100dcd, _0x20c2a0)) {
        validateUrlField(_0x20c2a0, _0x100dcd[_0x20c2a0]);
      }
    }
    for (const _0x8f263 of ["localPath", "originalLocalPath", "displayLocalPath", "pendingVideoProxyLocalPath", "thumbLocalPath", "posterLocalPath", "waveformLocalPath", "imageLocalPath", "path"]) {
      if (hasOwn(_0x100dcd, _0x8f263)) {
        validatePathField(_0x8f263, _0x100dcd[_0x8f263]);
      }
    }
  };
  _0x28eb0f(_0x4c51db);
  if (Array.isArray(_0x4c51db.images)) {
    for (const _0x4661c8 of _0x4c51db.images) {
      _0x28eb0f(_0x4661c8);
    }
  }
  if (Array.isArray(_0x4c51db.videos)) {
    for (const _0x1d3081 of _0x4c51db.videos) {
      _0x28eb0f(_0x1d3081);
    }
  }
  if (Array.isArray(_0x4c51db.audios)) {
    for (const _0xcf9cd4 of _0x4c51db.audios) {
      _0x28eb0f(_0xcf9cd4);
    }
  }
}
export function sanitizeCanvasNodeMediaPatchForStore(_0x17305d = {}, _0x2f080f = null) {
  if (!_0x17305d || typeof _0x17305d !== "object" || Array.isArray(_0x17305d)) {
    return _0x17305d;
  }
  const text = normalizeText(_0x17305d.type || _0x2f080f?.type);
  const _0x141659 = {
    ..._0x17305d
  };
  if (hasOwn(_0x17305d, "images")) {
    _0x141659.images = normalizeImageCollection(_0x17305d.images);
  }
  if (hasOwn(_0x17305d, "remoteFallbackUrl") || hasOwn(_0x17305d, "localSaveError")) {
    _0x141659.remoteFallbackUrl = normalizeRemoteMediaFallback({
      ...(_0x2f080f && typeof _0x2f080f === "object" ? _0x2f080f : {}),
      ..._0x17305d
    });
  }
  if (hasOwn(_0x17305d, "videos")) {
    _0x141659.videos = normalizeVideoCollection(_0x17305d.videos);
  }
  if (hasOwn(_0x17305d, "audios")) {
    _0x141659.audios = normalizeAudioCollection(_0x17305d.audios);
  }
  const hasOwn2 = hasOwn(_0x17305d, "images") || !VIDEO_NODE_TYPES.has(text) && !AUDIO_NODE_TYPES.has(text) && (touchesAnyKey(_0x17305d, IMAGE_TRIGGER_KEYS) || IMAGE_NODE_TYPES.has(text) && touchesAnyKey(_0x17305d, ["src", "localPath", "fileName"]));
  if (hasOwn2) {
    Object.assign(_0x141659, buildCanvasLocalImageFields(_0x17305d, {
      includeSrc: hasOwn(_0x17305d, "src") || IMAGE_NODE_TYPES.has(text),
      includeCanonicalUrl: hasOwn(_0x17305d, "url"),
      includeResultUrl: hasOwn(_0x17305d, "resultUrl")
    }));
  }
  const hasOwn3 = hasOwn(_0x17305d, "videos") || touchesAnyKey(_0x17305d, ["videoUrl", "videoThumbSrc", "videoMetaSrc", "posterLocalPath", "videoProxyStatus", "videoProxyVersion"]) || VIDEO_NODE_TYPES.has(text) && touchesAnyKey(_0x17305d, VIDEO_TRIGGER_KEYS);
  if (hasOwn3) {
    Object.assign(_0x141659, buildCanvasLocalVideoFields(_0x17305d, {
      includeCanonicalUrl: hasOwn(_0x17305d, "url"),
      includeResultUrl: hasOwn(_0x17305d, "resultUrl")
    }));
  }
  const hasOwn4 = hasOwn(_0x17305d, "audios") || hasOwn(_0x17305d, "audioUrl") || AUDIO_NODE_TYPES.has(text) && touchesAnyKey(_0x17305d, ["src", "localPath", "waveformLocalPath", "fileName"]);
  if (hasOwn4) {
    Object.assign(_0x141659, buildCanvasLocalAudioFields(_0x17305d, {
      includeCanonicalUrl: hasOwn(_0x17305d, "url"),
      includeResultUrl: hasOwn(_0x17305d, "resultUrl")
    }));
  }
  return _0x141659;
}
