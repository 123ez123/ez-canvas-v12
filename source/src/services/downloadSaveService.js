import { deleteOutputFilesFromServer, fetchRemoteBlob, saveOutputToServer } from "../../api/projectsV2Api.js";
import { desktopBridge } from "./desktopBridge.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../utils/localMediaPath.js";
const DEFAULT_MEDIA_EXTENSIONS = Object.freeze({
  image: "png",
  video: "mp4",
  audio: "mp3"
});
const MIME_EXTENSIONS = Object.freeze({
  "image/jpeg": "jpg",
  "image/png": "png",
  "image/webp": "webp",
  "image/gif": "gif",
  "video/mp4": "mp4",
  "video/webm": "webm",
  "audio/mpeg": "mp3",
  "audio/mp4": "m4a",
  "audio/wav": "wav",
  "audio/x-wav": "wav",
  "audio/ogg": "ogg"
});
function trimText(_0x26b611) {
  return String(_0x26b611 || "").trim();
}
function normalizeKind(_0x3c22ca) {
  const _0x469e83 = trimText(_0x3c22ca).toLowerCase();
  if (!Object.prototype.hasOwnProperty.call(DEFAULT_MEDIA_EXTENSIONS, _0x469e83)) {
    throw new Error("不支持的媒体文件类型");
  }
  return _0x469e83;
}
function normalizeExternalUrl(_0xa7ac0e) {
  const _0x3d0a3a = trimText(_0xa7ac0e);
  if (!_0x3d0a3a) {
    return "";
  }
  if (_0x3d0a3a.startsWith("//")) {
    const _0x4dd612 = /^https?:$/i.test(String(globalThis.location?.protocol || "")) ? globalThis.location.protocol : "https:";
    return "" + _0x4dd612 + _0x3d0a3a;
  }
  return _0x3d0a3a;
}
function extensionFromFile({
  filename: _0x378c88,
  blob: _0x20a613,
  kind: _0x116b87
}) {
  const _0x385ad8 = trimText(_0x378c88).match(/\.([a-z0-9]{1,10})$/i);
  if (_0x385ad8?.[1]) {
    return _0x385ad8[1].toLowerCase();
  }
  const _0x4a8168 = trimText(_0x20a613?.type).split(";", 1)[0].toLowerCase();
  return MIME_EXTENSIONS[_0x4a8168] || DEFAULT_MEDIA_EXTENSIONS[_0x116b87] || "bin";
}
function getDependency(_0xdf5834, _0x30067d, _0x1b8634) {
  if (Object.prototype.hasOwnProperty.call(_0xdf5834 || {}, _0x30067d)) {
    return _0xdf5834[_0x30067d];
  } else {
    return _0x1b8634;
  }
}
function canUseCapability(_0x493a69, _0x1b7292, _0x193bf5) {
  const nodeExport = _0x493a69?.nodeExport;
  if (!nodeExport) {
    return false;
  }
  if (typeof nodeExport[_0x1b7292] === "function") {
    return nodeExport[_0x1b7292]() === true;
  }
  return typeof nodeExport[_0x193bf5] === "function";
}
function triggerHrefDownload({
  url: _0x2cf88b,
  filename: _0x1f47dd,
  documentRef = globalThis.document
}) {
  if (!_0x2cf88b || !documentRef?.createElement) {
    throw new Error("当前环境无法下载文件");
  }
  const element = documentRef.createElement("a");
  element.href = _0x2cf88b;
  element.download = _0x1f47dd || "download";
  element.rel = "noopener";
  element.hidden = true;
  documentRef.body?.appendChild?.(element);
  element.click();
  element.remove?.();
  if (element.parentNode) {
    element.parentNode.removeChild?.(element);
  }
}
function triggerBlobDownload({
  blob: _0x19b4ed,
  filename: _0x305430,
  documentRef = globalThis.document,
  urlApi = globalThis.URL,
  schedule = globalThis.setTimeout
}) {
  if (!_0x19b4ed || typeof urlApi?.createObjectURL !== "function") {
    throw new Error("当前环境无法下载文件");
  }
  const objectURL = urlApi.createObjectURL(_0x19b4ed);
  try {
    triggerHrefDownload({
      url: objectURL,
      filename: _0x305430,
      documentRef: documentRef
    });
  } finally {
    if (typeof schedule === "function") {
      schedule(() => urlApi.revokeObjectURL?.(objectURL), 0);
    } else {
      urlApi.revokeObjectURL?.(objectURL);
    }
  }
}
async function persistBlobAsLocalMedia({
  blob: _0x222a99,
  filename: _0x3b7b66,
  kind: _0x152943
}, _0x6d4063) {
  const dependency = getDependency(_0x6d4063, "saveOutputToServer", saveOutputToServer);
  if (typeof dependency !== "function") {
    throw new Error("当前环境无法暂存媒体文件");
  }
  const _0x1617da = await dependency(_0x222a99, {
    ext: extensionFromFile({
      filename: _0x3b7b66,
      blob: _0x222a99,
      kind: _0x152943
    }),
    subDir: "desktop-save-staging"
  });
  const resultLocalPath = pickResultLocalPath(_0x1617da);
  if (!resultLocalPath) {
    throw new Error("暂存媒体文件后未返回本地路径");
  }
  return {
    localPath: resultLocalPath,
    url: localPathToUrl(resultLocalPath),
    staged: true
  };
}
async function cleanupStagedMedia(_0x126a6f, _0x25b05f) {
  const _0x1129ca = (Array.isArray(_0x126a6f) ? _0x126a6f : [_0x126a6f]).filter(_0x2af3d4 => _0x2af3d4?.staged === true && _0x2af3d4?.localPath).map(_0x2af256 => _0x2af256.localPath);
  if (_0x1129ca.length === 0) {
    return;
  }
  const dependency = getDependency(_0x25b05f, "deleteOutputFilesFromServer", deleteOutputFilesFromServer);
  if (typeof dependency !== "function") {
    return;
  }
  try {
    await dependency({
      localPaths: _0x1129ca
    });
  } catch (error_2d8ff3) {
    console.warn("[downloadSaveService] cleanup staging files failed", error_2d8ff3);
  }
}
async function resolveDesktopMediaSource(_0x261e64, _0x3f8ccc) {
  const kind = normalizeKind(_0x261e64?.kind);
  const externalUrl = normalizeExternalUrl(_0x261e64?.url);
  const localPath = normalizeLocalPath(_0x261e64?.localPath || externalUrl);
  if (localPath) {
    return {
      kind: kind,
      localPath: localPath,
      url: localPathToUrl(localPath),
      staged: false
    };
  }
  let blob = _0x261e64?.blob || null;
  if (!blob && /^(?:blob:|data:)/i.test(externalUrl)) {
    const dependency = getDependency(_0x3f8ccc, "fetchRemoteBlob", fetchRemoteBlob);
    if (typeof dependency !== "function") {
      throw new Error("当前环境无法读取临时媒体文件");
    }
    blob = await dependency(externalUrl);
  }
  if (blob) {
    return {
      kind: kind,
      ...(await persistBlobAsLocalMedia({
        blob: blob,
        filename: _0x261e64?.filename,
        kind: kind
      }, _0x3f8ccc))
    };
  }
  if (/^https?:/i.test(externalUrl)) {
    return {
      kind: kind,
      localPath: "",
      url: externalUrl,
      staged: false
    };
  }
  throw new Error("没有可保存的媒体文件");
}
function browserMediaUrl(_0x25ecd8) {
  const localPath = normalizeLocalPath(_0x25ecd8?.localPath || _0x25ecd8?.url);
  return localPathToUrl(localPath) || normalizeExternalUrl(_0x25ecd8?.url);
}
export async function saveTextDownload(_0x5bb04e = {}, _0x13bead = {}) {
  const dependency = getDependency(_0x13bead, "desktopBridge", desktopBridge);
  if (canUseCapability(dependency, "canSaveText", "saveText")) {
    return await dependency.nodeExport.saveText({
      filename: trimText(_0x5bb04e?.filename) || "export.txt",
      content: String(_0x5bb04e?.content ?? ""),
      mimeType: trimText(_0x5bb04e?.mimeType),
      title: trimText(_0x5bb04e?.title),
      filterName: trimText(_0x5bb04e?.filterName)
    });
  }
  const dependency2 = getDependency(_0x13bead, "Blob", globalThis.Blob);
  if (typeof dependency2 !== "function") {
    throw new Error("当前环境无法创建下载文件");
  }
  const dependency22 = new dependency2([String(_0x5bb04e?.content ?? "")], {
    type: trimText(_0x5bb04e?.mimeType) || "text/plain;charset=utf-8"
  });
  triggerBlobDownload({
    blob: dependency22,
    filename: trimText(_0x5bb04e?.filename) || "export.txt",
    documentRef: getDependency(_0x13bead, "documentRef", globalThis.document),
    urlApi: getDependency(_0x13bead, "urlApi", globalThis.URL),
    schedule: getDependency(_0x13bead, "schedule", globalThis.setTimeout)
  });
  return {
    success: true,
    canceled: false,
    mode: "browser"
  };
}
export async function saveMediaDownload(response_51bbf8 = {}, _0x59310b = {}) {
  const dependency = getDependency(_0x59310b, "desktopBridge", desktopBridge);
  if (canUseCapability(dependency, "canSaveMedia", "saveMedia")) {
    const desktopMediaSource = await resolveDesktopMediaSource(response_51bbf8, _0x59310b);
    const _0x139960 = await dependency.nodeExport.saveMedia({
      kind: desktopMediaSource.kind,
      localPath: desktopMediaSource.localPath,
      url: desktopMediaSource.url,
      filename: trimText(response_51bbf8?.filename),
      title: trimText(response_51bbf8?.title)
    });
    await cleanupStagedMedia(desktopMediaSource, _0x59310b);
    return _0x139960;
  }
  if (response_51bbf8?.blob) {
    triggerBlobDownload({
      blob: response_51bbf8.blob,
      filename: trimText(response_51bbf8?.filename),
      documentRef: getDependency(_0x59310b, "documentRef", globalThis.document),
      urlApi: getDependency(_0x59310b, "urlApi", globalThis.URL),
      schedule: getDependency(_0x59310b, "schedule", globalThis.setTimeout)
    });
  } else {
    triggerHrefDownload({
      url: browserMediaUrl(response_51bbf8),
      filename: trimText(response_51bbf8?.filename),
      documentRef: getDependency(_0x59310b, "documentRef", globalThis.document)
    });
  }
  return {
    success: true,
    canceled: false,
    mode: "browser"
  };
}
export async function saveMediaFilesDownload(_0x21b05d = {}, _0x16a3e8 = {}) {
  const _0x26f1d3 = Array.isArray(_0x21b05d?.files) ? _0x21b05d.files : [];
  if (_0x26f1d3.length === 0) {
    throw new Error("没有可保存的媒体文件");
  }
  const dependency = getDependency(_0x16a3e8, "desktopBridge", desktopBridge);
  if (canUseCapability(dependency, "canSaveMediaFiles", "saveMediaFiles")) {
    const _0x3fb10d = [];
    const _0x379f2e = [];
    for (const _0x2bb70c of _0x26f1d3) {
      const desktopMediaSource = await resolveDesktopMediaSource(_0x2bb70c, _0x16a3e8);
      _0x379f2e.push(desktopMediaSource);
      _0x3fb10d.push({
        kind: desktopMediaSource.kind,
        localPath: desktopMediaSource.localPath,
        url: desktopMediaSource.url,
        filename: trimText(_0x2bb70c?.filename)
      });
    }
    const _0x42cd5f = await dependency.nodeExport.saveMediaFiles({
      title: trimText(_0x21b05d?.title),
      files: _0x3fb10d
    });
    await cleanupStagedMedia(_0x379f2e, _0x16a3e8);
    return _0x42cd5f;
  }
  for (const _0x22f1c7 of _0x26f1d3) {
    await saveMediaDownload(_0x22f1c7, {
      ..._0x16a3e8,
      desktopBridge: null
    });
  }
  return {
    success: true,
    canceled: false,
    count: _0x26f1d3.length,
    mode: "browser"
  };
}
export const __downloadSaveServiceForTest = Object.freeze({
  cleanupStagedMedia: cleanupStagedMedia,
  resolveDesktopMediaSource: resolveDesktopMediaSource,
  triggerHrefDownload: triggerHrefDownload,
  triggerBlobDownload: triggerBlobDownload
});
