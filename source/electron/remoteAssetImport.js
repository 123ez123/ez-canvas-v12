import { createHash } from "node:crypto";
import { createWriteStream } from "node:fs";
import { mkdir, readFile, rm, stat } from "node:fs/promises";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
const REMOTE_ASSET_DOWNLOAD_TIMEOUT_MS = 30000;
const REMOTE_VIDEO_DOWNLOAD_TIMEOUT_MS = 300000;
const REMOTE_IMAGE_MAX_BYTES = 52428800;
const REMOTE_VIDEO_MAX_BYTES = 314572800;
const REMOTE_VIDEO_CACHE_DIR = "ai-canvas-remote-video";
const REMOTE_IMAGE_EXTENSION_RE = /\.(?:png|jpe?g|webp|gif|bmp|svg|avif)(?:[?#].*)?$/i;
const REMOTE_VIDEO_EXTENSION_RE = /\.(?:mp4|webm|mov|m4v|ogv)(?:[?#].*)?$/i;
const REMOTE_STREAM_MEDIA_EXTENSION_RE = /\.(?:m3u8|mpd|m4s)(?:[?#].*)?$/i;
const REMOTE_ASSET_KIND_LABELS = {
  image: "图片",
  video: "视频"
};
function normalizeRemoteAssetKind(_0x43a4a8) {
  const _0x59bba8 = String(_0x43a4a8 || "image").trim().toLowerCase();
  if (_0x59bba8 === "image" || _0x59bba8 === "video") {
    return _0x59bba8;
  }
  throw new Error("不支持的远程素材类型");
}
function getRemoteAssetKindLabel(_0x16554d) {
  return REMOTE_ASSET_KIND_LABELS[_0x16554d] || "素材";
}
function normalizeRemoteAssetUrl(_0x9c2e86, _0x244648 = "image") {
  const _0x3e5dd5 = String(_0x9c2e86 || "").trim();
  const remoteAssetKindLabel = getRemoteAssetKindLabel(_0x244648);
  if (!_0x3e5dd5) {
    throw new Error("缺少远程" + remoteAssetKindLabel + "地址");
  }
  let _0x58c762 = null;
  try {
    _0x58c762 = new URL(_0x3e5dd5);
  } catch {
    throw new Error("远程" + remoteAssetKindLabel + "地址无效");
  }
  if (_0x58c762.protocol !== "http:" && _0x58c762.protocol !== "https:") {
    throw new Error("仅支持 http/https " + remoteAssetKindLabel + "地址");
  }
  if (_0x244648 === "video" && REMOTE_STREAM_MEDIA_EXTENSION_RE.test(_0x58c762.pathname)) {
    throw new Error("不支持保存流媒体播放列表或加密分段视频");
  }
  _0x58c762.username = "";
  _0x58c762.password = "";
  return _0x58c762.href;
}
function normalizeRemoteAssetReferrer(_0x5ea79b) {
  const _0x581f5b = String(_0x5ea79b || "").trim();
  if (!_0x581f5b) {
    return "";
  }
  try {
    const uRL = new URL(_0x581f5b);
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
function inferRemoteImageMimeType(_0xd17f1e, _0x16adf6 = "") {
  const _0x3c9930 = String(_0x16adf6 || "").split(";")[0].trim().toLowerCase();
  if (_0x3c9930.startsWith("image/")) {
    return _0x3c9930;
  }
  let _0x3b40a4 = "";
  try {
    _0x3b40a4 = new URL(_0xd17f1e).pathname;
  } catch {}
  const _0x38ee26 = _0x3b40a4.split(".").pop()?.toLowerCase() || "";
  return {
    png: "image/png",
    jpg: "image/jpeg",
    jpeg: "image/jpeg",
    webp: "image/webp",
    gif: "image/gif",
    bmp: "image/bmp",
    svg: "image/svg+xml",
    avif: "image/avif"
  }[_0x38ee26] || "";
}
function inferRemoteVideoMimeType(_0xef242c, _0x54475e = "") {
  const _0x13753f = String(_0x54475e || "").split(";")[0].trim().toLowerCase();
  if (_0x13753f.startsWith("video/")) {
    return _0x13753f;
  }
  let _0xedd60c = "";
  try {
    _0xedd60c = new URL(_0xef242c).pathname;
  } catch {}
  const _0x2a948b = _0xedd60c.split(".").pop()?.toLowerCase() || "";
  return {
    mp4: "video/mp4",
    m4v: "video/mp4",
    webm: "video/webm",
    mov: "video/quicktime",
    ogv: "video/ogg"
  }[_0x2a948b] || "";
}
function inferRemoteAssetMimeType(_0x23d483, _0x598ce3, _0x356be5 = "") {
  if (_0x23d483 === "video") {
    return inferRemoteVideoMimeType(_0x598ce3, _0x356be5);
  } else {
    return inferRemoteImageMimeType(_0x598ce3, _0x356be5);
  }
}
function isLikelyRemoteAssetUrl(_0x22278e, _0x5100c4) {
  try {
    const pathname = new URL(_0x5100c4).pathname;
    if (_0x22278e === "video") {
      return REMOTE_VIDEO_EXTENSION_RE.test(pathname);
    } else {
      return REMOTE_IMAGE_EXTENSION_RE.test(pathname);
    }
  } catch {
    return false;
  }
}
function getRemoteAssetMaxBytes(_0x41629c) {
  if (_0x41629c === "video") {
    return REMOTE_VIDEO_MAX_BYTES;
  } else {
    return REMOTE_IMAGE_MAX_BYTES;
  }
}
function getRemoteAssetDownloadTimeoutMs(_0x31100c) {
  if (_0x31100c === "video") {
    return REMOTE_VIDEO_DOWNLOAD_TIMEOUT_MS;
  } else {
    return REMOTE_ASSET_DOWNLOAD_TIMEOUT_MS;
  }
}
function createRemoteAssetSizeError(_0x55695d, _0x4fa708) {
  return new Error("远程" + _0x55695d + "超过 " + Math.round(_0x4fa708 / 1024 / 1024) + "MB 限制");
}
function getRemoteVideoTempRoot(_0x59a169 = {}) {
  const _0x542b26 = String(_0x59a169?.tempRoot || _0x59a169?.tempDir || "").trim();
  return _0x542b26 || tmpdir();
}
function getRemoteVideoTempFilePath(_0x32ce9e, _0x3545bb = {}) {
  const _0x1e2020 = createHash("sha256").update(String(_0x32ce9e || "")).digest("hex").slice(0, 32);
  return join(getRemoteVideoTempRoot(_0x3545bb), REMOTE_VIDEO_CACHE_DIR, _0x1e2020 + ".part");
}
async function getExistingFileSize(_0x30fffd) {
  try {
    const _0x158865 = await stat(_0x30fffd);
    return Number(_0x158865?.size || 0) || 0;
  } catch {
    return 0;
  }
}
async function removeRemoteTempFile(_0x5ef148) {
  try {
    await rm(_0x5ef148, {
      force: true
    });
  } catch {}
}
function getRemoteResponseContentLength(_0x3f62d2) {
  return Number(_0x3f62d2?.headers?.get?.("content-length") || 0) || 0;
}
function sanitizeRemoteAssetFilename(_0x12c1e8, _0x49b6e8 = "web-image") {
  const _0x2bdb7e = String(_0x12c1e8 || _0x49b6e8).replace(/[<>:"/\\|?*\x00-\x1f]/g, "_").replace(/\s+/g, " ").trim().slice(0, 180);
  return _0x2bdb7e || _0x49b6e8;
}
function getRemoteFilenameFromHeaders(_0x3bb659, _0x361508, _0x428839 = "image") {
  const _0x53e1c2 = String(_0x3bb659?.get?.("content-disposition") || "");
  const _0x2eec09 = _0x53e1c2.match(/filename\*=UTF-8''([^;]+)/i);
  if (_0x2eec09?.[1]) {
    try {
      return decodeURIComponent(_0x2eec09[1].trim().replace(/^"|"$/g, ""));
    } catch {}
  }
  const _0x4b2317 = _0x53e1c2.match(/filename\s*=\s*("?)([^";]+)\1/i);
  if (_0x4b2317?.[2]) {
    return _0x4b2317[2].trim();
  }
  try {
    const uRL = new URL(_0x361508);
    return decodeURIComponent(uRL.pathname.split("/").filter(Boolean).pop() || "") || (_0x428839 === "video" ? "web-video" : "web-image");
  } catch {
    if (_0x428839 === "video") {
      return "web-video";
    } else {
      return "web-image";
    }
  }
}
function getKnownRemoteAssetExtension(_0x3e9ca3, _0x1b4a8a) {
  const _0x104077 = String(_0x1b4a8a || "").toLowerCase();
  const set = _0x3e9ca3 === "video" ? new Set([".mp4", ".webm", ".mov", ".m4v", ".ogv"]) : new Set([".png", ".jpg", ".jpeg", ".webp", ".gif", ".bmp", ".svg", ".avif"]);
  if (set.has(_0x104077)) {
    return _0x104077;
  } else {
    return "";
  }
}
function getFilenameExtension(_0x25faed) {
  const _0x3aa8b3 = String(_0x25faed || "").match(/(\.[a-z0-9]{2,5})$/i);
  return _0x3aa8b3?.[1]?.toLowerCase() || "";
}
function getRemoteAssetExtensionForMime(_0x20d922, _0x2b5adb = "image") {
  return {
    "image/png": ".png",
    "image/jpeg": ".jpg",
    "image/webp": ".webp",
    "image/gif": ".gif",
    "image/bmp": ".bmp",
    "image/svg+xml": ".svg",
    "image/avif": ".avif",
    "video/mp4": ".mp4",
    "video/webm": ".webm",
    "video/quicktime": ".mov",
    "video/ogg": ".ogv"
  }[String(_0x20d922 || "").toLowerCase()] || (_0x2b5adb === "video" ? ".mp4" : ".img");
}
function ensureFilenameExtension(_0x16f6ca, _0xe770b1, _0x334213 = "image") {
  const _0x2fb409 = String(_0x16f6ca || "").trim();
  const filenameExtension = getFilenameExtension(_0x2fb409);
  if (getKnownRemoteAssetExtension(_0x334213, filenameExtension)) {
    return _0x2fb409;
  }
  const remoteAssetExtensionForMime = getRemoteAssetExtensionForMime(_0xe770b1, _0x334213);
  const _0x2bdcc8 = filenameExtension ? _0x2fb409.slice(0, -filenameExtension.length) : _0x2fb409;
  return "" + (_0x2bdcc8 || (_0x334213 === "video" ? "web-video" : "web-image")) + remoteAssetExtensionForMime;
}
function getRemoteAssetSession(_0x5b5abf = {}, _0x549c7b) {
  const _0x22d116 = String(_0x5b5abf?.nodeId || "").trim();
  const _0xd7af8b = String(_0x5b5abf?.tabId || "default").trim() || "default";
  if (!_0x22d116 || typeof _0x549c7b !== "function") {
    return null;
  }
  try {
    return _0x549c7b(_0x22d116, _0xd7af8b)?.view?.webContents?.session || null;
  } catch {
    return null;
  }
}
function isBlockedByClientError(error) {
  const _0xa55b2 = [error?.code, error?.name, error?.message, String(error || "")].filter(Boolean).join("\n");
  return _0xa55b2.includes("ERR_BLOCKED_BY_CLIENT");
}
function addFetchCandidate(_0x3c3f74, _0x258ce6, _0x219d24) {
  if (typeof _0x258ce6 !== "function") {
    return;
  }
  if (_0x3c3f74.some(_0x47d649 => _0x47d649.fetchFn === _0x258ce6)) {
    return;
  }
  _0x3c3f74.push({
    fetchFn: _0x258ce6,
    label: _0x219d24
  });
}
function getRemoteAssetFetchCandidates(_0x2042d7, _0x278810 = {}) {
  const _0x16e2c4 = [];
  if (typeof _0x2042d7?.fetch === "function") {
    addFetchCandidate(_0x16e2c4, _0x2042d7.fetch.bind(_0x2042d7), "session");
  }
  addFetchCandidate(_0x16e2c4, _0x278810.fetchImpl, "custom");
  if (typeof fetch === "function") {
    addFetchCandidate(_0x16e2c4, fetch, "global");
  }
  return _0x16e2c4;
}
function createRemoteAssetFetchContext(_0x3b7115 = {}, _0x6c36df = {}) {
  const remoteAssetKind = normalizeRemoteAssetKind(_0x3b7115?.kind || _0x3b7115?.assetKind || "image");
  const remoteAssetUrl = normalizeRemoteAssetUrl(_0x3b7115?.url, remoteAssetKind);
  const remoteAssetReferrer = normalizeRemoteAssetReferrer(_0x3b7115?.referrer || _0x3b7115?.pageUrl || _0x3b7115?.webPageUrl);
  const remoteAssetKindLabel = getRemoteAssetKindLabel(remoteAssetKind);
  const remoteAssetMaxBytes = getRemoteAssetMaxBytes(remoteAssetKind);
  const _0x10de35 = {
    Accept: remoteAssetKind === "video" ? "video/*,*/*;q=0.8" : "image/*,*/*;q=0.8",
    ...(remoteAssetReferrer ? {
      Referer: remoteAssetReferrer
    } : {})
  };
  const remoteAssetSession = getRemoteAssetSession(_0x3b7115, _0x6c36df.getWebPreviewEntry);
  const _0x108c27 = String(remoteAssetSession?.getUserAgent?.() || "").trim();
  if (_0x108c27) {
    _0x10de35["User-Agent"] = _0x108c27;
  }
  const remoteAssetFetchCandidates = getRemoteAssetFetchCandidates(remoteAssetSession, _0x6c36df);
  if (!remoteAssetFetchCandidates.length) {
    throw new Error("当前环境不支持远程素材下载");
  }
  return {
    kind: remoteAssetKind,
    url: remoteAssetUrl,
    label: remoteAssetKindLabel,
    maxBytes: remoteAssetMaxBytes,
    headers: _0x10de35,
    fetchCandidates: remoteAssetFetchCandidates
  };
}
async function fetchRemoteAssetResponse(_0x2423cd, _0x57b357, _0x39ce63 = {}) {
  for (let _0x142a55 = 0; _0x142a55 < _0x2423cd.length; _0x142a55 += 1) {
    const _0x35fb9a = _0x2423cd[_0x142a55];
    try {
      return await _0x35fb9a.fetchFn(_0x57b357, _0x39ce63);
    } catch (error_c937) {
      if (isBlockedByClientError(error_c937) && _0x142a55 < _0x2423cd.length - 1) {
        continue;
      }
      throw error_c937;
    }
  }
  return null;
}
function normalizeRemoteResponseChunk(_0x17815c) {
  if (Buffer.isBuffer(_0x17815c)) {
    return _0x17815c;
  }
  if (_0x17815c instanceof ArrayBuffer) {
    return Buffer.from(_0x17815c);
  }
  if (_0x17815c instanceof Uint8Array) {
    return Buffer.from(_0x17815c.buffer, _0x17815c.byteOffset, _0x17815c.byteLength);
  }
  return Buffer.from(_0x17815c || []);
}
async function writeRemoteStreamChunk(_0x1d2b7b, _0x21ca81) {
  await new Promise((_0x2753ee, _0x10dcd1) => {
    const _0x5aa0de = _0x10e048 => {
      _0x1d2b7b.off("error", _0x5aa0de);
      _0x10dcd1(_0x10e048);
    };
    _0x1d2b7b.once("error", _0x5aa0de);
    _0x1d2b7b.write(_0x21ca81, _0x59d369 => {
      _0x1d2b7b.off("error", _0x5aa0de);
      if (_0x59d369) {
        _0x10dcd1(_0x59d369);
        return;
      }
      _0x2753ee();
    });
  });
}
async function closeRemoteWriteStream(_0x44c40f) {
  await new Promise((_0x1571a8, _0x5f484b) => {
    const _0x21a9ea = () => {
      _0x44c40f.off("error", _0x3a7c29);
      _0x44c40f.off("finish", _0xf239b7);
    };
    const _0x3a7c29 = _0x2cf2c2 => {
      _0x21a9ea();
      _0x5f484b(_0x2cf2c2);
    };
    const _0xf239b7 = () => {
      _0x21a9ea();
      _0x1571a8();
    };
    _0x44c40f.once("error", _0x3a7c29);
    _0x44c40f.once("finish", _0xf239b7);
    _0x44c40f.end();
  });
}
async function writeRemoteResponseBodyToFile(response_14c6da, _0x181ee4, _0x70dd76 = {}) {
  const label = _0x70dd76.label || "素材";
  const _0x389a61 = Number(_0x70dd76.maxBytes || 0) || REMOTE_VIDEO_MAX_BYTES;
  let _0x429371 = Number(_0x70dd76.initialBytes || 0) || 0;
  await mkdir(dirname(_0x181ee4), {
    recursive: true
  });
  const writeStream = createWriteStream(_0x181ee4, {
    flags: _0x70dd76.append ? "a" : "w"
  });
  const _0x3e5c8f = async _0x57a6ce => {
    const remoteResponseChunk = normalizeRemoteResponseChunk(_0x57a6ce);
    if (!remoteResponseChunk.byteLength) {
      return;
    }
    _0x429371 += remoteResponseChunk.byteLength;
    if (_0x429371 > _0x389a61) {
      const remoteAssetSizeError = createRemoteAssetSizeError(label, _0x389a61);
      remoteAssetSizeError.code = "REMOTE_ASSET_TOO_LARGE";
      writeStream.destroy();
      throw remoteAssetSizeError;
    }
    await writeRemoteStreamChunk(writeStream, remoteResponseChunk);
  };
  try {
    if (typeof response_14c6da?.body?.getReader === "function") {
      const reader = response_14c6da.body.getReader();
      try {
        while (true) {
          const {
            done: done,
            value: value
          } = await reader.read();
          if (done) {
            break;
          }
          await _0x3e5c8f(value);
        }
      } finally {
        reader.releaseLock?.();
      }
    } else if (response_14c6da?.body && typeof response_14c6da.body[Symbol.asyncIterator] === "function") {
      for await (const _0x2e1c18 of response_14c6da.body) {
        await _0x3e5c8f(_0x2e1c18);
      }
    } else if (typeof response_14c6da?.arrayBuffer === "function") {
      await _0x3e5c8f(await response_14c6da.arrayBuffer());
    } else {
      throw new Error("远程视频响应缺少可读取内容");
    }
    await closeRemoteWriteStream(writeStream);
    return _0x429371;
  } catch (error_1927ce) {
    writeStream.destroy();
    throw error_1927ce;
  }
}
async function fetchRemoteImageAssetBytes(_0x226c1e, _0x191c16) {
  const {
    kind: kind,
    url: url,
    label: label,
    maxBytes: maxBytes,
    headers: headers,
    fetchCandidates: fetchCandidates
  } = _0x226c1e;
  const remoteAssetResponse = await fetchRemoteAssetResponse(fetchCandidates, url, {
    method: "GET",
    redirect: "follow",
    headers: headers,
    signal: _0x191c16
  });
  if (!remoteAssetResponse?.ok) {
    throw new Error("远程" + label + "下载失败：HTTP " + (remoteAssetResponse?.status || 0));
  }
  const remoteResponseContentLength = getRemoteResponseContentLength(remoteAssetResponse);
  if (remoteResponseContentLength > maxBytes) {
    throw createRemoteAssetSizeError(label, maxBytes);
  }
  const _0x35d708 = String(remoteAssetResponse.headers?.get?.("content-type") || "");
  const _0x2ad900 = inferRemoteAssetMimeType(kind, url, _0x35d708);
  if (!_0x2ad900 && !isLikelyRemoteAssetUrl(kind, url)) {
    throw new Error("远程资源不是可识别的" + label);
  }
  const _0x140b4f = await remoteAssetResponse.arrayBuffer();
  if (_0x140b4f.byteLength > maxBytes) {
    throw createRemoteAssetSizeError(label, maxBytes);
  }
  const _0x205bc5 = sanitizeRemoteAssetFilename(ensureFilenameExtension(getRemoteFilenameFromHeaders(remoteAssetResponse.headers, url, kind), _0x2ad900 || "image/png", kind), "web-image.png");
  return {
    kind: kind,
    url: url,
    bytes: Buffer.from(_0x140b4f),
    name: _0x205bc5,
    type: _0x2ad900 || _0x35d708 || ""
  };
}
async function fetchRemoteVideoAssetBytes(_0x18b742, _0x33ecd6 = {}) {
  const {
    kind: kind,
    url: url,
    label: label,
    maxBytes: maxBytes,
    headers: headers,
    fetchCandidates: fetchCandidates
  } = _0x18b742;
  const remoteVideoTempFilePath = getRemoteVideoTempFilePath(url, _0x33ecd6);
  let existingFileSize = await getExistingFileSize(remoteVideoTempFilePath);
  for (let _0x44f4a5 = 0; _0x44f4a5 < 2; _0x44f4a5 += 1) {
    const _0x33870f = {
      ...headers,
      Range: "bytes=" + Math.max(0, existingFileSize) + "-"
    };
    const remoteAssetResponse = await fetchRemoteAssetResponse(fetchCandidates, url, {
      method: "GET",
      redirect: "follow",
      headers: _0x33870f,
      signal: _0x33ecd6.signal
    });
    if (remoteAssetResponse?.status === 416 && existingFileSize > 0 && _0x44f4a5 === 0) {
      await removeRemoteTempFile(remoteVideoTempFilePath);
      existingFileSize = 0;
      continue;
    }
    if (!remoteAssetResponse?.ok) {
      throw new Error("远程" + label + "下载失败：HTTP " + (remoteAssetResponse?.status || 0));
    }
    let _0x4607c2 = existingFileSize > 0;
    if (existingFileSize > 0 && Number(remoteAssetResponse.status || 0) === 200) {
      await removeRemoteTempFile(remoteVideoTempFilePath);
      existingFileSize = 0;
      _0x4607c2 = false;
    }
    const remoteResponseContentLength = getRemoteResponseContentLength(remoteAssetResponse);
    if (remoteResponseContentLength > 0 && existingFileSize + remoteResponseContentLength > maxBytes) {
      await removeRemoteTempFile(remoteVideoTempFilePath);
      throw createRemoteAssetSizeError(label, maxBytes);
    }
    const _0x3771d2 = String(remoteAssetResponse.headers?.get?.("content-type") || "");
    const _0x579bbc = inferRemoteAssetMimeType(kind, url, _0x3771d2);
    if (!_0x579bbc && !isLikelyRemoteAssetUrl(kind, url)) {
      await removeRemoteTempFile(remoteVideoTempFilePath);
      throw new Error("远程资源不是可识别的" + label);
    }
    if (REMOTE_STREAM_MEDIA_EXTENSION_RE.test(new URL(url).pathname)) {
      await removeRemoteTempFile(remoteVideoTempFilePath);
      throw new Error("不支持保存流媒体播放列表或加密分段视频");
    }
    try {
      await writeRemoteResponseBodyToFile(remoteAssetResponse, remoteVideoTempFilePath, {
        append: _0x4607c2,
        initialBytes: existingFileSize,
        maxBytes: maxBytes,
        label: label
      });
    } catch (error_3ff4a6) {
      if (error_3ff4a6?.code === "REMOTE_ASSET_TOO_LARGE") {
        await removeRemoteTempFile(remoteVideoTempFilePath);
      }
      throw error_3ff4a6;
    }
    const file = await readFile(remoteVideoTempFilePath);
    if (file.byteLength > maxBytes) {
      await removeRemoteTempFile(remoteVideoTempFilePath);
      throw createRemoteAssetSizeError(label, maxBytes);
    }
    const _0x41948c = sanitizeRemoteAssetFilename(ensureFilenameExtension(getRemoteFilenameFromHeaders(remoteAssetResponse.headers, url, kind), _0x579bbc || "video/mp4", kind), "web-video.mp4");
    await removeRemoteTempFile(remoteVideoTempFilePath);
    return {
      kind: kind,
      url: url,
      bytes: file,
      name: _0x41948c,
      type: _0x579bbc || _0x3771d2 || ""
    };
  }
  throw new Error("远程" + label + "下载失败：HTTP 416");
}
async function fetchRemoteAssetBytes(_0x4c357b = {}, _0x4a6cb4 = {}) {
  const remoteAssetFetchContext = createRemoteAssetFetchContext(_0x4c357b, _0x4a6cb4);
  const abortController = new AbortController();
  const _0x231e42 = setTimeout(() => abortController.abort(), getRemoteAssetDownloadTimeoutMs(remoteAssetFetchContext.kind));
  try {
    if (remoteAssetFetchContext.kind === "video") {
      return await fetchRemoteVideoAssetBytes(remoteAssetFetchContext, {
        ..._0x4a6cb4,
        signal: abortController.signal
      });
    }
    return await fetchRemoteImageAssetBytes(remoteAssetFetchContext, abortController.signal);
  } finally {
    clearTimeout(_0x231e42);
  }
}
export function createRemoteAssetImporter({
  importAssetToLibrary: _0x16f9b7,
  getWebPreviewEntry: _0x492ef7,
  fetchImpl: _0x1b8290,
  tempRoot: _0x20f79d
} = {}) {
  return async function _0xcfd9c2(_0x2b8184 = {}) {
    if (typeof _0x16f9b7 !== "function") {
      throw new Error("素材库导入服务尚未就绪");
    }
    const remoteAssetBytes = await fetchRemoteAssetBytes(_0x2b8184, {
      getWebPreviewEntry: _0x492ef7,
      fetchImpl: _0x1b8290,
      tempRoot: _0x20f79d
    });
    return await _0x16f9b7({
      name: _0x2b8184?.name || remoteAssetBytes.name,
      type: _0x2b8184?.type || remoteAssetBytes.type,
      projectId: _0x2b8184?.projectId,
      bytes: remoteAssetBytes.bytes
    });
  };
}
