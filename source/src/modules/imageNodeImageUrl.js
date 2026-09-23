import { localPathToUrl } from "../utils/localMediaPath.js";
const getPrimaryImageItem = (_0x23358c = {}) => {
  const _0x59ccdc = Array.isArray(_0x23358c?.images) ? _0x23358c.images : [];
  const _0x3706e8 = Number.isInteger(Number(_0x23358c?.mainImageIndex)) ? Number(_0x23358c.mainImageIndex) : 0;
  return _0x59ccdc[_0x3706e8] || null;
};
const firstLocalUrl = _0x7af0a4 => {
  for (const _0x52de24 of _0x7af0a4) {
    const _0x1fe57f = localPathToUrl(_0x52de24);
    if (_0x1fe57f) {
      return _0x1fe57f;
    }
  }
  return "";
};
const firstRawUrl = _0x2670bd => {
  for (const _0x2caa30 of _0x2670bd) {
    const _0x3a9f94 = String(_0x2caa30 || "").trim();
    if (_0x3a9f94) {
      return _0x3a9f94;
    }
  }
  return "";
};
export function resolveImageNodePreviewUrl(_0x5d6e7a = {}) {
  const primaryImageItem = getPrimaryImageItem(_0x5d6e7a);
  return firstLocalUrl([_0x5d6e7a.displayLocalPath, primaryImageItem?.displayLocalPath, _0x5d6e7a.previewLocalPath, primaryImageItem?.previewLocalPath]) || firstRawUrl([_0x5d6e7a.displayUrl, primaryImageItem?.displayUrl, _0x5d6e7a.previewUrl, primaryImageItem?.previewUrl]);
}
export function resolveImageNodeDisplayUrl(_0xae49c7 = {}) {
  const primaryImageItem = getPrimaryImageItem(_0xae49c7);
  return resolveImageNodePreviewUrl(_0xae49c7) || firstLocalUrl([_0xae49c7.thumbLocalPath, primaryImageItem?.thumbLocalPath, _0xae49c7.thumbnailLocalPath, primaryImageItem?.thumbnailLocalPath]) || firstRawUrl([_0xae49c7.thumbUrl, primaryImageItem?.thumbUrl, _0xae49c7.thumbnailUrl, primaryImageItem?.thumbnailUrl]);
}
export function resolveImageNodeOriginalUrl(asset = {}) {
  const primaryImageItem = getPrimaryImageItem(asset);
  return firstLocalUrl([asset.originalLocalPath, primaryImageItem?.originalLocalPath, asset.localPath, primaryImageItem?.localPath]) || firstRawUrl([asset.src, primaryImageItem?.src, asset.sourceUrl, primaryImageItem?.sourceUrl, asset.imageUrl, primaryImageItem?.imageUrl, asset.displayUrl, primaryImageItem?.displayUrl, asset.thumbUrl, primaryImageItem?.thumbUrl]);
}
export function resolveImageNodeUrl(_0x40759e = {}, {
  preferPreview = false
} = {}) {
  const imageNodeDisplayUrl = resolveImageNodeDisplayUrl(_0x40759e);
  const imageNodeOriginalUrl = resolveImageNodeOriginalUrl(_0x40759e);
  if (preferPreview) {
    return imageNodeDisplayUrl || imageNodeOriginalUrl;
  } else {
    return imageNodeOriginalUrl || imageNodeDisplayUrl;
  }
}
