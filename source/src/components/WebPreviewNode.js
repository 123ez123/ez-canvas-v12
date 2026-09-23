import AppStoreDefault from "../core/stores/appStore.js";
import { commit } from "../modules/history.js";
import { startNodeResizePreview } from "../modules/interaction/nodeResizePreview.js";
import { openExternalLink } from "../services/externalLinkService.js";
import { registerWebPreviewSlot } from "../services/webPreviewViewSyncService.js";
import { desktopBridge } from "../services/desktopBridge.js";
import { clampWebPreviewNodeSize } from "../modules/webPreviewSizing.js";
import { activateWebPreviewTabData, addWebPreviewTabData, closeWebPreviewTabData, getWebPreviewActiveTabUrl, normalizeWebPreviewTabs, updateWebPreviewTabFaviconData, updateWebPreviewTabUrlData } from "../modules/webPreviewTabs.js";
import { normalizeWebPreviewAddressInput, normalizeWebPreviewUrl } from "../modules/webPreviewUrl.js";
import { createWebReferenceCardNode, createWebPreviewImagePromptNodeFromSelection, createWebPreviewImageNodeFromContext, createWebPreviewReverseImagePromptNodes, createWebPreviewSourceTextNodeFromSelection, createWebPreviewTextNodeFromSelection, createWebPreviewVideoPromptNodeFromSelection, openWebPreviewMediaPicker } from "../modules/webPreviewCaptureFlow.js";
import { recordWebPreviewVisit } from "../services/webPreviewStartPageService.js";
import { createWebPreviewRemoteInputQueue } from "../services/webPreviewRemoteInputQueue.js";
import { WebPreviewStartPageView } from "./webPreview/WebPreviewStartPageView.js";
import { WebPreviewTabBarView } from "./webPreview/WebPreviewTabBarView.js";
import { createWebPreviewToolbar } from "./webPreview/WebPreviewToolbarView.js";
import { getWebPreviewDefaultStatusText } from "./webPreview/webPreviewConstants.js";
import { onLocaleChange, t } from "../i18n/index.js";
function webPreviewText(_0x11adb2, _0x556faa = {}) {
  return t("webPreview." + _0x11adb2, _0x556faa);
}
const WEB_PREVIEW_REVERSE_PROMPT_GENERATE_EVENT = "reverse-image-prompt-generate";
const WEB_PREVIEW_TEXT_SOURCE_EVENT = "send-selected-text-source";
const WEB_PREVIEW_TEXT_IMAGE_PROMPT_EVENT = "send-selected-text-to-image";
const WEB_PREVIEW_TEXT_IMAGE_PROMPT_GENERATE_EVENT = "send-selected-text-to-image-generate";
const WEB_PREVIEW_TEXT_VIDEO_PROMPT_EVENT = "send-selected-text-to-video";
const WEB_PREVIEW_TEXT_VIDEO_PROMPT_GENERATE_EVENT = "send-selected-text-to-video-generate";
const WEB_PREVIEW_REVERSE_PROMPT_MOUNT_ATTEMPTS = 30;
const WEB_PREVIEW_REVERSE_PROMPT_MOUNT_DELAY_MS = 16;
function dispatchWebPreviewForceSync(_0x5dfbe2) {
  globalThis.window?.dispatchEvent?.(new CustomEvent("web-preview:force-sync", {
    detail: {
      nodeId: _0x5dfbe2
    }
  }));
}
function waitForNextFrame() {
  return new Promise(_0x6d55c => {
    const window = globalThis.window;
    if (typeof window?.requestAnimationFrame === "function") {
      window.requestAnimationFrame(() => _0x6d55c());
      return;
    }
    if (typeof globalThis.requestAnimationFrame === "function") {
      globalThis.requestAnimationFrame(() => _0x6d55c());
      return;
    }
    if (typeof globalThis.setTimeout === "function") {
      globalThis.setTimeout(_0x6d55c, WEB_PREVIEW_REVERSE_PROMPT_MOUNT_DELAY_MS);
      return;
    }
    _0x6d55c();
  });
}
function isCanvasNodeMounted(_0x3a1776) {
  const _0x382486 = String(_0x3a1776 || "").trim();
  if (_0x382486) {
    return globalThis.window?.v2Renderer?.isNodeMounted?.(_0x382486) === true;
  } else {
    return false;
  }
}
async function waitForMountedCanvasNode(_0x52a304) {
  for (let _0x1a7c08 = 0; _0x1a7c08 < WEB_PREVIEW_REVERSE_PROMPT_MOUNT_ATTEMPTS; _0x1a7c08 += 1) {
    if (isCanvasNodeMounted(_0x52a304)) {
      return true;
    }
    await waitForNextFrame();
  }
  return false;
}
function getCanvasCommandFailureText(_0x2d2b05) {
  return String(_0x2d2b05?.message || _0x2d2b05?.errorCode || _0x2d2b05?.error || webPreviewText("toasts.reversePromptGenerateUnavailable"));
}
function getPendingVisitKey(_0xbd9cfb, _0x2023ae) {
  return (_0xbd9cfb || "") + "\n" + (_0x2023ae || "");
}
export function commitWebPreviewNodeUrl({
  nodeId: _0x8fc6e5,
  rawUrl: _0x4d1829,
  title = "",
  storeInstance = AppStoreDefault,
  commitFn = commit,
  showToast = globalThis.window?.showToast,
  recordVisitFn = recordWebPreviewVisit,
  tabId = "",
  nodeData = null
} = {}) {
  const webPreviewAddressInput = normalizeWebPreviewAddressInput(_0x4d1829);
  if (!webPreviewAddressInput) {
    showToast?.(webPreviewText("toasts.addressRequired"), "warning");
    return {
      ok: false,
      error: "invalid-url"
    };
  }
  if (!_0x8fc6e5 || typeof storeInstance?.updateNodeData !== "function") {
    return {
      ok: false,
      error: "missing-node"
    };
  }
  const _0x5685d2 = nodeData || storeInstance.getStateRaw?.()?.nodes?.[_0x8fc6e5] || storeInstance.getState?.()?.nodes?.[_0x8fc6e5] || {
    id: _0x8fc6e5,
    type: "web-preview",
    webUrl: ""
  };
  const response_39bac8 = updateWebPreviewTabUrlData(_0x5685d2, {
    tabId: tabId,
    url: webPreviewAddressInput,
    title: title
  });
  if (response_39bac8.ok === false) {
    return {
      ok: false,
      error: response_39bac8.error || "missing-tab"
    };
  }
  const _0x7d486b = {
    ...response_39bac8.patch,
    name: webPreviewText("nodeName")
  };
  storeInstance.updateNodeData(_0x8fc6e5, {
    ..._0x7d486b
  });
  recordVisitFn?.({
    url: webPreviewAddressInput,
    title: title
  });
  commitFn?.();
  dispatchWebPreviewForceSync(_0x8fc6e5);
  return {
    ok: true,
    url: webPreviewAddressInput,
    tabId: response_39bac8.tabId,
    patch: _0x7d486b
  };
}
export class WebPreviewNode {
  constructor(_0x2b1e28) {
    this._data = _0x2b1e28;
    this.id = _0x2b1e28.id;
    this.el = document.createElement("div");
    this.el.className = "v2-node-component web-preview-component";
    this._statusText = getWebPreviewDefaultStatusText();
    this._unsubscribeNativeEvent = null;
    this._unsubscribeLocale = null;
    this._navigationState = {
      canGoBack: false,
      canGoForward: false
    };
    this._navigationStateByTabId = new Map();
    this._backButtons = [];
    this._forwardButtons = [];
    this._fullscreenOverlay = null;
    this._fullscreenInput = null;
    this._fullscreenTabBar = null;
    this._fullscreenSlot = null;
    this._freezeLayer = null;
    this._freezeImage = null;
    this._freezeSnapshotSerial = 0;
    this._fullscreenKeyHandler = null;
    this._unregisterSlot = null;
    this._unregisterFullscreenSlot = null;
    this._toolbar = null;
    this._fullscreenToolbar = null;
    this._tabBar = null;
    this._startPageView = null;
    this._pendingVisitTitles = new Map();
    this._remoteWheelTimer = null;
    this._remoteWheelInput = null;
    this._remoteInputQueue = createWebPreviewRemoteInputQueue({
      send: _0x2135fe => {
        if (!this._isRemoteBrowserSurface()) {
          return Promise.resolve();
        }
        if (!desktopBridge.webPreview.isAvailable()) {
          return Promise.resolve();
        }
        return Promise.resolve(desktopBridge.webPreview.controlView({
          nodeId: this.id,
          tabId: this._getActiveTabId(),
          action: "dispatch-input",
          input: _0x2135fe
        }));
      }
    });
  }
  mount() {
    const element = document.createElement("div");
    element.className = "node-card web-preview-card";
    element.addEventListener("dblclick", event_20668a => event_20668a.stopPropagation());
    const webPreviewToolbar = createWebPreviewToolbar({
      className: "web-preview-header",
      url: this._getActiveUrl(),
      onSubmit: _0x882ee6 => this._commitUrl(_0x882ee6),
      onBack: () => this._navigate("back"),
      onForward: () => this._navigate("forward"),
      onRefresh: () => this._refresh(),
      onExtractMedia: () => this._extractMedia(),
      onSaveReference: () => this._saveReferenceCard(),
      onExternal: () => this._openExternal(),
      onFullscreen: () => this._openFullscreen()
    });
    const _0x2515cc = this._createTabBarView();
    const element2 = document.createElement("div");
    element2.className = "web-preview-body";
    element2.dataset.webPreviewSlot = "true";
    element2.dataset.nodeId = this.id;
    element2.dataset.tabId = this._getActiveTabId();
    element2.dataset.webUrl = this._getActiveUrl();
    element2.addEventListener("pointerdown", event_4e3cdb => {
      const activeTab = this._getTabState().activeTab;
      if (this._getActiveUrl() || activeTab?.pendingPopup === true) {
        this._requestLiveWebView();
        event_4e3cdb.stopPropagation();
      }
    });
    const webPreviewStartPageView = new WebPreviewStartPageView({
      statusText: getWebPreviewDefaultStatusText(),
      onOpenUrl: (_0x2c022f, _0x34d43f) => this._commitUrl(_0x2c022f, _0x34d43f)
    });
    const _0x35c0cf = webPreviewStartPageView.mount();
    element2.appendChild(_0x35c0cf);
    const element3 = document.createElement("div");
    element3.className = "web-preview-freeze-layer";
    const element4 = document.createElement("img");
    element4.className = "web-preview-freeze-image";
    element4.alt = "";
    element3.appendChild(element4);
    element3.tabIndex = 0;
    element3.addEventListener("pointerdown", _0xdf2da6 => {
      this._handleRemotePointerInput("mousePressed", _0xdf2da6);
    });
    element3.addEventListener("pointerup", _0x23f0b3 => {
      this._handleRemotePointerInput("mouseReleased", _0x23f0b3);
    });
    element3.addEventListener("pointermove", _0x5f1fe4 => {
      this._handleRemotePointerMoveInput(_0x5f1fe4);
    });
    element3.addEventListener("pointercancel", _0xed132e => {
      this._handleRemotePointerInput("mouseReleased", _0xed132e);
    });
    element3.addEventListener("wheel", _0x22f677 => {
      this._handleRemoteWheelInput(_0x22f677);
    }, {
      passive: false
    });
    element3.addEventListener("keydown", _0x2d2eaa => {
      this._handleRemoteKeyInput("keyDown", _0x2d2eaa);
    });
    element3.addEventListener("keyup", _0x544f1d => {
      this._handleRemoteKeyInput("keyUp", _0x544f1d);
    });
    element3.addEventListener("contextmenu", event_5c12a9 => {
      if (!this._isRemoteBrowserSurface()) {
        return;
      }
      event_5c12a9.preventDefault();
      event_5c12a9.stopPropagation();
    });
    element2.appendChild(element3);
    const element5 = document.createElement("div");
    element5.className = "web-preview-status";
    element5.textContent = getWebPreviewDefaultStatusText();
    const element6 = document.createElement("div");
    element6.className = "node-port out-port";
    const element7 = document.createElement("div");
    element7.className = "group-resizer";
    element7.addEventListener("pointerdown", event_1b1d05 => {
      event_1b1d05.stopPropagation();
      startNodeResizePreview({
        event: event_1b1d05,
        nodeId: this.id,
        getNode: () => AppStoreDefault.getStateRaw().nodes?.[this.id] || this._data,
        getViewport: () => AppStoreDefault.getStateRaw().viewport,
        resolveSize: ({
          startWidth: _0x3b282f,
          startHeight: _0x5b9d87,
          dx: _0x1ec0cd,
          dy: _0x5096a9
        }) => clampWebPreviewNodeSize({
          width: _0x3b282f + _0x1ec0cd,
          height: _0x5b9d87 + _0x5096a9
        }),
        applyPatch: _0x3e86a8 => AppStoreDefault.updateNodeData(this.id, _0x3e86a8),
        commit: commit
      });
    });
    element.appendChild(webPreviewToolbar.element);
    element.appendChild(_0x2515cc.element);
    element.appendChild(element2);
    element.appendChild(element5);
    element.appendChild(element6);
    element.appendChild(element7);
    this.el.replaceChildren(element);
    this._toolbar = webPreviewToolbar;
    this._tabBar = _0x2515cc;
    this._startPageView = webPreviewStartPageView;
    this._input = webPreviewToolbar.input;
    this._emptyInput = webPreviewStartPageView.input;
    this._slot = element2;
    this._unregisterSlot?.();
    this._unregisterSlot = registerWebPreviewSlot(this.id, element2);
    this._placeholder = _0x35c0cf;
    this._status = element5;
    this._freezeLayer = element3;
    this._freezeImage = element4;
    this._backButtons = [webPreviewToolbar.backButton];
    this._forwardButtons = [webPreviewToolbar.forwardButton];
    this._syncDom();
    this._renderStartPageTiles();
    this._syncNavigationButtons();
    this._bindNativeEvents();
    this._bindLocaleChange();
    return this.el;
  }
  _createTabBarView() {
    return new WebPreviewTabBarView({
      onActivate: _0x567f74 => this._activateTab(_0x567f74),
      onClose: _0x5c3bae => this._closeTab(_0x5c3bae),
      onAdd: () => this._addTab()
    });
  }
  _bindLocaleChange() {
    if (this._unsubscribeLocale) {
      return;
    }
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
  }
  _syncLocaleTexts() {
    this._toolbar?.syncLocale?.();
    this._fullscreenToolbar?.syncLocale?.();
    this._startPageView?.syncLocale?.();
    this._tabBar?.setTabs(this._data);
    this._fullscreenTabBar?.setTabs(this._data);
    if (!this._getActiveUrl()) {
      this._setStatus(getWebPreviewDefaultStatusText());
    }
  }
  _requestLiveWebView() {
    try {
      const selectedNodeIds = AppStoreDefault.getStateRaw?.().selectedNodeIds || AppStoreDefault.getState?.().selectedNodeIds || [];
      if (!selectedNodeIds.includes(this.id)) {
        AppStoreDefault.setSelectedNodes([this.id]);
      }
    } catch {}
    dispatchWebPreviewForceSync(this.id);
  }
  _isRemoteBrowserSurface() {
    return this.el.classList.contains("is-remote-browser-surface") && desktopBridge.webPreview.surfaceMode === "remote-snapshot";
  }
  _dispatchRemoteInput(_0x2b5877 = {}) {
    if (!this._isRemoteBrowserSurface()) {
      return;
    }
    this._remoteInputQueue?.enqueue?.(_0x2b5877);
  }
  _getRemotePointerPosition(event) {
    const _0x472b00 = this._freezeLayer?.getBoundingClientRect?.();
    if (!_0x472b00?.width || !_0x472b00?.height) {
      return null;
    }
    return {
      xRatio: Math.max(0, Math.min(1, (Number(event?.clientX) - _0x472b00.left) / _0x472b00.width)),
      yRatio: Math.max(0, Math.min(1, (Number(event?.clientY) - _0x472b00.top) / _0x472b00.height))
    };
  }
  _handleRemotePointerInput(_0x3d8b50, event_3be117) {
    if (!this._isRemoteBrowserSurface()) {
      return;
    }
    const _0x5d9700 = this._getRemotePointerPosition(event_3be117);
    if (!_0x5d9700) {
      return;
    }
    event_3be117.preventDefault();
    event_3be117.stopPropagation();
    this._requestLiveWebView();
    if (_0x3d8b50 === "mousePressed") {
      try {
        this._freezeLayer?.focus?.({
          preventScroll: true
        });
        this._freezeLayer?.setPointerCapture?.(event_3be117.pointerId);
      } catch {}
    } else {
      try {
        this._freezeLayer?.releasePointerCapture?.(event_3be117.pointerId);
      } catch {}
    }
    this._dispatchRemoteInput({
      kind: "mouse",
      type: _0x3d8b50,
      ..._0x5d9700,
      button: Number(event_3be117.button),
      buttons: Number(event_3be117.buttons),
      clickCount: Math.max(1, Number(event_3be117.detail) || 1),
      altKey: event_3be117.altKey === true,
      ctrlKey: event_3be117.ctrlKey === true,
      metaKey: event_3be117.metaKey === true,
      shiftKey: event_3be117.shiftKey === true
    });
  }
  _handleRemotePointerMoveInput(event_4f6061) {
    if (!this._isRemoteBrowserSurface()) {
      return;
    }
    const _0x4e06d8 = this._getRemotePointerPosition(event_4f6061);
    if (!_0x4e06d8) {
      return;
    }
    event_4f6061.preventDefault();
    event_4f6061.stopPropagation();
    const _0x131fe4 = Math.max(0, Number(event_4f6061.buttons) || 0);
    const _0x210f51 = (_0x131fe4 & 1) !== 0 ? "left" : (_0x131fe4 & 4) !== 0 ? "middle" : (_0x131fe4 & 2) !== 0 ? "right" : "none";
    this._dispatchRemoteInput({
      kind: "mouse",
      type: "mouseMoved",
      ..._0x4e06d8,
      button: _0x210f51,
      buttons: _0x131fe4,
      clickCount: 0,
      altKey: event_4f6061.altKey === true,
      ctrlKey: event_4f6061.ctrlKey === true,
      metaKey: event_4f6061.metaKey === true,
      shiftKey: event_4f6061.shiftKey === true
    });
  }
  _handleRemoteWheelInput(event_2da777) {
    if (!this._isRemoteBrowserSurface()) {
      return;
    }
    const _0x173cbb = this._getRemotePointerPosition(event_2da777);
    if (!_0x173cbb) {
      return;
    }
    event_2da777.preventDefault();
    event_2da777.stopPropagation();
    const _remoteWheelInput = this._remoteWheelInput;
    this._remoteWheelInput = {
      kind: "mouse",
      type: "mouseWheel",
      ..._0x173cbb,
      button: "none",
      buttons: 0,
      clickCount: 0,
      deltaX: (Number(_remoteWheelInput?.deltaX) || 0) + (Number(event_2da777.deltaX) || 0),
      deltaY: (Number(_remoteWheelInput?.deltaY) || 0) + (Number(event_2da777.deltaY) || 0),
      altKey: event_2da777.altKey === true,
      ctrlKey: event_2da777.ctrlKey === true,
      metaKey: event_2da777.metaKey === true,
      shiftKey: event_2da777.shiftKey === true
    };
    if (this._remoteWheelTimer !== null) {
      return;
    }
    this._remoteWheelTimer = globalThis.setTimeout(() => {
      this._remoteWheelTimer = null;
      const _remoteWheelInput2 = this._remoteWheelInput;
      this._remoteWheelInput = null;
      if (_remoteWheelInput2) {
        this._dispatchRemoteInput(_remoteWheelInput2);
      }
    }, 16);
  }
  _handleRemoteKeyInput(_0x2accbd, event) {
    if (!this._isRemoteBrowserSurface()) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const _0x3675d7 = _0x2accbd === "keyDown" && String(event.key || "").length === 1 && !event.altKey && !event.ctrlKey && !event.metaKey;
    this._dispatchRemoteInput({
      kind: "key",
      type: _0x2accbd,
      key: String(event.key || ""),
      code: String(event.code || ""),
      text: _0x3675d7 ? String(event.key || "") : "",
      keyCode: Number(event.keyCode) || 0,
      repeat: event.repeat === true,
      altKey: event.altKey === true,
      ctrlKey: event.ctrlKey === true,
      metaKey: event.metaKey === true,
      shiftKey: event.shiftKey === true
    });
  }
  _getTabState() {
    return normalizeWebPreviewTabs(this._data);
  }
  _getActiveTabId() {
    return this._getTabState().activeTabId;
  }
  _getActiveUrl() {
    return getWebPreviewActiveTabUrl(this._data);
  }
  _applyTabPatch(_0x5219dd, {
    commitHistory = false
  } = {}) {
    if (!_0x5219dd) {
      return;
    }
    this._data = {
      ...this._data,
      ..._0x5219dd
    };
    AppStoreDefault.updateNodeData(this.id, _0x5219dd);
    if (commitHistory) {
      commit();
    }
    this._clearSnapshot();
    this._syncDom();
    dispatchWebPreviewForceSync(this.id);
  }
  _addTab({
    id = "",
    url = "",
    title = "",
    pendingPopup = false
  } = {}) {
    const response_4f9705 = addWebPreviewTabData(this._data, {
      id: id,
      url: url,
      title: title,
      pendingPopup: pendingPopup
    });
    if (response_4f9705.ok === false) {
      globalThis.window?.showToast?.(webPreviewText("toasts.maxTabs"), "warning");
      return response_4f9705;
    }
    this._applyTabPatch(response_4f9705.patch, {
      commitHistory: true
    });
    this._setStatus(getWebPreviewDefaultStatusText());
    return response_4f9705;
  }
  _activateTab(_0x35b80f) {
    const response_258be5 = activateWebPreviewTabData(this._data, _0x35b80f);
    if (response_258be5.ok === false) {
      return;
    }
    this._applyTabPatch(response_258be5.patch);
    this._syncNavigationButtons();
  }
  _disposeNativeTab(_0x451e1c) {
    if (!_0x451e1c || !desktopBridge.webPreview.isAvailable()) {
      return;
    }
    const _0x47f8ff = desktopBridge.webPreview.disposeViews({
      nodeIds: [this.id],
      tabIds: [_0x451e1c]
    });
    if (_0x47f8ff && typeof _0x47f8ff.catch === "function") {
      _0x47f8ff.catch(() => {});
    }
  }
  _closeTab(_0x17a35f) {
    const response_1d6803 = closeWebPreviewTabData(this._data, _0x17a35f);
    if (response_1d6803.ok === false) {
      return;
    }
    this._disposeNativeTab(response_1d6803.closedTabId);
    this._navigationStateByTabId.delete(response_1d6803.closedTabId);
    this._applyTabPatch(response_1d6803.patch, {
      commitHistory: true
    });
    this._syncNavigationButtons();
    if (!response_1d6803.state.webUrl) {
      this._setStatus(getWebPreviewDefaultStatusText());
    }
  }
  _openPopupTab(_0x2bdbbb, {
    tabId = "",
    pendingPopup = false
  } = {}) {
    const webPreviewUrl = normalizeWebPreviewUrl(_0x2bdbbb);
    if (!webPreviewUrl && pendingPopup !== true) {
      return;
    }
    const _0x2ce02a = this._addTab({
      id: tabId,
      url: webPreviewUrl,
      title: pendingPopup === true ? webPreviewText("tabs.loginWindow") : "",
      pendingPopup: pendingPopup === true && !webPreviewUrl
    });
    if (_0x2ce02a?.ok === false) {
      if (tabId) {
        this._disposeNativeTab(tabId);
      }
      return;
    }
    if (_0x2ce02a?.ok) {
      this._setStatus(webPreviewText("status.loading"));
    }
  }
  _renderStartPageTiles() {
    this._startPageView?.renderTiles();
  }
  _bindNativeEvents() {
    const window = globalThis.window;
    if (!window || typeof window.addEventListener !== "function") {
      return;
    }
    const _0x53f640 = _0x5e1810 => {
      const detail = _0x5e1810?.detail || {};
      if (detail.nodeId !== this.id) {
        return;
      }
      const tabId = detail.tabId || this._getActiveTabId();
      const _0x3c9cb4 = tabId === this._getActiveTabId();
      if (detail.type === "loading") {
        if (_0x3c9cb4) {
          if (detail.holdSnapshot === true) {
            this.el.classList.add("is-web-preview-loading");
          } else {
            this._clearSnapshot();
          }
          this._setStatus(webPreviewText("status.loading"));
        }
      } else if (detail.type === "loaded") {
        if (_0x3c9cb4) {
          this.el.classList.remove("is-web-preview-loading");
          this._setStatus(webPreviewText("status.loaded"));
        }
      } else if (detail.type === "failed") {
        if (_0x3c9cb4) {
          this.el.classList.remove("is-web-preview-loading");
          this._setStatus(detail.message || webPreviewText("status.loadFailed"));
        }
      } else if (detail.type === "blocked") {
        if (_0x3c9cb4) {
          this.el.classList.remove("is-web-preview-loading");
          this._setStatus(detail.message || webPreviewText("status.blocked"));
        }
      } else if (detail.type === "open-popup") {
        this._openPopupTab(detail.url, {
          tabId: detail.popupTabId,
          pendingPopup: detail.pendingPopup === true
        });
      } else if (detail.type === "closed") {
        if (tabId) {
          this._closeTab(tabId);
        }
      } else if (detail.type === "send-selected-text") {
        const webPreviewTextNodeFromSelection = createWebPreviewTextNodeFromSelection({
          nodeId: this.id,
          payload: detail
        });
        if (webPreviewTextNodeFromSelection) {
          globalThis.window?.showToast?.(webPreviewText("toasts.textSent"), "success");
        }
      } else if (detail.type === WEB_PREVIEW_TEXT_SOURCE_EVENT) {
        const webPreviewSourceTextNodeFromSelection = createWebPreviewSourceTextNodeFromSelection({
          nodeId: this.id,
          payload: detail
        });
        if (webPreviewSourceTextNodeFromSelection) {
          globalThis.window?.showToast?.(webPreviewText("toasts.sourceTextSent"), "success");
        }
      } else if (detail.type === WEB_PREVIEW_TEXT_IMAGE_PROMPT_EVENT || detail.type === WEB_PREVIEW_TEXT_IMAGE_PROMPT_GENERATE_EVENT) {
        const webPreviewImagePromptNodeFromSelection = createWebPreviewImagePromptNodeFromSelection({
          nodeId: this.id,
          payload: detail
        });
        if (webPreviewImagePromptNodeFromSelection && detail.type === WEB_PREVIEW_TEXT_IMAGE_PROMPT_GENERATE_EVENT) {
          this._runImagePromptGeneration(webPreviewImagePromptNodeFromSelection);
        } else if (webPreviewImagePromptNodeFromSelection) {
          globalThis.window?.showToast?.(webPreviewText("toasts.imagePromptCreated"), "success");
        }
      } else if (detail.type === WEB_PREVIEW_TEXT_VIDEO_PROMPT_EVENT || detail.type === WEB_PREVIEW_TEXT_VIDEO_PROMPT_GENERATE_EVENT) {
        const webPreviewVideoPromptNodeFromSelection = createWebPreviewVideoPromptNodeFromSelection({
          nodeId: this.id,
          payload: detail
        });
        if (webPreviewVideoPromptNodeFromSelection && detail.type === WEB_PREVIEW_TEXT_VIDEO_PROMPT_GENERATE_EVENT) {
          this._runVideoPromptGeneration(webPreviewVideoPromptNodeFromSelection);
        } else if (webPreviewVideoPromptNodeFromSelection) {
          globalThis.window?.showToast?.(webPreviewText("toasts.videoPromptCreated"), "success");
        }
      } else if (detail.type === "send-image-to-canvas") {
        const webPreviewImageNodeFromContext = createWebPreviewImageNodeFromContext({
          nodeId: this.id,
          payload: detail
        });
        if (webPreviewImageNodeFromContext) {
          globalThis.window?.showToast?.(webPreviewText("toasts.imageAdded"), "success");
        }
      } else if (detail.type === "reverse-image-prompt" || detail.type === WEB_PREVIEW_REVERSE_PROMPT_GENERATE_EVENT) {
        const webPreviewReverseImagePromptNodes = createWebPreviewReverseImagePromptNodes({
          nodeId: this.id,
          payload: detail
        });
        if (webPreviewReverseImagePromptNodes && detail.type === WEB_PREVIEW_REVERSE_PROMPT_GENERATE_EVENT) {
          this._runReverseImagePromptGeneration(webPreviewReverseImagePromptNodes);
        } else if (webPreviewReverseImagePromptNodes) {
          globalThis.window?.showToast?.(webPreviewText("toasts.reversePromptCreated"), "success");
        }
      } else if (detail.type === "favicon") {
        this._applyFavicon(detail.faviconUrl, tabId);
      } else if (detail.type === "navigated") {
        this._applyNavigatedUrl(detail.url, tabId);
      } else if (detail.type === "navigation-state") {
        this._setNavigationState(detail);
      } else if (detail.type === "snapshot" && _0x3c9cb4) {
        this._applySnapshot(detail);
      }
    };
    window.addEventListener("web-preview:native-event", _0x53f640);
    this._unsubscribeNativeEvent = () => {
      window.removeEventListener?.("web-preview:native-event", _0x53f640);
    };
  }
  async _runCreatedNodeGeneration(_0x59be04, {
    startedKey: _0x3fdf03,
    failedKey: _0x4eabe4,
    nodeNotReadyKey: _0x4140f0
  } = {}) {
    const _0x5c052c = String(_0x59be04 || "").trim();
    const showToast = globalThis.window?.showToast;
    const _0x4dd6b6 = _0x472144 => {
      showToast?.(webPreviewText(_0x4eabe4 || "toasts.reversePromptGenerateFailed", {
        error: String(_0x472144 || webPreviewText("toasts.reversePromptGenerateUnavailable"))
      }), "warning");
    };
    if (!_0x5c052c) {
      _0x4dd6b6(webPreviewText("toasts.reversePromptGenerateUnavailable"));
      return;
    }
    const _0x189988 = await waitForMountedCanvasNode(_0x5c052c);
    if (!_0x189988) {
      _0x4dd6b6(webPreviewText(_0x4140f0 || "toasts.reversePromptGenerateNodeNotReady"));
      return;
    }
    const canvasCommands = globalThis.window?.canvasCommands;
    if (typeof canvasCommands?.executeCanvasCommand !== "function") {
      _0x4dd6b6(webPreviewText("toasts.reversePromptGenerateUnavailable"));
      return;
    }
    showToast?.(webPreviewText(_0x3fdf03 || "toasts.reversePromptGenerateStarted"), "success");
    try {
      const _0x4edb4c = await canvasCommands.executeCanvasCommand("generation.run", {
        nodeId: _0x5c052c
      });
      if (_0x4edb4c?.ok === false) {
        _0x4dd6b6(getCanvasCommandFailureText(_0x4edb4c));
      }
    } catch (error_4bbff5) {
      _0x4dd6b6(error_4bbff5?.message || error_4bbff5);
    }
  }
  async _runReverseImagePromptGeneration(_0x2427d6) {
    await this._runCreatedNodeGeneration(_0x2427d6?.textNode?.id, {
      startedKey: "toasts.reversePromptGenerateStarted",
      failedKey: "toasts.reversePromptGenerateFailed",
      nodeNotReadyKey: "toasts.reversePromptGenerateNodeNotReady"
    });
  }
  async _runImagePromptGeneration(_0x53e9a9) {
    await this._runCreatedNodeGeneration(_0x53e9a9?.id, {
      startedKey: "toasts.imagePromptGenerateStarted",
      failedKey: "toasts.imagePromptGenerateFailed",
      nodeNotReadyKey: "toasts.imagePromptGenerateNodeNotReady"
    });
  }
  async _runVideoPromptGeneration(_0x59aa56) {
    await this._runCreatedNodeGeneration(_0x59aa56?.id, {
      startedKey: "toasts.videoPromptGenerateStarted",
      failedKey: "toasts.videoPromptGenerateFailed",
      nodeNotReadyKey: "toasts.videoPromptGenerateNodeNotReady"
    });
  }
  _readUrlInputValue() {
    const activeElement = globalThis.document?.activeElement || null;
    if (activeElement === this._fullscreenInput) {
      return this._fullscreenInput?.value || "";
    }
    if (activeElement === this._input) {
      return this._input?.value || "";
    }
    if (activeElement === this._emptyInput) {
      return this._emptyInput?.value || "";
    }
    return this._fullscreenInput?.value || this._input?.value || this._emptyInput?.value || this._getActiveUrl() || "";
  }
  _commitUrl(_0x481e67 = this._readUrlInputValue(), {
    title = ""
  } = {}) {
    const webPreviewAddressInput = normalizeWebPreviewAddressInput(_0x481e67);
    const _0x2874e3 = this._getActiveTabId();
    const isAvailable = desktopBridge.webPreview.isAvailable();
    if (webPreviewAddressInput && title) {
      this._pendingVisitTitles.set(getPendingVisitKey(_0x2874e3, webPreviewAddressInput), title);
    }
    const response_2b087b = commitWebPreviewNodeUrl({
      nodeId: this.id,
      rawUrl: _0x481e67,
      title: title,
      tabId: _0x2874e3,
      nodeData: this._data,
      recordVisitFn: isAvailable ? null : recordWebPreviewVisit
    });
    if (response_2b087b.ok) {
      this._data = {
        ...this._data,
        ...response_2b087b.patch
      };
      this._syncDom();
      this._renderStartPageTiles();
      this._setStatus(webPreviewText("status.loading"));
    }
  }
  _refresh() {
    const webPreview = desktopBridge.webPreview;
    const _0x5afc90 = this._getActiveTabId();
    if (!this._getActiveUrl() || !webPreview.isAvailable()) {
      return;
    }
    const _0x18d67e = webPreview.controlView({
      nodeId: this.id,
      tabId: _0x5afc90,
      action: "reload"
    });
    if (_0x18d67e && typeof _0x18d67e.catch === "function") {
      _0x18d67e.catch(() => {});
    }
    this._setStatus(webPreviewText("status.refreshing"));
  }
  _navigate(_0x110753) {
    const webPreview = desktopBridge.webPreview;
    const _0x95bb53 = this._getActiveTabId();
    if (!this._getActiveUrl() || !webPreview.isAvailable()) {
      return;
    }
    webPreview.controlView({
      nodeId: this.id,
      tabId: _0x95bb53,
      action: _0x110753
    }).then(_0x5dd4f0 => {
      if (_0x5dd4f0?.ok === false && _0x5dd4f0.error === "no-history") {
        this._setNavigationState({
          ..._0x5dd4f0,
          tabId: _0x95bb53
        });
      }
    }).catch(() => {});
  }
  _extractMedia() {
    const webPreview = desktopBridge.webPreview;
    const _0x40b985 = this._getActiveTabId();
    if (!this._getActiveUrl() || !webPreview.isAvailable()) {
      globalThis.window?.showToast?.(webPreviewText("toasts.openPageFirst"), "warning");
      return;
    }
    webPreview.controlView({
      nodeId: this.id,
      tabId: _0x40b985,
      action: "extract-media"
    }).then(_0x5962fc => {
      if (_0x5962fc?.ok === false) {
        globalThis.window?.showToast?.(webPreviewText("toasts.extractMediaFailed"), "error");
        return;
      }
      const _0x392a96 = Array.isArray(_0x5962fc?.images) ? _0x5962fc.images : [];
      const _0xadf334 = Array.isArray(_0x5962fc?.videos) ? _0x5962fc.videos : [];
      openWebPreviewMediaPicker({
        nodeId: this.id,
        imageCandidates: _0x392a96,
        videoCandidates: _0xadf334
      });
    }).catch(() => {
      globalThis.window?.showToast?.(webPreviewText("toasts.extractMediaFailed"), "error");
    });
  }
  _saveReferenceCard() {
    const webPreview = desktopBridge.webPreview;
    const _0x3a1802 = this._getActiveTabId();
    if (!this._getActiveUrl() || !webPreview.isAvailable()) {
      globalThis.window?.showToast?.(webPreviewText("toasts.openPageFirst"), "warning");
      return;
    }
    webPreview.controlView({
      nodeId: this.id,
      tabId: _0x3a1802,
      action: "capture-reference"
    }).then(_0x437567 => {
      if (_0x437567?.ok === false) {
        globalThis.window?.showToast?.(webPreviewText("toasts.saveReferenceFailed"), "error");
        return;
      }
      const webReferenceCardNode = createWebReferenceCardNode({
        nodeId: this.id,
        payload: _0x437567
      });
      if (webReferenceCardNode) {
        globalThis.window?.showToast?.(webPreviewText("toasts.referenceAdded"), "success");
      }
    }).catch(() => {
      globalThis.window?.showToast?.(webPreviewText("toasts.saveReferenceFailed"), "error");
    });
  }
  _openExternal() {
    const webPreviewAddressInput = normalizeWebPreviewAddressInput(this._readUrlInputValue());
    if (!webPreviewAddressInput) {
      globalThis.window?.showToast?.(webPreviewText("toasts.addressRequired"), "warning");
      return;
    }
    openExternalLink(webPreviewAddressInput, {
      label: webPreviewText("nodeName")
    }).catch(_0x24d874 => {
      globalThis.window?.showToast?.(_0x24d874?.message || webPreviewText("toasts.openExternalFailed"), "error");
    });
  }
  _openFullscreen() {
    const webPreviewAddressInput = normalizeWebPreviewAddressInput(this._readUrlInputValue());
    if (!webPreviewAddressInput) {
      globalThis.window?.showToast?.(webPreviewText("toasts.addressRequired"), "warning");
      return;
    }
    if (webPreviewAddressInput !== normalizeWebPreviewUrl(this._getActiveUrl())) {
      this._commitUrl(webPreviewAddressInput);
    }
    if (this._fullscreenOverlay?.isConnected) {
      dispatchWebPreviewForceSync(this.id);
      return;
    }
    const element = document.createElement("div");
    element.className = "web-preview-fullscreen-overlay";
    element.addEventListener("pointerdown", event_7920e9 => event_7920e9.stopPropagation());
    const webPreviewToolbar = createWebPreviewToolbar({
      className: "web-preview-fullscreen-header",
      url: webPreviewAddressInput,
      onSubmit: _0x56d794 => this._commitUrl(_0x56d794),
      onBack: () => this._navigate("back"),
      onForward: () => this._navigate("forward"),
      onRefresh: () => this._refresh(),
      onExtractMedia: () => this._extractMedia(),
      onSaveReference: () => this._saveReferenceCard(),
      onExternal: () => this._openExternal(),
      onExit: () => this._closeFullscreen()
    });
    const _0x2b9a8f = this._createTabBarView();
    const element2 = document.createElement("div");
    element2.className = "web-preview-fullscreen-body";
    element2.dataset.webPreviewSlot = "true";
    element2.dataset.webPreviewFullscreen = "true";
    element2.dataset.nodeId = this.id;
    element2.dataset.tabId = this._getActiveTabId();
    element2.dataset.webUrl = this._getActiveUrl() || webPreviewAddressInput;
    element.appendChild(webPreviewToolbar.element);
    element.appendChild(_0x2b9a8f.element);
    element.appendChild(element2);
    document.body.appendChild(element);
    this._fullscreenOverlay = element;
    this._fullscreenToolbar = webPreviewToolbar;
    this._fullscreenInput = webPreviewToolbar.input;
    this._fullscreenTabBar = _0x2b9a8f;
    this._fullscreenSlot = element2;
    this._unregisterFullscreenSlot?.();
    this._unregisterFullscreenSlot = registerWebPreviewSlot(this.id, element2);
    this._backButtons = [this._backButtons[0], webPreviewToolbar.backButton].filter(Boolean);
    this._forwardButtons = [this._forwardButtons[0], webPreviewToolbar.forwardButton].filter(Boolean);
    this._fullscreenKeyHandler = _0x35769c => {
      if (_0x35769c.key === "Escape") {
        this._closeFullscreen();
      }
    };
    globalThis.window?.addEventListener?.("keydown", this._fullscreenKeyHandler);
    this._syncDom();
    this._syncNavigationButtons();
    dispatchWebPreviewForceSync(this.id);
  }
  _closeFullscreen() {
    if (!this._fullscreenOverlay) {
      return;
    }
    this._fullscreenOverlay.remove();
    this._fullscreenOverlay = null;
    this._fullscreenToolbar = null;
    this._fullscreenInput = null;
    this._fullscreenSlot = null;
    this._unregisterFullscreenSlot?.();
    this._unregisterFullscreenSlot = null;
    if (this._fullscreenKeyHandler) {
      globalThis.window?.removeEventListener?.("keydown", this._fullscreenKeyHandler);
      this._fullscreenKeyHandler = null;
    }
    this._backButtons = [this._backButtons[0]].filter(Boolean);
    this._forwardButtons = [this._forwardButtons[0]].filter(Boolean);
    dispatchWebPreviewForceSync(this.id);
  }
  _applyNavigatedUrl(_0x588085, _0x39d1c2 = this._getActiveTabId()) {
    const webPreviewUrl = normalizeWebPreviewUrl(_0x588085);
    if (!webPreviewUrl) {
      return;
    }
    const pendingVisitKey = getPendingVisitKey(_0x39d1c2, webPreviewUrl);
    const _0xf616e0 = this._pendingVisitTitles.get(pendingVisitKey) || "";
    this._pendingVisitTitles.delete(pendingVisitKey);
    recordWebPreviewVisit({
      url: webPreviewUrl,
      title: _0xf616e0
    });
    this._renderStartPageTiles();
    const response_1e15f4 = updateWebPreviewTabUrlData(this._data, {
      tabId: _0x39d1c2,
      url: webPreviewUrl,
      title: _0xf616e0,
      activate: _0x39d1c2 === this._getActiveTabId()
    });
    if (response_1e15f4.ok === false) {
      return;
    }
    this._data = {
      ...this._data,
      ...response_1e15f4.patch
    };
    AppStoreDefault.updateNodeData(this.id, response_1e15f4.patch);
    this._syncDom();
  }
  _applyFavicon(_0x112514, _0x58fe3c = this._getActiveTabId()) {
    const response_5931a0 = updateWebPreviewTabFaviconData(this._data, {
      tabId: _0x58fe3c,
      faviconUrl: _0x112514
    });
    if (response_5931a0.ok === false) {
      return;
    }
    this._data = {
      ...this._data,
      ...response_5931a0.patch
    };
    AppStoreDefault.updateNodeData(this.id, response_5931a0.patch);
    this._syncDom();
  }
  _setNavigationState(_0x5868a3 = {}) {
    const tabId = _0x5868a3.tabId || this._getActiveTabId();
    const _0x8368 = {
      canGoBack: Boolean(_0x5868a3.canGoBack),
      canGoForward: Boolean(_0x5868a3.canGoForward)
    };
    this._navigationStateByTabId.set(tabId, _0x8368);
    if (tabId === this._getActiveTabId()) {
      this._navigationState = _0x8368;
    }
    this._syncNavigationButtons();
  }
  _syncNavigationButtons() {
    this._navigationState = this._navigationStateByTabId.get(this._getActiveTabId()) || {
      canGoBack: false,
      canGoForward: false
    };
    for (const _0xead862 of this._backButtons) {
      if (_0xead862) {
        _0xead862.disabled = !this._navigationState.canGoBack;
      }
    }
    for (const _0x4362b1 of this._forwardButtons) {
      if (_0x4362b1) {
        _0x4362b1.disabled = !this._navigationState.canGoForward;
      }
    }
  }
  _setStatus(_0x1b2e65) {
    this._statusText = String(_0x1b2e65 || getWebPreviewDefaultStatusText());
    if (this._status) {
      this._status.textContent = this._statusText;
    }
    this._startPageView?.setStatus(this._statusText);
  }
  _applySnapshot(node = {}) {
    const _0x4edf3d = String(node.dataUrl || "");
    if (!_0x4edf3d.startsWith("data:image/") || !this._freezeImage) {
      return;
    }
    const _0x511174 = String(node.freezeToken || "ready");
    const _0x1d755a = Number(node.width);
    const _0x4dbdeb = Number(node.height);
    const _0x241f8b = Number(node.zoomFactor);
    const _0x393919 = this._freezeSnapshotSerial + 1;
    this._freezeSnapshotSerial = _0x393919;
    if (node.streaming === true) {
      this._freezeImage.src = _0x4edf3d;
      this.el.dataset.webPreviewSnapshotToken = _0x511174;
      if (Number.isFinite(_0x1d755a) && _0x1d755a > 0) {
        this.el.dataset.webPreviewSnapshotWidth = String(_0x1d755a);
      }
      if (Number.isFinite(_0x4dbdeb) && _0x4dbdeb > 0) {
        this.el.dataset.webPreviewSnapshotHeight = String(_0x4dbdeb);
      }
      if (Number.isFinite(_0x241f8b) && _0x241f8b > 0) {
        this.el.dataset.webPreviewSnapshotZoomFactor = String(_0x241f8b);
      }
      this.el.classList.add("is-remote-browser-surface", "has-freeze-snapshot");
      return;
    }
    let _0x2200ed = false;
    const _0x8f3ca6 = () => {
      if (_0x2200ed) {
        return;
      }
      if (this._freezeSnapshotSerial !== _0x393919 || !this._freezeImage) {
        return;
      }
      _0x2200ed = true;
      this._freezeImage.src = _0x4edf3d;
      this.el.dataset.webPreviewSnapshotToken = _0x511174;
      if (Number.isFinite(_0x1d755a) && _0x1d755a > 0) {
        this.el.dataset.webPreviewSnapshotWidth = String(_0x1d755a);
      } else {
        delete this.el.dataset.webPreviewSnapshotWidth;
      }
      if (Number.isFinite(_0x4dbdeb) && _0x4dbdeb > 0) {
        this.el.dataset.webPreviewSnapshotHeight = String(_0x4dbdeb);
      } else {
        delete this.el.dataset.webPreviewSnapshotHeight;
      }
      if (Number.isFinite(_0x241f8b) && _0x241f8b > 0) {
        this.el.dataset.webPreviewSnapshotZoomFactor = String(_0x241f8b);
      } else {
        delete this.el.dataset.webPreviewSnapshotZoomFactor;
      }
      if (node.surfaceMode === "remote-snapshot") {
        this.el.classList.add("is-remote-browser-surface");
      }
      this.el.classList.add("has-freeze-snapshot");
      dispatchWebPreviewForceSync(this.id);
    };
    const _0x2f9346 = typeof globalThis.Image === "function" ? new globalThis.Image() : globalThis.document?.createElement?.("img");
    if (!_0x2f9346) {
      _0x8f3ca6();
      return;
    }
    _0x2f9346.onload = _0x8f3ca6;
    _0x2f9346.onerror = () => {
      if (this._freezeSnapshotSerial === _0x393919) {
        this.el.classList.remove("has-freeze-snapshot");
        delete this.el.dataset.webPreviewSnapshotToken;
        delete this.el.dataset.webPreviewSnapshotWidth;
        delete this.el.dataset.webPreviewSnapshotHeight;
        delete this.el.dataset.webPreviewSnapshotZoomFactor;
      }
    };
    _0x2f9346.src = _0x4edf3d;
    if (typeof _0x2f9346.decode === "function") {
      _0x2f9346.decode().then(_0x8f3ca6).catch(() => {
        if (_0x2f9346.complete) {
          _0x8f3ca6();
        }
      });
    } else if (_0x2f9346.complete) {
      _0x8f3ca6();
    }
  }
  _clearSnapshot() {
    this._freezeSnapshotSerial += 1;
    if (this._freezeImage) {
      this._freezeImage.removeAttribute("src");
    }
    delete this.el.dataset.webPreviewSnapshotToken;
    delete this.el.dataset.webPreviewSnapshotWidth;
    delete this.el.dataset.webPreviewSnapshotHeight;
    delete this.el.dataset.webPreviewSnapshotZoomFactor;
    this.el.classList.remove("has-freeze-snapshot", "is-web-preview-loading", "is-remote-browser-surface");
  }
  _syncDom() {
    const _0x3684bf = this._getTabState();
    const webUrl = _0x3684bf.webUrl || "";
    this._data = {
      ...this._data,
      activeTabId: _0x3684bf.activeTabId,
      webUrl: webUrl
    };
    this._tabBar?.setTabs(this._data);
    this._fullscreenTabBar?.setTabs(this._data);
    if (this._input && document.activeElement !== this._input) {
      this._input.value = webUrl;
    }
    this._startPageView?.setUrl(webUrl);
    if (this._fullscreenInput && document.activeElement !== this._fullscreenInput) {
      this._fullscreenInput.value = webUrl;
    }
    if (this._slot?.dataset) {
      this._slot.dataset.webUrl = webUrl;
      this._slot.dataset.nodeId = this.id;
      this._slot.dataset.tabId = _0x3684bf.activeTabId;
    }
    if (this._fullscreenSlot?.dataset) {
      this._fullscreenSlot.dataset.webUrl = webUrl;
      this._fullscreenSlot.dataset.nodeId = this.id;
      this._fullscreenSlot.dataset.tabId = _0x3684bf.activeTabId;
    }
    const _0x5d8a9a = Boolean(webUrl || _0x3684bf.activeTab?.pendingPopup === true);
    this.el.classList.toggle("has-web-url", _0x5d8a9a);
    if (!_0x5d8a9a) {
      this._renderStartPageTiles();
      this._setStatus(getWebPreviewDefaultStatusText());
    } else if (webUrl && !desktopBridge.webPreview.isAvailable()) {
      this._setStatus(webPreviewText("status.nativeUnsupported"));
    }
  }
  update(_0x390630) {
    this._data = _0x390630;
    this._syncDom();
  }
  unmount() {
    this._remoteInputQueue?.dispose?.();
    if (this._remoteWheelTimer !== null) {
      globalThis.clearTimeout(this._remoteWheelTimer);
      this._remoteWheelTimer = null;
    }
    this._remoteWheelInput = null;
    this._closeFullscreen();
    this._unregisterSlot?.();
    this._unregisterSlot = null;
    this._unregisterFullscreenSlot?.();
    this._unregisterFullscreenSlot = null;
    this._unsubscribeNativeEvent?.();
    this._unsubscribeNativeEvent = null;
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
    const webPreview = desktopBridge.webPreview;
    if (webPreview.isAvailable()) {
      webPreview.disposeViews({
        nodeIds: [this.id]
      });
    }
  }
}
