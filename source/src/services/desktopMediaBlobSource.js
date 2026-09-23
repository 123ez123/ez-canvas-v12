import { desktopBridge } from "./desktopBridge.js";
const DESKTOP_PREVIEW_URL_CACHE_TTL_MS = 1800000;
const desktopPreviewUrlCache = new Map();
const desktopPreviewUrlPendingCache = new Map();
const LOCAL_MEDIA_PATH_PREFIX_RE = /^(?:\/)?(?:output\/|data\/assets\/|data\/uploads\/)/i;
const LOCAL_PREVIEW_SCHEME_RE = /^aic-local-preview:/i;
const DIRECT_LOCAL_MEDIA_FLAG_RE = /^(1|true|yes|on)$/i;
const MEDIA_MIME_BY_EXT = {
  mp4: "video/mp4",
  m4v: "video/mp4",
  webm: "video/webm",
  mov: "video/quicktime",
  mp3: "audio/mpeg",
  wav: "audio/wav",
  m4a: "audio/mp4",
  aac: "audio/aac",
  ogg: "audio/ogg",
  flac: "audio/flac"
};
function normalizeUrl(_0x1f28d3) {
  const _0x3ac885 = String(_0x1f28d3 || "").trim();
  if (!_0x3ac885) {
    return "";
  }
  try {
    return new URL(_0x3ac885, globalThis.location?.href || "http://127.0.0.1/").href;
  } catch {
    return _0x3ac885;
  }
}
function nowMs() {
  if (typeof performance !== "undefined" && typeof performance.now === "function") {
    return performance.now();
  } else {
    return Date.now();
  }
}
function markMediaSourceAttach(_0x51e482 = {}) {
  globalThis.window?.__runtimeCompareMark?.("media-source-attach:complete", _0x51e482);
}
function isDesktopRenderer() {
  return desktopBridge.mediaPreview.isAvailable();
}
function shouldUseDirectLocalMediaSource() {
  const window = globalThis.window || {};
  const __AIC_ALLOW_DIRECT_LOCAL_MEDIA_DIAGNOSTIC__ = window.__AIC_ALLOW_DIRECT_LOCAL_MEDIA_DIAGNOSTIC__ ?? globalThis.__AIC_ALLOW_DIRECT_LOCAL_MEDIA_DIAGNOSTIC__;
  if (!DIRECT_LOCAL_MEDIA_FLAG_RE.test(String(__AIC_ALLOW_DIRECT_LOCAL_MEDIA_DIAGNOSTIC__ || "").trim())) {
    return false;
  }
  const __AIC_DIRECT_LOCAL_MEDIA__ = window.__AIC_DIRECT_LOCAL_MEDIA__ ?? window.__AIC_DESKTOP_MEDIA_DIRECT_HTTP__ ?? globalThis.__AIC_DIRECT_LOCAL_MEDIA__;
  return DIRECT_LOCAL_MEDIA_FLAG_RE.test(String(__AIC_DIRECT_LOCAL_MEDIA__ || "").trim());
}
function isDesktopBlobCandidate(_0xdc493a) {
  _0xdc493a;
  return false;
}
function isLoopbackHost(_0x212161) {
  const _0x447a76 = String(_0x212161 || "").toLowerCase();
  return _0x447a76 === "localhost" || _0x447a76 === "127.0.0.1" || _0x447a76 === "::1" || _0x447a76 === "[::1]";
}
function normalizeDesktopLocalMediaPath(_0x1b5a15) {
  const _0x2f401e = String(_0x1b5a15 || "").trim();
  if (!_0x2f401e || /^(?:blob:|data:|file:)/i.test(_0x2f401e) || LOCAL_PREVIEW_SCHEME_RE.test(_0x2f401e)) {
    return "";
  }
  let _0x522f94 = _0x2f401e;
  try {
    const uRL = new URL(_0x2f401e, globalThis.location?.href || "http://127.0.0.1:8777/");
    const _0x5935e2 = String(globalThis.location?.origin || "");
    const isLoopbackHost2 = /^https?:$/i.test(uRL.protocol) && (_0x5935e2 && uRL.origin === _0x5935e2 || isLoopbackHost(uRL.hostname));
    if (!isLoopbackHost2) {
      return "";
    }
    _0x522f94 = uRL.pathname;
  } catch {
    _0x522f94 = _0x2f401e.split(/[?#]/, 1)[0];
  }
  _0x522f94 = String(_0x522f94 || "").replace(/\\/g, "/").split(/[?#]/, 1)[0];
  try {
    _0x522f94 = decodeURIComponent(_0x522f94);
  } catch {}
  _0x522f94 = _0x522f94.replace(/^\/+/, "");
  if (!LOCAL_MEDIA_PATH_PREFIX_RE.test(_0x522f94)) {
    return "";
  }
  return "/" + _0x522f94;
}
function inferMediaMimeType(_0x20201a) {
  const _0x308d13 = String(_0x20201a || "").split(/[?#]/, 1)[0].match(/\.([a-z0-9]+)$/i);
  if (!_0x308d13) {
    return "";
  }
  return MEDIA_MIME_BY_EXT[String(_0x308d13[1] || "").toLowerCase()] || "";
}
function resolveChromeShellAudioPlaybackUrl(_0xdf72d2, _0x483fdd) {
  if (!desktopBridge.isChromeShell || String(_0xdf72d2?.tagName || "").toLowerCase() !== "audio") {
    return _0x483fdd;
  }
  const url = normalizeUrl(_0x483fdd);
  const desktopLocalMediaPath = normalizeDesktopLocalMediaPath(url);
  if (!desktopLocalMediaPath) {
    return url;
  }
  try {
    const _0x521600 = String(globalThis.location?.origin || "");
    const uRL = new URL(url);
    if (_0x521600 && uRL.origin !== _0x521600) {
      return url;
    }
    if (uRL.hostname === "127.0.0.1") {
      uRL.hostname = "localhost";
    } else if (uRL.hostname === "localhost") {
      uRL.hostname = "127.0.0.1";
    } else {
      return url;
    }
    return uRL.href;
  } catch {
    return url;
  }
}
function readPreviewCache(_0x62b50a) {
  const _0x5b7784 = desktopPreviewUrlCache.get(_0x62b50a);
  if (!_0x5b7784) {
    return "";
  }
  if (Number(_0x5b7784.expiresAt || 0) <= Date.now()) {
    desktopPreviewUrlCache.delete(_0x62b50a);
    return "";
  }
  return String(_0x5b7784.url || "");
}
function writePreviewCache(_0x326eff, _0x352268) {
  if (!_0x326eff || !_0x352268) {
    return;
  }
  desktopPreviewUrlCache.set(_0x326eff, {
    url: _0x352268,
    expiresAt: Date.now() + DESKTOP_PREVIEW_URL_CACHE_TTL_MS
  });
}
function getMediaElementSource(_0x5b111b) {
  const getAttribute = _0x5b111b?.getAttribute;
  if (typeof getAttribute === "function") {
    return String(getAttribute.call(_0x5b111b, "src") || _0x5b111b?.src || "").trim();
  }
  return String(_0x5b111b?.src || _0x5b111b?.currentSrc || "").trim();
}
export function getMediaElementCurrentSource(_0x3a3908) {
  return getMediaElementSource(_0x3a3908);
}
export function getMediaElementPlaybackSourceKey(_0x8c3b7f) {
  const mediaElementSource = getMediaElementSource(_0x8c3b7f);
  if (!mediaElementSource) {
    return "";
  }
  const _0x17f43a = String(_0x8c3b7f?.dataset?.desktopMediaSourceUrl || "").trim();
  if (_0x17f43a) {
    return _0x17f43a;
  }
  return mediaElementSource;
}
export function normalizeMediaPlaybackSourceUrl(_0x5ab2a9) {
  return normalizeUrl(_0x5ab2a9);
}
export function isMediaElementPlaybackSource(_0x4b71b9, _0x2b45a1) {
  const mediaElementPlaybackSourceKey = getMediaElementPlaybackSourceKey(_0x4b71b9);
  const url = normalizeUrl(_0x2b45a1);
  return !!mediaElementPlaybackSourceKey && !!url && normalizeUrl(mediaElementPlaybackSourceKey) === url;
}
export function clearDesktopMediaPlaybackSourceMetadata(_0x572c64) {
  if (!_0x572c64?.dataset) {
    return;
  }
  delete _0x572c64.dataset.desktopMediaSourceUrl;
}
function assignMediaElementSource(element_1306a0, _0x24dfda, _0x3167bd = "auto", _0x279de2 = {}) {
  if (!element_1306a0 || !_0x24dfda) {
    return "";
  }
  if (typeof _0x279de2.shouldAssign === "function" && _0x279de2.shouldAssign() !== true) {
    return "";
  }
  const _0x578f5b = nowMs();
  const url = normalizeUrl(_0x279de2.originalSourceUrl || _0x24dfda);
  const url2 = normalizeUrl(_0x24dfda);
  let _0x362627 = false;
  if (LOCAL_PREVIEW_SCHEME_RE.test(url2) && "crossOrigin" in element_1306a0 && element_1306a0.crossOrigin !== "anonymous") {
    element_1306a0.crossOrigin = "anonymous";
    _0x362627 = true;
  }
  const mediaElementSource = getMediaElementSource(element_1306a0);
  const _0x5ba8a1 = String(element_1306a0?.dataset?.desktopMediaSourceUrl || "").trim();
  if (!_0x362627 && mediaElementSource && (normalizeUrl(mediaElementSource) === url2 || _0x5ba8a1 && normalizeUrl(_0x5ba8a1) === url)) {
    return mediaElementSource;
  }
  element_1306a0.preload = _0x3167bd || element_1306a0.preload || "auto";
  if (element_1306a0.dataset) {
    if (url && url2 !== url) {
      element_1306a0.dataset.desktopMediaSourceUrl = url;
    } else {
      delete element_1306a0.dataset.desktopMediaSourceUrl;
    }
  }
  if (typeof element_1306a0.setAttribute === "function") {
    element_1306a0.setAttribute("src", _0x24dfda);
  } else {
    element_1306a0.src = _0x24dfda;
  }
  try {
    _0x279de2.onSourceAssigned?.({
      originalSourceUrl: url,
      playbackUrl: url2
    });
  } catch {}
  if (_0x279de2.load !== false) {
    try {
      element_1306a0.load?.();
    } catch {}
  }
  markMediaSourceAttach({
    originalSourceUrl: url,
    playbackUrl: url2,
    tag: String(element_1306a0?.tagName || "").toLowerCase(),
    loadRequested: _0x279de2.load !== false,
    durationMs: Math.max(0, nowMs() - _0x578f5b)
  });
  return _0x24dfda;
}
export async function resolveDesktopMediaPlaybackUrl(_0x3a6f69) {
  const url = normalizeUrl(_0x3a6f69);
  if (desktopBridge.isChromeShell) {
    return url;
  }
  if (!isDesktopRenderer()) {
    return url;
  }
  const desktopLocalMediaPath = normalizeDesktopLocalMediaPath(url || _0x3a6f69);
  if (!desktopLocalMediaPath) {
    return url;
  }
  if (shouldUseDirectLocalMediaSource()) {
    return url;
  }
  const previewCache = readPreviewCache(desktopLocalMediaPath);
  if (previewCache) {
    return previewCache;
  }
  const _0x5102fb = desktopPreviewUrlPendingCache.get(desktopLocalMediaPath);
  if (_0x5102fb) {
    return await _0x5102fb;
  }
  const _0x11ad52 = (async () => {
    try {
      const localPreviewUrl = await desktopBridge.mediaPreview.getLocalPreviewUrl({
        localPath: desktopLocalMediaPath,
        type: inferMediaMimeType(desktopLocalMediaPath)
      });
      const _0x1e1c81 = String(localPreviewUrl?.url || localPreviewUrl || "").trim();
      if (_0x1e1c81) {
        writePreviewCache(desktopLocalMediaPath, _0x1e1c81);
        return _0x1e1c81;
      }
    } catch {}
    return url;
  })().finally(() => {
    desktopPreviewUrlPendingCache.delete(desktopLocalMediaPath);
  });
  desktopPreviewUrlPendingCache.set(desktopLocalMediaPath, _0x11ad52);
  return await _0x11ad52;
}
export async function attachDesktopMediaPlaybackSource(_0x464e89, _0x4c7642, _0x42be3b = {}) {
  if (!_0x464e89) {
    return "";
  }
  const url = normalizeUrl(_0x4c7642);
  const _0x679e88 = isDesktopRenderer() ? await resolveDesktopMediaPlaybackUrl(_0x4c7642) : _0x4c7642;
  const chromeShellAudioPlaybackUrl = resolveChromeShellAudioPlaybackUrl(_0x464e89, _0x679e88);
  return assignMediaElementSource(_0x464e89, chromeShellAudioPlaybackUrl, _0x42be3b.preload || _0x464e89.preload, {
    originalSourceUrl: url,
    load: _0x42be3b.load,
    onSourceAssigned: _0x42be3b.onSourceAssigned,
    shouldAssign: _0x42be3b.shouldAssign
  });
}
export async function attachMediaElementPlaybackSource(_0x2c29ec, _0x4d7412, _0x5141d4 = {}) {
  if (!_0x2c29ec) {
    return "";
  }
  const url = normalizeUrl(_0x4d7412);
  if (!url) {
    return "";
  }
  const _0x284851 = String(_0x5141d4.playbackUrl || "").trim();
  const _0x4e71f3 = _0x284851 || (isDesktopRenderer() ? await resolveDesktopMediaPlaybackUrl(_0x4d7412) : _0x4d7412);
  const _0x3a3d7e = _0x284851 ? _0x4e71f3 : resolveChromeShellAudioPlaybackUrl(_0x2c29ec, _0x4e71f3);
  return assignMediaElementSource(_0x2c29ec, _0x3a3d7e, _0x5141d4.preload || _0x2c29ec.preload, {
    originalSourceUrl: url,
    load: _0x5141d4.load,
    onSourceAssigned: _0x5141d4.onSourceAssigned,
    shouldAssign: _0x5141d4.shouldAssign
  });
}
export const __desktopMediaBlobSourceForTest = {
  clearBlobCacheForTest() {
    desktopPreviewUrlCache.clear();
    desktopPreviewUrlPendingCache.clear();
  },
  isDesktopBlobCandidate: isDesktopBlobCandidate,
  normalizeDesktopLocalMediaPath: normalizeDesktopLocalMediaPath,
  normalizeUrl: normalizeUrl,
  resolveDesktopMediaPlaybackUrl: resolveDesktopMediaPlaybackUrl
};
