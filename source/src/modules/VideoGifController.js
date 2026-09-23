import { cancelElectronMediaTask, enqueueElectronMediaTask, waitForElectronMediaTask } from "../../api/localMediaTaskApi.js";
import { playVideoWithRecovery } from "../components/video-node/mediaPlaybackRecovery.js";
import { createVideoRangeTimelineView } from "../components/media-clip/videoRangeTimelineView.js";
import { GIF_ICON_SVG } from "../components/sharedIconMarkup.js";
import { generateId } from "../core/math.js";
import AppStoreDefault from "../core/stores/appStore.js";
import { applyI18n, t } from "../i18n/index.js";
import { attachDesktopMediaPlaybackSource } from "../services/desktopMediaBlobSource.js";
import { desktopBridge } from "../services/desktopBridge.js";
import { releaseCanvasPanShortcut } from "../services/canvasPanShortcutState.js";
import { buildCanvasLocalImageFields, resolveCanvasVideoPosterUrl } from "../services/canvasMediaLocalService.js";
import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../services/fileService.js";
import { localPathToUrl, pickResultLocalPath } from "../utils/localMediaPath.js";
import { registerStaticInnerHTML, setStaticInnerHTML } from "../utils/dom.js";
import { commit } from "./history.js";
import { calcSafeSpawnPosNearNode } from "./nodeSpawn.js";
import { renderVideoTimelineThumbnails } from "./videoTimelineThumbnails.js";
import { resolveNodeVideoElement } from "./nodeVideoElement.js";
export const VIDEO_GIF_SETTINGS = Object.freeze({
  sizes: Object.freeze([480, 720, 1080]),
  defaultSizeIndex: 1,
  fpsOptions: Object.freeze([8, 10, 12, 15, 20, 24]),
  defaultFpsIndex: 4,
  defaultDurationSec: 8,
  targetBytes: 1048576
});
const QUALITY_OPTIONS = Object.freeze(["compact", "balanced", "high"]);
const GIF_PREFERENCES_STORAGE_KEY = "v2-video-gif-preferences";
const GIF_EDITOR_MIN_RANGE_SEC = 0.1;
const GIF_EDITOR_VIEWPORT_MARGIN_PX = 12;
function videoGifText(_0x89868, _0x331322 = {}) {
  return t("videoGif." + _0x89868, _0x331322);
}
function clamp(_0x597a4f, _0x5d2843, _0x37a17b) {
  return Math.max(_0x5d2843, Math.min(_0x37a17b, Number(_0x597a4f) || 0));
}
function roundTime(_0x312f94) {
  return Math.round((Number(_0x312f94) || 0) * 100) / 100;
}
function formatTime(_0x6b0a9d) {
  const _0x510731 = Math.max(0, Number(_0x6b0a9d) || 0);
  const _0xf3ba9 = Math.floor(_0x510731 / 60);
  return _0xf3ba9 + ":" + (_0x510731 % 60).toFixed(1).padStart(4, "0");
}
export function formatVideoGifFileSize(_0x54f694) {
  const _0x44c5b9 = Math.max(0, Number(_0x54f694) || 0);
  if (_0x44c5b9 < 1024) {
    return Math.round(_0x44c5b9) + " B";
  }
  if (_0x44c5b9 < 1048576) {
    return Math.round(_0x44c5b9 / 1024) + " KB";
  }
  return (_0x44c5b9 / 1048576).toFixed(1) + " MB";
}
export function resolveVideoGifOutputSize({
  size = 240,
  sourceWidth = 0,
  sourceHeight = 0
} = {}) {
  const _0x5690b6 = Math.max(64, Math.round(Number(size) || 240));
  if (!(sourceWidth > 0) || !(sourceHeight > 0)) {
    return {
      width: _0x5690b6,
      height: _0x5690b6
    };
  }
  const _0x50a1cb = sourceWidth / sourceHeight;
  if (_0x50a1cb >= 1) {
    return {
      width: _0x5690b6,
      height: Math.max(1, Math.round(_0x5690b6 / _0x50a1cb))
    };
  }
  return {
    width: Math.max(1, Math.round(_0x5690b6 * _0x50a1cb)),
    height: _0x5690b6
  };
}
export function resolveVideoGifDrawRect({
  sourceWidth: _0x1c186c,
  sourceHeight: _0x481e,
  targetWidth: _0x16573d,
  targetHeight: _0x282613,
  fit = "contain"
} = {}) {
  const _0x378ea0 = Math.max(1, Number(_0x1c186c) || 1);
  const _0x4aeb94 = Math.max(1, Number(_0x481e) || 1);
  const _0x47af78 = Math.max(1, Number(_0x16573d) || 1);
  const _0x381620 = Math.max(1, Number(_0x282613) || 1);
  const _0x24f5a1 = fit === "cover" ? Math.max(_0x47af78 / _0x378ea0, _0x381620 / _0x4aeb94) : Math.min(_0x47af78 / _0x378ea0, _0x381620 / _0x4aeb94);
  const _0x4e1020 = _0x378ea0 * _0x24f5a1;
  const _0x55cace = _0x4aeb94 * _0x24f5a1;
  return {
    x: (_0x47af78 - _0x4e1020) / 2,
    y: (_0x381620 - _0x55cace) / 2,
    width: _0x4e1020,
    height: _0x55cace
  };
}
function getMainVideoItem(_0x28aa4b = {}) {
  const _0x3a926d = Array.isArray(_0x28aa4b.videos) ? _0x28aa4b.videos : [];
  const _0x4ab1e8 = Number.isFinite(Number(_0x28aa4b.mainVideoIndex)) ? Math.max(0, Math.trunc(Number(_0x28aa4b.mainVideoIndex))) : 0;
  return _0x3a926d[_0x4ab1e8] || _0x3a926d[0] || null;
}
function getSourceName(_0x49f43d = {}) {
  return String(_0x49f43d.name || "").trim() || videoGifText("fallbackVideoName");
}
function getResultFilename(_0x56ea95 = {}) {
  const _0xeabcf2 = String(_0x56ea95.filename || _0x56ea95.fileName || "").trim();
  if (_0xeabcf2) {
    return _0xeabcf2;
  }
  const _0x1f0135 = String(pickResultLocalPath(_0x56ea95) || "").replace(/\\/g, "/");
  return _0x1f0135.split("/").filter(Boolean).pop() || "video-" + Date.now() + ".gif";
}
function createIconMarkup(_0x1cbe96) {
  if (_0x1cbe96 === "play") {
    return "<svg viewBox=\"0 0 24 24\" fill=\"currentColor\" width=\"18\" height=\"18\" aria-hidden=\"true\"><path d=\"m8 5 11 7-11 7V5Z\"/></svg>";
  }
  if (_0x1cbe96 === "pause") {
    return "<svg viewBox=\"0 0 24 24\" fill=\"currentColor\" width=\"18\" height=\"18\" aria-hidden=\"true\"><path d=\"M7 5h4v14H7zM13 5h4v14h-4z\"/></svg>";
  }
  return "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\" aria-hidden=\"true\"><path d=\"M18 6 6 18M6 6l12 12\"/></svg>";
}
function createPreviewMarkup() {
  return "\n    <div class=\"v2-gif-node-preview\" data-gif-preview>\n      <canvas class=\"v2-gif-editor-canvas\" data-gif-canvas></canvas>\n      <div class=\"v2-gif-editor-loading\" data-gif-loading role=\"status\">\n        <span class=\"v2-gif-editor-spinner\" aria-hidden=\"true\"></span>\n        <span data-i18n=\"videoGif.loadingPreview\">正在加载 GIF 预览…</span>\n      </div>\n    </div>\n  ";
}
function createControlsMarkup() {
  return "\n    <div class=\"v2-video-gifbar\" role=\"group\" data-gif-editor-shell>\n      <div class=\"v2-gif-editor-timeline\" data-gif-timeline>\n        <div class=\"v2-gif-editor-range-summary\">\n          <span data-gif-range-label></span>\n          <span data-gif-output-label></span>\n        </div>\n        <div class=\"v2-gif-editor-timeline-host\" data-gif-timeline-host></div>\n      </div>\n      <div class=\"v2-annotate-toolbar v2-gif-editor-toolbar\" data-gif-toolbar>\n        <button class=\"v2-annotate-btn icon-only act-cancel\" type=\"button\" data-gif-action=\"cancel\" data-i18n-tooltip=\"videoGif.cancel\" data-i18n-aria-label=\"videoGif.cancel\">" + createIconMarkup("cancel") + "</button>\n        <div class=\"v2-annotate-divider\"></div>\n        <button class=\"v2-annotate-btn icon-only\" type=\"button\" data-gif-action=\"play\" data-i18n-tooltip=\"videoGif.play\" data-i18n-aria-label=\"videoGif.play\"><span data-gif-play-icon>" + createIconMarkup("play") + "</span><span data-gif-pause-icon hidden>" + createIconMarkup("pause") + "</span></button>\n        <button class=\"v2-annotate-btn\" type=\"button\" data-gif-action=\"size\"></button>\n        <button class=\"v2-annotate-btn\" type=\"button\" data-gif-action=\"fps\"></button>\n        <button class=\"v2-annotate-btn\" type=\"button\" data-gif-action=\"quality\"></button>\n        <button class=\"v2-annotate-btn\" type=\"button\" role=\"switch\" aria-checked=\"false\" data-gif-action=\"limit-size\" data-i18n=\"videoGif.limitSize\">限制体积 ≤ 1MB（微信表情）</button>\n        <div class=\"v2-annotate-divider\"></div>\n        <button class=\"v2-annotate-btn v2-annotate-save\" type=\"button\" data-gif-action=\"generate\" aria-busy=\"false\" aria-live=\"polite\">\n          " + GIF_ICON_SVG + "\n          <span data-gif-generate-label data-i18n=\"videoGif.generate\">生成 GIF</span>\n        </button>\n      </div>\n    </div>\n  ";
}
const VIDEO_GIF_PREVIEW_TEMPLATE_ID = "videoGifPreview";
const VIDEO_GIF_CONTROLS_TEMPLATE_ID = "videoGifControls";
registerStaticInnerHTML(VIDEO_GIF_PREVIEW_TEMPLATE_ID, createPreviewMarkup());
registerStaticInnerHTML(VIDEO_GIF_CONTROLS_TEMPLATE_ID, createControlsMarkup());
const VideoGifController = {
  active: false,
  nodeId: "",
  limitSize: false,
  sourceUrl: "",
  sourceLocalPath: "",
  ensureLocalSource: null,
  wrapperEl: null,
  mediaCardEl: null,
  previewEl: null,
  barEl: null,
  canvasEl: null,
  videoEl: null,
  loadingEl: null,
  toolbarEl: null,
  trackEl: null,
  selectionEl: null,
  leftHandleEl: null,
  rightHandleEl: null,
  playheadEl: null,
  timelineLabelEl: null,
  thumbEls: null,
  rangeLabelEl: null,
  outputLabelEl: null,
  playButtonEl: null,
  sizeButtonEl: null,
  fpsButtonEl: null,
  qualityButtonEl: null,
  limitSizeButtonEl: null,
  generateButtonEl: null,
  durationSec: 0,
  startSec: 0,
  endSec: 0,
  sourceWidth: 0,
  sourceHeight: 0,
  sizeIndex: 0,
  fpsIndex: 0,
  qualityIndex: 1,
  _preferences: null,
  taskId: "",
  _raf: 0,
  _lastDrawAt: 0,
  _drawDirty: true,
  _sessionToken: 0,
  _exportToken: 0,
  _busy: false,
  _unsubscribeNode: null,
  _unsubscribeTask: null,
  _onKeyDown: null,
  _onResize: null,
  _retryRaf: 0,
  _retryCount: 0,
  _thumbToken: 0,
  _timelineDragMode: null,
  _timelineDragSnapshot: null,
  _onTimelinePointerMove: null,
  _onTimelinePointerUp: null,
  _hiddenEls: null,
  _boundEvents: [],
  init({
    nodeId: _0x36bbfd,
    sourceUrl = "",
    sourceLocalPath = "",
    ensureLocalSource = null
  } = {}) {
    const _0x3e53f1 = String(_0x36bbfd || "").trim();
    const _0x430fbd = AppStoreDefault.getStateRaw().nodes?.[_0x3e53f1];
    if (!_0x3e53f1 || !_0x430fbd) {
      return false;
    }
    const mainVideoItem = getMainVideoItem(_0x430fbd);
    const _0x253c1f = String(sourceUrl || mainVideoItem?.videoUrl || mainVideoItem?.src || _0x430fbd.videoUrl || _0x430fbd.src || "").trim();
    const _0x47f14b = String(sourceLocalPath || mainVideoItem?.localPath || _0x430fbd.localPath || "").trim();
    if (!_0x253c1f && !_0x47f14b) {
      window.showToast?.(videoGifText("errors.noSource"), "warn");
      return false;
    }
    if (this.active) {
      this.exit({
        silent: true
      });
    }
    this.active = true;
    this.nodeId = _0x3e53f1;
    this.sourceUrl = _0x253c1f || localPathToUrl(_0x47f14b);
    this.sourceLocalPath = _0x47f14b;
    this.ensureLocalSource = typeof ensureLocalSource === "function" ? ensureLocalSource : null;
    this._restorePreferences();
    this.durationSec = 0;
    this.startSec = 0;
    this.endSec = 0;
    this.sourceWidth = 0;
    this.sourceHeight = 0;
    this.taskId = "";
    this._busy = false;
    this._drawDirty = true;
    ++this._sessionToken;
    this._retryCount = 0;
    this._unsubscribeNode = AppStoreDefault.subscribeSelector(_0x378742 => Boolean(_0x378742.nodes?.[_0x3e53f1]), _0x52a3f7 => {
      if (!_0x52a3f7 && this.active && this.nodeId === _0x3e53f1) {
        this.exit({
          silent: true
        });
      }
    });
    this._mountWhenReady();
    return true;
  },
  _mountWhenReady() {
    const nodeId = this.nodeId;
    const _0x5ada3e = () => {
      if (!this.active || this.nodeId !== nodeId) {
        return;
      }
      const elementById = document.getElementById(nodeId);
      if (!elementById) {
        this._retryCount += 1;
        if (this._retryCount > 10) {
          this.exit({
            silent: true
          });
          return;
        }
        this._retryRaf = requestAnimationFrame(_0x5ada3e);
        return;
      }
      this.wrapperEl = elementById;
      this._applyFrozenUI(true);
      this._applyDimMode(true);
      this._createUI();
      this._bindEvents();
      this._startRenderLoop();
      this._attachSource(this._sessionToken);
    };
    this._retryRaf = requestAnimationFrame(_0x5ada3e);
  },
  _restorePreferences(_0x1aa538) {
    let _preferences = this._preferences;
    if (!_preferences) {
      try {
        _preferences = JSON.parse((_0x1aa538 || globalThis.localStorage)?.getItem(GIF_PREFERENCES_STORAGE_KEY) || "null");
      } catch {}
    }
    const _0x5ebdbf = VIDEO_GIF_SETTINGS.sizes.indexOf(_preferences?.size);
    const _0x5758a5 = VIDEO_GIF_SETTINGS.fpsOptions.indexOf(_preferences?.fps);
    const _0x1a82dc = QUALITY_OPTIONS.indexOf(_preferences?.quality);
    this.sizeIndex = _0x5ebdbf >= 0 ? _0x5ebdbf : VIDEO_GIF_SETTINGS.defaultSizeIndex;
    this.fpsIndex = _0x5758a5 >= 0 ? _0x5758a5 : VIDEO_GIF_SETTINGS.defaultFpsIndex;
    this.qualityIndex = _0x1a82dc >= 0 ? _0x1a82dc : 1;
    this.limitSize = _preferences?.limitSize === true;
  },
  _savePreferences(_0x282be3) {
    this._preferences = {
      size: VIDEO_GIF_SETTINGS.sizes[this.sizeIndex],
      fps: VIDEO_GIF_SETTINGS.fpsOptions[this.fpsIndex],
      quality: QUALITY_OPTIONS[this.qualityIndex],
      limitSize: this.limitSize
    };
    try {
      (_0x282be3 || globalThis.localStorage)?.setItem(GIF_PREFERENCES_STORAGE_KEY, JSON.stringify(this._preferences));
    } catch {}
  },
  _applyDimMode(_0x147139) {
    const elementById = document.getElementById("v2-wrap");
    elementById?.classList.toggle("is-video-gif-mode", _0x147139);
    this.wrapperEl?.classList.toggle("is-video-gif-target", _0x147139);
  },
  _applyFrozenUI(_0x4d3467) {
    if (!this.wrapperEl) {
      return;
    }
    this.wrapperEl.classList.toggle("is-video-gif-editing", _0x4d3467);
    if (_0x4d3467) {
      if (Array.isArray(this._hiddenEls) && this._hiddenEls.length) {
        return;
      }
      const _0x1d2e8b = [];
      for (const _0x2d71ae of [".video-controls", ".video-mute-btn", ".node-upload-hint", ".video-center-indicator", ".gen-video-center-indicator", ".multi-toggle-btn"]) {
        this.wrapperEl.querySelectorAll(_0x2d71ae).forEach(_0x53a015 => {
          _0x1d2e8b.push({
            element: _0x53a015,
            display: _0x53a015.style.display
          });
          _0x53a015.style.display = "none";
        });
      }
      this._hiddenEls = _0x1d2e8b;
      return;
    }
    for (const {
      element: element,
      display: display
    } of this._hiddenEls || []) {
      if (element?.isConnected) {
        element.style.display = display || "";
      }
    }
    this._hiddenEls = null;
  },
  _getVideoEl() {
    return resolveNodeVideoElement(this.wrapperEl, AppStoreDefault.getStateRaw().nodes?.[this.nodeId]?.mainVideoIndex);
  },
  _createUI() {
    if (!this.wrapperEl) {
      return;
    }
    this.wrapperEl.querySelectorAll(".v2-video-gifbar").forEach(_0x175605 => _0x175605.remove());
    this.wrapperEl.querySelectorAll(".v2-gif-node-preview").forEach(_0x16d5d3 => _0x16d5d3.remove());
    this.videoEl = this._getVideoEl();
    this.mediaCardEl = this.videoEl?.closest(".video-card, .media-card, .node-card") || this.wrapperEl.querySelector(".video-card, .media-card, .node-card") || this.wrapperEl;
    const element = document.createElement("div");
    setStaticInnerHTML(element, VIDEO_GIF_PREVIEW_TEMPLATE_ID);
    this.previewEl = element.firstElementChild;
    this.mediaCardEl.appendChild(this.previewEl);
    const element2 = document.createElement("div");
    setStaticInnerHTML(element2, VIDEO_GIF_CONTROLS_TEMPLATE_ID);
    this.barEl = element2.firstElementChild;
    this.wrapperEl.appendChild(this.barEl);
    applyI18n(this.previewEl);
    applyI18n(this.barEl);
    this.barEl.setAttribute("aria-label", videoGifText("choosePreset"));
    this.canvasEl = this.previewEl.querySelector("[data-gif-canvas]");
    this.loadingEl = this.previewEl.querySelector("[data-gif-loading]");
    this.toolbarEl = this.barEl.querySelector("[data-gif-toolbar]");
    this.rangeLabelEl = this.barEl.querySelector("[data-gif-range-label]");
    this.outputLabelEl = this.barEl.querySelector("[data-gif-output-label]");
    const videoRangeTimelineView = createVideoRangeTimelineView({
      documentRef: document
    });
    this.barEl.querySelector("[data-gif-timeline-host]")?.appendChild(videoRangeTimelineView.trackEl);
    this.trackEl = videoRangeTimelineView.trackEl;
    this.trackEl.tabIndex = -1;
    this.selectionEl = videoRangeTimelineView.selectionEl;
    this.leftHandleEl = videoRangeTimelineView.leftHandleEl;
    this.rightHandleEl = videoRangeTimelineView.rightHandleEl;
    this.playheadEl = videoRangeTimelineView.playheadEl;
    this.timelineLabelEl = videoRangeTimelineView.labelEl;
    this.thumbEls = videoRangeTimelineView.thumbEls;
    this.playButtonEl = this.barEl.querySelector("[data-gif-action=\"play\"]");
    this.sizeButtonEl = this.barEl.querySelector("[data-gif-action=\"size\"]");
    this.fpsButtonEl = this.barEl.querySelector("[data-gif-action=\"fps\"]");
    this.qualityButtonEl = this.barEl.querySelector("[data-gif-action=\"quality\"]");
    this.limitSizeButtonEl = this.barEl.querySelector("[data-gif-action=\"limit-size\"]");
    this.generateButtonEl = this.barEl.querySelector("[data-gif-action=\"generate\"]");
    this._updateControls();
    this._updateBarViewportOffset();
    this._renderTimelineThumbnails(this._sessionToken);
  },
  _listen(_0x407c3f, _0x79f6a3, _0x322080, _0x3d425b) {
    _0x407c3f?.addEventListener?.(_0x79f6a3, _0x322080, _0x3d425b);
    this._boundEvents.push(() => _0x407c3f?.removeEventListener?.(_0x79f6a3, _0x322080, _0x3d425b));
  },
  _bindEvents() {
    this._listen(this.barEl, "pointerdown", event_50e8b2 => event_50e8b2.stopPropagation());
    this._listen(this.barEl, "dblclick", event_310770 => {
      event_310770.preventDefault();
      event_310770.stopPropagation();
    });
    this._listen(this.barEl?.querySelector("[data-gif-action=\"cancel\"]"), "click", () => this.exit());
    this._listen(this.playButtonEl, "click", () => void this._togglePlayback());
    this._listen(this.sizeButtonEl, "click", () => {
      const sizes = VIDEO_GIF_SETTINGS.sizes;
      this.sizeIndex = (this.sizeIndex + 1) % sizes.length;
      this._savePreferences();
      this._resizeCanvas();
      this._updateControls();
    });
    this._listen(this.fpsButtonEl, "click", () => {
      const fpsOptions = VIDEO_GIF_SETTINGS.fpsOptions;
      this.fpsIndex = (this.fpsIndex + 1) % fpsOptions.length;
      this._savePreferences();
      this._lastDrawAt = 0;
      this._drawDirty = true;
      this._updateControls();
    });
    this._listen(this.qualityButtonEl, "click", () => {
      this.qualityIndex = (this.qualityIndex + 1) % QUALITY_OPTIONS.length;
      this._savePreferences();
      this._updateControls();
    });
    this._listen(this.limitSizeButtonEl, "click", () => {
      if (this._busy) {
        return;
      }
      this.limitSize = !this.limitSize;
      this._savePreferences();
      this._updateControls();
    });
    this._listen(this.generateButtonEl, "click", () => void this._generate());
    this._bindTimelineEvents();
    this._listen(this.videoEl, "loadedmetadata", () => this._handleMetadata());
    this._listen(this.videoEl, "loadeddata", () => {
      this.loadingEl?.setAttribute("hidden", "");
      this._drawDirty = true;
      this._drawFrame();
    });
    this._listen(this.videoEl, "seeked", () => {
      this._drawDirty = true;
      this._drawFrame();
    });
    this._listen(this.videoEl, "play", () => this._updatePlayButton());
    this._listen(this.videoEl, "pause", () => this._updatePlayButton());
    this._onKeyDown = event => {
      if (!this.active || event.isComposing) {
        return;
      }
      const _0x243a9c = String(event.target?.tagName || "").toLowerCase();
      const isContentEditable = _0x243a9c === "button" || _0x243a9c === "input" || _0x243a9c === "select" || _0x243a9c === "textarea" || _0x243a9c === "a" || event.target?.isContentEditable;
      if (event.key === "Escape") {
        event.preventDefault();
        this.exit();
      } else if ((event.key === " " || event.code === "Space") && !isContentEditable) {
        event.preventDefault();
        event.stopPropagation();
        releaseCanvasPanShortcut();
        if (!event.repeat) {
          this._togglePlayback();
        }
      } else if (event.key === "Enter" && !isContentEditable && !this._busy) {
        event.preventDefault();
        this._generate();
      }
    };
    window.addEventListener("keydown", this._onKeyDown, true);
    this._onResize = () => this._updatePreviewLayout();
    window.addEventListener("resize", this._onResize, true);
  },
  async _attachSource(_0x274f73) {
    const videoEl = this.videoEl;
    const sourceUrl = this.sourceUrl || localPathToUrl(this.sourceLocalPath);
    if (!videoEl || !sourceUrl) {
      return;
    }
    try {
      const _0x4cc803 = String(videoEl.currentSrc || videoEl.getAttribute("src") || "").trim();
      if (!_0x4cc803) {
        await attachDesktopMediaPlaybackSource(videoEl, sourceUrl, {
          preload: "auto",
          shouldAssign: () => this.active && this._sessionToken === _0x274f73
        });
      }
      if (!this.active || this._sessionToken !== _0x274f73) {
        return;
      }
      if (videoEl.readyState >= 1) {
        this._handleMetadata();
      }
    } catch (error_3c17a7) {
      if (!this.active || this._sessionToken !== _0x274f73) {
        return;
      }
      this.loadingEl?.setAttribute("hidden", "");
      window.showToast?.(videoGifText("errors.previewFailed", {
        error: error_3c17a7 instanceof Error ? error_3c17a7.message : String(error_3c17a7 || "")
      }), "error");
      this.exit({
        silent: true
      });
    }
  },
  _handleMetadata() {
    if (!this.active || !this.videoEl) {
      return;
    }
    const _0x3bb204 = Number(this.videoEl.duration) || 0;
    if (!(_0x3bb204 > 0)) {
      return;
    }
    if (this.durationSec > 0) {
      return;
    }
    this.durationSec = _0x3bb204;
    this.sourceWidth = Number(this.videoEl.videoWidth) || 0;
    this.sourceHeight = Number(this.videoEl.videoHeight) || 0;
    this.startSec = 0;
    this.endSec = Math.min(_0x3bb204, VIDEO_GIF_SETTINGS.defaultDurationSec);
    this._resizeCanvas();
    this._updateControls();
    this.loadingEl?.setAttribute("hidden", "");
    try {
      this.videoEl.currentTime = 0;
    } catch {}
    this._drawDirty = true;
  },
  _getSettings() {
    const _0x406acc = VIDEO_GIF_SETTINGS;
    const _0x4bd7ab = _0x406acc.sizes[this.sizeIndex] || _0x406acc.sizes[0];
    const videoGifOutputSize = resolveVideoGifOutputSize({
      size: _0x4bd7ab,
      sourceWidth: this.sourceWidth,
      sourceHeight: this.sourceHeight
    });
    return {
      preset: this.limitSize ? "wechat" : "hd",
      size: _0x4bd7ab,
      width: videoGifOutputSize.width,
      height: videoGifOutputSize.height,
      sourceWidth: this.sourceWidth,
      sourceHeight: this.sourceHeight,
      fps: _0x406acc.fpsOptions[this.fpsIndex] || _0x406acc.fpsOptions[0],
      quality: QUALITY_OPTIONS[this.qualityIndex] || "balanced",
      targetBytes: this.limitSize ? _0x406acc.targetBytes : 0,
      start: this.startSec,
      end: this.endSec
    };
  },
  _resizeCanvas() {
    const _0x37a83b = this._getSettings();
    if (!this.canvasEl) {
      return;
    }
    if (this.canvasEl.width !== _0x37a83b.width) {
      this.canvasEl.width = _0x37a83b.width;
    }
    if (this.canvasEl.height !== _0x37a83b.height) {
      this.canvasEl.height = _0x37a83b.height;
    }
    this.canvasEl.style.aspectRatio = _0x37a83b.width + " / " + _0x37a83b.height;
    this._drawDirty = true;
    this._updatePreviewLayout();
    this._drawFrame();
  },
  _updatePreviewLayout() {
    if (!this.canvasEl || !this.mediaCardEl) {
      return;
    }
    const _0x2d1a87 = this._getSettings();
    const _0x2325ca = Math.max(1, this.mediaCardEl.clientWidth || 1);
    const _0x5aadae = Math.max(1, this.mediaCardEl.clientHeight || 1);
    const _0x178189 = Math.min(_0x2325ca / _0x2d1a87.width, _0x5aadae / _0x2d1a87.height);
    this.canvasEl.style.width = Math.max(1, Math.round(_0x2d1a87.width * _0x178189)) + "px";
    this.canvasEl.style.height = Math.max(1, Math.round(_0x2d1a87.height * _0x178189)) + "px";
    this._updateBarViewportOffset();
  },
  _updateBarViewportOffset() {
    if (!this.barEl) {
      return;
    }
    this.barEl.style.left = "";
    const boundingClientRect = this.barEl.getBoundingClientRect();
    const _0x3eae1c = Math.max(0, Number(window.innerWidth) || 0);
    if (!(boundingClientRect.width > 0) || !(_0x3eae1c > 0)) {
      return;
    }
    const _0x531581 = Math.min(GIF_EDITOR_VIEWPORT_MARGIN_PX, Math.max(0, (_0x3eae1c - boundingClientRect.width) / 2));
    let _0x5eae04 = 0;
    if (boundingClientRect.left < _0x531581) {
      _0x5eae04 = _0x531581 - boundingClientRect.left;
    } else if (boundingClientRect.right > _0x3eae1c - _0x531581) {
      _0x5eae04 = _0x3eae1c - _0x531581 - boundingClientRect.right;
    }
    if (Math.abs(_0x5eae04) < 0.5) {
      return;
    }
    const _0x3c07ec = Math.max(0.0001, Number(AppStoreDefault.getStateRaw().viewport?.zoom) || 1);
    this.barEl.style.left = "calc(50% + " + _0x5eae04 / _0x3c07ec + "px)";
  },
  async _renderTimelineThumbnails(_0x472259) {
    const _0x1b3671 = ++this._thumbToken;
    const _0x584777 = Array.isArray(this.thumbEls) ? this.thumbEls : [];
    if (!_0x584777.length) {
      return;
    }
    const _0xfcefe = AppStoreDefault.getStateRaw().nodes?.[this.nodeId] || {};
    const _0x68862a = await renderVideoTimelineThumbnails({
      src: this.sourceUrl || localPathToUrl(this.sourceLocalPath),
      posterUrl: String(this.videoEl?.poster || "").trim() || resolveCanvasVideoPosterUrl(getMainVideoItem(_0xfcefe) || _0xfcefe) || resolveCanvasVideoPosterUrl(_0xfcefe),
      thumbs: _0x584777,
      isCurrent: () => this.active && this._sessionToken === _0x472259 && this._thumbToken === _0x1b3671
    });
    if (!this.active || this._sessionToken !== _0x472259 || this._thumbToken !== _0x1b3671) {
      return;
    }
    if (this.trackEl?.dataset) {
      this.trackEl.dataset.thumbnailState = _0x68862a.source;
    }
  },
  _bindTimelineEvents() {
    this._listen(this.trackEl, "pointermove", event_51102b => {
      if (this._timelineDragMode || this._busy || !this.selectionEl) {
        return;
      }
      const boundingClientRect = this.selectionEl.getBoundingClientRect();
      const _0x1cb9be = Math.abs(event_51102b.clientX - boundingClientRect.left) < 20;
      const _0x28a15e = Math.abs(event_51102b.clientX - boundingClientRect.right) < 20;
      this.leftHandleEl?.classList.toggle("hover-active", _0x1cb9be);
      this.rightHandleEl?.classList.toggle("hover-active", _0x28a15e);
      this.selectionEl.style.cursor = _0x1cb9be || _0x28a15e ? "var(--resize-ew-cursor)" : "var(--grab-cursor)";
    });
    this._listen(this.trackEl, "pointerleave", () => {
      if (this._timelineDragMode) {
        return;
      }
      this.leftHandleEl?.classList.remove("hover-active");
      this.rightHandleEl?.classList.remove("hover-active");
      if (this.selectionEl) {
        this.selectionEl.style.cursor = "";
      }
    });
    this._listen(this.trackEl, "pointerdown", event => {
      if (this._busy || !(this.durationSec > 0) || !this.selectionEl) {
        return;
      }
      this.trackEl.focus({
        preventScroll: true
      });
      const boundingClientRect = this.trackEl.getBoundingClientRect();
      const boundingClientRect2 = this.selectionEl.getBoundingClientRect();
      if (!boundingClientRect.width) {
        return;
      }
      const _0x3adec3 = Math.abs(event.clientX - boundingClientRect2.left) < 20;
      const _0x59c2db = Math.abs(event.clientX - boundingClientRect2.right) < 20;
      const _0x4b4b92 = event.clientX >= boundingClientRect2.left && event.clientX <= boundingClientRect2.right;
      this._timelineDragMode = _0x3adec3 ? "left" : _0x59c2db ? "right" : _0x4b4b92 ? "move" : "scrub";
      this._timelineDragSnapshot = {
        clientX: Number(event.clientX) || 0,
        startSec: this.startSec,
        endSec: this.endSec
      };
      this.leftHandleEl?.classList.toggle("hover-active", this._timelineDragMode === "left");
      this.rightHandleEl?.classList.toggle("hover-active", this._timelineDragMode === "right");
      event.preventDefault();
      event.stopPropagation();
      const _0x1cd81a = Number(event.clientX) || 0;
      let _0x30bb57 = false;
      if (this._timelineDragMode === "scrub") {
        this._seekTimelineAtClientX(event.clientX);
      } else if (this._timelineDragMode !== "move") {
        this._updateTimelineRangeAtClientX(event.clientX);
      }
      this._removeTimelineDragListeners();
      this._onTimelinePointerMove = event2 => {
        if (!this.active || !this._timelineDragMode) {
          return;
        }
        event2.preventDefault();
        event2.stopPropagation();
        if (this._timelineDragMode === "scrub") {
          this._seekTimelineAtClientX(event2.clientX);
        } else {
          if (this._timelineDragMode === "move") {
            if (!_0x30bb57 && Math.abs(event2.clientX - _0x1cd81a) <= 2) {
              return;
            }
            _0x30bb57 = true;
          }
          this._updateTimelineRangeAtClientX(event2.clientX);
        }
      };
      this._onTimelinePointerUp = event2 => {
        event2.preventDefault();
        event2.stopPropagation();
        const _0x579d9f = this._timelineDragMode === "move" && !_0x30bb57;
        const _0xbc3c53 = Number.isFinite(Number(event2.clientX)) ? Number(event2.clientX) : _0x1cd81a;
        this._finishTimelineDrag();
        if (_0x579d9f) {
          this._seekTimelineAtClientX(_0xbc3c53);
        }
      };
      window.addEventListener("pointermove", this._onTimelinePointerMove, true);
      window.addEventListener("pointerup", this._onTimelinePointerUp, true);
    });
  },
  _removeTimelineDragListeners() {
    if (this._onTimelinePointerMove) {
      window.removeEventListener("pointermove", this._onTimelinePointerMove, true);
    }
    if (this._onTimelinePointerUp) {
      window.removeEventListener("pointerup", this._onTimelinePointerUp, true);
    }
    this._onTimelinePointerMove = null;
    this._onTimelinePointerUp = null;
  },
  _finishTimelineDrag() {
    this._removeTimelineDragListeners();
    this._timelineDragMode = null;
    this._timelineDragSnapshot = null;
    this.leftHandleEl?.classList.remove("hover-active");
    this.rightHandleEl?.classList.remove("hover-active");
    if (this.selectionEl) {
      this.selectionEl.style.cursor = "";
    }
  },
  _seekTimelineAtClientX(_0x2a8fc8) {
    if (!this.trackEl || !(this.durationSec > 0) || !this.videoEl) {
      return;
    }
    const boundingClientRect = this.trackEl.getBoundingClientRect();
    if (!boundingClientRect.width) {
      return;
    }
    const _0x42377f = clamp((_0x2a8fc8 - boundingClientRect.left) / boundingClientRect.width, 0, 1);
    const _0x3a76db = Math.min(Math.max(0, this.durationSec - 0.001), _0x42377f * this.durationSec);
    try {
      this.videoEl.pause();
      this.videoEl.currentTime = _0x3a76db;
    } catch {}
    this._drawDirty = true;
    this._renderTimeline();
  },
  _updateTimelineRangeAtClientX(_0x20b3d9) {
    if (!this.trackEl || !(this.durationSec > 0)) {
      return;
    }
    const boundingClientRect = this.trackEl.getBoundingClientRect();
    const _timelineDragSnapshot = this._timelineDragSnapshot;
    if (!boundingClientRect.width || !_timelineDragSnapshot) {
      return;
    }
    const _0x3ed06d = Math.min(GIF_EDITOR_MIN_RANGE_SEC, this.durationSec);
    const _0x138852 = clamp((_0x20b3d9 - boundingClientRect.left) / boundingClientRect.width, 0, 1);
    const _0x40617 = _0x138852 * this.durationSec;
    if (this._timelineDragMode === "left") {
      this.startSec = roundTime(clamp(_0x40617, 0, Math.max(0, this.endSec - _0x3ed06d)));
    } else if (this._timelineDragMode === "right") {
      this.endSec = roundTime(clamp(_0x40617, this.startSec + _0x3ed06d, this.durationSec));
    } else if (this._timelineDragMode === "move") {
      const _0x3b1fc1 = _timelineDragSnapshot.endSec - _timelineDragSnapshot.startSec;
      const _0x363c2f = (Number(_0x20b3d9) - _timelineDragSnapshot.clientX) / boundingClientRect.width * this.durationSec;
      this.startSec = roundTime(clamp(_timelineDragSnapshot.startSec + _0x363c2f, 0, Math.max(0, this.durationSec - _0x3b1fc1)));
      this.endSec = roundTime(this.startSec + _0x3b1fc1);
    }
    try {
      this.videoEl?.pause?.();
      if (this.videoEl) {
        this.videoEl.currentTime = this._timelineDragMode === "right" ? Math.max(this.startSec, this.endSec - 0.04) : this.startSec;
      }
    } catch {}
    this._drawDirty = true;
    this._updateControls();
  },
  _renderTimeline() {
    if (!this.trackEl || !this.selectionEl || !this.leftHandleEl || !this.rightHandleEl) {
      return;
    }
    const durationSec = this.durationSec;
    const isFinite = Number.isFinite(durationSec) && durationSec > 0;
    const _0x5e412c = isFinite ? clamp(this.startSec, 0, durationSec) : 0;
    const _0x234fce = isFinite ? clamp(this.endSec, _0x5e412c, durationSec) : 0;
    const _0x9d54c9 = Math.max(0, _0x234fce - _0x5e412c);
    const _0x388e19 = isFinite ? _0x5e412c / durationSec * 100 : 0;
    const _0x317dc5 = isFinite ? _0x9d54c9 / durationSec * 100 : 0;
    this.selectionEl.style.left = _0x388e19 + "%";
    this.selectionEl.style.width = _0x317dc5 + "%";
    this.leftHandleEl.style.left = _0x388e19 + "%";
    this.rightHandleEl.style.left = _0x388e19 + _0x317dc5 + "%";
    if (this.timelineLabelEl) {
      this.timelineLabelEl.textContent = isFinite ? _0x9d54c9.toFixed(2) + "s" : videoGifText("loadingPreview");
      this.timelineLabelEl.style.left = _0x388e19 + _0x317dc5 / 2 + "%";
    }
    this._renderTimelinePlayhead();
  },
  _renderTimelinePlayhead() {
    if (!this.playheadEl || !this.videoEl || !(this.durationSec > 0)) {
      if (this.playheadEl) {
        this.playheadEl.style.display = "none";
      }
      return;
    }
    const _0x57cb60 = clamp((Number(this.videoEl.currentTime) || 0) / this.durationSec, 0, 1);
    this.playheadEl.style.display = "block";
    this.playheadEl.style.left = _0x57cb60 * 100 + "%";
  },
  async _togglePlayback() {
    const videoEl = this.videoEl;
    if (!this.active || !videoEl || !(this.durationSec > 0)) {
      return;
    }
    if (!videoEl.paused) {
      videoEl.pause();
      return;
    }
    if (videoEl.currentTime < this.startSec || videoEl.currentTime >= this.endSec - 0.02) {
      videoEl.currentTime = this.startSec;
    }
    await playVideoWithRecovery(videoEl, {
      label: "video-gif:" + this.nodeId,
      sourceUrl: this.sourceUrl
    });
  },
  _updatePlayButton() {
    if (!this.playButtonEl || !this.videoEl) {
      return;
    }
    const _0x235732 = !this.videoEl.paused;
    const _0xfe5625 = this.playButtonEl.querySelector("[data-gif-play-icon]");
    const _0x45e783 = this.playButtonEl.querySelector("[data-gif-pause-icon]");
    if (_0xfe5625) {
      _0xfe5625.hidden = _0x235732;
    }
    if (_0x45e783) {
      _0x45e783.hidden = !_0x235732;
    }
    const _0x5998b4 = videoGifText(_0x235732 ? "pause" : "play");
    this.playButtonEl.dataset.tooltip = _0x5998b4;
    this.playButtonEl.setAttribute("aria-label", _0x5998b4);
    this.playButtonEl.classList.toggle("active", _0x235732);
  },
  _startRenderLoop() {
    if (this._raf) {
      cancelAnimationFrame(this._raf);
    }
    const _0x330861 = _0x5e9f7f => {
      if (!this.active) {
        return;
      }
      const _0x17f8fc = this._getSettings();
      const _0x40de2d = 1000 / Math.max(1, _0x17f8fc.fps);
      const videoEl = this.videoEl;
      if (videoEl && !videoEl.paused && videoEl.currentTime >= this.endSec - 0.015) {
        try {
          videoEl.currentTime = this.startSec;
        } catch {}
      }
      this._renderTimelinePlayhead();
      if (this._drawDirty || _0x5e9f7f - this._lastDrawAt >= _0x40de2d) {
        this._drawFrame();
        this._lastDrawAt = _0x5e9f7f;
      }
      this._raf = requestAnimationFrame(_0x330861);
    };
    this._raf = requestAnimationFrame(_0x330861);
  },
  _drawFrame() {
    const canvasEl = this.canvasEl;
    const videoEl = this.videoEl;
    if (!canvasEl || !videoEl || videoEl.readyState < 2 || !videoEl.videoWidth || !videoEl.videoHeight) {
      return;
    }
    const context = canvasEl.getContext("2d");
    if (!context) {
      return;
    }
    const _0x823978 = this._getSettings();
    const videoGifDrawRect = resolveVideoGifDrawRect({
      sourceWidth: videoEl.videoWidth,
      sourceHeight: videoEl.videoHeight,
      targetWidth: _0x823978.width,
      targetHeight: _0x823978.height,
      fit: "contain"
    });
    context.clearRect(0, 0, _0x823978.width, _0x823978.height);
    context.imageSmoothingEnabled = true;
    context.imageSmoothingQuality = "high";
    context.drawImage(videoEl, videoGifDrawRect.x, videoGifDrawRect.y, videoGifDrawRect.width, videoGifDrawRect.height);
    this._drawDirty = false;
  },
  _updateControls() {
    const _0x198d6d = this._getSettings();
    if (this.sizeButtonEl) {
      this.sizeButtonEl.textContent = videoGifText("longEdge", {
        size: _0x198d6d.size
      });
    }
    if (this.fpsButtonEl) {
      this.fpsButtonEl.textContent = _0x198d6d.fps + " FPS";
    }
    if (this.qualityButtonEl) {
      this.qualityButtonEl.textContent = videoGifText("quality." + _0x198d6d.quality);
    }
    if (this.limitSizeButtonEl) {
      this.limitSizeButtonEl.setAttribute("aria-checked", String(this.limitSize));
      this.limitSizeButtonEl.classList.toggle("active", this.limitSize);
    }
    const _0x1a8608 = Math.max(0, this.endSec - this.startSec);
    if (this.rangeLabelEl) {
      this.rangeLabelEl.textContent = videoGifText("rangeSummary", {
        start: formatTime(this.startSec),
        end: formatTime(this.endSec),
        duration: _0x1a8608.toFixed(1)
      });
    }
    if (this.outputLabelEl) {
      this.outputLabelEl.textContent = _0x198d6d.targetBytes > 0 ? videoGifText("wechatTarget", {
        size: formatVideoGifFileSize(_0x198d6d.targetBytes)
      }) : videoGifText("unlimitedOutput");
    }
    this._renderTimeline();
    this._updatePlayButton();
  },
  _setGenerateButtonLabel(_0x17abb7 = "") {
    if (!this.generateButtonEl) {
      return;
    }
    const _0x29ad70 = String(_0x17abb7 || "").trim() || videoGifText("generate");
    const _0x16dfda = this.generateButtonEl.querySelector("[data-gif-generate-label]");
    if (_0x16dfda) {
      _0x16dfda.textContent = _0x29ad70;
    }
    this.generateButtonEl.setAttribute("aria-label", _0x29ad70);
  },
  _setBusy(_0x267bba, _0x1cfc9f = "") {
    this._busy = _0x267bba === true;
    this.barEl?.setAttribute("aria-busy", String(this._busy));
    if (this.generateButtonEl) {
      this.generateButtonEl.disabled = this._busy;
      this.generateButtonEl.dataset.loading = String(this._busy);
      this.generateButtonEl.setAttribute("aria-busy", String(this._busy));
      this.generateButtonEl.querySelector("svg")?.classList.toggle("v2-spinning", this._busy);
    }
    for (const _0x4d0f5e of [this.sizeButtonEl, this.fpsButtonEl, this.qualityButtonEl, this.limitSizeButtonEl]) {
      if (_0x4d0f5e) {
        _0x4d0f5e.disabled = this._busy;
      }
    }
    this.trackEl?.setAttribute("aria-disabled", String(this._busy));
    this._setGenerateButtonLabel(this._busy ? _0x1cfc9f || videoGifText("encoding") : videoGifText("generate"));
  },
  async _resolveLocalSource() {
    if (this.sourceLocalPath) {
      return this.sourceLocalPath;
    }
    if (!this.ensureLocalSource) {
      throw new Error(videoGifText("errors.localSourceRequired"));
    }
    const _0x5413c9 = String((await this.ensureLocalSource(this.sourceUrl)) || "").trim();
    if (!_0x5413c9) {
      throw new Error(videoGifText("errors.localSourceRequired"));
    }
    this.sourceLocalPath = _0x5413c9;
    return _0x5413c9;
  },
  _subscribeTaskProgress(_0x47995c, _0x5a3ee4) {
    this._unsubscribeTask?.();
    this._unsubscribeTask = desktopBridge.mediaTask.onUpdate(_0x2ab314 => {
      if (!this.active || this._exportToken !== _0x5a3ee4) {
        return;
      }
      if (String(_0x2ab314?.taskId || "") !== _0x47995c) {
        return;
      }
      this._setGenerateButtonLabel(_0x2ab314?.stage === "optimize" ? videoGifText("optimizing") : videoGifText("encoding"));
    });
  },
  async _generate() {
    if (!this.active || this._busy || !(this.endSec > this.startSec)) {
      return;
    }
    const _0xe738f4 = AppStoreDefault.getStateRaw().nodes?.[this.nodeId];
    if (!_0xe738f4) {
      this.exit({
        silent: true
      });
      return;
    }
    const _0x25effe = ++this._exportToken;
    this._setBusy(true, videoGifText("preparing"));
    try {
      const _0x5d4044 = await this._resolveLocalSource();
      if (!this.active || _0x25effe !== this._exportToken) {
        return;
      }
      const _0x43ca3e = this._getSettings();
      const _0x2581f6 = await enqueueElectronMediaTask({
        kind: "videoToGif",
        nodeId: this.nodeId,
        src: _0x5d4044,
        args: _0x43ca3e,
        cancellable: true
      });
      const _0x37a5c1 = String(_0x2581f6?.taskId || "").trim();
      if (!_0x37a5c1) {
        throw new Error(videoGifText("errors.taskUnavailable"));
      }
      this.taskId = _0x37a5c1;
      this._subscribeTaskProgress(_0x37a5c1, _0x25effe);
      const _0x1fc126 = await waitForElectronMediaTask(_0x37a5c1, {
        timeout: 600000,
        diagnosticPayload: {
          kind: "videoToGif",
          nodeId: this.nodeId,
          src: _0x5d4044
        }
      });
      if (!this.active || _0x25effe !== this._exportToken) {
        return;
      }
      await this._createResultNode(_0xe738f4, _0x1fc126);
      const videoGifFileSize = formatVideoGifFileSize(_0x1fc126.fileSize);
      this.exit({
        silent: true,
        keepTask: true
      });
      if (_0x1fc126.targetExceeded) {
        window.showToast?.(videoGifText("completedOverTarget", {
          size: videoGifFileSize
        }), "warn");
      } else {
        window.showToast?.(videoGifText("completed", {
          size: videoGifFileSize
        }), "success");
      }
    } catch (error_5d0fb7) {
      if (!this.active || _0x25effe !== this._exportToken) {
        return;
      }
      const _0x21ae38 = error_5d0fb7 instanceof Error ? error_5d0fb7.message : String(error_5d0fb7 || "");
      this.taskId = "";
      this._unsubscribeTask?.();
      this._unsubscribeTask = null;
      this._setBusy(false);
      this._updateControls();
      window.showToast?.(videoGifText("errors.generateFailed", {
        error: _0x21ae38
      }), "error");
    }
  },
  async _createResultNode(_0x49e34a, _0x52392a = {}) {
    const resultLocalPath = pickResultLocalPath(_0x52392a);
    if (!resultLocalPath) {
      throw new Error(videoGifText("errors.incompleteResult"));
    }
    const _0x21be57 = Math.max(1, Number(_0x52392a.imageWidth) || 1);
    const _0x1646c9 = Math.max(1, Number(_0x52392a.imageHeight) || 1);
    const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(_0x21be57, _0x1646c9);
    const _0x1ec179 = calcSafeSpawnPosNearNode(AppStoreDefault.getStateRaw().nodes, _0x49e34a, autoMediaSizeByShortSide.width, autoMediaSizeByShortSide.height);
    const resultFilename = getResultFilename(_0x52392a);
    const canvasLocalImageFields = buildCanvasLocalImageFields({
      ..._0x52392a,
      localPath: resultLocalPath,
      originalLocalPath: resultLocalPath,
      imageUrl: _0x52392a.url || localPathToUrl(resultLocalPath),
      sourceUrl: _0x52392a.url || localPathToUrl(resultLocalPath),
      fileName: resultFilename
    }, {
      includeSrc: true
    });
    const id = generateId("source-image-gif");
    AppStoreDefault.addNode(buildSourceMediaNodePayload({
      id: id,
      type: "source-image",
      x: _0x1ec179.x,
      y: _0x1ec179.y,
      naturalWidth: _0x21be57,
      naturalHeight: _0x1646c9,
      name: videoGifText("resultName", {
        name: getSourceName(_0x49e34a)
      }),
      ...canvasLocalImageFields,
      src: canvasLocalImageFields.src || _0x52392a.url || localPathToUrl(resultLocalPath),
      localPath: resultLocalPath,
      fileName: resultFilename,
      mimeType: "image/gif",
      gifPreset: _0x52392a.preset || this._getSettings().preset,
      gifFps: Number(_0x52392a.fps) || 0,
      gifMaxColors: Number(_0x52392a.maxColors) || 0,
      gifDuration: Number(_0x52392a.duration) || 0,
      gifFileSize: Number(_0x52392a.fileSize) || 0,
      needsAutoResize: false,
      fixedSize: true
    }));
    AppStoreDefault.setSelectedNodes([id]);
    commit();
    window.v2Renderer?.flushNode?.(id);
    await window._triggerLocalCacheSave?.();
    return id;
  },
  exit({
    silent = false,
    keepTask = false
  } = {}) {
    if (!this.active) {
      return;
    }
    const taskId = this.taskId;
    const _busy = this._busy;
    this.active = false;
    this._sessionToken += 1;
    this._exportToken += 1;
    if (!keepTask && taskId) {
      cancelElectronMediaTask(taskId);
    }
    this.taskId = "";
    this._unsubscribeTask?.();
    this._unsubscribeTask = null;
    this._unsubscribeNode?.();
    this._unsubscribeNode = null;
    this._finishTimelineDrag();
    this._thumbToken += 1;
    for (const _0x3f7b81 of this._boundEvents.splice(0)) {
      _0x3f7b81();
    }
    if (this._onKeyDown) {
      window.removeEventListener("keydown", this._onKeyDown, true);
    }
    if (this._onResize) {
      window.removeEventListener("resize", this._onResize, true);
    }
    this._onKeyDown = null;
    this._onResize = null;
    if (this._raf) {
      cancelAnimationFrame(this._raf);
    }
    this._raf = 0;
    if (this._retryRaf) {
      cancelAnimationFrame(this._retryRaf);
    }
    this._retryRaf = 0;
    try {
      this.videoEl?.pause?.();
    } catch {}
    this.previewEl?.remove();
    this.barEl?.remove();
    this._applyFrozenUI(false);
    this._applyDimMode(false);
    if (!silent && _busy) {
      window.showToast?.(videoGifText("cancelled"), "info");
    }
    this.nodeId = "";
    this.sourceUrl = "";
    this.sourceLocalPath = "";
    this.ensureLocalSource = null;
    this.wrapperEl = null;
    this.mediaCardEl = null;
    this.previewEl = null;
    this.barEl = null;
    this.canvasEl = null;
    this.videoEl = null;
    this.loadingEl = null;
    this.toolbarEl = null;
    this.trackEl = null;
    this.selectionEl = null;
    this.leftHandleEl = null;
    this.rightHandleEl = null;
    this.playheadEl = null;
    this.timelineLabelEl = null;
    this.thumbEls = null;
    this.rangeLabelEl = null;
    this.outputLabelEl = null;
    this.playButtonEl = null;
    this.sizeButtonEl = null;
    this.fpsButtonEl = null;
    this.qualityButtonEl = null;
    this.limitSizeButtonEl = null;
    this.generateButtonEl = null;
    this._busy = false;
  }
};
export default VideoGifController;
