export const DEFAULT_STORYBOARD_3D_TEXTURE_MAX_DIMENSION = 4096;
export const DEFAULT_STORYBOARD_3D_TEXTURE_MAX_PIXELS = 16777216;
export const DEFAULT_STORYBOARD_3D_IMAGE_MAX_BYTES = 67108864;
const ownedTextureResources = new WeakMap();
function finitePositiveInteger(_0x506f42, _0x4885c9 = 0) {
  const _0x597643 = Math.floor(Number(_0x506f42));
  if (Number.isFinite(_0x597643) && _0x597643 > 0) {
    return _0x597643;
  } else {
    return _0x4885c9;
  }
}
function createAbortError(_0xbb54d4 = "Texture processing was cancelled") {
  const error = new Error(String(_0xbb54d4?.message || _0xbb54d4 || "Texture processing was cancelled"));
  error.name = "AbortError";
  error.code = "ABORT_ERR";
  return error;
}
function throwIfAborted(_0x56b2d9) {
  if (_0x56b2d9?.aborted) {
    throw createAbortError(_0x56b2d9.reason);
  }
}
function textureSource(_0x410538) {
  return _0x410538?.source?.data ?? _0x410538?.image ?? null;
}
function imageDimensions(node) {
  if (Array.isArray(node)) {
    return node.reduce((node2, _0x484b77) => {
      const _0x3d9d14 = imageDimensions(_0x484b77);
      if (!_0x3d9d14) {
        return node2;
      }
      if (!node2 || _0x3d9d14.width * _0x3d9d14.height > node2.width * node2.height) {
        return _0x3d9d14;
      }
      return node2;
    }, null);
  }
  const _0x264324 = finitePositiveInteger(node?.naturalWidth ?? node?.videoWidth ?? node?.width);
  const _0xac3f0 = finitePositiveInteger(node?.naturalHeight ?? node?.videoHeight ?? node?.height);
  if (_0x264324 && _0xac3f0) {
    return {
      width: _0x264324,
      height: _0xac3f0
    };
  } else {
    return null;
  }
}
function materialTextures(_0xa374b) {
  const set = new Set();
  const weakSet = new WeakSet();
  const _0x5a56eb = (_0x475752, _0x3bb0b4 = 0) => {
    if (!_0x475752 || _0x3bb0b4 > 4) {
      return;
    }
    if (_0x475752.isTexture) {
      set.add(_0x475752);
      return;
    }
    if (_0x475752 instanceof ArrayBuffer || ArrayBuffer.isView(_0x475752)) {
      return;
    }
    if (typeof _0x475752 !== "object" || weakSet.has(_0x475752)) {
      return;
    }
    weakSet.add(_0x475752);
    if (Array.isArray(_0x475752)) {
      _0x475752.forEach(_0x4eba1a => _0x5a56eb(_0x4eba1a, _0x3bb0b4 + 1));
      return;
    }
    Object.values(_0x475752).forEach(_0xc4cd5f => _0x5a56eb(_0xc4cd5f, _0x3bb0b4 + 1));
  };
  _0x5a56eb(_0xa374b);
  return set;
}
function computeTargetSize(_0x2b2d29, _0x25f0a6, _0x300f3f) {
  const _0x1bb568 = Math.min(1, _0x300f3f.maxDimension / _0x2b2d29, _0x300f3f.maxDimension / _0x25f0a6);
  const _0x44f26c = Math.min(1, Math.sqrt(_0x300f3f.maxPixels / (_0x2b2d29 * _0x25f0a6)));
  const _0x4adae7 = Math.min(_0x1bb568, _0x44f26c);
  return {
    width: Math.max(1, Math.floor(_0x2b2d29 * _0x4adae7)),
    height: Math.max(1, Math.floor(_0x25f0a6 * _0x4adae7)),
    scale: _0x4adae7
  };
}
export function resolveStoryboard3DTextureLimits({
  renderer = null,
  policyMaxDimension = DEFAULT_STORYBOARD_3D_TEXTURE_MAX_DIMENSION,
  policyMaxPixels = DEFAULT_STORYBOARD_3D_TEXTURE_MAX_PIXELS
} = {}) {
  const _0x3f7b5f = finitePositiveInteger(renderer?.capabilities?.maxTextureSize);
  const _0x151f05 = finitePositiveInteger(policyMaxDimension, DEFAULT_STORYBOARD_3D_TEXTURE_MAX_DIMENSION);
  return {
    maxDimension: _0x3f7b5f ? Math.min(_0x3f7b5f, _0x151f05) : _0x151f05,
    maxPixels: finitePositiveInteger(policyMaxPixels, DEFAULT_STORYBOARD_3D_TEXTURE_MAX_PIXELS),
    hardwareMaxTextureSize: _0x3f7b5f || null,
    policyMaxDimension: _0x151f05
  };
}
export function inspectStoryboard3DSceneTextures(_0xebaaf2, _0x4fad91 = {}) {
  const storyboard3DTextureLimits = resolveStoryboard3DTextureLimits(_0x4fad91);
  const map = new Map();
  const _0x54dd7c = (_0x16cb4f, _0x200b39) => {
    if (!_0x16cb4f?.isTexture) {
      return;
    }
    if (!map.has(_0x16cb4f)) {
      map.set(_0x16cb4f, []);
    }
    map.get(_0x16cb4f).push(_0x200b39);
  };
  _0x54dd7c(_0xebaaf2?.background, "scene.background");
  _0x54dd7c(_0xebaaf2?.environment, "scene.environment");
  _0xebaaf2?.traverse?.(_0x165570 => {
    const _0x2ec065 = Array.isArray(_0x165570?.material) ? _0x165570.material : [_0x165570?.material];
    _0x2ec065.filter(Boolean).forEach((_0x4a5861, _0x24d1e6) => {
      materialTextures(_0x4a5861).forEach(_0x5b2d5a => _0x54dd7c(_0x5b2d5a, String(_0x165570?.name || _0x165570?.uuid || _0x165570?.type || "object") + ".material[" + _0x24d1e6 + "]"));
    });
  });
  const _0x80bd58 = [...map.entries()].map(([_0x40e2e7, _0x3c5279], _0x593305) => {
    const _0x27467e = textureSource(_0x40e2e7);
    const _0x178e9c = imageDimensions(_0x27467e);
    if (!_0x178e9c) {
      return {
        texture: _0x40e2e7,
        textureIndex: _0x593305,
        references: _0x3c5279,
        width: null,
        height: null,
        pixelCount: null,
        targetWidth: null,
        targetHeight: null,
        action: "warning",
        reasons: ["TEXTURE_DIMENSIONS_UNKNOWN"]
      };
    }
    const targetSize = computeTargetSize(_0x178e9c.width, _0x178e9c.height, storyboard3DTextureLimits);
    const _0x2c1459 = [];
    if (_0x178e9c.width > storyboard3DTextureLimits.maxDimension || _0x178e9c.height > storyboard3DTextureLimits.maxDimension) {
      _0x2c1459.push("TEXTURE_DIMENSION_EXCEEDS_LIMIT");
    }
    if (_0x178e9c.width * _0x178e9c.height > storyboard3DTextureLimits.maxPixels) {
      _0x2c1459.push("TEXTURE_PIXEL_COUNT_EXCEEDS_LIMIT");
    }
    return {
      texture: _0x40e2e7,
      textureIndex: _0x593305,
      references: _0x3c5279,
      width: _0x178e9c.width,
      height: _0x178e9c.height,
      pixelCount: _0x178e9c.width * _0x178e9c.height,
      targetWidth: targetSize.width,
      targetHeight: targetSize.height,
      action: _0x2c1459.length ? "downsample" : "keep",
      reasons: _0x2c1459
    };
  });
  return {
    limits: storyboard3DTextureLimits,
    textures: _0x80bd58,
    total: _0x80bd58.length,
    oversized: _0x80bd58.filter(_0x354dcc => _0x354dcc.action === "downsample").length,
    warnings: _0x80bd58.filter(_0x1094b9 => _0x1094b9.action === "warning").length
  };
}
function closeResource(_0x3a9353) {
  try {
    _0x3a9353?.close?.();
  } catch {}
}
export function releaseStoryboard3DTexturePolicyResource(_0x392e1c) {
  const _0x351907 = ownedTextureResources.get(_0x392e1c);
  if (!_0x351907) {
    return false;
  }
  ownedTextureResources.delete(_0x392e1c);
  _0x392e1c?.removeEventListener?.("dispose", _0x351907.onDispose);
  closeResource(_0x351907.resource);
  return true;
}
function ownTextureResource(_0x8a0c46, _0x3ff4da) {
  releaseStoryboard3DTexturePolicyResource(_0x8a0c46);
  const _0x20571f = () => releaseStoryboard3DTexturePolicyResource(_0x8a0c46);
  ownedTextureResources.set(_0x8a0c46, {
    resource: _0x3ff4da,
    onDispose: _0x20571f
  });
  _0x8a0c46?.addEventListener?.("dispose", _0x20571f);
}
function defaultCreateCanvas(_0xb9d43, _0x3f93fa, {
  OffscreenCanvasConstructor = globalThis.OffscreenCanvas,
  documentObject = globalThis.document
} = {}) {
  if (typeof OffscreenCanvasConstructor === "function") {
    return new OffscreenCanvasConstructor(_0xb9d43, _0x3f93fa);
  }
  const _0x3f1b11 = documentObject?.createElement?.("canvas");
  if (!_0x3f1b11) {
    return null;
  }
  _0x3f1b11.width = _0xb9d43;
  _0x3f1b11.height = _0x3f93fa;
  return _0x3f1b11;
}
async function createDownsampledSource(_0x33a869, _0x51a118, _0x40ba40, {
  signal: _0x5807f3,
  createImageBitmapFn = globalThis.createImageBitmap,
  createCanvas: _0x9175d6,
  OffscreenCanvasConstructor: _0x471ebe,
  documentObject: _0x4b5880
} = {}) {
  const _0x4c1c7c = [];
  if (typeof createImageBitmapFn === "function") {
    try {
      const imageBitmapFn = await createImageBitmapFn(_0x33a869, {
        resizeWidth: _0x51a118,
        resizeHeight: _0x40ba40,
        resizeQuality: "high"
      });
      if (_0x5807f3?.aborted) {
        closeResource(imageBitmapFn);
        throw createAbortError(_0x5807f3.reason);
      }
      return {
        source: imageBitmapFn,
        ownedResource: imageBitmapFn,
        method: "createImageBitmap"
      };
    } catch (error_2df075) {
      if (error_2df075?.name === "AbortError") {
        throw error_2df075;
      }
      _0x4c1c7c.push(error_2df075);
    }
  }
  throwIfAborted(_0x5807f3);
  try {
    const _0x2966f1 = typeof _0x9175d6 === "function" ? await _0x9175d6(_0x51a118, _0x40ba40) : defaultCreateCanvas(_0x51a118, _0x40ba40, {
      OffscreenCanvasConstructor: _0x471ebe,
      documentObject: _0x4b5880
    });
    if (!_0x2966f1) {
      throw new Error("Canvas creation is unavailable");
    }
    _0x2966f1.width = _0x51a118;
    _0x2966f1.height = _0x40ba40;
    const _0x1b94fb = _0x2966f1.getContext?.("2d", {
      alpha: true
    });
    if (!_0x1b94fb?.drawImage) {
      throw new Error("A drawable 2D canvas context is unavailable");
    }
    _0x1b94fb.drawImage(_0x33a869, 0, 0, _0x51a118, _0x40ba40);
    throwIfAborted(_0x5807f3);
    if (typeof _0x2966f1.transferToImageBitmap === "function") {
      const _0x505b90 = _0x2966f1.transferToImageBitmap();
      if (_0x5807f3?.aborted) {
        closeResource(_0x505b90);
        throw createAbortError(_0x5807f3.reason);
      }
      return {
        source: _0x505b90,
        ownedResource: _0x505b90,
        method: "offscreen-canvas"
      };
    }
    return {
      source: _0x2966f1,
      ownedResource: null,
      method: "canvas"
    };
  } catch (error_30833) {
    if (error_30833?.name === "AbortError") {
      throw error_30833;
    }
    _0x4c1c7c.push(error_30833);
  }
  const error = new Error("Texture cannot be downsampled in this runtime.");
  error.code = "TEXTURE_DOWNSAMPLE_UNAVAILABLE";
  error.causes = _0x4c1c7c;
  throw error;
}
export async function downsampleStoryboard3DTexture(_0x3f778d, {
  width: _0xa59772,
  height: _0x3f9de4,
  signal: _0x12309f,
  ..._0x4cc8d7
} = {}) {
  if (!_0x3f778d?.isTexture) {
    throw new TypeError("A Three.js texture is required.");
  }
  const _0x4034c3 = textureSource(_0x3f778d);
  if (!_0x4034c3 || Array.isArray(_0x4034c3) || _0x3f778d.isCompressedTexture || _0x3f778d.isDataTexture) {
    const error = new Error("Texture source is not a drawable 2D image.");
    error.code = "TEXTURE_DOWNSAMPLE_UNAVAILABLE";
    throw error;
  }
  const _0x1a8960 = finitePositiveInteger(_0xa59772);
  const _0x483d0b = finitePositiveInteger(_0x3f9de4);
  if (!_0x1a8960 || !_0x483d0b) {
    throw new TypeError("Positive target dimensions are required.");
  }
  throwIfAborted(_0x12309f);
  const _0x2b15fd = {
    colorSpace: _0x3f778d.colorSpace,
    flipY: _0x3f778d.flipY
  };
  const downsampledSource = await createDownsampledSource(_0x4034c3, _0x1a8960, _0x483d0b, {
    signal: _0x12309f,
    ..._0x4cc8d7
  });
  if (_0x12309f?.aborted) {
    closeResource(downsampledSource.ownedResource);
    throw createAbortError(_0x12309f.reason);
  }
  try {
    _0x3f778d.image = downsampledSource.source;
    _0x3f778d.colorSpace = _0x2b15fd.colorSpace;
    _0x3f778d.flipY = _0x2b15fd.flipY;
    _0x3f778d.needsUpdate = true;
  } catch (error_37843d) {
    try {
      _0x3f778d.image = _0x4034c3;
      _0x3f778d.colorSpace = _0x2b15fd.colorSpace;
      _0x3f778d.flipY = _0x2b15fd.flipY;
    } catch {}
    closeResource(downsampledSource.ownedResource);
    throw error_37843d;
  }
  if (downsampledSource.ownedResource) {
    ownTextureResource(_0x3f778d, downsampledSource.ownedResource);
  } else {
    releaseStoryboard3DTexturePolicyResource(_0x3f778d);
  }
  return {
    texture: _0x3f778d,
    width: _0x1a8960,
    height: _0x483d0b,
    method: downsampledSource.method
  };
}
export async function applyStoryboard3DTexturePolicy(_0x5331aa, {
  signal: _0x3dadc7,
  onProgress: _0x5f1a1b,
  ..._0x523324
} = {}) {
  throwIfAborted(_0x3dadc7);
  const _0x228852 = inspectStoryboard3DSceneTextures(_0x5331aa, _0x523324);
  const _0x4bd55b = [];
  const _0x468868 = _0x228852.textures.filter(_0x97f14c => _0x97f14c.action === "warning").map(_0x89dd21 => ({
    code: _0x89dd21.reasons[0],
    texture: _0x89dd21.texture,
    references: _0x89dd21.references,
    message: "Texture dimensions could not be determined; the texture was kept unchanged."
  }));
  const _0x400ac3 = _0x228852.textures.filter(_0xb92078 => _0xb92078.action === "downsample");
  for (let _0x1a8f07 = 0; _0x1a8f07 < _0x400ac3.length; _0x1a8f07 += 1) {
    throwIfAborted(_0x3dadc7);
    const _0x7c2fff = _0x400ac3[_0x1a8f07];
    try {
      const _0x595dda = await downsampleStoryboard3DTexture(_0x7c2fff.texture, {
        width: _0x7c2fff.targetWidth,
        height: _0x7c2fff.targetHeight,
        signal: _0x3dadc7,
        ..._0x523324
      });
      _0x4bd55b.push({
        ..._0x7c2fff,
        method: _0x595dda.method
      });
    } catch (error_10fa4f) {
      if (error_10fa4f?.name === "AbortError") {
        throw error_10fa4f;
      }
      _0x468868.push({
        code: error_10fa4f?.code || "TEXTURE_DOWNSAMPLE_FAILED",
        texture: _0x7c2fff.texture,
        references: _0x7c2fff.references,
        message: "Texture " + _0x7c2fff.width + "x" + _0x7c2fff.height + " exceeds the " + _0x228852.limits.maxDimension + "px / " + _0x228852.limits.maxPixels + " pixel policy but could not be downsampled.",
        cause: error_10fa4f
      });
    }
    _0x5f1a1b?.({
      completed: _0x1a8f07 + 1,
      total: _0x400ac3.length,
      progress: _0x400ac3.length ? (_0x1a8f07 + 1) / _0x400ac3.length : 1
    });
  }
  return {
    inspection: _0x228852,
    optimized: _0x4bd55b,
    warnings: _0x468868,
    disposeOwnedResources() {
      _0x4bd55b.forEach(_0x3121e3 => releaseStoryboard3DTexturePolicyResource(_0x3121e3.texture));
    }
  };
}
export function validateStoryboard3DImageFile(_0x418c93, {
  maxBytes = DEFAULT_STORYBOARD_3D_IMAGE_MAX_BYTES
} = {}) {
  const _0x436189 = [];
  const _0x4e5499 = String(_0x418c93?.type || "").trim().toLowerCase();
  const _0x2b840f = Number(_0x418c93?.size);
  if (!String(_0x418c93?.name || "").trim()) {
    _0x436189.push({
      code: "IMAGE_FILE_NAME_REQUIRED",
      message: "Image file name is required."
    });
  }
  if (!_0x4e5499.startsWith("image/")) {
    _0x436189.push({
      code: "IMAGE_FILE_TYPE_INVALID",
      message: "The selected file is not an image."
    });
  }
  if (!Number.isFinite(_0x2b840f) || _0x2b840f <= 0) {
    _0x436189.push({
      code: "IMAGE_FILE_EMPTY",
      message: "The image file is empty."
    });
  }
  if (Number.isFinite(_0x2b840f) && _0x2b840f > maxBytes) {
    _0x436189.push({
      code: "IMAGE_FILE_TOO_LARGE",
      message: "The image file exceeds " + Math.round(maxBytes / 1024 / 1024) + " MB."
    });
  }
  return {
    ok: _0x436189.length === 0,
    errors: _0x436189
  };
}
async function defaultDecodeImageDimensions(_0x404181, {
  createImageBitmapFn = globalThis.createImageBitmap,
  signal: _0x25eea5
} = {}) {
  if (typeof createImageBitmapFn !== "function") {
    const error = new Error("Image dimension decoding is unavailable.");
    error.code = "IMAGE_DIMENSION_DECODER_UNAVAILABLE";
    throw error;
  }
  throwIfAborted(_0x25eea5);
  const imageBitmapFn = await createImageBitmapFn(_0x404181);
  try {
    throwIfAborted(_0x25eea5);
    const _0x43c963 = imageDimensions(imageBitmapFn);
    if (!_0x43c963) {
      throw new Error("Decoded image dimensions are unavailable.");
    }
    return _0x43c963;
  } finally {
    closeResource(imageBitmapFn);
  }
}
export async function preflightStoryboard3DImageFile(_0x45c75e, {
  renderer = null,
  maxBytes = DEFAULT_STORYBOARD_3D_IMAGE_MAX_BYTES,
  signal: _0x20f859,
  createImageBitmapFn = globalThis.createImageBitmap,
  decodeImageDimensions = defaultDecodeImageDimensions,
  ..._0x389940
} = {}) {
  throwIfAborted(_0x20f859);
  const response_55ee44 = validateStoryboard3DImageFile(_0x45c75e, {
    maxBytes: maxBytes
  });
  const storyboard3DTextureLimits = resolveStoryboard3DTextureLimits({
    renderer: renderer,
    ..._0x389940
  });
  if (!response_55ee44.ok) {
    return {
      ok: false,
      action: "reject",
      errors: response_55ee44.errors,
      warnings: [],
      width: null,
      height: null,
      targetWidth: null,
      targetHeight: null,
      limits: storyboard3DTextureLimits
    };
  }
  try {
    const _0x136d3f = await decodeImageDimensions(_0x45c75e, {
      signal: _0x20f859,
      createImageBitmapFn: createImageBitmapFn
    });
    throwIfAborted(_0x20f859);
    const _0x34399e = finitePositiveInteger(_0x136d3f?.width);
    const _0x2e19a6 = finitePositiveInteger(_0x136d3f?.height);
    if (!_0x34399e || !_0x2e19a6) {
      throw new Error("Image dimensions are invalid.");
    }
    const targetSize = computeTargetSize(_0x34399e, _0x2e19a6, storyboard3DTextureLimits);
    const _0x1e4840 = targetSize.width !== _0x34399e || targetSize.height !== _0x2e19a6;
    return {
      ok: true,
      action: _0x1e4840 ? "downsample" : "accept",
      errors: [],
      warnings: _0x1e4840 ? [{
        code: "IMAGE_PIXELS_EXCEED_LIMIT",
        message: "Image " + _0x34399e + "x" + _0x2e19a6 + " should be downsampled to " + targetSize.width + "x" + targetSize.height + "."
      }] : [],
      width: _0x34399e,
      height: _0x2e19a6,
      targetWidth: targetSize.width,
      targetHeight: targetSize.height,
      limits: storyboard3DTextureLimits
    };
  } catch (error_179d7e) {
    if (error_179d7e?.name === "AbortError") {
      throw error_179d7e;
    }
    return {
      ok: true,
      action: "accept-with-warning",
      errors: [],
      warnings: [{
        code: error_179d7e?.code || "IMAGE_DIMENSION_READ_FAILED",
        message: "Image pixel dimensions could not be checked before upload.",
        cause: error_179d7e
      }],
      width: null,
      height: null,
      targetWidth: null,
      targetHeight: null,
      limits: storyboard3DTextureLimits
    };
  }
}
