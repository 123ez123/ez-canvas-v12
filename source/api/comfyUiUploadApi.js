import { get, post } from "./requester.js";
import { DEFAULT_COMFYUI_BASE_URL, normalizeComfyUiBaseUrl, shouldAllowCloudComfyUiBaseUrl } from "./adapters/ComfyUiAdapter.js";
const IMAGE_EXTENSIONS = new Set(["apng", "avif", "bmp", "gif", "jpeg", "jpg", "png", "webp"]);
const VIDEO_EXTENSIONS = new Set(["avi", "m4v", "mkv", "mov", "mp4", "mpeg", "mpg", "webm"]);
const AUDIO_EXTENSIONS = new Set(["aac", "flac", "m4a", "mp3", "ogg", "opus", "wav", "weba"]);
const MEDIA_EXTENSIONS_BY_KIND = Object.freeze({
  image: IMAGE_EXTENSIONS,
  video: VIDEO_EXTENSIONS,
  audio: AUDIO_EXTENSIONS
});
const MIME_EXTENSION_MAP = Object.freeze({
  "audio/aac": "aac",
  "audio/flac": "flac",
  "audio/m4a": "m4a",
  "audio/mp4": "m4a",
  "audio/mpeg": "mp3",
  "audio/ogg": "ogg",
  "audio/opus": "opus",
  "audio/wav": "wav",
  "audio/wave": "wav",
  "audio/webm": "weba",
  "audio/x-m4a": "m4a",
  "audio/x-wav": "wav",
  "image/apng": "apng",
  "image/avif": "avif",
  "image/bmp": "bmp",
  "image/gif": "gif",
  "image/jpeg": "jpg",
  "image/png": "png",
  "image/webp": "webp",
  "video/avi": "avi",
  "video/mp4": "mp4",
  "video/mpeg": "mpg",
  "video/quicktime": "mov",
  "video/webm": "webm",
  "video/x-m4v": "m4v",
  "video/x-matroska": "mkv",
  "video/x-msvideo": "avi"
});
const FALLBACK_EXTENSION_BY_KIND = Object.freeze({
  image: "png",
  video: "mp4",
  audio: "wav"
});
function normalizeText(_0x3304e9, _0x59b4a7 = "") {
  const _0x414c18 = String(_0x3304e9 ?? "").trim();
  return _0x414c18 || _0x59b4a7;
}
function isCanvasLocalMediaReference(_0x47860b) {
  return /^\/?(data\/uploads|data\/assets|output|uploads|temp|tmp|local)\//i.test(normalizeText(_0x47860b));
}
function normalizeMediaKind(_0x3a7aa6) {
  const _0x367d4a = String(_0x3a7aa6 || "image").trim().toLowerCase();
  if (MEDIA_EXTENSIONS_BY_KIND[_0x367d4a]) {
    return _0x367d4a;
  } else {
    return "image";
  }
}
function getAllowedExtensions(_0x1e375b) {
  return MEDIA_EXTENSIONS_BY_KIND[normalizeMediaKind(_0x1e375b)] || IMAGE_EXTENSIONS;
}
function isComfyUiFileReference(_0x6a0a12, _0x39a6fc = "image") {
  const text = normalizeText(_0x6a0a12);
  if (!text) {
    return false;
  }
  if (/^[a-z][a-z0-9+.-]*:/i.test(text)) {
    return false;
  }
  if (text.startsWith("/") || /[\\?#]/.test(text)) {
    return false;
  }
  if (text.split("/").some(_0x51474f => _0x51474f === "." || _0x51474f === "..")) {
    return false;
  }
  if (isCanvasLocalMediaReference(text)) {
    return false;
  }
  const _0x585b7a = text.split(".").pop()?.toLowerCase() || "";
  return getAllowedExtensions(_0x39a6fc).has(_0x585b7a);
}
function normalizeFetchUrl(_0x56eff5) {
  const text = normalizeText(_0x56eff5);
  if (!text) {
    return "";
  }
  if (/^https?:\/\//i.test(text) || text.startsWith("/") || text.startsWith("data:") || text.startsWith("blob:")) {
    return text;
  }
  if (/^(data|output|uploads|temp|tmp)\//i.test(text)) {
    return "/" + text;
  }
  return text;
}
function getExtensionForBlob(_0x3f7a4e, _0x1d3c95 = "image") {
  const _0x536bbc = normalizeText(_0x3f7a4e?.type).toLowerCase();
  const mediaKind = normalizeMediaKind(_0x1d3c95);
  return MIME_EXTENSION_MAP[_0x536bbc] || FALLBACK_EXTENSION_BY_KIND[mediaKind];
}
function sanitizeFileName(_0x350cdd) {
  return normalizeText(_0x350cdd).replace(/[\\/:*?"<>|]+/g, "_").replace(/\s+/g, "_").replace(/^_+|_+$/g, "");
}
function inferFileName(_0x3f734e, _0x5a5392, _0x34be98 = "image") {
  const extensionForBlob = getExtensionForBlob(_0x5a5392, _0x34be98);
  const allowedExtensions = getAllowedExtensions(_0x34be98);
  let _0xac884 = "";
  try {
    const uRL = new URL(String(_0x3f734e || ""), "http://aic.local");
    _0xac884 = decodeURIComponent(uRL.pathname.split("/").filter(Boolean).pop() || "");
  } catch {
    _0xac884 = String(_0x3f734e || "").split(/[?#]/, 1)[0].split(/[\\/]/).filter(Boolean).pop() || "";
  }
  let _0x162fc3 = sanitizeFileName(_0xac884) || "aic-comfyui-input." + extensionForBlob;
  const _0x3e3911 = _0x162fc3.includes(".") ? _0x162fc3.split(".").pop().toLowerCase() : "";
  if (!allowedExtensions.has(_0x3e3911)) {
    _0x162fc3 = _0x162fc3 + "." + extensionForBlob;
  }
  return _0x162fc3;
}
function buildComfyUiUploadUrl(_0x5ab2bd) {
  const comfyUiBaseUrl = normalizeComfyUiBaseUrl(_0x5ab2bd || DEFAULT_COMFYUI_BASE_URL);
  const uRLSearchParams = new URLSearchParams({
    baseUrl: comfyUiBaseUrl
  });
  if (shouldAllowCloudComfyUiBaseUrl(comfyUiBaseUrl)) {
    uRLSearchParams.set("allowCloudBaseUrl", "1");
  }
  return "/api/v2/comfyui/upload?" + uRLSearchParams.toString();
}
function getUploadedFileRecord(_0xcba6ed) {
  if (!_0xcba6ed || typeof _0xcba6ed !== "object" || Array.isArray(_0xcba6ed)) {
    return {};
  }
  if (_0xcba6ed.data && typeof _0xcba6ed.data === "object" && !Array.isArray(_0xcba6ed.data)) {
    return _0xcba6ed.data;
  }
  return _0xcba6ed;
}
function resolveUploadedComfyUiFileName(_0x4dfd40) {
  const uploadedFileRecord = getUploadedFileRecord(_0x4dfd40);
  const text = normalizeText(uploadedFileRecord.name || uploadedFileRecord.filename || uploadedFileRecord.fileName || uploadedFileRecord.file?.name || uploadedFileRecord.file);
  if (!text) {
    throw new Error("ComfyUI 媒体上传未返回文件名");
  }
  const _0x568e8f = normalizeText(uploadedFileRecord.subfolder || uploadedFileRecord.folder).replace(/^\/+|\/+$/g, "");
  if (_0x568e8f) {
    return _0x568e8f + "/" + text;
  } else {
    return text;
  }
}
export async function uploadMediaInputToComfyUi(_0x4af321, {
  baseUrl: _0x56774b,
  kind = "image"
} = {}) {
  const mediaKind = normalizeMediaKind(kind);
  const text = normalizeText(_0x4af321);
  if (!text) {
    return "";
  }
  if (isComfyUiFileReference(text, mediaKind)) {
    return text;
  }
  const fetchUrl = normalizeFetchUrl(text);
  const _0x423a71 = await get(fetchUrl, {
    provider: "remote",
    buildUrl: false,
    responseType: "blob",
    timeout: 60000
  });
  const formData = new FormData();
  formData.append("image", _0x423a71, inferFileName(text, _0x423a71, mediaKind));
  formData.append("type", "input");
  formData.append("overwrite", "true");
  const _0x3aa0d7 = await post(buildComfyUiUploadUrl(_0x56774b), formData, {
    provider: "comfyui",
    timeout: 60000
  });
  return resolveUploadedComfyUiFileName(_0x3aa0d7);
}
export async function uploadImageInputToComfyUi(_0x14465d, _0x4ee2f3 = {}) {
  return uploadMediaInputToComfyUi(_0x14465d, {
    ..._0x4ee2f3,
    kind: "image"
  });
}
export async function uploadInputToComfyUi(_0x91eef0, _0x232cf5 = {}) {
  return uploadMediaInputToComfyUi(_0x91eef0, _0x232cf5);
}
