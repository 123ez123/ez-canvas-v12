import AppStoreDefault from "../core/stores/appStore.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { saveOutputBlob } from "./project.js";
import { generateId, screenToWorld, worldToScreen } from "../core/math.js";
import { calcSafeSpawnPosNearNode } from "./nodeSpawn.js";
import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../services/fileService.js";
import { buildCanvasLocalImageFields } from "../services/canvasMediaLocalService.js";
import { localPathToUrl, pickResultLocalPath } from "../utils/localMediaPath.js";
import { buildGenerationStartPatch } from "../core/generationTaskLifecycle.js";
import { buildImageGenerationFailurePatch, buildImageGenerationResultPatch } from "../components/aigenImage/imageGenerationResultRenderer.js";
import { addToolbarPendingResultNodes, persistToolbarResultNodes, updateToolbarResultNode } from "./toolbarPendingResultNodes.js";
import { resolveImageCropSourceUrl } from "./imageCropSourceUrl.js";
import { bindImageOverlayViewportPreview } from "./imageOverlayViewportPreview.js";
export const IMAGE_CROP_MIN_SIZE = 20;
export const IMAGE_CROP_EXPORT_MAX_EDGE = 1280;
function imageCropText(_0xbe332b, _0xddf364 = {}) {
  return t("imageCrop." + _0xbe332b, _0xddf364);
}
function toFiniteNumber(_0x55fd06, _0x22f7cb = 0) {
  const _0x2fbf88 = Number(_0x55fd06);
  if (Number.isFinite(_0x2fbf88)) {
    return _0x2fbf88;
  } else {
    return _0x22f7cb;
  }
}
function clamp(_0x278e7a, _0x3d9343, _0x327bb5) {
  return Math.max(_0x3d9343, Math.min(_0x327bb5, _0x278e7a));
}
function waitForCropBackgroundFrame() {
  return new Promise(_0x77bddf => {
    const requestAnimationFrame = globalThis.window?.requestAnimationFrame || globalThis.requestAnimationFrame;
    if (typeof requestAnimationFrame === "function") {
      requestAnimationFrame(() => _0x77bddf());
      return;
    }
    setTimeout(_0x77bddf, 0);
  });
}
export function buildImageCropOutputSize(_0x4bff08, _0x5ebc1b, {
  maxEdge = IMAGE_CROP_EXPORT_MAX_EDGE
} = {}) {
  const _0x4540e1 = Math.max(1, Math.round(Number(_0x4bff08) || 0));
  const _0x2dd2cc = Math.max(1, Math.round(Number(_0x5ebc1b) || 0));
  const _0x4d9471 = Math.max(1, Math.round(Number(maxEdge) || 0));
  const _0x8157d0 = Math.max(_0x4540e1, _0x2dd2cc);
  if (_0x8157d0 <= _0x4d9471) {
    return {
      width: _0x4540e1,
      height: _0x2dd2cc
    };
  }
  const _0x55d2db = _0x4d9471 / _0x8157d0;
  return {
    width: Math.max(1, Math.round(_0x4540e1 * _0x55d2db)),
    height: Math.max(1, Math.round(_0x2dd2cc * _0x55d2db))
  };
}
export function isLoadedCropImageElement(node) {
  if (!node || String(node.tagName || "").toUpperCase() !== "IMG") {
    return false;
  }
  if (node.complete === false) {
    return false;
  }
  if (String(node.style?.display || "").toLowerCase() === "none") {
    return false;
  }
  const _0x37106e = String(node.dataset?.lodSrc || "").trim();
  if (_0x37106e === "thumb" || _0x37106e === "placeholder") {
    return false;
  }
  return Math.max(0, Math.round(Number(node.naturalWidth || node.width || 0))) > 0 && Math.max(0, Math.round(Number(node.naturalHeight || node.height || 0))) > 0;
}
export function findLoadedCropImageElement(_0x330abe, _0x1fed3a = globalThis.document) {
  const _0x18a178 = String(_0x330abe || "").trim();
  if (!_0x18a178 || !_0x1fed3a?.getElementById) {
    return null;
  }
  const elementById = _0x1fed3a.getElementById(_0x18a178);
  if (!elementById?.querySelector) {
    return null;
  }
  for (const _0x205963 of [".node-img", "img"]) {
    const _0x3b73e5 = elementById.querySelector(_0x205963);
    if (isLoadedCropImageElement(_0x3b73e5)) {
      return _0x3b73e5;
    }
  }
  return null;
}
function normalizeCropNodeBounds(node) {
  if (!node || typeof node !== "object") {
    return null;
  }
  const _0x447bc7 = toFiniteNumber(node.x);
  const _0x34daa1 = toFiniteNumber(node.y);
  const _0x39fdd9 = Math.max(0, toFiniteNumber(node.width ?? node.w));
  const _0x4df54a = Math.max(0, toFiniteNumber(node.height ?? node.h));
  if (!(_0x39fdd9 > 0) || !(_0x4df54a > 0)) {
    return null;
  }
  return {
    x: _0x447bc7,
    y: _0x34daa1,
    width: _0x39fdd9,
    height: _0x4df54a,
    right: _0x447bc7 + _0x39fdd9,
    bottom: _0x34daa1 + _0x4df54a
  };
}
function normalizeCropAspectRatio(_0x5a9379) {
  const _0x471871 = Number(_0x5a9379);
  if (Number.isFinite(_0x471871) && _0x471871 > 0) {
    return _0x471871;
  } else {
    return null;
  }
}
function clampPointToNode(_0x2a985a, _0x51b3dd) {
  return {
    x: clamp(toFiniteNumber(_0x2a985a?.x), _0x51b3dd.x, _0x51b3dd.right),
    y: clamp(toFiniteNumber(_0x2a985a?.y), _0x51b3dd.y, _0x51b3dd.bottom)
  };
}
export function buildImageCropDragRect({
  startPoint: _0x126215,
  currentPoint: _0x177c0f,
  node: _0x33b896,
  aspectRatio = null,
  minSize = IMAGE_CROP_MIN_SIZE
} = {}) {
  const cropNodeBounds = normalizeCropNodeBounds(_0x33b896);
  if (!cropNodeBounds) {
    return null;
  }
  const _0x57ae3d = clampPointToNode(_0x126215, cropNodeBounds);
  const _0x4bd865 = clampPointToNode(_0x177c0f, cropNodeBounds);
  const _0x506f64 = _0x4bd865.x - _0x57ae3d.x;
  const _0x1a8fe0 = _0x4bd865.y - _0x57ae3d.y;
  const _0x1e8bff = _0x506f64 < 0 ? -1 : 1;
  const _0x3cf48f = _0x1a8fe0 < 0 ? -1 : 1;
  let _0x5016e7 = Math.abs(_0x506f64);
  let _0x8d1840 = Math.abs(_0x1a8fe0);
  const cropAspectRatio = normalizeCropAspectRatio(aspectRatio);
  if (cropAspectRatio) {
    const _0x3db73d = _0x1e8bff < 0 ? _0x57ae3d.x - cropNodeBounds.x : cropNodeBounds.right - _0x57ae3d.x;
    const _0x1c13dc = _0x3cf48f < 0 ? _0x57ae3d.y - cropNodeBounds.y : cropNodeBounds.bottom - _0x57ae3d.y;
    if (_0x5016e7 > 0 && _0x8d1840 > 0) {
      if (_0x5016e7 / _0x8d1840 > cropAspectRatio) {
        _0x5016e7 = _0x8d1840 * cropAspectRatio;
      } else {
        _0x8d1840 = _0x5016e7 / cropAspectRatio;
      }
    } else if (_0x5016e7 > 0) {
      _0x8d1840 = _0x5016e7 / cropAspectRatio;
    } else if (_0x8d1840 > 0) {
      _0x5016e7 = _0x8d1840 * cropAspectRatio;
    }
    if (_0x5016e7 > _0x3db73d) {
      _0x5016e7 = _0x3db73d;
      _0x8d1840 = _0x5016e7 / cropAspectRatio;
    }
    if (_0x8d1840 > _0x1c13dc) {
      _0x8d1840 = _0x1c13dc;
      _0x5016e7 = _0x8d1840 * cropAspectRatio;
    }
  }
  if (!(_0x5016e7 > 0) || !(_0x8d1840 > 0)) {
    return null;
  }
  const _0x21352c = {
    x: _0x1e8bff < 0 ? _0x57ae3d.x - _0x5016e7 : _0x57ae3d.x,
    y: _0x3cf48f < 0 ? _0x57ae3d.y - _0x8d1840 : _0x57ae3d.y,
    w: _0x5016e7,
    h: _0x8d1840
  };
  const _0x2f861b = Math.max(0, toFiniteNumber(minSize, IMAGE_CROP_MIN_SIZE));
  return {
    rect: _0x21352c,
    isValid: _0x21352c.w >= _0x2f861b && _0x21352c.h >= _0x2f861b
  };
}
const ImageCropController = {
  active: false,
  nodeData: null,
  cropRect: {
    x: 0,
    y: 0,
    w: 0,
    h: 0
  },
  aspectRatio: null,
  overlayEl: null,
  boxEl: null,
  toolbarEl: null,
  ratioMenuEl: null,
  _unsubscribe: null,
  _unsubscribeViewportPreview: null,
  _unsubscribeLocale: null,
  _view: null,
  _redrawSelection: null,
  _isProcessingCrop: false,
  init(_0x3677c1) {
    if (this.active) {
      return;
    }
    const stateRaw = AppStoreDefault.getStateRaw();
    const _0x15b67b = stateRaw.nodes?.[_0x3677c1];
    if (!_0x15b67b) {
      return;
    }
    this.active = true;
    this.nodeData = _0x15b67b;
    this._isProcessingCrop = false;
    this.aspectRatio = null;
    this._view = {
      viewport: stateRaw.viewport,
      node: _0x15b67b
    };
    this._redrawSelection = null;
    const _0x3decfd = 0.1;
    this.cropRect = {
      x: _0x15b67b.x + _0x15b67b.width * _0x3decfd / 2,
      y: _0x15b67b.y + _0x15b67b.height * _0x3decfd / 2,
      w: _0x15b67b.width * (1 - _0x3decfd),
      h: _0x15b67b.height * (1 - _0x3decfd)
    };
    const _0x5cf475 = () => {
      this._createUI();
      this._bindEvents();
      this._unsubscribe = AppStoreDefault.subscribeSelector(_0x3ef06b => {
        const _0x57aa2a = _0x3ef06b.nodes?.[_0x3677c1];
        const viewport = _0x3ef06b.viewport || {
          x: 0,
          y: 0,
          zoom: 1
        };
        return {
          hasNode: !!_0x57aa2a,
          nx: _0x57aa2a ? _0x57aa2a.x : 0,
          ny: _0x57aa2a ? _0x57aa2a.y : 0,
          nw: _0x57aa2a ? _0x57aa2a.width : 0,
          nh: _0x57aa2a ? _0x57aa2a.height : 0,
          vx: viewport.x,
          vy: viewport.y,
          vz: viewport.zoom || 1,
          vox: viewport._screenOriginX || 0,
          voy: viewport._screenOriginY || 0
        };
      }, _0x20b6cd => {
        if (!_0x20b6cd?.hasNode) {
          return;
        }
        const _0x2c720c = AppStoreDefault.getStateRaw().nodes?.[_0x3677c1];
        if (!_0x2c720c) {
          return;
        }
        this._view = {
          viewport: {
            x: _0x20b6cd.vx,
            y: _0x20b6cd.vy,
            zoom: _0x20b6cd.vz,
            _screenOriginX: _0x20b6cd.vox,
            _screenOriginY: _0x20b6cd.voy
          },
          node: _0x2c720c
        };
        this._updateView(this._view);
      });
      this._unsubscribeViewportPreview = bindImageOverlayViewportPreview({
        getView: () => this._view,
        updateView: _0x337981 => {
          this._view = _0x337981;
          this._updateView(_0x337981);
        }
      });
      requestAnimationFrame(() => {
        if (this.overlayEl) {
          this.overlayEl.classList.add("visible");
        }
        if (this.dimMaskEl) {
          this.dimMaskEl.classList.add("visible");
        }
      });
    };
    _0x5cf475();
  },
  _createUI() {
    const documentFragment = document.createDocumentFragment();
    const element = document.createElement("div");
    element.className = "v2-crop-overlay";
    element.style.willChange = "opacity";
    const element2 = document.createElement("div");
    element2.className = "v2-crop-dim-mask";
    const element3 = document.createElement("div");
    element3.className = "v2-crop-container";
    element3.style.transform = "translateZ(0)";
    const element4 = document.createElement("div");
    element4.className = "v2-crop-box";
    element4.style.willChange = "transform, width, height";
    element4.style.transform = "translateZ(0)";
    const element5 = document.createElement("div");
    element5.className = "v2-crop-grid";
    element5.replaceChildren();
    for (let _0x574b95 = 0; _0x574b95 < 9; _0x574b95++) {
      element5.appendChild(document.createElement("div"));
    }
    element4.appendChild(element5);
    const _0x32703d = ["tl", "tm", "tr", "rm", "br", "bm", "bl", "lm"];
    _0x32703d.forEach(_0x788ca8 => {
      const element6 = document.createElement("div");
      element6.className = "v2-crop-handle " + _0x788ca8;
      element6.dataset.handle = _0x788ca8;
      element4.appendChild(element6);
    });
    element3.appendChild(element4);
    element.appendChild(element3);
    documentFragment.appendChild(element2);
    documentFragment.appendChild(element);
    const element6 = document.createElement("div");
    element6.className = "v2-crop-size-label";
    element6.textContent = "-- x --";
    documentFragment.appendChild(element6);
    this.sizeLabelEl = element6;
    this.dimMaskEl = element2;
    const element7 = document.createElement("div");
    element7.className = "v2-crop-toolbar";
    element7.style.willChange = "opacity, transform";
    const _0x29dddc = "http://www.w3.org/2000/svg";
    const _0xc330e2 = (_0x2029ea, _0x21071b, _0x55eb75) => {
      const elementNS = document.createElementNS(_0x29dddc, "svg");
      elementNS.setAttribute("width", String(_0x2029ea));
      elementNS.setAttribute("height", String(_0x21071b));
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "none");
      elementNS.setAttribute("stroke", "currentColor");
      elementNS.setAttribute("stroke-width", String(_0x55eb75));
      return elementNS;
    };
    const element8 = document.createElement("button");
    element8.className = "v2-crop-toolbar-btn exit";
    element8.title = imageCropText("actions.exit");
    const element_2a3cf4 = _0xc330e2(18, 18, 2);
    const elementNS = document.createElementNS(_0x29dddc, "path");
    elementNS.setAttribute("d", "M18 6L6 18");
    const elementNS2 = document.createElementNS(_0x29dddc, "path");
    elementNS2.setAttribute("d", "M6 6l12 12");
    element_2a3cf4.appendChild(elementNS);
    element_2a3cf4.appendChild(elementNS2);
    element8.appendChild(element_2a3cf4);
    const element9 = document.createElement("div");
    element9.className = "v2-crop-divider";
    const element10 = document.createElement("div");
    element10.className = "v2-expand-wrap";
    const element11 = document.createElement("button");
    element11.className = "v2-crop-toolbar-btn ratio-toggle";
    const element_5df0ac = _0xc330e2(16, 16, 2);
    const elementNS3 = document.createElementNS(_0x29dddc, "rect");
    elementNS3.setAttribute("x", "3");
    elementNS3.setAttribute("y", "3");
    elementNS3.setAttribute("width", "18");
    elementNS3.setAttribute("height", "18");
    elementNS3.setAttribute("rx", "2");
    const elementNS4 = document.createElementNS(_0x29dddc, "path");
    elementNS4.setAttribute("d", "M3 9h18M9 21V9");
    element_5df0ac.appendChild(elementNS3);
    element_5df0ac.appendChild(elementNS4);
    const element12 = document.createElement("span");
    element12.className = "ratio-text";
    element12.textContent = imageCropText("ratios.free");
    element11.appendChild(element_5df0ac);
    element11.appendChild(element12);
    const element13 = document.createElement("div");
    element13.className = "floating-menu v2-expand-menu v2-crop-ratio-menu";
    const _0x1c2bdf = [{
      v: "free",
      key: "free",
      active: true
    }, {
      v: "original",
      key: "original"
    }, {
      v: "21:9",
      t: "21:9"
    }, {
      v: "16:9",
      t: "16:9"
    }, {
      v: "9:16",
      t: "9:16"
    }, {
      v: "4:3",
      t: "4:3"
    }, {
      v: "3:4",
      t: "3:4"
    }, {
      v: "1:1",
      t: "1:1"
    }];
    _0x1c2bdf.forEach(_0x79e08b => {
      const element14 = document.createElement("div");
      element14.className = "floating-menu-item v2-expand-menu-item v2-crop-ratio-item" + (_0x79e08b.active ? " active" : "");
      element14.dataset.ratio = _0x79e08b.v;
      if (_0x79e08b.key) {
        element14.dataset.ratioLabelKey = _0x79e08b.key;
      }
      const element15 = document.createElement("span");
      element15.className = "floating-menu-label";
      element15.textContent = _0x79e08b.key ? imageCropText("ratios." + _0x79e08b.key) : _0x79e08b.t;
      element14.appendChild(element15);
      element13.appendChild(element14);
    });
    element10.appendChild(element11);
    element10.appendChild(element13);
    const element14 = document.createElement("div");
    element14.className = "v2-crop-divider";
    const element15 = document.createElement("button");
    element15.className = "v2-crop-toolbar-btn confirm";
    const element_2970de = _0xc330e2(18, 18, 2);
    const elementNS5 = document.createElementNS(_0x29dddc, "polyline");
    elementNS5.setAttribute("points", "20 6 9 17 4 12");
    element_2970de.appendChild(elementNS5);
    element15.appendChild(element_2970de);
    element15.appendChild(document.createTextNode(" " + imageCropText("actions.confirm")));
    element7.appendChild(element8);
    element7.appendChild(element9);
    element7.appendChild(element10);
    element7.appendChild(element14);
    element7.appendChild(element15);
    document.body.appendChild(documentFragment);
    document.body.appendChild(element7);
    this.overlayEl = element;
    this.boxEl = element4;
    this.toolbarEl = element7;
    this.ratioMenuEl = element13;
    this._subscribeLocaleChanges();
    this._syncLocaleTexts();
    requestAnimationFrame(() => {
      if (this._containerEl) {
        this._containerEl._lastTransform = null;
      }
      if (this.boxEl) {
        this.boxEl._lastTransform = null;
      }
      this._updateView();
    });
  },
  _updateView(_0x5a75b3 = this._view) {
    if (!this.active) {
      return;
    }
    const node = _0x5a75b3?.node;
    const viewport = _0x5a75b3?.viewport;
    if (!node) {
      return;
    }
    this.nodeData = node;
    const _0xbad763 = worldToScreen(this.nodeData.x, this.nodeData.y, viewport);
    const _0x469060 = {
      w: Math.round(this.nodeData.width * viewport.zoom),
      h: Math.round(this.nodeData.height * viewport.zoom)
    };
    if (!this._containerEl) {
      this._containerEl = this.overlayEl.querySelector(".v2-crop-container");
    }
    const _containerEl = this._containerEl;
    const _0x4813ed = "translate(" + Math.round(_0xbad763.x) + "px, " + Math.round(_0xbad763.y) + "px) translateZ(0)";
    if (_containerEl._lastTransform !== _0x4813ed) {
      _containerEl.style.transform = _0x4813ed;
      _containerEl._lastTransform = _0x4813ed;
    }
    _containerEl.style.width = _0x469060.w + "px";
    _containerEl.style.height = _0x469060.h + "px";
    _containerEl.style.position = "fixed";
    const _0xd6776a = {
      x: Math.max(0, Math.round((this.cropRect.x - this.nodeData.x) * viewport.zoom)),
      y: Math.max(0, Math.round((this.cropRect.y - this.nodeData.y) * viewport.zoom)),
      w: Math.round(this.cropRect.w * viewport.zoom),
      h: Math.round(this.cropRect.h * viewport.zoom)
    };
    if (_0xd6776a.x + _0xd6776a.w > _0x469060.w) {
      _0xd6776a.w = _0x469060.w - _0xd6776a.x;
    }
    if (_0xd6776a.y + _0xd6776a.h > _0x469060.h) {
      _0xd6776a.h = _0x469060.h - _0xd6776a.y;
    }
    const _0x3c4ee0 = "translate(" + _0xd6776a.x + "px, " + _0xd6776a.y + "px) translateZ(0)";
    if (this.boxEl._lastTransform !== _0x3c4ee0) {
      this.boxEl.style.transform = _0x3c4ee0;
      this.boxEl._lastTransform = _0x3c4ee0;
    }
    this.boxEl.style.width = _0xd6776a.w + "px";
    this.boxEl.style.height = _0xd6776a.h + "px";
    this.boxEl.style.left = "0";
    this.boxEl.style.top = "0";
    if (this.sizeLabelEl) {
      const _0x55fe48 = Math.round(this.cropRect.w);
      const _0x5c2796 = Math.round(this.cropRect.h);
      this.sizeLabelEl.textContent = _0x55fe48 + " × " + _0x5c2796;
      const _0x22a72b = _0xbad763.y + _0xd6776a.y - 32;
      const _0x57ce2b = _0xbad763.x + _0xd6776a.x + _0xd6776a.w / 2;
      this.sizeLabelEl.style.top = _0x22a72b + "px";
      this.sizeLabelEl.style.left = _0x57ce2b + "px";
    }
    if (this.toolbarEl) {
      const _0x3edf05 = _0xbad763.y + _0x469060.h + viewport.zoom * 14;
      const _0x1349ae = _0xbad763.x + _0x469060.w / 2;
      this.toolbarEl.style.top = _0x3edf05 + "px";
      this.toolbarEl.style.left = _0x1349ae + "px";
      this.toolbarEl.style.transform = "translateX(-50%)";
    }
    if (this.dimMaskEl) {
      const _0x391670 = _0xbad763.x + _0xd6776a.x;
      const _0xf4dbe1 = _0xbad763.y + _0xd6776a.y;
      const w = _0xd6776a.w;
      const h = _0xd6776a.h;
      const _0x4336ce = "polygon(\n        0% 0%, 100% 0%, 100% 100%, 0% 100%,\n        0% 0%,\n        " + _0x391670 + "px " + _0xf4dbe1 + "px,\n        " + _0x391670 + "px " + (_0xf4dbe1 + h) + "px,\n        " + (_0x391670 + w) + "px " + (_0xf4dbe1 + h) + "px,\n        " + (_0x391670 + w) + "px " + _0xf4dbe1 + "px,\n        " + _0x391670 + "px " + _0xf4dbe1 + "px\n      )";
      this.dimMaskEl.style.clipPath = _0x4336ce;
    }
  },
  _applyRedrawVisualState() {
    const mode = this._redrawSelection?.mode || "";
    const _0x3fb9fd = mode === "armed" || mode === "dragging";
    const _0x43e7cb = mode === "dragging";
    for (const _0xa6dc of [this.overlayEl, this.dimMaskEl, this.sizeLabelEl]) {
      _0xa6dc?.classList?.toggle("is-redraw-armed", _0x3fb9fd);
      _0xa6dc?.classList?.toggle("is-redraw-dragging", _0x43e7cb);
    }
  },
  _isPointInsideNode(_0x129db1) {
    if (!this.nodeData || !_0x129db1) {
      return false;
    }
    return _0x129db1.x >= this.nodeData.x && _0x129db1.x <= this.nodeData.x + this.nodeData.width && _0x129db1.y >= this.nodeData.y && _0x129db1.y <= this.nodeData.y + this.nodeData.height;
  },
  _getWorldPointFromEvent(event) {
    const viewport = this._view?.viewport || {
      x: 0,
      y: 0,
      zoom: 1
    };
    return screenToWorld(event.clientX, event.clientY, viewport);
  },
  _enterRedrawSelectionMode() {
    if (!this.active) {
      return;
    }
    const mode = this._redrawSelection?.mode || "";
    if (mode === "dragging") {
      return;
    }
    if (mode !== "armed") {
      this._redrawSelection = {
        mode: "armed",
        previousRect: {
          ...this.cropRect
        },
        pointerId: null,
        startPoint: null
      };
    }
    this._applyRedrawVisualState();
  },
  _exitRedrawSelectionMode({
    restore = true
  } = {}) {
    const previousRect = this._redrawSelection?.previousRect;
    this._redrawSelection = null;
    if (restore && previousRect) {
      this.cropRect = {
        ...previousRect
      };
      this._updateView(this._view);
    }
    this._applyRedrawVisualState();
  },
  _beginRedrawSelection(event_23e788) {
    const _0x10cce6 = this._getWorldPointFromEvent(event_23e788);
    if (!this._isPointInsideNode(_0x10cce6)) {
      return false;
    }
    const previousRect = this._redrawSelection?.previousRect || {
      ...this.cropRect
    };
    this._redrawSelection = {
      mode: "dragging",
      previousRect: previousRect,
      pointerId: event_23e788.pointerId,
      startPoint: _0x10cce6,
      lastResult: null
    };
    this.cropRect = {
      x: _0x10cce6.x,
      y: _0x10cce6.y,
      w: 0,
      h: 0
    };
    this._applyRedrawVisualState();
    this._updateView(this._view);
    this.overlayEl?.setPointerCapture?.(event_23e788.pointerId);
    return true;
  },
  _updateRedrawSelection(_0xc03b71) {
    const _redrawSelection = this._redrawSelection;
    if (_redrawSelection?.mode !== "dragging") {
      return;
    }
    const _0x5c6251 = this._getWorldPointFromEvent(_0xc03b71);
    const imageCropDragRect = buildImageCropDragRect({
      startPoint: _redrawSelection.startPoint,
      currentPoint: _0x5c6251,
      node: this.nodeData,
      aspectRatio: this.aspectRatio,
      minSize: IMAGE_CROP_MIN_SIZE
    });
    _redrawSelection.lastResult = imageCropDragRect;
    if (imageCropDragRect?.rect) {
      this.cropRect = {
        ...imageCropDragRect.rect
      };
      this._updateView(this._view);
    }
  },
  _finishRedrawSelection(_0x2fc191, {
    cancel = false
  } = {}) {
    const _redrawSelection = this._redrawSelection;
    if (_redrawSelection?.mode !== "dragging") {
      return;
    }
    if (!cancel) {
      this._updateRedrawSelection(_0x2fc191);
    }
    const lastResult = _redrawSelection.lastResult;
    const previousRect = _redrawSelection.previousRect;
    const _0x368187 = !cancel && lastResult?.isValid && lastResult?.rect ? {
      ...lastResult.rect
    } : previousRect;
    this._redrawSelection = null;
    if (_0x368187) {
      this.cropRect = {
        ..._0x368187
      };
    }
    try {
      this.overlayEl?.releasePointerCapture?.(_redrawSelection.pointerId);
    } catch {}
    this._applyRedrawVisualState();
    this._updateView(this._view);
  },
  _bindEvents() {
    const _0x2350af = event_24b61d => event_24b61d.stopPropagation();
    this.overlayEl.addEventListener("wheel", _0x2350af, {
      passive: false
    });
    const _0x5850b6 = () => this._updateView(this._view);
    window.addEventListener("resize", _0x5850b6);
    let _0x39b91e = false;
    let _0x4de7fb = {
      x: 0,
      y: 0
    };
    let _0x4ea26b = {
      ...this.cropRect
    };
    let _0x33f84d = null;
    const _0x211e4d = _0x276f0b => {
      if (_0x276f0b.key === "Escape") {
        if (this._redrawSelection?.mode === "dragging") {
          this._finishRedrawSelection(_0x276f0b, {
            cancel: true
          });
          return;
        }
        this.exit();
        return;
      }
      if (_0x276f0b.key === "Control" && !_0x39b91e && !_0x33f84d) {
        this._enterRedrawSelectionMode();
      }
    };
    window.addEventListener("keydown", _0x211e4d);
    const _0x355841 = _0x36a176 => {
      if (_0x36a176.key !== "Control") {
        return;
      }
      if (this._redrawSelection?.mode === "armed") {
        this._exitRedrawSelectionMode({
          restore: true
        });
      }
    };
    window.addEventListener("keyup", _0x355841);
    const _0x3bb335 = event_4c4248 => {
      if (!event_4c4248.ctrlKey || _0x39b91e || _0x33f84d) {
        return;
      }
      if (!this._beginRedrawSelection(event_4c4248)) {
        return;
      }
      event_4c4248.preventDefault();
      event_4c4248.stopPropagation();
    };
    const _0x3a32f9 = event_4d6394 => {
      if (this._redrawSelection?.mode !== "dragging" || this._redrawSelection.pointerId !== event_4d6394.pointerId) {
        return;
      }
      event_4d6394.preventDefault();
      event_4d6394.stopPropagation();
      this._updateRedrawSelection(event_4d6394);
    };
    const _0x139a53 = event_1e4489 => {
      if (this._redrawSelection?.mode !== "dragging" || this._redrawSelection.pointerId !== event_1e4489.pointerId) {
        return;
      }
      event_1e4489.preventDefault();
      event_1e4489.stopPropagation();
      this._finishRedrawSelection(event_1e4489);
    };
    const _0x5d819b = event_5cecc7 => {
      if (this._redrawSelection?.mode !== "dragging" || this._redrawSelection.pointerId !== event_5cecc7.pointerId) {
        return;
      }
      event_5cecc7.preventDefault();
      event_5cecc7.stopPropagation();
      this._finishRedrawSelection(event_5cecc7, {
        cancel: true
      });
    };
    this.overlayEl.addEventListener("pointerdown", _0x3bb335, true);
    this.overlayEl.addEventListener("pointermove", _0x3a32f9, true);
    this.overlayEl.addEventListener("pointerup", _0x139a53, true);
    this.overlayEl.addEventListener("pointercancel", _0x5d819b, true);
    this.boxEl.addEventListener("pointerdown", event => {
      if (event.target.classList.contains("v2-crop-handle")) {
        return;
      }
      if (event.ctrlKey) {
        return;
      }
      event.stopPropagation();
      _0x39b91e = true;
      _0x4de7fb = {
        x: event.clientX,
        y: event.clientY
      };
      _0x4ea26b = {
        ...this.cropRect
      };
      this.boxEl.setPointerCapture(event.pointerId);
    });
    this.boxEl.addEventListener("pointermove", event => {
      if (!_0x39b91e) {
        return;
      }
      const zoom = this._view?.viewport?.zoom || 1;
      const _0x5e5c58 = (event.clientX - _0x4de7fb.x) / zoom;
      const _0x3fbff1 = (event.clientY - _0x4de7fb.y) / zoom;
      let _0x44af30 = _0x4ea26b.x + _0x5e5c58;
      let _0x7377fa = _0x4ea26b.y + _0x3fbff1;
      const _0xb8d7de = IMAGE_CROP_MIN_SIZE;
      const _0x425dca = IMAGE_CROP_MIN_SIZE;
      _0x44af30 = Math.max(this.nodeData.x, Math.min(_0x44af30, this.nodeData.x + this.nodeData.width - this.cropRect.w));
      _0x7377fa = Math.max(this.nodeData.y, Math.min(_0x7377fa, this.nodeData.y + this.nodeData.height - this.cropRect.h));
      this.cropRect.x = _0x44af30;
      this.cropRect.y = _0x7377fa;
      this._updateView(this._view);
    });
    const _0xea0d3d = () => {
      _0x39b91e = false;
    };
    this.boxEl.addEventListener("pointerup", _0xea0d3d);
    this.boxEl.addEventListener("pointercancel", _0xea0d3d);
    this.boxEl.addEventListener("pointerdown", event => {
      const _0x91909 = event.target.closest(".v2-crop-handle");
      if (!_0x91909) {
        return;
      }
      if (event.ctrlKey) {
        return;
      }
      event.stopPropagation();
      _0x33f84d = _0x91909.dataset.handle;
      _0x4de7fb = {
        x: event.clientX,
        y: event.clientY
      };
      _0x4ea26b = {
        ...this.cropRect
      };
      _0x91909.setPointerCapture(event.pointerId);
    });
    this.boxEl.addEventListener("pointermove", event => {
      if (!_0x33f84d) {
        return;
      }
      const zoom = this._view?.viewport?.zoom || 1;
      const _0x283968 = (event.clientX - _0x4de7fb.x) / zoom;
      const _0x404105 = (event.clientY - _0x4de7fb.y) / zoom;
      let {
        x: x,
        y: y,
        w: w,
        h: h
      } = _0x4ea26b;
      const _0x5be722 = (_0x4ce789, _0x68458a) => {
        const _0x5e7c42 = IMAGE_CROP_MIN_SIZE;
        if (_0x68458a) {
          const _0x13d414 = _0x4ea26b.x + _0x4ea26b.w - _0x5e7c42;
          x = Math.max(this.nodeData.x, Math.min(_0x4ea26b.x + _0x283968, _0x13d414));
          w = _0x4ea26b.w - (x - _0x4ea26b.x);
        } else {
          w = Math.max(_0x5e7c42, Math.min(_0x4ce789, this.nodeData.x + this.nodeData.width - x));
        }
      };
      const _0x29c8a8 = (_0x301f33, _0x4f69ae) => {
        const _0x49e6a8 = IMAGE_CROP_MIN_SIZE;
        if (_0x4f69ae) {
          const _0x2fc5bc = _0x4ea26b.y + _0x4ea26b.h - _0x49e6a8;
          y = Math.max(this.nodeData.y, Math.min(_0x4ea26b.y + _0x404105, _0x2fc5bc));
          h = _0x4ea26b.h - (y - _0x4ea26b.y);
        } else {
          h = Math.max(_0x49e6a8, Math.min(_0x301f33, this.nodeData.y + this.nodeData.height - y));
        }
      };
      if (_0x33f84d.includes("r")) {
        _0x5be722(_0x4ea26b.w + _0x283968, false);
      }
      if (_0x33f84d.includes("l")) {
        _0x5be722(_0x4ea26b.w - _0x283968, true);
      }
      if (_0x33f84d.includes("b")) {
        _0x29c8a8(_0x4ea26b.h + _0x404105, false);
      }
      if (_0x33f84d.includes("t")) {
        _0x29c8a8(_0x4ea26b.h - _0x404105, true);
      }
      if (this.aspectRatio) {
        if (_0x33f84d === "tm" || _0x33f84d === "bm" || _0x33f84d === "lm" || _0x33f84d === "rm") {
          if (_0x33f84d.includes("m")) {
            if (_0x33f84d === "tm" || _0x33f84d === "bm") {
              w = h * this.aspectRatio;
              x = _0x4ea26b.x + (_0x4ea26b.w - w) / 2;
            } else {
              h = w / this.aspectRatio;
              y = _0x4ea26b.y + (_0x4ea26b.h - h) / 2;
            }
          }
        } else {
          const _0x5c669e = w / h;
          if (_0x5c669e > this.aspectRatio) {
            h = w / this.aspectRatio;
          } else {
            w = h * this.aspectRatio;
          }
          if (_0x33f84d.includes("t")) {
            y = _0x4ea26b.y + _0x4ea26b.h - h;
          }
          if (_0x33f84d.includes("l")) {
            x = _0x4ea26b.x + _0x4ea26b.w - w;
          }
        }
        if (x < this.nodeData.x) {
          x = this.nodeData.x;
          w = h * this.aspectRatio;
        }
        if (y < this.nodeData.y) {
          y = this.nodeData.y;
          h = w / this.aspectRatio;
        }
        if (x + w > this.nodeData.x + this.nodeData.width) {
          w = this.nodeData.x + this.nodeData.width - x;
          h = w / this.aspectRatio;
        }
        if (y + h > this.nodeData.y + this.nodeData.height) {
          h = this.nodeData.y + this.nodeData.height - y;
          w = h * this.aspectRatio;
        }
      }
      this.cropRect = {
        x: x,
        y: y,
        w: w,
        h: h
      };
      this._updateView();
    });
    const _0x137720 = () => {
      _0x33f84d = null;
    };
    this.boxEl.addEventListener("pointerup", _0x137720);
    this.boxEl.addEventListener("pointercancel", _0x137720);
    this.toolbarEl.querySelector(".exit").onclick = () => this.exit();
    const _0x204fec = this.toolbarEl.querySelector(".ratio-toggle");
    _0x204fec.onclick = event_2bcac3 => {
      event_2bcac3.stopPropagation();
      this.ratioMenuEl.classList.toggle("open");
    };
    this.ratioMenuEl.onclick = _0x5ebc5d => {
      const element_192f82 = _0x5ebc5d.target.closest(".v2-crop-ratio-item");
      if (!element_192f82) {
        return;
      }
      this.ratioMenuEl.querySelectorAll(".v2-crop-ratio-item").forEach(element_4d3914 => element_4d3914.classList.remove("active"));
      element_192f82.classList.add("active");
      this.ratioMenuEl.classList.remove("open");
      const ratio = element_192f82.dataset.ratio;
      const textContent = element_192f82.querySelector(".floating-menu-label")?.textContent || element_192f82.textContent;
      this.toolbarEl.querySelector(".ratio-text").textContent = textContent;
      if (ratio === "free") {
        this.aspectRatio = null;
        this._updateView(this._view);
        return;
      }
      if (ratio === "original") {
        this.aspectRatio = this.nodeData.width / this.nodeData.height;
      } else {
        const [_0x376015, _0xd83195] = ratio.split(":").map(Number);
        if (!Number.isFinite(_0x376015) || !Number.isFinite(_0xd83195) || _0x376015 <= 0 || _0xd83195 <= 0) {
          this.aspectRatio = null;
          this._updateView(this._view);
          return;
        }
        this.aspectRatio = _0x376015 / _0xd83195;
      }
      let w = this.cropRect.w;
      let _0x597e45 = w / this.aspectRatio;
      if (_0x597e45 > this.nodeData.height) {
        _0x597e45 = this.nodeData.height;
        w = _0x597e45 * this.aspectRatio;
      }
      if (w > this.nodeData.width) {
        w = this.nodeData.width;
        _0x597e45 = w / this.aspectRatio;
      }
      this.cropRect.w = w;
      this.cropRect.h = _0x597e45;
      this.cropRect.x = this.nodeData.x + (this.nodeData.width - w) / 2;
      this.cropRect.y = this.nodeData.y + (this.nodeData.height - _0x597e45) / 2;
      this._updateView(this._view);
    };
    this.toolbarEl.querySelector(".confirm").onclick = () => this.confirm();
    const _0x130e6b = _0x5d7943 => {
      if (!this.ratioMenuEl.contains(_0x5d7943.target) && !_0x204fec.contains(_0x5d7943.target)) {
        this.ratioMenuEl.classList.remove("open");
      }
    };
    document.addEventListener("pointerdown", _0x130e6b);
    this.cleanup = () => {
      window.removeEventListener("resize", _0x5850b6);
      window.removeEventListener("keydown", _0x211e4d);
      window.removeEventListener("keyup", _0x355841);
      document.removeEventListener("pointerdown", _0x130e6b);
      this.overlayEl.removeEventListener("wheel", _0x2350af);
      this.overlayEl.removeEventListener("pointerdown", _0x3bb335, true);
      this.overlayEl.removeEventListener("pointermove", _0x3a32f9, true);
      this.overlayEl.removeEventListener("pointerup", _0x139a53, true);
      this.overlayEl.removeEventListener("pointercancel", _0x5d819b, true);
    };
  },
  _subscribeLocaleChanges() {
    if (this._unsubscribeLocale) {
      return;
    }
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
  },
  _setButtonText(element_156f27, _0x59b762) {
    if (!element_156f27) {
      return;
    }
    const _0x23591e = Array.from(element_156f27.childNodes).find(_0x3062e4 => _0x3062e4.nodeType === 3);
    if (_0x23591e) {
      _0x23591e.textContent = " " + _0x59b762;
      return;
    }
    element_156f27.appendChild(document.createTextNode(" " + _0x59b762));
  },
  _syncLocaleTexts() {
    if (!this.toolbarEl) {
      return;
    }
    const _0x36c38a = this.toolbarEl.querySelector(".exit");
    if (_0x36c38a) {
      _0x36c38a.title = imageCropText("actions.exit");
    }
    this.ratioMenuEl?.querySelectorAll(".v2-crop-ratio-item[data-ratio-label-key]").forEach(element_3e4d21 => {
      const ratioLabelKey = element_3e4d21.dataset.ratioLabelKey;
      const _0x5bea0f = element_3e4d21.querySelector(".floating-menu-label");
      if (ratioLabelKey && _0x5bea0f) {
        _0x5bea0f.textContent = imageCropText("ratios." + ratioLabelKey);
      }
    });
    const _0x4ae434 = this.ratioMenuEl?.querySelector(".v2-crop-ratio-item.active .floating-menu-label");
    const _0x3e4778 = this.toolbarEl.querySelector(".ratio-text");
    if (_0x4ae434 && _0x3e4778) {
      _0x3e4778.textContent = _0x4ae434.textContent;
    }
    const _0x2797f2 = this.toolbarEl.querySelector(".confirm");
    if (_0x2797f2 && !this._isProcessingCrop) {
      this._setButtonText(_0x2797f2, imageCropText("actions.confirm"));
    }
  },
  exit() {
    if (!this.active) {
      return;
    }
    this.active = false;
    this._isProcessingCrop = false;
    if (this._unsubscribe) {
      this._unsubscribe();
      this._unsubscribe = null;
    }
    this._unsubscribeViewportPreview?.();
    this._unsubscribeViewportPreview = null;
    if (this._unsubscribeLocale) {
      this._unsubscribeLocale();
      this._unsubscribeLocale = null;
    }
    this._containerEl = null;
    if (this.boxEl) {
      this.boxEl._lastTransform = null;
    }
    if (this.overlayEl) {
      this.overlayEl.classList.remove("visible");
    }
    if (this.dimMaskEl) {
      this.dimMaskEl.classList.remove("visible");
    }
    setTimeout(() => {
      if (this.overlayEl) {
        this.overlayEl.remove();
      }
      if (this.toolbarEl) {
        this.toolbarEl.remove();
      }
      if (this.dimMaskEl) {
        this.dimMaskEl.remove();
      }
      if (this.sizeLabelEl) {
        this.sizeLabelEl.remove();
      }
      this.cleanup?.();
      this.overlayEl = null;
      this.boxEl = null;
      this.toolbarEl = null;
      this.ratioMenuEl = null;
      this.dimMaskEl = null;
      this.sizeLabelEl = null;
      this._view = null;
      this._redrawSelection = null;
    }, 300);
  },
  async confirm() {
    const nodeData = this.nodeData;
    if (!nodeData) {
      return;
    }
    const element_45a1fb = this.toolbarEl?.querySelector(".confirm");
    if (!element_45a1fb) {
      return;
    }
    const _0x656837 = Array.from(element_45a1fb.childNodes).map(_0x5f25c3 => _0x5f25c3.cloneNode(true));
    this._isProcessingCrop = true;
    element_45a1fb.textContent = imageCropText("actions.processing");
    element_45a1fb.style.pointerEvents = "none";
    const _0x1b6a65 = Date.now();
    let _0x238733 = "";
    let _0x5daca5 = false;
    let _0x3f6222 = false;
    let _0x3a9d9f = "";
    let _0x516bec = null;
    try {
      const _0x57551e = {
        ...this.cropRect
      };
      const id = nodeData.id;
      const _0xfe8d95 = nodeData.name || imageCropText("output.imageFallback");
      const _0x43838a = imageCropText("output.nodeName", {
        name: _0xfe8d95
      });
      const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(_0x57551e.w, _0x57551e.h);
      const _0x643497 = calcSafeSpawnPosNearNode(AppStoreDefault.getStateRaw().nodes, nodeData, autoMediaSizeByShortSide.width, autoMediaSizeByShortSide.height);
      _0x238733 = generateId("source-image-crop");
      addToolbarPendingResultNodes({
        nodes: [buildSourceMediaNodePayload({
          id: _0x238733,
          type: "source-image",
          x: _0x643497.x,
          y: _0x643497.y,
          width: autoMediaSizeByShortSide.width,
          height: autoMediaSizeByShortSide.height,
          name: _0x43838a,
          src: "",
          outputText: imageCropText("actions.processing"),
          ...buildGenerationStartPatch({
            startedAt: _0x1b6a65
          }),
          needsAutoResize: false,
          fixedSize: true
        })],
        persist: false
      });
      const imageCropSourceUrl = resolveImageCropSourceUrl(nodeData);
      const loadedCropImageElement = findLoadedCropImageElement(id);
      this.exit();
      _0x5daca5 = true;
      await waitForCropBackgroundFrame();
      if (!loadedCropImageElement && !imageCropSourceUrl) {
        throw new Error(imageCropText("errors.sourceLoadFailed"));
      }
      const _0x20df98 = loadedCropImageElement || (await this._loadImage(imageCropSourceUrl));
      const _0x1cf2fd = _0x20df98.naturalWidth / nodeData.width;
      const _0x9fe647 = _0x20df98.naturalHeight / nodeData.height;
      const _0x2f3844 = (_0x57551e.x - nodeData.x) * _0x1cf2fd;
      const _0x7e934c = (_0x57551e.y - nodeData.y) * _0x9fe647;
      const _0x42e45a = _0x57551e.w * _0x1cf2fd;
      const _0x17509e = _0x57551e.h * _0x9fe647;
      const imageCropOutputSize = buildImageCropOutputSize(_0x42e45a, _0x17509e);
      const element = document.createElement("canvas");
      element.width = imageCropOutputSize.width;
      element.height = imageCropOutputSize.height;
      const context = element.getContext("2d");
      context.drawImage(_0x20df98, _0x2f3844, _0x7e934c, _0x42e45a, _0x17509e, 0, 0, imageCropOutputSize.width, imageCropOutputSize.height);
      const promise = await new Promise(_0x3854a8 => element.toBlob(_0x3854a8, "image/jpeg", 0.9));
      if (!promise) {
        throw new Error(imageCropText("errors.sourceLoadFailed"));
      }
      const file = new File([promise], "crop_" + Date.now() + ".jpg", {
        type: "image/jpeg"
      });
      _0x3a9d9f = URL.createObjectURL(promise);
      _0x516bec = Math.max(0, Date.now() - _0x1b6a65);
      const imageGenerationResultPatch = buildImageGenerationResultPatch({
        imageUrl: _0x3a9d9f,
        sourceUrl: _0x3a9d9f,
        fileName: file.name
      }, {
        duration: _0x516bec
      }) || {};
      const _0x5e04e2 = {
        outputType: "image",
        url: _0x3a9d9f,
        imageUrl: _0x3a9d9f,
        sourceUrl: _0x3a9d9f,
        thumbUrl: "",
        localPath: "",
        fileName: file.name
      };
      updateToolbarResultNode(_0x238733, {
        name: _0x43838a,
        ...imageGenerationResultPatch,
        images: [_0x5e04e2],
        src: _0x3a9d9f,
        imageUrl: _0x3a9d9f,
        sourceUrl: _0x3a9d9f,
        thumbUrl: "",
        capturePreviewUrl: _0x3a9d9f,
        captureSavePending: true,
        captureSaveError: null,
        localPath: "",
        fileName: file.name,
        outputText: "",
        needsAutoResize: false,
        fixedSize: true
      });
      _0x3f6222 = true;
      await waitForCropBackgroundFrame();
      const _0x5449c2 = await saveOutputBlob(file, {
        ext: "jpg"
      });
      const resultLocalPath = pickResultLocalPath(_0x5449c2);
      const filename = _0x5449c2.filename || file.name;
      const canvasLocalImageFields = buildCanvasLocalImageFields({
        ..._0x5449c2,
        localPath: resultLocalPath,
        imageUrl: _0x5449c2.displayUrl || _0x5449c2.thumbUrl || localPathToUrl(resultLocalPath) || String(_0x5449c2.url || "").trim(),
        sourceUrl: _0x5449c2.originalUrl || _0x5449c2.url || localPathToUrl(resultLocalPath),
        thumbUrl: _0x5449c2.thumbUrl,
        fileName: filename
      }, {
        includeSrc: true
      });
      const src = canvasLocalImageFields.src || canvasLocalImageFields.imageUrl || localPathToUrl(resultLocalPath) || String(_0x5449c2.url || "").trim();
      updateToolbarResultNode(_0x238733, {
        name: _0x43838a,
        ...(buildImageGenerationResultPatch({
          ..._0x5449c2,
          ...canvasLocalImageFields,
          imageUrl: canvasLocalImageFields.imageUrl || src,
          sourceUrl: canvasLocalImageFields.sourceUrl || src,
          thumbUrl: canvasLocalImageFields.thumbUrl || src,
          localPath: canvasLocalImageFields.localPath || resultLocalPath,
          fileName: filename
        }, {
          duration: _0x516bec
        }) || {}),
        ...canvasLocalImageFields,
        src: src,
        localPath: canvasLocalImageFields.localPath || resultLocalPath,
        capturePreviewUrl: "",
        captureSavePending: false,
        captureSaveError: null,
        fileName: filename,
        outputText: "",
        needsAutoResize: false,
        fixedSize: true
      });
      persistToolbarResultNodes();
      if (_0x3a9d9f) {
        URL.revokeObjectURL(_0x3a9d9f);
        _0x3a9d9f = "";
      }
      window.showToast?.(imageCropText("toasts.success"), "success");
    } catch (error_15ee6b) {
      console.error("[Crop] Failed:", error_15ee6b);
      const _0x2943e0 = error_15ee6b instanceof Error ? error_15ee6b.message : String(error_15ee6b || "");
      if (_0x238733) {
        updateToolbarResultNode(_0x238733, {
          ...(buildImageGenerationFailurePatch({
            error: _0x2943e0,
            startedAt: _0x1b6a65,
            clearMediaFields: !_0x3f6222
          }) || {}),
          captureSavePending: false,
          captureSaveError: _0x2943e0,
          ...(_0x3f6222 ? {} : {
            capturePreviewUrl: ""
          })
        });
        persistToolbarResultNodes();
      }
      window.showToast?.(imageCropText("toasts.failed", {
        error: _0x2943e0
      }), "error");
      this._isProcessingCrop = false;
      if (!_0x5daca5 && element_45a1fb.isConnected) {
        element_45a1fb.replaceChildren(..._0x656837.map(_0x2ea097 => _0x2ea097.cloneNode(true)));
        element_45a1fb.style.pointerEvents = "auto";
      }
    }
  },
  _loadImage(_0x3c38cb) {
    return new Promise((_0x1ca51c, _0x3904dd) => {
      const image = new Image();
      image.crossOrigin = "anonymous";
      image.onload = () => _0x1ca51c(image);
      image.onerror = () => _0x3904dd(new Error(imageCropText("errors.sourceLoadFailed")));
      image.src = _0x3c38cb;
    });
  }
};
export default ImageCropController;
