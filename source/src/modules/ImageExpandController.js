import { openDebugRequestWindow } from "./debugRequestWindow.js";
import AppStoreDefault from "../core/stores/appStore.js";
import { positionCanvasEditorToolbar } from "../components/shared/canvasEditorSurface.js";
import { bindImageFunctionControls, getImageFunctionRequestSettings, getImageFunctionSelection, renderImageFunctionControls } from "./imageFunctionControls.js";
import { worldToScreen, generateId } from "../core/math.js";
import { getDisplayModelName } from "./providers.js";
import { IMAGE_MODELS } from "../config/modelConfig.js";
import { buildGenerateImageRequest, generateImage } from "../../api/aiImageApi.js";
import { calcSafeSpawnPosNearNode } from "./nodeSpawn.js";
import { buildSourceMediaNodePayload, getNodeDefaultSize } from "../services/fileService.js";
import { OUTPUT_RATIO_SWITCH_THRESHOLD, calcDisplaySizeByMedia, resolveInputRatioBasis, resolveOutputMediaSize, shouldSwitchToOutputRatio } from "../services/mediaRatioService.js";
import { buildImageFunctionModelCatalog, findImageFunctionProviderByModel, getDefaultImageFunctionModelState } from "./imageFunctionModelMenu.js";
import { DEBUG_WRENCH_ICON_HTML, formatFinalApiDebugRequest, buildFinalApiDebugPreview } from "../utils/debugRequestPreview.js";
import { resolveImageNodeUrl } from "./imageNodeImageUrl.js";
import { waitForImageElementReady } from "./imageOverlayReadiness.js";
import { bindImageOverlayViewportPreview } from "./imageOverlayViewportPreview.js";
import { bindToolbarUpMenus, renderToolbarUpMenu } from "./imageToolbarUpMenu.js";
import { buildImageGenerationFailurePatch, buildImageGenerationResultPatch } from "../components/aigenImage/imageGenerationResultRenderer.js";
import { buildGenerationStartPatch } from "../core/generationTaskLifecycle.js";
import { buildAsyncTaskPatch as buildAsyncTaskPatch2, buildDreaminaTaskPatch as buildDreaminaTaskPatch2, buildRunningHubTaskPatch as buildRunningHubTaskPatch2 } from "../core/generationTaskProtocolState.js";
import { isTaskCancelled } from "../core/generationTaskUiState.js";
import { isDreaminaImageTaskModel, isRunningHubImageTaskModel, resolveImageTaskProvider, shouldUseRunningHubOpenapiQuery } from "./imageTaskModelResolver.js";
import { onLocaleChange, t } from "../i18n/index.js";
const IMAGE_EXPAND_PROMPT = "移除绿区域，并在绿色区域内生成符合画面的场景";
function imageExpandText(_0x264dde, _0x4dd019 = {}) {
  return t("imageExpand." + _0x264dde, _0x4dd019);
}
const EXPAND_RATIO_OPTIONS = [{
  value: "original",
  labelKey: "ratio.original"
}, {
  value: "21:9",
  label: "21:9"
}, {
  value: "16:9",
  label: "16:9"
}, {
  value: "9:16",
  label: "9:16"
}, {
  value: "4:3",
  label: "4:3"
}, {
  value: "3:4",
  label: "3:4"
}, {
  value: "1:1",
  label: "1:1"
}];
function getExpandRatioOptions() {
  return EXPAND_RATIO_OPTIONS.map(_0x21da23 => ({
    ..._0x21da23,
    label: _0x21da23.labelKey ? imageExpandText(_0x21da23.labelKey) : _0x21da23.label,
    selectedLabel: _0x21da23.value === "original" ? imageExpandText("ratio.selectedOriginal") : _0x21da23.label
  }));
}
function isRunningHubTaskModel(_0x36136c, _0x3b1719) {
  return isRunningHubImageTaskModel(_0x36136c, _0x3b1719);
}
function isDreaminaTaskModel(_0x2f4232, _0x4e7d85) {
  return isDreaminaImageTaskModel(_0x2f4232, _0x4e7d85);
}
function buildRunningHubTaskPatch({
  taskId = "",
  status = "pending",
  startedAt = 0,
  recovering = false,
  useOpenapiQuery = false
} = {}) {
  return buildRunningHubTaskPatch2({
    taskId: taskId,
    status: status,
    startedAt: startedAt,
    recovering: recovering,
    useOpenapiQuery: useOpenapiQuery
  });
}
function buildDreaminaTaskPatch({
  submitId = "",
  status = "pending",
  phase = "generating",
  label = imageExpandText("task.generating"),
  startedAt = 0,
  recovering = false
} = {}) {
  return buildDreaminaTaskPatch2({
    submitId: submitId,
    status: status,
    phase: phase,
    label: label,
    startedAt: startedAt,
    recovering: recovering,
    defaultLabel: imageExpandText("task.generating")
  });
}
function buildAsyncTaskPatch({
  provider = "",
  kind = "image",
  taskId = "",
  status = "pending",
  startedAt = 0,
  recovering = false
} = {}) {
  return buildAsyncTaskPatch2({
    provider: provider,
    kind: kind,
    taskId: taskId,
    status: status,
    startedAt: startedAt,
    recovering: recovering
  });
}
function persistRunningHubResumeCache() {
  try {
    window._triggerLocalCacheSave?.();
  } catch {}
}
function buildImageExpandOutputText(_0x5ce5fc, {
  error = ""
} = {}) {
  const _0x4054f8 = {
    model: _0x5ce5fc,
    prompt: imageExpandText("output.promptDisplay"),
    error: error
  };
  if (error) {
    return imageExpandText("output.failed", _0x4054f8);
  } else {
    return imageExpandText("output.started", _0x4054f8);
  }
}
function buildExpandModelCatalog() {
  return buildImageFunctionModelCatalog(IMAGE_MODELS);
}
function findProviderKeyByModel(_0x2d6034, _0x104c71) {
  const _0x2ce5df = String(_0x104c71 || "").trim();
  if (!_0x2ce5df) {
    return null;
  }
  for (const [_0xedb003, _0x38ad5e] of Object.entries(_0x2d6034 || {})) {
    const _0x3b8271 = Array.isArray(_0x38ad5e?.models) ? _0x38ad5e.models : [];
    if (_0x3b8271.some(_0x453d82 => _0x453d82?.id === _0x2ce5df)) {
      return _0xedb003;
    }
  }
  return findImageFunctionProviderByModel(_0x2d6034, _0x2ce5df);
}
function buildSeedreamMigrationPatch(_0xfeff39) {
  _0xfeff39;
  return null;
}
const ImageExpandController = {
  active: false,
  nodeId: null,
  nodeData: null,
  ratioStr: "original",
  imageSize: "1K",
  model: null,
  provider: null,
  overlayEl: null,
  frameEl: null,
  frameRect: null,
  _pointerState: null,
  imgEl: null,
  toolbarEl: null,
  ratioMenuEl: null,
  sizeMenuEl: null,
  modelMenuEl: null,
  _unsubscribe: null,
  _unsubscribeViewportPreview: null,
  _view: null,
  _expandModelCatalog: null,
  _unbindToolbarUpMenus: null,
  _unsubscribeLocale: null,
  cleanup: null,
  init(_0x2805e6) {
    if (this.active) {
      return;
    }
    const stateRaw = AppStoreDefault.getStateRaw();
    const _0x4cbc58 = stateRaw.nodes?.[_0x2805e6];
    if (!_0x4cbc58) {
      return;
    }
    this.active = true;
    this.nodeId = _0x2805e6;
    this._expandModelCatalog = buildExpandModelCatalog();
    const _0x4f8ffb = this._normalizeLegacySeedreamNode(_0x4cbc58);
    this.nodeData = _0x4f8ffb;
    this._view = {
      viewport: stateRaw.viewport,
      node: _0x4f8ffb
    };
    this.ratioStr = "original";
    this.imageSize = "1K";
    const _0x270267 = this._getExpandModelCatalog();
    const defaultImageFunctionModelState = getDefaultImageFunctionModelState(_0x270267);
    const _0x278610 = String(_0x4f8ffb?.model || "").trim();
    const _0x431c47 = String(_0x4f8ffb?.provider || "").trim();
    const providerKeyByModel = findProviderKeyByModel(_0x270267, _0x278610);
    if (providerKeyByModel) {
      this.model = _0x278610;
      this.provider = providerKeyByModel;
    } else if (defaultImageFunctionModelState.model) {
      this.model = defaultImageFunctionModelState.model;
      this.provider = defaultImageFunctionModelState.provider;
    } else {
      this.model = _0x278610 || "";
      this.provider = resolveImageTaskProvider(_0x278610, _0x431c47, defaultImageFunctionModelState.provider || "");
    }
    this._createUI();
    this._bindEvents();
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
    this._unsubscribe = AppStoreDefault.subscribeSelector(_0x292f57 => {
      const _0x183d0f = _0x292f57.nodes?.[_0x2805e6];
      const viewport = _0x292f57.viewport || {
        x: 0,
        y: 0,
        zoom: 1
      };
      return {
        hasNode: !!_0x183d0f,
        vx: viewport.x,
        vy: viewport.y,
        vz: viewport.zoom || 1,
        vox: viewport._screenOriginX || 0,
        voy: viewport._screenOriginY || 0,
        nx: _0x183d0f ? _0x183d0f.x : 0,
        ny: _0x183d0f ? _0x183d0f.y : 0,
        nw: _0x183d0f ? _0x183d0f.width : 0,
        nh: _0x183d0f ? _0x183d0f.height : 0
      };
    }, _0x18f05e => {
      if (!_0x18f05e?.hasNode) {
        return;
      }
      const _0x25dfe3 = AppStoreDefault.getStateRaw().nodes?.[_0x2805e6];
      if (!_0x25dfe3) {
        return;
      }
      const _0x3e5beb = this._normalizeLegacySeedreamNode(_0x25dfe3);
      this.nodeData = _0x3e5beb;
      this._view = {
        viewport: {
          x: _0x18f05e.vx,
          y: _0x18f05e.vy,
          zoom: _0x18f05e.vz,
          _screenOriginX: _0x18f05e.vox,
          _screenOriginY: _0x18f05e.voy
        },
        node: _0x3e5beb
      };
      this._updateView(this._view);
    });
    this._unsubscribeViewportPreview = bindImageOverlayViewportPreview({
      getView: () => this._view,
      updateView: _0x5d2096 => {
        this._view = _0x5d2096;
        this._updateView(_0x5d2096);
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
        if (this.active) {
          this._updateView(this._view);
        }
      },
      onError: () => {
        this._cancelImageReadyWait = null;
        if (!this.active) {
          return;
        }
        window.showToast?.(imageExpandText("errors.sourceImageLoadFailed"), "error");
        this.exit();
      }
    });
  },
  _getExpandModelCatalog() {
    if (!this._expandModelCatalog) {
      this._expandModelCatalog = buildExpandModelCatalog();
    }
    return this._expandModelCatalog;
  },
  _normalizeLegacySeedreamNode(_0x230fcf) {
    const seedreamMigrationPatch = buildSeedreamMigrationPatch(_0x230fcf);
    if (!seedreamMigrationPatch) {
      return _0x230fcf;
    }
    const _0x2a61aa = {
      ...(_0x230fcf || {}),
      ...seedreamMigrationPatch
    };
    const _0x4ab590 = AppStoreDefault.getStateRaw().nodes?.[this.nodeId];
    if (_0x4ab590) {
      AppStoreDefault.updateNodeData(this.nodeId, seedreamMigrationPatch);
    }
    return _0x2a61aa;
  },
  _getImageUrl() {
    return resolveImageNodeUrl(this.nodeData || {}, {
      preferPreview: true
    });
  },
  _createExpandedImage(_0x59e815, node) {
    return new Promise((_0x455883, _0x3e1239) => {
      const image = new Image();
      image.crossOrigin = "anonymous";
      image.onload = async () => {
        try {
          const element = document.createElement("canvas");
          const context = element.getContext("2d");
          const naturalWidth = image.naturalWidth;
          const naturalHeight = image.naturalHeight;
          const _0x14c41a = _0x59e815;
          const _0x4690c1 = {
            x: node.x || 0,
            y: node.y || 0,
            w: node.width || 1,
            h: node.height || 1
          };
          const _0x145137 = naturalWidth / _0x4690c1.w;
          const _0x1d9c4a = naturalHeight / _0x4690c1.h;
          const _0x5be174 = Math.round(_0x14c41a.w * _0x145137);
          const _0x331e6d = Math.round(_0x14c41a.h * _0x1d9c4a);
          element.width = _0x5be174;
          element.height = _0x331e6d;
          context.fillStyle = "#00FF00";
          context.fillRect(0, 0, _0x5be174, _0x331e6d);
          const _0x3a1fd4 = Math.round((_0x4690c1.x - _0x14c41a.x) * _0x145137);
          const _0x20797f = Math.round((_0x4690c1.y - _0x14c41a.y) * _0x1d9c4a);
          context.drawImage(image, _0x3a1fd4, _0x20797f, naturalWidth, naturalHeight);
          element.toBlob(_0xa0d311 => {
            if (_0xa0d311) {
              const objectURL = URL.createObjectURL(_0xa0d311);
              _0x455883({
                url: objectURL,
                width: _0x5be174,
                height: _0x331e6d
              });
            } else {
              _0x3e1239(new Error(imageExpandText("errors.createExpandedImageFailed")));
            }
          }, "image/png");
        } catch (error_35c81e) {
          _0x3e1239(error_35c81e);
        }
      };
      image.onerror = () => {
        _0x3e1239(new Error(imageExpandText("errors.sourceImageLoadFailed")));
      };
      const imageNodeUrl = resolveImageNodeUrl(node, {
        preferPreview: false
      });
      image.src = imageNodeUrl;
    });
  },
  _buildGenerationPayload(_0x3d5cfd, _0x5cd429, _0x402e31, _0x1e6ea4 = getImageFunctionRequestSettings(this._functionSelection), _0x36f512 = this.ratioStr) {
    const _0x3d6a5a = _0x36f512 === "original";
    return {
      prompt: IMAGE_EXPAND_PROMPT,
      model: _0x3d5cfd,
      provider: _0x5cd429,
      ...(_0x3d6a5a ? {
        suppressAspectRatio: true
      } : {
        aspectRatio: _0x36f512
      }),
      imageSize: this.imageSize,
      ..._0x1e6ea4,
      inputUrls: [_0x402e31],
      batchSize: 1
    };
  },
  _formatDebugRequest(_0x6a2d8e) {
    return formatFinalApiDebugRequest(_0x6a2d8e);
  },
  _showDebugWindow(_0x15662f, _0x5828d8) {
    openDebugRequestWindow({
      outputText: _0x15662f,
      images: _0x5828d8
    });
  },
  async _handleDebug() {
    let _0x53f5a2 = null;
    try {
      const stateRaw = AppStoreDefault.getStateRaw();
      const _0x2bf743 = stateRaw.nodes?.[this.nodeId];
      if (!_0x2bf743) {
        window.showToast?.(imageExpandText("toasts.sourceNodeMissing"), "warn");
        return;
      }
      if (!this.frameRect) {
        this.frameRect = this._calcFrameWorldRect();
      }
      const _0x16d437 = String(this.model || "").trim();
      const imageTaskProvider = resolveImageTaskProvider(_0x16d437, this.provider, "");
      const imageFunctionRequestSettings = getImageFunctionRequestSettings(this._functionSelection);
      const ratioStr = this.ratioStr;
      _0x53f5a2 = await this._createExpandedImage({
        ...this.frameRect
      }, {
        ..._0x2bf743
      });
      const _0x82f27 = this._buildGenerationPayload(_0x16d437, imageTaskProvider, _0x53f5a2.url, imageFunctionRequestSettings, ratioStr);
      const generateImageRequest = await buildGenerateImageRequest(_0x82f27);
      const finalApiDebugPreview = buildFinalApiDebugPreview(generateImageRequest);
      this._showDebugWindow(finalApiDebugPreview.outputText, finalApiDebugPreview.images);
      window.showToast?.(imageExpandText("toasts.debugShown"), "warn");
    } catch (error_584780) {
      console.error("[ImageExpandController] 调试请求构建失败:", error_584780);
      window.showToast?.(imageExpandText("toasts.debugBuildFailed", {
        error: error_584780?.message || imageExpandText("errors.unknown")
      }), "error");
    } finally {
      if (_0x53f5a2?.url) {
        URL.revokeObjectURL(_0x53f5a2.url);
      }
    }
  },
  _parseRatio() {
    if (this.ratioStr === "original") {
      return (this.nodeData.width || 1) / (this.nodeData.height || 1);
    }
    const _0x572760 = this.ratioStr.split(":").map(_0x2e0c89 => Number(_0x2e0c89));
    if (_0x572760.length !== 2 || !_0x572760[0] || !_0x572760[1]) {
      return (this.nodeData.width || 1) / (this.nodeData.height || 1);
    }
    return _0x572760[0] / _0x572760[1];
  },
  _calcFrameWorldRect() {
    const nodeData = this.nodeData;
    const width = nodeData.width || 1;
    const height = nodeData.height || 1;
    const _0x2ce894 = nodeData.x + width / 2;
    const _0x5b6dcd = nodeData.y + height / 2;
    const _0x47645a = width / height;
    const _0x54f5b5 = this._parseRatio();
    let _0x4b46ff;
    let _0x4882a7;
    if (_0x54f5b5 >= _0x47645a) {
      _0x4882a7 = height;
      _0x4b46ff = height * _0x54f5b5;
    } else {
      _0x4b46ff = width;
      _0x4882a7 = width / _0x54f5b5;
    }
    const _0x31e49d = 1.35;
    const _0x22b56e = Math.max(width, _0x4b46ff) * _0x31e49d;
    const _0x595471 = Math.max(height, _0x4882a7) * _0x31e49d;
    return {
      x: _0x2ce894 - _0x22b56e / 2,
      y: _0x5b6dcd - _0x595471 / 2,
      w: _0x22b56e,
      h: _0x595471
    };
  },
  _getNodeWorldRect() {
    const nodeData = this.nodeData || {};
    const width = nodeData.width || 1;
    const height = nodeData.height || 1;
    return {
      x: nodeData.x || 0,
      y: nodeData.y || 0,
      w: width,
      h: height
    };
  },
  _clampFrameRect(_0x1ec8de) {
    const _0xf78feb = this._getNodeWorldRect();
    const _0x2dd922 = (_0x5086a5, _0x39e91c, _0x405468) => Math.min(_0x405468, Math.max(_0x39e91c, _0x5086a5));
    const _0x26406e = {
      x: Number(_0x1ec8de?.x) || 0,
      y: Number(_0x1ec8de?.y) || 0,
      w: Number(_0x1ec8de?.w) || 1,
      h: Number(_0x1ec8de?.h) || 1
    };
    const _0xe764e1 = Math.max(_0xf78feb.w, 24);
    const _0x4fd7e6 = Math.max(_0xf78feb.h, 24);
    _0x26406e.w = Math.max(_0x26406e.w, _0xe764e1);
    _0x26406e.h = Math.max(_0x26406e.h, _0x4fd7e6);
    if (this.ratioStr !== "original") {
      const _0x1058b5 = this._parseRatio();
      const _0x2e6618 = _0x26406e.x + _0x26406e.w / 2;
      const _0x36b7b2 = _0x26406e.y + _0x26406e.h / 2;
      let w = _0x26406e.w;
      let h = _0x26406e.h;
      if (w / h > _0x1058b5) {
        h = w / _0x1058b5;
      } else {
        w = h * _0x1058b5;
      }
      if (w < _0xe764e1) {
        w = _0xe764e1;
        h = w / _0x1058b5;
      }
      if (h < _0x4fd7e6) {
        h = _0x4fd7e6;
        w = h * _0x1058b5;
      }
      _0x26406e.w = w;
      _0x26406e.h = h;
      _0x26406e.x = _0x2e6618 - _0x26406e.w / 2;
      _0x26406e.y = _0x36b7b2 - _0x26406e.h / 2;
    }
    const _0x3327d9 = _0xf78feb.x + _0xf78feb.w - _0x26406e.w;
    const x = _0xf78feb.x;
    const _0x4078a1 = _0xf78feb.y + _0xf78feb.h - _0x26406e.h;
    const y = _0xf78feb.y;
    _0x26406e.x = _0x2dd922(_0x26406e.x, _0x3327d9, x);
    _0x26406e.y = _0x2dd922(_0x26406e.y, _0x4078a1, y);
    return _0x26406e;
  },
  _closeToolbarUpMenus(_0x5e50d2 = null) {
    this.toolbarEl?.querySelectorAll("[data-toolbar-up-menu-menu]").forEach(element_4daad9 => {
      if (element_4daad9 === _0x5e50d2) {
        return;
      }
      const _0x5f57f2 = String(element_4daad9?.dataset?.toolbarUpMenuOpenClass || "open").trim() || "open";
      element_4daad9.classList.remove(_0x5f57f2);
      element_4daad9.classList.remove("open");
      element_4daad9.classList.remove("show");
    });
  },
  _createUI() {
    const element = document.createElement("div");
    element.className = "v2-expand-overlay";
    const element2 = document.createElement("div");
    element2.className = "v2-expand-frame";
    ["tl", "tr", "bl", "br", "tm", "bm", "lm", "rm"].forEach(_0x26f199 => {
      const element3 = document.createElement("div");
      element3.className = "v2-expand-handle " + _0x26f199;
      element3.dataset.handle = _0x26f199;
      element2.appendChild(element3);
    });
    const element3 = document.createElement("img");
    element3.className = "v2-expand-img";
    element3.draggable = false;
    element3.src = this._getImageUrl();
    element.appendChild(element2);
    element.appendChild(element3);
    document.body.appendChild(element);
    this.overlayEl = element;
    this.frameEl = element2;
    this.imgEl = element3;
    this.frameRect = this._calcFrameWorldRect();
    const element4 = document.createElement("div");
    element4.className = "v2-expand-toolbar";
    const _0x4cc750 = this._getExpandModelCatalog();
    this._functionSelection = getImageFunctionSelection(this.model, AppStoreDefault.getStateRaw().nodes?.[this.nodeId], this.imageSize);
    element4.innerHTML = "\n      <button class=\"v2-expand-toolbar-btn exit\" title=\"" + imageExpandText("actions.exit") + "\">\n        <svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><path d=\"M18 6L6 18M6 6l12 12\"/></svg>\n      </button>\n      " + renderImageFunctionControls(this._functionSelection, _0x4cc750) + "\n      " + renderToolbarUpMenu({
      fieldId: "ratio",
      value: this.ratioStr,
      options: getExpandRatioOptions(),
      triggerClass: "ratio-toggle",
      labelClass: "ratio-text",
      menuClass: "v2-expand-menu ratio-menu",
      itemClass: "v2-expand-menu-item"
    }) + "\n      <button class=\"v2-expand-toolbar-btn debug-wrench-btn\" type=\"button\" title=\"" + imageExpandText("actions.debugApiParams") + "\" aria-label=\"" + imageExpandText("actions.debugApiParams") + "\">\n        " + DEBUG_WRENCH_ICON_HTML + "\n      </button>\n      <button class=\"v2-expand-toolbar-btn go img-gen-btn\" title=\"" + imageExpandText("actions.generate") + "\">\n        <svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><path d=\"M12 19V5\"/><path d=\"M5 12l7-7 7 7\"/></svg>\n      </button>\n    ";
    const _0x20cfbb = element4.querySelector("[data-toolbar-up-menu=\"ratio\"]");
    element4.querySelector(".ui-schema-resolution-slot").before(_0x20cfbb);
    document.body.appendChild(element4);
    this.toolbarEl = element4;
    this.ratioMenuEl = element4.querySelector(".ratio-menu");
    this.sizeMenuEl = element4.querySelector(".size-menu");
    this.modelMenuEl = element4.querySelector(".model-menu");
    this._updateView(this._view);
    this._syncLocaleTexts();
  },
  _syncLocaleTexts() {
    if (!this.toolbarEl) {
      return;
    }
    const _0x4ffa80 = this.toolbarEl.querySelector(".exit");
    if (_0x4ffa80) {
      _0x4ffa80.title = imageExpandText("actions.exit");
    }
    const element_1492da = this.toolbarEl.querySelector(".debug-wrench-btn");
    if (element_1492da) {
      const _0x261c3b = imageExpandText("actions.debugApiParams");
      element_1492da.title = _0x261c3b;
      element_1492da.setAttribute("aria-label", _0x261c3b);
    }
    const _0x4d0c6a = this.toolbarEl.querySelector(".go");
    if (_0x4d0c6a) {
      _0x4d0c6a.title = imageExpandText("actions.generate");
    }
    const _0x3e1e4a = (_0x12725d, _0x2995d1, _0x5d95b6) => {
      const map = new Map(_0x2995d1.map(_0x261462 => [String(_0x261462.value || ""), _0x261462]));
      const _0x38692f = this.toolbarEl.querySelector("[data-toolbar-up-menu=\"" + _0x12725d + "\"]");
      const _0x54acf4 = map.get(String(_0x5d95b6 || "")) || _0x2995d1[0];
      const _0x588a07 = _0x38692f?.querySelector("[data-toolbar-up-menu-label]");
      if (_0x588a07 && _0x54acf4) {
        _0x588a07.textContent = _0x54acf4.selectedLabel || _0x54acf4.label || _0x5d95b6;
      }
      _0x38692f?.querySelectorAll("[data-toolbar-up-menu-item]")?.forEach(element_20e988 => {
        const _0x1aaad1 = map.get(String(element_20e988.dataset.toolbarUpMenuValue || ""));
        if (!_0x1aaad1) {
          return;
        }
        element_20e988.dataset.toolbarUpMenuLabel = _0x1aaad1.selectedLabel || _0x1aaad1.label;
        const _0x3e933a = element_20e988.querySelector(".floating-menu-label");
        if (_0x3e933a) {
          _0x3e933a.textContent = _0x1aaad1.label;
        }
      });
    };
    _0x3e1e4a("ratio", getExpandRatioOptions(), this.ratioStr);
  },
  _updateView(_0x51f156 = this._view) {
    if (!this.active) {
      return;
    }
    const node = _0x51f156?.node;
    const viewport = _0x51f156?.viewport;
    if (!node) {
      return;
    }
    this.nodeData = node;
    if (!this.frameRect) {
      this.frameRect = this._calcFrameWorldRect();
    }
    this.frameRect = this._clampFrameRect(this.frameRect);
    const frameRect = this.frameRect;
    const _0x1af536 = worldToScreen(frameRect.x, frameRect.y, viewport);
    const _0x5d037b = Math.round(frameRect.w * viewport.zoom);
    const _0x1570e2 = Math.round(frameRect.h * viewport.zoom);
    this.frameEl.style.left = Math.round(_0x1af536.x) + "px";
    this.frameEl.style.top = Math.round(_0x1af536.y) + "px";
    this.frameEl.style.width = _0x5d037b + "px";
    this.frameEl.style.height = _0x1570e2 + "px";
    const _0x3c4b37 = worldToScreen(node.x, node.y, viewport);
    const _0x12153f = Math.round(node.width * viewport.zoom);
    const _0x503640 = Math.round(node.height * viewport.zoom);
    this.imgEl.style.left = Math.round(_0x3c4b37.x) + "px";
    this.imgEl.style.top = Math.round(_0x3c4b37.y) + "px";
    this.imgEl.style.width = _0x12153f + "px";
    this.imgEl.style.height = _0x503640 + "px";
    if (this.toolbarEl) {
      positionCanvasEditorToolbar(this.toolbarEl, {
        center: _0x3c4b37.x + _0x12153f / 2,
        top: _0x3c4b37.y + _0x503640 + 14
      });
    }
  },
  _bindEvents() {
    const _0x182538 = _0x1f8bfa => {
      if (_0x1f8bfa.key === "Escape") {
        this.exit();
      }
    };
    window.addEventListener("keydown", _0x182538);
    const _0x57f1a2 = event_12c6ac => event_12c6ac.stopPropagation();
    this.overlayEl.addEventListener("wheel", _0x57f1a2, {
      passive: true
    });
    this.toolbarEl.addEventListener("pointerdown", event_271332 => event_271332.stopPropagation());
    this.toolbarEl.querySelector(".exit").onclick = () => this.exit();
    const _0x2d575d = () => {
      this._closeToolbarUpMenus();
      this._functionControls?.closeMenus();
    };
    this._functionControls = bindImageFunctionControls(this.toolbarEl, {
      selection: this._functionSelection,
      onBeforeOpen: () => this._closeToolbarUpMenus(),
      onChange: _0x254790 => {
        this._functionSelection = _0x254790;
        this.model = _0x254790.modelId;
        this.provider = _0x254790.provider;
        this.imageSize = _0x254790.generationParams.imageSize || this.imageSize;
        AppStoreDefault.updateNodeData(this.nodeId, {
          model: _0x254790.modelId,
          provider: _0x254790.provider,
          generationParams: _0x254790.generationParams,
          generationParamsByModel: _0x254790.generationParamsByModel,
          providerProfileId: _0x254790.providerProfileId,
          providerProfileIdByModel: _0x254790.providerProfileIdByModel
        });
      },
      onResize: () => this.active && this._updateView(this._view)
    });
    this._unbindToolbarUpMenus = bindToolbarUpMenus(this.toolbarEl, {
      onBeforeOpen: () => this._functionControls?.closeMenus(),
      onSelect: ({
        fieldId: _0x39d5f1,
        value: _0x143b92
      }) => {
        if (_0x39d5f1 !== "ratio") {
          return;
        }
        this.ratioStr = String(_0x143b92 || "original");
        this.frameRect = this._calcFrameWorldRect();
        this._updateView(this._view);
      }
    });
    const _0x131638 = this.toolbarEl.querySelector(".debug-wrench-btn");
    _0x131638.onclick = event_1eda44 => {
      event_1eda44.stopPropagation();
      event_1eda44.preventDefault();
      _0x2d575d();
      this._handleDebug();
    };
    this.toolbarEl.querySelector(".go").onclick = async () => {
      const imageFunctionRequestSettings = getImageFunctionRequestSettings(this._functionSelection);
      const ratioStr = this.ratioStr;
      let _0x3ea60c = null;
      let _0x430342 = null;
      let inputRatioBasis = resolveInputRatioBasis();
      const _0x1724c6 = String(this.model || "").trim();
      const imageTaskProvider = resolveImageTaskProvider(_0x1724c6, this.provider, "");
      const isRunningHubTaskModel2 = isRunningHubTaskModel(_0x1724c6, imageTaskProvider);
      const isDreaminaTaskModel2 = isDreaminaTaskModel(_0x1724c6, imageTaskProvider);
      const _0x8ba173 = !isRunningHubTaskModel2 && !isDreaminaTaskModel2;
      const _0x819f9b = String(imageTaskProvider || "").trim().toLowerCase();
      const shouldUseRunningHubOpenapiQuery2 = shouldUseRunningHubOpenapiQuery(_0x1724c6, imageTaskProvider);
      const _0x305ed2 = Date.now();
      try {
        window.showToast?.(imageExpandText("toasts.generating"), "loading");
        const stateRaw = AppStoreDefault.getStateRaw();
        const _0x3a0ddb = stateRaw.nodes?.[this.nodeId];
        if (!_0x3a0ddb) {
          return;
        }
        const _0x1ec1b7 = {
          ...this.frameRect
        };
        const _0x228201 = {
          ..._0x3a0ddb
        };
        inputRatioBasis = resolveInputRatioBasis({
          width: _0x1ec1b7?.w,
          height: _0x1ec1b7?.h
        }, {
          width: _0x3a0ddb.width,
          height: _0x3a0ddb.height
        });
        const {
          width: width,
          height: height
        } = calcDisplaySizeByMedia(inputRatioBasis.width, inputRatioBasis.height);
        const {
          x: x,
          y: y
        } = calcSafeSpawnPosNearNode(stateRaw.nodes, _0x3a0ddb, width, height);
        _0x3ea60c = generateId("source-image-expand");
        const _0x4c543c = () => {
          return isTaskCancelled(AppStoreDefault.getState().nodes?.[_0x3ea60c]);
        };
        AppStoreDefault.addNode(buildSourceMediaNodePayload({
          id: _0x3ea60c,
          type: "source-image",
          x: x,
          y: y,
          width: width,
          height: height,
          needsAutoResize: false,
          name: imageExpandText("output.generatingName"),
          src: "",
          ...buildGenerationStartPatch({
            startedAt: _0x305ed2
          }),
          ...(isRunningHubTaskModel2 || isDreaminaTaskModel2 || _0x8ba173 ? {
            provider: imageTaskProvider,
            model: _0x1724c6
          } : {}),
          ...(isRunningHubTaskModel2 ? {
            rhSourceNodeId: _0x3a0ddb.id,
            rhToolbarTaskType: "image-expand"
          } : {}),
          ...(isRunningHubTaskModel2 ? buildRunningHubTaskPatch({
            taskId: "",
            status: "pending",
            startedAt: _0x305ed2,
            recovering: false,
            useOpenapiQuery: shouldUseRunningHubOpenapiQuery2
          }) : {}),
          ...(isDreaminaTaskModel2 ? buildDreaminaTaskPatch({
            submitId: "",
            status: "pending",
            phase: "generating",
            label: imageExpandText("task.submitting"),
            startedAt: _0x305ed2,
            recovering: false
          }) : {}),
          ...(_0x8ba173 ? buildAsyncTaskPatch({
            provider: _0x819f9b,
            kind: "image",
            taskId: "",
            status: "pending",
            startedAt: _0x305ed2,
            recovering: false
          }) : {}),
          outputText: buildImageExpandOutputText(getDisplayModelName(this.model))
        }));
        if (isRunningHubTaskModel2 || isDreaminaTaskModel2 || _0x8ba173) {
          persistRunningHubResumeCache();
        }
        AppStoreDefault.setSelectedNodes([_0x3ea60c]);
        this.exit();
        _0x430342 = await this._createExpandedImage(_0x1ec1b7, _0x228201);
        inputRatioBasis = resolveInputRatioBasis({
          width: _0x430342?.width,
          height: _0x430342?.height
        }, inputRatioBasis);
        const _0x416e0e = this._buildGenerationPayload(_0x1724c6, imageTaskProvider, _0x430342.url, imageFunctionRequestSettings, ratioStr);
        const image = await generateImage(_0x416e0e, {
          onTaskMeta: ({
            taskId: _0x299e27,
            useOpenapiQuery: _0xb9b3be,
            provider: _0x247058,
            providerProfileId: _0x49760d,
            rhProviderProfileId: _0x1cc315
          }) => {
            const _0x428d2d = String(_0x299e27 || "").trim();
            if (!_0x428d2d) {
              return;
            }
            const _0x11c05a = AppStoreDefault.getState().nodes?.[_0x3ea60c];
            if (!_0x11c05a) {
              return;
            }
            if (_0x4c543c()) {
              return;
            }
            if (isRunningHubTaskModel2) {
              const _0x3aa231 = String(_0x49760d || _0x1cc315 || "").trim();
              AppStoreDefault.updateNodeData(_0x3ea60c, {
                ...(_0x3aa231 ? {
                  taskProviderProfileId: _0x3aa231,
                  providerProfileId: _0x3aa231,
                  rhProviderProfileId: _0x3aa231
                } : {}),
                ...buildRunningHubTaskPatch({
                  taskId: _0x428d2d,
                  status: "running",
                  startedAt: _0x305ed2,
                  recovering: false,
                  useOpenapiQuery: _0xb9b3be === true
                })
              });
              persistRunningHubResumeCache();
              return;
            }
            if (isDreaminaTaskModel2) {
              AppStoreDefault.updateNodeData(_0x3ea60c, {
                ...buildDreaminaTaskPatch({
                  submitId: _0x428d2d,
                  status: "pending",
                  phase: "generating",
                  label: imageExpandText("task.generating"),
                  startedAt: _0x305ed2,
                  recovering: false
                })
              });
              persistRunningHubResumeCache();
              return;
            }
            if (_0x8ba173) {
              AppStoreDefault.updateNodeData(_0x3ea60c, {
                ...buildAsyncTaskPatch({
                  provider: String(_0x247058 || _0x11c05a?.asyncTaskProvider || _0x819f9b).trim(),
                  kind: "image",
                  taskId: _0x428d2d,
                  status: "running",
                  startedAt: _0x305ed2,
                  recovering: false
                })
              });
              persistRunningHubResumeCache();
            }
          },
          onTaskId: _0xebccd3 => {
            const _0x490cc3 = String(_0xebccd3 || "").trim();
            if (!_0x490cc3) {
              return;
            }
            const _0x4b4b9f = AppStoreDefault.getState().nodes?.[_0x3ea60c];
            if (!_0x4b4b9f) {
              return;
            }
            if (_0x4c543c()) {
              return;
            }
            if (isRunningHubTaskModel2) {
              AppStoreDefault.updateNodeData(_0x3ea60c, {
                ...buildRunningHubTaskPatch({
                  taskId: _0x490cc3,
                  status: "running",
                  startedAt: _0x305ed2,
                  recovering: false,
                  useOpenapiQuery: _0x4b4b9f?.rhTaskUseOpenapiQuery === true || shouldUseRunningHubOpenapiQuery2
                })
              });
              persistRunningHubResumeCache();
              return;
            }
            if (isDreaminaTaskModel2) {
              AppStoreDefault.updateNodeData(_0x3ea60c, {
                ...buildDreaminaTaskPatch({
                  submitId: _0x490cc3,
                  status: "pending",
                  phase: "generating",
                  label: imageExpandText("task.generating"),
                  startedAt: _0x305ed2,
                  recovering: false
                })
              });
              persistRunningHubResumeCache();
              return;
            }
            if (_0x8ba173) {
              AppStoreDefault.updateNodeData(_0x3ea60c, {
                ...buildAsyncTaskPatch({
                  provider: String(_0x4b4b9f?.asyncTaskProvider || _0x819f9b).trim(),
                  kind: "image",
                  taskId: _0x490cc3,
                  status: "running",
                  startedAt: _0x305ed2,
                  recovering: false
                })
              });
              persistRunningHubResumeCache();
            }
          }
        });
        if (_0x4c543c()) {
          return;
        }
        if (image.error) {
          const _0x1e06c4 = AppStoreDefault.getState().nodes?.[_0x3ea60c];
          const _0x269d20 = _0x1e06c4?.generationStartTime ? Date.now() - _0x1e06c4.generationStartTime : 0;
          AppStoreDefault.updateNodeData(_0x3ea60c, {
            ...buildImageGenerationFailurePatch({
              error: image.error,
              startedAt: _0x305ed2,
              duration: _0x269d20
            }),
            name: imageExpandText("output.failedName"),
            ...(isRunningHubTaskModel2 ? buildRunningHubTaskPatch({
              taskId: _0x1e06c4?.rhTaskId || "",
              status: "failed",
              startedAt: _0x305ed2,
              recovering: false,
              useOpenapiQuery: _0x1e06c4?.rhTaskUseOpenapiQuery === true || shouldUseRunningHubOpenapiQuery2
            }) : {}),
            ...(isDreaminaTaskModel2 ? buildDreaminaTaskPatch({
              submitId: _0x1e06c4?.dreaminaSubmitId || "",
              status: "failed",
              phase: "failed",
              label: image.error || imageExpandText("task.failed"),
              startedAt: _0x305ed2,
              recovering: false
            }) : {}),
            ...(_0x8ba173 ? buildAsyncTaskPatch({
              provider: _0x1e06c4?.asyncTaskProvider || _0x819f9b,
              kind: "image",
              taskId: _0x1e06c4?.asyncTaskId || "",
              status: "failed",
              startedAt: _0x305ed2,
              recovering: false
            }) : {}),
            outputText: buildImageExpandOutputText(getDisplayModelName(this.model), {
              error: image.error
            })
          });
          if (isRunningHubTaskModel2 || isDreaminaTaskModel2 || _0x8ba173) {
            persistRunningHubResumeCache();
          }
          return;
        }
        const _0x50ff36 = AppStoreDefault.getState().nodes?.[_0x3ea60c];
        const _0x49abf7 = _0x50ff36?.generationStartTime ? Date.now() - _0x50ff36.generationStartTime : 0;
        const outputMediaSize = await resolveOutputMediaSize({
          localPath: image.localPath,
          imageUrl: image.imageUrl,
          sourceUrl: image.sourceUrl,
          thumbUrl: image.thumbUrl,
          src: image.imageUrl || image.sourceUrl || image.thumbUrl || ""
        });
        const _0x56d942 = outputMediaSize && shouldSwitchToOutputRatio(inputRatioBasis.width, inputRatioBasis.height, outputMediaSize.width, outputMediaSize.height, OUTPUT_RATIO_SWITCH_THRESHOLD) ? calcDisplaySizeByMedia(outputMediaSize.width, outputMediaSize.height) : calcDisplaySizeByMedia(inputRatioBasis.width, inputRatioBasis.height);
        AppStoreDefault.updateNodeData(_0x3ea60c, {
          ...buildImageGenerationResultPatch(image, {
            startedAt: _0x305ed2,
            duration: _0x49abf7
          }),
          name: imageExpandText("output.resultName"),
          width: _0x56d942.width,
          height: _0x56d942.height,
          ...(isRunningHubTaskModel2 ? buildRunningHubTaskPatch({
            taskId: _0x50ff36?.rhTaskId || "",
            status: "success",
            startedAt: _0x305ed2,
            recovering: false,
            useOpenapiQuery: _0x50ff36?.rhTaskUseOpenapiQuery === true || shouldUseRunningHubOpenapiQuery2
          }) : {}),
          ...(isDreaminaTaskModel2 ? buildDreaminaTaskPatch({
            submitId: _0x50ff36?.dreaminaSubmitId || "",
            status: "success",
            phase: "done",
            label: imageExpandText("task.completed"),
            startedAt: _0x305ed2,
            recovering: false
          }) : {}),
          ...(_0x8ba173 ? buildAsyncTaskPatch({
            provider: _0x50ff36?.asyncTaskProvider || _0x819f9b,
            kind: "image",
            taskId: _0x50ff36?.asyncTaskId || "",
            status: "success",
            startedAt: _0x305ed2,
            recovering: false
          }) : {}),
          outputText: buildImageExpandOutputText(getDisplayModelName(this.model))
        });
        if (isRunningHubTaskModel2 || isDreaminaTaskModel2 || _0x8ba173) {
          persistRunningHubResumeCache();
        }
        window.showToast?.(imageExpandText("toasts.success"), "success");
      } catch (error_d832f3) {
        console.error("扩图生成失败:", error_d832f3);
        if (_0x3ea60c) {
          const _0x4c12f6 = AppStoreDefault.getState().nodes?.[_0x3ea60c];
          if (isTaskCancelled(_0x4c12f6)) {
            return;
          }
          const _0xc9a54b = _0x4c12f6?.generationStartTime ? Date.now() - _0x4c12f6.generationStartTime : 0;
          const message = error_d832f3.message || imageExpandText("errors.unknown");
          AppStoreDefault.updateNodeData(_0x3ea60c, {
            ...buildImageGenerationFailurePatch({
              error: message,
              startedAt: _0x305ed2,
              duration: _0xc9a54b
            }),
            name: imageExpandText("output.failedName"),
            ...(isRunningHubTaskModel2 ? buildRunningHubTaskPatch({
              taskId: _0x4c12f6?.rhTaskId || "",
              status: "failed",
              startedAt: _0x305ed2,
              recovering: false,
              useOpenapiQuery: _0x4c12f6?.rhTaskUseOpenapiQuery === true || shouldUseRunningHubOpenapiQuery2
            }) : {}),
            ...(isDreaminaTaskModel2 ? buildDreaminaTaskPatch({
              submitId: _0x4c12f6?.dreaminaSubmitId || "",
              status: "failed",
              phase: "failed",
              label: message || imageExpandText("task.failed"),
              startedAt: _0x305ed2,
              recovering: false
            }) : {}),
            ...(_0x8ba173 ? buildAsyncTaskPatch({
              provider: _0x4c12f6?.asyncTaskProvider || _0x819f9b,
              kind: "image",
              taskId: _0x4c12f6?.asyncTaskId || "",
              status: "failed",
              startedAt: _0x305ed2,
              recovering: false
            }) : {}),
            outputText: buildImageExpandOutputText(getDisplayModelName(this.model), {
              error: message
            })
          });
          if (isRunningHubTaskModel2 || isDreaminaTaskModel2 || _0x8ba173) {
            persistRunningHubResumeCache();
          }
        } else {
          window.showToast?.(imageExpandText("toasts.failed", {
            error: error_d832f3.message || imageExpandText("errors.unknown")
          }), "error");
        }
      } finally {
        if (_0x430342?.url) {
          URL.revokeObjectURL(_0x430342.url);
        }
      }
    };
    const _0x55b007 = _0x37042a => {
      if (!this.toolbarEl.contains(_0x37042a.target) && !this._functionControls?.containsMenuTarget(_0x37042a.target)) {
        _0x2d575d();
      }
    };
    document.addEventListener("pointerdown", _0x55b007, true);
    const _0x35ff9d = () => {
      if (!this._pointerState) {
        return;
      }
      window.removeEventListener("pointermove", _0x2b17da, true);
      window.removeEventListener("pointerup", _0xe7eaac, true);
      window.removeEventListener("pointercancel", _0xe7eaac, true);
      this._pointerState = null;
    };
    const _0x54ef70 = () => this.ratioStr !== "original";
    const _0x2b17da = event => {
      const _pointerState = this._pointerState;
      if (!_pointerState || event.pointerId !== _pointerState.pointerId) {
        return;
      }
      event.preventDefault();
      const zoom = _pointerState.zoom || this._view?.viewport?.zoom || 1;
      const _0x5eaea6 = (event.clientX - _pointerState.startX) / zoom;
      const _0x395fe4 = (event.clientY - _pointerState.startY) / zoom;
      const _0x3020b3 = this._getNodeWorldRect();
      const _0x4f26ed = (_0x51e7bc, _0x5ef373, _0x5355c3) => Math.min(_0x5355c3, Math.max(_0x5ef373, _0x51e7bc));
      if (_pointerState.mode === "drag") {
        const w = _pointerState.startRect.w;
        const h = _pointerState.startRect.h;
        let _0x527159 = _pointerState.startRect.x + _0x5eaea6;
        let _0x55ac50 = _pointerState.startRect.y + _0x395fe4;
        _0x527159 = _0x4f26ed(_0x527159, _0x3020b3.x + _0x3020b3.w - w, _0x3020b3.x);
        _0x55ac50 = _0x4f26ed(_0x55ac50, _0x3020b3.y + _0x3020b3.h - h, _0x3020b3.y);
        this.frameRect = {
          x: _0x527159,
          y: _0x55ac50,
          w: w,
          h: h
        };
        this._updateView(this._view);
        return;
      }
      const handle = _pointerState.handle;
      const _0x345d70 = Math.max(_0x3020b3.w, 24);
      const _0x52e0d3 = Math.max(_0x3020b3.h, 24);
      const _0x4e820a = _0x525ff8 => {
        const _0xd1fbb1 = {
          ..._0x525ff8
        };
        const _0x3996b3 = _0x3020b3.x + _0x3020b3.w - _0xd1fbb1.w;
        const x = _0x3020b3.x;
        const _0x3ab8ad = _0x3020b3.y + _0x3020b3.h - _0xd1fbb1.h;
        const y = _0x3020b3.y;
        _0xd1fbb1.x = _0x4f26ed(_0xd1fbb1.x, _0x3996b3, x);
        _0xd1fbb1.y = _0x4f26ed(_0xd1fbb1.y, _0x3ab8ad, y);
        return _0xd1fbb1;
      };
      const _0x5475cd = (_0x19d5b7, _0x52fdb9) => {
        const _0x13be7b = {
          ..._0x19d5b7
        };
        if (_0x13be7b.w < _0x345d70) {
          _0x13be7b.w = _0x345d70;
        }
        if (_0x13be7b.h < _0x52e0d3) {
          _0x13be7b.h = _0x52e0d3;
        }
        if (_0x52fdb9 === "tl") {
          _0x13be7b.x = _pointerState.startRect.x + _pointerState.startRect.w - _0x13be7b.w;
          _0x13be7b.y = _pointerState.startRect.y + _pointerState.startRect.h - _0x13be7b.h;
        } else if (_0x52fdb9 === "tr") {
          _0x13be7b.x = _pointerState.startRect.x;
          _0x13be7b.y = _pointerState.startRect.y + _pointerState.startRect.h - _0x13be7b.h;
        } else if (_0x52fdb9 === "bl") {
          _0x13be7b.x = _pointerState.startRect.x + _pointerState.startRect.w - _0x13be7b.w;
          _0x13be7b.y = _pointerState.startRect.y;
        } else if (_0x52fdb9 === "br") {
          _0x13be7b.x = _pointerState.startRect.x;
          _0x13be7b.y = _pointerState.startRect.y;
        } else if (_0x52fdb9 === "lm") {
          _0x13be7b.x = _pointerState.startRect.x + _pointerState.startRect.w - _0x13be7b.w;
          _0x13be7b.y = _pointerState.startRect.y;
        } else if (_0x52fdb9 === "rm") {
          _0x13be7b.x = _pointerState.startRect.x;
          _0x13be7b.y = _pointerState.startRect.y;
        } else if (_0x52fdb9 === "tm") {
          _0x13be7b.x = _pointerState.startRect.x;
          _0x13be7b.y = _pointerState.startRect.y + _pointerState.startRect.h - _0x13be7b.h;
        } else if (_0x52fdb9 === "bm") {
          _0x13be7b.x = _pointerState.startRect.x;
          _0x13be7b.y = _pointerState.startRect.y;
        }
        return _0x13be7b;
      };
      if (!_0x54ef70()) {
        let _0x567567 = {
          ..._pointerState.startRect
        };
        if (handle === "tl") {
          _0x567567.x = _pointerState.startRect.x + _0x5eaea6;
          _0x567567.y = _pointerState.startRect.y + _0x395fe4;
          _0x567567.w = _pointerState.startRect.w - _0x5eaea6;
          _0x567567.h = _pointerState.startRect.h - _0x395fe4;
          _0x567567 = _0x5475cd(_0x567567, "tl");
        } else if (handle === "tr") {
          _0x567567.y = _pointerState.startRect.y + _0x395fe4;
          _0x567567.w = _pointerState.startRect.w + _0x5eaea6;
          _0x567567.h = _pointerState.startRect.h - _0x395fe4;
          _0x567567 = _0x5475cd(_0x567567, "tr");
        } else if (handle === "bl") {
          _0x567567.x = _pointerState.startRect.x + _0x5eaea6;
          _0x567567.w = _pointerState.startRect.w - _0x5eaea6;
          _0x567567.h = _pointerState.startRect.h + _0x395fe4;
          _0x567567 = _0x5475cd(_0x567567, "bl");
        } else if (handle === "br") {
          _0x567567.w = _pointerState.startRect.w + _0x5eaea6;
          _0x567567.h = _pointerState.startRect.h + _0x395fe4;
          _0x567567 = _0x5475cd(_0x567567, "br");
        } else if (handle === "tm") {
          _0x567567.y = _pointerState.startRect.y + _0x395fe4;
          _0x567567.h = _pointerState.startRect.h - _0x395fe4;
          _0x567567 = _0x5475cd(_0x567567, "tm");
        } else if (handle === "bm") {
          _0x567567.h = _pointerState.startRect.h + _0x395fe4;
          _0x567567 = _0x5475cd(_0x567567, "bm");
        } else if (handle === "lm") {
          _0x567567.x = _pointerState.startRect.x + _0x5eaea6;
          _0x567567.w = _pointerState.startRect.w - _0x5eaea6;
          _0x567567 = _0x5475cd(_0x567567, "lm");
        } else if (handle === "rm") {
          _0x567567.w = _pointerState.startRect.w + _0x5eaea6;
          _0x567567 = _0x5475cd(_0x567567, "rm");
        }
        this.frameRect = _0x4e820a(_0x567567);
        this._updateView(this._view);
        return;
      }
      const _0x2d5aa8 = this._parseRatio();
      const _0x5ced7d = _pointerState.startRect.x + _pointerState.startRect.w / 2;
      const _0x503997 = _pointerState.startRect.y + _pointerState.startRect.h / 2;
      let _0x490850 = {
        ..._pointerState.startRect
      };
      if (handle === "lm" || handle === "rm") {
        let _0x322dd7 = _pointerState.startRect.w + (handle === "rm" ? _0x5eaea6 : -_0x5eaea6);
        _0x322dd7 = Math.max(_0x322dd7, _0x345d70);
        let _0x2c72a9 = _0x322dd7 / _0x2d5aa8;
        if (_0x2c72a9 < _0x52e0d3) {
          _0x2c72a9 = _0x52e0d3;
          _0x322dd7 = _0x2c72a9 * _0x2d5aa8;
        }
        _0x490850.w = _0x322dd7;
        _0x490850.h = _0x2c72a9;
        _0x490850.x = handle === "rm" ? _pointerState.startRect.x : _pointerState.startRect.x + _pointerState.startRect.w - _0x490850.w;
        _0x490850.y = _0x503997 - _0x490850.h / 2;
      } else if (handle === "tm" || handle === "bm") {
        let _0x30a3ec = _pointerState.startRect.h + (handle === "bm" ? _0x395fe4 : -_0x395fe4);
        _0x30a3ec = Math.max(_0x30a3ec, _0x52e0d3);
        let _0x2bab5b = _0x30a3ec * _0x2d5aa8;
        if (_0x2bab5b < _0x345d70) {
          _0x2bab5b = _0x345d70;
          _0x30a3ec = _0x2bab5b / _0x2d5aa8;
        }
        _0x490850.w = _0x2bab5b;
        _0x490850.h = _0x30a3ec;
        _0x490850.y = handle === "bm" ? _pointerState.startRect.y : _pointerState.startRect.y + _pointerState.startRect.h - _0x490850.h;
        _0x490850.x = _0x5ced7d - _0x490850.w / 2;
      } else {
        const _0x5eb3eb = handle === "tr" || handle === "br" ? 1 : -1;
        const _0x919382 = handle === "bl" || handle === "br" ? 1 : -1;
        let _0x3131ab = _pointerState.startRect.w + _0x5eaea6 * _0x5eb3eb;
        let _0x57a9b8 = _pointerState.startRect.h + _0x395fe4 * _0x919382;
        _0x3131ab = Math.max(_0x3131ab, 1);
        _0x57a9b8 = Math.max(_0x57a9b8, 1);
        if (_0x3131ab / _0x57a9b8 > _0x2d5aa8) {
          _0x57a9b8 = _0x3131ab / _0x2d5aa8;
        } else {
          _0x3131ab = _0x57a9b8 * _0x2d5aa8;
        }
        if (_0x3131ab < _0x345d70) {
          _0x3131ab = _0x345d70;
          _0x57a9b8 = _0x3131ab / _0x2d5aa8;
        }
        if (_0x57a9b8 < _0x52e0d3) {
          _0x57a9b8 = _0x52e0d3;
          _0x3131ab = _0x57a9b8 * _0x2d5aa8;
        }
        _0x490850.w = _0x3131ab;
        _0x490850.h = _0x57a9b8;
        if (handle === "br") {
          _0x490850.x = _pointerState.startRect.x;
          _0x490850.y = _pointerState.startRect.y;
        } else if (handle === "bl") {
          _0x490850.x = _pointerState.startRect.x + _pointerState.startRect.w - _0x490850.w;
          _0x490850.y = _pointerState.startRect.y;
        } else if (handle === "tr") {
          _0x490850.x = _pointerState.startRect.x;
          _0x490850.y = _pointerState.startRect.y + _pointerState.startRect.h - _0x490850.h;
        } else {
          _0x490850.x = _pointerState.startRect.x + _pointerState.startRect.w - _0x490850.w;
          _0x490850.y = _pointerState.startRect.y + _pointerState.startRect.h - _0x490850.h;
        }
      }
      this.frameRect = _0x4e820a(_0x490850);
      this._updateView(this._view);
    };
    const _0xe7eaac = event_1191bc => {
      const _pointerState = this._pointerState;
      if (!_pointerState || event_1191bc.pointerId !== _pointerState.pointerId) {
        return;
      }
      event_1191bc.preventDefault();
      _0x35ff9d();
    };
    const _0x300a51 = event => {
      if (event.button !== 0) {
        return;
      }
      event.stopPropagation();
      event.preventDefault();
      if (!this.frameRect) {
        this.frameRect = this._calcFrameWorldRect();
      }
      this.frameRect = this._clampFrameRect(this.frameRect);
      const _0x37eb59 = event.target.closest(".v2-expand-handle");
      const handle = _0x37eb59?.dataset?.handle || null;
      const _0x467321 = handle ? "resize" : "drag";
      this._pointerState = {
        pointerId: event.pointerId,
        mode: _0x467321,
        handle: handle,
        startX: event.clientX,
        startY: event.clientY,
        startRect: {
          ...this.frameRect
        },
        zoom: this._view?.viewport?.zoom || 1
      };
      this.frameEl.setPointerCapture?.(event.pointerId);
      window.addEventListener("pointermove", _0x2b17da, true);
      window.addEventListener("pointerup", _0xe7eaac, true);
      window.addEventListener("pointercancel", _0xe7eaac, true);
    };
    this.frameEl.addEventListener("pointerdown", _0x300a51);
    this.cleanup = () => {
      _0x35ff9d();
      window.removeEventListener("keydown", _0x182538);
      document.removeEventListener("pointerdown", _0x55b007, true);
      this.overlayEl?.removeEventListener("wheel", _0x57f1a2);
      this.frameEl?.removeEventListener("pointerdown", _0x300a51);
      this._unbindToolbarUpMenus?.();
      this._unbindToolbarUpMenus = null;
      this._unbindImageFunctionMenus?.();
      this._unbindImageFunctionMenus = null;
    };
  },
  exit() {
    if (!this.active) {
      return;
    }
    this._functionControls?.destroy();
    this._functionControls = null;
    this._cancelImageReadyWait?.();
    this._cancelImageReadyWait = null;
    this.active = false;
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
    this.cleanup?.();
    this.cleanup = null;
    const overlayEl = this.overlayEl;
    const toolbarEl = this.toolbarEl;
    overlayEl?.classList.remove("visible");
    this.overlayEl = null;
    this.toolbarEl = null;
    this.nodeId = null;
    this.nodeData = null;
    this.frameRect = null;
    this._view = null;
    this._expandModelCatalog = null;
    this.ratioMenuEl = null;
    this.sizeMenuEl = null;
    setTimeout(() => {
      overlayEl?.remove();
      toolbarEl?.remove();
    }, 200);
  }
};
export default ImageExpandController;
