const pendingLoadings = new WeakMap();
const activeLoadings = new WeakSet();
function normalizeVariant(_0x5800d3 = {}) {
  if (["static", "indeterminate"].includes(_0x5800d3?.variant)) {
    return _0x5800d3.variant;
  } else {
    return "full";
  }
}
function applyLoadingVariant(element_28a22f, _0x59f78e) {
  activeLoadings.add(element_28a22f);
  element_28a22f.classList.add("img-preview-loading");
  if (_0x59f78e === "indeterminate") {
    element_28a22f.classList.add("img-preview-loading--indeterminate");
  } else {
    element_28a22f.classList.remove("img-preview-loading--indeterminate");
  }
  if (_0x59f78e === "static") {
    element_28a22f.classList.add("img-preview-loading--static");
  } else {
    element_28a22f.classList.remove("img-preview-loading--static");
  }
}
function mountLoadingOverlay(element_3e98f4, _0x57a3e0) {
  applyLoadingVariant(element_3e98f4, _0x57a3e0);
  const element_3b175f = element_3e98f4.querySelector(".img-loading-overlay");
  if (element_3b175f) {
    if (_0x57a3e0 !== "static" && !element_3b175f.querySelector(".img-loading-shimmer")) {
      const element = document.createElement("div");
      element.className = "img-loading-shimmer";
      element_3b175f.appendChild(element);
    }
    return;
  }
  const element = document.createElement("div");
  element.className = "img-loading-overlay";
  element.setAttribute?.("aria-hidden", "true");
  if (_0x57a3e0 !== "static") {
    const element2 = document.createElement("div");
    element2.className = "img-loading-shimmer";
    element.appendChild(element2);
  }
  element_3e98f4.appendChild(element);
}
export function startLoading(element_3d1470, _0x29f013 = {}) {
  if (!element_3d1470) {
    return;
  }
  const variant = normalizeVariant(_0x29f013);
  const _0x12e751 = pendingLoadings.get(element_3d1470);
  if (_0x12e751) {
    if (variant !== "static") {
      pendingLoadings.delete(element_3d1470);
      mountLoadingOverlay(element_3d1470, variant);
      return;
    }
    _0x12e751.variant = variant;
    return;
  }
  if (element_3d1470.classList?.contains?.("img-preview-loading") || element_3d1470.querySelector?.(".img-loading-overlay")) {
    mountLoadingOverlay(element_3d1470, variant);
    return;
  }
  if (variant !== "static") {
    mountLoadingOverlay(element_3d1470, variant);
    return;
  }
  const _0x3dd3c7 = {
    variant: variant
  };
  pendingLoadings.set(element_3d1470, _0x3dd3c7);
  setTimeout(() => {
    if (pendingLoadings.get(element_3d1470) !== _0x3dd3c7) {
      return;
    }
    mountLoadingOverlay(element_3d1470, _0x3dd3c7.variant);
    pendingLoadings.delete(element_3d1470);
  }, 50);
}
export function stopLoading(element_325696) {
  if (!element_325696) {
    return;
  }
  const _0x25737d = pendingLoadings.delete(element_325696);
  const _0x5dd439 = activeLoadings.delete(element_325696);
  const _0x338770 = !!element_325696.classList?.contains?.("img-preview-loading") || !!element_325696.classList?.contains?.("img-preview-loading--static");
  if (!_0x25737d && !_0x5dd439 && !_0x338770) {
    return;
  }
  element_325696.classList.remove("img-preview-loading");
  element_325696.classList.remove("img-preview-loading--static");
  element_325696.classList.remove("img-preview-loading--indeterminate");
  element_325696.querySelectorAll(".img-loading-overlay").forEach(_0x90f78d => _0x90f78d.remove());
}
