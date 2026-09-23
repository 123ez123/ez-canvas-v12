import { MEDIA_LOD_HOVER_PROMOTED_CLASS, isCanvasLowZoomActive, isNodePromotedForFullImage } from "./canvasImageLod.js";
const PROVIDER_ICON_RE = /^images\/(?:RH|jimeng|grsai|ppio)\.png(?:[?#].*)?$/i;
const PROVIDER_ICON_PRELOAD_URLS = Object.freeze(["images/RH.png", "images/jimeng.png", "images/grsai.png", "images/ppio.png"]);
const PROVIDER_ICON_SELECTOR = ["#v2-canvas .v2-node .img-model-pills img", "#v2-canvas .v2-node .img-model-menu img", "#v2-canvas .v2-node .image-function-model-trigger-icon-slot img"].join(",");
const PROVIDER_ICON_CONTAINER_SELECTOR = ".img-model-pills, .img-model-menu, .image-function-model-trigger-icon-slot";
const PROVIDER_SRC_ATTR = "lowZoomProviderSrc";
const PROVIDER_SRCSET_ATTR = "lowZoomProviderSrcset";
const PLACEHOLDER_CLASS = "provider-logo-lod-placeholder";
const providerIconPreloadImages = new Map();
const NODE_PROMOTION_CLASSES = new Set(["selected", "v2-selected", "selection-related", "conn-src", "conn-hoverTarget", MEDIA_LOD_HOVER_PROMOTED_CLASS]);
function getDocumentRef(_0x402656) {
  return _0x402656?.ownerDocument || globalThis.document;
}
function scheduleFrame(_0x15cf4a) {
  const requestAnimationFrame = globalThis.requestAnimationFrame;
  if (typeof requestAnimationFrame === "function") {
    return requestAnimationFrame(_0x15cf4a);
  }
  return setTimeout(_0x15cf4a, 16);
}
function cancelFrame(_0x46905a) {
  const cancelAnimationFrame = globalThis.cancelAnimationFrame;
  if (typeof cancelAnimationFrame === "function") {
    cancelAnimationFrame(_0x46905a);
    return;
  }
  clearTimeout(_0x46905a);
}
function normalizeIconSrc(_0x3d873e) {
  return String(_0x3d873e || "").trim().replace(/^https?:\/\/[^/]+\//i, "").replace(/^\/+/, "");
}
function readProviderIconSrc(_0x1b6e50) {
  return _0x1b6e50?.getAttribute?.("src") || _0x1b6e50?.dataset?.[PROVIDER_SRC_ATTR] || "";
}
function isProviderIconImage(_0x173209) {
  return isProviderLogoSrc(readProviderIconSrc(_0x173209));
}
function isElementNode(_0x1dd5fe) {
  return !!_0x1dd5fe && _0x1dd5fe.nodeType === 1;
}
function getElementFromNode(_0x23a53f) {
  if (isElementNode(_0x23a53f)) {
    return _0x23a53f;
  }
  const parentElement = _0x23a53f?.parentElement || _0x23a53f?.parentNode;
  if (isElementNode(parentElement)) {
    return parentElement;
  } else {
    return null;
  }
}
function elementMatches(element_5b427c, _0x59a038) {
  if (!isElementNode(element_5b427c) || typeof element_5b427c.matches !== "function") {
    return false;
  }
  try {
    return element_5b427c.matches(_0x59a038);
  } catch {
    return false;
  }
}
function elementContainsMatch(element_53f55a, _0x3dd80d) {
  if (!isElementNode(element_53f55a) || typeof element_53f55a.querySelector !== "function") {
    return false;
  }
  try {
    return !!element_53f55a.querySelector(_0x3dd80d);
  } catch {
    return false;
  }
}
function isProviderIconElement(_0x11989b) {
  if (!isElementNode(_0x11989b)) {
    return false;
  }
  if (elementMatches(_0x11989b, PROVIDER_ICON_SELECTOR)) {
    return true;
  }
  if (String(_0x11989b.tagName || "").toLowerCase() !== "img") {
    return false;
  }
  return isProviderIconImage(_0x11989b);
}
function nodeContainsProviderIcon(_0x3c347c) {
  if (!isElementNode(_0x3c347c)) {
    return false;
  }
  return isProviderIconElement(_0x3c347c) || elementContainsMatch(_0x3c347c, PROVIDER_ICON_SELECTOR) || elementMatches(_0x3c347c, PROVIDER_ICON_CONTAINER_SELECTOR) || elementContainsMatch(_0x3c347c, PROVIDER_ICON_CONTAINER_SELECTOR);
}
function didPromotionClassChange(_0x48b781, _0x1d295c = "") {
  const set = new Set(String(_0x48b781 || "").split(/\s+/).filter(Boolean));
  const set2 = new Set(String(_0x1d295c || "").split(/\s+/).filter(Boolean));
  for (const _0x2f4d69 of NODE_PROMOTION_CLASSES) {
    if (set.has(_0x2f4d69) !== set2.has(_0x2f4d69)) {
      return true;
    }
  }
  return false;
}
function shouldSyncForProviderIconMutation(_0x471282) {
  const target = _0x471282?.target;
  if (!target) {
    return false;
  }
  if (_0x471282.type === "childList") {
    const _0x2e78be = [...Array.from(_0x471282.addedNodes || []), ...Array.from(_0x471282.removedNodes || [])];
    return _0x2e78be.some(_0x910ebe => nodeContainsProviderIcon(_0x910ebe));
  }
  if (_0x471282.type !== "attributes") {
    return false;
  }
  if (isProviderIconElement(target)) {
    return true;
  }
  if (_0x471282.attributeName !== "class") {
    return false;
  }
  if (elementMatches(target, ".v2-node")) {
    return didPromotionClassChange(_0x471282.oldValue, target.getAttribute?.("class") || "");
  }
  return nodeContainsProviderIcon(target);
}
function getClosestCanvasNode(_0x5f1d37) {
  const elementFromNode = getElementFromNode(_0x5f1d37);
  if (!elementFromNode) {
    return null;
  }
  if (elementMatches(elementFromNode, ".v2-node")) {
    return elementFromNode;
  }
  if (typeof elementFromNode.closest !== "function") {
    return null;
  }
  try {
    return elementFromNode.closest(".v2-node");
  } catch {
    return null;
  }
}
function shouldSyncForProviderPointerEvent(_0x11d7d8) {
  const closestCanvasNode = getClosestCanvasNode(_0x11d7d8?.target);
  const closestCanvasNode2 = getClosestCanvasNode(_0x11d7d8?.relatedTarget);
  return (!!closestCanvasNode || !!closestCanvasNode2) && closestCanvasNode !== closestCanvasNode2;
}
function findProviderIconImages(element_2cbe22) {
  if (!element_2cbe22 || typeof element_2cbe22.querySelectorAll !== "function") {
    return [];
  }
  return Array.from(element_2cbe22.querySelectorAll(PROVIDER_ICON_SELECTOR));
}
function shouldDehydrateProviderIcon(element_576ef5, {
  store: _0x5d4bba,
  documentRef: _0x2ad8de
} = {}) {
  if (!isProviderIconImage(element_576ef5)) {
    return false;
  }
  const _0x1e1e70 = element_576ef5.closest?.(".v2-node");
  if (!_0x1e1e70) {
    return false;
  }
  if (!isCanvasLowZoomActive(_0x2ad8de)) {
    return false;
  }
  return !isNodePromotedForFullImage({
    nodeId: _0x1e1e70.id,
    rootEl: _0x1e1e70,
    store: _0x5d4bba,
    documentRef: _0x2ad8de
  });
}
export function isProviderLogoSrc(_0x393365) {
  return PROVIDER_ICON_RE.test(normalizeIconSrc(_0x393365));
}
export function preloadProviderIconAssets({
  imageFactory = null
} = {}) {
  const _0x51128a = typeof imageFactory === "function" ? imageFactory : () => {
    const Image = globalThis.Image;
    if (typeof Image === "function") {
      return new Image();
    } else {
      return null;
    }
  };
  let _0x43c0e8 = 0;
  for (const _0x13d18c of PROVIDER_ICON_PRELOAD_URLS) {
    const iconSrc = normalizeIconSrc(_0x13d18c);
    if (!iconSrc || providerIconPreloadImages.has(iconSrc)) {
      continue;
    }
    const _0x18e9f3 = _0x51128a(_0x13d18c);
    if (!_0x18e9f3) {
      continue;
    }
    try {
      _0x18e9f3.decoding = "async";
      _0x18e9f3.loading = "eager";
      _0x18e9f3.fetchPriority = "high";
      _0x18e9f3.src = _0x13d18c;
      _0x18e9f3.decode?.()?.catch?.(() => {});
    } catch {
      continue;
    }
    providerIconPreloadImages.set(iconSrc, _0x18e9f3);
    _0x43c0e8 += 1;
  }
  return _0x43c0e8;
}
export function resetProviderIconPreloadForTests() {
  providerIconPreloadImages.clear();
}
export function dehydrateProviderIcon(element_429f71) {
  if (!element_429f71 || !isProviderIconImage(element_429f71)) {
    return false;
  }
  const _0x4d2dae = String(element_429f71.getAttribute?.("src") || "").trim();
  const _0x26e1ff = String(element_429f71.dataset?.[PROVIDER_SRC_ATTR] || "").trim();
  const _0x18c4bb = _0x4d2dae || _0x26e1ff;
  if (_0x18c4bb && !_0x4d2dae) {
    element_429f71.setAttribute?.("src", _0x18c4bb);
  }
  const _0x3e1960 = String(element_429f71.getAttribute?.("srcset") || "").trim();
  const _0x3e94d2 = String(element_429f71.dataset?.[PROVIDER_SRCSET_ATTR] || "").trim();
  const _0x2f10ae = _0x3e1960 || _0x3e94d2;
  if (_0x2f10ae && !_0x3e1960) {
    element_429f71.setAttribute?.("srcset", _0x2f10ae);
  }
  if (element_429f71.dataset) {
    delete element_429f71.dataset[PROVIDER_SRC_ATTR];
    delete element_429f71.dataset[PROVIDER_SRCSET_ATTR];
  }
  element_429f71.classList?.remove(PLACEHOLDER_CLASS);
  return true;
}
export function hydrateProviderIcon(element_3e54cf) {
  if (!element_3e54cf) {
    return false;
  }
  const _0x29be4e = String(element_3e54cf.dataset?.[PROVIDER_SRC_ATTR] || "").trim();
  const _0x469ebc = String(element_3e54cf.dataset?.[PROVIDER_SRCSET_ATTR] || "").trim();
  if (_0x29be4e && !String(element_3e54cf.getAttribute?.("src") || "").trim()) {
    element_3e54cf.setAttribute("src", _0x29be4e);
  }
  if (_0x469ebc && !String(element_3e54cf.getAttribute?.("srcset") || "").trim()) {
    element_3e54cf.setAttribute("srcset", _0x469ebc);
  }
  if (element_3e54cf.dataset) {
    delete element_3e54cf.dataset[PROVIDER_SRC_ATTR];
    delete element_3e54cf.dataset[PROVIDER_SRCSET_ATTR];
  }
  element_3e54cf.classList?.remove(PLACEHOLDER_CLASS);
  return !!_0x29be4e || !!_0x469ebc;
}
export function syncLowZoomProviderIcons({
  rootEl = globalThis.document,
  store = null
} = {}) {
  const documentRef = getDocumentRef(rootEl);
  const _0x56f5f8 = rootEl?.querySelectorAll ? rootEl : documentRef;
  const providerIconImages = findProviderIconImages(_0x56f5f8);
  for (const _0xcd0bb1 of providerIconImages) {
    if (shouldDehydrateProviderIcon(_0xcd0bb1, {
      store: store,
      documentRef: documentRef
    })) {
      dehydrateProviderIcon(_0xcd0bb1);
    } else {
      hydrateProviderIcon(_0xcd0bb1);
    }
  }
}
export function installProviderIconLodController({
  rootEl = null,
  store = null
} = {}) {
  const documentRef = getDocumentRef(rootEl);
  const _0x11238e = rootEl || documentRef?.getElementById?.("v2-canvas") || documentRef;
  let _0x133c68 = null;
  preloadProviderIconAssets();
  const _0x5d55ed = () => {
    if (_0x133c68 !== null) {
      return;
    }
    _0x133c68 = scheduleFrame(() => {
      _0x133c68 = null;
      syncLowZoomProviderIcons({
        rootEl: _0x11238e,
        store: store
      });
    });
  };
  const _0x18fd72 = (_0x1ed1ff = []) => {
    const _0x40c222 = Array.isArray(_0x1ed1ff) ? _0x1ed1ff : Array.from(_0x1ed1ff || []);
    if (_0x40c222.some(_0xcd461d => shouldSyncForProviderIconMutation(_0xcd461d))) {
      _0x5d55ed();
    }
  };
  const _0xa859fd = _0xca84c2 => {
    if (shouldSyncForProviderPointerEvent(_0xca84c2)) {
      _0x5d55ed();
    }
  };
  const _0x34d582 = typeof MutationObserver === "function" && _0x11238e ? new MutationObserver(_0x18fd72) : null;
  _0x34d582?.observe(_0x11238e, {
    subtree: true,
    childList: true,
    attributes: true,
    attributeFilter: ["class", "src", "srcset"],
    attributeOldValue: true
  });
  _0x11238e?.addEventListener?.("pointerover", _0xa859fd, true);
  _0x11238e?.addEventListener?.("pointerout", _0xa859fd, true);
  const _0x48b931 = store?.subscribeSelector?.(_0x7d476 => (_0x7d476.selectedNodeIds || []).join("|"), _0x5d55ed);
  _0x5d55ed();
  return {
    sync: () => syncLowZoomProviderIcons({
      rootEl: _0x11238e,
      store: store
    }),
    scheduleSync: _0x5d55ed,
    disconnect() {
      if (_0x133c68 !== null) {
        cancelFrame(_0x133c68);
        _0x133c68 = null;
      }
      _0x34d582?.disconnect();
      _0x11238e?.removeEventListener?.("pointerover", _0xa859fd, true);
      _0x11238e?.removeEventListener?.("pointerout", _0xa859fd, true);
      _0x48b931?.();
    }
  };
}
