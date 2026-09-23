function isBlobLike(response_12a6cc) {
  return !!response_12a6cc && typeof response_12a6cc.arrayBuffer === "function";
}
function normalizeImageMimeType(_0x4ee721) {
  const _0x28bd43 = String(_0x4ee721 || "").split(";")[0].trim().toLowerCase();
  if (!_0x28bd43.startsWith("image/")) {
    return "";
  }
  return _0x28bd43;
}
function inferImageMimeTypeFromUrl(_0x2d3e4c) {
  const _0x2630bb = String(_0x2d3e4c || "").trim();
  if (!_0x2630bb) {
    return "";
  }
  const _0x1c9e7d = _0x2630bb.match(/^data:([^;,]+)/i);
  const imageMimeType = normalizeImageMimeType(_0x1c9e7d?.[1] || "");
  if (imageMimeType) {
    return imageMimeType;
  }
  const _0x52abba = _0x2630bb.toLowerCase().split("#")[0].split("?")[0];
  if (_0x52abba.endsWith(".png")) {
    return "image/png";
  }
  if (_0x52abba.endsWith(".jpg") || _0x52abba.endsWith(".jpeg")) {
    return "image/jpeg";
  }
  if (_0x52abba.endsWith(".webp")) {
    return "image/webp";
  }
  if (_0x52abba.endsWith(".gif")) {
    return "image/gif";
  }
  if (_0x52abba.endsWith(".bmp")) {
    return "image/bmp";
  }
  if (_0x52abba.endsWith(".avif")) {
    return "image/avif";
  }
  if (_0x52abba.endsWith(".svg")) {
    return "image/svg+xml";
  }
  return "";
}
function resolveImageMimeType(_0x3a11e0, _0x54cb65) {
  return normalizeImageMimeType(_0x3a11e0?.type) || inferImageMimeTypeFromUrl(_0x54cb65);
}
function bytesToBase64(_0x1ecbf1) {
  if (typeof Buffer !== "undefined") {
    return Buffer.from(_0x1ecbf1).toString("base64");
  }
  let _0x1f95bb = "";
  const _0x13f5f2 = 32768;
  for (let _0x1ede5b = 0; _0x1ede5b < _0x1ecbf1.length; _0x1ede5b += _0x13f5f2) {
    _0x1f95bb += String.fromCharCode(..._0x1ecbf1.subarray(_0x1ede5b, _0x1ede5b + _0x13f5f2));
  }
  if (typeof btoa === "function") {
    return btoa(_0x1f95bb);
  } else {
    return "";
  }
}
async function convertImageBlobToDataUrl(response_2431f6, _0x5abb86 = "") {
  if (!isBlobLike(response_2431f6)) {
    return "";
  }
  const uint8Array = new Uint8Array(await response_2431f6.arrayBuffer());
  const _0x125668 = bytesToBase64(uint8Array);
  if (!_0x125668) {
    return "";
  }
  const imageMimeType = resolveImageMimeType(response_2431f6, _0x5abb86) || "image/png";
  return "data:" + imageMimeType + ";base64," + _0x125668;
}
function hasDomCanvasRuntime() {
  return typeof document !== "undefined" && typeof document.createElement === "function" && typeof globalThis?.Image === "function";
}
function loadImage(_0x6cf97f) {
  return new Promise((_0x40a484, _0x457f89) => {
    const Image = globalThis?.Image;
    if (typeof Image !== "function") {
      _0x457f89(new Error("image-not-supported"));
      return;
    }
    const image = new Image();
    if ("crossOrigin" in image) {
      image.crossOrigin = "anonymous";
    }
    image.onload = () => _0x40a484(image);
    image.onerror = () => _0x457f89(new Error("image-load-failed"));
    image.src = _0x6cf97f;
  });
}
function canvasToBlob(_0x5d25f3, _0x351e25 = "image/png") {
  return new Promise(_0x683a58 => {
    if (!_0x5d25f3 || typeof _0x5d25f3.toBlob !== "function") {
      _0x683a58(null);
      return;
    }
    _0x5d25f3.toBlob(_0x4c2e63 => _0x683a58(_0x4c2e63), _0x351e25);
  });
}
async function renderImageElementToPngBlob(node) {
  if (!hasDomCanvasRuntime()) {
    return null;
  }
  const _0x788cc1 = Number(node?.naturalWidth || node?.width || 0);
  const _0xc3947b = Number(node?.naturalHeight || node?.height || 0);
  if (!_0x788cc1 || !_0xc3947b) {
    return null;
  }
  const element = document.createElement("canvas");
  element.width = _0x788cc1;
  element.height = _0xc3947b;
  const context = element.getContext("2d");
  if (!context) {
    return null;
  }
  context.drawImage(node, 0, 0);
  return canvasToBlob(element, "image/png");
}
async function convertImageBlobToPngBlob(_0x230234) {
  if (!isBlobLike(_0x230234)) {
    return null;
  }
  const createImageBitmap = globalThis?.createImageBitmap;
  const OffscreenCanvas = globalThis?.OffscreenCanvas;
  if (typeof createImageBitmap === "function" && typeof OffscreenCanvas === "function") {
    let _0x37d6b8 = null;
    try {
      _0x37d6b8 = await createImageBitmap(_0x230234);
      const _0x31684d = Number(_0x37d6b8?.width || 0);
      const _0x5090d7 = Number(_0x37d6b8?.height || 0);
      if (!_0x31684d || !_0x5090d7) {
        return null;
      }
      const offscreenCanvas = new OffscreenCanvas(_0x31684d, _0x5090d7);
      const context = offscreenCanvas.getContext("2d");
      if (!context) {
        return null;
      }
      context.drawImage(_0x37d6b8, 0, 0);
      if (typeof offscreenCanvas.convertToBlob === "function") {
        return await offscreenCanvas.convertToBlob({
          type: "image/png"
        });
      }
    } catch {} finally {
      _0x37d6b8?.close?.();
    }
  }
  if (!hasDomCanvasRuntime()) {
    return null;
  }
  const URL = globalThis?.URL;
  if (typeof URL?.createObjectURL !== "function") {
    return null;
  }
  const objectURL = URL.createObjectURL(_0x230234);
  try {
    const image = await loadImage(objectURL);
    return await renderImageElementToPngBlob(image);
  } catch {
    return null;
  } finally {
    URL.revokeObjectURL?.(objectURL);
  }
}
async function convertImageUrlToPngBlob(_0x241489) {
  if (!hasDomCanvasRuntime()) {
    return null;
  }
  try {
    const image = await loadImage(_0x241489);
    return await renderImageElementToPngBlob(image);
  } catch {
    return null;
  }
}
export { convertImageBlobToPngBlob, convertImageBlobToDataUrl, convertImageUrlToPngBlob, inferImageMimeTypeFromUrl, isBlobLike, normalizeImageMimeType, resolveImageMimeType };
