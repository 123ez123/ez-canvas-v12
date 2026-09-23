import { closeActiveImagePreview, closeActiveVideoPreview, resolveNodeImageOriginalSource } from "./imagePreview.js";
import { MATERIAL_COMPARISON_KIND_VIDEO, findInitialMaterialComparisonPair, getMaterialComparisonKindCounts, resolveMaterialComparisonEntries } from "./materialComparisonEntries.js";
import { createMaterialComparisonPlaybackController } from "./materialComparisonPlayback.js";
import { findCanvasVideoElementForEntry, stopActiveSyncVideoPlayback } from "./videoSyncPlayback.js";
import { releaseCanvasPanShortcut } from "../services/canvasPanShortcutState.js";
import { beginModalInteraction } from "../services/modalInteractionScope.js";
import { getComparisonImageCache, getComparisonOriginalKey } from "./materialComparisonImageCache.js";
import { createMaterialComparisonViewport } from "./materialComparisonViewport.js";
import { createImageLoadDiagnostics, getImageLoadTiming } from "../services/imageLoadDiagnostics.js";
import { t } from "../i18n/index.js";
export { resolveMaterialComparisonEntries } from "./materialComparisonEntries.js";
const MODE_SLIDE = "slide";
const MODE_SIDE_BY_SIDE = "side-by-side";
const SLOT_LEFT = "left";
const SLOT_RIGHT = "right";
let activeMaterialComparisonClose = null;
function clamp(_0x5dd563, _0x45bcdf, _0x5113f2) {
  const _0x4171ef = Number(_0x5dd563);
  if (!Number.isFinite(_0x4171ef)) {
    return _0x45bcdf;
  }
  return Math.min(_0x5113f2, Math.max(_0x45bcdf, _0x4171ef));
}
function createElement(_0x3cd672, _0x19d619, _0x50713e = "") {
  const element = _0x3cd672.createElement(_0x19d619);
  if (_0x50713e) {
    element.className = _0x50713e;
  }
  return element;
}
function createTextElement(_0x9e2511, _0x45913f, _0x541bd0, _0x70becd) {
  const element = createElement(_0x9e2511, _0x45913f, _0x541bd0);
  element.textContent = _0x70becd;
  return element;
}
function createButton(_0x50d2bc, _0x375ebc, _0x274994, _0x45a494 = _0x274994) {
  const textElement = createTextElement(_0x50d2bc, "button", _0x375ebc, _0x274994);
  textElement.type = "button";
  textElement.setAttribute("aria-label", _0x45a494);
  return textElement;
}
function getEntryNodeName(_0x52cbfb) {
  for (const _0x22c3ec of [_0x52cbfb?.node?.name, _0x52cbfb?.node?.fileName, _0x52cbfb?.label]) {
    const _0x211055 = String(_0x22c3ec || "").trim();
    if (_0x211055) {
      return _0x211055;
    }
  }
  return "";
}
function safeRevokeObjectUrl(_0x143003) {
  try {
    globalThis.URL?.revokeObjectURL?.(_0x143003);
  } catch (error_49d788) {}
}
export function closeActiveMaterialComparison() {
  if (typeof activeMaterialComparisonClose !== "function") {
    return false;
  }
  const _0x4c6c79 = activeMaterialComparisonClose;
  _0x4c6c79();
  return true;
}
export function openMaterialComparison(_0x479a1d = [], _0x2e5f4e = {}) {
  const _0x1287fd = typeof _0x2e5f4e.translate === "function" ? _0x2e5f4e.translate : t;
  const materialComparisonEntries = resolveMaterialComparisonEntries(_0x479a1d, {
    translate: _0x1287fd
  });
  const initialMaterialComparisonPair = findInitialMaterialComparisonPair(materialComparisonEntries);
  if (!initialMaterialComparisonPair) {
    return () => {};
  }
  const documentObject = _0x2e5f4e.documentObject || globalThis.document;
  const windowObject = _0x2e5f4e.windowObject || globalThis.window;
  if (!documentObject?.body || !documentObject?.createElement) {
    return () => {};
  }
  const _0x26edfc = () => releaseCanvasPanShortcut({
    documentObject: documentObject,
    windowObject: windowObject
  });
  closeActiveImagePreview();
  closeActiveVideoPreview();
  stopActiveSyncVideoPlayback();
  closeActiveMaterialComparison();
  const _0x5d32d5 = typeof _0x2e5f4e.sourceResolver === "function" ? _0x2e5f4e.sourceResolver : resolveNodeImageOriginalSource;
  const _0x1d85a8 = _0x5d32d5 === resolveNodeImageOriginalSource ? getComparisonImageCache(documentObject) : null;
  const generation = _0x1d85a8?.generation;
  const imageLoadDiagnostics = createImageLoadDiagnostics("material-comparison");
  const _0x177958 = typeof _0x2e5f4e.attachVideoSource === "function" ? _0x2e5f4e.attachVideoSource : undefined;
  const _0x2d40fe = typeof _0x2e5f4e.playVideo === "function" ? _0x2e5f4e.playVideo : _0x2d2b2a => _0x2d2b2a?.play?.();
  const _0xfefc3 = typeof _0x2e5f4e.videoElementResolver === "function" ? _0x2e5f4e.videoElementResolver : _0x1cd035 => findCanvasVideoElementForEntry(documentObject, {
    nodeId: _0x1cd035?.node?.id || _0x1cd035?.id,
    videoIndex: _0x1cd035?.videoIndex
  });
  const materialComparisonKindCounts = getMaterialComparisonKindCounts(materialComparisonEntries);
  const _0x41b185 = {
    mode: MODE_SLIDE,
    leftIndex: initialMaterialComparisonPair.leftIndex,
    rightIndex: initialMaterialComparisonPair.rightIndex,
    nextSlot: SLOT_LEFT,
    dividerPercent: 50,
    zoom: 1,
    leftAspectRatio: materialComparisonEntries[initialMaterialComparisonPair.leftIndex].aspectRatio || 1,
    rightAspectRatio: materialComparisonEntries[initialMaterialComparisonPair.rightIndex].aspectRatio || 1,
    stageWidth: 1,
    stageHeight: 1
  };
  const set = new Set();
  let _0x3c21d7 = false;
  let _0x2d4a1d = null;
  let _0xdf0b = null;
  let event_13ae53 = null;
  let _0x37b381 = false;
  let _0x53fbaa = "";
  let _0x8d8223 = false;
  const element = createElement(documentObject, "div", "v2-material-comparison-overlay");
  element.setAttribute("role", "dialog");
  element.setAttribute("aria-modal", "true");
  element.setAttribute("aria-label", _0x1287fd("canvasInteraction.materialComparison.ariaLabel"));
  const element2 = createElement(documentObject, "header", "v2-material-comparison-header");
  const element3 = createElement(documentObject, "div", "v2-material-comparison-header-meta");
  const textElement = createTextElement(documentObject, "h2", "v2-material-comparison-title", _0x1287fd("canvasInteraction.materialComparison.title"));
  const textElement2 = createTextElement(documentObject, "span", "v2-material-comparison-count", "2 / " + materialComparisonEntries.length);
  const textElement3 = createTextElement(documentObject, "span", "v2-material-comparison-cache-hint", _0x1287fd("canvasInteraction.materialComparison.localCache"));
  element3.appendChild(textElement);
  element3.appendChild(textElement2);
  element3.appendChild(textElement3);
  const element4 = createElement(documentObject, "div", "v2-material-comparison-mode-switch");
  element4.setAttribute("role", "group");
  element4.setAttribute("aria-label", _0x1287fd("canvasInteraction.materialComparison.modeGroupLabel"));
  const button = createButton(documentObject, "v2-material-comparison-mode-button is-active", _0x1287fd("canvasInteraction.materialComparison.slideMode"));
  button.dataset.comparisonMode = MODE_SLIDE;
  button.setAttribute("aria-pressed", "true");
  const button2 = createButton(documentObject, "v2-material-comparison-mode-button", _0x1287fd("canvasInteraction.materialComparison.sideBySideMode"));
  button2.dataset.comparisonMode = MODE_SIDE_BY_SIDE;
  button2.setAttribute("aria-pressed", "false");
  element4.appendChild(button);
  element4.appendChild(button2);
  const button3 = createButton(documentObject, "v2-material-comparison-close", _0x1287fd("canvasInteraction.materialComparison.close"));
  element2.appendChild(element3);
  element2.appendChild(element4);
  element2.appendChild(button3);
  const element5 = createElement(documentObject, "div", "v2-material-comparison-viewport");
  const element6 = createElement(documentObject, "main", "v2-material-comparison-main");
  element6.tabIndex = 0;
  const element7 = createElement(documentObject, "div", "v2-material-comparison-stage-shell");
  const element8 = createElement(documentObject, "div", "v2-material-comparison-stage");
  element8.dataset.comparisonMode = MODE_SLIDE;
  element8.style.setProperty("--material-comparison-divider", "50%");
  const _0x3d0008 = _0x284605 => {
    const element9 = createElement(documentObject, "div", "v2-material-comparison-panel is-" + _0x284605);
    const _0x1ce87c = materialComparisonEntries[_0x284605 === SLOT_LEFT ? _0x41b185.leftIndex : _0x41b185.rightIndex];
    _0x1ce87c.originalCacheKey = getComparisonOriginalKey(_0x1ce87c.node);
    const _0x225e81 = _0x1ce87c.kind !== MATERIAL_COMPARISON_KIND_VIDEO ? _0x1d85a8?.take(_0x1ce87c.originalCacheKey) : null;
    if (_0x225e81) {
      imageLoadDiagnostics.mark("cache-hit", {
        slot: _0x284605
      });
      _0x1ce87c.originalUrl = _0x225e81.url;
      if (_0x225e81.revokeUrlOnClose) {
        set.add(_0x225e81.url);
      }
    }
    const image = _0x225e81?.image || createElement(documentObject, "img", "v2-material-comparison-image");
    image.draggable = false;
    image.decoding = "async";
    image.fetchPriority = "high";
    const element10 = createElement(documentObject, "video", "v2-material-comparison-video");
    element10.hidden = true;
    element10.controls = false;
    element10.playsInline = true;
    element10.preload = "auto";
    const textElement4 = createTextElement(documentObject, "span", "v2-material-comparison-panel-badge", _0x1287fd("canvasInteraction.materialComparison." + _0x284605));
    element9.appendChild(image);
    element9.appendChild(element10);
    element9.appendChild(textElement4);
    return {
      panel: element9,
      image: image,
      video: element10,
      badge: textElement4,
      slot: _0x284605,
      attachToken: 0,
      sourceUrl: "",
      entryKind: _0x225e81 ? _0x1ce87c.kind : "",
      playbackReady: false,
      playbackFailed: false
    };
  };
  const _0xa51f3d = _0x3d0008(SLOT_RIGHT);
  const _0x340950 = _0x3d0008(SLOT_LEFT);
  const button4 = createButton(documentObject, "v2-material-comparison-divider", "", _0x1287fd("canvasInteraction.materialComparison.dividerLabel"));
  button4.setAttribute("role", "slider");
  button4.setAttribute("aria-valuemin", "0");
  button4.setAttribute("aria-valuemax", "100");
  button4.setAttribute("aria-valuenow", "50");
  const element9 = createElement(documentObject, "span", "v2-material-comparison-divider-handle");
  element9.setAttribute("aria-hidden", "true");
  button4.appendChild(element9);
  element8.appendChild(_0xa51f3d.panel);
  element8.appendChild(_0x340950.panel);
  element7.appendChild(element8);
  element6.appendChild(element7);
  element5.appendChild(element6);
  element5.appendChild(button4);
  const materialComparisonViewport = createMaterialComparisonViewport({
    state: _0x41b185,
    main: element6,
    stage: element8,
    stageShell: element7,
    viewport: element5,
    windowObject: windowObject
  });
  const _0x519d09 = () => materialComparisonViewport.syncGeometry();
  const _0x2a0dfd = () => materialComparisonViewport.syncDivider();
  const materialComparisonPlaybackController = createMaterialComparisonPlaybackController({
    documentObject: documentObject,
    windowObject: windowObject,
    translate: _0x1287fd,
    overlay: element,
    leftPanel: _0x340950,
    rightPanel: _0xa51f3d,
    leftSlot: SLOT_LEFT,
    rightSlot: SLOT_RIGHT,
    videoKind: MATERIAL_COMPARISON_KIND_VIDEO,
    getActiveEntry: _0x4554cc,
    onMediaAspect: _0x3edae5,
    onGeometryChange: _0x519d09,
    videoElementResolver: _0xfefc3,
    ...(_0x177958 ? {
      attachVideoSource: _0x177958
    } : {}),
    ...(_0x2d40fe ? {
      playVideo: _0x2d40fe
    } : {})
  });
  const root = materialComparisonPlaybackController.root;
  const element10 = createElement(documentObject, "footer", "v2-material-comparison-footer");
  const element11 = createElement(documentObject, "div", "v2-material-comparison-library-header");
  const textElement4 = createTextElement(documentObject, "strong", "v2-material-comparison-library-title", _0x1287fd("canvasInteraction.materialComparison.library"));
  const textElement5 = createTextElement(documentObject, "span", "v2-material-comparison-library-count", String(materialComparisonEntries.length));
  const textElement6 = createTextElement(documentObject, "span", "v2-material-comparison-library-hint", _0x1287fd("canvasInteraction.materialComparison.libraryHint"));
  element11.appendChild(textElement4);
  element11.appendChild(textElement5);
  element11.appendChild(textElement6);
  const element12 = createElement(documentObject, "div", "v2-material-comparison-thumbnail-track");
  const _0x5c9960 = materialComparisonEntries.map((_0x45af6d, _0xb9e1ba) => {
    const button5 = createButton(documentObject, "v2-material-comparison-thumbnail-card", "", _0x1287fd("canvasInteraction.materialComparison.thumbnailLabel", {
      index: _0xb9e1ba + 1,
      name: _0x45af6d.label
    }));
    button5.dataset.comparisonIndex = String(_0xb9e1ba);
    button5.dataset.comparisonKind = _0x45af6d.kind;
    button5.classList.add("is-" + _0x45af6d.kind);
    let element_2aa34c;
    if (_0x45af6d.thumbnailUrl) {
      element_2aa34c = createElement(documentObject, "img", "v2-material-comparison-thumbnail-image");
      element_2aa34c.src = _0x45af6d.thumbnailUrl;
      element_2aa34c.alt = _0x45af6d.label;
      element_2aa34c.draggable = false;
    } else {
      element_2aa34c = createTextElement(documentObject, "span", "v2-material-comparison-thumbnail-placeholder", "▶");
      element_2aa34c.setAttribute("aria-hidden", "true");
    }
    const textElement7 = createTextElement(documentObject, "span", "v2-material-comparison-thumbnail-name", _0x45af6d.label);
    const textElement8 = createTextElement(documentObject, "span", "v2-material-comparison-thumbnail-badge is-left", _0x1287fd("canvasInteraction.materialComparison.left"));
    const textElement9 = createTextElement(documentObject, "span", "v2-material-comparison-thumbnail-badge is-right", _0x1287fd("canvasInteraction.materialComparison.right"));
    button5.appendChild(element_2aa34c);
    button5.appendChild(textElement7);
    button5.appendChild(textElement8);
    button5.appendChild(textElement9);
    element12.appendChild(button5);
    return {
      card: button5,
      leftBadge: textElement8,
      rightBadge: textElement9,
      entry: _0x45af6d
    };
  });
  element10.appendChild(element11);
  element10.appendChild(element12);
  element.appendChild(element2);
  element.appendChild(element5);
  if (root) {
    element.appendChild(root);
  }
  element.appendChild(element10);
  function _0x3129f(_0x1554c9) {
    if (_0x1554c9 === SLOT_LEFT) {
      return _0x340950;
    } else {
      return _0xa51f3d;
    }
  }
  function _0x274f95(_0x42e736, _0x5524eb) {
    const _0x14ed9b = Number.isFinite(Number(_0x5524eb)) && Number(_0x5524eb) > 0 ? Number(_0x5524eb) : 1;
    if (_0x42e736 === SLOT_LEFT) {
      _0x41b185.leftAspectRatio = _0x14ed9b;
    } else {
      _0x41b185.rightAspectRatio = _0x14ed9b;
    }
    _0x3129f(_0x42e736).panel.style.setProperty("--material-comparison-source-aspect", String(_0x14ed9b));
  }
  function _0x4554cc(_0x1baf8a) {
    return materialComparisonEntries[_0x1baf8a === SLOT_LEFT ? _0x41b185.leftIndex : _0x41b185.rightIndex] || null;
  }
  function _0x4a1142(_0x578ac4, _0x2b83c0, _0x183326) {
    const {
      panel: panel,
      image: image
    } = _0x578ac4;
    const _0xbe4282 = String(_0x183326 || "").trim();
    image.alt = _0x2b83c0.label;
    if (_0x578ac4.entryKind === _0x2b83c0.kind && image.getAttribute("src") === _0xbe4282 && !panel.classList.contains("is-error")) {
      return;
    }
    if (_0x578ac4.entryKind === MATERIAL_COMPARISON_KIND_VIDEO) {
      materialComparisonPlaybackController.clearPanelSource(_0x578ac4);
    }
    _0x578ac4.entryKind = _0x2b83c0.kind;
    _0x578ac4.attachToken += 1;
    image.hidden = true;
    panel.setAttribute("aria-busy", "true");
    panel.classList.add("is-loading");
    panel.classList.remove("is-error");
    imageLoadDiagnostics.mark("source-assigned", {
      slot: _0x578ac4.slot
    });
    image.src = _0xbe4282;
  }
  function _0x4e3cdd(_0x54f2b9, _0x445330) {
    const {
      panel: panel,
      image: image
    } = _0x54f2b9;
    if (_0x54f2b9.entryKind === MATERIAL_COMPARISON_KIND_VIDEO) {
      materialComparisonPlaybackController.clearPanelSource(_0x54f2b9);
    }
    _0x54f2b9.entryKind = _0x445330.kind;
    _0x54f2b9.attachToken += 1;
    image.alt = _0x445330.label;
    image.hidden = true;
    image.removeAttribute?.("src");
    panel.classList.add("is-loading");
    panel.classList.remove("is-error");
    panel.setAttribute("aria-busy", "true");
  }
  function _0xc19381(_0x4f1c5e) {
    _0x4f1c5e.attachToken += 1;
    _0x4f1c5e.image.hidden = true;
    _0x4f1c5e.video.hidden = true;
    _0x4f1c5e.panel.classList.remove("is-loading");
    _0x4f1c5e.panel.classList.add("is-error");
    _0x4f1c5e.panel.setAttribute("aria-busy", "false");
    imageLoadDiagnostics.mark("error", {
      slot: _0x4f1c5e.slot
    });
  }
  function _0x6af538(_0x2ae4e4, _0x31d59f) {
    if (_0x3c21d7 || _0x31d59f.entryKind === MATERIAL_COMPARISON_KIND_VIDEO) {
      return;
    }
    const {
      image: image,
      panel: panel
    } = _0x31d59f;
    imageLoadDiagnostics.mark("original-loaded", {
      slot: _0x2ae4e4,
      ...getImageLoadTiming(image)
    });
    _0x3edae5(_0x2ae4e4, _0x31d59f);
    image.hidden = false;
    panel.classList.remove("is-loading", "is-error");
    panel.setAttribute("aria-busy", "false");
    windowObject?.requestAnimationFrame?.(() => windowObject.requestAnimationFrame(() => {
      if (!_0x3c21d7) {
        imageLoadDiagnostics.mark("paint-opportunity", {
          slot: _0x2ae4e4
        });
      }
    }));
  }
  function _0x3edae5(_0x2537e5, _0x2bb103, _0x46231f = _0x2bb103.image) {
    const _0x307037 = Number(_0x46231f?.naturalWidth || _0x46231f?.videoWidth || 0);
    const _0x4f8765 = Number(_0x46231f?.naturalHeight || _0x46231f?.videoHeight || 0);
    if (_0x307037 <= 0 || _0x4f8765 <= 0) {
      return;
    }
    const _0x233e4d = _0x307037 / _0x4f8765;
    const _0x4b8d80 = _0x2537e5 === SLOT_LEFT ? _0x41b185.leftIndex : _0x41b185.rightIndex;
    if (materialComparisonEntries[_0x4b8d80]) {
      materialComparisonEntries[_0x4b8d80].aspectRatio = _0x233e4d;
    }
    _0x274f95(_0x2537e5, _0x233e4d);
    _0x519d09();
  }
  function _0x3963ae(_0x1e6f8a) {
    const _0x83849c = materialComparisonEntries[_0x1e6f8a];
    if (!_0x83849c) {
      return Promise.resolve("");
    }
    if (_0x83849c.kind === MATERIAL_COMPARISON_KIND_VIDEO) {
      return Promise.resolve(_0x83849c.sourceUrl || "");
    }
    if (_0x83849c.originalUrl) {
      return Promise.resolve(_0x83849c.originalUrl);
    }
    if (_0x83849c.originalPromise) {
      return _0x83849c.originalPromise;
    }
    _0x83849c.originalPromise = Promise.resolve().then(() => {
      imageLoadDiagnostics.mark("resolve-start", {
        index: _0x1e6f8a
      });
      _0x83849c.originalCacheKey = getComparisonOriginalKey(_0x83849c.node);
      return _0x5d32d5(_0x83849c.node);
    }).then(_0x30293d => {
      imageLoadDiagnostics.mark("resolve-end", {
        index: _0x1e6f8a,
        hasSource: !!_0x30293d?.url
      });
      if (_0x83849c.originalCacheKey !== getComparisonOriginalKey(_0x83849c.node)) {
        _0x83849c.originalCacheKey = "";
      }
      const _0x10ffeb = String(_0x30293d?.url || "").trim();
      if (!_0x10ffeb) {
        return "";
      }
      if (_0x30293d?.revokeUrlOnClose) {
        if (_0x3c21d7) {
          safeRevokeObjectUrl(_0x10ffeb);
        } else {
          set.add(_0x10ffeb);
        }
      }
      _0x83849c.originalUrl = _0x10ffeb;
      _0x83849c.revokeUrlOnClose = _0x30293d?.revokeUrlOnClose === true;
      return _0x10ffeb;
    }).catch(() => "").finally(() => {
      _0x83849c.originalPromise = null;
    });
    return _0x83849c.originalPromise;
  }
  function _0x1f1ccd(_0x5b5716, _0x1ab150) {
    const _0x4c1e11 = materialComparisonEntries[_0x1ab150];
    if (!_0x4c1e11) {
      return;
    }
    const _0x2294be = _0x5b5716 === SLOT_LEFT ? _0x340950 : _0xa51f3d;
    _0x2294be.badge.textContent = getEntryNodeName(_0x4c1e11) || _0x1287fd("canvasInteraction.materialComparison." + _0x5b5716);
    _0x274f95(_0x5b5716, _0x4c1e11.aspectRatio || 1);
    _0x519d09();
    if (_0x4c1e11.kind === MATERIAL_COMPARISON_KIND_VIDEO) {
      materialComparisonPlaybackController.setPanelSource(_0x5b5716, _0x2294be, _0x4c1e11);
      return;
    }
    if (_0x4c1e11.originalUrl) {
      _0x4a1142(_0x2294be, _0x4c1e11, _0x4c1e11.originalUrl);
      if (_0x2294be.image.complete && !_0x2294be.image.hidden) {
        _0x6af538(_0x5b5716, _0x2294be);
      }
      return;
    }
    _0x4e3cdd(_0x2294be, _0x4c1e11);
    _0x3963ae(_0x1ab150).then(_0x1b228f => {
      if (_0x3c21d7) {
        return;
      }
      const _0xdf3b2a = _0x5b5716 === SLOT_LEFT ? _0x41b185.leftIndex : _0x41b185.rightIndex;
      if (_0xdf3b2a !== _0x1ab150) {
        return;
      }
      if (_0x1b228f) {
        _0x4a1142(_0x2294be, _0x4c1e11, _0x1b228f);
      } else {
        _0xc19381(_0x2294be);
      }
    });
  }
  function _0x537b8d(_0xe22817) {
    const _0x473c7a = materialComparisonEntries[_0xe22817];
    if (!_0x473c7a || (materialComparisonKindCounts.get(_0x473c7a.kind) || 0) < 2) {
      return true;
    }
    if (_0x41b185.nextSlot !== SLOT_RIGHT) {
      return false;
    }
    return _0x473c7a.kind !== _0x4554cc(SLOT_LEFT)?.kind;
  }
  function _0x4966af() {
    _0x5c9960.forEach(({
      card: element_5eb9aa,
      leftBadge: _0x11984d,
      rightBadge: _0x14a329
    }, _0x4a2187) => {
      const _0x54ce4c = _0x4a2187 === _0x41b185.leftIndex;
      const _0x5116a1 = _0x4a2187 === _0x41b185.rightIndex;
      const _0x2e24ba = _0x537b8d(_0x4a2187);
      element_5eb9aa.classList.toggle("is-selected", _0x54ce4c || _0x5116a1);
      element_5eb9aa.classList.toggle("is-left", _0x54ce4c);
      element_5eb9aa.classList.toggle("is-right", _0x5116a1);
      element_5eb9aa.classList.toggle("is-disabled", _0x2e24ba);
      element_5eb9aa.disabled = _0x2e24ba;
      _0x11984d.hidden = !_0x54ce4c;
      _0x14a329.hidden = !_0x5116a1;
      element_5eb9aa.setAttribute("aria-pressed", String(_0x54ce4c || _0x5116a1));
      element_5eb9aa.setAttribute("aria-disabled", String(_0x2e24ba));
    });
  }
  function _0x5f28fb(_0x84014b) {
    if (_0x3c21d7) {
      return;
    }
    const _0x9f712e = Math.trunc(Number(_0x84014b));
    if (!Number.isFinite(_0x9f712e) || !materialComparisonEntries[_0x9f712e]) {
      return;
    }
    if (_0x537b8d(_0x9f712e)) {
      return;
    }
    const nextSlot = _0x41b185.nextSlot;
    if (nextSlot === SLOT_LEFT) {
      _0x41b185.leftIndex = _0x9f712e;
      const _0x49a9ab = _0x4554cc(SLOT_RIGHT);
      if (_0x49a9ab?.kind !== materialComparisonEntries[_0x9f712e].kind) {
        const index = materialComparisonEntries.findIndex((_0x467632, _0x348d71) => _0x348d71 !== _0x9f712e && _0x467632.kind === materialComparisonEntries[_0x9f712e].kind);
        if (index >= 0) {
          _0x41b185.rightIndex = index;
          _0x1f1ccd(SLOT_RIGHT, index);
        }
      }
      _0x41b185.nextSlot = SLOT_RIGHT;
    } else {
      _0x41b185.rightIndex = _0x9f712e;
      _0x41b185.nextSlot = SLOT_LEFT;
    }
    _0x1f1ccd(nextSlot, _0x9f712e);
    materialComparisonPlaybackController.syncVisibility();
    if (_0x182dcf() && _0x53fbaa === "pan") {
      _0x3fbe56(false);
    }
    _0x4966af();
  }
  function _0x175e1a(_0x4e1522) {
    const _0x4034fe = _0x4e1522 === MODE_SIDE_BY_SIDE ? MODE_SIDE_BY_SIDE : MODE_SLIDE;
    _0x41b185.mode = _0x4034fe;
    element8.dataset.comparisonMode = _0x4034fe;
    button4.hidden = _0x4034fe !== MODE_SLIDE;
    button.classList.toggle("is-active", _0x4034fe === MODE_SLIDE);
    button2.classList.toggle("is-active", _0x4034fe === MODE_SIDE_BY_SIDE);
    button.setAttribute("aria-pressed", String(_0x4034fe === MODE_SLIDE));
    button2.setAttribute("aria-pressed", String(_0x4034fe === MODE_SIDE_BY_SIDE));
    _0x519d09();
  }
  function _0x3ce7f9(_0x3037c9) {
    _0x41b185.dividerPercent = Math.round(clamp(_0x3037c9, 0, 100) * 100) / 100;
    _0x2a0dfd();
    button4.setAttribute("aria-valuenow", String(Math.round(_0x41b185.dividerPercent)));
  }
  function _0x1b1b21(_0x5969ed) {
    const _0x142b86 = element6.getBoundingClientRect?.();
    const _0x33c221 = Number(element6.clientWidth || _0x142b86?.width) || 0;
    if (_0x33c221 <= 0) {
      return;
    }
    const _0x37f2e0 = Number(_0x142b86?.left) || 0;
    _0x3ce7f9((Number(_0x5969ed?.clientX) - _0x37f2e0) / _0x33c221 * 100);
  }
  function _0x1d03a4(event_308fbe) {
    if (_0xdf0b === null) {
      return;
    }
    if (event_308fbe?.pointerId != null && _0xdf0b != null && event_308fbe.pointerId !== _0xdf0b) {
      return;
    }
    event_308fbe?.preventDefault?.();
    event_308fbe?.stopPropagation?.();
    windowObject?.removeEventListener?.("pointermove", _0x43fee5, true);
    windowObject?.removeEventListener?.("pointerup", _0x1d03a4, true);
    windowObject?.removeEventListener?.("pointercancel", _0x1d03a4, true);
    element8.classList.remove("is-dragging-divider");
    _0xdf0b = null;
  }
  function _0x43fee5(event_1a6617) {
    if (_0xdf0b === null) {
      return;
    }
    if (event_1a6617?.pointerId != null && _0xdf0b != null && event_1a6617.pointerId !== _0xdf0b) {
      return;
    }
    event_1a6617?.preventDefault?.();
    event_1a6617?.stopPropagation?.();
    _0x1b1b21(event_1a6617);
  }
  function _0x12193d(_0x216ebb) {
    if (_0x41b185.mode !== MODE_SLIDE) {
      return;
    }
    if (_0x37b381) {
      return;
    }
    if (_0x216ebb?.button != null && _0x216ebb.button !== 0) {
      return;
    }
    _0x216ebb?.preventDefault?.();
    _0x216ebb?.stopPropagation?.();
    _0x1d03a4();
    _0xdf0b = _0x216ebb?.pointerId ?? 0;
    element8.classList.add("is-dragging-divider");
    _0x1b1b21(_0x216ebb);
    windowObject?.addEventListener?.("pointermove", _0x43fee5, true);
    windowObject?.addEventListener?.("pointerup", _0x1d03a4, true);
    windowObject?.addEventListener?.("pointercancel", _0x1d03a4, true);
  }
  function _0x39ed93(event) {
    if (_0x41b185.mode !== MODE_SLIDE) {
      return;
    }
    if (event.key !== "ArrowLeft" && event.key !== "ArrowRight") {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x3ce7f9(_0x41b185.dividerPercent + (event.key === "ArrowRight" ? 2 : -2));
  }
  function _0x282ee2() {
    windowObject?.removeEventListener?.("pointermove", _0x17d65f, true);
    windowObject?.removeEventListener?.("pointerup", _0x11aa29, true);
    windowObject?.removeEventListener?.("pointercancel", _0x11aa29, true);
  }
  function _0xfaad3f() {
    _0x282ee2();
    element.classList.remove("is-panning");
    element8.classList.remove("is-panning");
    event_13ae53 = null;
  }
  function _0x276485(event) {
    const _0x288480 = Number(event?.button);
    const _0x15069a = _0x37b381 && _0x288480 === 0;
    if (_0x288480 !== 1 && !_0x15069a) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x1d03a4();
    _0xfaad3f();
    event_13ae53 = {
      pointerId: event?.pointerId,
      startX: Number(event?.clientX || 0),
      startY: Number(event?.clientY || 0),
      scrollLeft: Number(element6.scrollLeft || 0),
      scrollTop: Number(element6.scrollTop || 0),
      captureTarget: element6,
      usesSpaceHand: _0x15069a,
      moved: false
    };
    element.classList.add("is-panning");
    element8.classList.add("is-panning");
    element6.setPointerCapture?.(event?.pointerId);
    windowObject?.addEventListener?.("pointermove", _0x17d65f, true);
    windowObject?.addEventListener?.("pointerup", _0x11aa29, true);
    windowObject?.addEventListener?.("pointercancel", _0x11aa29, true);
  }
  function _0x17d65f(event) {
    if (!event_13ae53) {
      return;
    }
    if (event_13ae53.pointerId != null && event?.pointerId != null && event.pointerId !== event_13ae53.pointerId) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    const _0x4ca7d9 = Number(event?.clientX || 0) - event_13ae53.startX;
    const _0x52a947 = Number(event?.clientY || 0) - event_13ae53.startY;
    if (!event_13ae53.moved && Math.hypot(_0x4ca7d9, _0x52a947) >= 2) {
      event_13ae53.moved = true;
      _0x8d8223 = true;
    }
    element6.scrollLeft = event_13ae53.scrollLeft - _0x4ca7d9;
    element6.scrollTop = event_13ae53.scrollTop - _0x52a947;
    _0x2a0dfd();
  }
  function _0x11aa29(event_948b7d) {
    if (!event_13ae53) {
      return;
    }
    if (event_13ae53.pointerId != null && event_948b7d?.pointerId != null && event_948b7d.pointerId !== event_13ae53.pointerId) {
      return;
    }
    event_948b7d?.preventDefault?.();
    event_948b7d?.stopPropagation?.();
    try {
      event_13ae53.captureTarget?.releasePointerCapture?.(event_13ae53.pointerId);
    } catch (error_17b978) {}
    _0xfaad3f();
  }
  function _0x271953(_0x1a22c9) {
    return _0x1a22c9?.code === "Space" || _0x1a22c9?.key === " " || _0x1a22c9?.key === "Space";
  }
  function _0x318933(element_5c9d49) {
    if (!element_5c9d49) {
      return false;
    }
    const _0x15fe4d = String(element_5c9d49.tagName || "").toLowerCase();
    if (["button", "input", "select", "textarea"].includes(_0x15fe4d)) {
      return true;
    }
    if (element_5c9d49.isContentEditable === true) {
      return true;
    }
    return element_5c9d49.closest?.("button, input, select, textarea, [contenteditable='true']") != null;
  }
  function _0x3fbe56(_0x277cc6) {
    _0x37b381 = _0x277cc6 === true;
    element.classList.toggle("is-space-pan-ready", _0x37b381);
  }
  function _0x182dcf() {
    return _0x4554cc(SLOT_LEFT)?.kind === MATERIAL_COMPARISON_KIND_VIDEO && _0x4554cc(SLOT_RIGHT)?.kind === MATERIAL_COMPARISON_KIND_VIDEO;
  }
  function _0x31a91f(event_573bf6) {
    if (!_0x271953(event_573bf6)) {
      return;
    }
    if (!_0x53fbaa && !_0x37b381) {
      return;
    }
    event_573bf6.preventDefault?.();
    event_573bf6.stopPropagation?.();
    _0x26edfc();
    _0x53fbaa = "";
    _0x3fbe56(false);
    if (event_13ae53?.usesSpaceHand) {
      _0x11aa29(event_573bf6);
    }
  }
  function _0x18ef07() {
    materialComparisonViewport.cancelZoom();
    _0x26edfc();
    _0x53fbaa = "";
    _0x3fbe56(false);
    _0x1d03a4();
    _0x11aa29();
    _0x8d8223 = false;
  }
  function _0x4039ef(event_51c513) {
    if (Number(event_51c513?.button) !== 1) {
      return;
    }
    event_51c513.preventDefault?.();
    event_51c513.stopPropagation?.();
  }
  const _0x502733 = () => {
    if (_0x3c21d7) {
      return;
    }
    _0x3c21d7 = true;
    materialComparisonViewport.dispose();
    imageLoadDiagnostics.finish();
    documentObject.removeEventListener?.("keydown", _0x6d6bde, true);
    documentObject.removeEventListener?.("keyup", _0x31a91f, true);
    windowObject?.removeEventListener?.("resize", _0x519d09);
    windowObject?.removeEventListener?.("blur", _0x18ef07);
    windowObject?.removeEventListener?.("aicanvas:active-canvas-changed", _0x502733);
    _0x18ef07();
    for (const _0x422690 of [SLOT_LEFT, SLOT_RIGHT]) {
      const _0x4ed1a5 = _0x3129f(_0x422690);
      _0x4ed1a5.image.removeEventListener("load", _0x4ed1a5.onImageLoad);
      _0x4ed1a5.image.removeEventListener("error", _0x4ed1a5.onImageError);
      const _0x3f2b51 = _0x4554cc(_0x422690);
      const originalUrl = _0x3f2b51?.originalUrl;
      const _0x2d9ec9 = _0x3f2b51?.kind !== MATERIAL_COMPARISON_KIND_VIDEO && !_0x4ed1a5.image.hidden && _0x1d85a8?.put(_0x3f2b51.originalCacheKey, {
        image: _0x4ed1a5.image,
        url: originalUrl,
        revokeUrlOnClose: set.has(originalUrl)
      }, generation);
      if (_0x2d9ec9) {
        set.delete(originalUrl);
      } else {
        _0x4ed1a5.image.removeAttribute?.("src");
      }
    }
    materialComparisonPlaybackController.dispose();
    element.remove();
    _0x2d4a1d?.();
    _0x2d4a1d = null;
    set.forEach(safeRevokeObjectUrl);
    set.clear();
    if (activeMaterialComparisonClose === _0x502733) {
      activeMaterialComparisonClose = null;
    }
  };
  function _0x6d6bde(event) {
    if (event.key === "Escape") {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x502733();
      return;
    }
    if (!_0x271953(event) || _0x318933(event.target)) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x26edfc();
    if (event.repeat) {
      return;
    }
    if (_0x182dcf()) {
      _0x53fbaa = "playback";
      _0x3fbe56(false);
      materialComparisonPlaybackController.togglePlayback(event);
      return;
    }
    _0x53fbaa = "pan";
    _0x3fbe56(true);
  }
  button.addEventListener("click", () => _0x175e1a(MODE_SLIDE));
  button2.addEventListener("click", () => _0x175e1a(MODE_SIDE_BY_SIDE));
  button3.addEventListener("click", _0x502733);
  element8.addEventListener("pointerdown", _0x12193d);
  button4.addEventListener("pointerdown", _0x12193d);
  button4.addEventListener("pointerdown", _0x276485);
  element6.addEventListener("pointerdown", _0x276485);
  element6.addEventListener("auxclick", _0x4039ef);
  button4.addEventListener("auxclick", _0x4039ef);
  element6.addEventListener("scroll", _0x2a0dfd, {
    passive: true
  });
  element5.addEventListener("wheel", materialComparisonViewport.zoomBy, {
    passive: false
  });
  button4.addEventListener("keydown", _0x39ed93);
  [SLOT_LEFT, SLOT_RIGHT].forEach(_0x4a0973 => {
    const _0x38ca30 = _0x3129f(_0x4a0973);
    _0x38ca30.onImageLoad = () => _0x6af538(_0x4a0973, _0x38ca30);
    _0x38ca30.onImageError = () => {
      if (_0x3c21d7 || _0x38ca30.entryKind === MATERIAL_COMPARISON_KIND_VIDEO) {
        return;
      }
      _0xc19381(_0x38ca30);
    };
    _0x38ca30.image.addEventListener("load", _0x38ca30.onImageLoad);
    _0x38ca30.image.addEventListener("error", _0x38ca30.onImageError);
  });
  _0x5c9960.forEach(({
    card: element_86589
  }, _0x394b10) => {
    element_86589.addEventListener("click", () => _0x5f28fb(_0x394b10));
  });
  element12.addEventListener("wheel", event_30a9b1 => {
    const _0x19ea61 = Math.max(0, Number(element12.scrollWidth || 0) - Number(element12.clientWidth || 0));
    if (_0x19ea61 <= 0) {
      return;
    }
    const _0x4e3542 = Number(event_30a9b1.deltaY || event_30a9b1.deltaX || 0);
    if (!_0x4e3542) {
      return;
    }
    const _0x466555 = Number(element12.scrollLeft || 0);
    const _0x650140 = clamp(_0x466555 + _0x4e3542, 0, _0x19ea61);
    if (_0x650140 !== _0x466555) {
      element12.scrollLeft = _0x650140;
    }
    event_30a9b1.preventDefault?.();
    event_30a9b1.stopPropagation?.();
  }, {
    passive: false
  });
  element6.addEventListener("click", event => {
    if (_0x8d8223) {
      _0x8d8223 = false;
      event.preventDefault?.();
      event.stopPropagation?.();
      return;
    }
    if (event.target === element6 || event.target === element7) {
      _0x502733();
    }
  });
  element.addEventListener("click", _0x310a61 => {
    if (_0x310a61.target === element) {
      _0x502733();
    }
  });
  element.addEventListener("contextmenu", event_390c81 => {
    event_390c81.preventDefault?.();
    event_390c81.stopPropagation?.();
  });
  documentObject.addEventListener?.("keydown", _0x6d6bde, true);
  documentObject.addEventListener?.("keyup", _0x31a91f, true);
  windowObject?.addEventListener?.("resize", _0x519d09);
  windowObject?.addEventListener?.("blur", _0x18ef07);
  _0x1f1ccd(SLOT_LEFT, _0x41b185.leftIndex);
  _0x1f1ccd(SLOT_RIGHT, _0x41b185.rightIndex);
  materialComparisonPlaybackController.syncVisibility();
  _0x4966af();
  documentObject.body.appendChild(element);
  _0x519d09();
  _0x2d4a1d = beginModalInteraction({
    root: element,
    onClose: _0x502733,
    onSuspend: _0x502733,
    preferredSelector: ".v2-material-comparison-main"
  });
  activeMaterialComparisonClose = _0x502733;
  windowObject?.addEventListener?.("aicanvas:active-canvas-changed", _0x502733);
  _0x502733.overlay = element;
  _0x502733.assignEntry = _0x5f28fb;
  _0x502733.setMode = _0x175e1a;
  _0x502733.getState = () => ({
    ..._0x41b185
  });
  return _0x502733;
}
