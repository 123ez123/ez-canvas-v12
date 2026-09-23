let _previewEl = null;
let _previewImgEl = null;
let _activeWrapEl = null;
let _rafId = 0;
let _hasGlobalHideHooks = false;
let _hideTimerId = 0;
let _currentSrc = "";
let _pendingSrc = "";
let _activeOptions = {};
import { ensureThumbDecoded } from "./refThumbMediaReveal.js";
function _ensurePreviewEl() {
  if (_previewEl) {
    return _previewEl;
  }
  const element = document.createElement("div");
  element.className = "ref-hover-preview";
  const element2 = document.createElement("img");
  element2.className = "ref-hover-preview-img";
  element2.alt = "";
  element2.addEventListener?.("load", _schedulePosition);
  element2.addEventListener?.("error", _hide);
  element.appendChild(element2);
  document.body.appendChild(element);
  _previewEl = element;
  _previewImgEl = element2;
  return element;
}
function _hide() {
  if (_hideTimerId) {
    clearTimeout(_hideTimerId);
  }
  _hideTimerId = 0;
  if (_rafId) {
    cancelAnimationFrame(_rafId);
  }
  _rafId = 0;
  _activeWrapEl = null;
  _pendingSrc = "";
  if (_previewEl) {
    _previewEl.classList.remove("is-visible");
  }
  if (_previewImgEl) {
    _previewImgEl.classList.remove("is-pending");
  }
  if (_activeOptions.releaseOnHide && _previewImgEl) {
    _previewImgEl.removeAttribute("src");
    _currentSrc = "";
  }
}
function _scheduleHide(_0x289c92 = 80) {
  if (_hideTimerId) {
    clearTimeout(_hideTimerId);
  }
  _hideTimerId = window.setTimeout(() => {
    _hideTimerId = 0;
    _hide();
  }, _0x289c92);
}
export function hideRefThumbHoverPreview(_0x18e0f5) {
  if (_activeWrapEl && (_0x18e0f5 === _activeWrapEl || _0x18e0f5?.contains?.(_activeWrapEl))) {
    _hide();
  }
}
function _schedulePosition() {
  if (_rafId) {
    return;
  }
  _rafId = requestAnimationFrame(() => {
    _rafId = 0;
    if (!_activeWrapEl || !_previewEl) {
      return;
    }
    const boundingClientRect = _activeWrapEl.getBoundingClientRect();
    if (_activeOptions.viewportBounded) {
      const boundingClientRect2 = _previewEl.getBoundingClientRect();
      const _0x19fc35 = boundingClientRect.right + 10 + boundingClientRect2.width <= window.innerWidth - 8 ? boundingClientRect.right + 10 : boundingClientRect.left - boundingClientRect2.width - 10;
      _previewEl.style.left = Math.max(8, Math.min(_0x19fc35, window.innerWidth - boundingClientRect2.width - 8)) + "px";
      _previewEl.style.top = Math.max(8, Math.min(boundingClientRect.top, window.innerHeight - boundingClientRect2.height - 8)) + "px";
      return;
    }
    const _0xc732a5 = boundingClientRect.left + boundingClientRect.width / 2;
    const _0xb61479 = boundingClientRect.top - 10;
    _previewEl.style.left = Math.round(_0xc732a5) + "px";
    _previewEl.style.top = Math.round(_0xb61479) + "px";
  });
}
function _getThumbImgSrc(element_4658c6) {
  const _0x2b74f1 = element_4658c6.querySelector("img.ref-thumb-media");
  const _0x2243a8 = String(_0x2b74f1?.getAttribute("src") || "").trim();
  return _0x2243a8 || "";
}
export function resolveRefThumbHoverPreviewUrl(_0x57692d) {
  const _0x42d2bf = String(_0x57692d?.dataset?.previewSrc || "").trim();
  if (_0x42d2bf) {
    return _0x42d2bf;
  }
  const _0x143aef = String(_0x57692d?.dataset?.thumbSrc || "").trim();
  if (_0x143aef) {
    return _0x143aef;
  }
  return _getThumbImgSrc(_0x57692d);
}
function _collectPreviewWraps(element_4b0b9d, _0x2af493 = ".ref-thumb-wrap") {
  if (!element_4b0b9d) {
    return [];
  }
  const _0x253ec8 = [];
  if (element_4b0b9d.matches?.(_0x2af493) || _0x2af493 === ".ref-thumb-wrap" && element_4b0b9d.classList?.contains?.("ref-thumb-wrap")) {
    _0x253ec8.push(element_4b0b9d);
  }
  element_4b0b9d.querySelectorAll?.(_0x2af493)?.forEach?.(_0x5becf5 => _0x253ec8.push(_0x5becf5));
  return _0x253ec8;
}
function _preloadRefThumbPreviewSources(_0x42aabc, _0x1aa0d7) {
  for (const _0x509e2 of _collectPreviewWraps(_0x42aabc, _0x1aa0d7)) {
    const refThumbHoverPreviewUrl = resolveRefThumbHoverPreviewUrl(_0x509e2);
    if (refThumbHoverPreviewUrl) {
      ensureThumbDecoded(refThumbHoverPreviewUrl);
    }
  }
}
export function _resetRefThumbHoverPreviewForTests() {
  _previewEl = null;
  _previewImgEl = null;
  _activeWrapEl = null;
  _rafId = 0;
  _hasGlobalHideHooks = false;
  _hideTimerId = 0;
  _currentSrc = "";
  _pendingSrc = "";
  _activeOptions = {};
}
function _showForWrap(_0x13bb16, _0x5e551a = {}) {
  const refThumbHoverPreviewUrl = resolveRefThumbHoverPreviewUrl(_0x13bb16);
  if (!refThumbHoverPreviewUrl) {
    _hide();
    return;
  }
  _ensurePreviewEl();
  if (_activeOptions.releaseOnHide && _activeWrapEl !== _0x13bb16) {
    _hide();
  }
  _activeOptions = _0x5e551a;
  if (_0x5e551a.viewportBounded) {
    _previewEl.classList.add("is-viewport-bounded");
  } else {
    _previewEl.classList.remove("is-viewport-bounded");
  }
  _activeWrapEl = _0x13bb16;
  if (_hideTimerId) {
    clearTimeout(_hideTimerId);
  }
  _hideTimerId = 0;
  if (_previewImgEl) {
    const _0x20873b = !!_previewEl?.classList.contains("is-visible");
    if (!_0x20873b) {
      _currentSrc = refThumbHoverPreviewUrl;
      _pendingSrc = "";
      _previewImgEl.classList.remove("is-pending");
      _previewImgEl.src = refThumbHoverPreviewUrl;
      if (!_0x5e551a.releaseOnHide) {
        ensureThumbDecoded(refThumbHoverPreviewUrl);
      }
    } else if (!_currentSrc) {
      _currentSrc = refThumbHoverPreviewUrl;
      _pendingSrc = "";
      _previewImgEl.classList.remove("is-pending");
      _previewImgEl.src = refThumbHoverPreviewUrl;
    } else if (_currentSrc !== refThumbHoverPreviewUrl) {
      _currentSrc = refThumbHoverPreviewUrl;
      _pendingSrc = refThumbHoverPreviewUrl;
      const _0x2e58bb = refThumbHoverPreviewUrl;
      _previewImgEl.classList.add("is-pending");
      _previewImgEl.src = _0x2e58bb;
      (_0x5e551a.releaseOnHide ? Promise.resolve() : ensureThumbDecoded(refThumbHoverPreviewUrl)).then(() => {
        if (_pendingSrc !== _0x2e58bb) {
          return;
        }
        if (!_previewImgEl) {
          return;
        }
        _pendingSrc = "";
        _previewImgEl.classList.remove("is-pending");
      });
    }
  }
  _previewEl.classList.add("is-visible");
  _schedulePosition();
}
function _ensureGlobalHideHooks() {
  if (_hasGlobalHideHooks) {
    return;
  }
  _hasGlobalHideHooks = true;
  window.addEventListener("scroll", _hide, true);
  window.addEventListener("blur", _hide, true);
  window.addEventListener("wheel", _hide, {
    passive: true,
    capture: true
  });
  window.addEventListener("resize", _hide);
}
export function bindRefThumbHoverPreview(element_3c9e6a, _0x37fe29 = {}) {
  if (!element_3c9e6a) {
    return () => {};
  }
  const selector = _0x37fe29.selector || ".ref-thumb-wrap";
  _ensureGlobalHideHooks();
  if (_0x37fe29.preload !== false) {
    _preloadRefThumbPreviewSources(element_3c9e6a, selector);
  }
  let _0x4e4f2b = null;
  if (_0x37fe29.preload !== false && typeof MutationObserver === "function") {
    _0x4e4f2b = new MutationObserver(() => {
      _preloadRefThumbPreviewSources(element_3c9e6a, selector);
    });
    _0x4e4f2b.observe(element_3c9e6a, {
      childList: true,
      subtree: true,
      attributes: true,
      attributeFilter: ["src", "data-preview-src", "data-thumb-src"]
    });
  }
  let _0x33cf47 = false;
  const _0x2b0ce3 = () => {
    if (_0x37fe29.pauseOnScroll) {
      _0x33cf47 = true;
    }
    hideRefThumbHoverPreview(element_3c9e6a);
  };
  const _0x5a57a4 = _0xf22951 => {
    if (_0x33cf47 && _0xf22951.type !== "focusin") {
      return;
    }
    const _0x4644ec = _0xf22951.target?.closest?.(selector);
    if (!_0x4644ec || !element_3c9e6a.contains(_0x4644ec)) {
      return;
    }
    _showForWrap(_0x4644ec, _0x37fe29);
  };
  const _0x1da137 = _0x9fa5df => {
    const _0x44fbfd = _0x9fa5df.target?.closest?.(selector);
    if (!_0x44fbfd || !element_3c9e6a.contains(_0x44fbfd)) {
      return;
    }
    const relatedTarget = _0x9fa5df.relatedTarget;
    if (relatedTarget && _0x44fbfd.contains(relatedTarget)) {
      return;
    }
    if (relatedTarget && element_3c9e6a.contains(relatedTarget)) {
      _scheduleHide(80);
      return;
    }
    _hide();
  };
  const _0x1f071b = _0xcf380f => {
    if (_0x33cf47) {
      _0x33cf47 = false;
      _0x5a57a4(_0xcf380f);
    }
    if (!_activeWrapEl) {
      return;
    }
    if (!element_3c9e6a.contains(_activeWrapEl)) {
      _hide();
      return;
    }
    _schedulePosition();
  };
  const _0x4b9799 = () => _hide();
  element_3c9e6a.addEventListener("pointerover", _0x5a57a4);
  element_3c9e6a.addEventListener("pointerout", _0x1da137);
  element_3c9e6a.addEventListener("pointermove", _0x1f071b);
  element_3c9e6a.addEventListener("pointerdown", _0x4b9799, true);
  element_3c9e6a.addEventListener("focusin", _0x5a57a4);
  element_3c9e6a.addEventListener("focusout", _0x1da137);
  element_3c9e6a.addEventListener("scroll", _0x2b0ce3, true);
  element_3c9e6a.addEventListener("wheel", _0x2b0ce3, {
    passive: true
  });
  return () => {
    if (_activeWrapEl && element_3c9e6a.contains(_activeWrapEl)) {
      _hide();
    }
    _0x4e4f2b?.disconnect?.();
    element_3c9e6a.removeEventListener("pointerover", _0x5a57a4);
    element_3c9e6a.removeEventListener("pointerout", _0x1da137);
    element_3c9e6a.removeEventListener("pointermove", _0x1f071b);
    element_3c9e6a.removeEventListener("pointerdown", _0x4b9799, true);
    element_3c9e6a.removeEventListener("focusin", _0x5a57a4);
    element_3c9e6a.removeEventListener("focusout", _0x1da137);
    element_3c9e6a.removeEventListener("scroll", _0x2b0ce3, true);
    element_3c9e6a.removeEventListener("wheel", _0x2b0ce3);
  };
}
