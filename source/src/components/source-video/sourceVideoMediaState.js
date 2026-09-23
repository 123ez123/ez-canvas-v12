import { resolveCanvasVideoPosterUrl } from "../../services/canvasMediaLocalService.js";
import { pickResultLocalPath, urlToLocalPath } from "../../utils/localMediaPath.js";
export function resolveSourceVideoPosterSrc(_0x479f85 = {}) {
  return resolveCanvasVideoPosterUrl(_0x479f85);
}
export function resolveSourceVideoMediaTaskSrc(asset = {}) {
  const _0x34ecc3 = Array.isArray(asset?.videos) ? asset.videos : [];
  const _0x26ee2e = Math.max(0, Number(asset?.mainVideoIndex) || 0);
  const _0x492120 = _0x34ecc3[_0x26ee2e] || _0x34ecc3[0] || null;
  const _0xd9355f = [asset?.originalLocalPath, asset?.localPath, asset?.displayLocalPath, asset?.videoLocalPath, asset?.videoUrl, asset?.src, asset?.url, asset?.resultUrl, asset?.sourceUrl, _0x492120?.originalLocalPath, _0x492120?.localPath, _0x492120?.displayLocalPath, _0x492120?.videoUrl, _0x492120?.src, _0x492120?.url, _0x492120?.resultUrl];
  for (const _0x7ca16e of _0xd9355f) {
    const resultLocalPath = urlToLocalPath(_0x7ca16e) || pickResultLocalPath(_0x7ca16e);
    if (resultLocalPath) {
      return resultLocalPath;
    }
  }
  return "";
}
