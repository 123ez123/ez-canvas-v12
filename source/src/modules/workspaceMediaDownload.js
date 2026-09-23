import { saveMediaDownload } from "../services/downloadSaveService.js";
import { localPathToUrl, normalizeLocalPath } from "../utils/localMediaPath.js";
const DEFAULT_MEDIA_EXTENSIONS = Object.freeze({
  image: "png",
  video: "mp4"
});
const MEDIA_MIME_EXTENSIONS = Object.freeze({
  "image/avif": "avif",
  "image/gif": "gif",
  "image/jpeg": "jpg",
  "image/png": "png",
  "image/svg+xml": "svg",
  "image/webp": "webp",
  "video/mp4": "mp4",
  "video/quicktime": "mov",
  "video/webm": "webm"
});
function normalizeText(_0x527457) {
  return String(_0x527457 ?? "").trim();
}
function escapeHtml(_0x472beb) {
  return String(_0x472beb ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#39;");
}
function resolveMediaExtension(_0x4c4077, _0x868d5c) {
  const text = normalizeText(_0x4c4077);
  const _0x5ed50e = text.match(/^data:([^;,]+)/i)?.[1]?.toLowerCase();
  if (_0x5ed50e && MEDIA_MIME_EXTENSIONS[_0x5ed50e]) {
    return MEDIA_MIME_EXTENSIONS[_0x5ed50e];
  }
  return text.split(/[?#]/, 1)[0].match(/\.([a-z0-9]{2,5})$/i)?.[1]?.toLowerCase() || DEFAULT_MEDIA_EXTENSIONS[_0x868d5c];
}
function sanitizeFilenameBase(_0x4ec8a1, _0x4cd448) {
  return normalizeText(_0x4ec8a1).replace(/[\\/:*?"<>|]+/g, "-").replace(/-+/g, "-").replace(/[.\s-]+$/g, "").slice(0, 96) || _0x4cd448;
}
export function buildWorkspaceMediaDownloadPayload({
  kind = "image",
  mediaRef: _0x18b2ff,
  filenameBase: _0x4cff71,
  title: _0x231aee
} = {}) {
  const _0x49dd51 = Object.hasOwn(DEFAULT_MEDIA_EXTENSIONS, kind) ? kind : "";
  const text = normalizeText(_0x18b2ff);
  if (!_0x49dd51 || !text) {
    return null;
  }
  const localPath = normalizeLocalPath(text);
  if (!localPath) {
    return null;
  }
  const _0x25057d = _0x49dd51 === "video" ? "生成视频" : "生成图片";
  const _0x1d23d0 = _0x49dd51 === "video" ? "下载视频" : "下载图片";
  return {
    kind: _0x49dd51,
    localPath: localPath,
    url: localPathToUrl(localPath),
    filename: sanitizeFilenameBase(_0x4cff71, _0x25057d) + "." + resolveMediaExtension(text, _0x49dd51),
    title: normalizeText(_0x231aee) || _0x1d23d0
  };
}
export async function saveWorkspaceMediaDownload({
  kind = "image",
  mediaRef: _0x1536ff,
  filenameBase: _0x27b480,
  title: _0x45dbd9,
  saveMedia = saveMediaDownload
} = {}) {
  const _0x34f8b0 = kind === "video" ? "video" : "image";
  const _0x37b5bc = _0x34f8b0 === "video" ? "视频" : "图片";
  const workspaceMediaDownloadPayload = buildWorkspaceMediaDownloadPayload({
    kind: _0x34f8b0,
    mediaRef: _0x1536ff,
    filenameBase: _0x27b480,
    title: _0x45dbd9
  });
  if (!workspaceMediaDownloadPayload) {
    if (normalizeText(_0x1536ff)) {
      throw new Error(_0x37b5bc + "尚未成功保存到本地，请重新生成后再下载。");
    }
    throw new Error("当前没有可下载的" + _0x37b5bc + "。");
  }
  if (typeof saveMedia !== "function") {
    throw new Error(_0x37b5bc + "保存服务尚未初始化。");
  }
  return await saveMedia(workspaceMediaDownloadPayload);
}
export function renderWorkspaceMediaDownloadButton({
  action: _0x24185a,
  enabled = false,
  className = "",
  label: _0x225de4
} = {}) {
  if (!enabled) {
    return "";
  }
  const text = normalizeText(className);
  const text2 = normalizeText(_0x225de4) || "下载媒体";
  return "<button type=\"button\" class=\"workspace-image-download-button" + (text ? " " + escapeHtml(text) : "") + "\" data-story-action=\"" + escapeHtml(_0x24185a) + "\" aria-label=\"" + escapeHtml(text2) + "\" title=\"" + escapeHtml(text2) + "\"><svg viewBox=\"0 0 24 24\" fill=\"none\" aria-hidden=\"true\"><path d=\"M12 3v11m0 0 4-4m-4 4-4-4M5 15v4h14v-4\" stroke=\"currentColor\" stroke-width=\"1.8\" stroke-linecap=\"round\" stroke-linejoin=\"round\"/></svg></button>";
}
export async function runWorkspaceMediaDownloadAction(element_4b176c, _0x2adfef) {
  if (!element_4b176c || typeof _0x2adfef !== "function") {
    return null;
  }
  if (element_4b176c.classList?.contains?.("is-pending")) {
    return null;
  }
  const _0x5b8303 = Boolean(element_4b176c.disabled);
  const _0x310441 = element_4b176c.getAttribute?.("aria-busy");
  element_4b176c.disabled = true;
  element_4b176c.classList?.add?.("is-pending");
  element_4b176c.setAttribute?.("aria-busy", "true");
  try {
    return await _0x2adfef();
  } finally {
    element_4b176c.disabled = _0x5b8303;
    element_4b176c.classList?.remove?.("is-pending");
    if (_0x310441 === null || _0x310441 === undefined) {
      element_4b176c.removeAttribute?.("aria-busy");
    } else {
      element_4b176c.setAttribute?.("aria-busy", _0x310441);
    }
  }
}
