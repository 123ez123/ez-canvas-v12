import AppStoreDefault from "../core/stores/appStore.js";
import { shouldPreserveGenerationTaskOnUnmount } from "../core/generationTaskRuntime.js";
import { fetchVideoFirstFrameThumbFromServer } from "../../api/videoThumbApi.js";
import { fetchVideoMetaFromServer } from "../../api/videoMetaApi.js";
import { buildGenerateVideoRequest, cancelRunningHubVideoTask, generateVideo, probeDreaminaVideoTask, resumeAsyncVideoTask, resumeDreaminaVideoTask, resumeRunningHubVideoTask } from "../../api/aiVideoApi.js";
import { getDisplayModelName, PROVIDERS_META } from "../modules/providers.js";
import { _handlePillHover, _handlePillOut, _syncEdgesOrderFromPills, _syncPillLabels, _checkAtTrigger, _populateMentionMenu, _insertMentionPill, _rehydratePromptPills, _handlePillKeyboard, _handleMentionMenuKeyboard, _getMentionMenu, _closeMentionMenu, flushPromptHtmlCommit, handlePromptPaste, handlePromptSelectAll, handleRefThumbDeleteClick, schedulePromptHtmlCommit, shouldSubmitPromptByKeyboard } from "../modules/nodePromptShared.js";
import { VIDEO_TOOLBAR_HTML, bindVideoToolbarEvents, showDevToast } from "./NodeToolbarConfig.js";
import { getImage } from "../modules/storage.js";
import { startLoading, stopLoading } from "../modules/loadingOverlay.js";
import { bindRefThumbHoverPreview } from "../modules/refThumbHoverPreview.js";
import { buildCanvasLocalImageFields } from "../services/canvasMediaLocalService.js";
import { ensureThumbDecoded, revealRefThumbMedia } from "../modules/refThumbMediaReveal.js";
import { getAIGenerationNodeSize, getAutoMediaSizeByShortSide, buildSourceMediaNodePayload } from "../services/fileService.js";
import { buildApiUrl } from "../../api/apiBase.js";
import { ensureConfig, getProviderConfig } from "../../api/configApi.js";
import { commit } from "../modules/history.js";
import { startNodeResizePreview } from "../modules/interaction/nodeResizePreview.js";
import { checkLocalMediaExists, saveOutputBlob, uploadFile } from "../modules/project.js";
import { getNodeSpawnPrefs, calcSafeSpawnPosNearNode } from "../modules/nodeSpawn.js";
import { VIDEO_VIP_MODEL_IDS, isVipModel, getVipModelDisplayName, resolveVipGateModelId } from "../modules/subscriptionAccess.js";
import VideoKeyingControllerDefault from "../modules/VideoKeyingController.js";
import { generateId, findAvailablePosition } from "../core/math.js";
import { getDisplayedMediaSizeFromNode, sanitizePromptHtml } from "../utils/dom.js";
import { checkSlashTrigger, handleSlashKeyboardNavigation, closeSlashMenu } from "../modules/slashMenu.js";
import { shouldSkipPromptTriggerForBulkInput } from "../modules/promptTriggerComposition.js";
import { clearVirtualizedPromptCommit } from "../modules/promptPasteVirtualization.js";
import { activateMenuKeyboard } from "../modules/floatingMenuKeyboard.js";
import { stopPreviewNodeLoading, syncPreviewNodeLoading } from "../modules/previewMode.js";
import { isTaskTerminal, shouldShowGenerationBusyUi } from "../core/generationTaskUiState.js";
import { hasDisplayableVideoResult } from "../core/rendererNodeResultState.js";
import { videoUiRenderMixin } from "./aigenVideo/uiRenderMixin.js";
import { videoStateSyncMixin } from "./aigenVideo/stateSyncMixin.js";
import { videoTaskOrchestrationMixin } from "./aigenVideo/taskOrchestrationMixin.js";
import { createVideoNodeReferenceInputModule } from "./video-node/referenceInputModule.js";
import { subscribeAssetMentionRegistry } from "../modules/assetMentionRegistry.js";
import { removeCoveredAssetInputRefForConnection } from "../modules/promptAssetInputOverride.js";
import { localPathToUrl, pickResultLocalPath, urlToLocalPath } from "../utils/localMediaPath.js";
import { createGenerationNodeHelpTipController, getGenerationNodeHelpTooltip } from "./generationNodeHelpTip.js";
import { createPromptPresetTriggerController } from "./promptPresetTrigger.js";
import { attachNodePromptExpansion } from "./nodePromptExpansion.js";
import { createModelProviderProfileControl } from "./shared/modelProviderProfileControl.js";
import { syncModelUiSchemaControls } from "./aigenImage/uiSchemaRenderer.js";
import { buildUiSchemaVisibilitySignature } from "./aigenImage/uiSchemaVisibility.js";
import { disposeImageSchemaRatioResizeAnimation, GENERATION_MANUAL_DISPLAY_SIZE_FIELD } from "./shared/generationDisplayPolicy.js";
import { createVideoNodeParameterPanelModule } from "./video-node/parameterPanelModule.js";
import { shouldShowVideoPromptInput } from "./video-node/parameterPanelPresentationPolicy.js";
import { hasRunningHubVideoWorkflowUiField, hasRunningHubVideoWorkflowUiPlacement } from "./video-node/runningHubVideoUiSchema.js";
import { isCustomAiAppManifest, resolveCustomAiAppNodeManifest } from "./shared/rhAiAppNodeBehavior.js";
import { createVideoNodeTaskOrchestrationModule } from "./video-node/taskOrchestrationModule.js";
import { createVideoNodeResultRenderModule } from "./video-node/resultRenderModule.js";
import { createVideoNodePreviewControlsModule } from "./video-node/previewControlsModule.js";
import { hydrateDeferredVideoNodeToolbar, hydrateVideoNodeDeferredDetails, initializeVideoNodePromptDetailsOnMount, renderInitialVideoNodeFooter, disposeVideoNodePromptDetails } from "./video-node/deferredDetailsHydration.js";
import { createVideoNodeUpdatePerf } from "./video-node/videoNodeUpdatePerf.js";
import { buildVideoNodeFooterControlSig, buildVideoNodePromptBoxSizeSig, buildVideoNodePromptUiSig, buildVideoNodeSubmitButtonSig, buildVideoNodeVideoViewSig } from "./video-node/videoNodeUpdateSignatures.js";
import { initializeVideoNodeMediaRuntimeState } from "./video-node/mediaRuntimeState.js";
import { setupPromptBoxResize, syncPromptBoxSizeFromData } from "./promptBoxResizeUi.js";
import { createVideoPromptEditorElements } from "./video-node/promptInputSurface.js";
import { mountSegmentRetakeController } from "./video-node/segmentRetakeController.js";
import { decorateSegmentRetakeParameterNodeData, isSegmentRetakeEditing } from "../modules/videoRetake/segmentRetakeModelPolicy.js";
import { syncNodeFooterAdvancedButtonState } from "./shared/nodeFooterControls.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { createPromptAttachmentButtonHTML } from "./refAttachmentButton.js";
import { getFixedInputSlotConfigFromManifest } from "../modules/fixedInputAssetRefs.js";
import { getFixedInputAcceptForKind, getFixedInputSlotKind, getFixedInputSlotsToReplace } from "./video-node/fixedInputSlotHelpers.js";
import { syncVideoNodeFixedInputSummary } from "./video-node/fixedInputSummarySync.js";
import { getGenerationRatioMediaSize } from "../modules/generationRatioSource.js";
const VIDEO_VIP_MODEL_ID_SET = new Set(VIDEO_VIP_MODEL_IDS);
const VIDEO_VIP_MODEL_NAME_MAP = VIDEO_VIP_MODEL_IDS.reduce((_0x376b1a, _0x42e2ab) => {
  _0x376b1a[_0x42e2ab] = getVipModelDisplayName(_0x42e2ab);
  return _0x376b1a;
}, {});
let _vipSessionRecheckDone = false;
const AI_VIDEO_MIN_SIZE = 150;
const api = {
  buildGenerateVideoRequest: buildGenerateVideoRequest,
  cancelRunningHubWorkflowTask: cancelRunningHubVideoTask,
  fetchVideoFirstFrameThumbFromServer: fetchVideoFirstFrameThumbFromServer,
  fetchVideoMetaFromServer: fetchVideoMetaFromServer,
  generateVideo: generateVideo,
  probeDreaminaVideoTask: probeDreaminaVideoTask,
  resumeAsyncVideoTask: resumeAsyncVideoTask,
  resumeDreaminaVideoTask: resumeDreaminaVideoTask,
  resumeRunningHubVideoTask: resumeRunningHubVideoTask
};
function aigenVideoNodeText(_0x16516b, _0x3def19 = {}) {
  return t("aigenVideoNode." + _0x16516b, _0x3def19);
}
function getVideoAdaptiveRatioLabel() {
  return aigenVideoNodeText("ratio.adaptive");
}
function formatVideoNodeRatioResolutionLabel(_0x434e21 = {}) {
  const _0x3b5165 = String(_0x434e21?.aspectRatio || "").trim();
  const _0x4bdcb9 = !_0x3b5165 || _0x3b5165 === "自适应" || _0x3b5165 === "auto" || _0x3b5165 === "adaptive" ? getVideoAdaptiveRatioLabel() : _0x3b5165;
  return _0x4bdcb9 + " · " + (_0x434e21?.resolution || "1080p");
}
function readStoreState() {
  if (typeof AppStoreDefault.getStateRaw === "function") {
    return AppStoreDefault.getStateRaw();
  } else {
    return AppStoreDefault.getState();
  }
}
function isTerminalGenerationUiState(_0xc16ecd) {
  return isTaskTerminal(_0xc16ecd);
}
function isVideoVipModel(_0x55f132, _0x8e1f99 = "") {
  return isVipModel(_0x55f132, _0x8e1f99);
}
function getVideoVipModelName(_0xafb06b, _0x3fc03e = "") {
  const vipGateModelId = resolveVipGateModelId(_0xafb06b, _0x3fc03e);
  return VIDEO_VIP_MODEL_NAME_MAP[vipGateModelId] || vipGateModelId || aigenVideoNodeText("vip.modelFallback");
}
async function ensureVipSessionRecheck(_0x106ee8, _0x3c8605 = "") {
  if (!isVideoVipModel(_0x106ee8, _0x3c8605)) {
    return;
  }
  if (_vipSessionRecheckDone) {
    return;
  }
  _vipSessionRecheckDone = true;
  if (typeof window.refreshSubscriptionState === "function") {
    try {
      await window.refreshSubscriptionState();
    } catch {}
  }
}
const VIDEO_NODE_MODULE_DEPS = {
  store: AppStoreDefault,
  api: api,
  getDisplayModelName: getDisplayModelName,
  PROVIDERS_META: PROVIDERS_META,
  _handlePillHover: _handlePillHover,
  _handlePillOut: _handlePillOut,
  _syncEdgesOrderFromPills: _syncEdgesOrderFromPills,
  _syncPillLabels: _syncPillLabels,
  _getMentionMenu: _getMentionMenu,
  _closeMentionMenu: _closeMentionMenu,
  VIDEO_TOOLBAR_HTML: VIDEO_TOOLBAR_HTML,
  bindVideoToolbarEvents: bindVideoToolbarEvents,
  showDevToast: showDevToast,
  getImage: getImage,
  startLoading: startLoading,
  stopLoading: stopLoading,
  bindRefThumbHoverPreview: bindRefThumbHoverPreview,
  ensureThumbDecoded: ensureThumbDecoded,
  revealRefThumbMedia: revealRefThumbMedia,
  buildApiUrl: buildApiUrl,
  ensureConfig: ensureConfig,
  getProviderConfig: getProviderConfig,
  saveOutputBlob: saveOutputBlob,
  uploadFile: uploadFile,
  checkLocalMediaExists: checkLocalMediaExists,
  getNodeSpawnPrefs: getNodeSpawnPrefs,
  getAIGenerationNodeSize: getAIGenerationNodeSize,
  getAutoMediaSizeByShortSide: getAutoMediaSizeByShortSide,
  buildSourceMediaNodePayload: buildSourceMediaNodePayload,
  calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
  VideoKeyingController: VideoKeyingControllerDefault,
  generateId: generateId,
  findAvailablePosition: findAvailablePosition,
  getDisplayedMediaSizeFromNode: getDisplayedMediaSizeFromNode,
  checkSlashTrigger: checkSlashTrigger,
  handleSlashKeyboardNavigation: handleSlashKeyboardNavigation,
  closeSlashMenu: closeSlashMenu,
  activateMenuKeyboard: activateMenuKeyboard,
  isVideoVipModel: isVideoVipModel,
  getVideoVipModelName: getVideoVipModelName,
  ensureVipSessionRecheck: ensureVipSessionRecheck,
  VIDEO_VIP_MODEL_IDS: VIDEO_VIP_MODEL_IDS,
  VIDEO_VIP_MODEL_ID_SET: VIDEO_VIP_MODEL_ID_SET,
  VIDEO_VIP_MODEL_NAME_MAP: VIDEO_VIP_MODEL_NAME_MAP,
  readStoreState: readStoreState
};
export class AIGenVideoNode {
  constructor(_0x9b5fc8) {
    this._data = _0x9b5fc8;
    this.nodeId = _0x9b5fc8.id;
    this.previewEl = null;
    this.videoEl = null;
    this.refBarEl = null;
    this.promptEl = null;
    this.btnEl = null;
    this.footerEl = null;
    this._promptPanel = null;
    this._promptInputWrap = null;
    this._promptResizeHandle = null;
    this._isPromptBoxResizing = false;
    this._promptResizeCleanup = null;
    this._qualityBtns = [];
    this._attachBtnIcon = null;
    this._lastImgKey = null;
    this._lastFooterSig = null;
    this._lastFooterControlSig = null;
    this._lastPromptContentSig = null;
    this._lastPromptUiSig = null;
    this._lastPromptBoxSizeSig = null;
    this._lastSubmitButtonSig = null;
    this._lastEdgeSig = null;
    this._lastRefModeSig = "";
    this._v5RefUploadInput = null;
    this._v5RefUploadSlot = "";
    this._v5RefUploadAnchorNodeId = "";
    this._fixedSlotRefThumbObjectUrls = new Map();
    this._ltxRefUploadInput = null;
    this._ltxRefUploadSlot = "";
    this._ltxRefUploadAnchorNodeId = "";
    this._adaptiveSrcRetryToken = 0;
    this._refThumbObjectUrls = new Map();
    this._lastSpecialModeSig = "";
    this._lastSubtractSubjectSig = "";
    this._renderRefBarLock = null;
    this._renderRefBarPending = false;
    this._ratioAnimTimer = null;
    this._ratioFlipAnim = null;
    this._rhAbortController = null;
    this._rhTaskId = null;
    this._rhApiKey = null;
    this._rhCancelRequested = false;
    this._rhResumeAbortController = null;
    this._rhResumeTaskId = "";
    this._rhResumePromise = null;
    this._asyncResumeAbortController = null;
    this._asyncResumeTaskId = "";
    this._asyncResumePromise = null;
    this._statusOverlayEl = null;
    this._lastAdaptiveEdgeSig = null;
    this._lastVideoViewSig = null;
    this._lastHasInputConnections = null;
    initializeVideoNodeMediaRuntimeState(this, _0x9b5fc8, AppStoreDefault);
    this._vipSelectionRetryInProgress = false;
    this._assetMentionRegistryUnsubscribe = null;
    this._assetMentionRegistryRefreshPending = false;
    this._generationNodeHelpTip = null;
    this._modelProviderProfileControl = null;
    this._uiSchemaCleanup = null;
    this._footerControllerCleanup = null;
    this._videoSubmitInFlight = false;
    this._unsubscribeLocale = null;
    this._videoToolbarCleanup = null;
  }
  get isNoResult() {
    return !hasDisplayableVideoResult(this._data);
  }
  _syncNoResultClass() {
    if (!this._root?.classList) {
      return;
    }
    if (this.isNoResult) {
      this._root.classList.add("no-result");
    } else {
      this._root.classList.remove("no-result");
    }
  }
  _syncLocaleTexts() {
    if (this.promptEl) {
      this.promptEl.dataset.placeholder = aigenVideoNodeText("prompt.placeholder");
    }
    this._promptPanel?.querySelector(".generation-node-help-tip")?.setAttribute("aria-label", aigenVideoNodeText("help.ariaLabel"));
    this._syncPreviewControlLocaleTexts?.();
  }
  _deferVideoMediaRefresh() {
    this._deferredVideoViewRefreshPending = true;
    const _0x485952 = this._showDeferredVideoPosterPreview?.() === true;
    if (!_0x485952 && this._placeholderEl) {
      this._placeholderEl.style.display = "flex";
    }
    this._setVideoOverlaysVisible?.(false);
  }
  _loadVideoWhenMediaReady() {
    const _0x4ba341 = this._rendererMediaDeferred === true && !this._mustRenderTerminalVideoState?.(this._data);
    if (_0x4ba341) {
      return this._deferVideoMediaRefresh();
    }
    this._loadAndDisplayVideo();
  }
  _schedulePreviewVideoOverlays() {
    const _0x566fd7 = () => {
      if (this._rendererMediaDeferred !== true && this.previewEl?.isConnected !== false) {
        this._ensurePreviewVideoOverlays();
      }
    };
    if (typeof globalThis.requestIdleCallback === "function") {
      globalThis.requestIdleCallback(_0x566fd7, {
        timeout: 1200
      });
    } else {
      (globalThis.requestAnimationFrame || globalThis.setTimeout)(_0x566fd7);
    }
  }
  _renderRefBarWhenMediaReady() {
    if (this._rendererMediaDeferred === true || this._rendererDetailsDeferred === true) {
      this._renderRefBarPendingWhenVisible = true;
    } else {
      this._renderRefBar();
    }
  }
  mount() {
    this._videoToolbarCleanup?.();
    this._videoToolbarCleanup = null;
    if (typeof this._normalizeDreaminaNodeData === "function") {
      this._data = this._normalizeDreaminaNodeData(this._data, {
        syncStore: true
      }) || this._data;
    }
    const element = document.createElement("div");
    if (this.isNoResult) {
      element.classList.add("no-result");
    }
    this._root = element;
    element.classList.add("aigen-node-root", "aigen-video-root");
    if (this._rendererThinVideoHydration === true) {
      this._deferredToolbarMarkupPending = true;
    } else {
      element.innerHTML = VIDEO_TOOLBAR_HTML;
    }
    this.previewEl = document.createElement("div");
    this.previewEl.className = "img-node-preview aigen-node-preview-fill aigen-video-preview";
    const element2 = document.createElement("div");
    element2.className = "img-node-placeholder";
    Object.assign(element2.style, {
      display: "flex",
      flexDirection: "column",
      alignItems: "center",
      gap: "8px",
      color: "var(--text-muted)",
      pointerEvents: "none",
      userSelect: "none"
    });
    element2.innerHTML = "\n            <svg class=\"placeholder-icon-svg\" width=\"40\" height=\"40\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.2\" style=\"transition:all 0.2s;\">\n                <path d=\"M23 7l-7 5 7 5V7z\"/><rect x=\"1\" y=\"5\" width=\"15\" height=\"14\" rx=\"2\" ry=\"2\"/>\n            </svg>";
    this.previewEl.appendChild(element2);
    this._placeholderEl = element2;
    syncPreviewNodeLoading(this.nodeId, this.previewEl, this._getPreviewGenerateButtonLoadingOptions?.());
    if (this._rendererMediaDeferred !== true) {
      if (this._rendererThinVideoHydration !== true) {
        this._ensurePreviewVideoOverlays();
      }
    }
    element.appendChild(this.previewEl);
    const element3 = document.createElement("div");
    element3.className = "node-resizer";
    element.appendChild(element3);
    if (!isSegmentRetakeEditing(this._data)) {
      this._loadVideoWhenMediaReady();
    }
    if (typeof this._maybeResumeDreaminaTaskImpl === "function") {
      queueMicrotask(() => {
        if (readStoreState().nodes?.[this.nodeId]) {
          this._maybeResumeDreaminaTaskImpl();
        }
      });
    }
    if (typeof this._maybeResumeRunningHubTaskImpl === "function") {
      queueMicrotask(() => {
        if (readStoreState().nodes?.[this.nodeId]) {
          this._maybeResumeRunningHubTaskImpl();
        }
      });
    }
    if (typeof this._maybeResumeAsyncTaskImpl === "function") {
      queueMicrotask(() => {
        if (readStoreState().nodes?.[this.nodeId]) {
          this._maybeResumeAsyncTaskImpl();
        }
      });
    }
    this.previewEl.addEventListener("mouseenter", () => {
      this.activatePreviewHoverPlayback();
    });
    this.previewEl.addEventListener("mouseleave", () => {
      const storeState = readStoreState();
      const videoClip = storeState.videoClip;
      if (videoClip && videoClip.active && videoClip.nodeId === this.nodeId) {
        return;
      }
      const _data = storeState.nodes[this.nodeId] || this._data || {};
      if (_data.isVideosExpanded) {
        return;
      }
      this._deactivatePreviewHoverPlayback();
    });
    const element4 = document.createElement("div");
    element4.className = "text-prompt-panel";
    this._promptPanel = element4;
    element4.addEventListener("pointerdown", event_31b78e => {
      event_31b78e.stopPropagation();
    });
    this.refBarEl = document.createElement("div");
    this.refBarEl.className = "node-ref-bar";
    this.refBarEl.innerHTML = createPromptAttachmentButtonHTML({
      stroke: "var(--white-90)"
    });
    element4.appendChild(this.refBarEl);
    this.refBarEl.addEventListener("pointerdown", event_5db3c4 => {
      if (event_5db3c4.target.closest(".prompt-attachment-btn, .ref-thumb-wrap, .ref-thumb-delete")) {
        event_5db3c4.stopPropagation();
      }
    });
    this.refBarEl.addEventListener("click", event => {
      if (handleRefThumbDeleteClick(this, event)) {
        return;
      }
      const _0x431d38 = event.target.closest(".prompt-attachment-btn");
      if (!_0x431d38) {
        return;
      }
      event.stopPropagation();
      event.preventDefault();
      const pickConnectMode = AppStoreDefault.getState().pickConnectMode;
      if (pickConnectMode?.active && pickConnectMode.sourceNodeId === this.nodeId) {
        AppStoreDefault.setPickConnectMode({
          active: false
        });
      } else {
        AppStoreDefault.setPickConnectMode({
          active: true,
          sourceNodeId: this.nodeId,
          handleDirection: "left"
        });
      }
    });
    this._unbindRefThumbHoverPreview = bindRefThumbHoverPreview(this.refBarEl);
    this._v5RefUploadInput = document.createElement("input");
    this._v5RefUploadInput.type = "file";
    this._v5RefUploadInput.accept = "*/*";
    this._v5RefUploadInput.style.display = "none";
    element4.appendChild(this._v5RefUploadInput);
    this._v5RefUploadInput.addEventListener("change", async _0x31dc0f => {
      const _0x20f4c3 = _0x31dc0f.target.files?.[0];
      const _v5RefUploadSlot = this._v5RefUploadSlot;
      const _v5RefUploadAnchorNodeId = this._v5RefUploadAnchorNodeId;
      if (!_0x20f4c3 || !_v5RefUploadSlot || !_v5RefUploadAnchorNodeId) {
        this._v5RefUploadInput.value = "";
        return;
      }
      try {
        const currentProjectId = window.currentProjectId || "default_v2_project";
        const response_565c5b = await uploadFile(_0x20f4c3, currentProjectId);
        const url = response_565c5b?.url || "";
        if (!url) {
          throw new Error(aigenVideoNodeText("upload.noFileUrl"));
        }
        const state = AppStoreDefault.getState();
        const _0x14580c = state.nodes?.[_v5RefUploadAnchorNodeId];
        if (!_0x14580c) {
          throw new Error(aigenVideoNodeText("upload.anchorMissing"));
        }
        const resultLocalPath = pickResultLocalPath(response_565c5b) || urlToLocalPath(url);
        const fixedInputSlotKind = getFixedInputSlotKind(_0x14580c, _v5RefUploadSlot);
        const _0xde7689 = fixedInputSlotKind === "video";
        const _0x151db2 = fixedInputSlotKind === "image";
        if (_0xde7689 && !_0x20f4c3.type.startsWith("video/")) {
          throw new Error(aigenVideoNodeText("upload.videoOnly"));
        }
        if (_0x151db2 && !_0x20f4c3.type.startsWith("image/")) {
          throw new Error(aigenVideoNodeText("upload.imageOnly"));
        }
        if (!_0xde7689 && !_0x151db2) {
          throw new Error(aigenVideoNodeText("upload.unsupportedAsset"));
        }
        const _0x3553e3 = _0xde7689 ? "source-video" : "source-image";
        let _0x4b77bb = 300;
        let _0x2e3df9 = 300;
        if (_0xde7689) {
          const element5 = document.createElement("video");
          element5.src = URL.createObjectURL(_0x20f4c3);
          await new Promise(_0x91f8e4 => {
            element5.onloadedmetadata = () => {
              const videoWidth = element5.videoWidth || 420;
              const videoHeight = element5.videoHeight || 260;
              const _0xe4239f = Math.min(videoWidth, videoHeight);
              const _0x4a146a = 300 / (_0xe4239f || 1);
              _0x4b77bb = Math.round(videoWidth * _0x4a146a);
              _0x2e3df9 = Math.round(videoHeight * _0x4a146a);
              URL.revokeObjectURL(element5.src);
              _0x91f8e4();
            };
            element5.onerror = () => {
              URL.revokeObjectURL(element5.src);
              _0x91f8e4();
            };
          });
        } else if (_0x151db2) {
          const image = new Image();
          await new Promise(_0xb3ae8 => {
            image.onload = () => {
              const naturalWidth = image.naturalWidth || 260;
              const naturalHeight = image.naturalHeight || 260;
              const _0x1464eb = Math.min(naturalWidth, naturalHeight);
              const _0x3e86fa = 300 / (_0x1464eb || 1);
              _0x4b77bb = Math.round(naturalWidth * _0x3e86fa);
              _0x2e3df9 = Math.round(naturalHeight * _0x3e86fa);
              _0xb3ae8();
            };
            image.onerror = () => {
              _0xb3ae8();
            };
            image.src = url;
          });
        }
        const {
          spacing: spacing,
          direction: direction,
          avoidOverlap: avoidOverlap
        } = getNodeSpawnPrefs();
        const _0x5eb612 = direction === "down" ? "down" : "left";
        const _0x157b03 = Number(_0x14580c.x) || 0;
        const _0x1d0225 = Number(_0x14580c.y) || 0;
        const _0x52f575 = Number(_0x14580c.width) || 360;
        const _0x2e2cd7 = Number(_0x14580c.height) || 360;
        const _0x45bebf = _0x157b03 - spacing - _0x4b77bb;
        const _0x2de10b = _0x5eb612 === "down" ? _0x1d0225 + _0x2e2cd7 + spacing : _0x1d0225 + Math.round((_0x2e2cd7 - _0x2e3df9) / 2);
        const _0x566ce5 = avoidOverlap ? findAvailablePosition(state.nodes || {}, _0x45bebf, _0x2de10b, _0x4b77bb, _0x2e3df9, spacing, _0x5eb612) : {
          x: _0x45bebf,
          y: _0x2de10b
        };
        const fixedInputSlotsToReplace = getFixedInputSlotsToReplace(_0x14580c, _v5RefUploadSlot);
        AppStoreDefault.batch(() => {
          const incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId);
          for (const _0x3268e2 of incomingEdges) {
            if (fixedInputSlotsToReplace.has(String(_0x3268e2?.refSlot || ""))) {
              AppStoreDefault.removeEdge(_0x3268e2.id);
            }
          }
          const id = generateId("node");
          const _0x33ad6e = {
            id: id,
            type: _0x3553e3,
            x: _0x566ce5.x,
            y: _0x566ce5.y,
            width: _0x4b77bb,
            height: _0x2e3df9,
            src: url,
            localPath: resultLocalPath,
            assetId: response_565c5b.assetId || "",
            originalLocalPath: response_565c5b.originalLocalPath || response_565c5b.localPath || "",
            posterLocalPath: response_565c5b.posterLocalPath || "",
            waveformLocalPath: response_565c5b.waveformLocalPath || "",
            derivativeStatus: response_565c5b.derivativeStatus || response_565c5b.status || "",
            mediaTaskId: response_565c5b.mediaTaskId || "",
            mediaTaskKind: response_565c5b.mediaTaskKind || "",
            mediaTaskStatus: response_565c5b.mediaTaskStatus || "",
            mediaTaskProgress: Number(response_565c5b.mediaTaskProgress || 0) || 0,
            mediaTaskError: response_565c5b.mediaTaskError || "",
            fileName: response_565c5b.filename || _0x20f4c3.name || "",
            thumbUrl: response_565c5b.posterUrl || response_565c5b.thumbUrl || null,
            ...(!_0xde7689 ? buildCanvasLocalImageFields(response_565c5b, {
              includeSrc: true
            }) : {})
          };
          if (_0xde7689) {
            _0x33ad6e.name = _0x20f4c3.name || (_v5RefUploadSlot === "videoMask" ? aigenVideoNodeText("inputNames.maskVideo") : aigenVideoNodeText("inputNames.sourceVideo"));
          }
          removeCoveredAssetInputRefForConnection({
            targetId: this.nodeId,
            sourceKind: _0xde7689 ? "video" : "image",
            refSlot: _v5RefUploadSlot
          });
          AppStoreDefault.addNode(_0x33ad6e);
          AppStoreDefault.addEdge({
            id: generateId("edge"),
            sourceId: id,
            targetId: this.nodeId,
            refSlot: _v5RefUploadSlot
          });
          AppStoreDefault.setSelectedNodes([this.nodeId]);
        });
        this._updateSubmitButtonState();
        if (_0xde7689) {
          try {
            const _0x124acb = localPathToUrl(resultLocalPath);
            const videoFirstFrameThumbFromServer = await fetchVideoFirstFrameThumbFromServer(_0x124acb);
            const _0x5e2739 = String(videoFirstFrameThumbFromServer?.url || "").trim();
            if (_0x5e2739) {
              const _0x4e0916 = AppStoreDefault.getState().nodes?.[newNodeId];
              if (_0x4e0916) {
                AppStoreDefault.updateNodeData(newNodeId, {
                  thumbUrl: _0x5e2739,
                  videoThumbSrc: _0x124acb
                });
              }
            }
          } catch {}
        }
        if (!_0xde7689) {}
      } catch (error_2e5952) {
        window.showToast?.(error_2e5952?.message || aigenVideoNodeText("upload.failedRetry"), "error");
      } finally {
        this._v5RefUploadInput.value = "";
        this._v5RefUploadSlot = "";
        this._v5RefUploadAnchorNodeId = "";
      }
    });
    this._ltxRefUploadInput = document.createElement("input");
    this._ltxRefUploadInput.type = "file";
    this._ltxRefUploadInput.accept = "*/*";
    this._ltxRefUploadInput.style.display = "none";
    element4.appendChild(this._ltxRefUploadInput);
    this._ltxRefUploadInput.addEventListener("change", async _0x42720d => {
      const _0x33cd33 = _0x42720d.target.files?.[0];
      const _ltxRefUploadSlot = this._ltxRefUploadSlot;
      const _ltxRefUploadAnchorNodeId = this._ltxRefUploadAnchorNodeId;
      if (!_0x33cd33 || !_ltxRefUploadSlot || !_ltxRefUploadAnchorNodeId) {
        this._ltxRefUploadInput.value = "";
        return;
      }
      try {
        const currentProjectId = window.currentProjectId || "default_v2_project";
        const response_404d14 = await uploadFile(_0x33cd33, currentProjectId);
        const url = response_404d14?.url || "";
        if (!url) {
          throw new Error(aigenVideoNodeText("upload.noFileUrl"));
        }
        const state = AppStoreDefault.getState();
        const _0x1495e1 = state.nodes?.[_ltxRefUploadAnchorNodeId];
        if (!_0x1495e1) {
          throw new Error(aigenVideoNodeText("upload.anchorMissing"));
        }
        const resultLocalPath = pickResultLocalPath(response_404d14) || urlToLocalPath(url);
        const fixedInputSlotKind = getFixedInputSlotKind(_0x1495e1, _ltxRefUploadSlot);
        const _0x286237 = fixedInputSlotKind === "image";
        const _0x277eff = fixedInputSlotKind === "video";
        const _0x1fb2f7 = fixedInputSlotKind === "audio";
        if (_0x286237 && !_0x33cd33.type.startsWith("image/")) {
          throw new Error(aigenVideoNodeText("upload.imageOnly"));
        }
        if (_0x277eff && !_0x33cd33.type.startsWith("video/")) {
          throw new Error(aigenVideoNodeText("upload.videoOnly"));
        }
        if (_0x1fb2f7 && !_0x33cd33.type.startsWith("audio/")) {
          throw new Error(aigenVideoNodeText("upload.audioOnly"));
        }
        if (!_0x286237 && !_0x277eff && !_0x1fb2f7) {
          throw new Error(aigenVideoNodeText("upload.unsupportedAsset"));
        }
        const _0x4c3a21 = _0x1fb2f7 ? "source-audio" : _0x277eff ? "source-video" : "source-image";
        let _0x29b593 = _0x1fb2f7 ? 320 : _0x277eff ? 360 : 300;
        let _0x3cc819 = _0x1fb2f7 ? 140 : _0x277eff ? 220 : 300;
        if (_0x286237) {
          const image = new Image();
          await new Promise(_0x1ba876 => {
            image.onload = () => {
              const naturalWidth = image.naturalWidth || 260;
              const naturalHeight = image.naturalHeight || 260;
              const _0x2d8cd1 = Math.min(naturalWidth, naturalHeight);
              const _0xe5c5 = 300 / (_0x2d8cd1 || 1);
              _0x29b593 = Math.round(naturalWidth * _0xe5c5);
              _0x3cc819 = Math.round(naturalHeight * _0xe5c5);
              _0x1ba876();
            };
            image.onerror = () => _0x1ba876();
            image.src = url;
          });
        }
        const {
          spacing: spacing,
          direction: direction,
          avoidOverlap: avoidOverlap
        } = getNodeSpawnPrefs();
        const _0x5a699a = direction === "down" ? "down" : "left";
        const _0x47fbac = Number(_0x1495e1.x) || 0;
        const _0x12e3b2 = Number(_0x1495e1.y) || 0;
        const _0x42ead4 = Number(_0x1495e1.width) || 360;
        const _0x18000e = Number(_0x1495e1.height) || 360;
        const _0x580fe0 = _0x47fbac - spacing - _0x29b593;
        const _0x26fb5e = _0x5a699a === "down" ? _0x12e3b2 + _0x18000e + spacing : _0x12e3b2 + Math.round((_0x18000e - _0x3cc819) / 2);
        const _0x70429d = avoidOverlap ? findAvailablePosition(state.nodes || {}, _0x580fe0, _0x26fb5e, _0x29b593, _0x3cc819, spacing, _0x5a699a) : {
          x: _0x580fe0,
          y: _0x26fb5e
        };
        const fixedInputSlotsToReplace = getFixedInputSlotsToReplace(_0x1495e1, _ltxRefUploadSlot);
        AppStoreDefault.batch(() => {
          const incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId);
          for (const _0x1c8c1a of incomingEdges) {
            if (fixedInputSlotsToReplace.has(String(_0x1c8c1a?.refSlot || ""))) {
              AppStoreDefault.removeEdge(_0x1c8c1a.id);
            }
          }
          const id = generateId("node");
          const _0x5cea4e = {
            id: id,
            type: _0x4c3a21,
            x: _0x70429d.x,
            y: _0x70429d.y,
            width: _0x29b593,
            height: _0x3cc819,
            src: url,
            localPath: resultLocalPath,
            assetId: response_404d14.assetId || "",
            originalLocalPath: response_404d14.originalLocalPath || response_404d14.localPath || "",
            posterLocalPath: response_404d14.posterLocalPath || "",
            waveformLocalPath: response_404d14.waveformLocalPath || "",
            derivativeStatus: response_404d14.derivativeStatus || response_404d14.status || "",
            mediaTaskId: response_404d14.mediaTaskId || "",
            mediaTaskKind: response_404d14.mediaTaskKind || "",
            mediaTaskStatus: response_404d14.mediaTaskStatus || "",
            mediaTaskProgress: Number(response_404d14.mediaTaskProgress || 0) || 0,
            mediaTaskError: response_404d14.mediaTaskError || "",
            fileName: response_404d14.filename || _0x33cd33.name || ""
          };
          if (!_0x1fb2f7 && !_0x277eff) {
            Object.assign(_0x5cea4e, buildCanvasLocalImageFields(response_404d14, {
              includeSrc: true
            }));
          }
          if (_0x1fb2f7) {
            _0x5cea4e.name = _0x33cd33.name || aigenVideoNodeText("inputNames.sourceAudio");
          }
          if (_0x277eff) {
            _0x5cea4e.name = _0x33cd33.name || aigenVideoNodeText("inputNames.sourceVideo");
          }
          removeCoveredAssetInputRefForConnection({
            targetId: this.nodeId,
            sourceKind: _0x1fb2f7 ? "audio" : _0x277eff ? "video" : "image",
            refSlot: _ltxRefUploadSlot
          });
          AppStoreDefault.addNode(_0x5cea4e);
          AppStoreDefault.addEdge({
            id: generateId("edge"),
            sourceId: id,
            targetId: this.nodeId,
            refSlot: _ltxRefUploadSlot
          });
          AppStoreDefault.setSelectedNodes([this.nodeId]);
        });
        this._updateSubmitButtonState();
      } catch (error_4fcde8) {
        window.showToast?.(error_4fcde8?.message || aigenVideoNodeText("upload.failedRetry"), "error");
      } finally {
        this._ltxRefUploadInput.value = "";
        this._ltxRefUploadSlot = "";
        this._ltxRefUploadAnchorNodeId = "";
      }
    });
    this.refBarEl.addEventListener("click", event => {
      const _0xbc3c55 = event.target.closest(".rh-v5-ref-box");
      if (!_0xbc3c55) {
        return;
      }
      const _0x16553e = AppStoreDefault.getState().nodes?.[this.nodeId];
      const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(_0x16553e || {});
      if (!fixedInputSlotConfigFromManifest) {
        return;
      }
      const _0x365e8b = event.target.closest(".ref-thumb-delete");
      if (_0x365e8b) {
        event.stopPropagation();
        event.preventDefault();
        const edgeId = _0xbc3c55.dataset.edgeId || "";
        if (edgeId) {
          AppStoreDefault.removeEdge(edgeId);
          this._updateSubmitButtonState();
        }
        return;
      }
      event.stopPropagation();
      event.preventDefault();
      const slot = _0xbc3c55.dataset.slot || "";
      if (!slot) {
        return;
      }
      const _0x213749 = fixedInputSlotConfigFromManifest.slotKindById?.[slot] || "";
      if (!_0x213749 || !fixedInputSlotConfigFromManifest.visibleSlots.includes(slot)) {
        return;
      }
      const fixedInputAcceptForKind = getFixedInputAcceptForKind(_0x213749);
      if (_0x213749 === "audio") {
        this._ltxRefUploadSlot = slot;
        this._ltxRefUploadAnchorNodeId = this.nodeId;
        this._ltxRefUploadInput.accept = fixedInputAcceptForKind;
        this._ltxRefUploadInput.click();
        return;
      }
      this._v5RefUploadSlot = slot;
      this._v5RefUploadAnchorNodeId = this.nodeId;
      this._v5RefUploadInput.accept = fixedInputAcceptForKind;
      this._v5RefUploadInput.click();
    });
    const {
      inputWrap: inputWrap,
      promptEl: promptEl
    } = createVideoPromptEditorElements({
      documentObject: document,
      placeholder: aigenVideoNodeText("prompt.placeholder")
    });
    this._promptInputWrap = inputWrap;
    this.promptEl = promptEl;
    this._flushPromptHtmlCommit = () => flushPromptHtmlCommit(this);
    this.promptEl.addEventListener("input", _0x1e4faa => {
      schedulePromptHtmlCommit(this);
      this._checkAtTrigger(_0x1e4faa);
      checkSlashTrigger(_0x1e4faa, {
        promptEl: this.promptEl,
        nodeType: this._data.type,
        nodeId: this.nodeId,
        onGenerate: (_0x1c6c44, _0x1f2767) => this._onGenerate(_0x1c6c44, _0x1f2767)
      });
      if (shouldSkipPromptTriggerForBulkInput(_0x1e4faa)) {
        return;
      }
      _syncEdgesOrderFromPills(this);
      this._updateSubmitButtonState();
    });
    this.promptEl.addEventListener("blur", () => {
      flushPromptHtmlCommit(this);
    });
    this.promptEl.addEventListener("mouseover", _0x39b862 => {
      _handlePillHover(_0x39b862, this);
    });
    this.promptEl.addEventListener("mouseout", _0xd2b613 => {
      _handlePillOut(_0xd2b613, this);
    });
    this.promptEl.addEventListener("keydown", event_4a246b => {
      if (handlePromptSelectAll(this, event_4a246b)) {
        return;
      }
      if (_handleMentionMenuKeyboard(event_4a246b)) {
        return;
      }
      if (handleSlashKeyboardNavigation(event_4a246b)) {
        return;
      }
      if (shouldSubmitPromptByKeyboard(event_4a246b)) {
        event_4a246b.preventDefault();
        flushPromptHtmlCommit(this);
        this.btnEl?.click();
        return;
      }
      _handlePillKeyboard(this, event_4a246b);
    });
    this.promptEl.addEventListener("paste", _0x2ebee4 => {
      handlePromptPaste(this, _0x2ebee4);
    });
    element4.appendChild(inputWrap);
    this._promptPresetTrigger = createPromptPresetTriggerController({
      panel: element4,
      getPromptEl: () => this.promptEl,
      getNodeType: () => this._data?.type,
      getNodeId: () => this.nodeId,
      onGenerate: (_0x49f125, _0x37d251) => this._onGenerate(_0x49f125, _0x37d251)
    });
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
    initializeVideoNodePromptDetailsOnMount(this, {
      sanitizePromptHtml: sanitizePromptHtml
    });
    this._data = syncVideoNodeFixedInputSummary({
      nodeId: this.nodeId,
      nodeData: this._data,
      promptEl: this.promptEl,
      syncStore: false
    }).nodeData || this._data;
    const element5 = document.createElement("div");
    element5.className = "prompt-panel-footer";
    this.footerEl = element5;
    renderInitialVideoNodeFooter(this, element5);
    element4.appendChild(element5);
    element.appendChild(element4);
    attachNodePromptExpansion(this, {
      panel: element4
    });
    if (isSegmentRetakeEditing(this._data)) {
      mountSegmentRetakeController(this, {
        root: element,
        promptPanel: element4
      });
    }
    this._renderRefBarWhenMediaReady();
    if (!this._rendererDetailsDeferred) {
      this._syncInitialUpdateSignatures(this._data);
    }
    this._assetMentionRegistryUnsubscribe?.();
    this._assetMentionRegistryUnsubscribe = subscribeAssetMentionRegistry(() => {
      if (this._assetMentionRegistryRefreshPending) {
        return;
      }
      this._assetMentionRegistryRefreshPending = true;
      queueMicrotask(() => {
        this._assetMentionRegistryRefreshPending = false;
        if (!AppStoreDefault.getState().nodes?.[this.nodeId]) {
          return;
        }
        if (this._rendererDetailsDeferred) {
          return;
        }
        _rehydratePromptPills(this);
        this._renderRefBar();
        this._updateSubmitButtonState();
      });
    });
    const _0x54b917 = element.querySelector(".node-floating-toolbar");
    if (this._rendererDetailsDeferred) {
      this._deferredToolbarEl = _0x54b917;
    } else {
      this._videoToolbarCleanup = bindVideoToolbarEvents(_0x54b917, this._data);
    }
    if (element3) {
      element3.addEventListener("pointerdown", _0x144d82 => {
        const _0x2f0879 = AppStoreDefault.getStateRaw().ui?.imageVideoNodeResizeEnabled === true;
        const _0x1fb2c9 = document.getElementById("v2-wrap")?.classList.contains("v2-media-node-resize-enabled");
        if (!_0x2f0879 || !_0x1fb2c9) {
          return;
        }
        if (_0x144d82.button !== 0) {
          return;
        }
        startNodeResizePreview({
          event: _0x144d82,
          nodeId: this.nodeId,
          getNode: () => AppStoreDefault.getStateRaw().nodes?.[this.nodeId] || this._data,
          getViewport: () => AppStoreDefault.getStateRaw().viewport,
          resolveSize: ({
            startWidth: _0x56f08e,
            startHeight: _0x2afae2,
            dx: _0xe3c2c0,
            dy: _0x137d17
          }) => {
            const _0x4f0934 = _0x56f08e / _0x2afae2;
            const _0x50eb95 = Math.max(_0xe3c2c0 / _0x56f08e, _0x137d17 / _0x2afae2);
            const _0x4a5329 = Math.max(AI_VIDEO_MIN_SIZE / _0x56f08e, AI_VIDEO_MIN_SIZE / _0x2afae2);
            const _0x18fbee = Math.max(_0x4a5329, 1 + _0x50eb95);
            const _0x55ab00 = Math.max(AI_VIDEO_MIN_SIZE, Math.round(_0x56f08e * _0x18fbee));
            const _0x36d71a = Math.max(AI_VIDEO_MIN_SIZE, Math.round(_0x55ab00 / _0x4f0934));
            return {
              width: _0x55ab00,
              height: _0x36d71a
            };
          },
          buildFinalPatch: ({
            startNode: _0x280393,
            startSize: _0x394fe8,
            finalSize: _0x22719f
          }) => {
            const _0x2b6225 = Math.round(Number(_0x394fe8?.width) || 0) !== Math.round(Number(_0x22719f?.width) || 0) || Math.round(Number(_0x394fe8?.height) || 0) !== Math.round(Number(_0x22719f?.height) || 0);
            return {
              ...(_0x280393?.needsAutoResize ? {
                needsAutoResize: false
              } : {}),
              ...(_0x2b6225 ? {
                [GENERATION_MANUAL_DISPLAY_SIZE_FIELD]: true
              } : {})
            };
          },
          applyPatch: _0x51876a => AppStoreDefault.updateNodeData(this.nodeId, _0x51876a),
          commit: commit
        });
      });
    }
    this._attachBtnIcon = this.refBarEl.querySelector(".btn-icon");
    if (!this._rendererDetailsDeferred) {
      this._updateSubmitButtonState();
    }
    return element;
  }
  _initPromptPills() {
    _rehydratePromptPills(this);
  }
  _syncPromptBoxSizeFromData(_0x23e99f = this._data) {
    syncPromptBoxSizeFromData(this, _0x23e99f);
  }
  _setupPromptBoxResize() {
    setupPromptBoxResize(this, {
      store: AppStoreDefault,
      getStateSnapshot: () => typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState()
    });
  }
  _syncPromptInputVisibility(payload = this._data) {
    if (!this._promptInputWrap) {
      return true;
    }
    const _0x5875ce = typeof this._resolveModelExecution === "function" ? this._resolveModelExecution(payload?.model, payload?.provider) : null;
    const shouldShowVideoPromptInput2 = shouldShowVideoPromptInput(_0x5875ce?.modelManifest);
    if (this._promptInputWrap.hidden !== !shouldShowVideoPromptInput2) {
      this._promptInputWrap.hidden = !shouldShowVideoPromptInput2;
    }
    if (this._promptInputWrap.classList?.contains?.("is-hidden-by-model") !== !shouldShowVideoPromptInput2) {
      this._promptInputWrap.classList?.toggle("is-hidden-by-model", !shouldShowVideoPromptInput2);
    }
    if (this.promptEl) {
      const _0x41aa28 = shouldShowVideoPromptInput2 ? "true" : "false";
      const _0x3ea560 = shouldShowVideoPromptInput2 ? "false" : "true";
      if (this.promptEl.contentEditable !== _0x41aa28) {
        this.promptEl.contentEditable = _0x41aa28;
      }
      if (this.promptEl.getAttribute?.("aria-hidden") !== _0x3ea560) {
        this.promptEl.setAttribute?.("aria-hidden", _0x3ea560);
      }
      if (!shouldShowVideoPromptInput2 && document.activeElement === this.promptEl) {
        this.promptEl.blur?.();
      }
    }
    return shouldShowVideoPromptInput2;
  }
  _buildFooterSig(payload = this._data) {
    const _0x4a633d = typeof this._isDreaminaVideoNode === "function" && this._isDreaminaVideoNode(payload) ? (payload.dreaminaRouteMode || "") + "|" + (this._getDreaminaReferenceSummary?.(payload)?.signature || "") : "";
    return (payload.model || "") + "|" + (payload.provider || "") + "|" + (payload.rhSpecialMode || "") + "|" + (payload.rhBerniniInputMode || "") + "|" + _0x4a633d + "|" + (payload?.segmentRetake?.phase || "") + "|" + buildUiSchemaVisibilitySignature(payload.model, payload);
  }
  refreshModelRegistryUi() {
    if (this._rendererDetailsDeferred === true || !this.footerEl) {
      return false;
    }
    this._renderFooter(this.footerEl);
    this._lastFooterSig = this._buildFooterSig(this._data);
    this._updateSubmitButtonState();
    return true;
  }
  _buildRefBarSignatures(payload = this._data, _0x15d34a = null) {
    let incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId);
    if (_0x15d34a) {
      incomingEdges = incomingEdges.filter(_0x116d06 => _0x116d06?.targetId === this.nodeId);
    }
    const nodes = readStoreState().nodes || {};
    const _0x235c3f = incomingEdges.map(_0x1620f7 => {
      const _0x570d03 = nodes?.[_0x1620f7.sourceId] || null;
      const _0x1a06e7 = typeof this._getRefSourceStateKey === "function" ? this._getRefSourceStateKey(_0x570d03, _0x1620f7) : "";
      return _0x1620f7.id + ":" + _0x1620f7.sourceId + ":" + (_0x1620f7.refSlot || "") + ":" + (_0x1620f7.sourceMediaKey || "") + ":" + _0x1a06e7;
    }).join("|");
    const _0x31765f = _0x15d34a ? String(_0x15d34a.visibilityLayoutKey || _0x15d34a.visibleSlots?.join("|") || "") : "";
    return {
      inEdges: incomingEdges,
      sig: _0x235c3f,
      refModeSig: (payload?.model || "") + "|" + (payload?.provider || "") + "|" + _0x31765f,
      specialModeSig: String(payload?.rhSpecialMode || ""),
      subtractSubjectSig: String(payload?.rhSubtractSubject || "")
    };
  }
  _syncInitialUpdateSignatures(_0x3249fe = this._data) {
    const _0x37190c = syncVideoNodeFixedInputSummary({
      nodeId: this.nodeId,
      nodeData: _0x3249fe || {},
      promptEl: this.promptEl,
      syncStore: false
    });
    const nodeData = _0x37190c.nodeData || _0x3249fe || {};
    const fixedInputConfig = _0x37190c.fixedInputConfig;
    const _0x3f5619 = this._buildRefBarSignatures(nodeData, fixedInputConfig);
    const _0x56c997 = this._buildFooterSig(nodeData);
    const _0x39b651 = typeof this._getRhVideoAdvancedSchemaNodeData === "function" ? this._getRhVideoAdvancedSchemaNodeData(nodeData) : nodeData;
    this._data = nodeData;
    this._lastVideoViewSig = buildVideoNodeVideoViewSig(nodeData);
    this._lastHasInputConnections = _0x3f5619.inEdges.length > 0;
    this._lastFooterSig = _0x56c997;
    this._lastEdgeSig = _0x3f5619.sig;
    this._lastRefModeSig = _0x3f5619.refModeSig;
    this._lastSpecialModeSig = _0x3f5619.specialModeSig;
    this._lastSubtractSubjectSig = _0x3f5619.subtractSubjectSig;
    this._lastPromptUiSig = buildVideoNodePromptUiSig(nodeData);
    this._lastPromptBoxSizeSig = buildVideoNodePromptBoxSizeSig(nodeData);
    if (nodeData.prompt !== undefined) {
      this._lastPromptContentSig = String(nodeData.prompt || "");
    }
    this._lastSubmitButtonSig = buildVideoNodeSubmitButtonSig(nodeData, _0x3f5619.sig, {
      rhCancelInFlight: this._rhCancelInFlight
    });
    this._lastFooterControlSig = buildVideoNodeFooterControlSig(_0x39b651, _0x56c997);
  }
  update(payload) {
    const _0x5f0127 = () => readStoreState()?.nodes?.[this.nodeId] || payload;
    payload = _0x5f0127() || payload;
    if (typeof this._normalizeDreaminaNodeData === "function") {
      this._data = this._normalizeDreaminaNodeData(payload, {
        syncStore: true
      }) || payload;
    } else {
      this._data = payload;
    }
    payload = _0x5f0127() || this._data;
    this._data = payload;
    payload = this._data;
    const videoNodeUpdatePerf = createVideoNodeUpdatePerf();
    if (typeof this._syncMutedStateFromNodeData === "function") {
      this._syncMutedStateFromNodeData(payload);
    }
    this._syncNoResultClass();
    if (shouldShowGenerationBusyUi(payload)) {
      this._isGenerating = true;
      if (this.previewEl) {
        startLoading(this.previewEl);
      }
    } else if (isTerminalGenerationUiState(payload)) {
      this._isGenerating = false;
      stopPreviewNodeLoading(this.nodeId);
      if (this.previewEl) {
        stopLoading(this.previewEl);
      }
    }
    videoNodeUpdatePerf?.mark("state");
    const _0x462185 = syncVideoNodeFixedInputSummary({
      nodeId: this.nodeId,
      nodeData: payload,
      promptEl: this.promptEl,
      syncStore: true
    });
    payload = _0x462185.nodeData || payload;
    this._data = payload;
    const fixedInputConfig = _0x462185.fixedInputConfig;
    const _0x271522 = (fixedInputConfig?.slotOrderByType?.video || []).includes("sourceVideo") && (fixedInputConfig?.slotOrderByType?.image || []).includes("refImage");
    let inEdges = _0x462185.inEdges || AppStoreDefault.getIncomingEdges(this.nodeId);
    const _0x3bfccc = inEdges.length > 0;
    const videoNodeVideoViewSig = buildVideoNodeVideoViewSig(payload);
    const _0x432133 = videoNodeVideoViewSig !== this._lastVideoViewSig;
    this._lastVideoViewSig = videoNodeVideoViewSig;
    const _0x1a0c72 = _0x3bfccc !== this._lastHasInputConnections;
    this._lastHasInputConnections = _0x3bfccc;
    if (!isSegmentRetakeEditing(payload) && (_0x432133 || _0x1a0c72)) {
      this._loadVideoWhenMediaReady();
    }
    if (typeof this._maybeResumeDreaminaTaskImpl === "function") {
      this._maybeResumeDreaminaTaskImpl();
    }
    if (typeof this._maybeResumeRunningHubTaskImpl === "function") {
      this._maybeResumeRunningHubTaskImpl();
    }
    if (typeof this._maybeResumeAsyncTaskImpl === "function") {
      this._maybeResumeAsyncTaskImpl();
    }
    videoNodeUpdatePerf?.mark("media-task");
    const nodes = readStoreState().nodes || {};
    const _0x247a21 = inEdges.map(_0x45ceb3 => {
      const _0x86762c = nodes?.[_0x45ceb3?.sourceId] || null;
      const generationRatioMediaSize = getGenerationRatioMediaSize(_0x86762c, _0x45ceb3, {
        includeNodeFrame: true
      });
      return [_0x45ceb3?.id, _0x45ceb3?.sourceId, _0x45ceb3?.refSlot, _0x45ceb3?.sourceMediaKey, _0x86762c?._bizRev, _0x86762c?.thumbId, _0x86762c?.mainImageIndex, _0x86762c?.mainVideoIndex, generationRatioMediaSize?.width, generationRatioMediaSize?.height, _0x86762c?.localPath, _0x86762c?.imageUrl, _0x86762c?.videoUrl].map(_0x10703a => _0x10703a ?? "").join(":");
    }).join("|");
    const _0x34e2a1 = _0x16f652 => {
      const _0x2d3424 = String(_0x16f652 || "").trim().toLowerCase();
      return !_0x2d3424 || _0x2d3424 === "自适应" || _0x2d3424 === "auto" || _0x2d3424 === "adaptive";
    };
    const _0xaf8a39 = _0x5915f2 => {
      const _0x3b5e9b = typeof this._getDreaminaEffectiveNodeData === "function" ? this._getDreaminaEffectiveNodeData(_0x5915f2 || {}) : _0x5915f2 || {};
      const generationParams = _0x3b5e9b?.generationParams;
      if (generationParams && typeof generationParams === "object" && !Array.isArray(generationParams) && Object.prototype.hasOwnProperty.call(generationParams, "aspectRatio")) {
        return generationParams.aspectRatio;
      } else {
        return _0x3b5e9b?.aspectRatio;
      }
    };
    if (this._lastAdaptiveEdgeSig !== null && _0x247a21 !== this._lastAdaptiveEdgeSig) {
      const _0x2d23cc = _0xaf8a39(this._data);
      if (_0x34e2a1(_0x2d23cc) && typeof this._runAdaptiveRatio === "function") {
        setTimeout(() => {
          if (readStoreState().nodes[this.nodeId]) {
            this._runAdaptiveRatio();
          }
        }, 50);
      }
    }
    this._lastAdaptiveEdgeSig = _0x247a21;
    payload = _0x5f0127() || this._data || payload;
    this._data = payload;
    const _0xd46d75 = this._buildFooterSig(payload);
    const _lastFooterSig = this._lastFooterSig;
    let _0x414a57 = false;
    if (this._rendererDetailsDeferred !== true && this.footerEl && _0xd46d75 !== _lastFooterSig) {
      videoNodeUpdatePerf?.detail("footerSigFrom", _lastFooterSig);
      videoNodeUpdatePerf?.detail("footerSigTo", _0xd46d75);
      this._lastFooterSig = _0xd46d75;
      this._renderFooter(this.footerEl);
      payload = _0x5f0127() || this._data || payload;
      this._data = payload;
      _0x414a57 = true;
    }
    if (_0x414a57) {
      const _data = readStoreState().nodes?.[this.nodeId] || this._data || {};
      if (_0x34e2a1(_0xaf8a39(_data)) && typeof this._runAdaptiveRatio === "function") {
        setTimeout(() => {
          if (readStoreState().nodes[this.nodeId]) {
            this._runAdaptiveRatio();
          }
        }, 50);
      }
    }
    videoNodeUpdatePerf?.mark("footer-render");
    const pickConnectMode = readStoreState().pickConnectMode;
    if (this._placeholderEl) {
      const element_29b351 = this._placeholderEl.querySelector(".placeholder-icon-svg");
      if (element_29b351) {
        if (pickConnectMode?.active && pickConnectMode.sourceNodeId === this.nodeId) {
          element_29b351.classList.add("is-pick-connecting");
        } else {
          element_29b351.classList.remove("is-pick-connecting");
        }
      }
    }
    if (this._rendererDetailsDeferred !== true && document.activeElement !== this.promptEl && payload.prompt !== undefined && String(payload.prompt || "") !== this._lastPromptContentSig) {
      const _0x63c792 = sanitizePromptHtml(payload.prompt || "");
      if (this.promptEl.innerHTML !== _0x63c792) {
        clearVirtualizedPromptCommit(this);
        this.promptEl.innerHTML = _0x63c792;
        this._initPromptPills();
      }
      this._lastPromptContentSig = String(payload.prompt || "");
    }
    const videoNodePromptUiSig = buildVideoNodePromptUiSig(payload);
    if (videoNodePromptUiSig !== this._lastPromptUiSig) {
      videoNodeUpdatePerf?.detail("promptUiSigFrom", this._lastPromptUiSig);
      videoNodeUpdatePerf?.detail("promptUiSigTo", videoNodePromptUiSig);
      this._lastPromptUiSig = videoNodePromptUiSig;
      if (this._rendererDetailsDeferred !== true) {
        if (typeof this._syncDreaminaPromptPlaceholder === "function") {
          this._syncDreaminaPromptPlaceholder(payload);
        }
        this._syncPromptInputVisibility(payload);
        this._syncGenerationNodeHelpTip();
      }
    }
    if (this._rendererDetailsDeferred !== true) {
      this._syncModelProviderProfileControl();
    }
    const videoNodePromptBoxSizeSig = buildVideoNodePromptBoxSizeSig(payload);
    if (videoNodePromptBoxSizeSig !== this._lastPromptBoxSizeSig) {
      videoNodeUpdatePerf?.detail("promptBoxSizeSigFrom", this._lastPromptBoxSizeSig);
      videoNodeUpdatePerf?.detail("promptBoxSizeSigTo", videoNodePromptBoxSizeSig);
      this._lastPromptBoxSizeSig = videoNodePromptBoxSizeSig;
      if (this._rendererDetailsDeferred !== true) {
        this._syncPromptBoxSizeFromData(payload);
      }
    }
    videoNodeUpdatePerf?.mark("prompt-ui");
    const _0xabd716 = this._buildRefBarSignatures(payload, fixedInputConfig);
    inEdges = _0xabd716.inEdges;
    const {
      sig: sig,
      refModeSig: refModeSig,
      specialModeSig: specialModeSig,
      subtractSubjectSig: subtractSubjectSig
    } = _0xabd716;
    if (sig !== this._lastEdgeSig || refModeSig !== this._lastRefModeSig || specialModeSig !== this._lastSpecialModeSig || subtractSubjectSig !== this._lastSubtractSubjectSig) {
      this._lastEdgeSig = sig;
      this._lastRefModeSig = refModeSig;
      this._lastSpecialModeSig = specialModeSig;
      this._lastSubtractSubjectSig = subtractSubjectSig;
      this._renderRefBarWhenMediaReady();
      if (_0x3bfccc && this._placeholderEl) {
        const hasDisplayableVideoResult2 = hasDisplayableVideoResult(payload);
        const _0x4bbc29 = this._mustRenderTerminalVideoState(payload);
        const _0x12a54b = !isSegmentRetakeEditing(payload) && !hasDisplayableVideoResult2 && !_0x4bbc29;
        this._placeholderEl.style.display = _0x12a54b ? "flex" : "none";
        this._setVideoOverlaysVisible(hasDisplayableVideoResult2 && !_0x4bbc29);
      }
      if (_0x271522) {
        this._loadVideoWhenMediaReady();
      }
    } else {
      this._syncBtnIconState();
    }
    videoNodeUpdatePerf?.mark("refbar");
    const videoNodeSubmitButtonSig = buildVideoNodeSubmitButtonSig(payload, sig, {
      rhCancelInFlight: this._rhCancelInFlight
    });
    if (videoNodeSubmitButtonSig !== this._lastSubmitButtonSig || _0x414a57) {
      this._lastSubmitButtonSig = videoNodeSubmitButtonSig;
      this._updateSubmitButtonState();
    }
    const _0x263aa8 = !!this.footerEl && this._rendererDetailsDeferred !== true;
    const _0x1bcaaf = decorateSegmentRetakeParameterNodeData(_0x263aa8 && typeof this._getRhVideoAdvancedSchemaNodeData === "function" ? this._getRhVideoAdvancedSchemaNodeData(payload) : payload);
    const _0x182792 = _0x263aa8 ? buildVideoNodeFooterControlSig(_0x1bcaaf, _0xd46d75) : this._lastFooterControlSig;
    if (_0x263aa8 && (_0x414a57 || _0x182792 !== this._lastFooterControlSig)) {
      this._lastFooterControlSig = _0x182792;
      payload = _0x5f0127() || this._data || payload;
      this._data = payload;
      const _0x417b63 = String(payload?.model || "").trim();
      const _0x22c840 = this._isRunninghubWorkflowModel(_0x417b63, payload?.provider);
      const hasRunningHubVideoWorkflowUiPlacement2 = hasRunningHubVideoWorkflowUiPlacement(_0x417b63, "videoParams");
      const hasRunningHubVideoWorkflowUiPlacement3 = hasRunningHubVideoWorkflowUiPlacement(_0x417b63, "resolution");
      const _0x48815f = _0x22c840;
      const _0x273daa = typeof this._hasVisibleVideoAdvancedControls === "function" ? this._hasVisibleVideoAdvancedControls(payload) : false;
      const isCustomAiAppManifest2 = isCustomAiAppManifest(resolveCustomAiAppNodeManifest(payload));
      if (hasRunningHubVideoWorkflowUiField(_0x417b63, "rhMaskExpand")) {
        const _0x24b36c = payload?.rhMaskExpandTouched === true;
        const _0x31a0e5 = Number(payload?.rhMaskExpand);
        if (Number.isFinite(_0x31a0e5) && _0x31a0e5 === 0 && !_0x24b36c) {
          AppStoreDefault.updateNodeData(this.nodeId, {
            rhMaskExpand: 25
          });
        }
      }
      const _0x1ab1e9 = this.footerEl.querySelector(".rh-adv2-btn");
      if (_0x1ab1e9) {
        _0x1ab1e9.hidden = !_0x273daa || isCustomAiAppManifest2;
        _0x1ab1e9.style.display = "";
      }
      const _0x5e643b = this.footerEl.querySelector(".ui-schema-instance-slot");
      if (_0x5e643b) {
        _0x5e643b.style.display = _0x48815f ? "" : "none";
      }
      syncModelUiSchemaControls(this.footerEl, _0x1bcaaf);
      const _0xd44321 = this.footerEl.querySelector(".img-ratio-label");
      if (_0xd44321 && !hasRunningHubVideoWorkflowUiPlacement2 && !hasRunningHubVideoWorkflowUiPlacement3) {
        if (typeof this._isDreaminaVideoNode === "function" && this._isDreaminaVideoNode(payload) && typeof this._getDreaminaRatioDisplayState === "function") {
          const _0x2c10a8 = this._getDreaminaRatioDisplayState(payload);
          _0xd44321.textContent = _0x2c10a8?.ratioLabelText || formatVideoNodeRatioResolutionLabel(payload);
          const _0x44754f = this.footerEl.querySelector(".img-ratio-icon-slot");
          if (_0x44754f && typeof this._getRatioIconHTML === "function") {
            _0x44754f.innerHTML = this._getRatioIconHTML(_0x2c10a8?.ratioIconLabel || payload?.aspectRatio || "自适应");
          }
        } else {
          _0xd44321.textContent = formatVideoNodeRatioResolutionLabel(payload);
        }
      }
      const element_5d5a5d = this.footerEl.querySelector(".rh-vram-adv-panel");
      if (element_5d5a5d && !_0x273daa) {
        element_5d5a5d.classList.remove("show");
      }
      syncNodeFooterAdvancedButtonState(this.footerEl);
    }
    videoNodeUpdatePerf?.mark("controls");
    this._segmentRetakeController?.update?.(payload);
    this._lastUpdatePerfBreakdown = videoNodeUpdatePerf?.finish() || null;
  }
  _syncBtnIconStateImpl() {
    const pickConnectMode = readStoreState().pickConnectMode;
    const _0x283379 = this.refBarEl?.querySelector(".btn-icon");
    if (!_0x283379) {
      return;
    }
    if (pickConnectMode?.active && pickConnectMode.sourceNodeId === this.nodeId) {
      _0x283379.style.opacity = "0";
      _0x283379.style.transform = "scale(0.4)";
    } else {
      _0x283379.style.opacity = "1";
      _0x283379.style.transform = "scale(1)";
    }
  }
  _checkAtTrigger(_0x2d4f70) {
    return _checkAtTrigger(this, _0x2d4f70);
  }
  _populateMentionMenu(_0x5285d7, _0x567769, _0xd4d671, _0x4ce8eb = null, _0x72a9a7 = "", _0x824ddc = -1) {
    return _populateMentionMenu(this, {
      x: _0x5285d7,
      y: _0x567769,
      triggerRange: _0xd4d671,
      pillToEdit: _0x4ce8eb,
      query: _0x72a9a7,
      atIndex: _0x824ddc
    });
  }
  _insertMentionPill(_0x56bea2, _0x2f8a88, _0xf0debc, _0x3f1216 = -1) {
    return _insertMentionPill(this, {
      label: _0x56bea2,
      nodeId: _0x2f8a88,
      triggerRange: _0xf0debc,
      atIndex: _0x3f1216
    });
  }
  _handlePillKeyboard(_0x1aa336) {
    return _handlePillKeyboard(this, _0x1aa336);
  }
  _getGenerationNodeHelpText() {
    const _0x4ae1ff = String(this._data?.model || "").trim();
    return getGenerationNodeHelpTooltip({
      kind: "video",
      key: _0x4ae1ff,
      model: _0x4ae1ff,
      label: getDisplayModelName(_0x4ae1ff),
      nodeData: this._data || {}
    });
  }
  _ensureGenerationNodeHelpTip() {
    if (this._generationNodeHelpTip || !this._promptPanel) {
      return this._generationNodeHelpTip;
    }
    this._generationNodeHelpTip = createGenerationNodeHelpTipController({
      panel: this._promptPanel,
      getHelpText: () => this._getGenerationNodeHelpText(),
      ariaLabel: aigenVideoNodeText("help.ariaLabel")
    });
    return this._generationNodeHelpTip;
  }
  _syncGenerationNodeHelpTip() {
    this._ensureGenerationNodeHelpTip()?.sync();
  }
  _ensureModelProviderProfileControl() {
    if (this._modelProviderProfileControl || !this._promptPanel) {
      return this._modelProviderProfileControl;
    }
    this._modelProviderProfileControl = createModelProviderProfileControl({
      panel: this._promptPanel,
      getNodeData: () => readStoreState().nodes?.[this.nodeId] || this._data || {},
      onChange: _0x1adcc8 => AppStoreDefault.updateNodeData(this.nodeId, _0x1adcc8)
    });
    return this._modelProviderProfileControl;
  }
  _syncModelProviderProfileControl() {
    this._ensureModelProviderProfileControl()?.sync();
  }
  prepareRendererVisibleVideoPreview() {
    this._rendererEagerVideoPreview = false;
    return false;
  }
  getRendererMediaState() {
    return {
      deferred: this._rendererMediaDeferred === true,
      interactionActive: !!this._isHovered || !!this._isManualControl || !!this._isManualLoopPlayback || !!this._isSeeking
    };
  }
  hydrateDeferredMedia() {
    if (this._rendererMediaDeferred !== true) {
      return;
    }
    this._rendererMediaDeferred = false;
    this._rendererEagerVideoPreview = false;
    this._data = readStoreState()?.nodes?.[this.nodeId] || this._data;
    this._deferredVideoViewRefreshPending = false;
    this._loadAndDisplayVideo();
    this._schedulePreviewVideoOverlays();
    if (this._renderRefBarPendingWhenVisible && this._rendererDetailsDeferred !== true) {
      this._renderRefBarPendingWhenVisible = false;
      this._renderRefBar();
    }
    this._updateSubmitButtonState();
  }
  _hydrateDeferredToolbarEvents() {
    if (!this._deferredToolbarEl && this._deferredToolbarMarkupPending === true && this._root?.insertAdjacentHTML) {
      this._root.insertAdjacentHTML("afterbegin", VIDEO_TOOLBAR_HTML);
      this._deferredToolbarEl = this._root.querySelector?.(".node-floating-toolbar");
      this._deferredToolbarMarkupPending = false;
    }
    return hydrateDeferredVideoNodeToolbar(this, bindVideoToolbarEvents);
  }
  hydrateDeferredDetails() {
    hydrateVideoNodeDeferredDetails(this, {
      readStoreState: readStoreState,
      sanitizePromptHtml: sanitizePromptHtml
    });
  }
  unmount() {
    this._segmentRetakeController?.dispose?.();
    this._segmentRetakeController = null;
    this._videoRenderEpoch += 1;
    this._videoSourceAttachToken += 1;
    this._autoPlayToken += 1;
    this._fullscreenOpenEpoch = Number(this._fullscreenOpenEpoch || 0) + 1;
    this._pendingFullscreenResultIdentity = "";
    this._isHovered = false;
    this._previewHoverActivationPending = false;
    this._cancelPreviewHoverRetryTimers?.();
    this._hoverPlaybackLifecycle?.dispose?.();
    this._hoverPlaybackResumeState = null;
    this._disposeVideoProgressInteraction?.();
    this._videoToolbarCleanup?.();
    this._videoToolbarCleanup = null;
    this._deferredToolbarEl = null;
    this._deferredToolbarMarkupPending = false;
    try {
      this._activeFullscreenCleanup?.();
    } catch {}
    this._activeFullscreenCleanup = null;
    this._activeFullscreenVideoEl = null;
    this._activeFullscreenResultIdentity = "";
    this._releaseLocalVideoPlaybackObjectUrl?.();
    const shouldPreserveGenerationTaskOnUnmount2 = shouldPreserveGenerationTaskOnUnmount(this.nodeId);
    disposeImageSchemaRatioResizeAnimation(this, {
      nodeId: this.nodeId,
      previewEl: this.previewEl
    });
    this._flushPromptHtmlCommit?.();
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
    this._assetMentionRegistryUnsubscribe?.();
    this._assetMentionRegistryUnsubscribe = null;
    this._assetMentionRegistryRefreshPending = false;
    if (!shouldPreserveGenerationTaskOnUnmount2 && typeof this._stopDreaminaRecovery === "function") {
      this._stopDreaminaRecovery(false);
    }
    if (!shouldPreserveGenerationTaskOnUnmount2 && typeof this._stopRunningHubRecovery === "function") {
      this._stopRunningHubRecovery(false);
    }
    if (!shouldPreserveGenerationTaskOnUnmount2 && typeof this._stopAsyncRecovery === "function") {
      this._stopAsyncRecovery(false);
    }
    if (typeof this._promptResizeCleanup === "function") {
      this._promptResizeCleanup();
      this._promptResizeCleanup = null;
    }
    disposeVideoNodePromptDetails(this);
    this._uiSchemaCleanup?.();
    this._uiSchemaCleanup = null;
    this._footerControllerCleanup?.();
    this._footerControllerCleanup = null;
    this._isPromptBoxResizing = false;
    if (this._videoClickTimer) {
      clearTimeout(this._videoClickTimer);
      this._videoClickTimer = null;
    }
    if (this._centerIndicatorTimer) {
      clearTimeout(this._centerIndicatorTimer);
      this._centerIndicatorTimer = null;
    }
    this._cancelVideoProgressLoop?.();
    this._setManualLoopPlayback?.(false, this._getActivePreviewVideoEl?.());
    try {
      this.previewEl?.querySelectorAll("video").forEach(element_1cb53b => {
        this._detachPreviewVideoRecovery?.(element_1cb53b);
        try {
          element_1cb53b.pause();
        } catch {}
        element_1cb53b.removeAttribute("src");
        element_1cb53b.load?.();
      });
    } catch {}
    this._disposeCachedVideoObjectUrls?.();
    const _0xb80b19 = [this._fixedSlotRefThumbObjectUrls, this._refThumbObjectUrls];
    for (const _0x3c51b1 of _0xb80b19) {
      if (!_0x3c51b1 || typeof _0x3c51b1.entries !== "function") {
        continue;
      }
      for (const _0xf086db of _0x3c51b1.values()) {
        if (_0xf086db && String(_0xf086db).startsWith("blob:")) {
          try {
            URL.revokeObjectURL(_0xf086db);
          } catch {}
        }
      }
      try {
        _0x3c51b1.clear();
      } catch {}
    }
    this._videoThumbPending.clear();
  }
}
const videoNodeReferenceInputModule = createVideoNodeReferenceInputModule(VIDEO_NODE_MODULE_DEPS);
const videoNodeParameterPanelModule = createVideoNodeParameterPanelModule(VIDEO_NODE_MODULE_DEPS);
const videoNodeTaskOrchestrationModule = createVideoNodeTaskOrchestrationModule(VIDEO_NODE_MODULE_DEPS);
const videoNodeResultRenderModule = createVideoNodeResultRenderModule(VIDEO_NODE_MODULE_DEPS);
const videoNodePreviewControlsModule = createVideoNodePreviewControlsModule(VIDEO_NODE_MODULE_DEPS);
function applyClassPrototypeMethods(_0x3aa44a, _0x47651d) {
  if (!_0x47651d) {
    return;
  }
  const ownPropertyDescriptors = Object.getOwnPropertyDescriptors(_0x47651d);
  delete ownPropertyDescriptors.constructor;
  Object.defineProperties(_0x3aa44a, ownPropertyDescriptors);
}
applyClassPrototypeMethods(AIGenVideoNode.prototype, videoNodeReferenceInputModule);
applyClassPrototypeMethods(AIGenVideoNode.prototype, videoNodeParameterPanelModule);
applyClassPrototypeMethods(AIGenVideoNode.prototype, videoNodeTaskOrchestrationModule);
applyClassPrototypeMethods(AIGenVideoNode.prototype, videoNodeResultRenderModule);
applyClassPrototypeMethods(AIGenVideoNode.prototype, videoNodePreviewControlsModule);
Object.assign(AIGenVideoNode.prototype, videoUiRenderMixin, videoStateSyncMixin, videoTaskOrchestrationMixin);
