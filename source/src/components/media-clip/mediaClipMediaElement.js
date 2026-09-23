import { attachMediaElementPlaybackSource } from "../../services/desktopMediaBlobSource.js";
import { firstNonEmpty, normalizeText } from "./mediaClipUtils.js";
export function isRenderableUrl(_0x24868d) {
  const text = normalizeText(_0x24868d);
  return /^(?:https?:|data:|blob:|aic-local-preview:|\/)/i.test(text);
}
export function isUsableMediaElement(element_2dd337) {
  if (!element_2dd337) {
    return false;
  }
  try {
    const computedStyle = window.getComputedStyle(element_2dd337);
    if (computedStyle.display === "none" || computedStyle.visibility === "hidden") {
      return false;
    }
    const _0x4996eb = Number(computedStyle.opacity);
    if (Number.isFinite(_0x4996eb) && _0x4996eb <= 0) {
      return false;
    }
    const boundingClientRect = element_2dd337.getBoundingClientRect();
    if (!boundingClientRect.width || !boundingClientRect.height) {
      return false;
    }
  } catch {}
  return true;
}
export function disposeMediaElement(element_2a6daa) {
  if (!element_2a6daa) {
    return;
  }
  try {
    element_2a6daa.pause?.();
  } catch {}
  try {
    element_2a6daa.removeAttribute?.("src");
    element_2a6daa.load?.();
  } catch {}
}
export function setMediaElementSource(_0x286d1e, _0x4a0979, {
  attachSource = attachMediaElementPlaybackSource
} = {}) {
  if (!_0x286d1e) {
    return false;
  }
  const text = normalizeText(_0x4a0979);
  const _0x1ed01c = firstNonEmpty(_0x286d1e.__mediaClipRequestedSourceUrl, _0x286d1e.dataset?.desktopMediaSourceUrl, _0x286d1e.dataset?.mediaClipSourceUrl, _0x286d1e.getAttribute?.("src"), _0x286d1e.currentSrc, _0x286d1e.src);
  if (!text) {
    if (_0x1ed01c) {
      disposeMediaElement(_0x286d1e);
    }
    _0x286d1e.__mediaClipRequestedSourceUrl = "";
    if (_0x286d1e.dataset) {
      delete _0x286d1e.dataset.desktopMediaSourceUrl;
      delete _0x286d1e.dataset.mediaClipSourceUrl;
    }
    return false;
  }
  if (_0x1ed01c === text) {
    return false;
  }
  try {
    _0x286d1e.pause?.();
  } catch {}
  _0x286d1e.__mediaClipRequestedSourceUrl = text;
  if (_0x286d1e.dataset) {
    _0x286d1e.dataset.mediaClipSourceUrl = text;
  }
  const _0xe49c81 = () => normalizeText(_0x286d1e.__mediaClipRequestedSourceUrl) === text;
  const _0x45281a = attachSource(_0x286d1e, text, {
    preload: _0x286d1e.preload || "auto",
    shouldAssign: _0xe49c81
  }).catch(() => {
    if (_0xe49c81() && !firstNonEmpty(_0x286d1e.getAttribute?.("src"), _0x286d1e.currentSrc, _0x286d1e.src)) {
      _0x286d1e.src = text;
      try {
        _0x286d1e.load?.();
      } catch {}
    }
    return firstNonEmpty(_0x286d1e.getAttribute?.("src"), _0x286d1e.currentSrc, _0x286d1e.src);
  });
  _0x286d1e.__mediaClipSourcePromise = _0x45281a;
  _0x45281a.finally(() => {
    if (_0x286d1e.__mediaClipSourcePromise === _0x45281a) {
      _0x286d1e.__mediaClipSourcePromise = null;
    }
  });
  return true;
}
