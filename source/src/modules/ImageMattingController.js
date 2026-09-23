import AppStoreDefault from "../core/stores/appStore.js";
import { bindImageOverlayViewportPreview } from "./imageOverlayViewportPreview.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { saveOutputBlob } from "./project.js";
import { generateId, screenToWorld, worldToScreen, isPointInRect } from "../core/math.js";
import { commit } from "./history.js";
import { buildBinaryBoundaryMask, floodFillRegion, getCachedSealedFillRegion, paintFilledRegion, sealRegionToBoundary } from "./bucketFill.js";
import { IMAGE_BRUSH_MAX_SIZE_PX, clampImageBrushSize, drawRoundBrushStroke, getEraserClearLineWidth, getBrushLineWidth, mapBrushPoints, syncCircularBrushCursor } from "./imageEditorBrushStyle.js";
import { getPixelToolPalette } from "./pixelToolPalette.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../utils/localMediaPath.js";
import { waitForImageElementReady } from "./imageOverlayReadiness.js";
const getCssVar = _0x53fae7 => getComputedStyle(document.documentElement).getPropertyValue(_0x53fae7).trim();
const DEFAULT_MATTING_BRUSH_SIZE_PX = 40;
const MAX_MATTING_BRUSH_SIZE_PX = IMAGE_BRUSH_MAX_SIZE_PX;
const OPAQUE_MASK_PREVIEW_CLEAR = "black";
function imageMattingText(_0x4995b4, _0x73f61f = {}) {
  return t("imageMatting." + _0x4995b4, _0x73f61f);
}
function clampMattingBrushSize(_0x491ae5, _0x372bbb = DEFAULT_MATTING_BRUSH_SIZE_PX) {
  return clampImageBrushSize(_0x491ae5, _0x372bbb);
}
const isFiniteCommandPoint = _0x447f21 => Number.isFinite(Number(_0x447f21?.x)) && Number.isFinite(Number(_0x447f21?.y));
const hasDrawableStrokePoints = _0x2e0fc9 => Array.isArray(_0x2e0fc9?.points) && _0x2e0fc9.points.some(isFiniteCommandPoint);
const shouldDiscardStrokeCommand = _0x297dac => (_0x297dac?.type === "brush" || _0x297dac?.type === "eraser") && !hasDrawableStrokePoints(_0x297dac);
const MATTING_TOOLBAR_HTML = "\n      <button class=\"v2-matting-btn icon-only act-cancel\" data-matting-tooltip=\"cancel\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M18 6L6 18M6 6l12 12\"/></svg></button>\n      <div class=\"v2-matting-divider\"></div>\n      <button class=\"v2-matting-btn icon-only tool-btn active\" data-tool=\"brush\" data-brush-mode=\"normal\" data-matting-tooltip=\"brush\">\n        <svg class=\"brush-icon-normal\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M12 20h9\"/><path d=\"M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z\"/></svg>\n        <svg class=\"brush-icon-alpha\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\" style=\"display:none\"><path d=\"M12 20h9\"/><path d=\"M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z\"/><path d=\"M3 3h6v6H3z\" fill=\"currentColor\" fill-opacity=\"0.3\"/></svg>\n      </button>\n      <button class=\"v2-matting-btn icon-only tool-btn\" data-tool=\"eraser\" data-matting-tooltip=\"eraser\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M20 20H7l-5-5a2 2 0 0 1 0-2.83l9.17-9.17a2 2 0 0 1 2.83 0L22 10a2 2 0 0 1 0 2.83L14.83 20\"/></svg></button>\n      <button class=\"v2-matting-btn icon-only tool-btn\" data-tool=\"bucket\" data-matting-tooltip=\"bucket\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M19 11l-8-8-8.5 8.5a2.12 2.12 0 0 0 0 3l4 4a2.12 2.12 0 0 0 3 0L19 11z\"/><path d=\"M16 14l-3.5 3.5\"/><path d=\"M12 18l-2 2\"/><path d=\"M20 20l-2-2\"/></svg></button>\n      <div class=\"v2-matting-divider\"></div>\n      <div class=\"v2-matting-size\"><span class=\"v2-matting-size-value\"></span><input class=\"v2-matting-size-range\" type=\"range\" min=\"1\" max=\"" + MAX_MATTING_BRUSH_SIZE_PX + "\" step=\"1\"></div>\n      <div class=\"v2-matting-divider\"></div>\n      <button class=\"v2-matting-btn icon-only act-undo\" data-matting-tooltip=\"undo\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M9 14l-4-4 4-4\"/><path d=\"M5 10h9a6 6 0 1 1 0 12h-3\"/></svg></button>\n      <button class=\"v2-matting-btn icon-only act-redo\" data-matting-tooltip=\"redo\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M15 14l4-4-4-4\"/><path d=\"M19 10H10a6 6 0 1 0 0 12h3\"/></svg></button>\n      <button class=\"v2-matting-btn icon-only act-clear\" data-matting-tooltip=\"clear\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M3 6h18\"/><path d=\"M8 6V4h8v2\"/><path d=\"M6 6l1 16h10l1-16\"/></svg></button>\n      <button class=\"v2-matting-btn v2-matting-save act-save\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M19 21H5a2 2 0 0 1-2-2V7a2 2 0 0 1 2-2h11l5 5v9a2 2 0 0 1-2 2Z\"/><path d=\"M17 21v-8H7v8\"/><path d=\"M7 3v4h8\"/></svg><span class=\"v2-matting-save-label\"></span></button>\n    ";
const ImageMattingController = {
  active: false,
  nodeId: null,
  nodeData: null,
  overlayEl: null,
  containerEl: null,
  imgEl: null,
  canvasEl: null,
  toolbarEl: null,
  sizeValueEl: null,
  sizeRangeEl: null,
  toolButtons: null,
  cursorEl: null,
  _cursorHover: false,
  _cursorLast: {
    x: 0,
    y: 0
  },
  _cursorRaf: 0,
  _unsubscribe: null,
  _commands: [],
  _redoStack: [],
  _draft: null,
  _dirty: false,
  _baseMaskCleared: false,
  _view: null,
  _normalMaskCanvas: null,
  _normalOverlayCanvas: null,
  _alphaMaskCanvas: null,
  _alphaOverlayCanvas: null,
  _fillRegionCache: null,
  _unsubscribeLocale: null,
  _isSaving: false,
  init(_0x57fd25) {
    if (this.active) {
      return;
    }
    const stateRaw = AppStoreDefault.getStateRaw();
    const _0x5ded1d = stateRaw.nodes?.[_0x57fd25];
    if (!_0x5ded1d) {
      return;
    }
    const _0x1f2131 = this._resolveNodeImageUrl(_0x5ded1d);
    if (!_0x1f2131) {
      window.showToast?.(imageMattingText("toasts.noImage"), "warn");
      return;
    }
    const set = new Set(["brush", "eraser", "bucket"]);
    const _0x269897 = set.has(stateRaw.matting?.tool) ? stateRaw.matting.tool : "brush";
    const _0x4efff4 = clampMattingBrushSize(stateRaw.matting?.brushSizePx);
    const brushMode = stateRaw.matting?.brushMode || "normal";
    this.active = true;
    this.nodeId = _0x57fd25;
    this.nodeData = _0x5ded1d;
    this._commands = [];
    this._redoStack = [];
    this._draft = null;
    this._dirty = false;
    this._baseMaskCleared = false;
    this._fillRegionCache = new Map();
    this._isSaving = false;
    this._view = {
      tool: _0x269897,
      brushSizePx: _0x4efff4,
      brushMode: brushMode,
      viewport: stateRaw.viewport,
      node: _0x5ded1d
    };
    AppStoreDefault.setMattingState({
      active: true,
      nodeId: _0x57fd25,
      tool: _0x269897,
      brushSizePx: _0x4efff4,
      brushMode: brushMode
    });
    this._createUI(_0x1f2131, {
      tool: _0x269897,
      brushSizePx: _0x4efff4,
      brushMode: brushMode
    });
    this._loadExistingMask();
    this._bindEvents();
    this._unsubscribe = AppStoreDefault.subscribeSelector(_0x47bdc7 => {
      const _0x485e65 = _0x47bdc7.nodes?.[_0x57fd25];
      const viewport = _0x47bdc7.viewport || {
        x: 0,
        y: 0,
        zoom: 1
      };
      const matting = _0x47bdc7.matting || {};
      return {
        hasNode: !!_0x485e65,
        nx: _0x485e65 ? _0x485e65.x : 0,
        ny: _0x485e65 ? _0x485e65.y : 0,
        nw: _0x485e65 ? _0x485e65.width : 0,
        nh: _0x485e65 ? _0x485e65.height : 0,
        vx: viewport.x,
        vy: viewport.y,
        vz: viewport.zoom || 1,
        vox: viewport._screenOriginX || 0,
        voy: viewport._screenOriginY || 0,
        tool: matting.tool || "brush",
        brushSizePx: clampMattingBrushSize(matting.brushSizePx),
        brushMode: matting.brushMode || "normal"
      };
    }, _0x4ac2fa => {
      if (!_0x4ac2fa?.hasNode) {
        return;
      }
      this._view = {
        tool: _0x4ac2fa.tool,
        brushSizePx: _0x4ac2fa.brushSizePx,
        brushMode: _0x4ac2fa.brushMode,
        viewport: {
          x: _0x4ac2fa.vx,
          y: _0x4ac2fa.vy,
          zoom: _0x4ac2fa.vz,
          _screenOriginX: _0x4ac2fa.vox,
          _screenOriginY: _0x4ac2fa.voy
        },
        node: {
          x: _0x4ac2fa.nx,
          y: _0x4ac2fa.ny,
          width: _0x4ac2fa.nw,
          height: _0x4ac2fa.nh
        }
      };
      this._updateView(this._view);
    });
    this._unsubscribeViewportPreview = bindImageOverlayViewportPreview({
      getView: () => this._view,
      updateView: _0x2de321 => {
        this._view = _0x2de321;
        this._updateView(_0x2de321);
      }
    });
    this._waitForImageAndShow();
  },
  _waitForImageAndShow() {
    this._cancelImageReadyWait?.();
    this.overlayEl?.classList.add("visible");
    this._cancelImageReadyWait = waitForImageElementReady({
      image: this.imgEl,
      onReady: () => {
        this._cancelImageReadyWait = null;
        if (this.active && this._view) {
          this._updateView(this._view);
        }
      },
      onError: () => {
        this._cancelImageReadyWait = null;
        if (!this.active) {
          return;
        }
        window.showToast?.(imageMattingText("errors.imageLoadFailed"), "error");
        this.exit({
          silent: true
        });
      }
    });
  },
  exit({
    silent = false
  } = {}) {
    if (!this.active) {
      return;
    }
    this._unsubscribeViewportPreview?.();
    this._unsubscribeViewportPreview = null;
    this._cancelImageReadyWait?.();
    this._cancelImageReadyWait = null;
    if (!silent && this._dirty) {
      window.showToast?.(imageMattingText("toasts.cancelled"), "ok");
    }
    this.active = false;
    this.nodeId = null;
    this.nodeData = null;
    this._commands = [];
    this._redoStack = [];
    this._draft = null;
    this._dirty = false;
    this._normalMaskCanvas = null;
    this._normalOverlayCanvas = null;
    this._alphaMaskCanvas = null;
    this._alphaOverlayCanvas = null;
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
    this._isSaving = false;
    this._fillRegionCache = null;
    AppStoreDefault.setMattingState({
      active: false,
      nodeId: null
    });
    if (this._unsubscribe) {
      this._unsubscribe();
      this._unsubscribe = null;
    }
    if (this.overlayEl) {
      this.overlayEl.remove();
    }
    if (this.toolbarEl) {
      this.toolbarEl.remove();
    }
    this.overlayEl = null;
    this.containerEl = null;
    this.imgEl = null;
    this.canvasEl = null;
    this.toolbarEl = null;
    this.sizeValueEl = null;
    this.sizeRangeEl = null;
    this.toolButtons = null;
    this.cursorEl = null;
    this._cursorHover = false;
    this._cursorLast = {
      x: 0,
      y: 0
    };
    this._cursorRaf = 0;
    this._view = null;
  },
  _createUI(_0x3d0a06, _0x41e336 = {}) {
    const element = document.createElement("div");
    element.className = "v2-matting-overlay";
    const element2 = document.createElement("div");
    element2.className = "v2-matting-container";
    const element3 = document.createElement("img");
    element3.className = "v2-matting-img";
    element3.src = _0x3d0a06;
    element3.draggable = false;
    const element4 = document.createElement("canvas");
    element4.className = "v2-matting-canvas";
    const element5 = document.createElement("div");
    element5.className = "v2-matting-cursor";
    element5.style.display = "none";
    element2.appendChild(element3);
    element2.appendChild(element4);
    element.appendChild(element5);
    element.appendChild(element2);
    document.body.appendChild(element);
    this.overlayEl = element;
    this.containerEl = element2;
    this.imgEl = element3;
    this.canvasEl = element4;
    this.cursorEl = element5;
    const element6 = document.createElement("div");
    element6.className = "v2-matting-toolbar";
    element6.innerHTML = MATTING_TOOLBAR_HTML;
    document.body.appendChild(element6);
    this.toolbarEl = element6;
    this.sizeValueEl = element6.querySelector(".v2-matting-size-value");
    this.sizeRangeEl = element6.querySelector(".v2-matting-size-range");
    this.toolButtons = Array.from(element6.querySelectorAll(".tool-btn"));
    this._subscribeLocaleChanges();
    this._syncLocaleTexts();
    const _0x4ca4ae = clampMattingBrushSize(_0x41e336.brushSizePx);
    const tool = _0x41e336.tool || "brush";
    this.sizeRangeEl.value = String(_0x4ca4ae);
    this.sizeValueEl.textContent = String(_0x4ca4ae);
    this._updateToolActive(tool, _0x4ca4ae);
    if (this._view) {
      this._updateView(this._view);
    }
  },
  _bindEvents() {
    const _0x1b5aa4 = event => {
      const canvasEl = this.canvasEl && (event.target === this.canvasEl || this.canvasEl.contains(event.target));
      if (canvasEl) {
        this._onCanvasWheel(event);
        return;
      }
      event.preventDefault();
      event.stopPropagation();
    };
    this.overlayEl.addEventListener("wheel", _0x1b5aa4, {
      passive: false
    });
    const _0x4ab675 = () => {
      if (this._view) {
        this._updateView(this._view);
      }
    };
    window.addEventListener("resize", _0x4ab675);
    const _0x2bdd4e = () => {
      window.removeEventListener("resize", _0x4ab675);
      this.overlayEl?.removeEventListener("wheel", _0x1b5aa4);
    };
    const _0x174d30 = this.exit.bind(this);
    this.exit = (_0x13665d = {}) => {
      _0x2bdd4e();
      _0x174d30(_0x13665d);
    };
    this.toolbarEl.addEventListener("pointerdown", event_562b99 => event_562b99.stopPropagation());
    this.toolbarEl.querySelector(".act-cancel").addEventListener("click", event_4921d0 => {
      event_4921d0.stopPropagation();
      this.exit();
    });
    this.toolButtons.forEach(element_5a8010 => {
      element_5a8010.addEventListener("click", event_71123d => {
        event_71123d.stopPropagation();
        const tool = element_5a8010.dataset.tool;
        this._switchTool(tool);
      });
    });
    this.sizeRangeEl.addEventListener("input", _0x42feb4 => {
      const _0x37c9a9 = clampMattingBrushSize(_0x42feb4.target.value, 1);
      AppStoreDefault.setMattingState({
        brushSizePx: _0x37c9a9
      });
      this.sizeValueEl.textContent = String(_0x37c9a9);
      this._syncCursor();
    });
    this.toolbarEl.querySelector(".act-undo").addEventListener("click", event_421fa5 => {
      event_421fa5.stopPropagation();
      this._undo();
    });
    this.toolbarEl.querySelector(".act-redo").addEventListener("click", event_18465e => {
      event_18465e.stopPropagation();
      this._redo();
    });
    this.toolbarEl.querySelector(".act-clear").addEventListener("click", event_424299 => {
      event_424299.stopPropagation();
      this._clear();
    });
    this.toolbarEl.querySelector(".act-save").addEventListener("click", async event_1183bb => {
      event_1183bb.stopPropagation();
      await this._save();
    });
    const context = this.canvasEl.getContext("2d");
    context.lineCap = "round";
    context.lineJoin = "round";
    const event_535d63 = {
      down: false,
      pointerId: null
    };
    const _0x2b731a = (_0x5da198, _0x266bbe) => {
      this._cursorLast = {
        x: _0x5da198,
        y: _0x266bbe
      };
      if (this._cursorRaf) {
        return;
      }
      this._cursorRaf = requestAnimationFrame(() => {
        this._cursorRaf = 0;
        this._syncCursor();
      });
    };
    const _0x5da752 = (_0xac88a1, _0x184fc8, _0x4f6972, _0x4433e0 = 0) => {
      const stateRaw = AppStoreDefault.getStateRaw();
      const _0x28de3f = stateRaw.nodes?.[this.nodeId];
      if (!_0x28de3f) {
        return false;
      }
      const _0x66f1a6 = screenToWorld(_0xac88a1, _0x184fc8, stateRaw.viewport);
      if (!isPointInRect(_0x66f1a6.x, _0x66f1a6.y, _0x28de3f.x, _0x28de3f.y, _0x28de3f.width, _0x28de3f.height)) {
        return false;
      }
      const _0x5b78e2 = {
        x: _0x66f1a6.x - _0x28de3f.x,
        y: _0x66f1a6.y - _0x28de3f.y
      };
      const tool = stateRaw.matting?.tool || "brush";
      if (tool === "bucket") {
        const _0x5408ab = clampMattingBrushSize(stateRaw.matting?.brushSizePx);
        const _0x12ad48 = _0x5408ab / (stateRaw.viewport.zoom || 1);
        this._fillArea(_0x5b78e2, _0x12ad48);
        return true;
      }
      const _0x4e8120 = clampMattingBrushSize(stateRaw.matting?.brushSizePx);
      const _0x33bcc8 = _0x4e8120 / (stateRaw.viewport.zoom || 1);
      const brushMode = stateRaw.matting?.brushMode || "normal";
      if (tool === "eraser") {
        this._draft = {
          type: "eraser",
          sizeWorld: _0x33bcc8,
          points: [_0x5b78e2]
        };
      } else {
        this._draft = {
          type: "brush",
          sizeWorld: _0x33bcc8,
          points: [_0x5b78e2],
          mode: brushMode
        };
      }
      event_535d63.down = true;
      event_535d63.pointerId = _0x4f6972;
      this.canvasEl.setPointerCapture(_0x4f6972);
      this._render();
      return true;
    };
    const _0x380e01 = (_0x1b40e3, _0x3132f6) => {
      if (!event_535d63.down || !this._draft) {
        return;
      }
      const stateRaw = AppStoreDefault.getStateRaw();
      const _0x52a9c0 = stateRaw.nodes?.[this.nodeId];
      if (!_0x52a9c0) {
        return;
      }
      const _0x5cd102 = screenToWorld(_0x1b40e3, _0x3132f6, stateRaw.viewport);
      const _0x11615c = {
        x: _0x5cd102.x - _0x52a9c0.x,
        y: _0x5cd102.y - _0x52a9c0.y
      };
      this._draft.points.push(_0x11615c);
      this._render();
    };
    const _0x14d2ef = () => {
      if (!event_535d63.down || !this._draft) {
        return;
      }
      const _draft = this._draft;
      this._draft = null;
      event_535d63.down = false;
      event_535d63.pointerId = null;
      if (shouldDiscardStrokeCommand(_draft)) {
        this._render();
        return;
      }
      this._commands.push(_draft);
      this._redoStack = [];
      this._dirty = true;
      this._render();
    };
    this.canvasEl.addEventListener("pointerdown", event => {
      event.preventDefault();
      event.stopPropagation();
      _0x2b731a(event.clientX, event.clientY);
      _0x5da752(event.clientX, event.clientY, event.pointerId, event.button);
    });
    this.canvasEl.addEventListener("pointermove", event => {
      event.preventDefault();
      event.stopPropagation();
      _0x2b731a(event.clientX, event.clientY);
      _0x380e01(event.clientX, event.clientY);
    });
    this.canvasEl.addEventListener("pointerup", event => {
      event.preventDefault();
      event.stopPropagation();
      _0x2b731a(event.clientX, event.clientY);
      _0x14d2ef();
    });
    this.canvasEl.addEventListener("pointercancel", event => {
      event.preventDefault();
      event.stopPropagation();
      _0x2b731a(event.clientX, event.clientY);
      _0x14d2ef();
    });
    this.canvasEl.addEventListener("pointerenter", event => {
      this._cursorHover = true;
      _0x2b731a(event.clientX, event.clientY);
    });
    this.canvasEl.addEventListener("pointerleave", () => {
      this._cursorHover = false;
      this._syncCursor();
    });
  },
  _onCanvasWheel(event_28ea38) {
    event_28ea38.preventDefault();
    event_28ea38.stopPropagation();
    if (!this.active) {
      return;
    }
    if (!this._cursorHover) {
      return;
    }
    const tool = this._view?.tool || "brush";
    if (tool !== "brush" && tool !== "eraser" && tool !== "bucket") {
      return;
    }
    const deltaY = event_28ea38.deltaY || 0;
    const _0x49e7fe = deltaY < 0 ? 1 : -1;
    const _0x5d3a39 = clampMattingBrushSize(this._view?.brushSizePx);
    const _0x1e20a5 = clampMattingBrushSize(_0x5d3a39 + _0x49e7fe * 2);
    if (_0x1e20a5 === _0x5d3a39) {
      return;
    }
    AppStoreDefault.setMattingState({
      brushSizePx: _0x1e20a5
    });
    if (this.sizeRangeEl) {
      this.sizeRangeEl.value = String(_0x1e20a5);
    }
    if (this.sizeValueEl) {
      this.sizeValueEl.textContent = String(_0x1e20a5);
    }
    this._syncCursor();
  },
  _syncCursor(_0x1fbfcd = this._view?.tool || "brush", _0x40897f = this._view?.brushSizePx || DEFAULT_MATTING_BRUSH_SIZE_PX) {
    if (!this.cursorEl) {
      return;
    }
    syncCircularBrushCursor({
      cursorEl: this.cursorEl,
      canvasEl: this.canvasEl,
      visible: this._cursorHover,
      tool: _0x1fbfcd,
      allowedTools: ["brush", "eraser", "bucket"],
      sizePx: _0x40897f,
      cursorLast: this._cursorLast
    });
  },
  _subscribeLocaleChanges() {
    if (this._unsubscribeLocale) {
      return;
    }
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
  },
  _syncLocaleTexts() {
    if (!this.toolbarEl) {
      return;
    }
    this.toolbarEl.querySelectorAll("[data-matting-tooltip]").forEach(_0x3915aa => {
      const mattingTooltip = _0x3915aa.dataset.mattingTooltip;
      if (!mattingTooltip) {
        return;
      }
      let _0x54270e = imageMattingText("tooltips." + mattingTooltip);
      if (mattingTooltip === "brush") {
        _0x54270e = _0x3915aa.dataset.brushMode === "alpha" ? imageMattingText("tooltips.brushAlphaToggle") : imageMattingText("tooltips.brushNormal");
      }
      _0x3915aa.dataset.tooltip = _0x54270e;
    });
    const _0x27ec27 = this.toolbarEl.querySelector(".v2-matting-save-label");
    if (_0x27ec27 && !this._isSaving) {
      _0x27ec27.textContent = imageMattingText("actions.save");
    }
  },
  _switchTool(_0x55fef8) {
    const element_5c67b5 = this.toolButtons.find(_0x1a4442 => _0x1a4442.dataset.tool === _0x55fef8);
    if (!element_5c67b5) {
      return;
    }
    if (element_5c67b5.disabled) {
      return;
    }
    const state = AppStoreDefault.getState();
    const tool = state.matting?.tool;
    if (_0x55fef8 === "brush") {
      if (tool === "brush") {
        const brushMode = element_5c67b5.dataset.brushMode || "normal";
        const _0x41d424 = brushMode === "normal" ? "alpha" : "normal";
        element_5c67b5.dataset.brushMode = _0x41d424;
        AppStoreDefault.setMattingState({
          tool: _0x55fef8,
          brushMode: _0x41d424
        });
        element_5c67b5.dataset.tooltip = _0x41d424 === "normal" ? imageMattingText("tooltips.brushNormalToggle") : imageMattingText("tooltips.brushAlphaToggle");
        const _0x4dda48 = element_5c67b5.querySelector(".brush-icon-normal");
        const _0x23e9a1 = element_5c67b5.querySelector(".brush-icon-alpha");
        if (_0x4dda48 && _0x23e9a1) {
          _0x4dda48.style.display = _0x41d424 === "normal" ? "block" : "none";
          _0x23e9a1.style.display = _0x41d424 === "alpha" ? "block" : "none";
        }
      } else {
        AppStoreDefault.setMattingState({
          tool: _0x55fef8
        });
      }
    } else {
      AppStoreDefault.setMattingState({
        tool: _0x55fef8
      });
    }
    this._updateToolActive();
  },
  _changeBrushSize(_0x4cf33b) {
    const _0x18fbac = clampMattingBrushSize(this._view?.brushSizePx);
    const _0x43782a = clampMattingBrushSize(_0x18fbac + _0x4cf33b);
    if (_0x43782a !== _0x18fbac) {
      AppStoreDefault.setMattingState({
        brushSizePx: _0x43782a
      });
      if (this.sizeRangeEl) {
        this.sizeRangeEl.value = String(_0x43782a);
      }
      if (this.sizeValueEl) {
        this.sizeValueEl.textContent = String(_0x43782a);
      }
      this._syncCursor();
    }
  },
  _updateToolActive(_0x219bd3 = this._view?.tool || "brush", _0x3d2cde = this._view?.brushSizePx || DEFAULT_MATTING_BRUSH_SIZE_PX) {
    this.toolButtons.forEach(element_5da60b => {
      if (element_5da60b.dataset.tool === _0x219bd3) {
        element_5da60b.classList.add("active");
      } else {
        element_5da60b.classList.remove("active");
      }
    });
    this._syncCursor(_0x219bd3, _0x3d2cde);
  },
  _updateView(_0x7a5447) {
    if (!this.active) {
      return;
    }
    const node = _0x7a5447?.node;
    const viewport = _0x7a5447?.viewport;
    if (!node) {
      return;
    }
    this.nodeData = node;
    const _0x3fafed = clampMattingBrushSize(_0x7a5447?.brushSizePx);
    if (this.sizeRangeEl && Number(this.sizeRangeEl.value) !== _0x3fafed) {
      this.sizeRangeEl.value = String(_0x3fafed);
    }
    if (this.sizeValueEl && this.sizeValueEl.textContent !== String(_0x3fafed)) {
      this.sizeValueEl.textContent = String(_0x3fafed);
    }
    this._updateToolActive(_0x7a5447?.tool, _0x3fafed);
    const _0x509c14 = worldToScreen(node.x, node.y, viewport);
    const _0x8755ba = Math.round(node.width * viewport.zoom);
    const _0x3f4320 = Math.round(node.height * viewport.zoom);
    this.containerEl.style.left = Math.round(_0x509c14.x) + "px";
    this.containerEl.style.top = Math.round(_0x509c14.y) + "px";
    this.containerEl.style.width = _0x8755ba + "px";
    this.containerEl.style.height = _0x3f4320 + "px";
    const devicePixelRatio = window.devicePixelRatio || 1;
    const _0x51903c = Math.max(1, _0x8755ba);
    const _0x38cf10 = Math.max(1, _0x3f4320);
    if (this.canvasEl.width !== Math.round(_0x51903c * devicePixelRatio) || this.canvasEl.height !== Math.round(_0x38cf10 * devicePixelRatio)) {
      this.canvasEl.width = Math.round(_0x51903c * devicePixelRatio);
      this.canvasEl.height = Math.round(_0x38cf10 * devicePixelRatio);
      this.canvasEl.style.width = _0x51903c + "px";
      this.canvasEl.style.height = _0x38cf10 + "px";
      const context = this.canvasEl.getContext("2d");
      context.setTransform(devicePixelRatio, 0, 0, devicePixelRatio, 0, 0);
      context.lineCap = "round";
      context.lineJoin = "round";
    }
    const _0x54a9c9 = Math.max(12, Math.round(_0x509c14.y) - 54);
    this.toolbarEl.style.left = Math.round(_0x509c14.x + _0x8755ba / 2) + "px";
    this.toolbarEl.style.top = _0x54a9c9 + "px";
    this._render(viewport);
  },
  _render(_0x22ebd5 = this._view?.viewport) {
    if (!this.active || !this.canvasEl) {
      return;
    }
    const context = this.canvasEl.getContext("2d");
    const _0x392ddc = Number(this.canvasEl.style.width.replace("px", "")) || 1;
    const _0x463c09 = Number(this.canvasEl.style.height.replace("px", "")) || 1;
    context.clearRect(0, 0, _0x392ddc, _0x463c09);
    const _commands = this._commands;
    const _0x170b3c = this._prepareNormalMaskCanvas(_0x392ddc, _0x463c09);
    const _0x30ba20 = this._prepareAlphaMaskCanvas(_0x392ddc, _0x463c09);
    this._renderCommands(context, _0x22ebd5, _commands, false, {
      normalMaskCtx: _0x170b3c,
      alphaMaskCtx: _0x30ba20,
      boundarySource: _commands
    });
    if (this._draft) {
      const _0x25a48c = _commands.concat([this._draft]);
      this._renderCommands(context, _0x22ebd5, [this._draft], true, {
        normalMaskCtx: _0x170b3c,
        alphaMaskCtx: _0x30ba20,
        boundarySource: _0x25a48c
      });
    }
    this._compositeNormalMask(context, _0x392ddc, _0x463c09);
    this._compositeAlphaMask(context, _0x22ebd5, _0x392ddc, _0x463c09);
  },
  _prepareNormalMaskCanvas(_0x59082c, _0x4c2bf3) {
    const _0x3f81b0 = Math.max(1, Math.round(_0x59082c || 1));
    const _0x416be9 = Math.max(1, Math.round(_0x4c2bf3 || 1));
    if (!this._normalMaskCanvas || this._normalMaskCanvas.width !== _0x3f81b0 || this._normalMaskCanvas.height !== _0x416be9) {
      const element = document.createElement("canvas");
      element.width = _0x3f81b0;
      element.height = _0x416be9;
      this._normalMaskCanvas = element;
    }
    if (!this._normalOverlayCanvas || this._normalOverlayCanvas.width !== _0x3f81b0 || this._normalOverlayCanvas.height !== _0x416be9) {
      const element = document.createElement("canvas");
      element.width = _0x3f81b0;
      element.height = _0x416be9;
      this._normalOverlayCanvas = element;
    }
    const context = this._normalMaskCanvas.getContext("2d");
    if (!context) {
      return null;
    }
    context.clearRect(0, 0, _0x3f81b0, _0x416be9);
    context.lineCap = "round";
    context.lineJoin = "round";
    return context;
  },
  _prepareAlphaMaskCanvas(_0x4353bf, _0x3c220e) {
    const _0x3f85ce = Math.max(1, Math.round(_0x4353bf || 1));
    const _0x410f08 = Math.max(1, Math.round(_0x3c220e || 1));
    if (!this._alphaMaskCanvas || this._alphaMaskCanvas.width !== _0x3f85ce || this._alphaMaskCanvas.height !== _0x410f08) {
      const element = document.createElement("canvas");
      element.width = _0x3f85ce;
      element.height = _0x410f08;
      this._alphaMaskCanvas = element;
    }
    if (!this._alphaOverlayCanvas || this._alphaOverlayCanvas.width !== _0x3f85ce || this._alphaOverlayCanvas.height !== _0x410f08) {
      const element = document.createElement("canvas");
      element.width = _0x3f85ce;
      element.height = _0x410f08;
      this._alphaOverlayCanvas = element;
    }
    const context = this._alphaMaskCanvas.getContext("2d");
    if (!context) {
      return null;
    }
    context.clearRect(0, 0, _0x3f85ce, _0x410f08);
    context.lineCap = "round";
    context.lineJoin = "round";
    return context;
  },
  _compositeNormalMask(_0x415074, _0xf2bdc8, _0x2a401b) {
    if (!_0x415074 || !this._normalMaskCanvas || !this._normalOverlayCanvas) {
      return;
    }
    const _0x5c3605 = Math.max(1, Number(_0xf2bdc8) || 1);
    const _0x31d7ff = Math.max(1, Number(_0x2a401b) || 1);
    const context = this._normalOverlayCanvas.getContext("2d");
    if (!context) {
      return;
    }
    const pixelToolPalette = getPixelToolPalette();
    context.clearRect(0, 0, _0x5c3605, _0x31d7ff);
    context.save();
    context.globalCompositeOperation = "source-over";
    context.globalAlpha = 1;
    context.fillStyle = pixelToolPalette.maskPreviewFill;
    context.fillRect(0, 0, _0x5c3605, _0x31d7ff);
    context.globalCompositeOperation = "destination-in";
    context.drawImage(this._normalMaskCanvas, 0, 0, _0x5c3605, _0x31d7ff);
    context.restore();
    _0x415074.save();
    _0x415074.globalCompositeOperation = "source-over";
    _0x415074.globalAlpha = 1;
    _0x415074.drawImage(this._normalOverlayCanvas, 0, 0, _0x5c3605, _0x31d7ff);
    _0x415074.restore();
  },
  _compositeAlphaMask(_0x578036, _0x1b7ab6, _0x5ad3ff, _0x1e0ba7) {
    if (!_0x578036 || !this._alphaMaskCanvas || !this._alphaOverlayCanvas) {
      return;
    }
    const _0x42584f = Math.max(1, Number(_0x5ad3ff) || 1);
    const _0xd4d46f = Math.max(1, Number(_0x1e0ba7) || 1);
    const context = this._alphaOverlayCanvas.getContext("2d");
    if (!context) {
      return;
    }
    context.clearRect(0, 0, _0x42584f, _0xd4d46f);
    const zoom = _0x1b7ab6?.zoom || 1;
    const _0x1ed82f = this._createCheckerboardPattern(context, zoom);
    context.save();
    context.globalCompositeOperation = "source-over";
    context.globalAlpha = 0.8;
    context.fillStyle = _0x1ed82f;
    context.fillRect(0, 0, _0x42584f, _0xd4d46f);
    context.globalCompositeOperation = "destination-in";
    context.globalAlpha = 1;
    context.drawImage(this._alphaMaskCanvas, 0, 0, _0x42584f, _0xd4d46f);
    context.restore();
    _0x578036.save();
    _0x578036.globalCompositeOperation = "source-over";
    _0x578036.globalAlpha = 1;
    _0x578036.drawImage(this._alphaOverlayCanvas, 0, 0, _0x42584f, _0xd4d46f);
    _0x578036.restore();
  },
  _renderCommands(_0x38ddd6, _0x355014, _0x258df0, _0xf5e1d4 = false, _0x36e144 = {}) {
    const zoom = _0x355014.zoom || 1;
    const _0x3d6ade = Number(this.canvasEl?.style?.width?.replace("px", "")) || 1;
    const _0x5a855a = Number(this.canvasEl?.style?.height?.replace("px", "")) || 1;
    const pixelToolPalette = getPixelToolPalette();
    const normalMaskCtx = _0x36e144.normalMaskCtx || null;
    const alphaMaskCtx = _0x36e144.alphaMaskCtx || null;
    const _0x1b13b4 = Array.isArray(_0x36e144.boundarySource) ? _0x36e144.boundarySource : _0x258df0;
    _0x258df0.forEach((_0x21f52b, _0x2263e4) => {
      if (_0x21f52b.type === "mask-preview") {
        if (!_0x21f52b.img) {
          return;
        }
        const _0x3dabef = Number(this.canvasEl?.style?.width?.replace("px", "")) || 1;
        const _0x5e6513 = Number(this.canvasEl?.style?.height?.replace("px", "")) || 1;
        _0x38ddd6.save();
        _0x38ddd6.globalCompositeOperation = "source-over";
        _0x38ddd6.drawImage(_0x21f52b.img, 0, 0, _0x3dabef, _0x5e6513);
        _0x38ddd6.restore();
        return;
      }
      if (_0x21f52b.type === "mask-base") {
        if (!_0x21f52b.canvas || !normalMaskCtx) {
          return;
        }
        const _0x2a9c54 = Number(this.canvasEl?.style?.width?.replace("px", "")) || 1;
        const _0x3d67e0 = Number(this.canvasEl?.style?.height?.replace("px", "")) || 1;
        normalMaskCtx.save();
        normalMaskCtx.globalCompositeOperation = "source-over";
        normalMaskCtx.drawImage(_0x21f52b.canvas, 0, 0, _0x2a9c54, _0x3d67e0);
        normalMaskCtx.restore();
        return;
      }
      if (_0x21f52b.type === "brush") {
        _0x38ddd6.save();
        const _0x96d64a = _0x21f52b.mode === "alpha";
        const _0x21a034 = mapBrushPoints(_0x21f52b.points, zoom, zoom);
        const brushLineWidth = getBrushLineWidth(_0x21f52b.sizeWorld, zoom, "brush");
        if (_0x96d64a) {
          if (alphaMaskCtx) {
            alphaMaskCtx.save();
            drawRoundBrushStroke(alphaMaskCtx, {
              points: _0x21a034,
              lineWidth: brushLineWidth,
              strokeStyle: "#fff",
              fillStyle: "#fff",
              globalCompositeOperation: "source-over"
            });
            alphaMaskCtx.restore();
          } else {
            const _0x3f9610 = this._createCheckerboardPattern(_0x38ddd6, zoom);
            drawRoundBrushStroke(_0x38ddd6, {
              points: _0x21a034,
              lineWidth: brushLineWidth,
              strokeStyle: _0x3f9610,
              fillStyle: _0x3f9610,
              globalCompositeOperation: "source-over",
              globalAlpha: 0.8
            });
          }
        } else if (normalMaskCtx) {
          normalMaskCtx.save();
          drawRoundBrushStroke(normalMaskCtx, {
            points: _0x21a034,
            lineWidth: brushLineWidth,
            strokeStyle: "#fff",
            fillStyle: "#fff",
            globalCompositeOperation: "source-over"
          });
          normalMaskCtx.restore();
        } else {
          drawRoundBrushStroke(_0x38ddd6, {
            points: _0x21a034,
            lineWidth: getEraserClearLineWidth(brushLineWidth),
            strokeStyle: OPAQUE_MASK_PREVIEW_CLEAR,
            fillStyle: OPAQUE_MASK_PREVIEW_CLEAR,
            globalCompositeOperation: "destination-out"
          });
          drawRoundBrushStroke(_0x38ddd6, {
            points: _0x21a034,
            lineWidth: brushLineWidth,
            strokeStyle: pixelToolPalette.maskPreviewFill,
            fillStyle: pixelToolPalette.maskPreviewFill,
            globalCompositeOperation: "source-over",
            globalAlpha: 1
          });
        }
        _0x38ddd6.restore();
        return;
      }
      if (_0x21f52b.type === "eraser") {
        const _0xef7831 = mapBrushPoints(_0x21f52b.points, zoom, zoom);
        const eraserClearLineWidth = getEraserClearLineWidth(getBrushLineWidth(_0x21f52b.sizeWorld, zoom, "eraser"));
        _0x38ddd6.save();
        drawRoundBrushStroke(_0x38ddd6, {
          points: _0xef7831,
          lineWidth: eraserClearLineWidth,
          strokeStyle: "#000",
          fillStyle: "#000",
          globalCompositeOperation: "destination-out"
        });
        _0x38ddd6.restore();
        if (normalMaskCtx) {
          normalMaskCtx.save();
          drawRoundBrushStroke(normalMaskCtx, {
            points: _0xef7831,
            lineWidth: eraserClearLineWidth,
            strokeStyle: "#000",
            fillStyle: "#000",
            globalCompositeOperation: "destination-out"
          });
          normalMaskCtx.restore();
        }
        if (alphaMaskCtx) {
          alphaMaskCtx.save();
          drawRoundBrushStroke(alphaMaskCtx, {
            points: _0xef7831,
            lineWidth: eraserClearLineWidth,
            strokeStyle: "#000",
            fillStyle: "#000",
            globalCompositeOperation: "destination-out"
          });
          alphaMaskCtx.restore();
        }
        return;
      }
      if (_0x21f52b.type === "fill") {
        const _0x55c700 = _0x21f52b.mode === "alpha";
        const _0x40909a = Number(_0x21f52b.x ?? _0x21f52b.startPoint?.x) || 0;
        const _0x5611ab = Number(_0x21f52b.y ?? _0x21f52b.startPoint?.y) || 0;
        const _0x1cb6d1 = _0x1b13b4.indexOf(_0x21f52b);
        const _0x32b5cb = _0x1cb6d1 >= 0 ? _0x1b13b4.slice(0, _0x1cb6d1) : _0x258df0.slice(0, _0x2263e4);
        const _0x22cd9c = _0x32b5cb.filter(_0x196433 => _0x196433?.type === "brush" || _0x196433?.type === "eraser");
        const _0x5cd990 = Math.floor(_0x40909a * zoom);
        const _0x576a65 = Math.floor(_0x5611ab * zoom);
        const cachedSealedFillRegion = getCachedSealedFillRegion({
          cache: _0x36e144.fillRegionCache || this._fillRegionCache,
          width: _0x3d6ade,
          height: _0x5a855a,
          zoom: zoom,
          fillCommand: _0x21f52b,
          boundaryCommands: _0x22cd9c,
          seedX: _0x5cd990,
          seedY: _0x576a65,
          extraKey: "mode:" + (_0x21f52b.mode || ""),
          pointToPixel: _0x2f1161 => ({
            x: Number(_0x2f1161?.x || 0) * zoom,
            y: Number(_0x2f1161?.y || 0) * zoom
          }),
          getStrokeWidth: _0x17e342 => getBrushLineWidth(_0x17e342?.sizeWorld, zoom, _0x17e342?.type)
        });
        if (_0x55c700) {
          if (alphaMaskCtx) {
            paintFilledRegion(alphaMaskCtx, cachedSealedFillRegion, _0x3d6ade, _0x5a855a, {
              fillStyle: "#fff",
              globalCompositeOperation: "source-over",
              globalAlpha: 1
            });
          } else {
            const _0x3f427d = this._createCheckerboardPattern(_0x38ddd6, zoom);
            paintFilledRegion(_0x38ddd6, cachedSealedFillRegion, _0x3d6ade, _0x5a855a, {
              fillStyle: _0x3f427d,
              globalCompositeOperation: "source-over",
              globalAlpha: 0.8
            });
          }
        } else if (normalMaskCtx) {
          paintFilledRegion(normalMaskCtx, cachedSealedFillRegion, _0x3d6ade, _0x5a855a, {
            fillStyle: "#fff",
            globalCompositeOperation: "source-over"
          });
        } else {
          paintFilledRegion(_0x38ddd6, cachedSealedFillRegion, _0x3d6ade, _0x5a855a, {
            fillStyle: OPAQUE_MASK_PREVIEW_CLEAR,
            globalCompositeOperation: "destination-out"
          });
          paintFilledRegion(_0x38ddd6, cachedSealedFillRegion, _0x3d6ade, _0x5a855a, {
            fillStyle: pixelToolPalette.selectionOverlay,
            globalCompositeOperation: "source-over"
          });
        }
        return;
      }
    });
  },
  _createCheckerboardPattern(_0x4a9019, _0x4336c7) {
    const _0x57c948 = _0x4336c7 * 8;
    const element = document.createElement("canvas");
    element.width = _0x57c948 * 2;
    element.height = _0x57c948 * 2;
    const context = element.getContext("2d");
    const pixelToolPalette = getPixelToolPalette();
    context.fillStyle = pixelToolPalette.checkerLight;
    context.fillRect(0, 0, _0x57c948 * 2, _0x57c948 * 2);
    context.fillStyle = pixelToolPalette.checkerDark;
    context.fillRect(0, 0, _0x57c948, _0x57c948);
    context.fillRect(_0x57c948, _0x57c948, _0x57c948, _0x57c948);
    return _0x4a9019.createPattern(element, "repeat");
  },
  _fillArea(_0x53e883, _0x28ca12) {
    const state = AppStoreDefault.getState();
    const brushMode = state.matting?.brushMode || "normal";
    const _0x2d043d = {
      type: "fill",
      x: Number(_0x53e883?.x) || 0,
      y: Number(_0x53e883?.y) || 0,
      mode: brushMode
    };
    this._commands.push(_0x2d043d);
    this._redoStack = [];
    this._dirty = true;
    this._render();
  },
  _undo() {
    if (this._commands.length === 0) {
      return;
    }
    const _0x37c48b = this._commands.pop();
    this._redoStack.push(_0x37c48b);
    this._dirty = true;
    this._render();
  },
  _redo() {
    if (this._redoStack.length === 0) {
      return;
    }
    const _0x52811d = this._redoStack.pop();
    this._commands.push(_0x52811d);
    this._dirty = true;
    this._render();
  },
  _clear() {
    if (this._commands.length === 0 && this._redoStack.length === 0) {
      return;
    }
    this._commands = [];
    this._redoStack = [];
    this._draft = null;
    this._dirty = true;
    this._baseMaskCleared = true;
    this._render();
  },
  async _save() {
    if (!this.active) {
      return;
    }
    const state = AppStoreDefault.getState();
    const _0x3124cd = state.nodes[this.nodeId];
    if (!_0x3124cd) {
      return;
    }
    const _0x2af375 = this._resolveNodeImageUrl(_0x3124cd);
    if (!_0x2af375) {
      return;
    }
    const element_449650 = this.toolbarEl.querySelector(".act-save");
    const _0x40fe93 = element_449650.querySelector("span");
    const _0x1988ba = _0x40fe93 ? _0x40fe93.textContent : "";
    this._isSaving = true;
    if (_0x40fe93) {
      _0x40fe93.textContent = imageMattingText("actions.saving");
    }
    element_449650.style.pointerEvents = "none";
    try {
      const nodeId = this.nodeId;
      const _0x394600 = Math.max(1, Number(_0x3124cd.width) || 1);
      const _0x33ad6f = Math.max(1, Number(_0x3124cd.height) || 1);
      const id = generateId("mask_save");
      const _0x27be69 = this._commands.filter(_0x4378c6 => _0x4378c6 && (_0x4378c6.type === "brush" || _0x4378c6.type === "eraser" || _0x4378c6.type === "fill")).map(_0xcf60b1 => {
        if (_0xcf60b1.type === "fill") {
          return {
            type: "fill",
            x: Number(_0xcf60b1.x ?? _0xcf60b1.startPoint?.x) || 0,
            y: Number(_0xcf60b1.y ?? _0xcf60b1.startPoint?.y) || 0,
            mode: _0xcf60b1.mode
          };
        }
        return {
          type: _0xcf60b1.type,
          sizeWorld: Number(_0xcf60b1.sizeWorld) || 0,
          mode: _0xcf60b1.mode,
          points: Array.isArray(_0xcf60b1.points) ? _0xcf60b1.points.map(_0x588cbe => ({
            x: Number(_0x588cbe.x),
            y: Number(_0x588cbe.y)
          })) : []
        };
      });
      if (this._baseMaskCleared && _0x27be69.length === 0) {
        AppStoreDefault.updateNodeData(nodeId, {
          mask: "",
          maskPreview: "",
          maskPolarity: "",
          maskPreviewUrl: null,
          maskSaveToken: null
        });
        window._triggerLocalCacheSave?.();
        this.exit({
          silent: true
        });
        return;
      }
      const _0x13d0ad = this._baseMaskCleared ? "" : normalizeLocalPath(_0x3124cd?.mask);
      const promise = await new Promise(_0x1c3f73 => this.canvasEl.toBlob(_0x1c3f73, "image/png"));
      if (!promise) {
        throw new Error(imageMattingText("errors.canvasExportFailed"));
      }
      const objectURL = URL.createObjectURL(promise);
      AppStoreDefault.updateNodeData(nodeId, {
        maskPreviewUrl: objectURL,
        maskSaveToken: id
      });
      window._triggerLocalCacheSave?.();
      this.exit({
        silent: true
      });
      (async () => {
        const _0x514a87 = await this._loadImage(_0x2af375);
        const naturalWidth = _0x514a87.naturalWidth || _0x514a87.width;
        const naturalHeight = _0x514a87.naturalHeight || _0x514a87.height;
        const _0x44dce9 = Math.max(_0x394600 / naturalWidth, _0x33ad6f / naturalHeight) || 1;
        const _0x33a438 = naturalWidth * _0x44dce9;
        const _0x98f181 = naturalHeight * _0x44dce9;
        const _0x47cdb3 = (_0x394600 - _0x33a438) / 2;
        const _0x460c79 = (_0x33ad6f - _0x98f181) / 2;
        const _0x4208dc = _0x111d70 => {
          const _0x5bcf91 = (Number(_0x111d70?.x) - _0x47cdb3) / _0x44dce9;
          const _0x10181d = (Number(_0x111d70?.y) - _0x460c79) / _0x44dce9;
          return {
            x: Math.max(0, Math.min(naturalWidth - 1, _0x5bcf91)),
            y: Math.max(0, Math.min(naturalHeight - 1, _0x10181d))
          };
        };
        const element = document.createElement("canvas");
        element.width = naturalWidth;
        element.height = naturalHeight;
        const context = element.getContext("2d");
        context.imageSmoothingEnabled = false;
        const cssVar = getCssVar("--canvas-white");
        const cssVar2 = getCssVar("--canvas-black");
        context.fillStyle = cssVar2;
        context.fillRect(0, 0, naturalWidth, naturalHeight);
        if (_0x13d0ad) {
          try {
            const _0x3650ca = await this._loadImage(localPathToUrl(_0x13d0ad));
            context.drawImage(_0x3650ca, 0, 0, naturalWidth, naturalHeight);
            const _0x46fbc9 = AppStoreDefault.getState().nodes?.[nodeId];
            const _0x1f7705 = String(_0x46fbc9?.maskPolarity || "").trim();
            if (_0x1f7705 !== "paint-white") {
              this._invertCanvasBinary(context);
            }
          } catch (error_6d39b5) {}
        }
        const _0x502a05 = (_0x43a84f, _0x32aff7, _0x105096 = 1) => {
          const _0x138183 = (Array.isArray(_0x43a84f.points) ? _0x43a84f.points : []).map(_0x973329 => _0x4208dc(_0x973329));
          if (!_0x138183.length) {
            return;
          }
          context.save();
          const _0x183212 = _0x105096 >= 6 ? "eraser" : "brush";
          const brushLineWidth = getBrushLineWidth(_0x43a84f.sizeWorld, 1 / _0x44dce9, _0x183212);
          drawRoundBrushStroke(context, {
            points: _0x138183,
            lineWidth: _0x183212 === "eraser" ? getEraserClearLineWidth(brushLineWidth) : brushLineWidth,
            strokeStyle: _0x32aff7,
            fillStyle: _0x32aff7,
            globalCompositeOperation: "source-over"
          });
          context.restore();
        };
        _0x27be69.forEach((_0x4415f6, _0x50f896) => {
          if (!_0x4415f6) {
            return;
          }
          if (_0x4415f6.type === "brush") {
            _0x502a05(_0x4415f6, cssVar, 1);
            return;
          }
          if (_0x4415f6.type === "eraser") {
            _0x502a05(_0x4415f6, cssVar2, 6);
            return;
          }
          if (_0x4415f6.type === "fill") {
            const _0x2724e6 = _0x27be69.slice(0, _0x50f896).filter(_0x6475b3 => _0x6475b3?.type === "brush" || _0x6475b3?.type === "eraser");
            const binaryBoundaryMask = buildBinaryBoundaryMask({
              width: naturalWidth,
              height: naturalHeight,
              commands: _0x2724e6,
              pointToPixel: _0x265f77 => {
                const _0x3d0e2a = _0x4208dc(_0x265f77 || {});
                return {
                  x: _0x3d0e2a.x,
                  y: _0x3d0e2a.y
                };
              },
              getStrokeWidth: _0x5bcf11 => getBrushLineWidth(_0x5bcf11?.sizeWorld, 1 / _0x44dce9, _0x5bcf11?.type)
            });
            const _0x5733ae = _0x4208dc({
              x: _0x4415f6.x,
              y: _0x4415f6.y
            });
            const _0x4e0bb6 = floodFillRegion(binaryBoundaryMask.mask, binaryBoundaryMask.width, binaryBoundaryMask.height, Math.floor(_0x5733ae.x), Math.floor(_0x5733ae.y));
            const _0x1a8305 = sealRegionToBoundary(_0x4e0bb6, binaryBoundaryMask.mask, binaryBoundaryMask.width, binaryBoundaryMask.height);
            paintFilledRegion(context, _0x1a8305, naturalWidth, naturalHeight, {
              fillStyle: cssVar,
              globalCompositeOperation: "source-over"
            });
            return;
          }
        });
        const data = context.getImageData(0, 0, naturalWidth, naturalHeight).data;
        const _0x3ece07 = Math.max(1, Math.floor(Math.max(naturalWidth, naturalHeight) / 256));
        let _0x17cfbb = false;
        for (let _0x4683a0 = 0; _0x4683a0 < naturalHeight && !_0x17cfbb; _0x4683a0 += _0x3ece07) {
          for (let _0x5cf13e = 0; _0x5cf13e < naturalWidth; _0x5cf13e += _0x3ece07) {
            const _0x808702 = (_0x4683a0 * naturalWidth + _0x5cf13e) * 4;
            const _0x288987 = data[_0x808702];
            const _0x26c36b = data[_0x808702 + 1];
            const _0x3175aa = data[_0x808702 + 2];
            if (_0x288987 > 5 || _0x26c36b > 5 || _0x3175aa > 5) {
              _0x17cfbb = true;
              break;
            }
          }
        }
        if (!_0x17cfbb) {
          const _0xcc6afd = AppStoreDefault.getState().nodes?.[nodeId];
          if (!_0xcc6afd || _0xcc6afd.maskSaveToken !== id) {
            URL.revokeObjectURL(objectURL);
            return;
          }
          AppStoreDefault.updateNodeData(nodeId, {
            mask: "",
            maskPreview: "",
            maskPolarity: "",
            maskPreviewUrl: null,
            maskSaveToken: null
          });
          AppStoreDefault.setSelectedNodes([nodeId]);
          commit();
          URL.revokeObjectURL(objectURL);
          window._triggerLocalCacheSave?.();
          return;
        }
        const promise2 = await new Promise(_0x2bd0ea => element.toBlob(_0x2bd0ea, "image/png"));
        if (!promise2) {
          throw new Error(imageMattingText("errors.canvasExportFailed"));
        }
        const _0xfb7f60 = await saveOutputBlob(promise2, {
          ext: "png",
          subDir: "mask",
          kind: "mask"
        });
        const resultLocalPath = pickResultLocalPath(_0xfb7f60);
        const _0x5a5c27 = await saveOutputBlob(promise, {
          ext: "png",
          subDir: "mask_preview"
        });
        const resultLocalPath2 = pickResultLocalPath(_0x5a5c27);
        const _0x342a80 = AppStoreDefault.getState().nodes?.[nodeId];
        if (!_0x342a80 || _0x342a80.maskSaveToken !== id) {
          URL.revokeObjectURL(objectURL);
          return;
        }
        AppStoreDefault.updateNodeData(nodeId, {
          mask: resultLocalPath,
          maskPreview: resultLocalPath2,
          maskPolarity: "paint-white",
          maskPreviewUrl: null,
          maskSaveToken: null
        });
        AppStoreDefault.setSelectedNodes([nodeId]);
        commit();
        URL.revokeObjectURL(objectURL);
        window._triggerLocalCacheSave?.();
      })().catch(() => {
        const _0x159d84 = AppStoreDefault.getState().nodes?.[nodeId];
        if (!_0x159d84 || _0x159d84.maskSaveToken !== id) {
          try {
            URL.revokeObjectURL(objectURL);
          } catch (error_90d637) {}
          return;
        }
        AppStoreDefault.updateNodeData(nodeId, {
          maskSaveToken: null
        });
        window.showToast?.(imageMattingText("toasts.saveFailed"), "error");
      });
    } catch (error_3274c9) {
      console.error("[Matting] 保存失败:", error_3274c9);
      window.showToast?.(imageMattingText("toasts.saveFailed"), "error");
    } finally {
      if (_0x40fe93) {
        _0x40fe93.textContent = _0x1988ba;
      }
      element_449650.style.pointerEvents = "auto";
      this._isSaving = false;
      this._syncLocaleTexts();
    }
  },
  _resolveNodeImageUrl(asset) {
    const mainImageIndex = asset.mainImageIndex || 0;
    const images = asset.images && asset.images[mainImageIndex];
    const localPath = asset.localPath || images?.localPath;
    const _0x20d3a4 = localPathToUrl(localPath);
    if (_0x20d3a4) {
      return _0x20d3a4;
    }
    return asset.src || asset.sourceUrl || asset.imageUrl || asset.thumbUrl || images?.imageUrl || images?.thumbUrl || "";
  },
  _invertCanvasBinary(_0x29efa8) {
    const canvas = _0x29efa8?.canvas;
    const width = canvas?.width || 0;
    const height = canvas?.height || 0;
    if (!width || !height) {
      return;
    }
    const imageData = _0x29efa8.getImageData(0, 0, width, height);
    const data = imageData.data;
    for (let _0x2daacf = 0; _0x2daacf < data.length; _0x2daacf += 4) {
      data[_0x2daacf] = 255 - data[_0x2daacf];
      data[_0x2daacf + 1] = 255 - data[_0x2daacf + 1];
      data[_0x2daacf + 2] = 255 - data[_0x2daacf + 2];
    }
    _0x29efa8.putImageData(imageData, 0, 0);
  },
  _createMaskBaseCanvas(node, _0x2fcba2 = "paint-white") {
    const _0x148b78 = Math.max(1, Number(node?.naturalWidth || node?.width) || 1);
    const _0x163f6f = Math.max(1, Number(node?.naturalHeight || node?.height) || 1);
    const element = document.createElement("canvas");
    element.width = _0x148b78;
    element.height = _0x163f6f;
    const context = element.getContext("2d", {
      willReadFrequently: true
    });
    if (!context) {
      return null;
    }
    context.drawImage(node, 0, 0, _0x148b78, _0x163f6f);
    const imageData = context.getImageData(0, 0, _0x148b78, _0x163f6f);
    const {
      data: data
    } = imageData;
    const _0x2b84bd = String(_0x2fcba2 || "").trim() === "paint-white";
    for (let _0x110f20 = 0; _0x110f20 < data.length; _0x110f20 += 4) {
      const _0x21c49c = Math.max(data[_0x110f20], data[_0x110f20 + 1], data[_0x110f20 + 2]);
      const _0x6fea2d = _0x2b84bd ? _0x21c49c : 255 - _0x21c49c;
      const _0x473523 = _0x6fea2d > 5 ? _0x6fea2d : 0;
      data[_0x110f20] = 255;
      data[_0x110f20 + 1] = 255;
      data[_0x110f20 + 2] = 255;
      data[_0x110f20 + 3] = _0x473523;
    }
    context.putImageData(imageData, 0, 0);
    return element;
  },
  _loadExistingMask() {
    if (!this.active) {
      return;
    }
    const stateRaw = AppStoreDefault.getStateRaw();
    const _0x84e73b = stateRaw.nodes?.[this.nodeId];
    const _0x11b3e1 = String(_0x84e73b?.mask || "").trim();
    const _0x3a2453 = String(_0x84e73b?.maskPreviewUrl || _0x84e73b?.maskPreview || "").trim();
    const _0x33b200 = !!_0x11b3e1;
    const _0x552391 = _0x33b200 ? _0x11b3e1 : _0x3a2453;
    if (!_0x552391) {
      return;
    }
    const _0x319658 = _0x552391.startsWith("blob:") || _0x552391.startsWith("data:") ? _0x552391 : localPathToUrl(_0x552391);
    if (!_0x319658) {
      return;
    }
    (async () => {
      const _0xf70c56 = await this._loadImage(_0x319658);
      if (!this.active) {
        return;
      }
      this._commands = this._commands.filter(_0x8c56b4 => _0x8c56b4?.type !== "mask-preview" && _0x8c56b4?.type !== "mask-base");
      if (_0x33b200) {
        const _0x5e295a = this._createMaskBaseCanvas(_0xf70c56, _0x84e73b?.maskPolarity);
        if (_0x5e295a) {
          this._commands.unshift({
            type: "mask-base",
            canvas: _0x5e295a
          });
        }
      } else {
        this._commands.unshift({
          type: "mask-preview",
          img: _0xf70c56
        });
      }
      this._redoStack = [];
      this._render();
    })().catch(() => {});
  },
  _loadImage(_0x3cc2c1) {
    return new Promise((_0x40f1b2, _0x415fc2) => {
      const image = new Image();
      image.crossOrigin = "anonymous";
      image.onload = () => _0x40f1b2(image);
      image.onerror = () => _0x415fc2(new Error(imageMattingText("errors.imageLoadFailed")));
      image.src = _0x3cc2c1;
    });
  }
};
export default ImageMattingController;
