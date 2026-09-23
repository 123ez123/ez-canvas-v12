import { resolveCanvasImagePreviewUrl, resolveCanvasImageThumbUrl } from "./canvasMediaLocalService.js";
function pickResultItem(_0x3bbf7d, _0x462604) {
  if (!Array.isArray(_0x3bbf7d) || _0x3bbf7d.length === 0) {
    return null;
  }
  const _0x4426b0 = Number(_0x462604);
  const _0x8fac4e = Number.isFinite(_0x4426b0) ? Math.max(0, Math.trunc(_0x4426b0)) : 0;
  return _0x3bbf7d[Math.min(_0x8fac4e, _0x3bbf7d.length - 1)] || null;
}
function firstNonEmptyUrl(..._0x3e16cd) {
  for (const _0x1739b5 of _0x3e16cd) {
    const _0x1c5b8f = String(_0x1739b5 || "").trim();
    if (_0x1c5b8f) {
      return _0x1c5b8f;
    }
  }
  return "";
}
function normalizeRemoteHttpImageUrl(_0x43ebe5) {
  const _0x5bb41b = String(_0x43ebe5 || "").trim();
  if (!_0x5bb41b) {
    return "";
  }
  try {
    const uRL = new URL(_0x5bb41b);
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
function resolvePendingWebImageUrl(_0x5cd3a9) {
  const remoteHttpImageUrl = normalizeRemoteHttpImageUrl(_0x5cd3a9?.webSourceUrl);
  const remoteHttpImageUrl2 = normalizeRemoteHttpImageUrl(_0x5cd3a9?.capturePreviewUrl);
  if (remoteHttpImageUrl2 && (!remoteHttpImageUrl || remoteHttpImageUrl2 === remoteHttpImageUrl)) {
    return remoteHttpImageUrl2;
  }
  return remoteHttpImageUrl;
}
export function resolveGenerationInputImageUrl(_0x18ec61) {
  if (!_0x18ec61 || typeof _0x18ec61 !== "object") {
    return "";
  }
  if (String(_0x18ec61.type || "") === "ai-image") {
    const resultItem = pickResultItem(_0x18ec61.images, _0x18ec61.mainImageIndex);
    return firstNonEmptyUrl(resolveCanvasImagePreviewUrl(resultItem), resolveCanvasImagePreviewUrl(_0x18ec61), resolveCanvasImageThumbUrl(resultItem), resolveCanvasImageThumbUrl(_0x18ec61), resolvePendingWebImageUrl(resultItem), resolvePendingWebImageUrl(_0x18ec61));
  }
  return firstNonEmptyUrl(resolveCanvasImagePreviewUrl(_0x18ec61), resolveCanvasImageThumbUrl(_0x18ec61), resolvePendingWebImageUrl(_0x18ec61));
}
