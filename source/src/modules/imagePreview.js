import { getImage } from "./storage.js";
import { firstNonEmpty } from "../utils/validators.js";
import { createImageLoadDiagnostics, getImageLoadTiming } from "../services/imageLoadDiagnostics.js";
import { resolveCanvasImageDisplayUrl, resolveCanvasImagePreviewUrl, resolveCanvasImageSourceUrl, resolveCanvasImageThumbUrl } from "../services/canvasMediaLocalService.js";
import { attachMediaElementPlaybackSource, clearDesktopMediaPlaybackSourceMetadata } from "../services/desktopMediaBlobSource.js";
import { acquireLocalVideoPlaybackObjectUrl, releaseLocalVideoPlaybackObjectUrlOwner } from "../services/localVideoPlaybackObjectUrlService.js";
import { claimVideoPlaybackOwnership, detachVideoPlaybackRecovery } from "../components/video-node/mediaPlaybackRecovery.js";
export async function resolveNodeImageOriginalSource(_0x21481f) {
  if (!_0x21481f) {
    return null;
  }
  const _0xeb974b = Array.isArray(_0x21481f.images) ? _0x21481f.images : [];
  const mainImageIndex = _0x21481f.mainImageIndex || 0;
  const _0x56b447 = _0xeb974b[mainImageIndex] || null;
  const _0xa05e56 = firstNonEmpty(_0x56b447?.sourceId, _0x21481f.sourceId);
  if (_0xa05e56) {
    try {
      const image = await getImage(_0xa05e56);
      if (image) {
        return {
          url: URL.createObjectURL(image),
          revokeUrlOnClose: true
        };
      }
    } catch (error_1aa003) {}
  }
  const _0x4b974b = firstNonEmpty(resolveCanvasImageSourceUrl(_0x56b447), resolveCanvasImageSourceUrl(_0x21481f));
  if (_0x4b974b) {
    return {
      url: _0x4b974b,
      revokeUrlOnClose: false
    };
  }
  return null;
}
export async function resolveNodeImagePreviewSource(_0x2728fd) {
  const nodeImageOriginalSource = await resolveNodeImageOriginalSource(_0x2728fd);
  if (nodeImageOriginalSource?.url) {
    return nodeImageOriginalSource;
  }
  const _0x535f71 = Array.isArray(_0x2728fd?.images) ? _0x2728fd.images : [];
  const mainImageIndex = _0x2728fd?.mainImageIndex || 0;
  const _0x3d5fdc = _0x535f71[mainImageIndex] || null;
  const _0x4ba704 = firstNonEmpty(resolveCanvasImagePreviewUrl(_0x3d5fdc), resolveCanvasImagePreviewUrl(_0x2728fd));
  if (_0x4ba704) {
    return {
      url: _0x4ba704,
      revokeUrlOnClose: false
    };
  }
  const _0x22c131 = firstNonEmpty(resolveCanvasImageThumbUrl(_0x3d5fdc), resolveCanvasImageThumbUrl(_0x2728fd));
  if (_0x22c131) {
    return {
      url: _0x22c131,
      revokeUrlOnClose: false
    };
  }
  return null;
}
function markSidebarSubmenuOwner(_0x53c41e, _0xe97573) {
  const _0x51528c = String(_0xe97573 || "").trim();
  if (_0x51528c) {
    _0x53c41e.dataset.sidebarSubmenuOwner = _0x51528c;
  }
}
function collectUniquePreviewUrls(_0x4a5544 = []) {
  const _0xc98c05 = [];
  const set = new Set();
  for (const _0x5d39c4 of _0x4a5544) {
    const _0x40ac91 = String(_0x5d39c4 || "").trim();
    if (!_0x40ac91 || set.has(_0x40ac91)) {
      continue;
    }
    set.add(_0x40ac91);
    _0xc98c05.push(_0x40ac91);
  }
  return _0xc98c05;
}
function resolveImmediateNodeImagePreviewUrls(_0x1efe50, _0x2b3596 = "") {
  const _0xd98cba = Array.isArray(_0x1efe50?.images) ? _0x1efe50.images : [];
  const _0x23cfa2 = Math.max(0, Number(_0x1efe50?.mainImageIndex) || 0);
  const _0x17487b = _0xd98cba[_0x23cfa2] || _0xd98cba[0] || null;
  return collectUniquePreviewUrls([_0x2b3596, resolveCanvasImageDisplayUrl(_0x17487b), resolveCanvasImageDisplayUrl(_0x1efe50), resolveCanvasImagePreviewUrl(_0x17487b), resolveCanvasImagePreviewUrl(_0x1efe50), resolveCanvasImageThumbUrl(_0x17487b), resolveCanvasImageThumbUrl(_0x1efe50)]);
}
const IMAGE_PREVIEW_MIN_SCALE = 0.25;
const IMAGE_PREVIEW_MAX_SCALE = 6;
const IMAGE_PREVIEW_WHEEL_INTENSITY = 0.0015;
let activeImagePreviewClose = null;
let activeVideoPreviewClose = null;
let videoPreviewOwnerSequence = 0;
export function closeActiveImagePreview() {
  if (typeof activeImagePreviewClose !== "function") {
    return false;
  }
  const _0x33aa0c = activeImagePreviewClose;
  _0x33aa0c();
  return true;
}
export function closeActiveVideoPreview() {
  if (typeof activeVideoPreviewClose !== "function") {
    return false;
  }
  const _0x186d44 = activeVideoPreviewClose;
  _0x186d44();
  return true;
}
function clampNumber(_0x2d5ab4, _0x5759f8, _0x355b9f) {
  const _0x259c1f = Number(_0x2d5ab4);
  if (!Number.isFinite(_0x259c1f)) {
    return _0x5759f8;
  }
  return Math.min(_0x355b9f, Math.max(_0x5759f8, _0x259c1f));
}
function stopPreviewEvent(_0x1f9b93) {
  _0x1f9b93?.preventDefault?.();
  _0x1f9b93?.stopPropagation?.();
}
function getOverlayCenterPoint(element_b3dc88) {
  const _0x5ae974 = element_b3dc88.getBoundingClientRect?.();
  if (!_0x5ae974) {
    return {
      x: (globalThis.window?.innerWidth || 0) / 2,
      y: (globalThis.window?.innerHeight || 0) / 2
    };
  }
  return {
    x: _0x5ae974.left + _0x5ae974.width / 2,
    y: _0x5ae974.top + _0x5ae974.height / 2
  };
}
function isPointerInsideElementBounds(element_1c2ac6, event) {
  if (!element_1c2ac6 || !event) {
    return false;
  }
  const _0x440079 = Number(event.clientX);
  const _0xf5816a = Number(event.clientY);
  if (!Number.isFinite(_0x440079) || !Number.isFinite(_0xf5816a)) {
    return event.target === element_1c2ac6;
  }
  const _0x2844fd = element_1c2ac6.getBoundingClientRect?.();
  if (!_0x2844fd) {
    return event.target === element_1c2ac6;
  }
  const _0x4b74bc = Number(_0x2844fd.left);
  const _0x3c16b9 = Number(_0x2844fd.top);
  const _0x2f2eb4 = Number.isFinite(Number(_0x2844fd.right)) ? Number(_0x2844fd.right) : _0x4b74bc + Number(_0x2844fd.width || 0);
  const _0x312871 = Number.isFinite(Number(_0x2844fd.bottom)) ? Number(_0x2844fd.bottom) : _0x3c16b9 + Number(_0x2844fd.height || 0);
  if (!Number.isFinite(_0x4b74bc) || !Number.isFinite(_0x3c16b9) || !Number.isFinite(_0x2f2eb4) || !Number.isFinite(_0x312871) || _0x2f2eb4 <= _0x4b74bc || _0x312871 <= _0x3c16b9) {
    return event.target === element_1c2ac6;
  }
  return _0x440079 >= _0x4b74bc && _0x440079 <= _0x2f2eb4 && _0xf5816a >= _0x3c16b9 && _0xf5816a <= _0x312871;
}
function applyImagePreviewTransform(_0x2f6281, _0x8dc2d5, _0x485854) {
  _0x2f6281.style.setProperty("--image-preview-offset-x", Math.round(_0x485854.offsetX * 100) / 100 + "px");
  _0x2f6281.style.setProperty("--image-preview-offset-y", Math.round(_0x485854.offsetY * 100) / 100 + "px");
  _0x8dc2d5.style.setProperty("--image-preview-scale", String(Math.round(_0x485854.scale * 1000) / 1000));
}
export function openImagePreview(_0xeebe85, _0x6c379b = {}) {
  const _0x534dd7 = _0x6c379b.deferredSource === true;
  if (!_0xeebe85 && !_0x534dd7) {
    return () => {};
  }
  closeActiveVideoPreview();
  closeActiveImagePreview();
  let uniquePreviewUrls = collectUniquePreviewUrls([_0xeebe85, ...(Array.isArray(_0x6c379b.fallbackUrls) ? _0x6c379b.fallbackUrls : [])]);
  const set = new Set();
  if (_0x6c379b.revokeUrlOnClose && _0xeebe85) {
    set.add(_0xeebe85);
  }
  const _0x43f1e2 = {
    scale: 1,
    offsetX: 0,
    offsetY: 0
  };
  let event_38f2ce = null;
  let _0x5e3511 = false;
  const element = document.createElement("div");
  element.className = "v2-image-preview-overlay";
  element.style.zIndex = "99999";
  markSidebarSubmenuOwner(element, _0x6c379b.sidebarSubmenuOwner);
  const element2 = document.createElement("div");
  element2.className = "v2-image-preview-stage";
  const element3 = document.createElement("img");
  element3.className = "v2-image-preview-media";
  element3.alt = _0x6c379b.alt || "Image preview";
  element3.draggable = false;
  let _0x107060 = 0;
  const _0xf7996a = _0x7c9de3 => {
    if (!uniquePreviewUrls[_0x7c9de3]) {
      return false;
    }
    _0x107060 = _0x7c9de3;
    element.classList.add("is-loading");
    element.classList.remove("is-error");
    _0x6c379b.loadDiagnostics?.mark("source-assigned");
    element3.src = uniquePreviewUrls[_0x107060];
    return true;
  };
  const _0x1f623b = () => {
    _0x6c379b.loadDiagnostics?.mark("image-loaded", getImageLoadTiming(element3));
    element.classList.remove("is-loading", "is-error");
    globalThis.window?.requestAnimationFrame?.(() => globalThis.window.requestAnimationFrame(() => {
      if (!_0x5e3511) {
        _0x6c379b.loadDiagnostics?.mark("paint-opportunity");
      }
    }));
  };
  const _0x27197e = () => {
    _0x6c379b.loadDiagnostics?.mark("error");
    const _0x53b4fc = _0x107060 + 1;
    if (_0x53b4fc < uniquePreviewUrls.length) {
      _0xf7996a(_0x53b4fc);
      return;
    }
    element.classList.remove("is-loading");
    element.classList.add("is-error");
  };
  element3.addEventListener("load", _0x1f623b);
  element3.addEventListener("error", _0x27197e);
  if (!_0xf7996a(0)) {
    element.classList.add("is-loading");
  }
  applyImagePreviewTransform(element2, element3, _0x43f1e2);
  const _0x1ab974 = () => {
    globalThis.window?.removeEventListener?.("pointermove", _0x454744, true);
    globalThis.window?.removeEventListener?.("pointerup", _0x33304c, true);
    globalThis.window?.removeEventListener?.("pointercancel", _0x33304c, true);
  };
  const _0x45a69a = () => {
    _0x1ab974();
    element.classList.remove("is-panning");
    event_38f2ce = null;
  };
  const _0x4bff35 = () => {
    if (_0x5e3511) {
      return;
    }
    _0x5e3511 = true;
    _0x6c379b.loadDiagnostics?.finish();
    document.removeEventListener("keydown", _0x5eba15, true);
    _0x45a69a();
    element3.removeEventListener("load", _0x1f623b);
    element3.removeEventListener("error", _0x27197e);
    element.remove();
    for (const _0x5900dd of set) {
      try {
        URL.revokeObjectURL(_0x5900dd);
      } catch (error_402028) {}
    }
    if (activeImagePreviewClose === _0x4bff35) {
      activeImagePreviewClose = null;
    }
  };
  const _0x5eba15 = event => {
    if (event.key === "Escape") {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x4bff35();
    }
  };
  const _0x46c367 = event => {
    stopPreviewEvent(event);
    const scale = _0x43f1e2.scale;
    const _0x396612 = Math.exp(-Number(event.deltaY || 0) * IMAGE_PREVIEW_WHEEL_INTENSITY);
    const _0x5f4e27 = clampNumber(scale * _0x396612, IMAGE_PREVIEW_MIN_SCALE, IMAGE_PREVIEW_MAX_SCALE);
    if (_0x5f4e27 === scale) {
      return;
    }
    const overlayCenterPoint = getOverlayCenterPoint(element);
    const _0x5b7786 = Number(event.clientX || 0) - overlayCenterPoint.x;
    const _0x4cda74 = Number(event.clientY || 0) - overlayCenterPoint.y;
    const _0x14123a = _0x5f4e27 / scale;
    _0x43f1e2.offsetX = _0x5b7786 - (_0x5b7786 - _0x43f1e2.offsetX) * _0x14123a;
    _0x43f1e2.offsetY = _0x4cda74 - (_0x4cda74 - _0x43f1e2.offsetY) * _0x14123a;
    _0x43f1e2.scale = _0x5f4e27;
    applyImagePreviewTransform(element2, element3, _0x43f1e2);
  };
  const _0x44b98d = event => {
    const _0x29b8e6 = Number(event?.button ?? 0);
    const _0xbe8f57 = _0x29b8e6 === 1;
    if (!_0xbe8f57 && _0x29b8e6 !== 0) {
      return;
    }
    if (!_0xbe8f57 && !isPointerInsideElementBounds(element3, event)) {
      return;
    }
    stopPreviewEvent(event);
    _0x45a69a();
    event_38f2ce = {
      pointerId: event.pointerId,
      startX: Number(event.clientX || 0),
      startY: Number(event.clientY || 0),
      offsetX: _0x43f1e2.offsetX,
      offsetY: _0x43f1e2.offsetY
    };
    element.classList.add("is-panning");
    element2.setPointerCapture?.(event.pointerId);
    globalThis.window?.addEventListener?.("pointermove", _0x454744, true);
    globalThis.window?.addEventListener?.("pointerup", _0x33304c, true);
    globalThis.window?.addEventListener?.("pointercancel", _0x33304c, true);
  };
  function _0x454744(event) {
    if (!event_38f2ce) {
      return;
    }
    if (event_38f2ce.pointerId != null && event.pointerId != null && event.pointerId !== event_38f2ce.pointerId) {
      return;
    }
    stopPreviewEvent(event);
    _0x43f1e2.offsetX = event_38f2ce.offsetX + Number(event.clientX || 0) - event_38f2ce.startX;
    _0x43f1e2.offsetY = event_38f2ce.offsetY + Number(event.clientY || 0) - event_38f2ce.startY;
    applyImagePreviewTransform(element2, element3, _0x43f1e2);
  }
  function _0x33304c(event_330c89) {
    if (!event_38f2ce) {
      return;
    }
    if (event_38f2ce.pointerId != null && event_330c89?.pointerId != null && event_330c89.pointerId !== event_38f2ce.pointerId) {
      return;
    }
    stopPreviewEvent(event_330c89);
    try {
      element2.releasePointerCapture?.(event_38f2ce.pointerId);
    } catch (error_3f92ac) {}
    _0x45a69a();
  }
  element.addEventListener("click", event_5f06ba => {
    if (isPointerInsideElementBounds(element3, event_5f06ba)) {
      event_5f06ba.stopPropagation();
      return;
    }
    _0x4bff35();
  });
  element.addEventListener("wheel", _0x46c367, {
    passive: false
  });
  element.addEventListener("pointerdown", _0x44b98d);
  element.addEventListener("auxclick", _0x438a2e => {
    if (_0x438a2e.button === 1) {
      stopPreviewEvent(_0x438a2e);
    }
  });
  element3.addEventListener("dragstart", stopPreviewEvent);
  element2.appendChild(element3);
  element.appendChild(element2);
  document.addEventListener("keydown", _0x5eba15, true);
  document.body.appendChild(element);
  activeImagePreviewClose = _0x4bff35;
  _0x4bff35.setSources = (_0x3b8d86, _0x537023 = {}) => {
    if (_0x5e3511) {
      return false;
    }
    const uniquePreviewUrls2 = collectUniquePreviewUrls(_0x3b8d86);
    if (uniquePreviewUrls2.length === 0) {
      element.classList.remove("is-loading");
      element.classList.add("is-error");
      return false;
    }
    uniquePreviewUrls = uniquePreviewUrls2;
    if (_0x537023.revokeUrlOnClose) {
      uniquePreviewUrls2.forEach(_0x242007 => set.add(_0x242007));
    }
    return _0xf7996a(0);
  };
  _0x4bff35.setError = () => {
    if (_0x5e3511) {
      return false;
    }
    element.classList.remove("is-loading");
    element.classList.add("is-error");
    return true;
  };
  return _0x4bff35;
}
export function openVideoPreview(_0x5e76a3, _0x4efaa8 = {}) {
  const _0x2241da = String(_0x5e76a3 || "").trim();
  if (!_0x2241da) {
    return () => {};
  }
  closeActiveImagePreview();
  closeActiveVideoPreview();
  const _0x17c23b = typeof _0x4efaa8.acquirePlaybackUrl === "function" ? _0x4efaa8.acquirePlaybackUrl : acquireLocalVideoPlaybackObjectUrl;
  const _0x4b39fb = typeof _0x4efaa8.releasePlaybackUrlOwner === "function" ? _0x4efaa8.releasePlaybackUrlOwner : releaseLocalVideoPlaybackObjectUrlOwner;
  const _0x294af5 = typeof _0x4efaa8.attachSource === "function" ? _0x4efaa8.attachSource : attachMediaElementPlaybackSource;
  const _0x2e92c5 = "video-preview:" + ++videoPreviewOwnerSequence;
  const _0x419665 = String(_0x4efaa8.playbackUrl || "").trim();
  let _0x4e9de3 = false;
  let _0x2c1c85 = false;
  let _0x13fd86 = false;
  let _0x240bac = 0;
  let _0x2bb4c9 = "";
  const element = document.createElement("div");
  element.className = "v2-image-preview-overlay v2-video-preview-overlay is-loading";
  if (_0x4efaa8.overlayDataset && typeof _0x4efaa8.overlayDataset === "object") {
    for (const [_0x43c6d0, _0x204b1d] of Object.entries(_0x4efaa8.overlayDataset)) {
      if (!_0x43c6d0 || _0x204b1d == null) {
        continue;
      }
      element.dataset[_0x43c6d0] = String(_0x204b1d);
    }
  }
  markSidebarSubmenuOwner(element, _0x4efaa8.sidebarSubmenuOwner);
  element.setAttribute?.("role", "dialog");
  element.setAttribute?.("aria-modal", "true");
  element.setAttribute?.("aria-label", _0x4efaa8.ariaLabel || "Video preview");
  const element2 = document.createElement("video");
  element2.className = "v2-video-preview-media";
  element2.controls = true;
  element2.autoplay = _0x4efaa8.autoplay !== false;
  element2.loop = _0x4efaa8.loop === true;
  element2.muted = !!_0x4efaa8.muted;
  element2.playsInline = true;
  element2.preload = "auto";
  const _0x41c0f8 = () => String(element2.getAttribute?.("src") || element2.src || element2.currentSrc || "").trim();
  const _0x46d6a1 = () => {
    clearDesktopMediaPlaybackSourceMetadata(element2);
    element2.removeAttribute?.("src");
    try {
      element2.load?.();
    } catch {}
    _0x2bb4c9 = "";
  };
  const _0x2d4435 = () => {
    if (_0x4e9de3) {
      return;
    }
    element.classList.add("is-loading");
    element.classList.remove("is-error");
  };
  const _0x348125 = () => {
    if (_0x4e9de3) {
      return;
    }
    element.classList.remove("is-loading", "is-error");
  };
  const _0xd6cf34 = () => {
    if (_0x4e9de3) {
      return;
    }
    element.classList.remove("is-loading");
    element.classList.add("is-error");
  };
  const _0x8736de = () => {
    if (_0x4e9de3 || _0x4efaa8.autoplay === false) {
      return false;
    }
    const _0x1901a6 = _0x41c0f8();
    if (!_0x1901a6 || _0x2bb4c9 === _0x1901a6) {
      return false;
    }
    _0x2bb4c9 = _0x1901a6;
    if (!claimVideoPlaybackOwnership(element2, {
      label: _0x2e92c5,
      minBufferAhead: 0.5,
      readyTimeoutMs: 350,
      recoveryDebounceMs: 150,
      recoveryCooldownMs: 500,
      shouldRecover: () => !_0x4e9de3 && element2.isConnected !== false && !element2.paused
    })) {
      return false;
    }
    try {
      const _0x1d3540 = element2.play?.();
      _0x1d3540?.catch?.(() => {});
    } catch {}
    return true;
  };
  let _0x3ab8d7;
  try {
    _0x3ab8d7 = Promise.resolve(_0x17c23b(_0x2241da, _0x2e92c5)).then(_0x5952f0 => String(_0x5952f0 || "").trim(), () => "");
  } catch {
    _0x3ab8d7 = Promise.resolve("");
  }
  const _0x316f81 = async _0x145662 => {
    if (_0x4e9de3) {
      return false;
    }
    const _0x3ec329 = String(_0x145662 || _0x2241da).trim();
    if (!_0x3ec329) {
      return false;
    }
    const _0x5f1b69 = ++_0x240bac;
    try {
      const _0x1b1411 = _0x294af5(element2, _0x2241da, {
        playbackUrl: _0x3ec329,
        preload: "auto",
        load: true,
        shouldAssign: () => !_0x4e9de3 && _0x5f1b69 === _0x240bac
      });
      _0x8736de();
      const _0xc35fc8 = await _0x1b1411;
      if (_0x4e9de3 || _0x5f1b69 !== _0x240bac) {
        return false;
      }
      if (!String(_0xc35fc8 || "").trim() && !_0x41c0f8()) {
        return false;
      }
      _0x8736de();
      return true;
    } catch {
      return false;
    }
  };
  const _0x4aa49f = async (_0x1d77ef = "") => {
    if (_0x4e9de3) {
      return false;
    }
    if (_0x13fd86) {
      _0xd6cf34();
      return false;
    }
    _0x13fd86 = true;
    _0x2d4435();
    const _0x47ca7e = await _0x3ab8d7;
    if (_0x4e9de3) {
      return false;
    }
    const _0x259abc = String(_0x1d77ef || "").trim();
    const _0x4c3b51 = _0x41c0f8();
    const _0x32a33d = collectUniquePreviewUrls([_0x47ca7e, _0x2241da]).filter(_0x528aed => _0x528aed !== _0x259abc && _0x528aed !== _0x4c3b51);
    for (const _0xb4586f of _0x32a33d) {
      if (_0x41c0f8()) {
        _0x46d6a1();
      }
      if (await _0x316f81(_0xb4586f)) {
        return true;
      }
    }
    _0xd6cf34();
    return false;
  };
  const _0x3cd3b0 = () => _0x348125();
  const _0x3f1515 = () => {
    _0x4aa49f(_0x41c0f8());
  };
  element2.addEventListener("loadeddata", _0x3cd3b0);
  element2.addEventListener("canplay", _0x3cd3b0);
  element2.addEventListener("playing", _0x3cd3b0);
  element2.addEventListener("error", _0x3f1515);
  const _0x3bcc7a = () => {
    if (_0x2c1c85) {
      return;
    }
    _0x2c1c85 = true;
    try {
      _0x4b39fb(_0x2e92c5);
    } catch {}
  };
  const _0x266c23 = () => {
    if (_0x4e9de3) {
      return;
    }
    _0x4e9de3 = true;
    _0x240bac += 1;
    document.removeEventListener("keydown", _0x2962a4, true);
    element2.removeEventListener?.("loadeddata", _0x3cd3b0);
    element2.removeEventListener?.("canplay", _0x3cd3b0);
    element2.removeEventListener?.("playing", _0x3cd3b0);
    element2.removeEventListener?.("error", _0x3f1515);
    try {
      element2.pause();
    } catch (error_4aeedd) {}
    detachVideoPlaybackRecovery(element2);
    _0x46d6a1();
    _0x3bcc7a();
    element.remove();
    if (activeVideoPreviewClose === _0x266c23) {
      activeVideoPreviewClose = null;
    }
  };
  const _0x2962a4 = event => {
    if (event.key === "Escape") {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x266c23();
    }
  };
  element.addEventListener("click", _0x1a4073 => {
    if (_0x1a4073.target === element) {
      _0x266c23();
    }
  });
  element.appendChild(element2);
  document.addEventListener("keydown", _0x2962a4, true);
  document.body.appendChild(element);
  activeVideoPreviewClose = _0x266c23;
  if (_0x419665) {
    _0x316f81(_0x419665).then(_0x4e7448 => {
      if (!_0x4e7448) {
        _0x4aa49f(_0x419665);
      }
    });
  } else {
    _0x3ab8d7.then(_0x34f159 => {
      if (_0x4e9de3) {
        return false;
      }
      return _0x316f81(_0x34f159 || _0x2241da);
    }).then(_0x443a0f => {
      if (!_0x4e9de3 && _0x443a0f === false) {
        _0x4aa49f(_0x41c0f8());
      }
    });
  }
  return _0x266c23;
}
export async function openNodeImagePreview(_0x230615, _0x36fd37 = {}) {
  const imageLoadDiagnostics = createImageLoadDiagnostics("node-image-preview");
  const immediateNodeImagePreviewUrls = resolveImmediateNodeImagePreviewUrls(_0x230615, _0x36fd37.currentSrc);
  const _0x5dde5f = immediateNodeImagePreviewUrls.length > 0;
  const _0x3a0ec9 = _0x5dde5f ? openImagePreview(immediateNodeImagePreviewUrls[0], {
    ..._0x36fd37,
    loadDiagnostics: imageLoadDiagnostics,
    fallbackUrls: immediateNodeImagePreviewUrls.slice(1),
    revokeUrlOnClose: false
  }) : openImagePreview("", {
    ..._0x36fd37,
    loadDiagnostics: imageLoadDiagnostics,
    deferredSource: true,
    revokeUrlOnClose: false
  });
  const _0x175d39 = typeof _0x36fd37.sourceResolver === "function" ? _0x36fd37.sourceResolver : resolveNodeImagePreviewSource;
  Promise.resolve().then(() => {
    imageLoadDiagnostics.mark("resolve-start");
    return _0x175d39(_0x230615);
  }).then(_0x2f17a8 => {
    imageLoadDiagnostics.mark("resolve-end", {
      hasSource: !!_0x2f17a8?.url
    });
    if (!_0x2f17a8?.url) {
      if (!_0x5dde5f) {
        _0x3a0ec9.setError?.();
      }
      return;
    }
    const _0x5bfca1 = _0x3a0ec9.setSources?.(collectUniquePreviewUrls([_0x2f17a8.url, ...immediateNodeImagePreviewUrls]), {
      revokeUrlOnClose: _0x2f17a8.revokeUrlOnClose
    });
    if (!_0x5bfca1 && _0x2f17a8.revokeUrlOnClose) {
      try {
        URL.revokeObjectURL(_0x2f17a8.url);
      } catch (error_48b5e4) {}
    }
  }).catch(() => {
    if (!_0x5dde5f) {
      _0x3a0ec9.setError?.();
    }
  });
  return _0x3a0ec9;
}
