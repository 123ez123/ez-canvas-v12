import { openDebugRequestWindow } from "./debugRequestWindow.js";
import { RUNNINGHUB_INSTANCE_OPTIONS } from "./runningHubInstanceTypes.js";
import AppStoreDefault from "../core/stores/appStore.js";
import { generateId } from "../core/math.js";
import { calcSafeSpawnPosNearNode } from "./nodeSpawn.js";
import { commit } from "./history.js";
import { showProviderApiKeyMissingToast } from "./providerApiKeyMissingToast.js";
import { buildGenerateVideoRequest } from "../../api/aiVideoApi.js";
import { getShortcuts, handleShortcutKeydown } from "./shortcuts.js";
import { compositeCheckerMask, createEraseCheckerboardPattern, drawEraseMaskCommand, getEraseCanvasPalette } from "./eraseBrushRenderer.js";
import { clampImageBrushSize, drawRoundBrushStroke, getBrushLineWidth, syncCircularBrushCursor } from "./imageEditorBrushStyle.js";
import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide, getNodeDefaultSize } from "../services/fileService.js";
import { releaseCanvasPanShortcut } from "../services/canvasPanShortcutState.js";
import { applyDebugWrenchIcon, buildFinalApiDebugPreview } from "../utils/debugRequestPreview.js";
import { localPathToUrl } from "../utils/localMediaPath.js";
import { attachVideoKeyingPlaybackSource, setVideoKeyingMediaKeepAlive } from "./videoKeyingMediaHelpers.js";
import { renderVideoTimelineThumbnails } from "./videoTimelineThumbnails.js";
import { resolveNodeVideoElement } from "./nodeVideoElement.js";
import { resolveCanvasVideoPosterUrl } from "../services/canvasMediaLocalService.js";
import { buildGenerationStartPatch } from "../core/generationTaskLifecycle.js";
import { getVideoKeyingModelId } from "./videoKeyingManifestResolver.js";
import { RH_DEFAULT_INSTANCE_TYPE, RH_DEFAULT_KEYING_FPS, RH_DEFAULT_KEYING_MASK_MODE, RH_DEFAULT_KEYING_RESOLUTION, getRhKeyingFpsOptions, getRunningHubWorkflowAccess, hasUsableKeyingSettingValue, normalizeRhInstanceType, normalizeRhKeyingFps, normalizeRhKeyingResolution, resolveSourceVideoKeyingSetting } from "./videoKeyingSettings.js";
import { onLocaleChange } from "../i18n/index.js";
import { buildVideoKeyingOutputText, videoKeyingText } from "./videoKeyingTextHelpers.js";
import { videoKeyingLifecycleMethods } from "./videoKeyingLifecycleMethods.js";
import { measureVideoKeyingProjection } from "./videoKeyingProjection.js";
import { getVideoKeyingMaxSourceVideoMB, isVideoKeyingSourceVideoTooLarge } from "./videoKeyingSourceVideoLimit.js";
import { cancelVideoKeyingTaskForNode, getRunningVideoKeyingTaskForNode, runVideoKeyingTask } from "./videoKeyingTaskRuntime.js";
const REMOVE_POS_POINT_LIMIT = 3000;
const REMOVE_MASK_MAX_SIDE = 512;
const VideoKeyingController = {
  active: false,
  nodeId: null,
  wrapperEl: null,
  barEl: null,
  trackEl: null,
  playheadEl: null,
  cancelBtnEl: null,
  confirmBtnEl: null,
  thumbEls: null,
  videoEl: null,
  durationSec: 0,
  _thumbToken: 0,
  _sourceToken: 0,
  _playheadRaf: 0,
  _retryRaf: 0,
  _retryCount: 0,
  _onLoadedMeta: null,
  _onDurationChange: null,
  _onPointerMove: null,
  _onPointerUp: null,
  _onPointerCancel: null,
  _onKeyDown: null,
  _onDocClick: null,
  _hiddenEls: null,
  markLayerEl: null,
  markCanvasEl: null,
  removeMaskCanvasEl: null,
  removeCursorEl: null,
  _marks: null,
  _marksRedo: null,
  _removeDraft: null,
  _removeDrawPointerId: null,
  _removeCursorHover: false,
  _removeCursorLast: {
    x: 0,
    y: 0
  },
  _removeCursorRaf: 0,
  _removeWheelCleanup: null,
  _onMarkPointerDown: null,
  _onMarkPointerMove: null,
  _onMarkPointerUp: null,
  _onMarkPointerCancel: null,
  _onMarkPointerEnter: null,
  _onMarkPointerLeave: null,
  _onMarkWheel: null,
  _onVideoPlay: null,
  _renderMarksFn: null,
  _onResize: null,
  _onShortcutsUpdated: null,
  _onKeyingSettingsDocDown: null,
  _lastFrameIndex: null,
  _lastFrameIndexFps: null,
  helperRightEl: null,
  hintEl: null,
  removeToolbarEl: null,
  removeSizeValueEl: null,
  removeSizeRangeEl: null,
  uiMode: "keying",
  _removePointTool: "foreground",
  _removeBrushSizePx: 40,
  _lastHelperRightText: null,
  _lastConfirmEnabled: null,
  _unsubscribeLocale: null,
  isActiveFor(_0x5f15ee) {
    return !!_0x5f15ee && this.active === true && this.nodeId === _0x5f15ee;
  },
  _isRemoveUiMode() {
    return this.uiMode === "remove";
  },
  _setRemovePointTool(_0x700a54) {
    const _0x1eeae0 = _0x700a54 === "background" ? "background" : "foreground";
    this._removePointTool = _0x1eeae0;
    if (this.removeToolbarEl) {
      const _0x14d352 = _0x1eeae0 === "background" ? "eraser" : "brush";
      this.removeToolbarEl.querySelectorAll(".tool-btn").forEach(element_a20b51 => {
        element_a20b51.classList.toggle("active", element_a20b51.dataset.tool === _0x14d352);
      });
    }
    this._syncRemoveCursor();
  },
  _clampRemoveBrushSize(_0x1bb0bf) {
    return clampImageBrushSize(_0x1bb0bf, 40);
  },
  _getRemoveToolType() {
    if (this._removePointTool === "background") {
      return "eraser";
    } else {
      return "brush";
    }
  },
  _getShortcutText(_0x50bfb0, _0x480171 = "") {
    const _0x570103 = getShortcuts?.();
    const _0x1fc34e = _0x570103?.[_0x50bfb0]?.keys;
    if (!Array.isArray(_0x1fc34e) || _0x1fc34e.length === 0) {
      return _0x480171;
    }
    return _0x1fc34e.join("+");
  },
  _buildShortcutTooltip(_0x557222, _0x1abb32, _0x251d03 = "") {
    const _0x238908 = this._getShortcutText(_0x1abb32, _0x251d03);
    if (_0x238908) {
      return _0x557222 + " " + _0x238908;
    } else {
      return _0x557222;
    }
  },
  _syncRemoveBrushControls() {
    const _0x353a42 = this._clampRemoveBrushSize(this._removeBrushSizePx);
    if (this.removeSizeRangeEl && Number(this.removeSizeRangeEl.value) !== _0x353a42) {
      this.removeSizeRangeEl.value = String(_0x353a42);
    }
    if (this.removeSizeValueEl) {
      this.removeSizeValueEl.textContent = String(_0x353a42);
    }
  },
  _refreshRemoveShortcutUi() {
    if (!this._isRemoveUiMode()) {
      return;
    }
    if (this.removeToolbarEl) {
      const _0x58b610 = [[".act-cancel", videoKeyingText("tools.cancel")], ["[data-tool=\"brush\"]", this._buildShortcutTooltip(videoKeyingText("tools.brush"), "editor-tool-brush", "B")], ["[data-tool=\"eraser\"]", this._buildShortcutTooltip(videoKeyingText("tools.eraser"), "editor-tool-eraser", "E")], [".act-undo", this._buildShortcutTooltip(videoKeyingText("tools.undo"), "undo", "Ctrl+Z")], [".act-redo", this._buildShortcutTooltip(videoKeyingText("tools.redo"), "redo", "Ctrl+Shift+Z")], [".act-clear", this._buildShortcutTooltip(videoKeyingText("tools.clear"), "editor-clear", "R")]];
      _0x58b610.forEach(([_0x388b8b, _0x32b092]) => {
        const element_505a29 = this.removeToolbarEl?.querySelector(_0x388b8b);
        if (!element_505a29) {
          return;
        }
        element_505a29.setAttribute("data-tooltip", _0x32b092);
        element_505a29.title = _0x32b092;
      });
    }
    if (this.hintEl) {
      const _0x302d37 = [videoKeyingText("hint.removeTitle"), videoKeyingText("hint.shortcutPrefix"), this._getShortcutText("editor-tool-brush", "B"), videoKeyingText("tools.brush"), "  ", this._getShortcutText("editor-tool-eraser", "E"), videoKeyingText("tools.eraser"), "  ", this._getShortcutText("editor-clear", "R"), videoKeyingText("tools.clear"), "  ", this._getShortcutText("undo", "Ctrl+Z"), videoKeyingText("tools.undo"), "  ", this._getShortcutText("redo", "Ctrl+Shift+Z"), videoKeyingText("tools.redo"), videoKeyingText("hint.wheelBrushSize")];
      const _0x3772ba = Array.from(this.hintEl.children);
      _0x302d37.forEach((_0x2001d6, _0x4a72e9) => {
        if (_0x3772ba[_0x4a72e9]) {
          _0x3772ba[_0x4a72e9].textContent = _0x2001d6;
        }
      });
    }
  },
  _refreshKeyingHintUi() {
    if (!this.hintEl || this._isRemoveUiMode()) {
      return;
    }
    const _0x521e42 = [videoKeyingText("hint.leftClick"), videoKeyingText("hint.selectTarget"), "  ", videoKeyingText("hint.rightClick"), videoKeyingText("hint.excludeTarget"), videoKeyingText("hint.shortcutPrefix"), this._getShortcutText("editor-clear", "R"), videoKeyingText("hint.clearAllPoints"), "  ", this._getShortcutText("undo", "Ctrl+Z"), videoKeyingText("tools.undo"), "  ", this._getShortcutText("redo", "Ctrl+Shift+Z"), videoKeyingText("tools.redo")];
    const _0x2986c9 = Array.from(this.hintEl.children);
    _0x521e42.forEach((_0x385563, _0x5dd3aa) => {
      if (_0x2986c9[_0x5dd3aa]) {
        _0x2986c9[_0x5dd3aa].textContent = _0x385563;
      }
    });
  },
  _onRemoveCanvasWheel(event_3635ef) {
    event_3635ef.preventDefault();
    event_3635ef.stopPropagation();
    if (!this.active || !this._isRemoveUiMode() || !this._removeCursorHover) {
      return;
    }
    const deltaY = event_3635ef.deltaY || 0;
    const _0x4cbdfc = deltaY < 0 ? 1 : -1;
    const _0x248649 = this._clampRemoveBrushSize(this._removeBrushSizePx);
    const _0x49dcc4 = this._clampRemoveBrushSize(_0x248649 + _0x4cbdfc * 2);
    if (_0x49dcc4 === _0x248649) {
      return;
    }
    this._removeBrushSizePx = _0x49dcc4;
    this._syncRemoveBrushControls();
    this._syncRemoveCursor();
  },
  _measureProjection({
    videoEl = this.videoEl || this._getVideoEl(),
    layerEl = null
  } = {}) {
    return measureVideoKeyingProjection({
      videoElement: videoEl,
      layerElement: layerEl
    });
  },
  _scheduleRemoveCursor(_0x1661d3, _0x375af8) {
    this._removeCursorLast = {
      x: Number(_0x1661d3) || 0,
      y: Number(_0x375af8) || 0
    };
    if (this._removeCursorRaf) {
      return;
    }
    this._removeCursorRaf = requestAnimationFrame(() => {
      this._removeCursorRaf = 0;
      this._syncRemoveCursor();
    });
  },
  _syncRemoveCursor() {
    const markLayerEl = this.markLayerEl;
    const removeCursorEl = this.removeCursorEl;
    if (!this._isRemoveUiMode() || !markLayerEl || !removeCursorEl) {
      return;
    }
    const _0xfb1b2f = () => syncCircularBrushCursor({
      cursorEl: removeCursorEl,
      canvasEl: markLayerEl,
      visible: false
    });
    if (!this._removeCursorHover) {
      _0xfb1b2f();
      return;
    }
    const _0x30b706 = this._measureProjection({
      layerEl: markLayerEl
    });
    const video = _0x30b706?.video;
    const layer = _0x30b706?.layer;
    const _0x119c41 = _0x30b706?.pickClientPoint(this._removeCursorLast.x, this._removeCursorLast.y);
    const _0x249044 = _0x119c41 ? _0x30b706.normalizedToLayerPoint(_0x119c41.nx, _0x119c41.ny) : null;
    if (!video || !layer || !_0x119c41 || !_0x249044) {
      _0xfb1b2f();
      return;
    }
    const _0x1601e2 = Number(_0x249044?.x);
    const _0x836e4f = Number(_0x249044?.y);
    if (!Number.isFinite(_0x1601e2) || !Number.isFinite(_0x836e4f) || _0x1601e2 < 0 || _0x836e4f < 0 || _0x1601e2 > layer.lw || _0x836e4f > layer.lh) {
      _0xfb1b2f();
      return;
    }
    const _0x58a28f = this._clampRemoveBrushSize(this._removeBrushSizePx);
    syncCircularBrushCursor({
      cursorEl: removeCursorEl,
      canvasEl: markLayerEl,
      visible: true,
      tool: this._getRemoveToolType(),
      allowedTools: ["brush", "eraser"],
      sizePx: _0x58a28f,
      cursorLast: {
        x: _0x1601e2,
        y: _0x836e4f
      },
      isEraseBrush: true
    });
  },
  _attachMarkLayerListeners() {
    const markLayerEl = this.markLayerEl;
    if (!markLayerEl) {
      return;
    }
    if (this._onMarkPointerDown) {
      markLayerEl.addEventListener("pointerdown", this._onMarkPointerDown);
    }
    if (this._onMarkPointerMove) {
      markLayerEl.addEventListener("pointermove", this._onMarkPointerMove);
    }
    if (this._onMarkPointerUp) {
      markLayerEl.addEventListener("pointerup", this._onMarkPointerUp);
    }
    if (this._onMarkPointerCancel) {
      markLayerEl.addEventListener("pointercancel", this._onMarkPointerCancel);
    }
    if (this._onMarkPointerCancel) {
      markLayerEl.addEventListener("lostpointercapture", this._onMarkPointerCancel);
    }
    if (this._onMarkPointerEnter) {
      markLayerEl.addEventListener("pointerenter", this._onMarkPointerEnter);
    }
    if (this._onMarkPointerLeave) {
      markLayerEl.addEventListener("pointerleave", this._onMarkPointerLeave);
    }
  },
  _detachMarkLayerListeners(element_1d0115 = this.markLayerEl) {
    if (!element_1d0115) {
      return;
    }
    if (this._onMarkPointerDown) {
      element_1d0115.removeEventListener("pointerdown", this._onMarkPointerDown);
    }
    if (this._onMarkPointerMove) {
      element_1d0115.removeEventListener("pointermove", this._onMarkPointerMove);
    }
    if (this._onMarkPointerUp) {
      element_1d0115.removeEventListener("pointerup", this._onMarkPointerUp);
    }
    if (this._onMarkPointerCancel) {
      element_1d0115.removeEventListener("pointercancel", this._onMarkPointerCancel);
    }
    if (this._onMarkPointerCancel) {
      element_1d0115.removeEventListener("lostpointercapture", this._onMarkPointerCancel);
    }
    if (this._onMarkPointerEnter) {
      element_1d0115.removeEventListener("pointerenter", this._onMarkPointerEnter);
    }
    if (this._onMarkPointerLeave) {
      element_1d0115.removeEventListener("pointerleave", this._onMarkPointerLeave);
    }
  },
  _collectRemovePosPoints(_0x53562e = REMOVE_POS_POINT_LIMIT) {
    const _0x3cc506 = Array.isArray(this._marks) ? this._marks : [];
    const _0x41a0cf = _0x3cc506.filter(_0x1a0368 => _0x1a0368 && (_0x1a0368.type === "brush" || _0x1a0368.type === "eraser"));
    const _0x3be81e = _0x41a0cf.some(_0x2df072 => _0x2df072.type === "brush");
    if (!_0x3be81e) {
      return [];
    }
    const _0x38c6cf = Math.max(1, Math.trunc(Number(_0x53562e) || REMOVE_POS_POINT_LIMIT));
    const videoEl = this.videoEl || this._getVideoEl();
    const _0xc49774 = Math.max(1, Number(videoEl?.videoWidth) || Number(videoEl?.offsetWidth) || REMOVE_MASK_MAX_SIDE);
    const _0x2ee8b4 = Math.max(1, Number(videoEl?.videoHeight) || Number(videoEl?.offsetHeight) || REMOVE_MASK_MAX_SIDE);
    const _0x2fac6e = Math.min(1, REMOVE_MASK_MAX_SIDE / Math.max(_0xc49774, _0x2ee8b4));
    const _0x249459 = Math.max(1, Math.round(_0xc49774 * _0x2fac6e));
    const _0x45bbf6 = Math.max(1, Math.round(_0x2ee8b4 * _0x2fac6e));
    const element = document.createElement("canvas");
    element.width = _0x249459;
    element.height = _0x45bbf6;
    const context = element.getContext("2d", {
      willReadFrequently: true
    });
    if (!context) {
      return [];
    }
    const eraseCanvasPalette = getEraseCanvasPalette();
    const _0x533e94 = _0x249459 / Math.max(1, Number(videoEl?.offsetWidth) || _0x249459);
    _0x41a0cf.forEach(_0x345c2a => {
      const _0x31b786 = Array.isArray(_0x345c2a.points) ? _0x345c2a.points : [];
      if (!_0x31b786.length) {
        return;
      }
      const _0xea4ad8 = _0x345c2a.type === "eraser" ? "eraser" : "brush";
      const brushLineWidth = getBrushLineWidth(this._clampRemoveBrushSize(_0x345c2a.brushSizePx), _0x533e94, _0xea4ad8);
      const _0x2ff328 = _0x31b786.map(_0x3ca0de => ({
        x: Math.max(0, Math.min(1, Number(_0x3ca0de?.nx) || 0)) * (_0x249459 - 1),
        y: Math.max(0, Math.min(1, Number(_0x3ca0de?.ny) || 0)) * (_0x45bbf6 - 1)
      }));
      context.save();
      const _0x38b36a = _0xea4ad8 === "eraser" ? eraseCanvasPalette.eraseDark : eraseCanvasPalette.brushLight;
      drawRoundBrushStroke(context, {
        points: _0x2ff328,
        lineWidth: brushLineWidth,
        strokeStyle: _0x38b36a,
        fillStyle: _0x38b36a,
        globalCompositeOperation: _0xea4ad8 === "eraser" ? "destination-out" : "source-over"
      });
      context.restore();
    });
    const data = context.getImageData(0, 0, _0x249459, _0x45bbf6).data;
    const _0x177944 = [];
    const set = new Set();
    const _0x4c0c61 = (_0x134f3f, _0x584ca8) => {
      const _0x4a6500 = _0x249459 > 1 ? _0x134f3f / (_0x249459 - 1) : 0;
      const _0x5a818a = _0x45bbf6 > 1 ? _0x584ca8 / (_0x45bbf6 - 1) : 0;
      const _0x32e201 = Math.round(_0x4a6500 * 4000) + ":" + Math.round(_0x5a818a * 4000);
      if (set.has(_0x32e201)) {
        return;
      }
      set.add(_0x32e201);
      _0x177944.push({
        x: _0x4a6500,
        y: _0x5a818a
      });
    };
    const _0x3870a6 = _0xa0b1a5 => {
      for (let _0x3c5b64 = 0; _0x3c5b64 < _0x45bbf6; _0x3c5b64 += _0xa0b1a5) {
        for (let _0x324021 = 0; _0x324021 < _0x249459; _0x324021 += _0xa0b1a5) {
          const _0x1fab43 = (_0x3c5b64 * _0x249459 + _0x324021) * 4;
          if (data[_0x1fab43 + 3] < 8) {
            continue;
          }
          _0x4c0c61(_0x324021, _0x3c5b64);
          if (_0x177944.length >= _0x38c6cf) {
            return true;
          }
        }
      }
      return false;
    };
    const _0x4881ac = Math.max(1, Math.floor(Math.max(_0x249459, _0x45bbf6) / 220));
    const _0x13ab46 = _0x3870a6(_0x4881ac);
    if (!_0x13ab46 && _0x177944.length < Math.min(_0x38c6cf, 80) && _0x4881ac > 1) {
      _0x3870a6(1);
    }
    if (_0x177944.length > _0x38c6cf) {
      _0x177944.length = _0x38c6cf;
    }
    return _0x177944;
  },
  _getKeyingMeta() {
    const _0x446c5a = AppStoreDefault.getState().nodes?.[this.nodeId] || {};
    const {
      fps: fps,
      resolution: resolution
    } = this._getRhVideoSettings(_0x446c5a);
    const _0x55b10c = Math.max(1, Math.round((Number(this.durationSec) || 0) * fps) || 1);
    const videoEl = this.videoEl || this._getVideoEl();
    const _0x140701 = Math.max(0, Math.min(Number(this.durationSec) || 0, Number(videoEl?.currentTime) || 0));
    const _0x2ba43c = Math.min(_0x55b10c, Math.max(0, Math.round(_0x140701 * fps)));
    return {
      fps: fps,
      res: resolution,
      totalFrames: _0x55b10c,
      frameIndex: _0x2ba43c
    };
  },
  _calcKeyingFrameSize(_0x20c1f2, _0x32bb1e, _0x29acbf) {
    const _0x4d3432 = Math.max(0, Math.trunc(Number(_0x20c1f2) || 0));
    const _0xd9e7c5 = Math.max(0, Math.trunc(Number(_0x32bb1e) || 0));
    const _0x150d92 = Math.max(0, Math.trunc(Number(_0x29acbf) || 0));
    if (!_0x4d3432 || !_0xd9e7c5 || !_0x150d92) {
      return {
        w: _0x4d3432,
        h: _0xd9e7c5
      };
    }
    const _0x40a0f2 = Math.max(_0x4d3432, _0xd9e7c5);
    const _0x537391 = _0x150d92 / _0x40a0f2;
    const _0x3802ce = Math.max(1, Math.round(_0x4d3432 * _0x537391));
    const _0x5937d2 = Math.max(1, Math.round(_0xd9e7c5 * _0x537391));
    return {
      w: _0x3802ce,
      h: _0x5937d2
    };
  },
  _updateHelperRight() {
    if (!this.helperRightEl || !this.active) {
      return;
    }
    const {
      fps: fps,
      res: res,
      frameIndex: frameIndex
    } = this._getKeyingMeta();
    const _0x9cd575 = videoKeyingText("helper.meta", {
      fps: fps,
      resolution: res,
      frameIndex: frameIndex
    });
    if (this._lastHelperRightText === _0x9cd575) {
      return;
    }
    this._lastHelperRightText = _0x9cd575;
    this.helperRightEl.textContent = _0x9cd575;
  },
  _resolveSourceVideoValue(_0xc1a46b = AppStoreDefault.getState().nodes?.[this.nodeId] || {}) {
    return _0xc1a46b.src || _0xc1a46b.videoUrl || _0xc1a46b.localPath || _0xc1a46b.resultLocalPath || "";
  },
  _normalizeRhMaskMode(_0x55e9b2) {
    const _0x150e5e = String(_0x55e9b2 || "").trim();
    if (!_0x150e5e || _0x150e5e === "0") {
      return "Sec";
    }
    if (_0x150e5e === "1") {
      return "Sam3";
    }
    if (_0x150e5e === "2") {
      return "MA2";
    }
    const _0x24255b = _0x150e5e.toLowerCase();
    if (_0x24255b === "sam3") {
      return "Sam3";
    }
    if (_0x24255b === "ma2" || _0x24255b === "matanyone2") {
      return "MA2";
    }
    return "Sec";
  },
  _getRhVideoSettings(_0x197438 = AppStoreDefault.getState().nodes?.[this.nodeId] || {}) {
    const rhKeyingFps = normalizeRhKeyingFps(resolveSourceVideoKeyingSetting(_0x197438, "rhVideoFps", RH_DEFAULT_KEYING_FPS));
    const rhKeyingResolution = normalizeRhKeyingResolution(resolveSourceVideoKeyingSetting(_0x197438, "rhVideoResolution", RH_DEFAULT_KEYING_RESOLUTION));
    const rhInstanceType = normalizeRhInstanceType(resolveSourceVideoKeyingSetting(_0x197438, "rhInstanceType", RH_DEFAULT_INSTANCE_TYPE));
    return {
      fps: rhKeyingFps,
      resolution: rhKeyingResolution,
      instanceType: rhInstanceType
    };
  },
  _getRhMaskMode(_0x7d87f7 = AppStoreDefault.getState().nodes?.[this.nodeId] || {}) {
    return this._normalizeRhMaskMode(resolveSourceVideoKeyingSetting(_0x7d87f7, "rhMaskMode", RH_DEFAULT_KEYING_MASK_MODE));
  },
  _getSourceFrameCount(_0x5a1c4a, _0x1c0cfe) {
    const _0x2af1bf = Number.isFinite(Number(_0x1c0cfe)) && Number(_0x1c0cfe) > 0 ? Number(_0x1c0cfe) : 24;
    const _0x259787 = Number(_0x5a1c4a?.videoFrameCount);
    const _0x38adf9 = Number(_0x5a1c4a?.videoFps);
    const _0x4cf9f5 = [Number(_0x5a1c4a?.videoDuration), Number(this.durationSec), Number(this.videoEl?.duration)];
    let _0x2fdbc9 = _0x4cf9f5.find(_0x279ccf => Number.isFinite(_0x279ccf) && _0x279ccf > 0);
    if (!Number.isFinite(_0x2fdbc9) && Number.isFinite(_0x259787) && _0x259787 > 0 && Number.isFinite(_0x38adf9) && _0x38adf9 > 0) {
      _0x2fdbc9 = _0x259787 / _0x38adf9;
    }
    if (Number.isFinite(_0x2fdbc9)) {
      return Math.max(1, Math.round(_0x2fdbc9 * _0x2af1bf));
    }
    if (Number.isFinite(_0x259787) && _0x259787 > 0) {
      return Math.max(1, Math.trunc(_0x259787));
    }
    return Math.max(1, Math.trunc(Number(_0x5a1c4a?.rhVideoFrames) || _0x2af1bf || 24));
  },
  _getRemoveMaskExportSize(_0x344800) {
    const videoEl = this.videoEl || this._getVideoEl();
    const _0x16c12f = Math.max(1, Number(videoEl?.videoWidth) || Number(videoEl?.offsetWidth) || Number(_0x344800) || 1024);
    const _0x52f604 = Math.max(1, Number(videoEl?.videoHeight) || Number(videoEl?.offsetHeight) || Number(_0x344800) || 1024);
    const {
      w: w,
      h: h
    } = this._calcKeyingFrameSize(_0x16c12f, _0x52f604, _0x344800);
    return {
      videoEl: videoEl,
      sourceW: _0x16c12f,
      sourceH: _0x52f604,
      width: Math.max(1, w || 1),
      height: Math.max(1, h || 1)
    };
  },
  _exportRemoveMaskDataUrl(_0x1705fd) {
    this._renderMarksFn?.();
    const {
      videoEl: videoEl,
      width: width,
      height: height
    } = this._getRemoveMaskExportSize(_0x1705fd);
    if (!width || !height) {
      throw new Error(videoKeyingText("errors.maskSizeInvalid"));
    }
    const _0x5d4e79 = (Array.isArray(this._marks) ? this._marks : []).filter(_0x14a5ad => _0x14a5ad && (_0x14a5ad.type === "brush" || _0x14a5ad.type === "eraser"));
    const _0x394f9c = _0x5d4e79.some(_0x5b06bd => _0x5b06bd.type === "brush");
    if (!_0x394f9c) {
      throw new Error(videoKeyingText("errors.noBrush"));
    }
    const element = document.createElement("canvas");
    element.width = width;
    element.height = height;
    const context = element.getContext("2d");
    if (!context) {
      throw new Error(videoKeyingText("errors.maskCanvasUnavailable"));
    }
    const eraseCanvasPalette = getEraseCanvasPalette();
    context.fillStyle = eraseCanvasPalette.eraseDark;
    context.fillRect(0, 0, width, height);
    const removeMaskCanvasEl = this.removeMaskCanvasEl;
    const _0x23036f = this._measureProjection({
      videoEl: videoEl,
      layerEl: this.markLayerEl
    });
    const _0x508dd1 = _0x23036f?.getVideoRectInLayer();
    if (removeMaskCanvasEl && _0x508dd1 && removeMaskCanvasEl.width > 0 && removeMaskCanvasEl.height > 0) {
      const _0x4fd591 = Math.max(0, Math.min(removeMaskCanvasEl.width - 1, _0x508dd1.x));
      const _0x55dbcc = Math.max(0, Math.min(removeMaskCanvasEl.height - 1, _0x508dd1.y));
      const _0x6c1ec4 = Math.max(1, Math.min(removeMaskCanvasEl.width - _0x4fd591, _0x508dd1.width));
      const _0x2a56ec = Math.max(1, Math.min(removeMaskCanvasEl.height - _0x55dbcc, _0x508dd1.height));
      context.drawImage(removeMaskCanvasEl, _0x4fd591, _0x55dbcc, _0x6c1ec4, _0x2a56ec, 0, 0, width, height);
      return element.toDataURL("image/png");
    }
    _0x5d4e79.forEach(_0x5c5955 => {
      const _0x5148ef = Array.isArray(_0x5c5955.points) ? _0x5c5955.points : [];
      if (!_0x5148ef.length) {
        return;
      }
      const _0x124cd6 = _0x5c5955.type === "eraser" ? "eraser" : "brush";
      const _0x12e79e = _0x124cd6 === "eraser" ? eraseCanvasPalette.eraseDark : eraseCanvasPalette.brushLight;
      const brushLineWidth = getBrushLineWidth(this._clampRemoveBrushSize(_0x5c5955.brushSizePx) * (width / Math.max(1, Number(videoEl?.offsetWidth) || width)), 1, _0x124cd6);
      const _0x407642 = _0x5148ef.map(_0x707902 => ({
        x: Math.max(0, Math.min(1, Number(_0x707902?.nx) || 0)) * (width - 1),
        y: Math.max(0, Math.min(1, Number(_0x707902?.ny) || 0)) * (height - 1)
      }));
      context.save();
      drawRoundBrushStroke(context, {
        points: _0x407642,
        lineWidth: brushLineWidth,
        strokeStyle: _0x12e79e,
        fillStyle: _0x12e79e
      });
      context.restore();
    });
    return element.toDataURL("image/png");
  },
  _updateConfirmEnabled() {
    if (!this.confirmBtnEl || !this.active) {
      return;
    }
    const nodeId = this.nodeId;
    const _0x59c9b3 = nodeId ? getRunningVideoKeyingTaskForNode(nodeId) : null;
    if (_0x59c9b3) {
      if (this.confirmBtnEl.disabled) {
        this.confirmBtnEl.disabled = false;
      }
      return;
    }
    const {
      pos_points: pos_points,
      neg_points: neg_points
    } = this.getPosNegPoints();
    const _0x47f9c0 = Array.isArray(pos_points) ? pos_points.length : 0;
    const _0x481c6e = Array.isArray(neg_points) ? neg_points.length : 0;
    const _0x164d0c = this._isRemoveUiMode() ? _0x47f9c0 > 0 : _0x47f9c0 > 0 && _0x481c6e < _0x47f9c0;
    if (this._lastConfirmEnabled === _0x164d0c) {
      return;
    }
    this._lastConfirmEnabled = _0x164d0c;
    this.confirmBtnEl.disabled = !_0x164d0c;
  },
  _cancelRhTaskForSourceNode(_0x6a9318, _0x2ec2ef = {}) {
    return cancelVideoKeyingTaskForNode(_0x6a9318, _0x2ec2ef);
  },
  getPosNegPoints() {
    if (this._isRemoveUiMode()) {
      const _0xd32840 = this._collectRemovePosPoints(REMOVE_POS_POINT_LIMIT);
      return {
        pos_points: _0xd32840,
        neg_points: []
      };
    }
    const _0x28f610 = Array.isArray(this._marks) ? this._marks : [];
    const _0x249114 = [];
    const _0x4674b2 = [];
    for (const _0x1a57df of _0x28f610) {
      if (!_0x1a57df) {
        continue;
      }
      const _0x15b549 = Number(_0x1a57df.nx);
      const _0x424fc7 = Number(_0x1a57df.ny);
      if (!Number.isFinite(_0x15b549) || !Number.isFinite(_0x424fc7)) {
        continue;
      }
      const _0x21290b = {
        x: _0x15b549,
        y: _0x424fc7
      };
      if (_0x1a57df.pointType === "background") {
        _0x4674b2.push(_0x21290b);
      } else {
        _0x249114.push(_0x21290b);
      }
    }
    return {
      pos_points: _0x249114,
      neg_points: _0x4674b2
    };
  },
  _syncPointsToStore() {
    const {
      pos_points: pos_points,
      neg_points: neg_points
    } = this.getPosNegPoints();
    AppStoreDefault.setVideoKeyingState({
      pos_points: pos_points,
      neg_points: neg_points
    });
    this._updateConfirmEnabled();
  },
  _undoMark() {
    const _0x5a0afd = Array.isArray(this._marks) ? this._marks : [];
    if (!_0x5a0afd.length) {
      return;
    }
    const _0x36a4ec = Array.isArray(this._marksRedo) ? this._marksRedo : [];
    const _0x35ea00 = _0x5a0afd.pop();
    _0x36a4ec.push(_0x35ea00);
    this._marks = _0x5a0afd;
    this._marksRedo = _0x36a4ec;
    this._renderMarksFn?.();
    this._syncPointsToStore();
  },
  _redoMark() {
    const _0x246435 = Array.isArray(this._marksRedo) ? this._marksRedo : [];
    if (!_0x246435.length) {
      return;
    }
    const _0xda5794 = Array.isArray(this._marks) ? this._marks : [];
    const _0x11c6be = _0x246435.pop();
    _0xda5794.push(_0x11c6be);
    this._marks = _0xda5794;
    this._marksRedo = _0x246435;
    this._renderMarksFn?.();
    this._syncPointsToStore();
  },
  _clearAllMarks() {
    this._marks = [];
    this._marksRedo = [];
    this._removeDraft = null;
    this._removeDrawPointerId = null;
    this._renderMarksFn?.();
    AppStoreDefault.setVideoKeyingState({
      pos_points: [],
      neg_points: []
    });
    this._updateConfirmEnabled();
  },
  init(_0x3b2f32, _0x8e71c0 = {}) {
    if (!_0x3b2f32) {
      return;
    }
    if (this.active) {
      this.exit({
        silent: true
      });
    }
    const _0x578c1b = AppStoreDefault.getState().nodes[_0x3b2f32];
    if (!_0x578c1b) {
      return;
    }
    this.uiMode = _0x8e71c0?.uiMode === "remove" ? "remove" : "keying";
    this._removePointTool = "foreground";
    this._removeBrushSizePx = 40;
    this._removeDraft = null;
    this._removeDrawPointerId = null;
    this._removeCursorHover = false;
    this._removeCursorLast = {
      x: 0,
      y: 0
    };
    if (this._removeCursorRaf) {
      cancelAnimationFrame(this._removeCursorRaf);
    }
    this._removeCursorRaf = 0;
    this.active = true;
    this.nodeId = _0x3b2f32;
    this._marks = [];
    this._marksRedo = [];
    AppStoreDefault.setVideoKeyingState({
      active: true,
      nodeId: _0x3b2f32,
      pos_points: [],
      neg_points: []
    });
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
    this._retryCount = 0;
    this._mountWhenReady();
  },
  _mountWhenReady() {
    const nodeId = this.nodeId;
    const _0x1ac722 = () => {
      if (!this.active || this.nodeId !== nodeId) {
        return;
      }
      const elementById = document.getElementById(nodeId);
      if (!elementById) {
        this._retryCount++;
        if (this._retryCount > 10) {
          this.exit({
            silent: true
          });
          return;
        }
        this._retryRaf = requestAnimationFrame(_0x1ac722);
        return;
      }
      this.wrapperEl = elementById;
      this._applyFrozenUI(true);
      this._applyDimMode(true);
      releaseCanvasPanShortcut();
      this._createUI();
      this._syncDurationAndDefaults();
      this._bindEvents();
      this._renderPlayhead();
    };
    this._retryRaf = requestAnimationFrame(_0x1ac722);
  },
  _applyDimMode(_0x407fe0) {
    const elementById = document.getElementById("v2-wrap");
    if (elementById) {
      if (_0x407fe0) {
        elementById.classList.add("is-video-keying-mode");
      } else {
        elementById.classList.remove("is-video-keying-mode");
      }
    }
    if (this.wrapperEl) {
      if (_0x407fe0) {
        this.wrapperEl.classList.add("is-video-keying-target");
      } else {
        this.wrapperEl.classList.remove("is-video-keying-target");
      }
    }
  },
  _applyFrozenUI(_0x44d6fe) {
    if (!this.wrapperEl) {
      return;
    }
    const _0x2a53e7 = "is-video-keying";
    if (_0x44d6fe) {
      this.wrapperEl.classList.add(_0x2a53e7);
    } else {
      this.wrapperEl.classList.remove(_0x2a53e7);
    }
    this._applyFrozenOverlaysHidden(_0x44d6fe);
  },
  _applyFrozenOverlaysHidden(_0x2f7b81) {
    if (!this.wrapperEl) {
      return;
    }
    if (_0x2f7b81) {
      if (Array.isArray(this._hiddenEls) && this._hiddenEls.length) {
        return;
      }
      const _0x28178d = [".video-controls", ".video-mute-btn", ".node-upload-hint", ".video-center-indicator", ".gen-video-center-indicator", ".multi-toggle-btn"];
      const _0x42ad73 = [];
      _0x28178d.forEach(_0x116a0f => {
        this.wrapperEl.querySelectorAll(_0x116a0f).forEach(_0x4811d0 => {
          _0x42ad73.push({
            el: _0x4811d0,
            prevDisplay: _0x4811d0.style.display
          });
          _0x4811d0.style.display = "none";
        });
      });
      this._hiddenEls = _0x42ad73;
      return;
    }
    const _0x33cfe3 = Array.isArray(this._hiddenEls) ? this._hiddenEls : [];
    this._hiddenEls = null;
    _0x33cfe3.forEach(({
      el: _0x20b541,
      prevDisplay: _0x5a9502
    }) => {
      if (!_0x20b541 || !_0x20b541.isConnected) {
        return;
      }
      _0x20b541.style.display = _0x5a9502 || "";
    });
  },
  _pauseAllWrapperVideos() {
    if (this.wrapperEl) {
      this.wrapperEl.querySelectorAll("video").forEach(_0x27176a => {
        try {
          if (!_0x27176a.paused) {
            _0x27176a.pause();
          }
        } catch {}
      });
    }
    if (this.videoEl) {
      try {
        if (!this.videoEl.paused) {
          this.videoEl.pause();
        }
      } catch {}
    }
  },
  _createRemoveToolbar() {
    const element = document.createElement("div");
    element.className = "v2-video-keying-erasebar v2-annotate-toolbar";
    const _0x17ad30 = this._buildShortcutTooltip(videoKeyingText("tools.brush"), "editor-tool-brush", "B");
    const _0x39a602 = this._buildShortcutTooltip(videoKeyingText("tools.eraser"), "editor-tool-eraser", "E");
    const _0x5daf9c = this._buildShortcutTooltip(videoKeyingText("tools.undo"), "undo", "Ctrl+Z");
    const _0x20935c = this._buildShortcutTooltip(videoKeyingText("tools.redo"), "redo", "Ctrl+Shift+Z");
    const _0x4c52c3 = this._buildShortcutTooltip(videoKeyingText("tools.clear"), "editor-clear", "R");
    element.innerHTML = "\n      <button class=\"v2-annotate-btn icon-only act-cancel\" data-tooltip=\"" + videoKeyingText("tools.cancel") + "\" type=\"button\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M18 6L6 18M6 6l12 12\"/></svg></button>\n      <div class=\"v2-annotate-divider\"></div>\n      <button class=\"v2-annotate-btn icon-only tool-btn active\" data-tool=\"brush\" data-tooltip=\"" + _0x17ad30 + "\" type=\"button\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M12 20h9\"/><path d=\"M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z\"/></svg></button>\n      <button class=\"v2-annotate-btn icon-only tool-btn\" data-tool=\"eraser\" data-tooltip=\"" + _0x39a602 + "\" type=\"button\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M20 20H7l-5-5a2 2 0 0 1 0-2.83l9.17-9.17a2 2 0 0 1 2.83 0L22 10a2 2 0 0 1 0 2.83L14.83 20\"/></svg></button>\n      <div class=\"v2-annotate-size\"><span class=\"v2-annotate-size-value\"></span><input class=\"v2-annotate-size-range\" type=\"range\" min=\"1\" max=\"120\" step=\"1\"></div>\n      <div class=\"v2-annotate-divider\"></div>\n      <button class=\"v2-annotate-btn icon-only act-undo\" data-tooltip=\"" + _0x5daf9c + "\" type=\"button\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M9 14l-4-4 4-4\"/><path d=\"M5 10h9a6 6 0 1 1 0 12h-3\"/></svg></button>\n      <button class=\"v2-annotate-btn icon-only act-redo\" data-tooltip=\"" + _0x20935c + "\" type=\"button\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M15 14l4-4-4-4\"/><path d=\"M19 10H10a6 6 0 1 0 0 12h3\"/></svg></button>\n      <button class=\"v2-annotate-btn icon-only act-clear\" data-tooltip=\"" + _0x4c52c3 + "\" type=\"button\"><svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M3 6h18\"/><path d=\"M8 6V4h8v2\"/><path d=\"M6 6l1 16h10l1-16\"/></svg></button>\n    ";
    this.removeSizeValueEl = element.querySelector(".v2-annotate-size-value");
    this.removeSizeRangeEl = element.querySelector(".v2-annotate-size-range");
    if (this.removeSizeRangeEl && this.removeSizeValueEl) {
      this._syncRemoveBrushControls();
      this.removeSizeRangeEl.addEventListener("input", _0x37cd0a => {
        const _0x2502c4 = this._clampRemoveBrushSize(_0x37cd0a.target.value);
        this._removeBrushSizePx = _0x2502c4;
        this._syncRemoveBrushControls();
        this._syncRemoveCursor();
      });
    }
    element.addEventListener("pointerdown", event_1d3b29 => event_1d3b29.stopPropagation());
    element.querySelector(".act-cancel")?.addEventListener("click", event_14577d => {
      event_14577d.stopPropagation();
      this.exit();
    });
    element.querySelector("[data-tool=\"brush\"]")?.addEventListener("click", event_30861d => {
      event_30861d.stopPropagation();
      this._setRemovePointTool("foreground");
    });
    element.querySelector("[data-tool=\"eraser\"]")?.addEventListener("click", event_2f0766 => {
      event_2f0766.stopPropagation();
      this._setRemovePointTool("background");
    });
    element.querySelector(".act-undo")?.addEventListener("click", event_14e36a => {
      event_14e36a.stopPropagation();
      this._undoMark();
    });
    element.querySelector(".act-redo")?.addEventListener("click", event_48156f => {
      event_48156f.stopPropagation();
      this._redoMark();
    });
    element.querySelector(".act-clear")?.addEventListener("click", event_268156 => {
      event_268156.stopPropagation();
      this._clearAllMarks();
      window.showToast?.(videoKeyingText("toasts.clearedPoints"), "info");
    });
    return element;
  },
  _createUI() {
    if (!this.wrapperEl) {
      return;
    }
    this.wrapperEl.querySelectorAll(".v2-video-keyingbar,.v2-video-keyinghint,.v2-video-keying-erasebar").forEach(_0x16eef6 => _0x16eef6.remove());
    const element = document.createElement("div");
    element.className = "v2-video-keyingbar";
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "v2-video-clipbtn cancel";
    element2.title = videoKeyingText("tools.cancel");
    {
      const _0x507472 = "http://www.w3.org/2000/svg";
      const elementNS = document.createElementNS(_0x507472, "svg");
      elementNS.setAttribute("width", "20");
      elementNS.setAttribute("height", "20");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "none");
      elementNS.setAttribute("stroke", "currentColor");
      elementNS.setAttribute("stroke-width", "2");
      const elementNS2 = document.createElementNS(_0x507472, "path");
      elementNS2.setAttribute("d", "M18 6L6 18");
      const elementNS3 = document.createElementNS(_0x507472, "path");
      elementNS3.setAttribute("d", "M6 6l12 12");
      elementNS.appendChild(elementNS2);
      elementNS.appendChild(elementNS3);
      element2.appendChild(elementNS);
    }
    const element3 = document.createElement("button");
    element3.type = "button";
    element3.className = "prompt-submit img-gen-btn";
    element3.title = this._isRemoveUiMode() ? videoKeyingText("tools.remove") : videoKeyingText("tools.keying");
    {
      const _0x47d01a = "http://www.w3.org/2000/svg";
      const elementNS = document.createElementNS(_0x47d01a, "svg");
      elementNS.setAttribute("width", "14");
      elementNS.setAttribute("height", "14");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "none");
      elementNS.setAttribute("stroke", "currentColor");
      elementNS.setAttribute("stroke-width", "2");
      const elementNS2 = document.createElementNS(_0x47d01a, "line");
      elementNS2.setAttribute("x1", "12");
      elementNS2.setAttribute("y1", "19");
      elementNS2.setAttribute("x2", "12");
      elementNS2.setAttribute("y2", "5");
      const elementNS3 = document.createElementNS(_0x47d01a, "polyline");
      elementNS3.setAttribute("points", "5 12 12 5 19 12");
      elementNS.appendChild(elementNS2);
      elementNS.appendChild(elementNS3);
      element3.appendChild(elementNS);
    }
    const _0x41673a = AppStoreDefault.getState().nodes?.[this.nodeId] || {};
    const {
      fps: fps,
      resolution: resolution,
      instanceType: instanceType
    } = this._getRhVideoSettings(_0x41673a);
    const _0x55c467 = this._getRhMaskMode(_0x41673a);
    const _0x9b4f82 = {};
    if (!hasUsableKeyingSettingValue(_0x41673a.rhVideoFps)) {
      _0x9b4f82.rhVideoFps = fps;
    }
    if (!hasUsableKeyingSettingValue(_0x41673a.rhVideoResolution)) {
      _0x9b4f82.rhVideoResolution = resolution;
    }
    if (!hasUsableKeyingSettingValue(_0x41673a.rhMaskMode)) {
      _0x9b4f82.rhMaskMode = _0x55c467;
    }
    if (!hasUsableKeyingSettingValue(_0x41673a.rhInstanceType)) {
      _0x9b4f82.rhInstanceType = instanceType;
    }
    if (Object.keys(_0x9b4f82).length) {
      try {
        AppStoreDefault.updateNodeData(this.nodeId, _0x9b4f82);
      } catch {}
    }
    let element4 = document.createElement("div");
    element4.className = "rh-keying-settings-wrap";
    const element5 = document.createElement("button");
    element5.type = "button";
    element5.className = "v2-video-clipbtn cancel rh-keying-settings-btn";
    element5.title = videoKeyingText("tools.settings");
    {
      const _0x1ae140 = "http://www.w3.org/2000/svg";
      const elementNS = document.createElementNS(_0x1ae140, "svg");
      elementNS.setAttribute("width", "20");
      elementNS.setAttribute("height", "20");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "none");
      elementNS.setAttribute("stroke", "currentColor");
      elementNS.setAttribute("stroke-width", "2");
      const elementNS2 = document.createElementNS(_0x1ae140, "path");
      elementNS2.setAttribute("d", "M12 15.5a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7z");
      const elementNS3 = document.createElementNS(_0x1ae140, "path");
      elementNS3.setAttribute("d", "M19.4 15a1.7 1.7 0 0 0 .33 1.87l.06.06a2 2 0 0 1-1.42 3.42h-.2a2 2 0 0 1-1.41-.59l-.06-.06a1.7 1.7 0 0 0-1.87-.33 1.7 1.7 0 0 0-1.03 1.54V21a2 2 0 0 1-4 0v-.09a1.7 1.7 0 0 0-1.03-1.54 1.7 1.7 0 0 0-1.87.33l-.06.06a2 2 0 0 1-1.41.59h-.2a2 2 0 0 1-1.42-3.42l.06-.06A1.7 1.7 0 0 0 4.6 15a1.7 1.7 0 0 0-1.54-1.03H3a2 2 0 0 1 0-4h.06A1.7 1.7 0 0 0 4.6 9a1.7 1.7 0 0 0-.33-1.87l-.06-.06A2 2 0 0 1 5.63 3.65h.2a2 2 0 0 1 1.41.59l.06.06A1.7 1.7 0 0 0 9.17 4.6a1.7 1.7 0 0 0 1.03-1.54V3a2 2 0 0 1 4 0v.06a1.7 1.7 0 0 0 1.03 1.54 1.7 1.7 0 0 0 1.87-.33l.06-.06a2 2 0 0 1 1.41-.59h.2A2 2 0 0 1 20.79 7.07l-.06.06A1.7 1.7 0 0 0 20.4 9c.32.55.86.92 1.54 1.03H22a2 2 0 0 1 0 4h-.06A1.7 1.7 0 0 0 19.4 15z");
      elementNS.appendChild(elementNS3);
      elementNS.appendChild(elementNS2);
      element5.appendChild(elementNS);
    }
    const element6 = document.createElement("div");
    element6.className = "rh-keying-settings-menu";
    element6.setAttribute("role", "menu");
    {
      const element7 = document.createElement("div");
      element7.className = "rh-keying-settings-head";
      const element8 = document.createElement("span");
      element8.className = "rh-keying-settings-title";
      element8.textContent = videoKeyingText("settings.title");
      element7.appendChild(element8);
      element6.appendChild(element7);
    }
    {
      const element7 = document.createElement("div");
      element7.className = "img-rp-quality-area";
      const element8 = document.createElement("div");
      element8.className = "img-rp-section-label";
      const element9 = document.createElement("span");
      element9.className = "rh-keying-label-resolution";
      element9.textContent = videoKeyingText("settings.resolution");
      const element10 = document.createElement("span");
      element10.className = "rh-tip rh-keying-tip-resolution";
      element10.setAttribute("data-tooltip", videoKeyingText("settings.resolutionTip"));
      element10.textContent = "!";
      element8.appendChild(element9);
      element8.appendChild(element10);
      const element11 = document.createElement("div");
      element11.className = "img-rp-quality-segmented";
      [832, 1024, 1280, 1440, 1600, 1760, 1920].forEach(_0x51ead5 => {
        const element12 = document.createElement("button");
        element12.type = "button";
        const _0x563e97 = Number(_0x51ead5) > 1440;
        element12.className = ("img-rp-quality-item " + (_0x563e97 ? "dev-mode-only" : "") + " rh-keying-res-btn " + (Number(resolution) === Number(_0x51ead5) ? "active" : "")).trim();
        element12.dataset.value = String(_0x51ead5);
        element12.textContent = String(_0x51ead5);
        element11.appendChild(element12);
      });
      element7.appendChild(element8);
      element7.appendChild(element11);
      element6.appendChild(element7);
    }
    {
      const element7 = document.createElement("div");
      element7.className = "rh-vram-adv-row";
      const element8 = document.createElement("div");
      element8.className = "rh-vram-adv-label";
      const element9 = document.createElement("span");
      element9.className = "rh-keying-label-fps";
      element9.textContent = videoKeyingText("settings.fps");
      const element10 = document.createElement("span");
      element10.className = "rh-tip rh-keying-tip-fps";
      element10.setAttribute("data-tooltip", videoKeyingText("settings.fpsTip"));
      element10.textContent = "!";
      element8.appendChild(element9);
      element8.appendChild(element10);
      const element11 = document.createElement("div");
      element11.className = "img-rp-quality-segmented rh-adv-seg rh-v5-fps-seg";
      getRhKeyingFpsOptions().forEach(_0x3d7f03 => {
        const element12 = document.createElement("button");
        element12.type = "button";
        element12.className = ("img-rp-quality-item rh-keying-fps-btn " + (Number(fps) === Number(_0x3d7f03) ? "active" : "")).trim();
        element12.dataset.value = String(_0x3d7f03);
        element12.textContent = videoKeyingText("settings.fpsValue", {
          fps: _0x3d7f03
        });
        element11.appendChild(element12);
      });
      element7.appendChild(element8);
      element7.appendChild(element11);
      element6.appendChild(element7);
    }
    if (!this._isRemoveUiMode()) {
      const element7 = document.createElement("div");
      element7.className = "rh-vram-adv-row";
      const element8 = document.createElement("div");
      element8.className = "rh-vram-adv-label";
      const element9 = document.createElement("span");
      element9.className = "rh-keying-label-mask-mode";
      element9.textContent = videoKeyingText("settings.maskMode");
      const element10 = document.createElement("span");
      element10.className = "rh-tip rh-keying-tip-mask-mode";
      element10.setAttribute("data-tooltip", videoKeyingText("settings.maskModeTip"));
      element10.textContent = "!";
      element8.appendChild(element9);
      element8.appendChild(element10);
      const element11 = document.createElement("div");
      element11.className = "img-rp-quality-segmented rh-adv-seg rh-keying-maskmode-seg";
      [["Sec", "Sec"], ["Sam3", "Sam3"], ["MA2", "MA2"]].forEach(([_0x558ed3, _0x374226]) => {
        const element12 = document.createElement("button");
        element12.type = "button";
        element12.className = ("img-rp-quality-item rh-keying-maskmode-btn " + (_0x55c467 === _0x558ed3 ? "active" : "")).trim();
        element12.dataset.value = _0x558ed3;
        element12.textContent = _0x374226;
        element11.appendChild(element12);
      });
      element7.appendChild(element8);
      element7.appendChild(element11);
      element6.appendChild(element7);
    }
    {
      const element7 = document.createElement("div");
      element7.className = "rh-vram-adv-row";
      const element8 = document.createElement("div");
      element8.className = "rh-vram-adv-label";
      const element9 = document.createElement("span");
      element9.className = "rh-keying-label-vram";
      element9.textContent = videoKeyingText("settings.vram");
      const element10 = document.createElement("span");
      element10.className = "rh-tip rh-keying-tip-vram";
      element10.setAttribute("data-tooltip", videoKeyingText("settings.vramTip"));
      element10.textContent = "!";
      element8.appendChild(element9);
      element8.appendChild(element10);
      const element11 = document.createElement("div");
      element11.className = "img-rp-quality-segmented rh-adv-seg rh-keying-vram-seg";
      RUNNINGHUB_INSTANCE_OPTIONS.forEach(({
        value: _0x3ad464,
        label: _0x378c0a
      }) => {
        const element12 = document.createElement("button");
        element12.type = "button";
        element12.className = ("img-rp-quality-item rh-keying-vram-btn " + (instanceType === _0x3ad464 ? "active" : "")).trim();
        element12.dataset.value = _0x3ad464;
        element12.textContent = _0x378c0a;
        element11.appendChild(element12);
      });
      element7.appendChild(element8);
      element7.appendChild(element11);
      element6.appendChild(element7);
    }
    element4.appendChild(element5);
    element4.appendChild(element6);
    const element7 = document.createElement("button");
    element7.type = "button";
    element7.className = "v2-video-clipbtn cancel debug-wrench-btn rh-keying-debug-btn";
    element7.title = videoKeyingText("settings.debugParams");
    applyDebugWrenchIcon(element7);
    const element8 = document.createElement("div");
    element8.className = "v2-video-keyingrow";
    const element9 = document.createElement("div");
    element9.className = "v2-video-keyingtrack";
    const element10 = document.createElement("div");
    element10.className = "v2-video-keyingticks";
    const element11 = document.createElement("div");
    element11.className = "v2-video-keyingthumbs";
    const _0x52d62d = [];
    for (let _0x8b0ee6 = 0; _0x8b0ee6 < 10; _0x8b0ee6++) {
      const element12 = document.createElement("div");
      element12.className = "v2-video-keyingthumb";
      element11.appendChild(element12);
      _0x52d62d.push(element12);
    }
    const element12 = document.createElement("div");
    element12.className = "v2-video-keyingplayhead";
    element9.appendChild(element11);
    element9.appendChild(element12);
    element9.appendChild(element10);
    const _0x261532 = this._isRemoveUiMode();
    element8.appendChild(element2);
    element8.appendChild(element9);
    if (element4) {
      element8.appendChild(element4);
    }
    if (element7) {
      element8.appendChild(element7);
    }
    element8.appendChild(element3);
    const element13 = document.createElement("div");
    element13.className = "v2-video-keyinghelper-row";
    const element14 = document.createElement("div");
    element14.className = "v2-video-keyinghelper-right";
    element13.appendChild(element14);
    let element_4ae5de = null;
    let _0x4c3ca4 = null;
    if (_0x261532) {
      _0x4c3ca4 = this._createRemoveToolbar();
    } else {
      element_4ae5de = document.createElement("div");
      element_4ae5de.className = "v2-video-keyinghint";
      const _0x2df68d = (_0x48f7aa, _0x5bd47f) => {
        const element15 = document.createElement("span");
        if (_0x5bd47f) {
          element15.className = _0x5bd47f;
        }
        element15.textContent = _0x48f7aa;
        return element15;
      };
      element_4ae5de.appendChild(_0x2df68d(videoKeyingText("hint.leftClick")));
      element_4ae5de.appendChild(_0x2df68d(videoKeyingText("hint.selectTarget"), "v2-video-keyinghint--pos"));
      element_4ae5de.appendChild(_0x2df68d("  "));
      element_4ae5de.appendChild(_0x2df68d(videoKeyingText("hint.rightClick")));
      element_4ae5de.appendChild(_0x2df68d(videoKeyingText("hint.excludeTarget"), "v2-video-keyinghint--neg"));
      element_4ae5de.appendChild(_0x2df68d(videoKeyingText("hint.shortcutPrefix")));
      element_4ae5de.appendChild(_0x2df68d(this._getShortcutText("editor-clear", "R"), "v2-video-keyinghint-kbd"));
      element_4ae5de.appendChild(_0x2df68d(videoKeyingText("hint.clearAllPoints")));
      element_4ae5de.appendChild(_0x2df68d("  "));
      element_4ae5de.appendChild(_0x2df68d(this._getShortcutText("undo", "Ctrl+Z"), "v2-video-keyinghint-kbd"));
      element_4ae5de.appendChild(_0x2df68d(videoKeyingText("tools.undo")));
      element_4ae5de.appendChild(_0x2df68d("  "));
      element_4ae5de.appendChild(_0x2df68d(this._getShortcutText("redo", "Ctrl+Shift+Z"), "v2-video-keyinghint-kbd"));
      element_4ae5de.appendChild(_0x2df68d(videoKeyingText("tools.redo")));
    }
    element.appendChild(element8);
    element.appendChild(element13);
    if (_0x4c3ca4) {
      this.wrapperEl.appendChild(_0x4c3ca4);
    }
    this.wrapperEl.appendChild(element);
    if (element_4ae5de) {
      this.wrapperEl.appendChild(element_4ae5de);
    }
    this.barEl = element;
    this.hintEl = element_4ae5de;
    this.removeToolbarEl = _0x4c3ca4;
    this._setRemovePointTool(this._removePointTool);
    this.cancelBtnEl = element2;
    this.confirmBtnEl = element3;
    this.trackEl = element9;
    this.playheadEl = element12;
    this.thumbEls = _0x52d62d;
    this.helperRightEl = element14;
    this._syncLocaleTexts();
    this._updateHelperRight();
    this._updateConfirmEnabled();
  },
  _syncLocaleTexts() {
    if (this.cancelBtnEl) {
      this.cancelBtnEl.title = videoKeyingText("tools.cancel");
    }
    if (this.confirmBtnEl) {
      this.confirmBtnEl.title = this._isRemoveUiMode() ? videoKeyingText("tools.remove") : videoKeyingText("tools.keying");
    }
    this.barEl?.querySelectorAll(".rh-keying-settings-btn").forEach(_0x1715a8 => {
      _0x1715a8.title = videoKeyingText("tools.settings");
    });
    this.barEl?.querySelectorAll(".rh-keying-debug-btn").forEach(_0x234397 => {
      _0x234397.title = videoKeyingText("settings.debugParams");
    });
    const _0x2f1c7e = (_0x267868, _0x4a2b31) => {
      this.barEl?.querySelectorAll(_0x267868).forEach(_0x4b1f16 => {
        _0x4b1f16.textContent = _0x4a2b31;
      });
    };
    const _0x46cec0 = (_0x3b3668, _0x49e7ab) => {
      this.barEl?.querySelectorAll(_0x3b3668).forEach(element_5d4f0b => {
        element_5d4f0b.setAttribute("data-tooltip", _0x49e7ab);
        element_5d4f0b.title = _0x49e7ab;
      });
    };
    _0x2f1c7e(".rh-keying-settings-title", videoKeyingText("settings.title"));
    _0x2f1c7e(".rh-keying-label-resolution", videoKeyingText("settings.resolution"));
    _0x46cec0(".rh-keying-tip-resolution", videoKeyingText("settings.resolutionTip"));
    _0x2f1c7e(".rh-keying-label-fps", videoKeyingText("settings.fps"));
    _0x46cec0(".rh-keying-tip-fps", videoKeyingText("settings.fpsTip"));
    _0x2f1c7e(".rh-keying-label-mask-mode", videoKeyingText("settings.maskMode"));
    _0x46cec0(".rh-keying-tip-mask-mode", videoKeyingText("settings.maskModeTip"));
    _0x2f1c7e(".rh-keying-label-vram", videoKeyingText("settings.vram"));
    _0x46cec0(".rh-keying-tip-vram", videoKeyingText("settings.vramTip"));
    this.barEl?.querySelectorAll(".rh-keying-fps-btn").forEach(_0x3cd142 => {
      _0x3cd142.textContent = videoKeyingText("settings.fpsValue", {
        fps: _0x3cd142.dataset.value
      });
    });
    this._refreshRemoveShortcutUi();
    this._refreshKeyingHintUi();
    this._lastHelperRightText = null;
    this._updateHelperRight();
  },
  _ensureMarkLayer() {
    if (!this.wrapperEl) {
      return;
    }
    const videoEl = this.videoEl || this._getVideoEl();
    if (!videoEl) {
      return;
    }
    const parentElement = videoEl.closest(".node-card") || videoEl.parentElement || null;
    if (!parentElement) {
      return;
    }
    this._detachMarkLayerListeners(this.markLayerEl);
    if (this.markLayerEl && this.markLayerEl.isConnected) {
      this.markLayerEl.remove();
    }
    this.wrapperEl.querySelectorAll(".v2-video-keying-marklayer").forEach(_0x1c1234 => _0x1c1234.remove());
    const element = document.createElement("div");
    element.className = "v2-video-keying-marklayer";
    if (this._isRemoveUiMode()) {
      element.classList.add("is-remove-mode");
    }
    element.addEventListener("pointerdown", event_2c8e9b => {
      event_2c8e9b.preventDefault();
      event_2c8e9b.stopPropagation();
    });
    element.addEventListener("click", event_1dfdda => {
      event_1dfdda.preventDefault();
      event_1dfdda.stopPropagation();
    });
    element.addEventListener("dblclick", event_4bd79f => {
      event_4bd79f.preventDefault();
      event_4bd79f.stopPropagation();
    });
    element.addEventListener("contextmenu", event_563d1b => {
      event_563d1b.preventDefault();
      event_563d1b.stopPropagation();
    });
    if (this._isRemoveUiMode()) {
      const element2 = document.createElement("canvas");
      element2.className = "v2-video-keying-paintcanvas";
      element.appendChild(element2);
      this.markCanvasEl = element2;
      this.removeMaskCanvasEl = document.createElement("canvas");
      const element3 = document.createElement("div");
      element3.className = "v2-annotate-cursor v2-video-keying-cursor";
      element3.style.display = "none";
      element.appendChild(element3);
      this.removeCursorEl = element3;
      this._removeCursorHover = false;
    } else {
      this.markCanvasEl = null;
      this.removeMaskCanvasEl = null;
      this.removeCursorEl = null;
      this._removeCursorHover = false;
    }
    parentElement.appendChild(element);
    this.markLayerEl = element;
    this._attachMarkLayerListeners();
    if (this._isRemoveUiMode()) {
      this._onMarkWheel = _0x64424e => this._onRemoveCanvasWheel(_0x64424e);
      element.addEventListener("wheel", this._onMarkWheel, {
        passive: false
      });
      this._removeWheelCleanup = () => {
        if (this._onMarkWheel) {
          element.removeEventListener("wheel", this._onMarkWheel);
        }
      };
    } else {
      this._removeWheelCleanup = null;
      this._onMarkWheel = null;
    }
    this._syncRemoveCursor();
    if (!Array.isArray(this._marks)) {
      this._marks = [];
    }
  },
  _bindEvents() {
    if (!this.barEl) {
      return;
    }
    this.cancelBtnEl?.addEventListener("click", event_208dac => {
      event_208dac.stopPropagation();
      this.exit();
    });
    this.confirmBtnEl?.addEventListener("click", async event_2d07da => {
      event_2d07da.preventDefault();
      event_2d07da.stopPropagation();
      if (!this.active || !this.nodeId) {
        return;
      }
      const nodeId = this.nodeId;
      if (getRunningVideoKeyingTaskForNode(nodeId)) {
        await this._cancelRhTaskForSourceNode(nodeId, {
          notify: true
        });
        return;
      }
      const _0x2f2cbf = AppStoreDefault.getState().nodes?.[this.nodeId] || {};
      const videoEl = this.videoEl || this._getVideoEl();
      const _0x3f6534 = Number(videoEl?.videoWidth) || 0;
      const _0x510b02 = Number(videoEl?.videoHeight) || 0;
      const _0x151e7e = Number(videoEl?.currentTime) || 0;
      const {
        fps: fps,
        resolution: resolution,
        instanceType: instanceType
      } = this._getRhVideoSettings(_0x2f2cbf);
      const _0x1db687 = this._getRhMaskMode(_0x2f2cbf);
      const _0x2c7f9f = this._getSourceFrameCount(_0x2f2cbf, fps);
      const {
        pos_points: pos_points,
        neg_points: neg_points
      } = this.getPosNegPoints();
      const {
        w: w,
        h: h
      } = this._calcKeyingFrameSize(_0x3f6534, _0x510b02, resolution);
      const _0x225dd4 = (_0xb30874, _0x94c4f4, _0x142090) => Math.max(_0x94c4f4, Math.min(_0x142090, _0xb30874));
      const _0x5b0b69 = _0x523e96 => ({
        x: Math.round(_0x225dd4(_0x523e96.x * w, 0, Math.max(0, w - 1))),
        y: Math.round(_0x225dd4(_0x523e96.y * h, 0, Math.max(0, h - 1)))
      });
      const _0x3f0ba2 = w > 0 && h > 0 ? pos_points.map(_0x5b0b69) : [];
      const _0x488f09 = w > 0 && h > 0 ? neg_points.map(_0x5b0b69) : [];
      const _0x313aa1 = _0x3f0ba2.length ? JSON.stringify(_0x3f0ba2) : "";
      const _0x372ea7 = _0x488f09.length ? JSON.stringify(_0x488f09) : "";
      const _0x33954a = _0x313aa1;
      const _0x4cbf78 = _0x372ea7;
      const _0x19e15c = Math.max(0, Math.round(_0x151e7e * fps));
      try {
        const _0x3bf353 = {
          frame_index: _0x19e15c,
          rhVideoFps: fps,
          rhVideoFrames: _0x2c7f9f,
          rhVideoResolution: resolution,
          rhInstanceType: instanceType
        };
        if (!this._isRemoveUiMode()) {
          _0x3bf353.positive = _0x313aa1;
          _0x3bf353.negative = _0x372ea7;
          _0x3bf353.pos_points = _0x33954a;
          _0x3bf353.neg_points = _0x4cbf78;
        }
        AppStoreDefault.updateNodeData(this.nodeId, _0x3bf353);
      } catch {}
      const _0x40247f = this._resolveSourceVideoValue(_0x2f2cbf);
      if (!_0x40247f) {
        window.showToast?.(videoKeyingText("toasts.connectSourceVideoFirst"), "warn");
        return;
      }
      if (isVideoKeyingSourceVideoTooLarge(_0x2f2cbf)) {
        window.showToast?.(videoKeyingText("toasts.sourceVideoTooLarge", {
          maxMB: getVideoKeyingMaxSourceVideoMB()
        }), "warn");
        return;
      }
      let _0x46b7fb = null;
      try {
        _0x46b7fb = await getRunningHubWorkflowAccess();
      } catch (error_45db10) {
        window.showToast?.(videoKeyingText("toasts.configReadFailed"), "error");
        return;
      }
      const _0x272553 = String(_0x46b7fb?.apiKey || "").trim();
      const _0x49eb4c = String(_0x46b7fb?.providerProfileId || "").trim();
      const _0x2f4297 = String(_0x46b7fb?.apiUrl || "").trim();
      if (!_0x272553) {
        showProviderApiKeyMissingToast(videoKeyingText("toasts.apiKeyMissing"), {
          providerId: _0x49eb4c || "runninghubwf",
          type: "warn"
        });
        return;
      }
      if (this._isRemoveUiMode()) {
        let _0x3e4c7e = "";
        try {
          _0x3e4c7e = this._exportRemoveMaskDataUrl(resolution);
        } catch (error_36950e) {
          window.showToast?.(error_36950e?.message || videoKeyingText("errors.removeMaskFailed"), "error");
          return;
        }
        const _0x39c339 = _0x2f2cbf;
        const {
          width: width,
          height: height
        } = getAutoMediaSizeByShortSide(_0x39c339.width || 512, _0x39c339.height || 288);
        const _0x2f069c = calcSafeSpawnPosNearNode(AppStoreDefault.getState().nodes, _0x39c339, width, height);
        const id = generateId("source-video-erase");
        const _0x25c735 = Date.now();
        AppStoreDefault.addNode(buildSourceMediaNodePayload({
          id: id,
          type: "source-video",
          x: _0x2f069c.x,
          y: _0x2f069c.y,
          width: width,
          height: height,
          name: videoKeyingText("output.removeGeneratingName"),
          src: "",
          localPath: "",
          ...buildGenerationStartPatch({
            startedAt: _0x25c735
          }),
          provider: "runninghubwf",
          model: getVideoKeyingModelId(),
          rhTaskId: "",
          rhTaskStatus: "pending",
          rhTaskStartedAt: _0x25c735,
          rhTaskRecovering: false,
          rhTaskUseOpenapiQuery: false,
          rhSourceNodeId: nodeId,
          rhToolbarTaskType: "video-remove",
          fixedSize: true,
          outputText: buildVideoKeyingOutputText("remove", "processing")
        }));
        AppStoreDefault.setSelectedNodes([id]);
        const _0x4de0e9 = runVideoKeyingTask({
          sourceNodeId: nodeId,
          outId: id,
          mode: "remove",
          startedAt: _0x25c735,
          payload: {
            provider: "runninghubwf",
            model: getVideoKeyingModelId(),
            apiKey: _0x272553,
            providerProfileId: _0x49eb4c,
            rhProviderProfileId: _0x49eb4c,
            runningHubApiUrl: _0x2f4297,
            videoUrl: _0x40247f,
            maskImageDataUrl: _0x3e4c7e,
            sourceFrameCount: _0x2c7f9f,
            rhVideoFps: fps,
            rhVideoResolution: resolution,
            rhInstanceType: instanceType
          }
        });
        this.exit({
          silent: true,
          preserveRh: true
        });
        await _0x4de0e9;
        return;
      }
      const _0x4b079b = _0x2f2cbf;
      const {
        width: width,
        height: height
      } = getAutoMediaSizeByShortSide(_0x4b079b.width || 512, _0x4b079b.height || 288);
      const _0x541967 = calcSafeSpawnPosNearNode(AppStoreDefault.getState().nodes, _0x4b079b, width, height);
      const id = generateId("source-video-matting");
      const _0x32cd34 = Date.now();
      AppStoreDefault.addNode(buildSourceMediaNodePayload({
        id: id,
        type: "source-video",
        x: _0x541967.x,
        y: _0x541967.y,
        width: width,
        height: height,
        name: videoKeyingText("output.keyingResultName", {
          name: _0x4b079b.name || videoKeyingText("output.videoFallback")
        }),
        src: "",
        localPath: "",
        ...buildGenerationStartPatch({
          startedAt: _0x32cd34
        }),
        provider: "runninghubwf",
        model: getVideoKeyingModelId(),
        rhTaskId: "",
        rhTaskStatus: "pending",
        rhTaskStartedAt: _0x32cd34,
        rhTaskRecovering: false,
        rhTaskUseOpenapiQuery: false,
        rhSourceNodeId: nodeId,
        rhToolbarTaskType: "video-keying",
        fixedSize: true,
        outputText: buildVideoKeyingOutputText("keying", "processing")
      }));
      AppStoreDefault.setSelectedNodes([id]);
      commit();
      const _0x343495 = runVideoKeyingTask({
        sourceNodeId: nodeId,
        outId: id,
        mode: "keying",
        startedAt: _0x32cd34,
        payload: {
          provider: "runninghubwf",
          model: getVideoKeyingModelId(),
          apiKey: _0x272553,
          providerProfileId: _0x49eb4c,
          rhProviderProfileId: _0x49eb4c,
          runningHubApiUrl: _0x2f4297,
          videoUrl: _0x40247f,
          pos_points: _0x33954a,
          neg_points: _0x4cbf78,
          frame_index: _0x19e15c,
          timeSec: _0x151e7e,
          frameRate: fps,
          frameCount: _0x2c7f9f,
          rhVideoFps: fps,
          rhVideoFrames: _0x2c7f9f,
          rhVideoResolution: resolution,
          rhInstanceType: instanceType,
          rhMaskMode: _0x1db687
        }
      });
      this.exit({
        silent: true,
        preserveRh: true
      });
      await _0x343495;
    });
    const element_2a73b2 = this.barEl.querySelector(".rh-keying-settings-wrap");
    const element_444eff = this.barEl.querySelector(".rh-keying-settings-btn");
    const element_1602be = this.barEl.querySelector(".rh-keying-settings-menu");
    if (element_2a73b2 && element_444eff && element_1602be) {
      const _0x4be68f = () => {
        const _0x1122d1 = AppStoreDefault.getState().nodes?.[this.nodeId] || {};
        const {
          fps: fps,
          resolution: resolution,
          instanceType: instanceType
        } = this._getRhVideoSettings(_0x1122d1);
        const _0x38945d = this._getRhMaskMode(_0x1122d1);
        element_1602be.querySelectorAll(".rh-keying-res-btn").forEach(element_394117 => element_394117.classList.toggle("active", Number(element_394117.dataset.value) === resolution));
        element_1602be.querySelectorAll(".rh-keying-fps-btn").forEach(element_1fbaa8 => element_1fbaa8.classList.toggle("active", Number(element_1fbaa8.dataset.value) === fps));
        element_1602be.querySelectorAll(".rh-keying-maskmode-btn").forEach(element_2c6a05 => element_2c6a05.classList.toggle("active", element_2c6a05.dataset.value === _0x38945d));
        element_1602be.querySelectorAll(".rh-keying-vram-btn").forEach(element_161637 => element_161637.classList.toggle("active", element_161637.dataset.value === instanceType));
      };
      element_2a73b2.addEventListener("click", event_708d86 => event_708d86.stopPropagation());
      element_1602be.addEventListener("click", event_3adf59 => event_3adf59.stopPropagation());
      element_444eff.addEventListener("click", event_1f9422 => {
        event_1f9422.preventDefault();
        event_1f9422.stopPropagation();
        const _0x2c2e8c = () => {
          element_2a73b2.classList.remove("show");
          if (this._onKeyingSettingsDocDown) {
            document.removeEventListener("pointerdown", this._onKeyingSettingsDocDown, true);
            this._onKeyingSettingsDocDown = null;
          }
        };
        const _0x4f994f = !element_2a73b2.classList.contains("show");
        if (!_0x4f994f) {
          _0x2c2e8c();
          return;
        }
        element_2a73b2.classList.add("show");
        _0x4be68f();
        if (!this._onKeyingSettingsDocDown) {
          this._onKeyingSettingsDocDown = _0x4bbd10 => {
            if (element_2a73b2.contains(_0x4bbd10.target)) {
              return;
            }
            _0x2c2e8c();
          };
          document.addEventListener("pointerdown", this._onKeyingSettingsDocDown, true);
        }
      });
      element_1602be.querySelectorAll(".rh-keying-fps-btn").forEach(element_57e10f => {
        element_57e10f.addEventListener("click", event_4b3c9c => {
          event_4b3c9c.preventDefault();
          event_4b3c9c.stopPropagation();
          const _0x527048 = Number(element_57e10f.dataset.value);
          const rhKeyingFps = normalizeRhKeyingFps(_0x527048);
          try {
            const _0x5a8d2b = Math.max(1, Math.round((Number(this.durationSec) || 0) * rhKeyingFps) || 1);
            const videoEl = this.videoEl || this._getVideoEl();
            const _0x1ae365 = Math.max(0, Math.min(Number(this.durationSec) || 0, Number(videoEl?.currentTime) || 0));
            const _0x242997 = Math.max(0, Math.round(_0x1ae365 * rhKeyingFps));
            AppStoreDefault.updateNodeData(this.nodeId, {
              rhVideoFps: rhKeyingFps,
              rhVideoFrames: _0x5a8d2b,
              frame_index: _0x242997
            });
          } catch {}
          _0x4be68f();
          this._updateHelperRight();
        });
      });
      element_1602be.querySelectorAll(".rh-keying-maskmode-btn").forEach(element_5bbd54 => {
        element_5bbd54.addEventListener("click", event_3f3aa6 => {
          event_3f3aa6.preventDefault();
          event_3f3aa6.stopPropagation();
          const _0x118cc1 = this._normalizeRhMaskMode(element_5bbd54.dataset.value);
          try {
            AppStoreDefault.updateNodeData(this.nodeId, {
              rhMaskMode: _0x118cc1
            });
          } catch {}
          _0x4be68f();
        });
      });
      element_1602be.querySelectorAll(".rh-keying-res-btn").forEach(element_3584b7 => {
        element_3584b7.addEventListener("click", event_3804ac => {
          event_3804ac.preventDefault();
          event_3804ac.stopPropagation();
          const _0x2b6c56 = Math.trunc(Number(element_3584b7.dataset.value));
          const _0x34dd98 = [832, 1024, 1280, 1440, 1600, 1760, 1920].includes(_0x2b6c56) ? _0x2b6c56 : 1024;
          try {
            AppStoreDefault.updateNodeData(this.nodeId, {
              rhVideoResolution: _0x34dd98
            });
          } catch {}
          _0x4be68f();
          this._updateHelperRight();
        });
      });
      element_1602be.querySelectorAll(".rh-keying-vram-btn").forEach(element_21a4f6 => {
        element_21a4f6.addEventListener("click", event_8536ab => {
          event_8536ab.preventDefault();
          event_8536ab.stopPropagation();
          const rhInstanceType = normalizeRhInstanceType(element_21a4f6.dataset.value);
          try {
            AppStoreDefault.updateNodeData(this.nodeId, {
              rhInstanceType: rhInstanceType
            });
          } catch {}
          _0x4be68f();
        });
      });
    }
    const element_10887f = this.barEl.querySelector(".rh-keying-debug-btn");
    if (element_10887f) {
      element_10887f.addEventListener("click", async event_4ea8d0 => {
        event_4ea8d0.preventDefault();
        event_4ea8d0.stopPropagation();
        const _0x1086e5 = AppStoreDefault.getState().nodes?.[this.nodeId] || {};
        const videoEl = this.videoEl || this._getVideoEl();
        const _0x44c1fb = Number(videoEl?.currentTime) || 0;
        const _0x299fa1 = Number(videoEl?.videoWidth) || 0;
        const _0x4657de = Number(videoEl?.videoHeight) || 0;
        const {
          fps: fps,
          resolution: resolution,
          instanceType: instanceType
        } = this._getRhVideoSettings(_0x1086e5);
        const _0x564532 = this._getRhMaskMode(_0x1086e5);
        const _0x5045af = this._getSourceFrameCount(_0x1086e5, fps);
        const _0x5624de = this._resolveSourceVideoValue(_0x1086e5);
        if (isVideoKeyingSourceVideoTooLarge(_0x1086e5)) {
          window.showToast?.(videoKeyingText("toasts.sourceVideoTooLarge", {
            maxMB: getVideoKeyingMaxSourceVideoMB()
          }), "warn");
          return;
        }
        const {
          pos_points: pos_points,
          neg_points: neg_points
        } = this.getPosNegPoints();
        const {
          w: w,
          h: h
        } = this._calcKeyingFrameSize(_0x299fa1, _0x4657de, resolution);
        const _0x5b100f = (_0x2157fa, _0x1d9faf, _0x5a8954) => Math.max(_0x1d9faf, Math.min(_0x5a8954, _0x2157fa));
        const _0x5bb74c = _0x536efc => ({
          x: Math.round(_0x5b100f(_0x536efc.x * w, 0, Math.max(0, w - 1))),
          y: Math.round(_0x5b100f(_0x536efc.y * h, 0, Math.max(0, h - 1)))
        });
        const _0x5b986a = w > 0 && h > 0 ? pos_points.map(_0x5bb74c) : [];
        const _0x2174bf = w > 0 && h > 0 ? neg_points.map(_0x5bb74c) : [];
        const _0x48510f = _0x5b986a.length ? JSON.stringify(_0x5b986a) : "";
        const _0xed5014 = _0x2174bf.length ? JSON.stringify(_0x2174bf) : "";
        let _0x56354b = null;
        try {
          _0x56354b = await getRunningHubWorkflowAccess();
        } catch {
          window.showToast?.(videoKeyingText("toasts.configReadFailed"), "error");
          return;
        }
        const _0x40c718 = String(_0x56354b?.apiKey || "").trim();
        const _0x288dd8 = String(_0x56354b?.providerProfileId || "").trim();
        const _0x3bc44a = String(_0x56354b?.apiUrl || "").trim();
        let _0x340713 = null;
        if (this._isRemoveUiMode()) {
          let _0x3d2158 = "";
          try {
            _0x3d2158 = this._exportRemoveMaskDataUrl(resolution);
          } catch (error_5a8697) {
            window.showToast?.(videoKeyingText("toasts.debugBuildFailed", {
              error: error_5a8697?.message || videoKeyingText("errors.maskExportFailed")
            }), "error");
            return;
          }
          _0x340713 = {
            provider: "runninghubwf",
            model: getVideoKeyingModelId(),
            apiKey: _0x40c718,
            providerProfileId: _0x288dd8,
            rhProviderProfileId: _0x288dd8,
            runningHubApiUrl: _0x3bc44a,
            videoUrl: _0x5624de,
            maskImageDataUrl: _0x3d2158,
            sourceFrameCount: _0x5045af,
            rhVideoFps: fps,
            rhVideoResolution: resolution,
            rhInstanceType: instanceType
          };
        } else {
          _0x340713 = {
            provider: "runninghubwf",
            model: getVideoKeyingModelId(),
            apiKey: _0x40c718,
            providerProfileId: _0x288dd8,
            rhProviderProfileId: _0x288dd8,
            runningHubApiUrl: _0x3bc44a,
            videoUrl: _0x5624de,
            pos_points: _0x48510f,
            neg_points: _0xed5014,
            timeSec: _0x44c1fb,
            frame_index: Math.max(0, Math.round(_0x44c1fb * fps)),
            rhVideoFps: fps,
            rhVideoFrames: Number.isFinite(_0x1086e5.rhVideoFrames) ? Math.max(0, Math.trunc(_0x1086e5.rhVideoFrames)) : _0x5045af,
            rhVideoResolution: resolution,
            rhInstanceType: instanceType,
            rhMaskMode: _0x564532
          };
        }
        try {
          const generateVideoRequest = await buildGenerateVideoRequest(_0x340713);
          openDebugRequestWindow(buildFinalApiDebugPreview(generateVideoRequest));
          window.showToast?.(this._isRemoveUiMode() ? videoKeyingText("toasts.debugRemoveShown") : videoKeyingText("toasts.debugKeyingShown"), "info");
        } catch (error_49ca61) {
          window.showToast?.(videoKeyingText("toasts.debugFailed", {
            error: error_49ca61?.message || videoKeyingText("errors.unknown")
          }), "error");
        }
      });
    }
    if (!this._onShortcutsUpdated) {
      this._onShortcutsUpdated = () => {
        this._refreshRemoveShortcutUi();
        this._refreshKeyingHintUi();
      };
      window.addEventListener("shortcuts-updated", this._onShortcutsUpdated);
    }
    const _0x840b8e = _0x27cbf0 => {
      const _0x9162 = this.trackEl?.getBoundingClientRect();
      const durationSec = this.durationSec;
      if (!_0x9162 || !_0x9162.width || !Number.isFinite(durationSec) || durationSec <= 0) {
        return;
      }
      const _0x5dd559 = Math.max(0, Math.min(1, (_0x27cbf0 - _0x9162.left) / _0x9162.width));
      const _0x4693b1 = _0x5dd559 * durationSec;
      const videoEl = this.videoEl || this._getVideoEl();
      if (videoEl) {
        videoEl.currentTime = Math.max(0, Math.min(durationSec, _0x4693b1));
      }
      this._renderPlayhead();
    };
    const _0x4d5c69 = (element_398468, _0x24d71f) => {
      if (element_398468 && this._onPointerMove) {
        element_398468.removeEventListener("pointermove", this._onPointerMove);
      }
      if (element_398468 && this._onPointerUp) {
        element_398468.removeEventListener("pointerup", this._onPointerUp);
      }
      if (element_398468 && this._onPointerCancel) {
        element_398468.removeEventListener("pointercancel", this._onPointerCancel);
      }
      if (element_398468 && this._onPointerCancel) {
        element_398468.removeEventListener("lostpointercapture", this._onPointerCancel);
      }
      this._onPointerMove = null;
      this._onPointerUp = null;
      this._onPointerCancel = null;
      try {
        if (element_398468 && Number.isFinite(_0x24d71f)) {
          element_398468.releasePointerCapture(_0x24d71f);
        }
      } catch {}
    };
    const _0x231877 = event => {
      if (!this.active || !this.trackEl) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      this._pauseAllWrapperVideos();
      _0x840b8e(event.clientX);
      const trackEl = this.trackEl;
      const pointerId = event.pointerId;
      try {
        if (Number.isFinite(pointerId)) {
          trackEl.setPointerCapture(pointerId);
        }
      } catch {}
      this._onPointerMove = event2 => {
        if (Number.isFinite(pointerId) && event2.pointerId !== pointerId) {
          return;
        }
        event2.preventDefault();
        _0x840b8e(event2.clientX);
      };
      this._onPointerUp = event_58048c => {
        if (Number.isFinite(pointerId) && event_58048c.pointerId !== pointerId) {
          return;
        }
        event_58048c.preventDefault();
        _0x4d5c69(trackEl, pointerId);
        this._pauseAllWrapperVideos();
      };
      this._onPointerCancel = event_1ce53d => {
        if (Number.isFinite(pointerId) && event_1ce53d.pointerId !== pointerId) {
          return;
        }
        _0x4d5c69(trackEl, pointerId);
        this._pauseAllWrapperVideos();
      };
      trackEl.addEventListener("pointermove", this._onPointerMove);
      trackEl.addEventListener("pointerup", this._onPointerUp);
      trackEl.addEventListener("pointercancel", this._onPointerCancel);
      trackEl.addEventListener("lostpointercapture", this._onPointerCancel);
    };
    this.playheadEl?.addEventListener("pointerdown", _0x231877);
    this.trackEl?.addEventListener("pointerdown", _0x231877);
    this._onKeyDown = event => {
      if (!this.active) {
        return;
      }
      if (event.target && (event.target.tagName === "INPUT" || event.target.tagName === "TEXTAREA" || event.target.isContentEditable)) {
        return;
      }
      if (event.key === "Escape") {
        event.preventDefault();
        event.stopPropagation();
        this.exit();
        return;
      }
      const _0x4b0439 = handleShortcutKeydown(event, {
        mattingActive: false,
        annotateActive: false,
        videoKeyingActive: true,
        featureModeActive: true,
        selectedNodeType: "source-video"
      });
      if (!_0x4b0439) {
        return;
      }
      if (this._isRemoveUiMode()) {
        if (_0x4b0439 === "editor-tool-brush") {
          event.preventDefault();
          event.stopPropagation();
          this._setRemovePointTool("foreground");
          return;
        }
        if (_0x4b0439 === "editor-tool-eraser") {
          event.preventDefault();
          event.stopPropagation();
          this._setRemovePointTool("background");
          return;
        }
        if (_0x4b0439 === "editor-clear") {
          event.preventDefault();
          event.stopPropagation();
          this._clearAllMarks();
          window.showToast?.(videoKeyingText("toasts.clearedPoints"), "info");
          return;
        }
        if (_0x4b0439 === "undo") {
          event.preventDefault();
          event.stopPropagation();
          this._undoMark();
          return;
        }
        if (_0x4b0439 === "redo") {
          event.preventDefault();
          event.stopPropagation();
          this._redoMark();
          return;
        }
      }
      if (_0x4b0439 === "undo") {
        event.preventDefault();
        event.stopPropagation();
        this._undoMark();
        return;
      }
      if (_0x4b0439 === "redo") {
        event.preventDefault();
        event.stopPropagation();
        this._redoMark();
        return;
      }
      if (_0x4b0439 === "editor-clear") {
        event.preventDefault();
        event.stopPropagation();
        this._clearAllMarks();
        window.showToast?.(videoKeyingText("toasts.clearedPoints"), "info");
      }
    };
    window.addEventListener("keydown", this._onKeyDown, true);
    const _0x50c9d5 = () => {
      const markLayerEl = this.markLayerEl;
      const videoEl = this.videoEl || this._getVideoEl();
      const _0x3e0363 = Array.isArray(this._marks) ? this._marks : [];
      if (!markLayerEl || !videoEl) {
        return;
      }
      const _0x174699 = this._measureProjection({
        videoEl: videoEl,
        layerEl: markLayerEl
      });
      const layer = _0x174699?.layer;
      if (!_0x174699 || !layer) {
        return;
      }
      if (this._isRemoveUiMode()) {
        const markCanvasEl = this.markCanvasEl;
        if (!markCanvasEl) {
          return;
        }
        const _0x47b20e = Math.max(1, Math.round(layer.lw));
        const _0x5574cb = Math.max(1, Math.round(layer.lh));
        const devicePixelRatio = window.devicePixelRatio || 1;
        const _0x23eabe = Math.round(_0x47b20e * devicePixelRatio);
        const _0x1fe533 = Math.round(_0x5574cb * devicePixelRatio);
        if (markCanvasEl.width !== _0x23eabe || markCanvasEl.height !== _0x1fe533) {
          markCanvasEl.width = _0x23eabe;
          markCanvasEl.height = _0x1fe533;
          markCanvasEl.style.width = _0x47b20e + "px";
          markCanvasEl.style.height = _0x5574cb + "px";
        }
        const context = markCanvasEl.getContext("2d");
        if (!context) {
          return;
        }
        context.setTransform(devicePixelRatio, 0, 0, devicePixelRatio, 0, 0);
        context.clearRect(0, 0, _0x47b20e, _0x5574cb);
        const removeMaskCanvasEl = this.removeMaskCanvasEl || document.createElement("canvas");
        if (removeMaskCanvasEl.width !== Math.round(_0x47b20e) || removeMaskCanvasEl.height !== Math.round(_0x5574cb)) {
          removeMaskCanvasEl.width = Math.max(1, Math.round(_0x47b20e));
          removeMaskCanvasEl.height = Math.max(1, Math.round(_0x5574cb));
        }
        this.removeMaskCanvasEl = removeMaskCanvasEl;
        const context2 = removeMaskCanvasEl.getContext("2d");
        if (!context2) {
          return;
        }
        context2.clearRect(0, 0, removeMaskCanvasEl.width, removeMaskCanvasEl.height);
        context2.lineCap = "round";
        context2.lineJoin = "round";
        const _0x15dd1e = _0x3ef06b => {
          if (!_0x3ef06b || _0x3ef06b.type !== "brush" && _0x3ef06b.type !== "eraser") {
            return;
          }
          const _0x18bee1 = Array.isArray(_0x3ef06b.points) ? _0x3ef06b.points : [];
          if (!_0x18bee1.length) {
            return;
          }
          const _0x3a2b2f = _0x18bee1.map(_0x245736 => _0x174699.normalizedToLayerPoint(Number(_0x245736?.nx), Number(_0x245736?.ny))).filter(_0x5f3520 => Number.isFinite(_0x5f3520.x) && Number.isFinite(_0x5f3520.y));
          if (!_0x3a2b2f.length) {
            return;
          }
          drawEraseMaskCommand(context2, {
            type: _0x3ef06b.type === "eraser" ? "eraser" : "brush",
            points: _0x3a2b2f,
            lineWidth: getBrushLineWidth(this._clampRemoveBrushSize(_0x3ef06b.brushSizePx), 1, _0x3ef06b.type)
          });
        };
        _0x3e0363.forEach(_0x15dd1e);
        if (this._removeDraft) {
          _0x15dd1e(this._removeDraft);
        }
        const eraseCheckerboardPattern = createEraseCheckerboardPattern(context, 1) || getEraseCanvasPalette().checkerAccent;
        compositeCheckerMask(context, {
          maskCanvas: removeMaskCanvasEl,
          width: _0x47b20e,
          height: _0x5574cb,
          checkerPattern: eraseCheckerboardPattern,
          checkerZoom: 1,
          checkerAlpha: 0.8
        });
        return;
      }
      if (!_0x3e0363.length) {
        markLayerEl.replaceChildren();
        return;
      }
      const documentFragment = document.createDocumentFragment();
      for (let _0x197a6e = 0; _0x197a6e < _0x3e0363.length; _0x197a6e++) {
        const _0x4496a6 = _0x3e0363[_0x197a6e];
        const element = document.createElement("div");
        const _0x51008b = _0x4496a6 && typeof _0x4496a6.pointType === "string" ? _0x4496a6.pointType : "foreground";
        element.className = _0x51008b === "background" ? "v2-video-keying-mark v2-video-keying-mark--background" : "v2-video-keying-mark v2-video-keying-mark--foreground";
        if (this._isRemoveUiMode()) {
          const _0x354497 = this._clampRemoveBrushSize(_0x4496a6.brushSizePx || this._removeBrushSizePx);
          const _0x2bbb63 = Math.max(8, Math.min(30, Math.round(_0x354497 / 4)));
          element.style.width = _0x2bbb63 + "px";
          element.style.height = _0x2bbb63 + "px";
        }
        const _0x13b247 = _0x174699.normalizedToLayerPoint(Number(_0x4496a6.nx), Number(_0x4496a6.ny));
        if (!_0x13b247) {
          continue;
        }
        element.style.left = _0x13b247.x + "px";
        element.style.top = _0x13b247.y + "px";
        documentFragment.appendChild(element);
      }
      markLayerEl.replaceChildren(documentFragment);
    };
    this._renderMarksFn = _0x50c9d5;
    const event_356be7 = {
      down: false,
      pointerId: null
    };
    const _0x274d84 = (_0x478682 = true) => {
      const markLayerEl = this.markLayerEl;
      const pointerId = event_356be7.pointerId;
      if (markLayerEl && Number.isFinite(pointerId)) {
        try {
          markLayerEl.releasePointerCapture(pointerId);
        } catch {}
      }
      event_356be7.down = false;
      event_356be7.pointerId = null;
      this._removeDrawPointerId = null;
      const _removeDraft = this._removeDraft;
      this._removeDraft = null;
      if (!_0x478682 || !_removeDraft) {
        this._renderMarksFn?.();
        return;
      }
      const _0x2af601 = Array.isArray(_removeDraft.points) ? _removeDraft.points.map(_0x3bf6e3 => ({
        nx: Math.max(0, Math.min(1, Number(_0x3bf6e3?.nx) || 0)),
        ny: Math.max(0, Math.min(1, Number(_0x3bf6e3?.ny) || 0))
      })).filter(_0x5f4c6e => Number.isFinite(_0x5f4c6e.nx) && Number.isFinite(_0x5f4c6e.ny)) : [];
      if (!_0x2af601.length) {
        this._renderMarksFn?.();
        return;
      }
      const _0x4a14f5 = Array.isArray(this._marks) ? this._marks : [];
      _0x4a14f5.push({
        type: _removeDraft.type === "eraser" ? "eraser" : "brush",
        brushSizePx: this._clampRemoveBrushSize(_removeDraft.brushSizePx),
        points: _0x2af601
      });
      this._marks = _0x4a14f5;
      this._marksRedo = [];
      this._syncPointsToStore();
      this._renderMarksFn?.();
    };
    this._onMarkPointerDown = event => {
      if (!this.active) {
        return;
      }
      if (event.detail && event.detail > 1) {
        return;
      }
      if (!this.markLayerEl || !this.markLayerEl.contains(event.target)) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      this._pauseAllWrapperVideos();
      this._scheduleRemoveCursor(event.clientX, event.clientY);
      const _0x4c7760 = this._measureProjection()?.pickClientPoint(event.clientX, event.clientY);
      if (!_0x4c7760) {
        return;
      }
      if (this._isRemoveUiMode()) {
        if (event.button !== 0) {
          return;
        }
        if (Array.isArray(this._marksRedo) && this._marksRedo.length) {
          this._marksRedo = [];
        }
        const _0x1e1af9 = this._getRemoveToolType();
        this._removeDraft = {
          type: _0x1e1af9,
          brushSizePx: this._clampRemoveBrushSize(this._removeBrushSizePx),
          points: [{
            nx: _0x4c7760.nx,
            ny: _0x4c7760.ny
          }]
        };
        event_356be7.down = true;
        event_356be7.pointerId = event.pointerId;
        this._removeDrawPointerId = event.pointerId;
        try {
          if (Number.isFinite(event.pointerId)) {
            this.markLayerEl.setPointerCapture(event.pointerId);
          }
        } catch {}
        this._renderMarksFn?.();
        return;
      }
      const _0x282830 = Array.isArray(this._marks) ? this._marks : [];
      if (Array.isArray(this._marksRedo) && this._marksRedo.length) {
        this._marksRedo = [];
      }
      const videoEl = this.videoEl;
      const _0x2cd8a9 = Number(videoEl?.currentTime) || 0;
      if (event.button !== 0 && event.button !== 2) {
        return;
      }
      let _0x5be16c = event.button === 2 ? "background" : "foreground";
      if (this._isRemoveUiMode() && event.button === 0) {
        _0x5be16c = this._removePointTool === "background" ? "background" : "foreground";
      }
      _0x282830.push({
        nx: _0x4c7760.nx,
        ny: _0x4c7760.ny,
        t: _0x2cd8a9,
        pointType: _0x5be16c,
        brushSizePx: this._isRemoveUiMode() ? this._clampRemoveBrushSize(this._removeBrushSizePx) : undefined
      });
      this._marks = _0x282830;
      _0x50c9d5();
      this._syncPointsToStore();
    };
    this._onMarkPointerMove = event => {
      if (!this.active || !this._isRemoveUiMode()) {
        return;
      }
      this._scheduleRemoveCursor(event.clientX, event.clientY);
      if (!event_356be7.down || !this._removeDraft) {
        return;
      }
      if (Number.isFinite(event_356be7.pointerId) && event.pointerId !== event_356be7.pointerId) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const _0x774bb0 = this._measureProjection()?.pickClientPoint(event.clientX, event.clientY);
      if (!_0x774bb0) {
        return;
      }
      const points = this._removeDraft.points;
      if (!Array.isArray(points) || !points.length) {
        this._removeDraft.points = [{
          nx: _0x774bb0.nx,
          ny: _0x774bb0.ny
        }];
        this._renderMarksFn?.();
        return;
      }
      const _0x11fb98 = points[points.length - 1];
      const _0x21ca4b = Math.hypot(Number(_0x774bb0.nx) - Number(_0x11fb98.nx), Number(_0x774bb0.ny) - Number(_0x11fb98.ny));
      if (_0x21ca4b < 0.0006) {
        return;
      }
      points.push({
        nx: _0x774bb0.nx,
        ny: _0x774bb0.ny
      });
      this._renderMarksFn?.();
    };
    this._onMarkPointerUp = event => {
      if (!this.active || !this._isRemoveUiMode()) {
        return;
      }
      this._scheduleRemoveCursor(event.clientX, event.clientY);
      if (Number.isFinite(event_356be7.pointerId) && event.pointerId !== event_356be7.pointerId) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      _0x274d84(true);
    };
    this._onMarkPointerCancel = event_58268e => {
      if (!this.active || !this._isRemoveUiMode()) {
        return;
      }
      if (Number.isFinite(event_356be7.pointerId) && event_58268e.pointerId !== event_356be7.pointerId) {
        return;
      }
      _0x274d84(true);
    };
    this._onMarkPointerEnter = event => {
      if (!this._isRemoveUiMode()) {
        return;
      }
      this._removeCursorHover = true;
      this._scheduleRemoveCursor(event.clientX, event.clientY);
    };
    this._onMarkPointerLeave = () => {
      if (!this._isRemoveUiMode()) {
        return;
      }
      this._removeCursorHover = false;
      this._syncRemoveCursor();
    };
    this._detachMarkLayerListeners();
    this._attachMarkLayerListeners();
    _0x50c9d5();
    this._onResize = () => {
      if (!this.active) {
        return;
      }
      this._renderMarksFn?.();
      this._syncRemoveCursor();
    };
    window.addEventListener("resize", this._onResize);
  },
  _getVideoEl() {
    return resolveNodeVideoElement(this.wrapperEl, AppStoreDefault.getStateRaw().nodes?.[this.nodeId]?.mainVideoIndex);
  },
  _readDurationSec(_0x371b4c) {
    if (!_0x371b4c) {
      return 0;
    }
    const _0x495108 = Number(_0x371b4c.duration);
    if (Number.isFinite(_0x495108) && _0x495108 > 0) {
      return _0x495108;
    }
    const seekable = _0x371b4c.seekable;
    if (seekable && seekable.length) {
      const _0x2e7f44 = Number(seekable.end(seekable.length - 1));
      if (Number.isFinite(_0x2e7f44) && _0x2e7f44 > 0) {
        return _0x2e7f44;
      }
    }
    return 0;
  },
  async _syncDurationAndDefaults() {
    this.videoEl = this._getVideoEl();
    this._ensureMarkLayer();
    this._renderThumbs();
    if (this.videoEl) {
      const _0x3b8886 = this._resolveVideoSrcFromNode(AppStoreDefault.getState().nodes?.[this.nodeId]);
      const _0x588873 = String(_0x3b8886 || "").trim();
      const _0x4357f3 = String(this.videoEl.dataset?.videoKeyingSourceUrl || "").trim();
      const _0xef49d2 = ++this._sourceToken;
      const videoEl = this.videoEl;
      const nodeId = this.nodeId;
      const _0x3352a0 = () => this.active && _0xef49d2 === this._sourceToken && this.videoEl === videoEl && this.nodeId === nodeId;
      setVideoKeyingMediaKeepAlive(this.videoEl, true);
      if (_0x588873 && _0x4357f3 !== _0x588873) {
        await attachVideoKeyingPlaybackSource(videoEl, _0x588873, {
          shouldAssign: _0x3352a0
        });
        if (!_0x3352a0()) {
          return;
        }
        if (this.videoEl.dataset) {
          this.videoEl.dataset.videoKeyingSourceUrl = _0x588873;
        }
      }
    }
    const _0x296ce9 = this._readDurationSec(this.videoEl);
    if (_0x296ce9 > 0) {
      this.durationSec = _0x296ce9;
    }
    this._pauseAllWrapperVideos();
    if (this.videoEl) {
      this._onLoadedMeta = () => {
        if (!this.active) {
          return;
        }
        const _0x3188f9 = this._readDurationSec(this.videoEl);
        if (_0x3188f9 > 0) {
          this.durationSec = _0x3188f9;
        }
        this._pauseAllWrapperVideos();
      };
      this._onDurationChange = () => {
        if (!this.active) {
          return;
        }
        const _0x35bfba = this._readDurationSec(this.videoEl);
        if (_0x35bfba > 0) {
          this.durationSec = _0x35bfba;
        }
      };
      this.videoEl.addEventListener("loadedmetadata", this._onLoadedMeta, {
        once: true
      });
      this.videoEl.addEventListener("durationchange", this._onDurationChange);
    }
    this._startPlayheadLoop();
    if (this.wrapperEl && !this._onVideoPlay) {
      this._onVideoPlay = _0x2f648c => {
        if (!this.active) {
          return;
        }
        if (!this.wrapperEl) {
          return;
        }
        const target = _0x2f648c.target;
        if (!(target instanceof HTMLVideoElement)) {
          return;
        }
        try {
          target.pause();
        } catch {}
      };
      this.wrapperEl.addEventListener("play", this._onVideoPlay, true);
      this.wrapperEl.addEventListener("playing", this._onVideoPlay, true);
    }
  },
  _startPlayheadLoop() {
    if (this._playheadRaf) {
      cancelAnimationFrame(this._playheadRaf);
    }
    const _0x3a9045 = () => {
      if (!this.active) {
        return;
      }
      this._renderPlayhead();
      this._playheadRaf = requestAnimationFrame(_0x3a9045);
    };
    this._playheadRaf = requestAnimationFrame(_0x3a9045);
  },
  _renderPlayhead() {
    if (!this.playheadEl || !this.trackEl) {
      return;
    }
    const durationSec = this.durationSec;
    if (!Number.isFinite(durationSec) || durationSec <= 0) {
      this.playheadEl.style.display = "none";
      return;
    }
    const videoEl = this.videoEl || this._getVideoEl();
    if (!videoEl) {
      this.playheadEl.style.display = "none";
      return;
    }
    let _0x164755 = false;
    if (this.videoEl !== videoEl) {
      this.videoEl = videoEl;
      this._ensureMarkLayer();
      this._attachMarkLayerListeners();
      _0x164755 = true;
    } else if (this.markLayerEl && !this.markLayerEl.isConnected) {
      this._ensureMarkLayer();
      this._attachMarkLayerListeners();
      _0x164755 = true;
    }
    const _0x1baf92 = Math.max(0, Math.min(durationSec, Number(videoEl.currentTime) || 0));
    const _0x1a8c0c = Math.max(0, Math.min(1, _0x1baf92 / durationSec));
    const _0x53bc31 = AppStoreDefault.getState().nodes?.[this.nodeId] || {};
    const {
      fps: fps
    } = this._getRhVideoSettings(_0x53bc31);
    const _0x54396a = Math.max(0, Math.round(_0x1baf92 * fps));
    if (this._lastFrameIndex !== _0x54396a || this._lastFrameIndexFps !== fps) {
      this._lastFrameIndex = _0x54396a;
      this._lastFrameIndexFps = fps;
      this._updateHelperRight();
    }
    this._updateHelperRight();
    this.playheadEl.style.display = "block";
    this.playheadEl.style.left = _0x1a8c0c * 100 + "%";
    if (_0x164755) {
      this._renderMarksFn?.();
    }
    this._syncRemoveCursor();
  },
  _resolveVideoSrcFromNode(_0x4491c0) {
    if (!_0x4491c0) {
      return "";
    }
    const _0x1f47fb = localPathToUrl(_0x4491c0.localPath);
    return _0x1f47fb || _0x4491c0.src || _0x4491c0.videoUrl || _0x4491c0.resultUrl || "";
  },
  async _renderThumbs() {
    const _0x56eba4 = ++this._thumbToken;
    const _0x3d6088 = Array.isArray(this.thumbEls) ? this.thumbEls : [];
    if (!_0x3d6088.length) {
      return;
    }
    const _0x5589d6 = AppStoreDefault.getState().nodes[this.nodeId];
    const _0x134f11 = this._resolveVideoSrcFromNode(_0x5589d6);
    const _0x26e172 = await renderVideoTimelineThumbnails({
      src: _0x134f11,
      posterUrl: resolveCanvasVideoPosterUrl(_0x5589d6),
      thumbs: _0x3d6088,
      isCurrent: () => this.active && this._thumbToken === _0x56eba4,
      onDuration: _0x5546ce => {
        if (_0x5546ce > 0 && (!this.durationSec || this.durationSec <= 0)) {
          this.durationSec = _0x5546ce;
        }
      }
    });
    if (!this.active || this._thumbToken !== _0x56eba4) {
      return;
    }
    if (this.trackEl?.dataset) {
      this.trackEl.dataset.thumbnailState = _0x26e172.source;
    }
    if (_0x26e172.source === "poster" || _0x26e172.source === "empty") {
      if (_0x26e172.errors.length) {
        console.warn("[VideoKeyingController] timeline thumbnails unavailable:", _0x26e172.errors);
      }
    }
  },
  ...videoKeyingLifecycleMethods
};
export default VideoKeyingController;
