import * as ThreeRuntime from "./threeRuntime.js";
import { fetchRemoteBlob } from "../../../api/projectsV2Api.js";
const PANORAMA_TEXTURE_FETCH_TIMEOUT_MS = 15000;
function createAbortError() {
  if (typeof DOMException === "function") {
    return new DOMException("Panorama texture load aborted", "AbortError");
  }
  const error = new Error("Panorama texture load aborted");
  error.name = "AbortError";
  return error;
}
function isUsableBlob(response_2d7a93) {
  return Boolean(response_2d7a93 && typeof response_2d7a93.arrayBuffer === "function");
}
function createTextureFromImageBitmap(node) {
  const _0x3570fc = Number(node?.width) || 0;
  const _0x245f4d = Number(node?.height) || 0;
  if (_0x3570fc <= 0 || _0x245f4d <= 0) {
    node?.close?.();
    return null;
  }
  const texture = new ThreeRuntime.Texture(node);
  texture.flipY = false;
  let _0x1766b5 = false;
  const _0x2761f9 = () => {
    if (_0x1766b5) {
      return;
    }
    _0x1766b5 = true;
    texture.removeEventListener?.("dispose", _0x2761f9);
    node?.close?.();
  };
  texture.addEventListener?.("dispose", _0x2761f9);
  return texture;
}
function loadTextureWithTextureLoader(_0x2a2329, _0x204afa, _0x21d481) {
  if (!_0x204afa || typeof _0x204afa.load !== "function") {
    return Promise.reject(new Error("Panorama texture loader is unavailable"));
  }
  if (_0x21d481?.aborted) {
    return Promise.reject(createAbortError());
  }
  return new Promise((_0x1b469f, _0x27e189) => {
    let _0x14df6b = false;
    const _0x40eb7e = () => _0x21d481?.removeEventListener?.("abort", _0x3ee5);
    const _0x21e7e6 = _0xed9b59 => {
      if (_0x14df6b) {
        _0xed9b59?.dispose?.();
        return;
      }
      _0x14df6b = true;
      _0x40eb7e();
      _0x1b469f(_0xed9b59);
    };
    const _0x7cd571 = _0x536a70 => {
      if (_0x14df6b) {
        return;
      }
      _0x14df6b = true;
      _0x40eb7e();
      _0x27e189(_0x536a70 instanceof Error ? _0x536a70 : new Error("Panorama texture load failed"));
    };
    const _0x3ee5 = () => _0x7cd571(createAbortError());
    _0x21d481?.addEventListener?.("abort", _0x3ee5, {
      once: true
    });
    try {
      _0x204afa.load(_0x2a2329, _0x21e7e6, undefined, _0x7cd571);
    } catch (error_163631) {
      _0x7cd571(error_163631);
    }
  });
}
export async function loadPanoramaTextureSource(_0x4da187, {
  signal: _0x5892ee,
  fetchBlobImpl = fetchRemoteBlob,
  createImageBitmapImpl = globalThis.createImageBitmap,
  textureLoader: _0x4a610a,
  timeout = PANORAMA_TEXTURE_FETCH_TIMEOUT_MS
} = {}) {
  const _0x5a6fa4 = String(_0x4da187 || "").trim();
  if (!_0x5a6fa4) {
    throw new Error("Panorama texture URL is empty");
  }
  if (_0x5892ee?.aborted) {
    throw createAbortError();
  }
  let _0x2383ef = null;
  if (typeof fetchBlobImpl === "function" && typeof createImageBitmapImpl === "function") {
    let _0x263d5e = null;
    try {
      const blobImpl = await fetchBlobImpl(_0x5a6fa4, {
        signal: _0x5892ee,
        timeout: timeout
      });
      if (_0x5892ee?.aborted) {
        throw createAbortError();
      }
      if (!isUsableBlob(blobImpl)) {
        throw new Error("Panorama texture response is empty");
      }
      _0x263d5e = await createImageBitmapImpl(blobImpl, {
        imageOrientation: "flipY"
      });
      if (_0x5892ee?.aborted) {
        throw createAbortError();
      }
      const textureFromImageBitmap = createTextureFromImageBitmap(_0x263d5e);
      if (!textureFromImageBitmap) {
        throw new Error("Panorama texture bitmap is invalid");
      }
      _0x263d5e = null;
      return textureFromImageBitmap;
    } catch (error_3a3eb2) {
      _0x263d5e?.close?.();
      if (_0x5892ee?.aborted) {
        throw createAbortError();
      }
      _0x2383ef = error_3a3eb2;
    }
  }
  try {
    return await loadTextureWithTextureLoader(_0x5a6fa4, _0x4a610a, _0x5892ee);
  } catch (error_36d213) {
    throw _0x2383ef || error_36d213;
  }
}
export function configureInsideSpherePanoramaTexture(_0x1cd7a0, _0x2d6d21, {
  isPreview = false
} = {}) {
  if (!_0x1cd7a0) {
    return;
  }
  _0x1cd7a0.colorSpace = ThreeRuntime.SRGBColorSpace;
  _0x1cd7a0.minFilter = isPreview ? ThreeRuntime.LinearFilter : ThreeRuntime.LinearMipmapLinearFilter;
  _0x1cd7a0.magFilter = ThreeRuntime.LinearFilter;
  _0x1cd7a0.generateMipmaps = !isPreview;
  _0x1cd7a0.anisotropy = isPreview ? 1 : Math.min(8, _0x2d6d21?.capabilities?.getMaxAnisotropy?.() || 1);
  _0x1cd7a0.repeat.set(-1, 1);
  _0x1cd7a0.offset.set(1, 0);
  _0x1cd7a0.needsUpdate = true;
}
