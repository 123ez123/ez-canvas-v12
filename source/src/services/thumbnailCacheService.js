import { getThumbnailRecord, saveThumbnailRecord } from "../modules/storage.js";
import { hasStableThumbnailFallback, isInlineImageDataUrl } from "../utils/thumbnailPersistence.js";
import { localPathToUrl } from "../utils/localMediaPath.js";
function normalizePathLike(_0x13c6fb) {
  const _0x234f2e = String(_0x13c6fb || "").trim();
  if (!_0x234f2e) {
    return "";
  }
  const _0x18a70c = localPathToUrl(_0x234f2e);
  if (_0x18a70c) {
    return _0x18a70c;
  }
  if (_0x234f2e.startsWith("/")) {
    return _0x234f2e.replace(/^\/+/, "/");
  }
  if (/^[a-z]+:\/\//i.test(_0x234f2e)) {
    try {
      const uRL = new URL(_0x234f2e, window.location.href);
      if (uRL.origin === window.location.origin) {
        return "" + uRL.pathname + uRL.search;
      }
      return uRL.href;
    } catch {
      return _0x234f2e;
    }
  }
  return "";
}
function pickResourceRef(asset) {
  if (!asset) {
    return "";
  }
  if (typeof asset === "string") {
    return normalizePathLike(asset);
  }
  return normalizePathLike(asset.localPath) || normalizePathLike(asset.src) || normalizePathLike(asset.imageUrl) || normalizePathLike(asset.sourceUrl);
}
export function buildThumbnailCacheKey(_0x312414) {
  const resourceRef = pickResourceRef(_0x312414);
  if (!resourceRef) {
    return "";
  }
  return "thumb:" + resourceRef;
}
export async function getThumbnail(_0x1eed29) {
  const thumbnailCacheKey = buildThumbnailCacheKey(_0x1eed29);
  if (!thumbnailCacheKey) {
    return "";
  }
  const thumbnailRecord = await getThumbnailRecord(thumbnailCacheKey);
  const _0x143e48 = String(thumbnailRecord?.dataUrl || "").trim();
  if (isInlineImageDataUrl(_0x143e48)) {
    return _0x143e48;
  } else {
    return "";
  }
}
export async function setThumbnail(_0x259ee5, _0x468d7c) {
  const thumbnailCacheKey = buildThumbnailCacheKey(_0x259ee5);
  const _0x272169 = String(_0x468d7c || "").trim();
  if (!thumbnailCacheKey || !isInlineImageDataUrl(_0x272169)) {
    return false;
  }
  await saveThumbnailRecord(thumbnailCacheKey, {
    dataUrl: _0x272169,
    updatedAt: Date.now(),
    version: 1
  });
  return true;
}
export async function migrateLegacyThumbnail(_0xee7b73) {
  if (!_0xee7b73 || !isInlineImageDataUrl(_0xee7b73.thumbUrl)) {
    return false;
  }
  if (!hasStableThumbnailFallback(_0xee7b73)) {
    return false;
  }
  const thumbnail = await getThumbnail(_0xee7b73);
  if (thumbnail) {
    return true;
  }
  return await setThumbnail(_0xee7b73, _0xee7b73.thumbUrl);
}
async function migrateInlineThumbField(_0x353288) {
  if (!_0x353288 || typeof _0x353288 !== "object") {
    return false;
  }
  try {
    if (!(await migrateLegacyThumbnail(_0x353288))) {
      return false;
    }
    delete _0x353288.thumbUrl;
    return true;
  } catch (error_1df22d) {
    console.warn("[thumbnailCacheService] 旧缩略图迁移失败，已保留原始 thumbUrl", error_1df22d);
    return false;
  }
}
async function migrateNodeLikeInPlace(_0x1e33d5) {
  if (!_0x1e33d5 || typeof _0x1e33d5 !== "object") {
    return false;
  }
  let _0x652017 = false;
  if (await migrateInlineThumbField(_0x1e33d5)) {
    _0x652017 = true;
  }
  if (Array.isArray(_0x1e33d5.images)) {
    for (const _0x17d855 of _0x1e33d5.images) {
      if (await migrateInlineThumbField(_0x17d855)) {
        _0x652017 = true;
      }
    }
  }
  if (Array.isArray(_0x1e33d5.videos)) {
    for (const _0xc7076 of _0x1e33d5.videos) {
      if (await migrateInlineThumbField(_0xc7076)) {
        _0x652017 = true;
      }
    }
  }
  if (Array.isArray(_0x1e33d5.cells)) {
    for (const _0x45ee43 of _0x1e33d5.cells) {
      if (await migrateInlineThumbField(_0x45ee43)) {
        _0x652017 = true;
      }
    }
  }
  return _0x652017;
}
export async function migrateLegacyThumbnailsInMultiData(_0x2b1fe4) {
  if (!_0x2b1fe4 || typeof _0x2b1fe4 !== "object") {
    return {
      changed: false,
      multiData: _0x2b1fe4
    };
  }
  const _0xe43283 = typeof structuredClone === "function" ? structuredClone(_0x2b1fe4) : JSON.parse(JSON.stringify(_0x2b1fe4));
  let _0x39a7ca = false;
  const _0x1695f1 = Array.isArray(_0xe43283.canvases) ? _0xe43283.canvases : [];
  for (const _0x16c361 of _0x1695f1) {
    const _0x5aacf2 = Array.isArray(_0x16c361?.nodes) ? _0x16c361.nodes : _0x16c361?.nodes && typeof _0x16c361.nodes === "object" ? Object.values(_0x16c361.nodes) : [];
    for (const _0x39a932 of _0x5aacf2) {
      if (await migrateNodeLikeInPlace(_0x39a932)) {
        _0x39a7ca = true;
      }
    }
  }
  return {
    changed: _0x39a7ca,
    multiData: _0xe43283
  };
}
