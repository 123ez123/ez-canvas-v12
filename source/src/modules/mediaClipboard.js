import { fetchRemoteBlob } from "../../api/projectsV2Api.js";
import { convertImageBlobToPngBlob, convertImageUrlToPngBlob, isBlobLike, normalizeImageMimeType, resolveImageMimeType } from "../services/imagePngConversionService.js";
import { localPathToUrl, normalizeLocalPath } from "../utils/localMediaPath.js";
import { desktopBridge } from "../services/desktopBridge.js";
const IMAGE_NODE_TYPES = new Set(["source-image", "ai-image", "storyboard"]);
function pickMainItem(_0x370f51, _0x37019e) {
  if (!Array.isArray(_0x370f51) || _0x370f51.length === 0) {
    return null;
  }
  const _0x5c957d = Number(_0x37019e);
  const _0x204d5b = Number.isFinite(_0x5c957d) ? Math.max(0, Math.trunc(_0x5c957d)) : 0;
  return _0x370f51[_0x204d5b] || _0x370f51[0] || null;
}
function normalizeMediaUrl(_0xfad924) {
  const _0x5d1c16 = String(_0xfad924 || "").trim();
  if (!_0x5d1c16) {
    return "";
  }
  if (/^(https?:|blob:|data:)/i.test(_0x5d1c16)) {
    return _0x5d1c16;
  }
  const _0x404f13 = localPathToUrl(_0x5d1c16);
  if (_0x404f13) {
    return _0x404f13;
  }
  const _0x4b3e0c = _0x5d1c16.replace(/\\/g, "/");
  if (/^(?:file:|javascript:)/i.test(_0x4b3e0c) || /^[a-zA-Z]:\//.test(_0x4b3e0c) || _0x4b3e0c.startsWith("//")) {
    return "";
  }
  const _0x585b99 = _0x4b3e0c.split(/[?#]/, 1)[0].replace(/^\/+/, "");
  const _0xd0a991 = _0x585b99.split("/").filter(Boolean);
  if (!_0xd0a991.length || _0xd0a991.some(_0x26794a => _0x26794a === "." || _0x26794a === "..")) {
    return "";
  }
  return "/" + _0xd0a991.join("/");
}
function normalizeLocalMediaPath(_0x2eb2f4) {
  return normalizeLocalPath(_0x2eb2f4);
}
function pickMediaUrl(..._0xc6e45f) {
  for (const _0x1cd7e1 of _0xc6e45f) {
    const mediaUrl = normalizeMediaUrl(_0x1cd7e1);
    if (mediaUrl) {
      return mediaUrl;
    }
  }
  return "";
}
function pickLocalMediaPath(..._0x430cf0) {
  for (const _0x2dd907 of _0x430cf0) {
    const localMediaPath = normalizeLocalMediaPath(_0x2dd907);
    if (localMediaPath) {
      return localMediaPath;
    }
  }
  return "";
}
function resolveNodeMedia(asset) {
  const _0x406002 = String(asset?.type || "").trim();
  if (!IMAGE_NODE_TYPES.has(_0x406002)) {
    return {
      kind: "",
      url: "",
      localPath: ""
    };
  }
  if (_0x406002 === "storyboard") {
    const _0x5d0385 = Array.isArray(asset?.cells) ? asset.cells[0] : null;
    return {
      kind: "image",
      url: pickMediaUrl(_0x5d0385?.url, asset?.sourceUrl, asset?.imageUrl, asset?.src, asset?.localPath),
      localPath: pickLocalMediaPath(_0x5d0385?.localPath, _0x5d0385?.url, asset?.localPath, asset?.sourceUrl, asset?.imageUrl, asset?.src)
    };
  }
  if (_0x406002 === "source-image") {
    return {
      kind: "image",
      url: pickMediaUrl(asset?.localPath, asset?.sourceUrl, asset?.imageUrl, asset?.src, asset?.thumbUrl),
      localPath: pickLocalMediaPath(asset?.displayLocalPath, asset?.localPath, asset?.originalLocalPath, asset?.sourceUrl, asset?.imageUrl, asset?.src, asset?.thumbUrl)
    };
  }
  const mainItem = pickMainItem(asset?.images, asset?.mainImageIndex);
  return {
    kind: "image",
    url: pickMediaUrl(mainItem?.localPath, mainItem?.sourceUrl, mainItem?.imageUrl, mainItem?.url, mainItem?.thumbUrl, asset?.localPath, asset?.sourceUrl, asset?.imageUrl, asset?.src, asset?.thumbUrl),
    localPath: pickLocalMediaPath(mainItem?.displayLocalPath, mainItem?.localPath, mainItem?.originalLocalPath, mainItem?.sourceUrl, mainItem?.imageUrl, mainItem?.url, mainItem?.thumbUrl, asset?.displayLocalPath, asset?.localPath, asset?.originalLocalPath, asset?.sourceUrl, asset?.imageUrl, asset?.src, asset?.thumbUrl)
  };
}
function getElectronClipboardApi() {
  if (desktopBridge.clipboard.canUseImages()) {
    return desktopBridge.clipboard;
  } else {
    return null;
  }
}
async function copyNodeMediaToElectronClipboard({
  url: _0xcfd51e,
  localPath: _0x52390a
} = {}) {
  const electronClipboardApi = getElectronClipboardApi();
  if (!electronClipboardApi) {
    return null;
  }
  const localMediaPath = _0x52390a || normalizeLocalMediaPath(_0xcfd51e);
  if (!localMediaPath) {
    return {
      ok: false,
      reason: "no-local-path"
    };
  }
  try {
    const _0xc90f2d = await electronClipboardApi.writeImage({
      localPath: localMediaPath,
      text: String(_0xcfd51e || localMediaPath || "")
    });
    if (_0xc90f2d?.ok) {
      return {
        ok: true,
        kind: "image",
        mimeType: _0xc90f2d.mimeType || "image/png",
        sourceUrl: _0xcfd51e,
        localPath: localMediaPath,
        copyPath: "electron"
      };
    }
    return {
      ok: false,
      reason: _0xc90f2d?.reason || "copy-failed",
      error: _0xc90f2d?.error
    };
  } catch (error_1648c9) {
    return {
      ok: false,
      reason: "copy-failed",
      error: error_1648c9
    };
  }
}
async function writeImageBlobToClipboard({
  clipboard: _0xbfa182,
  write: _0x66197f,
  ClipboardItemCtor: _0x4365c4,
  blob: _0x107fe6,
  mimeType: _0x27709e
} = {}) {
  const imageMimeType = normalizeImageMimeType(_0x27709e) || "image/png";
  const _0x3134ba = new _0x4365c4({
    [imageMimeType]: _0x107fe6
  });
  await _0x66197f.call(_0xbfa182, [_0x3134ba]);
  return imageMimeType;
}
export async function copyNodeMediaToSystemClipboard(_0x59422f) {
  const {
    kind: kind,
    url: url,
    localPath: localPath
  } = resolveNodeMedia(_0x59422f);
  if (kind !== "image" || !url) {
    return {
      ok: false,
      reason: "no-media"
    };
  }
  const _0x1eeb08 = await copyNodeMediaToElectronClipboard({
    url: url,
    localPath: localPath
  });
  if (_0x1eeb08?.ok) {
    return _0x1eeb08;
  }
  const clipboard = globalThis?.navigator?.clipboard;
  const write = clipboard?.write;
  const ClipboardItem = globalThis?.ClipboardItem;
  if (typeof write !== "function" || typeof ClipboardItem !== "function") {
    return {
      ok: false,
      reason: "not-supported"
    };
  }
  let _0x261f8b = null;
  let _0x3d33de = null;
  try {
    _0x261f8b = await fetchRemoteBlob(url, {
      timeout: 15000
    });
    if (!isBlobLike(_0x261f8b)) {
      _0x261f8b = null;
    }
  } catch (error_20c652) {
    _0x3d33de = error_20c652;
  }
  if (_0x261f8b) {
    const imageMimeType = resolveImageMimeType(_0x261f8b, url) || "image/png";
    try {
      const _0x1b2801 = await writeImageBlobToClipboard({
        clipboard: clipboard,
        write: write,
        ClipboardItemCtor: ClipboardItem,
        blob: _0x261f8b,
        mimeType: imageMimeType
      });
      return {
        ok: true,
        kind: "image",
        mimeType: _0x1b2801,
        sourceUrl: url,
        copyPath: "direct"
      };
    } catch (error_55d5fe) {
      _0x3d33de = error_55d5fe;
    }
  }
  try {
    let _0x58a321 = null;
    if (_0x261f8b) {
      _0x58a321 = await convertImageBlobToPngBlob(_0x261f8b);
    }
    if (!isBlobLike(_0x58a321)) {
      _0x58a321 = await convertImageUrlToPngBlob(url);
    }
    if (!isBlobLike(_0x58a321)) {
      return {
        ok: false,
        reason: "copy-failed",
        error: _0x3d33de
      };
    }
    const _0x2d6644 = await writeImageBlobToClipboard({
      clipboard: clipboard,
      write: write,
      ClipboardItemCtor: ClipboardItem,
      blob: _0x58a321,
      mimeType: "image/png"
    });
    return {
      ok: true,
      kind: "image",
      mimeType: _0x2d6644,
      sourceUrl: url,
      copyPath: "png-fallback"
    };
  } catch (error_46a860) {
    return {
      ok: false,
      reason: "copy-failed",
      error: error_46a860 || _0x3d33de
    };
  }
}
