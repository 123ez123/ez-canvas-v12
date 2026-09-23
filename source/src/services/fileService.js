import { generateThumbnail } from "../modules/imageUtils.js";
import { ensureLocalImageDerivatives, uploadFile } from "./projectService.js";
import { buildImageNodeStorageFields } from "./imageDerivativeService.js";
import AppStoreDefault from "../core/stores/appStore.js";
import { screenToWorld } from "../core/math.js";
import { showError, showWarning } from "./toastService.js";
import { setThumbnail } from "./thumbnailCacheService.js";
import { installMediaTaskUpdateListener, shouldApplyMediaTaskEventToNode } from "./mediaTaskService.js";
import { logDiagnosticEvent } from "./diagnosticsService.js";
import { logDragImportProfile } from "./dragImportDiagnostics.js";
import { desktopBridge } from "./desktopBridge.js";
import { subscribeAssetUpdates } from "./assetUpdateService.js";
import { saveTextDownload } from "./downloadSaveService.js";
import { isProjectImportFileName } from "../utils/canvasProjectFileNames.js";
import { localPathToUrl, pickResultLocalPath } from "../utils/localMediaPath.js";
import { t } from "../i18n/index.js";
import { AI_GENERATION_NODE_SHORT_SIDE, AI_TEXT_DEFAULT_RATIO, MEDIA_CLIP_COMPACT_SIZE, SOURCE_MEDIA_AUTO_RESIZE_SHORT_SIDE } from "./mediaSizingPolicy.js";
export const CANVAS_VIDEO_IMPORT_MAX_BYTES = 314572800;
export const CANVAS_VIDEO_IMPORT_MAX_MB = Math.round(CANVAS_VIDEO_IMPORT_MAX_BYTES / 1024 / 1024);
import { WEB_PREVIEW_MIN_SIZE } from "../modules/webPreviewSizing.js";
import { WHITEBOARD_DEFAULT_SIZE } from "../modules/whiteboard/whiteboardNodeData.js";
export { AI_GENERATION_NODE_SHORT_SIDE, AI_TEXT_DEFAULT_RATIO, MEDIA_CLIP_COMPACT_SIZE, SOURCE_MEDIA_AUTO_RESIZE_SHORT_SIDE } from "./mediaSizingPolicy.js";
function _toOneLineMessage(_0x32d68e) {
  const _0x520345 = typeof _0x32d68e === "string" ? _0x32d68e : _0x32d68e?.message ? String(_0x32d68e.message) : t("fileService.unknownError");
  return _0x520345.replace(/\s+/g, " ").trim();
}
function _profileDragImport(_0x110076, _0x37ebed = {}) {
  logDragImportProfile(_0x110076, _0x37ebed);
}
const ASSET_MEDIA_TASK_STATUS_RANK = new Map([["waiting", 1], ["processing", 2], ["cancelled", 3], ["failed", 3], ["complete", 3]]);
let _assetUpdatedListenerInstalled = false;
function normalizeAssetUpdatedAt(_0x1f91c5) {
  const _0x19e058 = String(_0x1f91c5 || "").trim();
  if (!_0x19e058) {
    return "";
  }
  const _0x2024dd = Date.parse(_0x19e058);
  if (Number.isFinite(_0x2024dd)) {
    return _0x2024dd;
  } else {
    return "";
  }
}
function normalizeAssetRevision(_0x55961d) {
  const _0x320eb5 = Math.trunc(Number(_0x55961d));
  if (Number.isFinite(_0x320eb5) && _0x320eb5 > 0) {
    return _0x320eb5;
  } else {
    return 0;
  }
}
export function shouldApplyElectronAssetUpdateToNode(_0x48b138 = {}, _0x95a490 = {}) {
  const assetRevision = normalizeAssetRevision(_0x95a490?.assetRevision);
  const assetRevision2 = normalizeAssetRevision(_0x48b138?.assetRevision);
  if (assetRevision > 0 && assetRevision2 > 0) {
    return assetRevision > assetRevision2;
  }
  const assetUpdatedAt = normalizeAssetUpdatedAt(_0x95a490?.assetUpdatedAt || _0x95a490?.updatedAt);
  const assetUpdatedAt2 = normalizeAssetUpdatedAt(_0x48b138?.assetUpdatedAt);
  const _0x5ecaf8 = assetUpdatedAt !== "" && assetUpdatedAt2 !== "";
  if (_0x5ecaf8 && assetUpdatedAt < assetUpdatedAt2) {
    return false;
  }
  const response_94d61 = {
    taskId: _0x95a490?.mediaTaskId || "",
    kind: _0x95a490?.mediaTaskKind || "",
    status: _0x95a490?.mediaTaskStatus || ""
  };
  if (shouldApplyMediaTaskEventToNode(_0x48b138, response_94d61)) {
    const _0x1bb3b4 = String(response_94d61.taskId || "").trim();
    const _0x19ca0f = String(_0x48b138?.mediaTaskId || "").trim();
    if (!_0x1bb3b4 || !_0x19ca0f || _0x1bb3b4 === _0x19ca0f) {
      const _0x6b560e = ASSET_MEDIA_TASK_STATUS_RANK.get(String(response_94d61.status || "").trim().toLowerCase()) || 0;
      const _0x371d7c = ASSET_MEDIA_TASK_STATUS_RANK.get(String(_0x48b138?.mediaTaskStatus || "").trim().toLowerCase()) || 0;
      if (_0x6b560e < _0x371d7c) {
        return false;
      }
    }
    return true;
  }
  return _0x5ecaf8 && assetUpdatedAt > assetUpdatedAt2;
}
function assignPositiveNumber(_0x37964e, _0x3c87a5, ..._0x1e05b6) {
  const _0x5db649 = _0x1e05b6.map(_0x509d26 => Number(_0x509d26)).find(_0x49ec5d => Number.isFinite(_0x49ec5d) && _0x49ec5d > 0);
  if (_0x5db649 !== undefined) {
    _0x37964e[_0x3c87a5] = _0x5db649;
  }
}
export function buildElectronAssetNodePatch(asset = {}) {
  const _0xc69a48 = String(asset?.assetId || "").trim();
  if (!_0xc69a48) {
    return {};
  }
  const _0x1cc5da = {
    assetId: _0xc69a48,
    localPath: asset?.localPath || asset?.originalLocalPath || "",
    originalLocalPath: asset?.originalLocalPath || asset?.localPath || "",
    displayLocalPath: asset?.displayLocalPath || "",
    thumbLocalPath: asset?.thumbLocalPath || asset?.posterLocalPath || "",
    posterLocalPath: asset?.posterLocalPath || "",
    waveformLocalPath: asset?.waveformLocalPath || "",
    derivativeStatus: asset?.derivativeStatus || asset?.status || "",
    mediaTaskId: asset?.mediaTaskId || "",
    mediaTaskKind: asset?.mediaTaskKind || "",
    mediaTaskStatus: asset?.mediaTaskStatus || "",
    mediaTaskProgress: Number(asset?.mediaTaskProgress || 0) || 0,
    mediaTaskError: asset?.mediaTaskError || "",
    videoProxyStatus: asset?.videoProxyStatus || "",
    videoProxyVersion: asset?.videoProxyVersion || "",
    videoCodec: asset?.videoCodec || ""
  };
  const _0x43e701 = String(asset?.assetUpdatedAt || asset?.updatedAt || "").trim();
  const assetRevision = normalizeAssetRevision(asset?.assetRevision);
  if (assetRevision > 0) {
    _0x1cc5da.assetRevision = assetRevision;
  }
  if (_0x43e701) {
    _0x1cc5da.assetUpdatedAt = _0x43e701;
  }
  assignPositiveNumber(_0x1cc5da, "videoWidth", asset?.videoWidth, asset?.width);
  assignPositiveNumber(_0x1cc5da, "videoHeight", asset?.videoHeight, asset?.height);
  assignPositiveNumber(_0x1cc5da, "videoDuration", asset?.videoDuration);
  assignPositiveNumber(_0x1cc5da, "videoFps", asset?.videoFps);
  if (asset?.kind === "image") {
    _0x1cc5da.src = asset?.displayUrl || asset?.url || "";
    _0x1cc5da.imageUrl = asset?.displayUrl || asset?.url || "";
    _0x1cc5da.sourceUrl = asset?.originalUrl || "";
    _0x1cc5da.thumbUrl = asset?.thumbUrl || "";
  } else if (asset?.kind === "video") {
    _0x1cc5da.src = asset?.displayUrl || asset?.url || asset?.originalUrl || "";
    _0x1cc5da.videoUrl = asset?.displayUrl || asset?.url || asset?.originalUrl || "";
    _0x1cc5da.sourceUrl = asset?.originalUrl || asset?.url || "";
    _0x1cc5da.thumbUrl = asset?.posterUrl || asset?.thumbUrl || "";
  } else if (asset?.kind === "audio") {
    _0x1cc5da.src = asset?.originalUrl || asset?.url || "";
    _0x1cc5da.audioUrl = asset?.originalUrl || asset?.url || "";
  }
  return _0x1cc5da;
}
export function applyElectronAssetUpdate(_0xe3d706 = {}, _0x5cb373 = AppStoreDefault) {
  const _0x14badc = String(_0xe3d706?.assetId || "").trim();
  if (!_0x14badc) {
    return [];
  }
  const _0x301ea6 = typeof _0x5cb373?.getStateRaw === "function" ? _0x5cb373.getStateRaw() : _0x5cb373?.getState?.();
  const nodes = _0x301ea6?.nodes || {};
  const _0x33faf4 = [];
  Object.values(nodes).forEach(_0x2e3b72 => {
    if (String(_0x2e3b72?.assetId || "").trim() !== _0x14badc) {
      return;
    }
    if (!shouldApplyElectronAssetUpdateToNode(_0x2e3b72, _0xe3d706)) {
      return;
    }
    const electronAssetNodePatch = buildElectronAssetNodePatch(_0xe3d706);
    const _0x8f3977 = Object.entries(electronAssetNodePatch).some(([_0x58d612, _0x4c4fc5]) => _0x2e3b72?.[_0x58d612] !== _0x4c4fc5);
    if (!_0x8f3977) {
      return;
    }
    _0x5cb373.updateNodeData(_0x2e3b72.id, electronAssetNodePatch);
    _0x33faf4.push(_0x2e3b72.id);
  });
  return _0x33faf4;
}
function installElectronAssetUpdatedListener() {
  if (_assetUpdatedListenerInstalled) {
    return;
  }
  _assetUpdatedListenerInstalled = true;
  if (!desktopBridge.assetImport.canSubscribeUpdates()) {
    return;
  }
  subscribeAssetUpdates(_0x40e27b => {
    applyElectronAssetUpdate(_0x40e27b);
  });
}
installElectronAssetUpdatedListener();
installMediaTaskUpdateListener();
export function getBaseName(_0x2d3e37) {
  const _0x1add87 = String(_0x2d3e37 || "").trim();
  return _0x1add87.replace(/\.[^/.]+$/, "");
}
function getDefaultNodeName(_0x9076e0) {
  const _0x52f372 = {
    "source-image": t("fileService.defaultNames.image"),
    "source-video": t("fileService.defaultNames.video"),
    "source-audio": t("fileService.defaultNames.audio"),
    "media-clip": t("fileService.defaultNames.mediaClip"),
    "source-text": t("fileService.defaultNames.text")
  };
  return _0x52f372[_0x9076e0] || t("fileService.defaultNames.file");
}
export function getNodeTypeByFile(_0x2266ca) {
  if (_0x2266ca.type.startsWith("image/")) {
    return "source-image";
  }
  if (_0x2266ca.type.startsWith("video/")) {
    return "source-video";
  }
  if (_0x2266ca.type.startsWith("audio/")) {
    return "source-audio";
  }
  if (_0x2266ca.type === "text/plain" || _0x2266ca.name.endsWith(".txt")) {
    return "source-text";
  }
  return null;
}
export function getNodeDefaultSize(_0x1c87cd) {
  const _0x6bbd8a = {
    "source-image": {
      width: 512,
      height: 288
    },
    "source-video": {
      width: 512,
      height: 288
    },
    "web-preview": {
      ...WEB_PREVIEW_MIN_SIZE
    },
    "web-reference-card": {
      width: 420,
      height: 360
    },
    "source-audio": {
      width: 320,
      height: 140
    },
    "media-clip": {
      ...MEDIA_CLIP_COMPACT_SIZE
    },
    collage: {
      width: 576,
      height: 576
    },
    whiteboard: {
      ...WHITEBOARD_DEFAULT_SIZE
    },
    "source-text": {
      width: 512,
      height: 288
    },
    "comment-note": {
      width: 260,
      height: 120
    },
    debug: {
      width: 360,
      height: 640
    },
    storyboard: {
      width: 900,
      height: 900
    },
    "storyboard-script": {
      width: 1024,
      height: 576
    },
    "panorama-scene": {
      width: 1024,
      height: 576
    },
    "panorama-360": {
      width: 1024,
      height: 576
    }
  };
  return _0x6bbd8a[_0x1c87cd] || {
    width: 320,
    height: 180
  };
}
export function getAutoMediaSizeByShortSide(_0x291b02, _0x3484ce, _0x2c9323 = SOURCE_MEDIA_AUTO_RESIZE_SHORT_SIDE) {
  const _0x37abcb = Math.max(1, Number(_0x291b02) || 1);
  const _0x3d8662 = Math.max(1, Number(_0x3484ce) || 1);
  const _0x4c165a = Math.max(1, Number(_0x2c9323) || SOURCE_MEDIA_AUTO_RESIZE_SHORT_SIDE);
  const _0x59da3b = Math.min(_0x37abcb, _0x3d8662);
  const _0x287fff = _0x4c165a / _0x59da3b;
  return {
    width: Math.max(1, Math.round(_0x37abcb * _0x287fff)),
    height: Math.max(1, Math.round(_0x3d8662 * _0x287fff))
  };
}
export function getAIGenerationNodeSize(_0x240c14, _0x3972b, _0x1740a6 = AI_GENERATION_NODE_SHORT_SIDE) {
  const _0x14d739 = Math.max(1, Number(_0x1740a6) || AI_GENERATION_NODE_SHORT_SIDE);
  const _0x1d39a2 = Number(_0x240c14) || 0;
  const _0x4bbd2f = Number(_0x3972b) || 0;
  if (_0x1d39a2 > 0 && _0x4bbd2f > 0) {
    return getAutoMediaSizeByShortSide(_0x1d39a2, _0x4bbd2f, _0x14d739);
  }
  return {
    width: _0x14d739,
    height: _0x14d739
  };
}
export function getAIGenerationDefaultSizeByType(_0x163dbc, _0x5114dc = AI_GENERATION_NODE_SHORT_SIDE) {
  const _0x511937 = String(_0x163dbc || "").trim();
  if (_0x511937 === "ai-text") {
    return getAutoMediaSizeByShortSide(AI_TEXT_DEFAULT_RATIO.width, AI_TEXT_DEFAULT_RATIO.height, _0x5114dc);
  }
  if (_0x511937 === "ai-image" || _0x511937 === "ai-video") {
    return getAIGenerationNodeSize(undefined, undefined, _0x5114dc);
  }
  return {
    width: Math.max(1, Number(_0x5114dc) || AI_GENERATION_NODE_SHORT_SIDE),
    height: Math.max(1, Number(_0x5114dc) || AI_GENERATION_NODE_SHORT_SIDE)
  };
}
export function buildSourceMediaNodePayload(node = {}) {
  const _0x3dc984 = String(node.type || "").trim();
  if (_0x3dc984 !== "source-image" && _0x3dc984 !== "source-video") {
    throw new Error("Unsupported source media type: " + (_0x3dc984 || "unknown"));
  }
  const _0x5a2af3 = {
    ...node,
    id: node.id,
    type: _0x3dc984,
    x: Number(node.x) || 0,
    y: Number(node.y) || 0,
    src: node.src || "",
    localPath: node.localPath || "",
    fileName: node.fileName || "",
    name: node.name || getDefaultNodeName(_0x3dc984)
  };
  delete _0x5a2af3.naturalWidth;
  delete _0x5a2af3.naturalHeight;
  const _0x4f6010 = Number(node.naturalWidth || 0);
  const _0x47f251 = Number(node.naturalHeight || 0);
  const _0x267cd4 = Number(node.width || 0);
  const _0x4c9f48 = Number(node.height || 0);
  const _0x5813dd = _0x4f6010 > 0 && _0x47f251 > 0;
  const _0x79992b = _0x267cd4 > 0 && _0x4c9f48 > 0;
  const _0x2c578d = _0x79992b && (node.needsAutoResize === false || node.fixedSize === true || node.useExplicitSizeAsSource === true);
  const _0x5cde40 = _0x5813dd ? getAutoMediaSizeByShortSide(_0x4f6010, _0x47f251) : _0x2c578d ? {
    width: _0x267cd4,
    height: _0x4c9f48
  } : getNodeDefaultSize(_0x3dc984);
  const _0x3bc9a0 = !!String(node.src || node.localPath || "").trim();
  const _0x33c7a6 = typeof node.needsAutoResize === "boolean" ? node.needsAutoResize : !_0x5813dd && !_0x2c578d;
  if (_0x33c7a6 && _0x5a2af3.fixedSize) {
    _0x5a2af3.fixedSize = false;
  }
  return {
    ..._0x5a2af3,
    width: _0x5cde40.width,
    height: _0x5cde40.height,
    needsAutoResize: _0x33c7a6
  };
}
export function buildSourceAudioNodePayload(node = {}) {
  const _0x51cfaf = String(node.type || "source-audio").trim();
  if (_0x51cfaf !== "source-audio") {
    throw new Error("Unsupported source audio type: " + (_0x51cfaf || "unknown"));
  }
  const nodeDefaultSize = getNodeDefaultSize("source-audio");
  const _0x4a7a21 = Number(node.width) > 0 ? Number(node.width) : nodeDefaultSize.width;
  const _0x250573 = Number(node.height) > 0 ? Number(node.height) : nodeDefaultSize.height;
  return {
    ...node,
    id: node.id,
    type: "source-audio",
    x: Number(node.x) || 0,
    y: Number(node.y) || 0,
    width: _0x4a7a21,
    height: _0x250573,
    src: node.src || "",
    localPath: node.localPath || "",
    fileName: node.fileName || "",
    name: node.name || getDefaultNodeName("source-audio"),
    needsAutoResize: false,
    fixedSize: typeof node.fixedSize === "boolean" ? node.fixedSize : true
  };
}
function generateNodeId(_0x46b58e, _0x3e3228 = 0) {
  return _0x46b58e + "-" + Date.now() + "-" + Math.random().toString(36).slice(2, 7) + "-" + _0x3e3228;
}
const WEB_PREVIEW_IMAGE_DROP_MIME = "application/x-ai-canvas-web-preview-image";
const IMAGE_URL_EXTENSION_RE = /\.(?:png|jpe?g|webp|gif|bmp|svg|avif)(?:[?#].*)?$/i;
const VIDEO_URL_EXTENSION_RE = /\.(?:mp4|webm|mov|m4v|ogv)(?:[?#].*)?$/i;
const STREAM_MEDIA_URL_EXTENSION_RE = /\.(?:m3u8|mpd)(?:[?#].*)?$/i;
const WEB_IMAGE_REMOTE_IMPORT_CONCURRENCY = 3;
const WEB_VIDEO_TRUSTED_SOURCE_TYPES = new Set(["video", "video-source", "source", "video-resource", "douyin-detail"]);
const _webImageRemoteImportQueue = [];
let _webImageRemoteImportActive = 0;
function normalizeHttpDropUrl(_0x4dfd85) {
  const _0x1d44b4 = String(_0x4dfd85 || "").trim();
  if (!_0x1d44b4) {
    return "";
  }
  try {
    const uRL = new URL(_0x1d44b4, globalThis.location?.href || "https://example.invalid/");
    if (uRL.protocol !== "http:" && uRL.protocol !== "https:") {
      return "";
    }
    uRL.username = "";
    uRL.password = "";
    return uRL.href;
  } catch {
    return "";
  }
}
function toPositiveMediaDimension(_0x31ebeb) {
  const _0x404997 = Number(_0x31ebeb);
  if (!Number.isFinite(_0x404997) || _0x404997 <= 0) {
    return 0;
  }
  return Math.max(1, Math.round(_0x404997));
}
function normalizeWebImagePayloadSize(node = {}) {
  const _0x186eab = toPositiveMediaDimension(node?.width ?? node?.naturalWidth ?? node?.imageWidth);
  const _0x4e00d2 = toPositiveMediaDimension(node?.height ?? node?.naturalHeight ?? node?.imageHeight);
  if (_0x186eab > 0 && _0x4e00d2 > 0) {
    return {
      width: _0x186eab,
      height: _0x4e00d2
    };
  } else {
    return {};
  }
}
function readDataTransferText(_0x359db9, _0x55cf1e) {
  try {
    return String(_0x359db9?.getData?.(_0x55cf1e) || "").trim();
  } catch {
    return "";
  }
}
function normalizeWebImagePayload(_0x5c17fd = {}) {
  const httpDropUrl = normalizeHttpDropUrl(_0x5c17fd?.url);
  if (!httpDropUrl) {
    return null;
  }
  const httpDropUrl2 = normalizeHttpDropUrl(_0x5c17fd?.pageUrl || _0x5c17fd?.sourceUrl || _0x5c17fd?.webPageUrl || "");
  return {
    kind: "image",
    url: httpDropUrl,
    title: String(_0x5c17fd?.title || _0x5c17fd?.alt || "").trim().slice(0, 160),
    pageUrl: httpDropUrl2,
    sourceUrl: httpDropUrl2,
    nodeId: String(_0x5c17fd?.nodeId || "").trim(),
    tabId: String(_0x5c17fd?.tabId || "").trim(),
    ...normalizeWebImagePayloadSize(_0x5c17fd)
  };
}
function normalizeWebVideoPayload(asset = {}) {
  const httpDropUrl = normalizeHttpDropUrl(asset?.url);
  if (!httpDropUrl) {
    return null;
  }
  const _0x23d84d = String(asset?.mimeType || "").trim();
  const _0x488c37 = String(asset?.sourceType || "").trim().toLowerCase();
  try {
    const pathname = new URL(httpDropUrl).pathname;
    if (STREAM_MEDIA_URL_EXTENSION_RE.test(pathname)) {
      return null;
    }
    const _0x34c97b = _0x23d84d.toLowerCase().startsWith("video/") || VIDEO_URL_EXTENSION_RE.test(pathname) || WEB_VIDEO_TRUSTED_SOURCE_TYPES.has(_0x488c37);
    if (!_0x34c97b) {
      return null;
    }
  } catch {
    return null;
  }
  const httpDropUrl2 = normalizeHttpDropUrl(asset?.pageUrl || asset?.sourceUrl || asset?.webPageUrl || "");
  return {
    kind: "video",
    url: httpDropUrl,
    title: String(asset?.title || "").trim().slice(0, 160),
    pageUrl: httpDropUrl2,
    sourceUrl: httpDropUrl2,
    nodeId: String(asset?.nodeId || "").trim(),
    tabId: String(asset?.tabId || "").trim(),
    width: Math.max(0, Math.round(Number(asset?.width || 0) || 0)),
    height: Math.max(0, Math.round(Number(asset?.height || 0) || 0)),
    duration: Math.max(0, Number(asset?.duration || 0) || 0),
    mimeType: _0x23d84d,
    sourceType: _0x488c37,
    rightsConfirmed: asset?.rightsConfirmed === true
  };
}
function parseWebPreviewImagePayload(_0x6dc575) {
  try {
    const _0x32b486 = JSON.parse(String(_0x6dc575 || ""));
    if (_0x32b486?.kind !== "image") {
      return null;
    }
    return normalizeWebImagePayload(_0x32b486);
  } catch {
    return null;
  }
}
function extractFirstUriListUrl(_0x109cb6) {
  return String(_0x109cb6 || "").split(/\r?\n/).map(_0x334647 => _0x334647.trim()).find(_0x480fc4 => _0x480fc4 && !_0x480fc4.startsWith("#")) || "";
}
function decodeHtmlAttribute(_0x4ab3bc) {
  return String(_0x4ab3bc || "").replace(/&amp;/g, "&").replace(/&quot;/g, "\"").replace(/&#39;/g, "'").replace(/&lt;/g, "<").replace(/&gt;/g, ">");
}
function extractImageUrlFromHtml(_0x398b07) {
  const _0xeb5b57 = String(_0x398b07 || "");
  const _0x3466a0 = _0xeb5b57.match(/<img\b[^>]*\bsrc\s*=\s*(["'])(?<src>.*?)\1/i);
  return normalizeHttpDropUrl(decodeHtmlAttribute(_0x3466a0?.groups?.src || ""));
}
function looksLikeImageUrl(_0x2e6af7) {
  const httpDropUrl = normalizeHttpDropUrl(_0x2e6af7);
  if (!httpDropUrl) {
    return "";
  }
  try {
    const uRL = new URL(httpDropUrl);
    if (IMAGE_URL_EXTENSION_RE.test(uRL.pathname)) {
      return httpDropUrl;
    }
    const _0x56cc2e = uRL.searchParams.get("format") || uRL.searchParams.get("type") || "";
    if (/^(?:png|jpe?g|webp|gif|bmp|svg|avif)$/i.test(_0x56cc2e)) {
      return httpDropUrl;
    } else {
      return "";
    }
  } catch {
    return "";
  }
}
export function extractWebImageDropUrl(_0x45d3db) {
  return extractWebImageDropPayload(_0x45d3db)?.url || "";
}
export function extractWebImageDropPayload(_0x573eea) {
  const webPreviewImagePayload = parseWebPreviewImagePayload(readDataTransferText(_0x573eea, WEB_PREVIEW_IMAGE_DROP_MIME));
  if (webPreviewImagePayload) {
    return webPreviewImagePayload;
  }
  const imageUrlFromHtml = extractImageUrlFromHtml(readDataTransferText(_0x573eea, "text/html"));
  if (imageUrlFromHtml) {
    return normalizeWebImagePayload({
      url: imageUrlFromHtml
    });
  }
  const _0x53045b = looksLikeImageUrl(extractFirstUriListUrl(readDataTransferText(_0x573eea, "text/uri-list")));
  if (_0x53045b) {
    return normalizeWebImagePayload({
      url: _0x53045b
    });
  }
  const _0x3059d8 = looksLikeImageUrl(readDataTransferText(_0x573eea, "text/plain"));
  if (_0x3059d8) {
    return normalizeWebImagePayload({
      url: _0x3059d8
    });
  } else {
    return null;
  }
}
function getRemoteImageFileName(_0x52cde5) {
  try {
    const uRL = new URL(_0x52cde5);
    const _0x24b5a4 = decodeURIComponent(uRL.pathname.split("/").filter(Boolean).pop() || "");
    return _0x24b5a4 || t("fileService.defaultNames.webImage");
  } catch {
    return t("fileService.defaultNames.webImage");
  }
}
function getRemoteVideoFileName(_0x1f2d79) {
  try {
    const uRL = new URL(_0x1f2d79);
    const _0x2b400d = decodeURIComponent(uRL.pathname.split("/").filter(Boolean).pop() || "");
    if (_0x2b400d && !STREAM_MEDIA_URL_EXTENSION_RE.test(_0x2b400d)) {
      return _0x2b400d;
    }
    return t("fileService.defaultNames.webVideo");
  } catch {
    return t("fileService.defaultNames.webVideo");
  }
}
export function buildWebImageDropNodePayload({
  url: _0x2f13c8,
  title = "",
  pageUrl = "",
  nodeId: _0x5b6527,
  worldX: _0x18ce26,
  worldY: _0x5a7152,
  width = 0,
  height = 0
} = {}) {
  const httpDropUrl = normalizeHttpDropUrl(_0x2f13c8);
  if (!httpDropUrl) {
    return null;
  }
  const remoteImageFileName = getRemoteImageFileName(httpDropUrl);
  const httpDropUrl2 = normalizeHttpDropUrl(pageUrl);
  const _0x481657 = String(title || "").trim().slice(0, 160);
  const _0xea0e62 = toPositiveMediaDimension(width);
  const _0x2be37d = toPositiveMediaDimension(height);
  const _0x507020 = _0xea0e62 > 0 && _0x2be37d > 0;
  return buildSourceMediaNodePayload({
    id: _0x5b6527 || generateNodeId("source-image"),
    type: "source-image",
    x: _0x18ce26,
    y: _0x5a7152,
    naturalWidth: _0xea0e62,
    naturalHeight: _0x2be37d,
    ...(_0x507020 ? {
      imageWidth: _0xea0e62,
      imageHeight: _0x2be37d
    } : {}),
    capturePreviewUrl: httpDropUrl,
    webSourceUrl: httpDropUrl,
    webPageUrl: httpDropUrl2,
    webSourceTitle: _0x481657,
    fileName: remoteImageFileName,
    name: _0x481657 || getBaseName(remoteImageFileName) || t("fileService.defaultNames.webImage"),
    needsAutoResize: true,
    isGenerating: true,
    jobStatus: "running",
    jobError: null,
    generationStartTime: Date.now(),
    generationDuration: null
  });
}
function buildRemoteImageImportPatch(_0x2a9a3f = {}, _0xfc4afd = {}) {
  const imageNodeStorageFields = buildImageNodeStorageFields(_0x2a9a3f);
  const _0x4ced59 = localPathToUrl(imageNodeStorageFields.displayLocalPath || imageNodeStorageFields.originalLocalPath || imageNodeStorageFields.localPath);
  const _0x20fc87 = localPathToUrl(imageNodeStorageFields.originalLocalPath || imageNodeStorageFields.localPath || imageNodeStorageFields.displayLocalPath);
  const _0x49da9f = localPathToUrl(imageNodeStorageFields.thumbLocalPath);
  return {
    assetId: _0x2a9a3f?.assetId || "",
    assetRevision: normalizeAssetRevision(_0x2a9a3f?.assetRevision),
    assetUpdatedAt: _0x2a9a3f?.assetUpdatedAt || _0x2a9a3f?.updatedAt || "",
    derivativeStatus: _0x2a9a3f?.derivativeStatus || _0x2a9a3f?.status || "",
    ...imageNodeStorageFields,
    src: _0x4ced59 || _0x20fc87 || "",
    imageUrl: _0x4ced59 || _0x20fc87 || "",
    sourceUrl: _0x20fc87 || _0x4ced59 || "",
    thumbUrl: _0x49da9f,
    isGenerating: false,
    jobStatus: null,
    jobError: null,
    generationDuration: Date.now() - Number(_0xfc4afd?.generationStartTime || Date.now()),
    capturePreviewUrl: ""
  };
}
export function buildWebVideoSourceNodePayload({
  url: _0x2f94bc,
  title = "",
  pageUrl = "",
  nodeId: _0xa6ca21,
  worldX: _0x13f448,
  worldY: _0x5d3b4d,
  width = 0,
  height = 0,
  duration = 0
} = {}) {
  const httpDropUrl = normalizeHttpDropUrl(_0x2f94bc);
  if (!httpDropUrl) {
    return null;
  }
  try {
    if (STREAM_MEDIA_URL_EXTENSION_RE.test(new URL(httpDropUrl).pathname)) {
      return null;
    }
  } catch {
    return null;
  }
  const remoteVideoFileName = getRemoteVideoFileName(httpDropUrl);
  const httpDropUrl2 = normalizeHttpDropUrl(pageUrl);
  const _0x306f3b = String(title || "").trim().slice(0, 160);
  return buildSourceMediaNodePayload({
    id: _0xa6ca21 || generateNodeId("source-video"),
    type: "source-video",
    x: _0x13f448,
    y: _0x5d3b4d,
    webSourceUrl: httpDropUrl,
    webPageUrl: httpDropUrl2,
    webSourceTitle: _0x306f3b,
    webMediaKind: "video",
    webRightsConfirmed: true,
    fileName: remoteVideoFileName,
    name: _0x306f3b || getBaseName(remoteVideoFileName) || t("fileService.defaultNames.webVideo"),
    naturalWidth: width,
    naturalHeight: height,
    videoWidth: Number(width || 0) || 0,
    videoHeight: Number(height || 0) || 0,
    videoDuration: Number(duration || 0) || 0,
    needsAutoResize: true,
    isGenerating: true,
    jobStatus: "running",
    jobError: null,
    generationStartTime: Date.now(),
    generationDuration: null
  });
}
function buildRemoteVideoImportPatch(asset = {}, _0x4c155f = {}) {
  const localPath = asset?.localPath || asset?.originalLocalPath || "";
  const displayLocalPath = asset?.displayLocalPath || "";
  const _0x21cb5b = displayLocalPath || localPath;
  const _0x504717 = localPathToUrl(_0x21cb5b);
  const _0x245d65 = localPathToUrl(localPath || displayLocalPath);
  const posterLocalPath = asset?.posterLocalPath || asset?.thumbLocalPath || "";
  const posterUrl = asset?.posterUrl || asset?.thumbUrl || localPathToUrl(posterLocalPath);
  const _0x48b4c4 = String(asset?.mediaTaskStatus || "").trim();
  const _0x448c71 = String(asset?.videoProxyStatus || "").trim();
  const _0x265fdd = _0x48b4c4 === "waiting" || _0x48b4c4 === "processing" || _0x448c71 === "processing";
  return {
    assetId: asset?.assetId || "",
    assetRevision: normalizeAssetRevision(asset?.assetRevision),
    assetUpdatedAt: asset?.assetUpdatedAt || asset?.updatedAt || "",
    localPath: localPath,
    originalLocalPath: asset?.originalLocalPath || localPath,
    displayLocalPath: displayLocalPath,
    posterLocalPath: asset?.posterLocalPath || "",
    thumbLocalPath: posterLocalPath,
    derivativeStatus: asset?.derivativeStatus || asset?.status || "",
    mediaTaskId: asset?.mediaTaskId || "",
    mediaTaskKind: asset?.mediaTaskKind || "",
    mediaTaskStatus: _0x48b4c4,
    mediaTaskProgress: Number(asset?.mediaTaskProgress || 0) || 0,
    mediaTaskError: asset?.mediaTaskError || "",
    videoProxyStatus: _0x448c71,
    videoProxyVersion: asset?.videoProxyVersion || "",
    videoCodec: asset?.videoCodec || "",
    videoDuration: Number(asset?.videoDuration || 0) || Number(_0x4c155f?.videoDuration || 0) || 0,
    videoFps: Number(asset?.videoFps || 0) || 0,
    videoWidth: Number(asset?.videoWidth || asset?.width || 0) || Number(_0x4c155f?.videoWidth || 0) || 0,
    videoHeight: Number(asset?.videoHeight || asset?.height || 0) || Number(_0x4c155f?.videoHeight || 0) || 0,
    src: _0x448c71 === "processing" ? "" : _0x504717 || _0x245d65 || "",
    videoUrl: _0x448c71 === "processing" ? "" : _0x504717 || _0x245d65 || "",
    sourceUrl: _0x245d65 || _0x504717 || "",
    thumbUrl: posterUrl,
    isGenerating: _0x265fdd,
    jobStatus: _0x265fdd ? "running" : null,
    jobError: null,
    generationDuration: Date.now() - Number(_0x4c155f?.generationStartTime || Date.now()),
    capturePreviewUrl: ""
  };
}
function getRemoteImportApi() {
  if (!desktopBridge.assetImport.canImportRemoteAsset()) {
    return null;
  }
  return _0x28c4cc => desktopBridge.assetImport.importRemoteAsset(_0x28c4cc);
}
function pumpWebImageRemoteImportQueue() {
  while (_webImageRemoteImportActive < WEB_IMAGE_REMOTE_IMPORT_CONCURRENCY && _webImageRemoteImportQueue.length > 0) {
    const _0x40c4f2 = _webImageRemoteImportQueue.shift();
    _webImageRemoteImportActive += 1;
    Promise.resolve().then(_0x40c4f2).catch(() => {}).finally(() => {
      _webImageRemoteImportActive = Math.max(0, _webImageRemoteImportActive - 1);
      pumpWebImageRemoteImportQueue();
    });
  }
}
function enqueueWebImageRemoteImport(_0x39d7b8) {
  if (typeof _0x39d7b8 !== "function") {
    return;
  }
  _webImageRemoteImportQueue.push(_0x39d7b8);
  pumpWebImageRemoteImportQueue();
}
function buildWebImageRemoteImportFallbackPatch(_0xe68127, _0x4f8f47 = {}) {
  return {
    isGenerating: false,
    jobStatus: null,
    jobError: null,
    webImportStatus: "failed",
    webImportError: String(_0xe68127 || t("fileService.errors.remoteImageImportFailed")),
    generationDuration: Date.now() - Number(_0x4f8f47?.generationStartTime || Date.now())
  };
}
export function scheduleWebImageRemoteImport(_0x41a494, _0x27357e = {}, _0xfce2bc = {}) {
  const webImagePayload = normalizeWebImagePayload(_0x27357e);
  if (!_0x41a494 || !webImagePayload) {
    return false;
  }
  const storeInstance = _0xfce2bc.storeInstance || AppStoreDefault;
  const projectId = _0xfce2bc.projectId || globalThis.window?.currentProjectId || "default_v2_project";
  const importRemoteAsset = _0xfce2bc.importRemoteAsset || getRemoteImportApi();
  const _0x3eed4d = _0x5d3451 => {
    const _0x4163f1 = storeInstance.getState?.()?.nodes?.[_0x41a494] || storeInstance.getStateRaw?.()?.nodes?.[_0x41a494];
    if (!_0x4163f1) {
      return;
    }
    const httpDropUrl = normalizeHttpDropUrl(_0x4163f1.capturePreviewUrl);
    const httpDropUrl2 = normalizeHttpDropUrl(_0x4163f1.webSourceUrl);
    if (httpDropUrl === webImagePayload.url || httpDropUrl2 === webImagePayload.url) {
      storeInstance.updateNodeData?.(_0x41a494, buildWebImageRemoteImportFallbackPatch(_0x5d3451, _0x4163f1));
      return;
    }
    storeInstance.updateNodeData?.(_0x41a494, {
      isGenerating: false,
      jobStatus: "error",
      jobError: String(_0x5d3451 || t("fileService.errors.remoteImageImportFailed")),
      generationDuration: Date.now() - Number(_0x4163f1.generationStartTime || Date.now())
    });
  };
  enqueueWebImageRemoteImport(async () => {
    const _0x302294 = storeInstance.getState?.()?.nodes?.[_0x41a494] || storeInstance.getStateRaw?.()?.nodes?.[_0x41a494];
    if (!_0x302294) {
      return;
    }
    if (typeof importRemoteAsset !== "function") {
      _0x3eed4d(t("fileService.errors.remoteImportUnsupported"));
      return;
    }
    try {
      const _0x5a97be = await importRemoteAsset({
        url: webImagePayload.url,
        pageUrl: webImagePayload.pageUrl,
        referrer: webImagePayload.pageUrl,
        title: webImagePayload.title,
        name: getRemoteImageFileName(webImagePayload.url),
        projectId: projectId,
        nodeId: webImagePayload.nodeId,
        tabId: webImagePayload.tabId
      });
      const _0x77d7d2 = storeInstance.getState?.()?.nodes?.[_0x41a494] || storeInstance.getStateRaw?.()?.nodes?.[_0x41a494];
      if (!_0x77d7d2) {
        return;
      }
      storeInstance.updateNodeData?.(_0x41a494, buildRemoteImageImportPatch(_0x5a97be, _0x77d7d2));
    } catch (error_351838) {
      const _0x3028f6 = _toOneLineMessage(error_351838);
      _0x3eed4d(_0x3028f6 || t("fileService.errors.remoteImageImportFailed"));
      logDiagnosticEvent({
        type: "import.web_image_failed",
        level: "warn",
        source: "renderer",
        message: _0x3028f6 || t("fileService.errors.remoteImageImportFailed"),
        error: error_351838,
        context: {
          url: webImagePayload.url,
          pageUrl: webImagePayload.pageUrl,
          projectId: projectId
        }
      });
    }
  });
  return true;
}
export function scheduleWebVideoRemoteImport(_0x1c7662, _0x275632 = {}, _0x3a327a = {}) {
  const webVideoPayload = normalizeWebVideoPayload(_0x275632);
  if (!_0x1c7662 || !webVideoPayload) {
    return false;
  }
  const storeInstance = _0x3a327a.storeInstance || AppStoreDefault;
  const projectId = _0x3a327a.projectId || globalThis.window?.currentProjectId || "default_v2_project";
  const importRemoteAsset = _0x3a327a.importRemoteAsset || getRemoteImportApi();
  const _0x306a78 = _0x5d5145 => {
    const _0x999ff4 = storeInstance.getState?.()?.nodes?.[_0x1c7662] || storeInstance.getStateRaw?.()?.nodes?.[_0x1c7662];
    if (!_0x999ff4) {
      return;
    }
    storeInstance.updateNodeData?.(_0x1c7662, {
      isGenerating: false,
      jobStatus: "error",
      jobError: String(_0x5d5145 || t("fileService.errors.remoteVideoImportFailed")),
      generationDuration: Date.now() - Number(_0x999ff4.generationStartTime || Date.now())
    });
  };
  enqueueWebImageRemoteImport(async () => {
    const _0x261770 = storeInstance.getState?.()?.nodes?.[_0x1c7662] || storeInstance.getStateRaw?.()?.nodes?.[_0x1c7662];
    if (!_0x261770) {
      return;
    }
    if (typeof importRemoteAsset !== "function") {
      _0x306a78(t("fileService.errors.remoteImportUnsupported"));
      return;
    }
    if (webVideoPayload.rightsConfirmed !== true) {
      _0x306a78(t("fileService.errors.webVideoRightsRequired"));
      return;
    }
    try {
      const _0x375f72 = await importRemoteAsset({
        kind: "video",
        url: webVideoPayload.url,
        pageUrl: webVideoPayload.pageUrl,
        referrer: webVideoPayload.pageUrl,
        title: webVideoPayload.title,
        name: getRemoteVideoFileName(webVideoPayload.url),
        type: webVideoPayload.mimeType,
        projectId: projectId,
        nodeId: webVideoPayload.nodeId,
        tabId: webVideoPayload.tabId
      });
      const _0x2ffe5a = storeInstance.getState?.()?.nodes?.[_0x1c7662] || storeInstance.getStateRaw?.()?.nodes?.[_0x1c7662];
      if (!_0x2ffe5a) {
        return;
      }
      storeInstance.updateNodeData?.(_0x1c7662, buildRemoteVideoImportPatch(_0x375f72, _0x2ffe5a));
    } catch (error_509868) {
      const _0x99fd4c = _toOneLineMessage(error_509868);
      _0x306a78(_0x99fd4c || t("fileService.errors.remoteVideoImportFailed"));
      logDiagnosticEvent({
        type: "import.web_video_failed",
        level: "warn",
        source: "renderer",
        message: _0x99fd4c || t("fileService.errors.remoteVideoImportFailed"),
        error: error_509868,
        context: {
          url: webVideoPayload.url,
          pageUrl: webVideoPayload.pageUrl,
          projectId: projectId
        }
      });
    }
  });
  return true;
}
export function createWebImageSourceNode({
  payload: _0x8bc86f,
  worldX: _0x44e57a,
  worldY: _0x768bc2,
  storeInstance = AppStoreDefault,
  projectId: _0x36949a,
  select = true,
  importRemote = true,
  importRemoteAsset: _0x2424ce
} = {}) {
  const webImagePayload = normalizeWebImagePayload(_0x8bc86f);
  if (!webImagePayload) {
    return null;
  }
  const webImageDropNodePayload = buildWebImageDropNodePayload({
    url: webImagePayload.url,
    title: webImagePayload.title,
    pageUrl: webImagePayload.pageUrl,
    width: webImagePayload.width,
    height: webImagePayload.height,
    worldX: _0x44e57a,
    worldY: _0x768bc2
  });
  if (!webImageDropNodePayload) {
    return null;
  }
  storeInstance.addNode?.(webImageDropNodePayload);
  if (select) {
    storeInstance.setSelectedNodes?.([webImageDropNodePayload.id]);
  }
  if (importRemote) {
    scheduleWebImageRemoteImport(webImageDropNodePayload.id, webImagePayload, {
      storeInstance: storeInstance,
      projectId: _0x36949a,
      importRemoteAsset: _0x2424ce
    });
  }
  return webImageDropNodePayload;
}
export function createWebVideoSourceNode({
  payload: _0x47bb22,
  worldX: _0x494be4,
  worldY: _0x1a9ae6,
  storeInstance = AppStoreDefault,
  projectId: _0x23e499,
  select = true,
  importRemote = true,
  importRemoteAsset: _0x4d040e
} = {}) {
  const webVideoPayload = normalizeWebVideoPayload(_0x47bb22);
  if (!webVideoPayload || webVideoPayload.rightsConfirmed !== true) {
    return null;
  }
  const webVideoSourceNodePayload = buildWebVideoSourceNodePayload({
    url: webVideoPayload.url,
    title: webVideoPayload.title,
    pageUrl: webVideoPayload.pageUrl,
    width: webVideoPayload.width,
    height: webVideoPayload.height,
    duration: webVideoPayload.duration,
    worldX: _0x494be4,
    worldY: _0x1a9ae6
  });
  if (!webVideoSourceNodePayload) {
    return null;
  }
  storeInstance.addNode?.(webVideoSourceNodePayload);
  if (select) {
    storeInstance.setSelectedNodes?.([webVideoSourceNodePayload.id]);
  }
  if (importRemote) {
    scheduleWebVideoRemoteImport(webVideoSourceNodePayload.id, webVideoPayload, {
      storeInstance: storeInstance,
      projectId: _0x23e499,
      importRemoteAsset: _0x4d040e
    });
  }
  return webVideoSourceNodePayload;
}
function createObjectUrlForFilePreview(_0x5740d1) {
  const _0x605c93 = String(_0x5740d1?.type || "").trim();
  if (!_0x605c93.startsWith("image/") && !_0x605c93.startsWith("video/")) {
    return "";
  }
  const URL = globalThis.window?.URL || globalThis.URL;
  if (typeof URL?.createObjectURL !== "function") {
    return "";
  }
  try {
    return URL.createObjectURL(_0x5740d1);
  } catch {
    return "";
  }
}
function revokeObjectUrl(_0xbe938f) {
  const _0xe21405 = String(_0xbe938f || "").trim();
  if (!_0xe21405.startsWith("blob:")) {
    return;
  }
  const URL = globalThis.window?.URL || globalThis.URL;
  if (typeof URL?.revokeObjectURL !== "function") {
    return;
  }
  try {
    URL.revokeObjectURL(_0xe21405);
  } catch {}
}
function scheduleRevokeObjectUrl(_0x214024) {
  const _0x44523f = String(_0x214024 || "").trim();
  if (!_0x44523f.startsWith("blob:")) {
    return;
  }
  const setTimeout = globalThis.window?.setTimeout || globalThis.setTimeout;
  if (typeof setTimeout === "function") {
    setTimeout(() => revokeObjectUrl(_0x44523f), 0);
    return;
  }
  revokeObjectUrl(_0x44523f);
}
function normalizeNaturalSize(_0x504698, _0x521517) {
  const _0x2379d1 = Math.round(Number(_0x504698) || 0);
  const _0x1b378b = Math.round(Number(_0x521517) || 0);
  if (_0x2379d1 <= 0 || _0x1b378b <= 0) {
    return null;
  }
  return {
    width: _0x2379d1,
    height: _0x1b378b
  };
}
function pickNaturalSize(node = {}) {
  return normalizeNaturalSize(node?.width ?? node?.naturalWidth, node?.height ?? node?.naturalHeight);
}
async function readImageFileNaturalSize(_0x237fa5) {
  if (!_0x237fa5) {
    return null;
  }
  const createImageBitmap = globalThis?.createImageBitmap;
  if (typeof createImageBitmap === "function") {
    try {
      const imageBitmap = await createImageBitmap(_0x237fa5);
      const naturalSize = normalizeNaturalSize(imageBitmap?.width, imageBitmap?.height);
      if (typeof imageBitmap?.close === "function") {
        imageBitmap.close();
      }
      if (naturalSize) {
        return naturalSize;
      }
    } catch {}
  }
  const Image = globalThis.Image || globalThis.window?.Image;
  const URL = globalThis.window?.URL || globalThis.URL;
  if (!Image || typeof URL?.createObjectURL !== "function") {
    return null;
  }
  let _0x3d1168 = "";
  try {
    _0x3d1168 = URL.createObjectURL(_0x237fa5);
  } catch {
    return null;
  }
  return new Promise(_0x1ca4e0 => {
    const image = new Image();
    let _0x5a1f29 = false;
    let _0x304af7 = null;
    const _0x27758d = _0x5b86ea => {
      if (_0x5a1f29) {
        return;
      }
      _0x5a1f29 = true;
      if (_0x304af7) {
        clearTimeout(_0x304af7);
      }
      revokeObjectUrl(_0x3d1168);
      _0x1ca4e0(_0x5b86ea);
    };
    _0x304af7 = setTimeout(() => _0x27758d(null), 2000);
    image.onload = () => _0x27758d(normalizeNaturalSize(image.naturalWidth || image.width, image.naturalHeight || image.height));
    image.onerror = () => _0x27758d(null);
    image.src = _0x3d1168;
  });
}
async function readVideoFileNaturalSize(_0x28bc7e) {
  const document = globalThis.document;
  const URL = globalThis.window?.URL || globalThis.URL;
  if (!_0x28bc7e || typeof document?.createElement !== "function") {
    return null;
  }
  if (typeof URL?.createObjectURL !== "function") {
    return null;
  }
  let _0x35d2dd = "";
  try {
    _0x35d2dd = URL.createObjectURL(_0x28bc7e);
  } catch {
    return null;
  }
  return new Promise(_0x39d1a2 => {
    const element = document.createElement("video");
    let _0x4dedf7 = false;
    let _0x3d8cef = null;
    const _0x4d623b = _0x34fa74 => {
      if (_0x4dedf7) {
        return;
      }
      _0x4dedf7 = true;
      if (_0x3d8cef) {
        clearTimeout(_0x3d8cef);
      }
      element.removeAttribute("src");
      try {
        element.load?.();
      } catch {}
      revokeObjectUrl(_0x35d2dd);
      _0x39d1a2(_0x34fa74);
    };
    _0x3d8cef = setTimeout(() => _0x4d623b(null), 2500);
    element.preload = "metadata";
    element.muted = true;
    element.onloadedmetadata = () => {
      const naturalSize = normalizeNaturalSize(element.videoWidth, element.videoHeight);
      const _0x3fd64a = Number(element.duration || 0);
      if (!naturalSize) {
        _0x4d623b(Number.isFinite(_0x3fd64a) && _0x3fd64a > 0 ? {
          duration: _0x3fd64a
        } : null);
        return;
      }
      _0x4d623b(Number.isFinite(_0x3fd64a) && _0x3fd64a > 0 ? {
        ...naturalSize,
        duration: _0x3fd64a
      } : naturalSize);
    };
    element.onerror = () => _0x4d623b(null);
    element.src = _0x35d2dd;
  });
}
export async function readFileNaturalSize(_0x2e671a, _0x4675c5 = "") {
  const _0x33f0f9 = String(_0x4675c5 || getNodeTypeByFile(_0x2e671a) || "").trim();
  if (_0x33f0f9 === "source-image") {
    return readImageFileNaturalSize(_0x2e671a);
  }
  if (_0x33f0f9 === "source-video") {
    return readVideoFileNaturalSize(_0x2e671a);
  }
  return null;
}
function getElectronImportLocalFile() {
  if (!desktopBridge.assetImport.canImportLocalFile()) {
    return null;
  }
  return _0x22f8b7 => desktopBridge.assetImport.importLocalFile(_0x22f8b7);
}
function getElectronLocalPreviewUrl() {
  if (!desktopBridge.mediaPreview.isAvailable()) {
    return null;
  }
  return _0x3e1e43 => desktopBridge.mediaPreview.getLocalPreviewUrl(_0x3e1e43);
}
function getElectronFilePath(_0xdf86f5) {
  if (!desktopBridge.assetImport.canResolveFilePath()) {
    return "";
  }
  const _0x2e8d8b = String(_0xdf86f5?.path || "").trim();
  if (_0x2e8d8b) {
    _profileDragImport("electron-file-path:direct", {
      name: _0xdf86f5?.name || "",
      path: _0x2e8d8b
    });
    return _0x2e8d8b;
  }
  try {
    const _0x423384 = String(desktopBridge.assetImport.getPathForFile(_0xdf86f5) || "").trim();
    _profileDragImport("electron-file-path:webutils", {
      name: _0xdf86f5?.name || "",
      path: _0x423384
    });
    return _0x423384;
  } catch (error_25500e) {
    _profileDragImport("electron-file-path:error", {
      name: _0xdf86f5?.name || "",
      error: _toOneLineMessage(error_25500e)
    });
    return "";
  }
}
function canUseElectronLocalImport(_0x16099c) {
  return !!getElectronImportLocalFile() && !!getElectronFilePath(_0x16099c);
}
function isPreviewablePendingFile(_0x1deb15, _0x5e344b = "") {
  const _0x3d5f7f = String(_0x1deb15?.type || "").trim();
  return _0x5e344b === "source-image" || _0x5e344b === "source-video" || _0x3d5f7f.startsWith("image/") || _0x3d5f7f.startsWith("video/");
}
function isAllowedCapturePreviewUrl(_0x1b8775) {
  const _0xb5b849 = String(_0x1b8775 || "").trim();
  return _0xb5b849.startsWith("blob:") || _0xb5b849.startsWith("data:image/") || _0xb5b849.startsWith("aic-local-preview:");
}
function waitForNextPaint() {
  const requestAnimationFrame = globalThis.window?.requestAnimationFrame || globalThis.requestAnimationFrame;
  if (typeof requestAnimationFrame === "function") {
    return new Promise(_0x4a4e38 => {
      let _0x14dc9b = false;
      let _0xd9d6e4 = null;
      const _0x28ecc6 = () => {
        if (_0x14dc9b) {
          return;
        }
        _0x14dc9b = true;
        if (_0xd9d6e4) {
          clearTimeout(_0xd9d6e4);
        }
        _0x4a4e38();
      };
      _0xd9d6e4 = setTimeout(_0x28ecc6, 50);
      requestAnimationFrame(_0x28ecc6);
    });
  }
  return new Promise(_0x4e198e => setTimeout(_0x4e198e, 0));
}
async function createCapturePreviewUrlForFile(_0x30bda6, _0x5074b6 = "") {
  if (!isPreviewablePendingFile(_0x30bda6, _0x5074b6)) {
    return "";
  }
  const electronLocalPreviewUrl = getElectronLocalPreviewUrl();
  const electronImportLocalFile = getElectronImportLocalFile();
  if (electronLocalPreviewUrl && electronImportLocalFile) {
    const electronFilePath = getElectronFilePath(_0x30bda6);
    if (electronFilePath) {
      try {
        const _0x15844a = await electronLocalPreviewUrl({
          path: electronFilePath,
          name: _0x30bda6?.name || "",
          type: _0x30bda6?.type || ""
        });
        const _0x4dbb39 = typeof _0x15844a === "string" ? _0x15844a : String(_0x15844a?.url || "").trim();
        if (isAllowedCapturePreviewUrl(_0x4dbb39)) {
          _profileDragImport("electron-preview-url:done", {
            name: _0x30bda6?.name || "",
            url: _0x4dbb39
          });
          return _0x4dbb39;
        }
      } catch (error_e6bacc) {
        _profileDragImport("electron-preview-url:error", {
          name: _0x30bda6?.name || "",
          error: _toOneLineMessage(error_e6bacc)
        });
      }
    }
  }
  return createObjectUrlForFilePreview(_0x30bda6);
}
async function importFileWithBestAvailableFlow(_0x145026, _0x47cf02, _0x565fb6 = "") {
  const electronImportLocalFile = getElectronImportLocalFile();
  if (electronImportLocalFile) {
    const electronFilePath = getElectronFilePath(_0x145026);
    if (electronFilePath) {
      try {
        const _0x27c5f5 = await electronImportLocalFile({
          path: electronFilePath,
          name: _0x145026?.name || "",
          type: _0x145026?.type || "",
          projectId: _0x47cf02
        });
        _profileDragImport("electron-import:done", {
          name: _0x145026?.name || "",
          localPath: _0x27c5f5?.localPath || "",
          displayLocalPath: _0x27c5f5?.displayLocalPath || "",
          thumbLocalPath: _0x27c5f5?.thumbLocalPath || ""
        });
        const _0x773ff0 = String(_0x27c5f5?.localPath || "").trim();
        const _0x4f008e = !!String(_0x27c5f5?.displayLocalPath || _0x27c5f5?.thumbLocalPath || _0x27c5f5?.originalLocalPath || "").trim();
        if (_0x27c5f5 && _0x565fb6 === "source-image" && _0x773ff0 && !_0x4f008e) {
          try {
            _profileDragImport("ensure-derivatives:start", {
              localPath: _0x773ff0
            });
            const localImageDerivatives = await ensureLocalImageDerivatives(_0x773ff0);
            _profileDragImport("ensure-derivatives:done", {
              localPath: localImageDerivatives?.localPath || "",
              displayLocalPath: localImageDerivatives?.displayLocalPath || "",
              thumbLocalPath: localImageDerivatives?.thumbLocalPath || ""
            });
            return localImageDerivatives;
          } catch (error_2d1e32) {
            console.warn("[fileService] Electron 本地导入图片派生生成失败，使用原始文件:", error_2d1e32);
            return _0x27c5f5;
          }
        }
        if (_0x27c5f5) {
          return _0x27c5f5;
        }
      } catch (error_5eaec9) {
        console.warn("[fileService] Electron 本地导入失败，回退上传流程:", error_5eaec9);
      }
    }
  }
  return uploadFile(_0x145026, _0x47cf02);
}
export function buildPendingFileNodePayload(_0x27827c, _0x1ca5ec, _0x296be6, _0x28f931, _0x3e55bc = {}) {
  const nodeTypeByFile = getNodeTypeByFile(_0x27827c);
  if (!nodeTypeByFile || nodeTypeByFile === "source-text") {
    return null;
  }
  const nodeId = _0x28f931 || generateNodeId(nodeTypeByFile);
  const baseName = getBaseName(_0x27827c?.name);
  const naturalSize = pickNaturalSize(_0x3e55bc.mediaNaturalSize || {
    width: _0x3e55bc.naturalWidth,
    height: _0x3e55bc.naturalHeight
  });
  const _0x2dd77c = {
    id: nodeId,
    type: nodeTypeByFile,
    x: _0x1ca5ec,
    y: _0x296be6,
    fileName: _0x27827c?.name || "",
    name: baseName || getDefaultNodeName(nodeTypeByFile),
    isGenerating: true,
    jobStatus: "running",
    jobError: null,
    generationStartTime: Date.now(),
    generationDuration: null
  };
  if (nodeTypeByFile === "source-image" || nodeTypeByFile === "source-video") {
    return buildSourceMediaNodePayload({
      ..._0x2dd77c,
      naturalWidth: naturalSize?.width,
      naturalHeight: naturalSize?.height,
      capturePreviewUrl: typeof _0x3e55bc.capturePreviewUrl === "string" ? _0x3e55bc.capturePreviewUrl : createObjectUrlForFilePreview(_0x27827c)
    });
  }
  if (nodeTypeByFile === "source-audio") {
    return buildSourceAudioNodePayload(_0x2dd77c);
  }
  return null;
}
function readTextFile(_0x54acd2) {
  return new Promise((_0x253ca0, _0x5956a5) => {
    const fileReader = new FileReader();
    fileReader.onload = _0x367332 => _0x253ca0(_0x367332.target.result);
    fileReader.onerror = _0x5956a5;
    fileReader.readAsText(_0x54acd2, "UTF-8");
  });
}
export async function resolveImageImportThumbnailData({
  suppliedThumbnail: _0xc1f98,
  canUseLocalImport = false,
  generateThumbnailData: _0x54f004
} = {}) {
  if (_0xc1f98 != null) {
    try {
      const _0x502c80 = String((await _0xc1f98) || "").trim();
      if (_0x502c80) {
        return _0x502c80;
      }
    } catch {}
  }
  if (canUseLocalImport || typeof _0x54f004 !== "function") {
    return null;
  }
  return _0x54f004();
}
export async function processFile(_0x42b340, _0xe35bfb, _0x30b47d, _0x4b688b, _0x12f7b2 = {}) {
  const nodeTypeByFile = getNodeTypeByFile(_0x42b340);
  if (!nodeTypeByFile) {
    console.warn("[fileService] 暂不支持此类型文件: " + _0x42b340.type);
    showWarning(t("fileService.errors.unsupportedFileType", {
      file: _0x42b340.name || _0x42b340.type || t("fileService.defaultNames.unknownFile")
    }));
    return null;
  }
  const {
    width: width,
    height: height
  } = getNodeDefaultSize(nodeTypeByFile);
  const nodeId = _0x12f7b2?.nodeId || generateNodeId(nodeTypeByFile);
  const baseName = getBaseName(_0x42b340.name);
  const mediaNaturalSize = _0x12f7b2?.mediaNaturalSize || {
    width: _0x12f7b2?.naturalWidth,
    height: _0x12f7b2?.naturalHeight,
    duration: _0x12f7b2?.duration
  };
  const naturalSize = pickNaturalSize(mediaNaturalSize);
  const _0x253d92 = Number(mediaNaturalSize?.duration || mediaNaturalSize?.videoDuration || 0);
  try {
    if (nodeTypeByFile === "source-text") {
      const textFile = await readTextFile(_0x42b340);
      return {
        id: nodeId,
        type: nodeTypeByFile,
        x: _0xe35bfb,
        y: _0x30b47d,
        width: width,
        height: height,
        text: textFile,
        content: textFile,
        fileName: _0x42b340.name,
        name: baseName || t("fileService.defaultNames.text"),
        isGenerating: false,
        jobStatus: null,
        jobError: null
      };
    } else {
      const thumbnailDataUrlPromise = _0x12f7b2?.thumbnailDataUrlPromise ?? _0x12f7b2?.thumbnailDataUrl;
      const canUseElectronLocalImport2 = canUseElectronLocalImport(_0x42b340);
      const _0x54e027 = () => {
        const objectURL = URL.createObjectURL(_0x42b340);
        return generateThumbnail(objectURL).finally(() => {
          URL.revokeObjectURL(objectURL);
        });
      };
      const _0x18eb68 = nodeTypeByFile !== "source-image" ? Promise.resolve(null) : resolveImageImportThumbnailData({
        suppliedThumbnail: thumbnailDataUrlPromise,
        canUseLocalImport: canUseElectronLocalImport2,
        generateThumbnailData: _0x54e027
      });
      const response_150394 = await importFileWithBestAvailableFlow(_0x42b340, _0x4b688b, nodeTypeByFile);
      const _0x155e3b = await _0x18eb68;
      const resultLocalPath = pickResultLocalPath(response_150394);
      const _0x81d385 = localPathToUrl(resultLocalPath);
      if (nodeTypeByFile === "source-image" && _0x155e3b) {
        try {
          await setThumbnail({
            localPath: resultLocalPath,
            src: _0x81d385,
            imageUrl: _0x81d385
          }, _0x155e3b);
        } catch (error_53af77) {
          console.warn("[fileService] 写入缩略图缓存失败:", error_53af77);
        }
      }
      const _0x5a39a5 = nodeTypeByFile === "source-image" ? buildImageNodeStorageFields(response_150394) : {};
      const _0x5de4f1 = {
        assetId: response_150394.assetId || "",
        assetRevision: normalizeAssetRevision(response_150394.assetRevision),
        assetUpdatedAt: response_150394.assetUpdatedAt || response_150394.updatedAt || "",
        originalLocalPath: response_150394.originalLocalPath || response_150394.localPath || "",
        displayLocalPath: response_150394.displayLocalPath || "",
        posterLocalPath: response_150394.posterLocalPath || "",
        waveformLocalPath: response_150394.waveformLocalPath || "",
        derivativeStatus: response_150394.derivativeStatus || response_150394.status || "",
        mediaTaskId: response_150394.mediaTaskId || "",
        mediaTaskKind: response_150394.mediaTaskKind || "",
        mediaTaskStatus: response_150394.mediaTaskStatus || "",
        mediaTaskProgress: Number(response_150394.mediaTaskProgress || 0) || 0,
        mediaTaskError: response_150394.mediaTaskError || "",
        videoProxyStatus: response_150394.videoProxyStatus || "",
        videoProxyVersion: response_150394.videoProxyVersion || "",
        videoCodec: response_150394.videoCodec || "",
        videoDuration: Number(response_150394.videoDuration || _0x253d92 || 0) || 0,
        videoFps: Number(response_150394.videoFps || 0) || 0
      };
      if (nodeTypeByFile === "source-video" && (response_150394.posterLocalPath || response_150394.posterUrl || response_150394.thumbUrl)) {
        _0x5de4f1.thumbUrl = response_150394.posterUrl || response_150394.thumbUrl || "";
        _0x5de4f1.thumbLocalPath = response_150394.posterLocalPath || response_150394.thumbLocalPath || "";
      }
      const _0x3b29bd = String(response_150394.mediaTaskStatus || "").trim();
      const _0x2569b9 = String(response_150394.videoProxyStatus || "").trim();
      const _0x2e0eee = _0x3b29bd === "waiting" || _0x3b29bd === "processing";
      const _0xebe2b6 = nodeTypeByFile === "source-video" && _0x2e0eee && isAllowedCapturePreviewUrl(_0x12f7b2?.capturePreviewUrl) ? String(_0x12f7b2.capturePreviewUrl || "").trim() : "";
      const width2 = Number(response_150394.videoWidth || response_150394.width || 0) || naturalSize?.width || 0;
      const height2 = Number(response_150394.videoHeight || response_150394.height || 0) || naturalSize?.height || 0;
      const width3 = Number(_0x5a39a5.originalWidth || response_150394.originalWidth || 0) || naturalSize?.width || 0;
      const height3 = Number(_0x5a39a5.originalHeight || response_150394.originalHeight || 0) || naturalSize?.height || 0;
      const _0x55b0d8 = nodeTypeByFile === "source-video" && _0x2569b9 === "processing" ? "" : localPathToUrl(response_150394.displayLocalPath) || _0x81d385;
      const _0x1e9156 = nodeTypeByFile === "source-image" ? {
        originalWidth: width3 || undefined,
        originalHeight: height3 || undefined,
        imageWidth: width3 || undefined,
        imageHeight: height3 || undefined
      } : {};
      const _0x1e026a = nodeTypeByFile === "source-video" ? {
        videoWidth: width2,
        videoHeight: height2
      } : {};
      const _0x371263 = {
        id: nodeId,
        type: nodeTypeByFile,
        x: _0xe35bfb,
        y: _0x30b47d,
        width: width,
        height: height,
        src: nodeTypeByFile === "source-video" ? _0x55b0d8 : _0x81d385,
        localPath: resultLocalPath,
        ..._0x5de4f1,
        ..._0x5a39a5,
        fileName: _0x42b340.name,
        ...(nodeTypeByFile === "source-video" ? {
          fileSize: Number(response_150394.size || _0x42b340?.size || 0) || 0,
          stagedUploadId: response_150394.stagedUploadId || "",
          canonicalImportPending: response_150394.canonicalImportPending === true,
          canonicalImportStatus: response_150394.canonicalImportStatus || "",
          canonicalImportError: response_150394.canonicalImportError || ""
        } : {}),
        name: baseName || getDefaultNodeName(nodeTypeByFile),
        ..._0x1e9156,
        naturalWidth: nodeTypeByFile === "source-video" ? width2 : width3,
        naturalHeight: nodeTypeByFile === "source-video" ? height2 : height3,
        ..._0x1e026a,
        isGenerating: _0x2e0eee,
        jobStatus: _0x2e0eee ? "running" : null,
        jobError: null,
        generationDuration: null,
        capturePreviewUrl: _0xebe2b6
      };
      if (nodeTypeByFile === "source-image" || nodeTypeByFile === "source-video") {
        return buildSourceMediaNodePayload(_0x371263);
      }
      return _0x371263;
    }
  } catch (error_375c38) {
    console.error("[fileService] 文件 " + _0x42b340.name + " 处理失败:", error_375c38);
    throw error_375c38;
  }
}
export async function handleFileDrop(event, _0x2b6fc6) {
  const files = event.dataTransfer.files;
  if (!files || files.length === 0) {
    return false;
  }
  _profileDragImport("drop:start", {
    count: files.length,
    projectId: _0x2b6fc6
  });
  if (files.length === 1 && isProjectImportFileName(files[0].name || "")) {
    return false;
  }
  event.preventDefault();
  event.stopPropagation();
  const {
    viewport: viewport
  } = AppStoreDefault.getState();
  const _0x12af01 = screenToWorld(event.clientX, event.clientY, viewport);
  let x = _0x12af01.x;
  let y = _0x12af01.y;
  let _0x3e43f7 = false;
  let _0x2b3c17 = false;
  for (let _0x4c456f = 0; _0x4c456f < files.length; _0x4c456f++) {
    const _0x2f73d4 = files[_0x4c456f];
    const nodeTypeByFile = getNodeTypeByFile(_0x2f73d4);
    _profileDragImport("file:start", {
      name: _0x2f73d4?.name || "",
      type: _0x2f73d4?.type || "",
      size: _0x2f73d4?.size || 0,
      nodeType: nodeTypeByFile,
      canUseElectronLocalImport: canUseElectronLocalImport(_0x2f73d4)
    });
    if (nodeTypeByFile === "source-video" && Number(_0x2f73d4?.size || 0) > CANVAS_VIDEO_IMPORT_MAX_BYTES) {
      _0x2b3c17 = true;
      showError(t("fileService.errors.videoTooLarge", {
        file: _0x2f73d4?.name || t("fileService.defaultNames.video"),
        maxMB: CANVAS_VIDEO_IMPORT_MAX_MB
      }));
      continue;
    }
    let _0x30dcad = "";
    let _0x3b827e = null;
    let _0x41ed68 = Promise.resolve(null);
    if (nodeTypeByFile && nodeTypeByFile !== "source-text") {
      const capturePreviewUrlForFile = createCapturePreviewUrlForFile(_0x2f73d4, nodeTypeByFile);
      _0x41ed68 = readFileNaturalSize(_0x2f73d4, nodeTypeByFile).catch(() => null);
      if (nodeTypeByFile === "source-video") {
        _0x30dcad = await capturePreviewUrlForFile;
      } else {
        [_0x30dcad, _0x3b827e] = await Promise.all([capturePreviewUrlForFile, _0x41ed68]);
      }
    }
    if (_0x3b827e) {
      _profileDragImport("file:natural-size", {
        name: _0x2f73d4?.name || "",
        width: _0x3b827e.width,
        height: _0x3b827e.height
      });
    }
    const _0x561b94 = nodeTypeByFile && nodeTypeByFile !== "source-text" ? buildPendingFileNodePayload(_0x2f73d4, x, y, generateNodeId(nodeTypeByFile, _0x4c456f), {
      capturePreviewUrl: _0x30dcad,
      mediaNaturalSize: _0x3b827e
    }) : null;
    const capturePreviewUrl = _0x561b94?.capturePreviewUrl || "";
    if (_0x561b94) {
      AppStoreDefault.addNode(_0x561b94);
      AppStoreDefault.setSelectedNodes([_0x561b94.id]);
      _profileDragImport("pending:add", {
        id: _0x561b94.id,
        name: _0x2f73d4?.name || "",
        hasCapturePreviewUrl: !!_0x561b94.capturePreviewUrl,
        jobStatus: _0x561b94.jobStatus || ""
      });
      _0x3e43f7 = true;
      x += 30;
      y += 30;
      if (_0x561b94.type === "source-video") {
        _0x41ed68.then(_0x4c86bd => {
          const naturalSize = pickNaturalSize(_0x4c86bd);
          const _0xcd7211 = Number(_0x4c86bd?.duration || _0x4c86bd?.videoDuration || 0);
          const isFinite = Number.isFinite(_0xcd7211) && _0xcd7211 > 0;
          if (!naturalSize && !isFinite) {
            return;
          }
          _0x3b827e = {
            ...(naturalSize || {}),
            ...(isFinite ? {
              duration: _0xcd7211
            } : {})
          };
          const _0x12fb0b = AppStoreDefault.getState().nodes?.[_0x561b94.id];
          if (!_0x12fb0b) {
            return;
          }
          const _0x8ac06d = {};
          if (isFinite && Number(_0x12fb0b.videoDuration || 0) !== _0xcd7211) {
            _0x8ac06d.videoDuration = _0xcd7211;
          }
          const _0x346c6b = !!String(_0x12fb0b.localPath || _0x12fb0b.originalLocalPath || _0x12fb0b.displayLocalPath || "").trim() && Number(_0x12fb0b.videoWidth || 0) > 0 && Number(_0x12fb0b.videoHeight || 0) > 0 && _0x12fb0b.needsAutoResize === false;
          if (naturalSize && !_0x346c6b) {
            const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(naturalSize.width, naturalSize.height);
            Object.assign(_0x8ac06d, {
              width: autoMediaSizeByShortSide.width,
              height: autoMediaSizeByShortSide.height,
              videoWidth: naturalSize.width,
              videoHeight: naturalSize.height,
              needsAutoResize: false
            });
          }
          if (Object.keys(_0x8ac06d).length > 0) {
            AppStoreDefault.updateNodeData(_0x561b94.id, _0x8ac06d);
          }
          _profileDragImport("pending:video-natural-size", {
            id: _0x561b94.id,
            width: naturalSize?.width || 0,
            height: naturalSize?.height || 0,
            duration: isFinite ? _0xcd7211 : 0
          });
        });
        await waitForNextPaint();
      }
    }
    try {
      _profileDragImport("process:start", {
        name: _0x2f73d4?.name || "",
        pendingId: _0x561b94?.id || ""
      });
      const _0x166f69 = await processFile(_0x2f73d4, _0x561b94 ? _0x561b94.x : x, _0x561b94 ? _0x561b94.y : y, _0x2b6fc6, _0x561b94 ? {
        nodeId: _0x561b94.id,
        mediaNaturalSize: _0x3b827e,
        capturePreviewUrl: _0x30dcad
      } : {
        mediaNaturalSize: _0x3b827e,
        capturePreviewUrl: _0x30dcad
      });
      _profileDragImport("process:done", {
        name: _0x2f73d4?.name || "",
        pendingId: _0x561b94?.id || "",
        localPath: _0x166f69?.localPath || "",
        displayLocalPath: _0x166f69?.displayLocalPath || "",
        thumbLocalPath: _0x166f69?.thumbLocalPath || "",
        jobStatus: _0x166f69?.jobStatus || ""
      });
      if (_0x166f69) {
        if (_0x561b94) {
          const _0x1a0ece = AppStoreDefault.getState().nodes?.[_0x561b94.id];
          if (_0x1a0ece) {
            const naturalSize = pickNaturalSize({
              width: _0x166f69.videoWidth,
              height: _0x166f69.videoHeight
            });
            const naturalSize2 = pickNaturalSize({
              width: _0x1a0ece.videoWidth,
              height: _0x1a0ece.videoHeight
            });
            const _0x45388a = _0x561b94.type === "source-video" && !naturalSize && naturalSize2 && _0x1a0ece.needsAutoResize === false ? {
              ..._0x166f69,
              width: _0x1a0ece.width,
              height: _0x1a0ece.height,
              videoWidth: naturalSize2.width,
              videoHeight: naturalSize2.height,
              needsAutoResize: false
            } : _0x166f69;
            const _0x53a38b = Number(_0x1a0ece.videoDuration || 0);
            const _0x452928 = Number(_0x45388a.videoDuration || 0);
            const _0xe63a47 = _0x561b94.type === "source-video" && String(capturePreviewUrl || "").startsWith("blob:") && _0x45388a.capturePreviewUrl !== capturePreviewUrl;
            const _0x158763 = _0x561b94.type === "source-video" ? {
              ..._0x45388a,
              ...(_0x452928 <= 0 && _0x53a38b > 0 ? {
                videoDuration: _0x53a38b
              } : {}),
              ...(_0xe63a47 ? {
                capturePreviewUrl: capturePreviewUrl
              } : {})
            } : _0x45388a;
            AppStoreDefault.updateNodeData(_0x561b94.id, _0x158763);
            _profileDragImport("pending:update-final", {
              id: _0x561b94.id,
              localPath: _0x166f69?.localPath || "",
              displayLocalPath: _0x166f69?.displayLocalPath || "",
              thumbLocalPath: _0x166f69?.thumbLocalPath || ""
            });
            if (!_0xe63a47 && _0x166f69.capturePreviewUrl !== capturePreviewUrl) {
              scheduleRevokeObjectUrl(capturePreviewUrl);
            }
          } else {
            revokeObjectUrl(capturePreviewUrl);
          }
        } else {
          AppStoreDefault.addNode(_0x166f69);
          AppStoreDefault.setSelectedNodes([_0x166f69.id]);
          _0x3e43f7 = true;
          x += 30;
          y += 30;
        }
      }
    } catch (error_b0381a) {
      const _0x32eef5 = _toOneLineMessage(error_b0381a);
      const _0x3c0de3 = _0x32eef5 || t("fileService.errors.importFailed");
      logDiagnosticEvent({
        type: "import.file_failed",
        level: "error",
        source: "renderer",
        message: _0x3c0de3,
        error: error_b0381a,
        context: {
          fileName: _0x2f73d4?.name || "",
          fileType: _0x2f73d4?.type || "",
          fileSize: Number(_0x2f73d4?.size || 0) || 0,
          projectId: _0x2b6fc6 || ""
        }
      });
      if (_0x561b94 && AppStoreDefault.getState().nodes?.[_0x561b94.id]) {
        AppStoreDefault.updateNodeData(_0x561b94.id, {
          isGenerating: false,
          jobStatus: "error",
          jobError: _0x3c0de3,
          generationDuration: Date.now() - Number(_0x561b94.generationStartTime || Date.now()),
          capturePreviewUrl: ""
        });
      }
      revokeObjectUrl(capturePreviewUrl);
      showError(t("fileService.errors.importFailedWithFile", {
        file: _0x2f73d4?.name || t("fileService.defaultNames.file"),
        reason: _0x32eef5 ? t("fileService.errors.importFailedReason", {
          reason: _0x32eef5
        }) : ""
      }).trim());
      console.error("[fileService] 处理文件失败:", error_b0381a);
    }
  }
  return _0x3e43f7 || _0x2b3c17;
}
export async function handleWebImageUrlDrop(event, _0x2c65f8 = {}) {
  const webImageDropPayload = extractWebImageDropPayload(event?.dataTransfer);
  if (!webImageDropPayload?.url) {
    return false;
  }
  event?.preventDefault?.();
  event?.stopPropagation?.();
  const storeInstance = _0x2c65f8.storeInstance || AppStoreDefault;
  const _0x511f1e = typeof storeInstance.getState === "function" ? storeInstance.getState() : {};
  const _0x4b1b1a = screenToWorld(event?.clientX || 0, event?.clientY || 0, _0x511f1e.viewport || {});
  const webImageSourceNode = createWebImageSourceNode({
    payload: webImageDropPayload,
    worldX: _0x4b1b1a.x,
    worldY: _0x4b1b1a.y,
    storeInstance: storeInstance,
    projectId: _0x2c65f8.projectId,
    importRemote: _0x2c65f8.importRemote !== false
  });
  if (!webImageSourceNode) {
    return false;
  }
  _profileDragImport("web-image:add", {
    id: webImageSourceNode.id,
    url: webImageDropPayload.url,
    pageUrl: webImageDropPayload.pageUrl || ""
  });
  return true;
}
export function downloadJson(_0x1bdfff, _0x4b7e54) {
  return saveTextDownload({
    filename: _0x4b7e54,
    content: JSON.stringify(_0x1bdfff, null, 2),
    mimeType: "application/json",
    filterName: "JSON"
  });
}
export function readJsonFile(_0x557cdc) {
  return new Promise((_0x2e2550, _0x1d4d17) => {
    const fileReader = new FileReader();
    fileReader.onload = _0x2d1815 => {
      try {
        const _0x581e6f = JSON.parse(_0x2d1815.target.result);
        _0x2e2550(_0x581e6f);
      } catch (error_4fa1bb) {
        _0x1d4d17(new Error(t("fileService.errors.jsonParseFailed")));
      }
    };
    fileReader.onerror = () => _0x1d4d17(new Error(t("fileService.errors.fileReadFailed")));
    fileReader.readAsText(_0x557cdc);
  });
}
