import { get } from "../../api/requester.js";
import { fetchVideoFirstFrameThumbFromServer } from "../../api/videoThumbApi.js";
import { resolveCanvasImageDisplayUrl, resolveCanvasImageSourceUrl, resolveCanvasImageThumbUrl, resolveCanvasVideoPosterUrl, resolveCanvasVideoUrl } from "../services/canvasMediaLocalService.js";
import { convertImageBlobToDataUrl } from "../services/imagePngConversionService.js";
import { localPathToUrl } from "../utils/localMediaPath.js";
const IMAGE_DATA_URL_RE = /^data:image\//i;
function normalizeText(_0x189f30) {
  return String(_0x189f30 || "").trim();
}
function firstNonEmptyString(..._0x5eea6e) {
  for (const _0x2d9087 of _0x5eea6e) {
    const text = normalizeText(_0x2d9087);
    if (text) {
      return text;
    }
  }
  return "";
}
function isPlainObject(_0x545faa) {
  return !!_0x545faa && typeof _0x545faa === "object" && !Array.isArray(_0x545faa);
}
function hasError(_0x21b34c) {
  return !!normalizeText(_0x21b34c?.error);
}
function normalizeIndex(_0x241b93, _0x200e5b) {
  const _0x56458a = Number(_0x241b93);
  if (!Number.isFinite(_0x56458a)) {
    return 0;
  }
  return Math.max(0, Math.min(Math.trunc(_0x56458a), Math.max(0, _0x200e5b - 1)));
}
function pickSuccessfulItem(_0x2f0e62, _0x146afd, _0x2e30b2) {
  const _0x286b86 = Array.isArray(_0x2f0e62) ? _0x2f0e62.filter(_0x810c38 => isPlainObject(_0x810c38)) : [];
  if (_0x286b86.length === 0) {
    return null;
  }
  const index = normalizeIndex(_0x146afd, _0x286b86.length);
  const _0x352db1 = _0x286b86[index];
  if (_0x352db1 && !hasError(_0x352db1) && _0x2e30b2(_0x352db1)) {
    return _0x352db1;
  }
  return _0x286b86.find(_0x5feb3a => !hasError(_0x5feb3a) && !!_0x2e30b2(_0x5feb3a)) || null;
}
function resolveImageCoverUrl(asset = {}) {
  if (!isPlainObject(asset) || hasError(asset)) {
    return "";
  }
  return firstNonEmptyString(resolveCanvasImageThumbUrl(asset), resolveCanvasImageDisplayUrl(asset), resolveCanvasImageSourceUrl(asset), asset.thumbUrl, asset.imageUrl, asset.sourceUrl, asset.url, asset.resultUrl, localPathToUrl(asset.thumbLocalPath), localPathToUrl(asset.displayLocalPath), localPathToUrl(asset.localPath));
}
function resolveVideoCoverUrl(_0x560b66 = {}) {
  if (!isPlainObject(_0x560b66) || hasError(_0x560b66)) {
    return "";
  }
  return firstNonEmptyString(resolveCanvasVideoPosterUrl(_0x560b66), localPathToUrl(_0x560b66.posterLocalPath), localPathToUrl(_0x560b66.previewLocalPath), localPathToUrl(_0x560b66.thumbLocalPath), localPathToUrl(_0x560b66.thumbnailLocalPath), _0x560b66.posterUrl, _0x560b66.previewUrl, _0x560b66.thumbUrl, _0x560b66.thumbnailUrl, _0x560b66.coverUrl);
}
function resolveVideoResultUrl(_0x1b9839 = {}) {
  if (!isPlainObject(_0x1b9839) || hasError(_0x1b9839)) {
    return "";
  }
  return firstNonEmptyString(resolveCanvasVideoUrl(_0x1b9839), localPathToUrl(_0x1b9839.displayLocalPath), localPathToUrl(_0x1b9839.localPath), _0x1b9839.videoUrl, _0x1b9839.resultUrl, _0x1b9839.src, _0x1b9839.url);
}
function resolveVideoThumbResultUrl(_0x33e9b2 = {}) {
  if (!isPlainObject(_0x33e9b2)) {
    return "";
  }
  return firstNonEmptyString(_0x33e9b2.url, _0x33e9b2.thumbUrl, _0x33e9b2.posterUrl, localPathToUrl(_0x33e9b2.thumbLocalPath), localPathToUrl(_0x33e9b2.posterLocalPath), localPathToUrl(_0x33e9b2.localPath));
}
export function resolvePresetDefaultCoverCandidate(_0x342284 = {}) {
  if (!isPlainObject(_0x342284)) {
    return {
      coverUrl: "",
      videoUrl: ""
    };
  }
  const text = normalizeText(_0x342284.type);
  if (text === "ai-image") {
    const _0x26cb52 = Array.isArray(_0x342284.images) ? _0x342284.images : [];
    if (_0x26cb52.length > 0) {
      const successfulItem = pickSuccessfulItem(_0x26cb52, _0x342284.mainImageIndex, resolveImageCoverUrl);
      return {
        coverUrl: resolveImageCoverUrl(successfulItem),
        videoUrl: ""
      };
    }
    return {
      coverUrl: resolveImageCoverUrl(_0x342284),
      videoUrl: ""
    };
  }
  if (text === "ai-video") {
    const _0x232c30 = Array.isArray(_0x342284.videos) ? _0x342284.videos : [];
    if (_0x232c30.length > 0) {
      const successfulItem = pickSuccessfulItem(_0x232c30, _0x342284.mainVideoIndex, _0x5f1d38 => resolveVideoCoverUrl(_0x5f1d38) || resolveVideoResultUrl(_0x5f1d38));
      const videoCoverUrl = resolveVideoCoverUrl(successfulItem);
      return {
        coverUrl: videoCoverUrl,
        videoUrl: videoCoverUrl ? "" : resolveVideoResultUrl(successfulItem)
      };
    }
    const videoCoverUrl = resolveVideoCoverUrl(_0x342284);
    return {
      coverUrl: videoCoverUrl,
      videoUrl: videoCoverUrl ? "" : resolveVideoResultUrl(_0x342284)
    };
  }
  return {
    coverUrl: "",
    videoUrl: ""
  };
}
export async function imageUrlToDataUrl(_0x27c2c3, _0x2e98ab = {}) {
  const text = normalizeText(_0x27c2c3);
  if (!text) {
    return "";
  }
  if (IMAGE_DATA_URL_RE.test(text)) {
    return text;
  }
  const _0x21ad23 = typeof _0x2e98ab.getBlob === "function" ? _0x2e98ab.getBlob : _0x55fc4c => get(_0x55fc4c, {
    responseType: "blob",
    provider: "local",
    timeout: 30000
  });
  const _0x435c1a = typeof _0x2e98ab.blobToDataUrl === "function" ? _0x2e98ab.blobToDataUrl : convertImageBlobToDataUrl;
  try {
    const _0x308986 = await _0x21ad23(text);
    const _0x151be8 = await _0x435c1a(_0x308986, text);
    if (IMAGE_DATA_URL_RE.test(_0x151be8)) {
      return _0x151be8;
    } else {
      return "";
    }
  } catch {
    return "";
  }
}
export async function resolvePresetDefaultCoverDataUrl(_0x51fabf = {}, _0x481cd1 = {}) {
  const _0xdbb4e1 = typeof _0x481cd1.loadImageDataUrl === "function" ? _0x481cd1.loadImageDataUrl : _0x2be052 => imageUrlToDataUrl(_0x2be052, _0x481cd1);
  const _0x330958 = typeof _0x481cd1.fetchVideoFirstFrameThumb === "function" ? _0x481cd1.fetchVideoFirstFrameThumb : fetchVideoFirstFrameThumbFromServer;
  try {
    const presetDefaultCoverCandidate = resolvePresetDefaultCoverCandidate(_0x51fabf);
    if (presetDefaultCoverCandidate.coverUrl) {
      const _0x181563 = await _0xdbb4e1(presetDefaultCoverCandidate.coverUrl);
      if (IMAGE_DATA_URL_RE.test(_0x181563)) {
        return _0x181563;
      } else {
        return "";
      }
    }
    if (!presetDefaultCoverCandidate.videoUrl) {
      return "";
    }
    const _0x5e55d1 = await _0x330958(presetDefaultCoverCandidate.videoUrl, {
      nodeId: normalizeText(_0x51fabf?.id)
    });
    const videoThumbResultUrl = resolveVideoThumbResultUrl(_0x5e55d1);
    if (!videoThumbResultUrl) {
      return "";
    }
    const _0x42b74b = await _0xdbb4e1(videoThumbResultUrl);
    if (IMAGE_DATA_URL_RE.test(_0x42b74b)) {
      return _0x42b74b;
    } else {
      return "";
    }
  } catch {
    return "";
  }
}
