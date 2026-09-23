import { localPathToUrl, normalizeLocalPath } from "../utils/localMediaPath.js";
function firstNonEmptyString(..._0xf7f7d2) {
  for (const _0x50ce4a of _0xf7f7d2) {
    const localPath = normalizeLocalPath(_0x50ce4a);
    if (localPath) {
      return localPath;
    }
  }
  return "";
}
function toPositiveInt(_0x536b23) {
  const _0x3d5c04 = Number(_0x536b23);
  if (!Number.isFinite(_0x3d5c04) || _0x3d5c04 <= 0) {
    return 0;
  }
  return Math.max(1, Math.round(_0x3d5c04));
}
export function toLocalPathUrl(_0x502af2) {
  return localPathToUrl(_0x502af2);
}
export function normalizeImageDerivativeFields(_0x16993a = {}) {
  const _0x11d4a5 = firstNonEmptyString(_0x16993a?.localPath);
  const _0x3bcf84 = firstNonEmptyString(_0x16993a?.originalLocalPath, _0x11d4a5);
  const _0x4cc4f7 = firstNonEmptyString(_0x16993a?.displayLocalPath);
  const _0xbac003 = firstNonEmptyString(_0x16993a?.thumbLocalPath);
  const _0x3a604f = toPositiveInt(_0x16993a?.originalWidth);
  const _0x333f9d = toPositiveInt(_0x16993a?.originalHeight);
  return {
    localPath: _0x11d4a5,
    originalLocalPath: _0x3bcf84,
    displayLocalPath: _0x4cc4f7,
    thumbLocalPath: _0xbac003,
    originalWidth: _0x3a604f,
    originalHeight: _0x333f9d
  };
}
export function hasImageDerivativeFields(_0xbf813a = {}) {
  return Boolean(firstNonEmptyString(_0xbf813a?.originalLocalPath, _0xbf813a?.displayLocalPath, _0xbf813a?.thumbLocalPath) || toPositiveInt(_0xbf813a?.originalWidth) || toPositiveInt(_0xbf813a?.originalHeight));
}
export function needsImageDerivatives(_0x1862bf = {}) {
  const imageDerivativeFields = normalizeImageDerivativeFields(_0x1862bf);
  const originalLocalPath = imageDerivativeFields.originalLocalPath || imageDerivativeFields.localPath;
  if (!originalLocalPath || /\.svg$/i.test(originalLocalPath)) {
    return false;
  }
  return [imageDerivativeFields.displayLocalPath, imageDerivativeFields.thumbLocalPath].some(_0xed7eae => !_0xed7eae || _0xed7eae === originalLocalPath);
}
export function buildImageNodeStorageFields(_0x25386d = {}) {
  const imageDerivativeFields = normalizeImageDerivativeFields(_0x25386d);
  const _0x41cf54 = {
    localPath: imageDerivativeFields.localPath || imageDerivativeFields.originalLocalPath || "",
    originalLocalPath: imageDerivativeFields.originalLocalPath || "",
    displayLocalPath: imageDerivativeFields.displayLocalPath || "",
    thumbLocalPath: imageDerivativeFields.thumbLocalPath || ""
  };
  if (imageDerivativeFields.originalWidth > 0) {
    _0x41cf54.originalWidth = imageDerivativeFields.originalWidth;
  }
  if (imageDerivativeFields.originalHeight > 0) {
    _0x41cf54.originalHeight = imageDerivativeFields.originalHeight;
  }
  return _0x41cf54;
}
export function pickCanvasImageLocalPath(_0xee6d7f = {}) {
  const imageDerivativeFields = normalizeImageDerivativeFields(_0xee6d7f);
  return firstNonEmptyString(imageDerivativeFields.displayLocalPath, imageDerivativeFields.originalLocalPath, imageDerivativeFields.localPath, imageDerivativeFields.thumbLocalPath);
}
export function pickCanvasThumbLocalPath(_0x519e3d = {}) {
  const imageDerivativeFields = normalizeImageDerivativeFields(_0x519e3d);
  return firstNonEmptyString(imageDerivativeFields.thumbLocalPath, imageDerivativeFields.displayLocalPath, imageDerivativeFields.originalLocalPath, imageDerivativeFields.localPath);
}
export function pickPreviewImageLocalPath(_0x194bb2 = {}) {
  const imageDerivativeFields = normalizeImageDerivativeFields(_0x194bb2);
  return firstNonEmptyString(imageDerivativeFields.originalLocalPath, imageDerivativeFields.localPath);
}
export function pickPreviewFallbackLocalPath(_0x24d2e4 = {}) {
  const imageDerivativeFields = normalizeImageDerivativeFields(_0x24d2e4);
  return firstNonEmptyString(imageDerivativeFields.displayLocalPath, imageDerivativeFields.thumbLocalPath);
}
