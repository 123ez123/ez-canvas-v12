import AppStoreDefault from "../core/stores/appStore.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { detectScenes } from "../../api/sceneDetectionApi.js";
import { getDisplayModelName, PROVIDERS_META } from "../modules/providers.js";
import { startLoading, stopLoading } from "../modules/loadingOverlay.js";
import { generateId, findAvailablePosition } from "../core/math.js";
import { getNodeSpawnPrefs } from "../modules/nodeSpawn.js";
import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../services/fileService.js";
import { saveTextDownload } from "../services/downloadSaveService.js";
function sceneDetectionText(_0x350aef, _0x4da441 = {}) {
  return t("sceneDetectionNode." + _0x350aef, _0x4da441);
}
const _SCENE_DETECTION_NODE_TEMPLATE = "\n  <div class=\"node-card scene-detection-card\" style=\"width: 100%; height: 100%; padding: 16px; background: var(--white-05); border: 1px solid var(--stroke-08); border-radius: 18px; overflow: hidden; position: relative; display: flex; flex-direction: column; pointer-events: auto;\">\n    <div class=\"scene-detection-header\" style=\"display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;\">\n      <h3 class=\"scene-detection-title\" style=\"margin: 0; font-size: 16px; font-weight: 600; color: var(--text-primary);\"></h3>\n      <button type=\"button\" class=\"detect-btn\" style=\"background: var(--blue); color: white; border: none; border-radius: 8px; padding: 6px 12px; font-size: 12px; cursor: var(--link-cursor);\">\n      </button>\n    </div>\n    \n    <div class=\"scene-detection-input\" style=\"margin-bottom: 16px;\">\n      <div class=\"input-label scene-video-source-label\" style=\"font-size: 12px; color: var(--text-muted); margin-bottom: 8px;\"></div>\n      <div class=\"ref-bar\" style=\"border: 1px dashed var(--stroke-20); border-radius: 8px; padding: 12px; display: flex; align-items: center; justify-content: center; min-height: 60px;\">\n        <div class=\"ref-placeholder\" style=\"color: var(--text-muted); font-size: 12px;\"></div>\n      </div>\n    </div>\n    \n    <div class=\"scene-detection-settings\" style=\"margin-bottom: 16px;\">\n      <div class=\"input-label scene-sensitivity-label\" style=\"font-size: 12px; color: var(--text-muted); margin-bottom: 8px;\"></div>\n      <input type=\"range\" class=\"sensitivity-slider\" min=\"0.1\" max=\"1\" step=\"0.1\" value=\"0.5\" style=\"width: 100%; accent-color: var(--blue);\">\n      <div style=\"display: flex; justify-content: space-between; font-size: 11px; color: var(--text-secondary); margin-top: 4px;\">\n        <span class=\"scene-sensitivity-low\"></span>\n        <span class=\"scene-sensitivity-high\"></span>\n      </div>\n    </div>\n    \n    <div class=\"scene-detection-results\" style=\"flex: 1; border: 1px solid var(--stroke-10); border-radius: 8px; padding: 12px; overflow-y: auto; margin-bottom: 16px;\">\n      <div class=\"results-placeholder\" style=\"color: var(--text-muted); font-size: 12px; text-align: center; padding: 20px 0;\">\n      </div>\n      <div class=\"scene-list\" style=\"display: none;\">\n        <div class=\"scene-count\" style=\"font-size: 12px; font-weight: 600; margin-bottom: 8px;\"><span class=\"scene-count-prefix\"></span> <span class=\"count\">0</span> <span class=\"scene-count-suffix\"></span></div>\n        <div class=\"scene-timeline\" style=\"position: relative; height: 40px; background: var(--white-10); border-radius: 4px; margin-bottom: 12px;\">\n          <div class=\"timeline-markers\" style=\"position: absolute; top: 0; left: 0; right: 0; height: 100%; display: flex; align-items: center;\"></div>\n        </div>\n        <div class=\"scene-items\" style=\"display: flex; flex-direction: column; gap: 8px;\"></div>\n      </div>\n    </div>\n    \n    <div class=\"scene-detection-actions\" style=\"display: flex; gap: 8px;\">\n      <button type=\"button\" class=\"auto-clip-btn\" style=\"flex: 1; background: var(--green); color: white; border: none; border-radius: 8px; padding: 8px 16px; font-size: 12px; cursor: var(--link-cursor); display: none;\">\n      </button>\n      <button type=\"button\" class=\"export-btn\" style=\"flex: 1; background: var(--purple); color: white; border: none; border-radius: 8px; padding: 8px 16px; font-size: 12px; cursor: var(--link-cursor); display: none;\">\n      </button>\n    </div>\n  </div>\n";
export class SceneDetectionNode {
  constructor(_0x217a78) {
    this._data = _0x217a78;
    this.nodeId = _0x217a78.id;
    this.el = document.createElement("div");
    this.el.className = "v2-node-component";
    this._videoSource = null;
    this._detectionResults = null;
    this._isDetecting = false;
    this._sensitivity = 0.5;
    this._unsubscribeLocale = null;
  }
  mount() {
    this._subscribeLocaleChanges();
    const el = this.el;
    el.innerHTML = _SCENE_DETECTION_NODE_TEMPLATE;
    this._card = el.querySelector(".scene-detection-card");
    this._title = el.querySelector(".scene-detection-title");
    this._detectBtn = el.querySelector(".detect-btn");
    this._videoSourceLabel = el.querySelector(".scene-video-source-label");
    this._refBar = el.querySelector(".ref-bar");
    this._refPlaceholder = el.querySelector(".ref-placeholder");
    this._sensitivityLabel = el.querySelector(".scene-sensitivity-label");
    this._sensitivityLow = el.querySelector(".scene-sensitivity-low");
    this._sensitivityHigh = el.querySelector(".scene-sensitivity-high");
    this._sensitivitySlider = el.querySelector(".sensitivity-slider");
    this._resultsContainer = el.querySelector(".scene-detection-results");
    this._resultsPlaceholder = el.querySelector(".results-placeholder");
    this._sceneList = el.querySelector(".scene-list");
    this._sceneCountPrefix = el.querySelector(".scene-count-prefix");
    this._sceneCountSuffix = el.querySelector(".scene-count-suffix");
    this._sceneCount = el.querySelector(".scene-count .count");
    this._timelineMarkers = el.querySelector(".timeline-markers");
    this._sceneItems = el.querySelector(".scene-items");
    this._autoClipBtn = el.querySelector(".auto-clip-btn");
    this._exportBtn = el.querySelector(".export-btn");
    this._detectBtn.addEventListener("click", () => this._startDetection());
    this._sensitivitySlider.addEventListener("input", _0x8ac021 => {
      this._sensitivity = parseFloat(_0x8ac021.target.value);
    });
    this._autoClipBtn.addEventListener("click", () => this._autoClip());
    this._exportBtn.addEventListener("click", () => void this._exportScenes());
    this._syncLocaleTexts();
    this._checkVideoInput();
    return el;
  }
  _checkVideoInput() {
    const incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId) || [];
    if (incomingEdges.length > 0) {
      const _0xbf3c9b = incomingEdges[0];
      const _0x563ede = AppStoreDefault.getState().nodes[_0xbf3c9b.sourceId];
      if (_0x563ede && (_0x563ede.type === "source-video" || _0x563ede.type.includes("video"))) {
        this._videoSource = _0x563ede;
        this._refPlaceholder.textContent = _0x563ede.name || sceneDetectionText("input.videoSource");
        this._refBar.style.borderStyle = "solid";
        this._refBar.style.borderColor = "var(--blue)";
      }
    }
  }
  async _startDetection() {
    if (!this._videoSource) {
      window.showToast(sceneDetectionText("toasts.connectVideoFirst"), "error");
      return;
    }
    if (this._isDetecting) {
      return;
    }
    const src = this._videoSource.src || this._videoSource.videoUrl;
    if (!src) {
      window.showToast(sceneDetectionText("toasts.invalidVideoSource"), "error");
      return;
    }
    this._isDetecting = true;
    startLoading(this._card);
    this._detectBtn.textContent = sceneDetectionText("actions.detecting");
    this._detectBtn.disabled = true;
    try {
      const _0x2bcfad = await detectScenes({
        videoUrl: src,
        provider: "grsai",
        sensitivity: this._sensitivity
      });
      this._detectionResults = _0x2bcfad;
      this._displayResults(_0x2bcfad);
      AppStoreDefault.updateNodeData(this.nodeId, {
        sceneDetectionResults: _0x2bcfad
      });
      window.showToast(sceneDetectionText("toasts.detected", {
        count: _0x2bcfad.sceneCount
      }), "success");
    } catch (error_17c70f) {
      console.error("场景检测失败:", error_17c70f);
      window.showToast(sceneDetectionText("toasts.detectFailed"), "error");
    } finally {
      this._isDetecting = false;
      stopLoading(this._card);
      this._detectBtn.textContent = sceneDetectionText("actions.startDetection");
      this._detectBtn.disabled = false;
    }
  }
  _displayResults(_0x28a5c7) {
    this._resultsPlaceholder.style.display = "none";
    this._sceneList.style.display = "block";
    this._autoClipBtn.style.display = "block";
    this._exportBtn.style.display = "block";
    this._sceneCount.textContent = _0x28a5c7.sceneCount;
    this._timelineMarkers.innerHTML = "";
    const sceneChanges = _0x28a5c7.sceneChanges;
    sceneChanges.forEach((_0x1b07c7, _0x10baf5) => {
      const element = document.createElement("div");
      element.style.position = "absolute";
      element.style.left = _0x1b07c7 / 100 * 100 + "%";
      element.style.width = "2px";
      element.style.height = "100%";
      element.style.background = "var(--red)";
      element.style.cursor = "var(--link-cursor)";
      element.title = sceneDetectionText("timeline.changeAt", {
        time: this._formatTime(_0x1b07c7)
      });
      this._timelineMarkers.appendChild(element);
    });
    this._sceneItems.innerHTML = "";
    let _0x59a4b9 = 0;
    for (let _0x523c1a = 0; _0x523c1a < _0x28a5c7.sceneCount; _0x523c1a++) {
      const _0x5d3e4d = _0x523c1a < _0x28a5c7.sceneChanges.length ? _0x28a5c7.sceneChanges[_0x523c1a] : 100;
      const element = document.createElement("div");
      element.className = "scene-item";
      element.style.display = "flex";
      element.style.justifyContent = "space-between";
      element.style.alignItems = "center";
      element.style.padding = "8px";
      element.style.background = "var(--white-10)";
      element.style.borderRadius = "4px";
      const _0x4e5fe1 = sceneDetectionText("scene.label", {
        index: _0x523c1a + 1
      });
      const _0x2eabcd = sceneDetectionText("actions.clip");
      element.innerHTML = "\n        <div style=\"font-size: 12px;\">" + _0x4e5fe1 + "</div>\n        <div style=\"font-size: 11px; color: var(--text-secondary);\">" + this._formatTime(_0x59a4b9) + " - " + this._formatTime(_0x5d3e4d) + "</div>\n        <button type=\"button\" class=\"clip-btn\" data-index=\"" + _0x523c1a + "\" style=\"background: var(--blue); color: white; border: none; border-radius: 4px; padding: 4px 8px; font-size: 10px; cursor: var(--link-cursor);\">\n          " + _0x2eabcd + "\n        </button>\n      ";
      this._sceneItems.appendChild(element);
      _0x59a4b9 = _0x5d3e4d;
    }
    this._sceneItems.querySelectorAll(".clip-btn").forEach(element_2e57da => {
      element_2e57da.addEventListener("click", _0x764bfc => {
        const int = parseInt(_0x764bfc.target.dataset.index);
        this._clipScene(int);
      });
    });
  }
  _formatTime(_0x585058) {
    const _0xfed9b0 = Math.floor(_0x585058 / 60);
    const _0xbe7e12 = Math.floor(_0x585058 % 60);
    return _0xfed9b0 + ":" + _0xbe7e12.toString().padStart(2, "0");
  }
  _autoClip() {
    if (!this._detectionResults) {
      return;
    }
    const sceneChanges = this._detectionResults.sceneChanges;
    let _0x3e0357 = 0;
    for (let _0x55ee71 = 0; _0x55ee71 < this._detectionResults.sceneCount; _0x55ee71++) {
      const _0x4f639f = _0x55ee71 < sceneChanges.length ? sceneChanges[_0x55ee71] : 100;
      this._createClipNode(_0x3e0357, _0x4f639f, _0x55ee71 + 1);
      _0x3e0357 = _0x4f639f;
    }
    window.showToast(sceneDetectionText("toasts.createdClipNodes", {
      count: this._detectionResults.sceneCount
    }), "success");
  }
  _clipScene(_0x1ed376) {
    if (!this._detectionResults) {
      return;
    }
    const sceneChanges = this._detectionResults.sceneChanges;
    let _0x2a89ea = 0;
    let _0x468238 = 100;
    for (let _0x8dff = 0; _0x8dff <= _0x1ed376; _0x8dff++) {
      if (_0x8dff === _0x1ed376) {
        _0x468238 = _0x8dff < sceneChanges.length ? sceneChanges[_0x8dff] : 100;
        break;
      }
      _0x2a89ea = sceneChanges[_0x8dff];
    }
    this._createClipNode(_0x2a89ea, _0x468238, _0x1ed376 + 1);
    window.showToast(sceneDetectionText("toasts.createdSceneClipNode", {
      index: _0x1ed376 + 1
    }), "success");
  }
  _createClipNode(_0x2b8e1e, _0x45b4b9, _0x2be971) {
    if (!this._videoSource) {
      return;
    }
    const {
      spacing: spacing,
      direction: direction,
      avoidOverlap: avoidOverlap
    } = getNodeSpawnPrefs();
    const _0x482f73 = direction === "down" ? "down" : "right";
    const _0x3049b1 = Number(this._data.x) || 0;
    const _0x470dae = Number(this._data.y) || 0;
    const _0x572fd8 = Number(this._data.width) || 512;
    const _0x1ee02f = Number(this._data.height) || 288;
    const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(_0x572fd8, _0x1ee02f);
    const _0x27520c = _0x3049b1 + _0x572fd8 + spacing;
    const _0x13f1c3 = _0x482f73 === "down" ? _0x470dae + _0x1ee02f + spacing : _0x470dae + Math.round((_0x1ee02f - autoMediaSizeByShortSide.height) / 2);
    const _0x476a2e = avoidOverlap ? findAvailablePosition(AppStoreDefault.getState().nodes || {}, _0x27520c, _0x13f1c3, autoMediaSizeByShortSide.width, autoMediaSizeByShortSide.height, spacing, _0x482f73) : {
      x: _0x27520c,
      y: _0x13f1c3
    };
    const id = generateId("node");
    AppStoreDefault.addNode(buildSourceMediaNodePayload({
      id: id,
      type: "source-video",
      name: sceneDetectionText("scene.label", {
        index: _0x2be971
      }),
      src: this._videoSource.src,
      localPath: this._videoSource.localPath,
      clipStart: _0x2b8e1e,
      clipEnd: _0x45b4b9,
      x: _0x476a2e.x,
      y: _0x476a2e.y,
      width: autoMediaSizeByShortSide.width,
      height: autoMediaSizeByShortSide.height,
      needsAutoResize: false
    }));
    AppStoreDefault.addEdge({
      id: generateId("edge"),
      sourceId: this.nodeId,
      targetId: id,
      refSlot: "scene"
    });
  }
  async _exportScenes() {
    if (!this._detectionResults) {
      return;
    }
    const _0x511353 = {
      videoSource: this._videoSource?.name || sceneDetectionText("export.unknownVideo"),
      sceneCount: this._detectionResults.sceneCount,
      scenes: []
    };
    let _0x7414e9 = 0;
    for (let _0xe618ac = 0; _0xe618ac < this._detectionResults.sceneCount; _0xe618ac++) {
      const _0x5bc633 = _0xe618ac < this._detectionResults.sceneChanges.length ? this._detectionResults.sceneChanges[_0xe618ac] : 100;
      _0x511353.scenes.push({
        number: _0xe618ac + 1,
        startTime: _0x7414e9,
        endTime: _0x5bc633,
        duration: _0x5bc633 - _0x7414e9
      });
      _0x7414e9 = _0x5bc633;
    }
    try {
      const _0x4be9d6 = await saveTextDownload({
        filename: "scenes_" + Date.now() + ".json",
        content: JSON.stringify(_0x511353, null, 2),
        mimeType: "application/json",
        filterName: "JSON"
      });
      if (_0x4be9d6?.canceled) {
        return;
      }
    } catch (error_539272) {
      window.showToast?.(String(error_539272?.message || error_539272), "error");
      return;
    }
    window.showToast(sceneDetectionText("toasts.exported"), "success");
  }
  update(_0x1cebd4) {
    this._data = _0x1cebd4;
    this._checkVideoInput();
    if (_0x1cebd4.sceneDetectionResults) {
      this._detectionResults = _0x1cebd4.sceneDetectionResults;
      this._displayResults(_0x1cebd4.sceneDetectionResults);
    }
  }
  _subscribeLocaleChanges() {
    if (this._unsubscribeLocale) {
      return;
    }
    this._unsubscribeLocale = onLocaleChange(() => {
      this._syncLocaleTexts();
      if (this._detectionResults) {
        this._displayResults(this._detectionResults);
      }
    });
  }
  _syncLocaleTexts() {
    if (this._title) {
      this._title.textContent = sceneDetectionText("title");
    }
    if (this._detectBtn) {
      this._detectBtn.textContent = this._isDetecting ? sceneDetectionText("actions.detecting") : sceneDetectionText("actions.startDetection");
    }
    if (this._videoSourceLabel) {
      this._videoSourceLabel.textContent = sceneDetectionText("input.videoSource");
    }
    if (this._refPlaceholder) {
      this._refPlaceholder.textContent = this._videoSource?.name || (this._videoSource ? sceneDetectionText("input.videoSource") : sceneDetectionText("input.dropVideoHere"));
    }
    if (this._sensitivityLabel) {
      this._sensitivityLabel.textContent = sceneDetectionText("settings.sensitivity");
    }
    if (this._sensitivityLow) {
      this._sensitivityLow.textContent = sceneDetectionText("settings.low");
    }
    if (this._sensitivityHigh) {
      this._sensitivityHigh.textContent = sceneDetectionText("settings.high");
    }
    if (this._resultsPlaceholder) {
      this._resultsPlaceholder.textContent = sceneDetectionText("results.placeholder");
    }
    if (this._sceneCountPrefix) {
      this._sceneCountPrefix.textContent = sceneDetectionText("results.countPrefix");
    }
    if (this._sceneCountSuffix) {
      this._sceneCountSuffix.textContent = sceneDetectionText("results.countSuffix");
    }
    if (this._autoClipBtn) {
      this._autoClipBtn.textContent = sceneDetectionText("actions.autoClip");
    }
    if (this._exportBtn) {
      this._exportBtn.textContent = sceneDetectionText("actions.exportScenes");
    }
  }
  unmount() {
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
  }
}
