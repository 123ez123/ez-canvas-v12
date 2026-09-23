const STARTUP_LOADER_ID = "v2-initial-loader";
const STARTUP_VISUAL_FALLBACK_POLL_MS = 100;
function readLoaderPresentation(_0x2d4ee5, _0x382396) {
  if (typeof _0x382396?.getComputedStyle === "function") {
    try {
      return _0x382396.getComputedStyle(_0x2d4ee5);
    } catch {}
  }
  return _0x2d4ee5?.style || null;
}
export function isStartupVisualComplete({
  documentObject = globalThis.document,
  windowObject = globalThis.window
} = {}) {
  const _0x38a4b0 = documentObject?.getElementById?.(STARTUP_LOADER_ID);
  if (!_0x38a4b0 || _0x38a4b0.isConnected === false || _0x38a4b0.hidden === true) {
    return true;
  }
  const loaderPresentation = readLoaderPresentation(_0x38a4b0, windowObject);
  if (!loaderPresentation) {
    return false;
  }
  const _0xc8d464 = String(loaderPresentation.display || "").trim().toLowerCase();
  const _0x3dac3a = String(loaderPresentation.visibility || "").trim().toLowerCase();
  const float = Number.parseFloat(String(loaderPresentation.opacity || "1"));
  return _0xc8d464 === "none" || _0x3dac3a === "hidden" || Number.isFinite(float) && float <= 0.001;
}
export function waitForStartupVisualComplete({
  documentObject = globalThis.document,
  windowObject = globalThis.window
} = {}) {
  if (isStartupVisualComplete({
    documentObject: documentObject,
    windowObject: windowObject
  })) {
    return Promise.resolve();
  }
  const _0x11f6e1 = typeof windowObject?.setTimeout === "function" ? windowObject.setTimeout.bind(windowObject) : globalThis.setTimeout;
  const _0x18ab37 = typeof windowObject?.clearTimeout === "function" ? windowObject.clearTimeout.bind(windowObject) : globalThis.clearTimeout;
  return new Promise(_0x45953b => {
    let _0x3dfb47 = false;
    let _0x2a03b5 = null;
    let _0x3cdef5 = null;
    const _0x5687eb = documentObject?.getElementById?.(STARTUP_LOADER_ID);
    const _0x31e61f = () => {
      if (_0x3dfb47) {
        return;
      }
      _0x3dfb47 = true;
      _0x2a03b5?.disconnect?.();
      _0x5687eb?.removeEventListener?.("animationend", _0x402042);
      _0x5687eb?.removeEventListener?.("transitionend", _0x402042);
      if (_0x3cdef5 !== null && typeof _0x18ab37 === "function") {
        _0x18ab37(_0x3cdef5);
      }
      _0x45953b();
    };
    const _0x402042 = () => {
      if (isStartupVisualComplete({
        documentObject: documentObject,
        windowObject: windowObject
      })) {
        _0x31e61f();
        return true;
      }
      return false;
    };
    const _0x52eaf9 = () => {
      if (_0x3dfb47 || _0x402042()) {
        return;
      }
      if (typeof _0x11f6e1 === "function") {
        _0x3cdef5 = _0x11f6e1(_0x52eaf9, STARTUP_VISUAL_FALLBACK_POLL_MS);
      }
    };
    const MutationObserver = windowObject?.MutationObserver || globalThis.MutationObserver;
    const documentElement = documentObject?.documentElement || documentObject?.getElementById?.(STARTUP_LOADER_ID);
    if (typeof MutationObserver === "function" && documentElement) {
      _0x2a03b5 = new MutationObserver(_0x402042);
      _0x2a03b5.observe(documentElement, {
        attributes: true,
        attributeFilter: ["class", "hidden", "style"],
        childList: true,
        subtree: true
      });
    }
    _0x5687eb?.addEventListener?.("animationend", _0x402042);
    _0x5687eb?.addEventListener?.("transitionend", _0x402042);
    if (_0x402042()) {
      return;
    }
    if (!_0x2a03b5 && typeof _0x11f6e1 === "function") {
      _0x3cdef5 = _0x11f6e1(_0x52eaf9, STARTUP_VISUAL_FALLBACK_POLL_MS);
    }
  });
}
export function createLatestStartupVisualTaskQueue({
  isReady = () => isStartupVisualComplete(),
  waitUntilReady = () => waitForStartupVisualComplete()
} = {}) {
  let _0x53ff32 = null;
  let _0x346260 = null;
  const _0x18401d = () => {
    if (_0x346260) {
      return;
    }
    _0x346260 = Promise.resolve().then(() => waitUntilReady()).catch(() => {}).then(() => {
      _0x346260 = null;
      const _0x2db612 = _0x53ff32;
      _0x53ff32 = null;
      _0x2db612?.();
    });
  };
  return {
    clear() {
      _0x53ff32 = null;
    },
    defer(_0x3d8344) {
      if (typeof _0x3d8344 !== "function" || isReady()) {
        return false;
      }
      _0x53ff32 = _0x3d8344;
      _0x18401d();
      return true;
    },
    hasPending() {
      return typeof _0x53ff32 === "function";
    }
  };
}
