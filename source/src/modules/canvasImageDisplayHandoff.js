const HANDOFF_CLASS = "is-canvas-image-handoff";
const HANDOFF_FALLBACK_PROPERTY = "--canvas-image-handoff-fallback";
const HANDOFF_FALLBACK_POSITION_PROPERTY = "--canvas-image-handoff-fallback-position";
const HANDOFF_FALLBACK_SIZE_PROPERTY = "--canvas-image-handoff-fallback-size";
const handoffByImage = new WeakMap();
function readImageSource(_0x20fe49) {
  return String(_0x20fe49?.getAttribute?.("src") || _0x20fe49?.currentSrc || _0x20fe49?.src || "").trim();
}
function isImagePaintReady(_0x2d7c86) {
  return _0x2d7c86?.complete === true && !!(Number(_0x2d7c86?.naturalWidth || 0) > 0);
}
function hasPaintedImageSource(_0x27cf4b, _0x1869d8) {
  return !!_0x1869d8 && _0x27cf4b?.style?.display !== "none" && _0x27cf4b?.complete !== false && (_0x27cf4b?.naturalWidth === undefined || !!(Number(_0x27cf4b.naturalWidth || 0) > 0));
}
function readFallbackLayout(_0x365b7e) {
  let _0x266b5e = null;
  if (typeof globalThis.getComputedStyle === "function") {
    try {
      _0x266b5e = globalThis.getComputedStyle(_0x365b7e);
    } catch {}
  }
  const _0xb7b98 = String(_0x365b7e?.style?.objectFit || _0x266b5e?.objectFit || "cover").trim();
  const _0x2b9895 = String(_0x365b7e?.style?.objectPosition || _0x266b5e?.objectPosition || "center").trim();
  const _0x5afcc3 = _0xb7b98 === "contain" || _0xb7b98 === "scale-down" ? "contain" : _0xb7b98 === "fill" ? "100% 100%" : _0xb7b98 === "none" ? "auto" : "cover";
  return {
    position: _0x2b9895 || "center",
    size: _0x5afcc3
  };
}
function removeStateListeners(element_132b2b, _0x47f9d7) {
  if (!_0x47f9d7 || typeof element_132b2b?.removeEventListener !== "function") {
    return;
  }
  element_132b2b.removeEventListener("load", _0x47f9d7.onLoad);
  element_132b2b.removeEventListener("error", _0x47f9d7.onError);
}
function clearFallbackStyle(_0x1250da) {
  _0x1250da?.classList?.remove?.(HANDOFF_CLASS);
  _0x1250da?.style?.removeProperty?.(HANDOFF_FALLBACK_PROPERTY);
  _0x1250da?.style?.removeProperty?.(HANDOFF_FALLBACK_POSITION_PROPERTY);
  _0x1250da?.style?.removeProperty?.(HANDOFF_FALLBACK_SIZE_PROPERTY);
}
function releaseFallbackCallbacks(_0x43eaf0) {
  if (!_0x43eaf0?.fallbackReleaseCallbacks?.size) {
    return;
  }
  const _0x1a6150 = [..._0x43eaf0.fallbackReleaseCallbacks];
  _0x43eaf0.fallbackReleaseCallbacks.clear();
  for (const _0x58f426 of _0x1a6150) {
    try {
      _0x58f426(_0x43eaf0.fallbackSource);
    } catch {}
  }
}
function finishHandoff(_0x519e85, _0x23b142, _0x66b0f5 = {}) {
  if (!_0x519e85 || handoffByImage.get(_0x519e85) !== _0x23b142) {
    return false;
  }
  removeStateListeners(_0x519e85, _0x23b142);
  handoffByImage.delete(_0x519e85);
  clearFallbackStyle(_0x519e85);
  if (_0x66b0f5.releaseFallback !== false) {
    releaseFallbackCallbacks(_0x23b142);
  } else {
    _0x23b142.fallbackReleaseCallbacks?.clear?.();
  }
  return true;
}
function schedulePaintedHandoffFinish(_0x476e31, _0x55e1f4) {
  if (!_0x476e31 || handoffByImage.get(_0x476e31) !== _0x55e1f4 || readImageSource(_0x476e31) !== _0x55e1f4.targetSource || _0x55e1f4.finishScheduled) {
    return;
  }
  _0x55e1f4.finishScheduled = true;
  const _0x3baa04 = typeof _0x476e31.decode === "function" ? Promise.resolve().then(() => _0x476e31.decode()).catch(() => {}) : Promise.resolve();
  _0x3baa04.then(() => {
    if (handoffByImage.get(_0x476e31) !== _0x55e1f4 || readImageSource(_0x476e31) !== _0x55e1f4.targetSource) {
      return;
    }
    if (!isImagePaintReady(_0x476e31)) {
      _0x55e1f4.finishScheduled = false;
      return;
    }
    finishHandoff(_0x476e31, _0x55e1f4);
  });
}
function restoreFallbackAfterError(element_171d07, _0x5d3659) {
  if (!element_171d07 || handoffByImage.get(element_171d07) !== _0x5d3659 || readImageSource(element_171d07) !== _0x5d3659.targetSource) {
    return;
  }
  removeStateListeners(element_171d07, _0x5d3659);
  _0x5d3659.finishScheduled = false;
  if (!_0x5d3659.fallbackSource) {
    finishHandoff(element_171d07, _0x5d3659);
    return;
  }
  if (element_171d07.dataset) {
    if (_0x5d3659.fallbackLod) {
      element_171d07.dataset.lodSrc = _0x5d3659.fallbackLod;
    } else {
      delete element_171d07.dataset.lodSrc;
    }
  }
  _0x5d3659.targetSource = _0x5d3659.fallbackSource;
  const _0x1b1d74 = () => {
    if (handoffByImage.get(element_171d07) !== _0x5d3659) {
      return;
    }
    removeStateListeners(element_171d07, _0x5d3659);
    _0x5d3659.finishScheduled = false;
    _0x5d3659.restoredFallback = true;
    clearFallbackStyle(element_171d07);
  };
  _0x5d3659.onLoad = _0x1b1d74;
  _0x5d3659.onError = () => finishHandoff(element_171d07, _0x5d3659, {
    releaseFallback: false
  });
  element_171d07.addEventListener?.("load", _0x5d3659.onLoad, {
    once: true
  });
  element_171d07.addEventListener?.("error", _0x5d3659.onError, {
    once: true
  });
  element_171d07.src = _0x5d3659.fallbackSource;
  if (isImagePaintReady(element_171d07)) {
    _0x1b1d74();
  }
}
export function deferCanvasImageDisplayFallbackRelease(_0x1dfacd, _0x37fa55, _0x500ceb) {
  const _0x57a6fc = String(_0x37fa55 || "").trim();
  const _0x56894e = _0x1dfacd ? handoffByImage.get(_0x1dfacd) : null;
  if (!_0x57a6fc || !_0x56894e || _0x56894e.fallbackSource !== _0x57a6fc || typeof _0x500ceb !== "function") {
    return false;
  }
  _0x56894e.fallbackReleaseCallbacks.add(_0x500ceb);
  return true;
}
export function clearCanvasImageDisplayHandoff(_0x438e46) {
  if (!_0x438e46) {
    return false;
  }
  const _0x4a225c = handoffByImage.get(_0x438e46);
  if (_0x4a225c) {
    return finishHandoff(_0x438e46, _0x4a225c);
  }
  clearFallbackStyle(_0x438e46);
  return !!_0x4a225c;
}
export function assignCanvasImageDisplaySource(element_3dedaf, _0xe4c72) {
  const _0x3d3d4a = String(_0xe4c72 || "").trim();
  if (!element_3dedaf || !_0x3d3d4a) {
    return false;
  }
  const imageSource = readImageSource(element_3dedaf);
  const _0x4615b1 = handoffByImage.get(element_3dedaf);
  if (imageSource === _0x3d3d4a && (!_0x4615b1 || _0x4615b1.targetSource === _0x3d3d4a)) {
    return false;
  }
  let _0x20bb2c = "";
  let _0x5de6c7 = "";
  const _0x29c104 = !!_0x4615b1 && imageSource === _0x4615b1.targetSource && !!hasPaintedImageSource(element_3dedaf, imageSource) && !!isImagePaintReady(element_3dedaf);
  if (_0x29c104) {
    _0x20bb2c = imageSource;
    _0x5de6c7 = String(element_3dedaf?.dataset?.lodSrc || "");
  } else if (_0x4615b1?.fallbackSource) {
    _0x20bb2c = _0x4615b1.fallbackSource;
    _0x5de6c7 = _0x4615b1.fallbackLod;
  } else if (hasPaintedImageSource(element_3dedaf, imageSource)) {
    _0x20bb2c = imageSource;
    _0x5de6c7 = String(element_3dedaf?.dataset?.lodSrc || "");
  }
  if (_0x4615b1) {
    removeStateListeners(element_3dedaf, _0x4615b1);
    handoffByImage.delete(element_3dedaf);
  }
  const set = _0x4615b1?.fallbackSource === _0x20bb2c ? new Set(_0x4615b1.fallbackReleaseCallbacks || []) : new Set();
  if (_0x4615b1?.fallbackReleaseCallbacks?.size && _0x4615b1.fallbackSource !== _0x20bb2c) {
    releaseFallbackCallbacks(_0x4615b1);
  }
  if (!_0x20bb2c) {
    clearFallbackStyle(element_3dedaf);
    element_3dedaf.src = _0x3d3d4a;
    return true;
  }
  const _0x291204 = {
    fallbackSource: _0x20bb2c,
    fallbackLod: _0x5de6c7,
    targetSource: _0x3d3d4a,
    finishScheduled: false,
    fallbackReleaseCallbacks: set,
    onLoad: null,
    onError: null
  };
  _0x291204.onLoad = () => schedulePaintedHandoffFinish(element_3dedaf, _0x291204);
  _0x291204.onError = () => restoreFallbackAfterError(element_3dedaf, _0x291204);
  handoffByImage.set(element_3dedaf, _0x291204);
  element_3dedaf.style?.setProperty?.(HANDOFF_FALLBACK_PROPERTY, "url(" + JSON.stringify(_0x20bb2c) + ")");
  const fallbackLayout = readFallbackLayout(element_3dedaf);
  element_3dedaf.style?.setProperty?.(HANDOFF_FALLBACK_POSITION_PROPERTY, fallbackLayout.position);
  element_3dedaf.style?.setProperty?.(HANDOFF_FALLBACK_SIZE_PROPERTY, fallbackLayout.size);
  element_3dedaf.classList?.add?.(HANDOFF_CLASS);
  element_3dedaf.addEventListener?.("load", _0x291204.onLoad, {
    once: true
  });
  element_3dedaf.addEventListener?.("error", _0x291204.onError, {
    once: true
  });
  element_3dedaf.src = _0x3d3d4a;
  return true;
}
