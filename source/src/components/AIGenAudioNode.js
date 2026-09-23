import { openDebugRequestWindow } from "../modules/debugRequestWindow.js";
import { normalizeRunningHubInstanceType } from "../modules/runningHubInstanceTypes.js";
import AppStoreDefault from "../core/stores/appStore.js";
import { buildCanvasLocalImageFields } from "../services/canvasMediaLocalService.js";
import { collectAudioWorkflowImageInputs, buildAudioWorkflowImageSlotItems } from "./audio-node/audioWorkflowImageInputs.js";
import { bindRendererMediaPlaybackPin } from "./shared/rendererMediaPlaybackPin.js";
import { shouldPreserveGenerationTaskOnUnmount } from "../core/generationTaskRuntime.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { buildGenerateAudioRequest, cancelRunningHubAudioTask, generateAudio, resumeRunningHubAudioTask } from "../../api/aiAudioApi.js";
import { ensureConfig, getProviderConfig } from "../../api/configApi.js";
import { saveRemoteAudioLocallyDetailed, uploadFile } from "../modules/project.js";
import { getNodeDefaultSize } from "../services/fileService.js";
import { openExternalLink } from "../services/externalLinkService.js";
import { subscribeAssetMentionRegistry } from "../modules/assetMentionRegistry.js";
import { removeCoveredAssetInputRefForConnection } from "../modules/promptAssetInputOverride.js";
import { cancelAudioSeparationTaskForNode, getRunningAudioSeparationTaskForNode, runAudioSeparationFromNode } from "../modules/AudioSeparationController.js";
import { bindRunningHubToolbarTaskButton } from "./nodeToolbar/runningHubToolbarTaskButton.js";
import { _handlePillHover, _handlePillOut, _checkAtTrigger, _handleMentionMenuKeyboard, _handlePillKeyboard, _rehydratePromptPills, _syncEdgesOrderFromPills, _syncPillLabels, getAssetInputRefsFromPromptAndNode, getPromptAssetInputRefsFromNode, handleRefThumbDeleteClick, insertPresetPromptIntoEditor, previewPresetPromptInEditor, resolvePresetPromptTextWithTextRefs, shouldUsePromptPreviewForPreset, flushPromptHtmlCommit, handlePromptPaste, handlePromptSelectAll, schedulePromptHtmlCommit, shouldSubmitPromptByKeyboard } from "../modules/nodePromptShared.js";
import { isPreviewModeEnabled, isPreviewNodeLoading, startPreviewNodeLoading, stopPreviewNodeLoading, syncPreviewNodeLoading } from "../modules/previewMode.js";
import { createPreviewGenerateButtonCallbacks, resetGenerateButtonIdleUi, setGenerateButtonCancellableUi, setGenerateButtonLoadingUi } from "../modules/previewGenerateButtonUi.js";
import { AUDIO_TOOLBAR_HTML } from "./NodeToolbarConfig.js";
import { startLoading, stopLoading } from "../modules/loadingOverlay.js";
import AudioClipControllerDefault from "../modules/AudioClipController.js";
import { findAvailablePosition, generateId } from "../core/math.js";
import { getNodeSpawnPrefs } from "../modules/nodeSpawn.js";
import { ensureThumbDecoded, revealRefThumbMedia } from "../modules/refThumbMediaReveal.js";
import { createReferenceInputThumbnailHtml, resolveReferenceVideoThumbnail } from "../modules/referenceInputThumbnail.js";
import { escapeInputSlotLabelHtml, formatInputSlotLabelHtml } from "./shared/inputSlotLabelFormatter.js";
import { checkSlashTrigger, handleSlashKeyboardNavigation } from "../modules/slashMenu.js";
import { shouldSkipPromptTriggerForBulkInput } from "../modules/promptTriggerComposition.js";
import { clearVirtualizedPromptCommit, isVirtualizedPromptEditorCurrent } from "../modules/promptPasteVirtualization.js";
import { activateMenuKeyboard } from "../modules/floatingMenuKeyboard.js";
import { bindRefThumbHoverPreview } from "../modules/refThumbHoverPreview.js";
import { bindRefThumbFixedSlotDrag } from "../modules/refThumbDragController.js";
import { getAudioNodeWaveformPath } from "../utils/audioWaveform.js";
import { createAudioPlaybackProgressController } from "../utils/audioPlaybackProgress.js";
import { loadAudioDurationMetadataSec, normalizeAudioDurationSec, pickAudioDurationSec } from "../services/audioMetadataService.js";
import { beginAudioPlayback, registerAudioPlaybackClient } from "../modules/audioPlaybackCoordinator.js";
import { sanitizePromptHtml } from "../utils/dom.js";
import { GENERATION_HISTORY_EVENT } from "../modules/generationHistoryAssets.js";
import { showProviderApiKeyMissingToast, showProviderApiKeyMissingToastForError } from "../modules/providerApiKeyMissingToast.js";
import { applyModelCredentialButtonState, bindModelCredentialMenu, guardModelGenerationCredentials, resetModelCredentialButtonState, syncModelCredentialMenu } from "../modules/modelCredentialUi.js";
import { createModelProviderProfileControl } from "./shared/modelProviderProfileControl.js";
import { normalizeRunningHubModelApiProfileId } from "../modules/runningHubProviderProfiles.js";
import { applyPromptBoxHeight, getPromptBoxHeightBounds, normalizePromptBoxHeight } from "./promptBoxResize.js";
import { buildCanvasLocalVideoFields, resolveCanvasAudioUrl, resolveCanvasVideoUrl } from "../services/canvasMediaLocalService.js";
import { attachMediaElementPlaybackSource, clearDesktopMediaPlaybackSourceMetadata, getMediaElementCurrentSource, getMediaElementPlaybackSourceKey, isMediaElementPlaybackSource } from "../services/desktopMediaBlobSource.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../utils/localMediaPath.js";
import { DEBUG_WRENCH_ICON_HTML, buildFinalApiDebugPreview } from "../utils/debugRequestPreview.js";
import { createPromptAttachmentButtonHTML } from "./refAttachmentButton.js";
import { getModelManifest, RH_AUDIO_ADVANCED_VOICE_CLONE_MODEL_ID } from "../manifests/index.js";
import { isVipModel, resolveVipGateModelId } from "../modules/subscriptionAccess.js";
import { buildAudioWorkflowItems } from "./audio-node/audioModelMenuHelpers.js";
import { buildAudioWorkflowFooterHtml, isRunningHubAudioWorkflowItem } from "./audio-node/audioFooterSchemaSlots.js";
import { isCustomAiAppManifest } from "./shared/rhAiAppNodeBehavior.js";
import { bindAudioWorkflowSchemaSlotControls, closeAudioWorkflowAdvancedPanel, collectAudioWorkflowSchemaSlotElements, syncAudioWorkflowSchemaSlots } from "./audio-node/audioWorkflowSchemaSlotSync.js";
import { buildAudioWorkflowDefaultSyncPatch, buildAudioWorkflowSelectionPatch, getAudioWorkflowUiSchemaField } from "./audio-node/audioWorkflowSelectionPatch.js";
import { buildAudioGenerationResultPatch } from "./audio-node/audioGenerationResultRenderer.js";
import { MULTI_RESULT_BACKPLATE_CLASS, MULTI_RESULT_STACK_WRAP_CLASS, buildMultiResultBackplateItems, buildMultiResultCollapsedFrame, buildMultiResultExpandedSlotMap, clearMultiResultStackClasses, createMultiResultBackplates, syncMultiResultStackClasses } from "./aigenImage/multiResultStackBackplates.js";
import { getAudioWorkflowInputLimit, getAudioWorkflowSlots } from "./audio-node/audioWorkflowRefSlots.js";
import { buildAudioWorkflowInputPlan } from "./audio-node/audioWorkflowInputPlan.js";
import { bindAudioDownloadAction } from "./nodeToolbar/audioActions/downloadAction.js";
import { bindAudioVoiceStudioAction } from "./nodeToolbar/audioActions/voiceStudioAction.js";
import { bindPreviewUploadToolbarAction } from "../modules/previewUploadEntry.js";
import { bindNodeFooterController, bindNodeModelMenuTrigger } from "./shared/nodeFooterControls.js";
import { bindGenerationNodeCredentialLifecycle } from "./shared/generationNodeCredentialLifecycle.js";
import { createGenerationNodeHelpTipController, getGenerationNodeHelpTooltip } from "./generationNodeHelpTip.js";
import { createPromptPresetTriggerController } from "./promptPresetTrigger.js";
import { attachNodePromptExpansion } from "./nodePromptExpansion.js";
import { getTaskMessage, resolveGenerationButtonMode, shouldAllowCancel, shouldShowGenerationBusyUi } from "../core/generationTaskUiState.js";
import { createAudioNodeTaskOrchestration } from "./audio-node/taskOrchestrationModule.js";
import { shouldDeferRendererDetailsOnMount, shouldDeferRendererMediaOnMount } from "../core/rendererDeferredMedia.js";
const WAVE_PATH = "M10,40 L10,40 M20,20 L20,60 M30,25 L30,55 M40,30 L40,50 M50,22 L50,58 M60,28 L60,52 M70,24 L70,56 M80,20 L80,60 M90,26 L90,54 M100,22 L100,58 M110,30 L110,50 M120,15 L120,65 M130,35 L130,45 M140,30 L140,50 M150,40 L150,40 M160,30 L160,50 M170,22 L170,58 M180,28 L180,52 M190,24 L190,56";
function buildAudioPlaceholderSvg({
  width = 44,
  height = 44
} = {}) {
  return "<svg class=\"placeholder-icon-svg\" width=\"" + width + "\" height=\"" + height + "\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.2\">\n    <path d=\"M9 18V5l12-2v13\"/>\n    <circle cx=\"6\" cy=\"18\" r=\"3\"/>\n    <circle cx=\"18\" cy=\"16\" r=\"3\"/>\n  </svg>";
}
const ADVANCED_VOICE_CLONE_WORKFLOW_KEY = RH_AUDIO_ADVANCED_VOICE_CLONE_MODEL_ID;
const ADVANCED_VOICE_CLONE_MIN_SECONDS = 3;
const ADVANCED_VOICE_CLONE_MAX_SECONDS = 15.05;
function aigenAudioText(_0x12ba46, _0x346f17 = {}) {
  return t("aigenAudioNode." + _0x12ba46, _0x346f17);
}
const AUDIO_WORKFLOW_VALIDATORS = Object.freeze({
  indextts2_clone(payload) {
    const _0x312a4e = Array.isArray(payload?.audioRefs) ? payload.audioRefs : [];
    const _0x22960e = _0x312a4e.some(_0x183549 => String(_0x183549?.refSlot || "") === "audioRef");
    if (!_0x22960e) {
      return aigenAudioText("validation.referenceVoiceRequired");
    }
    const _0x52c998 = _0x312a4e.some(_0x555d51 => String(_0x555d51?.refSlot || "") === "audio2");
    if (!_0x52c998 && !String(payload?.prompt || "").trim()) {
      return aigenAudioText("validation.promptRequired");
    }
    return "";
  },
  voice_convert(_0x371a78) {
    const _0x570f0e = Array.isArray(_0x371a78?.audioRefs) ? _0x371a78.audioRefs : [];
    const _0x5aa664 = _0x570f0e.some(_0x4e5a91 => String(_0x4e5a91?.refSlot || "") === "audioRef");
    const _0x10e3f8 = _0x570f0e.some(_0x3d977c => String(_0x3d977c?.refSlot || "") === "audioTarget");
    if (!_0x5aa664 || !_0x10e3f8) {
      return aigenAudioText("validation.voiceConvertRefsRequired");
    }
    return "";
  },
  [ADVANCED_VOICE_CLONE_WORKFLOW_KEY](payload) {
    if (!String(payload?.prompt || "").trim()) {
      return aigenAudioText("validation.promptRequired");
    }
    return "";
  }
});
const AUDIO_WORKFLOW_ITEMS = buildAudioWorkflowItems(AUDIO_WORKFLOW_VALIDATORS);
const AUDIO_WORKFLOW_MAP = new Map(AUDIO_WORKFLOW_ITEMS.map(_0x587b72 => [_0x587b72.key, _0x587b72]));
const AUDIO_WORKFLOW_LABEL_MAP = new Map(AUDIO_WORKFLOW_ITEMS.map(_0x143780 => [_0x143780.label, _0x143780.key]));
export function doesAudioWorkflowAcceptTextInput(_0x320e03 = "") {
  const modelManifest = getModelManifest(String(_0x320e03 || "").trim());
  const allowedKinds = modelManifest?.inputSlots?.allowedKinds;
  if (!Array.isArray(allowedKinds)) {
    return true;
  }
  return allowedKinds.map(_0x12893a => String(_0x12893a || "").trim()).includes("text");
}
function resolveAudioWorkflowPromptPlaceholder(_0x95f8dd = "") {
  const modelManifest = getModelManifest(String(_0x95f8dd || "").trim());
  return String(modelManifest?.prompt?.placeholder || "").trim() || aigenAudioText("prompt.placeholder");
}
function syncAudioPromptPlaceholder(element_52524c, _0x10e089 = "") {
  if (!element_52524c) {
    return;
  }
  const audioWorkflowPromptPlaceholder = resolveAudioWorkflowPromptPlaceholder(_0x10e089);
  if (element_52524c.dataset) {
    element_52524c.dataset.placeholder = audioWorkflowPromptPlaceholder;
    return;
  }
  element_52524c.setAttribute?.("data-placeholder", audioWorkflowPromptPlaceholder);
}
const TEXT_INPUT_TYPES = new Set(["source-text", "text", "ai-text", "custom-ai-text"]);
const AUDIO_INPUT_TYPES = new Set(["source-audio", "audio", "ai-audio"]);
const AUDIO_PLAY_LOADING_DEADLINE_MS = 5000;
const VIDEO_INPUT_TYPES = new Set(["source-video", "video", "ai-video"]);
const AUDIO_RESULT_WIDTH = 420;
const AUDIO_RESULT_HEIGHT = 180;
const AUDIO_RESULT_RATIO = AUDIO_RESULT_WIDTH / AUDIO_RESULT_HEIGHT;
const getStoreSnapshot = () => typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
function getWorkflowGateModelId(_0xb86c5e) {
  if (!isVipModel(_0xb86c5e, "runninghubwf")) {
    return "";
  }
  return resolveVipGateModelId(_0xb86c5e, "runninghubwf");
}
function escapeAudioWorkflowIconText(_0xabe10b) {
  return String(_0xabe10b ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
function createDynamicWorkflowItemFromManifest(_0x161beb) {
  const _0x1a8fd3 = String(_0x161beb || "").trim();
  if (!_0x1a8fd3) {
    return null;
  }
  const modelManifest = getModelManifest(_0x1a8fd3);
  const customProvider = modelManifest?.extensions?.customProvider;
  const audioMenu = modelManifest?.extensions?.audioMenu || {};
  if (!modelManifest || modelManifest.kind !== "audio" || !["workflow", "modelApi"].includes(modelManifest.adapterType) || modelManifest.provider !== "runninghubwf" && !isCustomAiAppManifest(modelManifest) && !customProvider) {
    return null;
  }
  return Object.freeze({
    key: modelManifest.modelId,
    label: audioMenu.label || modelManifest.displayName || modelManifest.modelId,
    subtitle: audioMenu.subtitle || modelManifest.description || "",
    icon: modelManifest.icon || "images/RH.png",
    iconAlt: "runninghub",
    iconHtml: audioMenu.iconKind === "customProviderBadge" ? "<div class=\"node-menu-icon node-menu-icon-badge\">" + escapeAudioWorkflowIconText(String(customProvider?.badge || "CP").slice(0, 2)) + "</div>" : "",
    provider: modelManifest.provider,
    adapterType: modelManifest.adapterType,
    executionId: modelManifest.executionId || "",
    async: modelManifest.async === true,
    cancellable: modelManifest.cancellable === true,
    vip: modelManifest.vip === true,
    group: isCustomAiAppManifest(modelManifest) ? "rhAiApp" : audioMenu.group || "runninghubWorkflow",
    validate: () => ""
  });
}
function getWorkflowByKey(_0x38d414) {
  const _0x4db915 = String(_0x38d414 || "").trim();
  return AUDIO_WORKFLOW_MAP.get(_0x4db915) || createDynamicWorkflowItemFromManifest(_0x4db915);
}
function resolveWorkflowKeyFromNodeData(_0x2644bf = {}) {
  const _0x56453d = [_0x2644bf.audioWorkflowKey, _0x2644bf.model, _0x2644bf.audioWorkflowLabel].map(_0x543388 => String(_0x543388 || "").trim());
  for (const _0x41bc4f of _0x56453d) {
    if (!_0x41bc4f) {
      continue;
    }
    const _0x436588 = (AUDIO_WORKFLOW_MAP.has(_0x41bc4f) ? _0x41bc4f : "") || AUDIO_WORKFLOW_LABEL_MAP.get(_0x41bc4f) || "";
    if (_0x436588) {
      return _0x436588;
    }
    const dynamicWorkflowItemFromManifest = createDynamicWorkflowItemFromManifest(_0x41bc4f);
    if (dynamicWorkflowItemFromManifest?.key) {
      return dynamicWorkflowItemFromManifest.key;
    }
  }
  return "";
}
function getDefaultWorkflow() {
  return AUDIO_WORKFLOW_ITEMS[0];
}
export { isRunningHubAudioWorkflowItem };
function getPlainGenerationParams(_0x5da306) {
  if (_0x5da306 && typeof _0x5da306 === "object" && !Array.isArray(_0x5da306)) {
    return {
      ..._0x5da306
    };
  } else {
    return {};
  }
}
function resolveWorkflowSchemaParam(_0x2397a7, _0x1221fc, _0x164db4) {
  const audioWorkflowUiSchemaField = getAudioWorkflowUiSchemaField(_0x1221fc, _0x164db4);
  if (!audioWorkflowUiSchemaField) {
    throw new Error("RunningHub audio manifest " + _0x1221fc + " missing " + _0x164db4);
  }
  if (audioWorkflowUiSchemaField.defaultValue === undefined) {
    throw new Error("RunningHub audio manifest " + _0x1221fc + " missing " + _0x164db4 + " defaultValue");
  }
  const plainGenerationParams = getPlainGenerationParams(_0x2397a7?.generationParams);
  const _0x443261 = Object.prototype.hasOwnProperty.call(plainGenerationParams, _0x164db4) ? plainGenerationParams[_0x164db4] : audioWorkflowUiSchemaField.defaultValue;
  if (_0x443261 === undefined || _0x443261 === null || String(_0x443261).trim() === "") {
    throw new Error("RunningHub audio manifest " + _0x1221fc + " missing " + _0x164db4);
  }
  return _0x443261;
}
function normalizePromptForBackend(_0x53b76a, _0x4a17d1) {
  if (!doesAudioWorkflowAcceptTextInput(_0x53b76a)) {
    return "";
  }
  const _0x244e81 = String(_0x4a17d1 || "").trim();
  if (_0x53b76a !== ADVANCED_VOICE_CLONE_WORKFLOW_KEY) {
    return _0x244e81;
  }
  return _0x244e81.replace(/(^|\s+)@?音频1\s*[:：]?\s*/g, "$1[speaker_1]: ").replace(/(^|\s+)@?音频2\s*[:：]?\s*/g, "$1[speaker_2]: ").replace(/\s+(\[speaker_[12]\]:)/g, "\n$1").trim();
}
function toLocalAssetUrl(_0x4f8452) {
  return localPathToUrl(_0x4f8452);
}
function isLikelyImageUrl(_0x35419b) {
  const _0x3e2c1b = String(_0x35419b || "").trim().toLowerCase();
  if (!_0x3e2c1b) {
    return false;
  }
  if (_0x3e2c1b.startsWith("data:image/")) {
    return true;
  }
  return /\.(png|jpe?g|webp|gif|bmp|svg|avif)(\?|#|$)/i.test(_0x3e2c1b);
}
function localUrlFromPath(_0x3aa5aa) {
  return localPathToUrl(_0x3aa5aa);
}
function normalizeAudioRemoteUrl(_0x43a97d) {
  const _0xd17a16 = String(_0x43a97d || "").trim();
  if (!_0xd17a16) {
    return "";
  }
  if (_0xd17a16.startsWith("/")) {
    return _0xd17a16;
  }
  if (/^data:/i.test(_0xd17a16)) {
    return _0xd17a16;
  }
  if (/^blob:/i.test(_0xd17a16)) {
    return _0xd17a16;
  }
  if (_0xd17a16.startsWith("//")) {
    return "https:" + _0xd17a16;
  }
  if (/^https?:\/\//i.test(_0xd17a16)) {
    return _0xd17a16;
  }
  return "https://" + _0xd17a16.replace(/^\/+/, "");
}
export class AIGenAudioNode {
  constructor(_0x224943) {
    this._data = _0x224943;
    this.nodeId = _0x224943.id;
    this.previewEl = null;
    this.audioEl = null;
    this._placeholderEl = null;
    this.refBarEl = null;
    this.promptEl = null;
    this.btnEl = null;
    this.modelWrap = null;
    this._currentSrc = null;
    this._audioLoadToken = 0;
    this._audioLoadInFlightSource = "";
    this._audioLoadInFlightPreload = "";
    this._audioPlayAttemptToken = 0;
    this._audioPlayDeadlineTimer = null;
    this._audioPlayPending = false;
    this._playbackResumeSource = "";
    this._playbackResumeTime = 0;
    this._lastEdgeSig = null;
    this._isGenerating = false;
    this._modelMenu = null;
    this._runninghubSubmenu = null;
    this._modelLabelEl = null;
    this._workflowSchemaSlotElements = null;
    this._lastRenderedWorkflowKey = "";
    this._docClickHandler = null;
    this._submenuCloseTimer = null;
    this._unbindRefThumbHoverPreview = null;
    this._attachBtnIcon = null;
    this._audioRefUploadInput = null;
    this._audioRefUploadSlot = "";
    this._audioRefUploadAnchorNodeId = "";
    this._lastRefMediaSig = "";
    this._lastWorkflowKey = "";
    this._refBarWorkflowKey = "";
    this._speedIdx = 0;
    this._audioCard = null;
    this._audioMainSurface = null;
    this._audioMultiResultsContainer = null;
    this._audioMultiStackWrap = null;
    this._audioMultiBackdropWrap = null;
    this._audioMultiToggleBtn = null;
    this._audioMultiBackplateEls = [];
    this._lastAudioResultsKeyStr = "";
    this._lastMainAudioIndex = 0;
    this._lastIsAudiosExpanded = false;
    this._waveBgEl = null;
    this._wavePlayed = null;
    this._progressLine = null;
    this._bar = null;
    this._controlsEl = null;
    this._playBtn = null;
    this._timeEl = null;
    this._waveBgPath = null;
    this._waveFgPath = null;
    this._waveformLocalPath = "";
    this._waveToken = 0;
    this._cancelDeferredWaveform = null;
    this._waveformAbortController = null;
    this._statusOverlayEl = null;
    this._isSeeking = false;
    this._progressController = null;
    this._audioDurationProbeToken = 0;
    this._promptPanel = null;
    this._promptInputWrap = null;
    this._isPromptBoxResizing = false;
    this._promptResizeHandle = false;
    this._promptResizeCleanup = null;
    this._rhCancelInFlight = false;
    this._assetMentionRegistryUnsubscribe = null;
    this._assetMentionRegistryRefreshPending = false;
    this._vipInstallId = "";
    this._vipSelectionRetryInProgress = false;
    this._generationNodeHelpTip = null;
    this._modelProviderProfileControl = null;
    this._uiSchemaCleanup = null;
    this._footerControllerCleanup = null;
    this._unsubscribeLocale = null;
    this._toolbarActionCleanups = [];
    this.footerEl = null;
    this._rendererDetailsDeferred = shouldDeferRendererDetailsOnMount(_0x224943);
    this._rendererMediaDeferred = shouldDeferRendererMediaOnMount(_0x224943);
    this._audioTaskOrchestration = createAudioNodeTaskOrchestration({
      nodeId: this.nodeId,
      store: AppStoreDefault,
      api: {
        generateAudio: generateAudio,
        resumeRunningHubAudioTask: resumeRunningHubAudioTask,
        cancelRunningHubAudioTask: cancelRunningHubAudioTask
      },
      ensureConfig: ensureConfig,
      getProviderConfig: getProviderConfig,
      buildResultPatch: (_0x5eced2, _0x4ae9b7) => this._buildAudioResultPatch(_0x5eced2, _0x4ae9b7),
      afterResultCommit: (_0x3052b2, _0x4c8f94) => this._applyAudioResultProjection(_0x3052b2, _0x4c8f94),
      persistTaskState: () => this._persistRunningHubResumeCache(),
      setBusyState: ({
        isGenerating: _0x37cbcf,
        cancelInFlight: _0x218db7
      }) => {
        this._isGenerating = _0x37cbcf;
        this._rhCancelInFlight = _0x218db7;
        this._setGeneratingUi();
      },
      setLoading: _0x1f318d => {
        if (!this.previewEl) {
          return;
        }
        if (_0x1f318d) {
          startLoading(this.previewEl);
        } else {
          stopLoading(this.previewEl);
        }
      },
      onSuccess: (_0x16c52a, {
        recovering = false
      } = {}) => {
        if (recovering) {
          return;
        }
        window.showToast?.(aigenAudioText("generation.completed"), "success");
      },
      onFailure: (_0x431b17, _0x38606a) => this._handleAudioTaskFailure(_0x431b17, _0x38606a),
      messages: {
        generationFailed: () => aigenAudioText("generation.failed"),
        interrupted: () => aigenAudioText("generation.interrupted"),
        interruptedMissingTaskId: () => aigenAudioText("cancel.interruptedMissingTaskId"),
        cancelSuccess: () => aigenAudioText("cancel.success"),
        cancelFailed: () => aigenAudioText("cancel.failed"),
        cancelTaskMissing: () => aigenAudioText("cancel.taskMissing"),
        missingApiKey: () => aigenAudioText("cancel.missingApiKey")
      }
    });
  }
  _getCurrentWorkflow() {
    const workflowKeyFromNodeData = resolveWorkflowKeyFromNodeData(this._data);
    return getWorkflowByKey(workflowKeyFromNodeData) || getDefaultWorkflow();
  }
  _syncWorkflowDefaults() {
    const _0x3c6e3c = this._getCurrentWorkflow();
    const _data = getStoreSnapshot().nodes?.[this.nodeId] || this._data;
    const audioWorkflowDefaultSyncPatch = buildAudioWorkflowDefaultSyncPatch({
      nodeData: _data,
      workflow: _0x3c6e3c
    });
    if (!Object.keys(audioWorkflowDefaultSyncPatch).length) {
      return;
    }
    AppStoreDefault.updateNodeData(this.nodeId, audioWorkflowDefaultSyncPatch);
    this._data = {
      ..._data,
      ...audioWorkflowDefaultSyncPatch
    };
  }
  _setSelectedWorkflow(_0x4cb0a0) {
    const workflowByKey = getWorkflowByKey(_0x4cb0a0);
    if (!workflowByKey) {
      return;
    }
    if (!this._guardVipWorkflowSelection(workflowByKey.key, () => {
      this._vipSelectionRetryInProgress = true;
      try {
        this._setSelectedWorkflow(workflowByKey.key);
      } finally {
        this._vipSelectionRetryInProgress = false;
      }
    })) {
      return;
    }
    const _data = AppStoreDefault.getState?.()?.nodes?.[this.nodeId] || this._data;
    const audioWorkflowSelectionPatch = buildAudioWorkflowSelectionPatch({
      nodeData: _data,
      workflow: workflowByKey
    });
    AppStoreDefault.updateNodeData(this.nodeId, audioWorkflowSelectionPatch);
    this._data = {
      ...this._data,
      ...audioWorkflowSelectionPatch
    };
    this._enforceWorkflowAudioInputLimit();
    this._lastEdgeSig = null;
    this._lastRefMediaSig = "";
    this._lastWorkflowKey = "";
    this._lastRenderedWorkflowKey = "";
    this._refBarWorkflowKey = "";
    this._renderRefBar();
    this._refreshWorkflowUi();
    this._updateSubmitButtonState();
  }
  _closeModelMenu() {
    this._modelMenu?.classList.remove("show");
    if (this._runninghubSubmenu) {
      this._runninghubSubmenu.style.display = "none";
    }
    if (this._submenuCloseTimer) {
      clearTimeout(this._submenuCloseTimer);
      this._submenuCloseTimer = null;
    }
  }
  _openSubmenu() {
    if (!this._runninghubSubmenu) {
      return;
    }
    if (this._submenuCloseTimer) {
      clearTimeout(this._submenuCloseTimer);
      this._submenuCloseTimer = null;
    }
    this._runninghubSubmenu.style.display = "flex";
  }
  _scheduleCloseSubmenu() {
    if (this._submenuCloseTimer) {
      clearTimeout(this._submenuCloseTimer);
    }
    this._submenuCloseTimer = setTimeout(() => {
      if (this._runninghubSubmenu) {
        this._runninghubSubmenu.style.display = "none";
      }
      this._submenuCloseTimer = null;
    }, 150);
  }
  _refreshWorkflowUi() {
    const _0x4df54b = this._getCurrentWorkflow();
    const _data = getStoreSnapshot().nodes?.[this.nodeId] || this._data;
    if (this._data !== _data) {
      this._data = _data;
    }
    if (this._modelLabelEl) {
      this._modelLabelEl.textContent = _0x4df54b.label;
    }
    this._syncPromptInputVisibility(_0x4df54b.key);
    this._syncAudioPromptHelpTip(_0x4df54b.key);
    const _0xdd3e9a = syncAudioWorkflowSchemaSlots({
      root: this._root,
      workflow: _0x4df54b,
      nodeData: this._data,
      elements: this._workflowSchemaSlotElements,
      lastRenderedWorkflowKey: this._lastRenderedWorkflowKey
    });
    this._lastRenderedWorkflowKey = _0xdd3e9a.lastRenderedWorkflowKey;
    this._runninghubSubmenu?.querySelectorAll(".floating-menu-item").forEach(element_50a18e => {
      element_50a18e.classList.toggle("active", element_50a18e.dataset.value === _0x4df54b.key);
    });
    this._modelMenu?.querySelectorAll(".node-menu-submenu .floating-menu-item").forEach(element_3e4974 => {
      element_3e4974.classList.toggle("active", element_3e4974.dataset.value === _0x4df54b.key);
    });
    this._syncModelProviderProfileControl();
  }
  refreshModelRegistryUi() {
    if (this._rendererDetailsDeferred === true || !this.footerEl) {
      return false;
    }
    this._renderFooter(this.footerEl);
    this._refreshWorkflowUi();
    this._updateSubmitButtonState();
    return true;
  }
  _getGenerationNodeHelpText(_0x1dbe80 = this._getCurrentWorkflow().key) {
    return getGenerationNodeHelpTooltip({
      kind: "audio",
      key: _0x1dbe80
    });
  }
  _ensureGenerationNodeHelpTip() {
    if (this._generationNodeHelpTip || !this._promptPanel) {
      return this._generationNodeHelpTip;
    }
    this._generationNodeHelpTip = createGenerationNodeHelpTipController({
      panel: this._promptPanel,
      getHelpText: () => this._getGenerationNodeHelpText(),
      ariaLabel: aigenAudioText("help.ariaLabel")
    });
    return this._generationNodeHelpTip;
  }
  _syncAudioPromptHelpTip() {
    this._ensureGenerationNodeHelpTip()?.sync();
  }
  _ensureModelProviderProfileControl() {
    if (this._modelProviderProfileControl || !this._promptPanel) {
      return this._modelProviderProfileControl;
    }
    this._modelProviderProfileControl = createModelProviderProfileControl({
      panel: this._promptPanel,
      getNodeData: () => AppStoreDefault.getState().nodes?.[this.nodeId] || this._data || {},
      onChange: _0x1db02e => AppStoreDefault.updateNodeData(this.nodeId, _0x1db02e)
    });
    return this._modelProviderProfileControl;
  }
  _syncModelProviderProfileControl() {
    this._ensureModelProviderProfileControl()?.sync();
  }
  _syncPromptInputVisibility(_0x3df4bd = this._getCurrentWorkflow().key) {
    if (!this._promptInputWrap || !this.promptEl) {
      return;
    }
    const _0x32bbe6 = doesAudioWorkflowAcceptTextInput(_0x3df4bd);
    this._promptInputWrap.hidden = !_0x32bbe6;
    this._promptInputWrap.classList.toggle("is-hidden", !_0x32bbe6);
    this.promptEl.setAttribute("aria-hidden", _0x32bbe6 ? "false" : "true");
    this.promptEl.contentEditable = _0x32bbe6 ? "true" : "false";
    syncAudioPromptPlaceholder(this.promptEl, _0x3df4bd);
  }
  _resolveAudioRefUrl(_0x30bc97) {
    return resolveCanvasAudioUrl(_0x30bc97);
  }
  _getAudioResultItems(asset = this._data) {
    const _0x19e7df = Array.isArray(asset?.audios) ? asset.audios : [];
    if (_0x19e7df.length > 0) {
      return _0x19e7df.filter(_0x2d7a2e => _0x2d7a2e && typeof _0x2d7a2e === "object").map(_0x4c06d4 => ({
        ..._0x4c06d4,
        audioUrl: resolveCanvasAudioUrl(_0x4c06d4) || String(_0x4c06d4.audioUrl || "").trim()
      })).filter(_0x581d57 => String(_0x581d57.audioUrl || _0x581d57.localPath || "").trim());
    }
    const canvasAudioUrl = resolveCanvasAudioUrl(asset);
    if (!canvasAudioUrl) {
      return [];
    }
    return [{
      audioUrl: canvasAudioUrl,
      src: canvasAudioUrl,
      localPath: normalizeLocalPath(asset?.localPath || canvasAudioUrl),
      waveformLocalPath: asset?.waveformLocalPath,
      audioDuration: asset?.audioDuration,
      assetId: asset?.assetId,
      derivativeStatus: asset?.derivativeStatus,
      fileName: asset?.fileName
    }];
  }
  _getMainAudioIndex(_0x3055be = this._data, _0x3f3e63 = 0) {
    const _0x18da49 = Number(_0x3055be?.mainAudioIndex);
    if (!Number.isFinite(_0x18da49) || _0x18da49 < 0) {
      return 0;
    }
    return Math.min(Math.max(0, Math.trunc(_0x18da49)), Math.max(0, _0x3f3e63 - 1));
  }
  _resolveNodeAudioUrl(_0x234745) {
    const _0x4059fb = this._getAudioResultItems(_0x234745);
    if (_0x4059fb.length > 0) {
      const _0x1030d3 = this._getMainAudioIndex(_0x234745, _0x4059fb.length);
      return resolveCanvasAudioUrl(_0x4059fb[_0x1030d3] || _0x4059fb[0]) || "";
    }
    return "";
  }
  _applyAudioMultiToggleVisual(_0x4a3077, _0x5ca2ac) {
    const _audioMultiToggleBtn = this._audioMultiToggleBtn;
    if (!_audioMultiToggleBtn) {
      return;
    }
    _audioMultiToggleBtn.classList.toggle("is-expanded", !!_0x4a3077);
    _audioMultiToggleBtn.innerHTML = _0x4a3077 ? "<span>" + _0x5ca2ac + "</span><svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"9 18 15 12 9 6\"></polyline></svg>" : "<span>" + _0x5ca2ac + "</span><svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"6 9 12 15 18 9\"></polyline></svg>";
  }
  _clearAudioMultiResultStack() {
    if (this._audioMultiResultsContainer) {
      this._audioMultiResultsContainer.remove();
    }
    if (this._audioMultiToggleBtn) {
      this._audioMultiToggleBtn.remove();
    }
    clearMultiResultStackClasses({
      previewEl: this.previewEl,
      stackWrap: this._audioMultiStackWrap
    });
    this._audioMultiResultsContainer = null;
    this._audioMultiStackWrap = null;
    this._audioMultiBackdropWrap = null;
    this._audioMultiToggleBtn = null;
    this._audioMultiBackplateEls = [];
    this._lastAudioResultsKeyStr = "";
  }
  _applyAudioMultiStackLayout({
    count: _0x59f3b7,
    mainIndex: _0x2767dd,
    expanded: _0x46dad9
  }) {
    if (!this.previewEl || !this._audioMultiBackdropWrap) {
      return;
    }
    const offsetWidth = this.previewEl.offsetWidth || this._data?.width || AUDIO_RESULT_WIDTH;
    const offsetHeight = this.previewEl.offsetHeight || this._data?.height || AUDIO_RESULT_HEIGHT;
    const _0x1ea76c = 12;
    const _0x3709ff = 38;
    const _0x9daa8a = 18;
    const _0x4d6fd6 = Math.max(1, offsetWidth - _0x3709ff - 4);
    const _0x56626c = Math.max(1, offsetHeight - _0x9daa8a * 2);
    const multiResultExpandedSlotMap = buildMultiResultExpandedSlotMap({
      imageCount: _0x59f3b7,
      mainIndex: _0x2767dd,
      previewWidth: offsetWidth,
      previewHeight: offsetHeight,
      gap: _0x1ea76c
    });
    this._audioMultiBackdropWrap.querySelectorAll("." + MULTI_RESULT_BACKPLATE_CLASS).forEach(element_56ab55 => {
      const _0x59a85b = Number(element_56ab55.dataset?.imageIndex);
      const _0x4f0a58 = Math.max(1, Number(element_56ab55.dataset?.stackIndex) || 1);
      const multiResultCollapsedFrame = buildMultiResultCollapsedFrame(_0x4f0a58);
      const _0x145a97 = multiResultExpandedSlotMap.get(_0x59a85b);
      const _0x4c072c = !!_0x46dad9 && !!_0x145a97;
      const _0x46f611 = element_56ab55.querySelector(".multi-stack-backplate-media");
      const _0x1c4f66 = "translate(" + multiResultCollapsedFrame.x + "px, " + multiResultCollapsedFrame.y + "px) rotate(" + multiResultCollapsedFrame.rotate + "deg) scale(" + multiResultCollapsedFrame.scale + ")";
      Object.assign(element_56ab55.style, {
        display: _0x4c072c ? "block" : "none",
        top: _0x4c072c ? _0x145a97.top + "px" : _0x9daa8a + "px",
        left: _0x4c072c ? _0x145a97.left + "px" : _0x3709ff + "px",
        width: _0x4c072c ? offsetWidth + "px" : _0x4d6fd6 + "px",
        height: _0x4c072c ? offsetHeight + "px" : _0x56626c + "px",
        opacity: _0x4c072c ? "1" : String(multiResultCollapsedFrame.opacity),
        pointerEvents: _0x4c072c ? "auto" : "none",
        zIndex: _0x4c072c ? String(2 + _0x145a97.order) : String(_0x4f0a58),
        borderRadius: _0x4c072c ? "18px" : "0 var(--radius-16) var(--radius-16) 0",
        transform: _0x4c072c ? "translate(0px, 0px) rotate(0deg) scale(1)" : _0x1c4f66,
        filter: _0x4c072c ? "brightness(1) saturate(1)" : "brightness(0.86) saturate(0.92)",
        transformOrigin: _0x4c072c ? "bottom left" : "center right"
      });
      element_56ab55.classList.toggle("is-expanded-card", _0x4c072c);
      if (_0x46f611) {
        _0x46f611.style.opacity = _0x4c072c ? "1" : "0";
        _0x46f611.style.transform = _0x4c072c ? "scale(1)" : "scale(1.02)";
      }
    });
  }
  _syncAudioMultiResultStack(_0xc12b84 = this._data) {
    if (!this.previewEl) {
      return;
    }
    const _0x459a2a = this._getAudioResultItems(_0xc12b84);
    const _0xefc70e = _0x459a2a.length;
    if (_0xefc70e <= 1) {
      this._clearAudioMultiResultStack();
      return;
    }
    this._root?.style.setProperty("overflow", "visible");
    const _0x2ca18b = this._getMainAudioIndex(_0xc12b84, _0xefc70e);
    const _0x44b589 = !!_0xc12b84?.isAudiosExpanded;
    const _0xf4679a = _0x459a2a.map(_0x1d25a6 => [String(_0x1d25a6.audioUrl || ""), String(_0x1d25a6.localPath || "")].join("|")).join("||");
    const _0x27d245 = _0xf4679a !== this._lastAudioResultsKeyStr || _0x2ca18b !== this._lastMainAudioIndex || !this._audioMultiResultsContainer || !this._audioMultiStackWrap || !this._audioMultiBackdropWrap;
    if (_0x27d245) {
      this._clearAudioMultiResultStack();
      const element = document.createElement("div");
      element.className = "audio-multi-results-container";
      const element2 = document.createElement("div");
      element2.className = MULTI_RESULT_STACK_WRAP_CLASS;
      const multiResultBackplateItems = buildMultiResultBackplateItems({
        imageCount: _0xefc70e,
        mainIndex: _0x2ca18b
      });
      const multiResultBackplates = createMultiResultBackplates(document, _0xefc70e, {
        items: multiResultBackplateItems
      });
      if (multiResultBackplates) {
        element2.appendChild(multiResultBackplates);
        multiResultBackplates.querySelectorAll("." + MULTI_RESULT_BACKPLATE_CLASS).forEach(element_d0776e => {
          const _0x45fb2e = Number(element_d0776e.dataset?.imageIndex);
          if (!Number.isFinite(_0x45fb2e)) {
            return;
          }
          this._audioMultiBackplateEls[_0x45fb2e] = element_d0776e;
          const element3 = document.createElement("div");
          element3.className = "multi-stack-backplate-media audio-multi-wave-preview";
          element3.innerHTML = "<svg width=\"100%\" height=\"80\" viewBox=\"0 0 200 80\" preserveAspectRatio=\"none\">\n              <path d=\"" + WAVE_PATH + "\" stroke=\"var(--blue)\" stroke-width=\"2\" stroke-linecap=\"round\"/>\n              <path d=\"M0,40 L200,40\" stroke=\"var(--blue)\" stroke-width=\"1\" stroke-dasharray=\"2 4\" opacity=\"0.4\"/>\n            </svg>";
          element_d0776e.appendChild(element3);
          element_d0776e.addEventListener("pointerdown", event_36a91 => {
            const _0x1ab401 = AppStoreDefault.getState().nodes?.[this.nodeId] || {};
            if (_0x1ab401?.isAudiosExpanded) {
              event_36a91.stopPropagation();
            }
          });
          element_d0776e.addEventListener("click", event_34d95c => {
            const _0x4ca473 = AppStoreDefault.getState().nodes?.[this.nodeId] || {};
            if (!_0x4ca473?.isAudiosExpanded) {
              return;
            }
            event_34d95c.preventDefault();
            event_34d95c.stopPropagation();
            this._selectMainAudioResult(Number(element_d0776e.dataset?.imageIndex));
          });
        });
      }
      const element3 = document.createElement("button");
      element3.type = "button";
      element3.className = "multi-toggle-btn audio-multi-toggle-btn";
      element3.addEventListener("pointerdown", event_2590d7 => {
        if (event_2590d7.button !== 0) {
          return;
        }
        event_2590d7.preventDefault();
        event_2590d7.stopPropagation();
        const _0x3d923b = AppStoreDefault.getState().nodes?.[this.nodeId] || {};
        if (_0x3d923b?.isAudiosExpanded) {
          this._selectMainAudioResult(_0x3d923b.mainAudioIndex ?? this._lastMainAudioIndex ?? 0);
          return;
        }
        AppStoreDefault.updateNodeData(this.nodeId, {
          isAudiosExpanded: true
        });
      });
      element3.addEventListener("click", event_2d13aa => {
        event_2d13aa.preventDefault();
        event_2d13aa.stopPropagation();
      });
      element.appendChild(element2);
      if (this._audioMainSurface && this._audioMainSurface.parentNode === this.previewEl) {
        this.previewEl.insertBefore(element, this._audioMainSurface);
      } else {
        this.previewEl.appendChild(element);
      }
      this.previewEl.appendChild(element3);
      this._audioMultiResultsContainer = element;
      this._audioMultiStackWrap = element2;
      this._audioMultiBackdropWrap = multiResultBackplates;
      this._audioMultiToggleBtn = element3;
      this._lastAudioResultsKeyStr = _0xf4679a;
    }
    syncMultiResultStackClasses({
      previewEl: this.previewEl,
      stackWrap: this._audioMultiStackWrap,
      isActive: _0xefc70e > 1,
      isExpanded: _0x44b589
    });
    this._applyAudioMultiToggleVisual(_0x44b589, _0xefc70e);
    this._applyAudioMultiStackLayout({
      count: _0xefc70e,
      mainIndex: _0x2ca18b,
      expanded: _0x44b589
    });
    this._lastMainAudioIndex = _0x2ca18b;
    this._lastIsAudiosExpanded = _0x44b589;
  }
  _selectMainAudioResult(_0x44b4b5 = 0) {
    const _data = AppStoreDefault.getState().nodes?.[this.nodeId] || this._data || {};
    const _0x2c1dfd = this._getAudioResultItems(_data);
    if (_0x2c1dfd.length === 0) {
      return;
    }
    const _0x5a074a = Number.isFinite(Number(_0x44b4b5)) ? Math.min(_0x2c1dfd.length - 1, Math.max(0, Math.trunc(Number(_0x44b4b5)))) : 0;
    const _0x14648f = _0x2c1dfd[_0x5a074a] || _0x2c1dfd[0];
    const canvasAudioUrl = resolveCanvasAudioUrl(_0x14648f);
    if (!canvasAudioUrl) {
      return;
    }
    const _0x42bc42 = {
      mainAudioIndex: _0x5a074a,
      isAudiosExpanded: false,
      audioUrl: canvasAudioUrl,
      src: canvasAudioUrl,
      localPath: normalizeLocalPath(_0x14648f.localPath || canvasAudioUrl)
    };
    for (const _0x4c4313 of ["waveformLocalPath", "assetId", "derivativeStatus", "fileName", "audioDuration"]) {
      if (_0x14648f[_0x4c4313] !== undefined) {
        _0x42bc42[_0x4c4313] = _0x14648f[_0x4c4313];
      }
    }
    AppStoreDefault.updateNodeData(this.nodeId, _0x42bc42);
  }
  _resolveVideoRefUrl(_0x10c61c) {
    const _0xe30fae = Number.isFinite(Number(_0x10c61c?.mainVideoIndex)) ? Math.max(0, Math.trunc(Number(_0x10c61c.mainVideoIndex))) : 0;
    const _0x1d6179 = Array.isArray(_0x10c61c?.videos) ? _0x10c61c.videos[_0xe30fae] || _0x10c61c.videos[0] : null;
    return resolveCanvasVideoUrl(_0x1d6179) || resolveCanvasVideoUrl(_0x10c61c);
  }
  async _persistAudioOutput(_0x5b7b81) {
    const audioRemoteUrl = normalizeAudioRemoteUrl(_0x5b7b81);
    if (!audioRemoteUrl) {
      return {
        localPath: "",
        audioUrl: ""
      };
    }
    const localPath = normalizeLocalPath(audioRemoteUrl);
    if (localPath) {
      const _0x3da396 = localPath;
      return {
        localPath: _0x3da396,
        audioUrl: localUrlFromPath(_0x3da396)
      };
    }
    try {
      const _0x45a0e9 = await saveRemoteAudioLocallyDetailed(audioRemoteUrl);
      const resultLocalPath = pickResultLocalPath(_0x45a0e9);
      if (resultLocalPath) {
        const audioDurationSec = pickAudioDurationSec(_0x45a0e9?.audioDuration, _0x45a0e9?.duration);
        return {
          ...(_0x45a0e9 && typeof _0x45a0e9 === "object" ? _0x45a0e9 : {}),
          localPath: resultLocalPath,
          audioUrl: localUrlFromPath(resultLocalPath),
          ...(audioDurationSec > 0 ? {
            audioDuration: audioDurationSec
          } : {})
        };
      }
    } catch (error_13c421) {
      console.error("[AIGenAudioNode] 音频落盘失败:", error_13c421);
      const _0x15043f = error_13c421?.message ? ": " + error_13c421.message : "";
      throw new Error(aigenAudioText("errors.localSaveGeneratedFailed") + _0x15043f);
    }
    throw new Error(aigenAudioText("errors.localSaveGeneratedFailed"));
  }
  _persistRunningHubResumeCache() {
    try {
      window._triggerLocalCacheSave?.();
    } catch {}
  }
  _isRunningHubRecoverableRunningTask(_0x5e4c01 = this._data) {
    const _0x25448a = String(_0x5e4c01?.provider || "").trim().toLowerCase();
    if (_0x25448a !== "runninghubwf" && _0x25448a !== "runninghub") {
      return false;
    }
    const _0x3d18fb = String(_0x5e4c01?.rhTaskId || "").trim();
    if (!_0x3d18fb) {
      return false;
    }
    const _0x10e05c = String(_0x5e4c01?.rhTaskStatus || "").trim().toLowerCase();
    if (_0x10e05c === "success" || _0x10e05c === "failed" || _0x10e05c === "idle" || _0x10e05c === "cancelled") {
      return false;
    }
    return true;
  }
  _stopRunningHubRecovery(_0x36b5b8 = false) {
    this._audioTaskOrchestration?.resetRecovery({
      resetRecovering: _0x36b5b8
    });
  }
  _setGeneratingUi() {
    if (!this.btnEl) {
      return;
    }
    const _data = AppStoreDefault.getState().nodes?.[this.nodeId] || this._data || {};
    const _0x18c8ec = String(_data?.provider || "runninghubwf").toLowerCase();
    const _0x815df5 = _0x18c8ec === "runninghubwf" || _0x18c8ec === "runninghub";
    const generationButtonMode = resolveGenerationButtonMode(_data, {
      cancellable: _0x815df5,
      cancelInFlight: this._rhCancelInFlight === true
    });
    if (generationButtonMode.busy) {
      if (_0x815df5) {
        setGenerateButtonCancellableUi(this.btnEl, {
          title: aigenAudioText("buttons.generateCancellable"),
          tooltip: aigenAudioText("buttons.generateCancellable"),
          ariaLabel: aigenAudioText("buttons.cancelAudioGeneration"),
          color: "var(--red)",
          busy: true
        });
      } else {
        setGenerateButtonLoadingUi(this.btnEl, {
          title: aigenAudioText("buttons.generate"),
          disabled: true,
          ariaLabel: aigenAudioText("buttons.generate")
        });
      }
      this.btnEl.disabled = generationButtonMode.disabled;
      this.btnEl.style.cursor = generationButtonMode.cursor;
      return;
    }
    resetGenerateButtonIdleUi(this.btnEl, aigenAudioText("buttons.generate"));
    this._updateSubmitButtonState();
  }
  _guardVipWorkflowSelection(_0x2ed57a, _0x217478 = null) {
    const workflowGateModelId = getWorkflowGateModelId(_0x2ed57a);
    if (!workflowGateModelId) {
      return true;
    }
    const isModelAllowedBySubscription = window.isModelAllowedBySubscription;
    const _0x69a56f = typeof isModelAllowedBySubscription === "function" ? isModelAllowedBySubscription(workflowGateModelId, "runninghubwf") : true;
    if (_0x69a56f) {
      return true;
    }
    if (this._vipSelectionRetryInProgress) {
      return false;
    }
    if (typeof window.openSubscriptionDialog === "function") {
      window.openSubscriptionDialog({
        modelId: workflowGateModelId,
        provider: "runninghubwf",
        onSuccess: _0x217478
      });
    } else {
      window.showToast?.(aigenAudioText("vip.needAuthorization"), "warn");
    }
    return false;
  }
  async runGeneration(_0x26030b = {}) {
    return this._onGenerate(null, _0x26030b);
  }
  async cancelGeneration() {
    return this._audioTaskOrchestration.cancelGeneration();
  }
  getGenerationStatus() {
    return this._audioTaskOrchestration.getGenerationStatus();
  }
  async _handleGenerateOrCancel(_0x3176ad = null) {
    const _data = AppStoreDefault.getState().nodes?.[this.nodeId] || this._data || {};
    const _0x3a3856 = String(_data?.provider || "runninghubwf").trim().toLowerCase();
    const _0x25f4cc = _0x3a3856 === "runninghubwf" || _0x3a3856 === "runninghub";
    if (shouldAllowCancel(_data, {
      cancellable: _0x25f4cc,
      cancelInFlight: this._rhCancelInFlight === true
    })) {
      await this._cancelRunningHubWorkflowTask();
      return;
    }
    await this._onGenerate(_0x3176ad);
  }
  async _cancelRunningHubWorkflowTask() {
    return this._audioTaskOrchestration.cancelGeneration();
  }
  async _buildAudioResultPatch(_0x1a03fa, _0x57d316) {
    const audioGenerationResultPatch = await buildAudioGenerationResultPatch(_0x1a03fa, {
      startedAt: _0x57d316,
      persistAudioOutput: _0x4b1354 => this._persistAudioOutput(_0x4b1354)
    });
    if (!audioGenerationResultPatch?.audioUrl || !audioGenerationResultPatch?.localPath) {
      throw new Error(aigenAudioText("errors.localSaveGeneratedFailed"));
    }
    return audioGenerationResultPatch;
  }
  _applyAudioResultProjection(asset, _0xeac8a0) {
    const _0x55fcd6 = {
      audioUrl: asset.audioUrl,
      src: asset.src,
      localPath: asset.localPath,
      audioDuration: asset.audioDuration,
      waveformLocalPath: asset.waveformLocalPath,
      assetId: asset.assetId,
      derivativeStatus: asset.derivativeStatus,
      fileName: asset.fileName
    };
    this._dispatchGenerationHistoryAudio(asset.audios || _0x55fcd6, _0xeac8a0);
    this._applyResultWideLayout({
      ...this._data,
      ...asset,
      ..._0x55fcd6
    }, true);
    this._syncAudioMultiResultStack({
      ...this._data,
      ...asset,
      ..._0x55fcd6
    });
    return {
      finalUrl: _0x55fcd6.audioUrl,
      finalLocalPath: _0x55fcd6.localPath,
      patch: asset
    };
  }
  async _applyAudioResultAndStore(_0x16db87, _0x4b7ca, {
    writeStore = true
  } = {}) {
    const _0x5c9e3f = await this._buildAudioResultPatch(_0x16db87, _0x4b7ca);
    if (writeStore) {
      AppStoreDefault.updateNodeData(this.nodeId, _0x5c9e3f);
    }
    return this._applyAudioResultProjection(_0x5c9e3f, _0x4b7ca);
  }
  _dispatchGenerationHistoryAudio(_0x4e8182, _0x40fc42) {
    if (typeof window === "undefined" || typeof window.dispatchEvent !== "function") {
      return;
    }
    const _0x3b581a = (Array.isArray(_0x4e8182) ? _0x4e8182 : [_0x4e8182]).filter(_0x271cf5 => _0x271cf5 && typeof _0x271cf5 === "object" && String(_0x271cf5.audioUrl || _0x271cf5.localPath || "").trim());
    if (_0x3b581a.length === 0) {
      return;
    }
    const _data = AppStoreDefault.getState().nodes?.[this.nodeId] || this._data || {};
    try {
      window.dispatchEvent(new CustomEvent(GENERATION_HISTORY_EVENT, {
        detail: {
          kind: "audio",
          sourceNodeId: this.nodeId,
          nodeData: _data,
          audios: _0x3b581a,
          startedAt: _0x40fc42,
          createdAt: Date.now()
        }
      }));
    } catch {}
  }
  async _maybeResumeRunningHubTask() {
    const _data = getStoreSnapshot().nodes?.[this.nodeId] || this._data || {};
    if (this._isGenerating && _data?.rhTaskRecovering !== true) {
      return null;
    }
    if (!this._isRunningHubRecoverableRunningTask(_data)) {
      this._stopRunningHubRecovery(false);
      return null;
    }
    const _0x5e0d35 = await this._buildPayload();
    if (!_0x5e0d35) {
      return null;
    }
    return this._audioTaskOrchestration.resumeIfNeeded({
      payload: _0x5e0d35,
      startedAt: Number(_data?.rhTaskStartedAt || _data?.generationStartTime || Date.now())
    });
  }
  _applyResultWideLayout(_0x12e0bc = null, _0x2314cb = false) {
    const _data = _0x12e0bc || this._data || {};
    const _0x46a5d4 = this._resolveNodeAudioUrl(_data);
    if (!_0x46a5d4) {
      return;
    }
    const _0x2e72ac = Number(_data.width || 0);
    const _0x2fdc1e = Number(_data.height || 0);
    if (!_0x2314cb && _0x2e72ac > 0 && _0x2fdc1e > 0) {
      const _0x153147 = _0x2e72ac / _0x2fdc1e;
      const _0x35433a = _0x153147 >= 2 && _0x2e72ac >= AUDIO_RESULT_WIDTH - 20 && _0x2fdc1e <= AUDIO_RESULT_HEIGHT + 40;
      const _0x40bed8 = Math.abs(_0x153147 - AUDIO_RESULT_RATIO) <= 0.08;
      if (_0x35433a || _0x40bed8) {
        return;
      }
    }
    const _0x3dd5c9 = _0x2e72ac > 0 ? _0x2e72ac : AUDIO_RESULT_WIDTH;
    const _0xaa9f9f = _0x2fdc1e > 0 ? _0x2fdc1e : AUDIO_RESULT_HEIGHT;
    const _0x32d538 = Number(_data.x || 0) + _0x3dd5c9 / 2;
    const _0x26dd9f = Number(_data.y || 0) + _0xaa9f9f / 2;
    const _0x1651bc = Math.round(_0x32d538 - AUDIO_RESULT_WIDTH / 2);
    const _0x34c5c2 = Math.round(_0x26dd9f - AUDIO_RESULT_HEIGHT / 2);
    if (_0x2e72ac === AUDIO_RESULT_WIDTH && _0x2fdc1e === AUDIO_RESULT_HEIGHT && Number(_data.x || 0) === _0x1651bc && Number(_data.y || 0) === _0x34c5c2) {
      return;
    }
    AppStoreDefault.updateNodeData(this.nodeId, {
      width: AUDIO_RESULT_WIDTH,
      height: AUDIO_RESULT_HEIGHT,
      x: _0x1651bc,
      y: _0x34c5c2
    });
  }
  _collectInputs(_0x351400 = null) {
    const incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId);
    const nodes = getStoreSnapshot().nodes || {};
    const _0x500d5a = [];
    const _0x1280fe = [];
    const _0x732733 = [];
    const key = this._getCurrentWorkflow().key;
    const _0x2921e4 = doesAudioWorkflowAcceptTextInput(key);
    incomingEdges.forEach(_0x41eb1c => {
      const _0x9c0a81 = nodes[_0x41eb1c.sourceId];
      if (!_0x9c0a81) {
        return;
      }
      const _0x1cc71b = String(_0x9c0a81.type || "");
      if (_0x2921e4 && TEXT_INPUT_TYPES.has(_0x1cc71b)) {
        const _0x48b66c = String(_0x9c0a81.outputText || _0x9c0a81.text || _0x9c0a81.content || _0x9c0a81.prompt || "").trim();
        if (!_0x48b66c) {
          return;
        }
        _0x500d5a.push({
          edgeId: _0x41eb1c.id,
          sourceId: _0x41eb1c.sourceId,
          sourceType: _0x1cc71b,
          text: _0x48b66c
        });
        return;
      }
      if (AUDIO_INPUT_TYPES.has(_0x1cc71b)) {
        const _0x1bc7f1 = this._resolveAudioRefUrl(_0x9c0a81);
        if (!_0x1bc7f1) {
          return;
        }
        _0x1280fe.push({
          edgeId: _0x41eb1c.id,
          sourceId: _0x41eb1c.sourceId,
          sourceType: _0x1cc71b,
          refSlot: String(_0x41eb1c?.refSlot || ""),
          fileName: _0x9c0a81.fileName,
          size: _0x9c0a81.fileSize,
          audioDuration: pickAudioDurationSec(_0x9c0a81.audioDuration, _0x9c0a81.duration),
          url: _0x1bc7f1
        });
        return;
      }
      if (VIDEO_INPUT_TYPES.has(_0x1cc71b)) {
        const _0x4f8141 = this._resolveVideoRefUrl(_0x9c0a81);
        if (!_0x4f8141) {
          return;
        }
        _0x732733.push({
          edgeId: _0x41eb1c.id,
          sourceId: _0x41eb1c.sourceId,
          sourceType: _0x1cc71b,
          url: _0x4f8141
        });
      }
    });
    const _0xe03ed2 = [];
    const _0x1b8688 = _0x2921e4 ? resolvePresetPromptTextWithTextRefs({
      template: _0x351400,
      promptEl: this.promptEl,
      inEdges: incomingEdges,
      nodes: nodes,
      assetInputRefs: _0xe03ed2,
      assetMediaCounts: {
        image: 0,
        video: 0,
        audio: 0
      },
      allowedAssetTypes: ["text", "audio"]
    }) : "";
    const _data = nodes?.[this.nodeId] || this._data || {};
    _0xe03ed2.push(...getPromptAssetInputRefsFromNode(_data, {
      allowedTypes: ["audio"]
    }));
    const audioWorkflowInputPlan = buildAudioWorkflowInputPlan({
      workflowKey: key,
      audioRefs: _0x1280fe,
      assetInputRefs: _0xe03ed2
    });
    return {
      prompt: String(_0x1b8688 || "").trim(),
      textInputs: _0x500d5a,
      audioRefs: audioWorkflowInputPlan.audioRefs,
      imageRefs: collectAudioWorkflowImageInputs(key, incomingEdges, nodes),
      videoRefs: _0x732733
    };
  }
  _validatePayload(_0x36e7b3) {
    const workflowByKey = getWorkflowByKey(_0x36e7b3?.audioWorkflowKey) || getDefaultWorkflow();
    const _0x47c1cd = workflowByKey.validate(_0x36e7b3);
    return {
      ok: !_0x47c1cd,
      message: _0x47c1cd
    };
  }
  _buildPayloadSnapshot(_0x5d5b96 = null) {
    const _0x2ba13c = this._getCurrentWorkflow();
    const _0x22cde5 = this._collectInputs(_0x5d5b96);
    const _0x478304 = String(_0x2ba13c.provider || "runninghubwf").trim();
    const _0x5c0d79 = String(_0x2ba13c.adapterType || "workflow").trim();
    const _0x7be1d = String(this._data?.providerProfileId || this._data?.rhProviderProfileId || "").trim();
    const _0x2f104d = (_0x478304 === "runninghubwf" || _0x478304 === "runninghub") && _0x7be1d ? normalizeRunningHubModelApiProfileId(_0x7be1d) : "";
    const plainGenerationParams = getPlainGenerationParams(this._data?.generationParams);
    const _0x1faee1 = {
      nodeId: this.nodeId,
      provider: _0x478304,
      adapterType: _0x5c0d79,
      audioWorkflowKey: _0x2ba13c.key,
      audioWorkflowLabel: _0x2ba13c.label,
      executionId: _0x2ba13c.executionId || "",
      prompt: normalizePromptForBackend(_0x2ba13c.key, _0x22cde5.prompt),
      textInputs: _0x22cde5.textInputs.map(_0x6e3ccb => _0x6e3ccb.text),
      audioRefs: _0x22cde5.audioRefs,
      imageRefs: _0x22cde5.imageRefs,
      videoRefs: _0x22cde5.videoRefs,
      generationParams: plainGenerationParams,
      installId: String(this._vipInstallId || window.__aicInstallId || "").trim(),
      ...(_0x2f104d ? {
        providerProfileId: _0x2f104d,
        rhProviderProfileId: _0x2f104d
      } : {})
    };
    if (_0x478304 === "runninghubwf") {
      _0x1faee1.rhInstanceType = normalizeRunningHubInstanceType(resolveWorkflowSchemaParam(this._data, _0x2ba13c.key, "rhInstanceType"));
    }
    const _0x31e2a1 = this._validatePayload(_0x1faee1);
    return {
      payload: _0x1faee1,
      validation: _0x31e2a1
    };
  }
  _enforceWorkflowAudioInputLimit() {
    const _0x42cfb1 = this._getCurrentWorkflow();
    const audioWorkflowInputLimit = getAudioWorkflowInputLimit(_0x42cfb1.key);
    const incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId);
    const nodes = getStoreSnapshot().nodes || {};
    const _0x54fbe2 = incomingEdges.filter(_0x3f1881 => {
      const _0x42a8f6 = nodes[_0x3f1881.sourceId];
      return AUDIO_INPUT_TYPES.has(String(_0x42a8f6?.type || ""));
    });
    if (_0x54fbe2.length <= audioWorkflowInputLimit) {
      return;
    }
    const _0x25c3cb = [..._0x54fbe2].sort((_0x1563bc, _0x2396f0) => {
      const _0x593b08 = Number(_0x1563bc?.createdAt || 0);
      const _0x387a60 = Number(_0x2396f0?.createdAt || 0);
      return _0x593b08 - _0x387a60;
    });
    const _0xa344eb = _0x25c3cb.slice(0, Math.max(0, _0x25c3cb.length - audioWorkflowInputLimit));
    if (!_0xa344eb.length) {
      return;
    }
    AppStoreDefault.batch(() => {
      _0xa344eb.forEach(_0x17801e => AppStoreDefault.removeEdge(_0x17801e.id));
    });
  }
  _syncPickConnectVisualState() {
    const pickConnectMode = getStoreSnapshot().pickConnectMode || {};
    const _0x91f001 = !!pickConnectMode.active && pickConnectMode.sourceNodeId === this.nodeId;
    const _attachBtnIcon = this.refBarEl?.querySelector(".prompt-attachment-btn .btn-icon") || this._attachBtnIcon;
    if (_attachBtnIcon) {
      this._attachBtnIcon = _attachBtnIcon;
      _attachBtnIcon.style.transition = "opacity 0.2s ease, transform 0.2s ease";
      _attachBtnIcon.style.opacity = _0x91f001 ? "0" : "";
      _attachBtnIcon.style.transform = _0x91f001 ? "scale(0.4)" : "";
      _attachBtnIcon.style.pointerEvents = _0x91f001 ? "none" : "";
    }
    if (this._placeholderEl) {
      const element_54c004 = this._placeholderEl.querySelector(".placeholder-icon-svg");
      if (element_54c004) {
        if (_0x91f001) {
          element_54c004.classList.add("is-pick-connecting");
        } else {
          element_54c004.classList.remove("is-pick-connecting");
        }
      }
    }
  }
  _fmtTime(_0x208e53) {
    if (!_0x208e53 || isNaN(_0x208e53)) {
      return "0:00";
    }
    return Math.floor(_0x208e53 / 60) + ":" + String(Math.floor(_0x208e53 % 60)).padStart(2, "0");
  }
  _setPlayIcon(_0x5db4ed) {
    const element_3b840a = this._playBtn?.querySelector?.("svg");
    if (!element_3b840a) {
      return;
    }
    const _0x387e16 = "http://www.w3.org/2000/svg";
    while (element_3b840a.firstChild) {
      element_3b840a.removeChild(element_3b840a.firstChild);
    }
    if (_0x5db4ed) {
      const elementNS = document.createElementNS(_0x387e16, "polygon");
      elementNS.setAttribute("points", "5 3 19 12 5 21 5 3");
      element_3b840a.appendChild(elementNS);
      return;
    }
    const elementNS = document.createElementNS(_0x387e16, "rect");
    elementNS.setAttribute("x", "6");
    elementNS.setAttribute("y", "4");
    elementNS.setAttribute("width", "4");
    elementNS.setAttribute("height", "16");
    const elementNS2 = document.createElementNS(_0x387e16, "rect");
    elementNS2.setAttribute("x", "14");
    elementNS2.setAttribute("y", "4");
    elementNS2.setAttribute("width", "4");
    elementNS2.setAttribute("height", "16");
    element_3b840a.appendChild(elementNS);
    element_3b840a.appendChild(elementNS2);
  }
  _setPlaybackBuffering(_0xa28d4c) {
    const _playBtn = this._playBtn;
    if (!_playBtn) {
      return;
    }
    _playBtn.classList?.toggle?.("is-buffering", _0xa28d4c === true);
    if (_0xa28d4c === true) {
      _playBtn.setAttribute?.("aria-busy", "true");
    } else {
      _playBtn.removeAttribute?.("aria-busy");
    }
  }
  _seekTo(_0x5420d1) {
    const _0x384d07 = this._readAudioDurationSec();
    if (!this.audioEl || _0x384d07 <= 0 || !this._bar) {
      return;
    }
    const boundingClientRect = this._bar.getBoundingClientRect();
    if (!boundingClientRect.width) {
      return;
    }
    let _0x20bcbe = (_0x5420d1 - boundingClientRect.left) / boundingClientRect.width;
    _0x20bcbe = Math.max(0, Math.min(1, _0x20bcbe));
    const _0x438c59 = _0x20bcbe * _0x384d07;
    if (!isFinite(_0x438c59)) {
      return;
    }
    this._isSeeking = true;
    this.audioEl.currentTime = _0x438c59;
    this._progressController?.sync({
      currentTime: _0x438c59,
      duration: _0x384d07,
      force: true,
      showLine: true
    });
    this.audioEl.addEventListener("seeked", () => {
      this._isSeeking = false;
      this._progressController?.sync({
        force: true,
        showLine: true
      });
    }, {
      once: true
    });
  }
  _setAudioPreviewResultState(_0x5c07cd) {
    const _0x38a4ec = !!_0x5c07cd;
    if (this._waveBgEl) {
      this._waveBgEl.style.display = _0x38a4ec ? "" : "none";
    }
    if (this._wavePlayed) {
      this._wavePlayed.style.display = _0x38a4ec ? "" : "none";
    }
    if (this._progressLine) {
      this._progressLine.style.display = _0x38a4ec ? "" : "none";
    }
    if (this._bar) {
      this._bar.style.display = _0x38a4ec ? "" : "none";
    }
    if (this._controlsEl) {
      this._controlsEl.style.display = _0x38a4ec ? "" : "none";
    }
    if (this._placeholderEl) {
      this._placeholderEl.style.display = _0x38a4ec ? "none" : "";
    }
  }
  _getCurrentGateModelId() {
    return getWorkflowGateModelId(this._getCurrentWorkflow().key);
  }
  async _ensureVipAccessForCurrentWorkflow() {
    const _0x30c6d7 = this._getCurrentGateModelId();
    if (!_0x30c6d7) {
      this._vipInstallId = "";
      return true;
    }
    const isModelAllowedBySubscription = window.isModelAllowedBySubscription;
    const _0x1c72f8 = typeof isModelAllowedBySubscription === "function" ? isModelAllowedBySubscription(_0x30c6d7, "runninghubwf") : true;
    if (!_0x1c72f8) {
      if (typeof window.openSubscriptionDialog === "function") {
        window.openSubscriptionDialog({
          modelId: _0x30c6d7,
          provider: "runninghubwf"
        });
      } else {
        window.showToast?.(aigenAudioText("vip.needAuthorization"), "warn");
      }
      return false;
    }
    if (typeof window.ensureSubscriptionInstallId === "function") {
      try {
        this._vipInstallId = String(await window.ensureSubscriptionInstallId()).trim();
      } catch {
        this._vipInstallId = "";
      }
    } else {
      this._vipInstallId = String(window.__aicInstallId || "").trim();
    }
    return true;
  }
  async _resolveAudioDurationSec(_0x17a44b) {
    const _0xea3969 = String(_0x17a44b || "").trim();
    if (!_0xea3969) {
      return 0;
    }
    return await loadAudioDurationMetadataSec(_0xea3969, {
      timeoutMs: 5000
    });
  }
  async _validateAdvancedVoiceCloneDurations(_0x4c4113 = []) {
    if (this._getCurrentWorkflow().key !== ADVANCED_VOICE_CLONE_WORKFLOW_KEY) {
      return true;
    }
    const _0x51cd1a = Array.isArray(_0x4c4113) ? _0x4c4113 : [];
    for (const _0x2e3ac2 of _0x51cd1a) {
      const _0x47994c = await this._resolveAudioDurationSec(_0x2e3ac2?.url);
      if (Number.isFinite(_0x47994c) && _0x47994c > 0 && (_0x47994c < ADVANCED_VOICE_CLONE_MIN_SECONDS || _0x47994c > ADVANCED_VOICE_CLONE_MAX_SECONDS)) {
        const _0x2dce7f = String(_0x2e3ac2?.refSlot || "") === "audio2" ? aigenAudioText("refs.audio2") : aigenAudioText("refs.audio1");
        window.showToast?.(aigenAudioText("validation.advancedVoiceDuration", {
          label: _0x2dce7f,
          duration: _0x47994c.toFixed(1)
        }), "warn");
        return false;
      }
    }
    return true;
  }
  _createStatusCard(_0x5d6355, _0x32828d) {
    const element = document.createElement("div");
    element.className = "gen-status-card";
    Object.assign(element.style, {
      display: "flex",
      flexDirection: "column",
      alignItems: "center",
      justifyContent: "center",
      width: "100%",
      height: "100%",
      gap: "8px",
      padding: "16px",
      boxSizing: "border-box",
      background: "var(--bg-panel-card)",
      textAlign: "center"
    });
    const _0x429271 = Number(_0x32828d) === 0;
    const _0x3ea8e2 = _0x429271 ? "var(--green)" : "var(--white-80)";
    element.innerHTML = "\n      <svg width=\"24\" height=\"24\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"" + _0x3ea8e2 + "\" stroke-width=\"2\">\n        <circle cx=\"12\" cy=\"12\" r=\"10\"/><path d=\"" + (_0x429271 ? "M8 12l2.5 2.5L16 9" : "M12 8v5") + "\" />" + (_0x429271 ? "" : "<line x1=\"12\" y1=\"16\" x2=\"12.01\" y2=\"16\" />") + "\n      </svg>\n      <span style=\"color:" + _0x3ea8e2 + ";font-size:12px;font-weight:600;line-height:1.4;\">" + _0x5d6355 + "</span>\n    ";
    return element;
  }
  _ensureStatusOverlayEl() {
    if (this._statusOverlayEl) {
      return this._statusOverlayEl;
    }
    this._statusOverlayEl = document.createElement("div");
    this._statusOverlayEl.className = "dreamina-status-overlay";
    Object.assign(this._statusOverlayEl.style, {
      position: "absolute",
      inset: "0",
      display: "flex",
      alignItems: "center",
      justifyContent: "center",
      pointerEvents: "none",
      padding: "16px",
      boxSizing: "border-box",
      zIndex: "11"
    });
    this.previewEl?.appendChild(this._statusOverlayEl);
    return this._statusOverlayEl;
  }
  _clearStatusOverlay() {
    if (!this._statusOverlayEl) {
      return;
    }
    this._statusOverlayEl.remove();
    this._statusOverlayEl = null;
  }
  _syncStatusOverlay(_0x8353e = this._data, _0x4623c6 = false) {
    const _0x3f3500 = String(_0x8353e?.rhStatusMessage || "").trim() || (String(_0x8353e?.jobStatus || "").toLowerCase() === "error" ? getTaskMessage(_0x8353e) : "");
    const rhStatusCode = _0x8353e?.rhStatusCode;
    if (!_0x4623c6 && _0x3f3500) {
      const element_2cd920 = this._ensureStatusOverlayEl();
      element_2cd920.innerHTML = "";
      element_2cd920.appendChild(this._createStatusCard(_0x3f3500, rhStatusCode));
      if (this._placeholderEl) {
        this._placeholderEl.style.display = "none";
      }
      return;
    }
    this._clearStatusOverlay();
  }
  _cancelWaveformRequest() {
    this._waveformLoadingKey = "";
    this._waveToken = Number(this._waveToken || 0) + 1;
    const _waveformAbortController = this._waveformAbortController;
    this._waveformAbortController = null;
    try {
      _waveformAbortController?.abort?.();
    } catch {}
  }
  async _ensureWaveform(_0x2a19ff) {
    const _0x2f1656 = String(_0x2a19ff || "").trim();
    if (!_0x2f1656 || this._rendererWaveformVisible !== true) {
      return;
    }
    const _0x553dae = JSON.stringify([_0x2f1656, this._data?.waveformLocalPath || ""]);
    if (_0x553dae === this._waveformLoadingKey) {
      return;
    }
    this._cancelWaveformRequest();
    if (_0x553dae === this._waveformLoadedKey) {
      return;
    }
    this._waveformLoadingKey = _0x553dae;
    const _waveToken = this._waveToken;
    const _0x2631f8 = typeof AbortController === "function" ? new AbortController() : null;
    this._waveformAbortController = _0x2631f8;
    const _0x30f61d = localPathToUrl(this._data?.waveformLocalPath);
    this._waveformLocalPath = String(this._data?.waveformLocalPath || "").trim();
    let _0x50ddbd = 0;
    const _0x147648 = {
      width: 200,
      height: 80,
      samples: 190,
      signal: _0x2631f8?.signal,
      onDuration: this._readAudioDurationSec() > 0 ? undefined : _0x1062fe => {
        _0x50ddbd = _0x1062fe;
      }
    };
    let _0x1544fe = "";
    try {
      _0x1544fe = await getAudioNodeWaveformPath(_0x2f1656, _0x30f61d, _0x147648);
    } finally {
      if (this._waveformAbortController === _0x2631f8) {
        this._waveformAbortController = null;
        this._waveformLoadingKey = "";
      }
    }
    if (_0x2631f8?.signal?.aborted) {
      return;
    }
    if (!this.audioEl || !this._root || !this._root.isConnected) {
      return;
    }
    if (_waveToken !== this._waveToken) {
      return;
    }
    this._applyResolvedAudioDuration(_0x50ddbd, _0x2f1656);
    if (!_0x1544fe) {
      return;
    }
    this._waveformLoadedKey = _0x553dae;
    if (this._waveBgPath) {
      this._waveBgPath.setAttribute("d", _0x1544fe);
    }
    if (this._waveFgPath) {
      this._waveFgPath.setAttribute("d", _0x1544fe);
    }
  }
  setRendererAudioSurfaceVisible(_0x5ec649) {
    if (this._rendererWaveformVisible === _0x5ec649) {
      return;
    }
    this._rendererWaveformVisible = _0x5ec649;
    if (_0x5ec649) {
      this._ensureWaveform(this._currentSrc);
    } else {
      this._cancelWaveformRequest();
    }
  }
  _renderInitialFooter(_0x300ea2) {
    this.footerEl = _0x300ea2;
    if (this._rendererDetailsDeferred) {
      this._renderDeferredFooterShell(_0x300ea2);
    } else {
      this._renderFooter(_0x300ea2);
    }
  }
  _renderDeferredFooterShell(element_3982cb) {
    if (!element_3982cb) {
      return;
    }
    if (element_3982cb.dataset) {
      element_3982cb.dataset.deferredDetailsShell = "1";
    }
    element_3982cb.innerHTML = "\n      <div class=\"prompt-actions\">\n        <button type=\"button\" class=\"prompt-submit img-gen-btn\" disabled title=\"" + aigenAudioText("buttons.generate") + "\">\n          <svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"19\" x2=\"12\" y2=\"5\"/><polyline points=\"5 12 12 5 19 12\"/></svg>\n        </button>\n      </div>";
    this.modelWrap = null;
    this._modelMenu = null;
    this._runninghubSubmenu = null;
    this._modelLabelEl = null;
    this._workflowSchemaSlotElements = null;
    this.btnEl = element_3982cb.querySelector(".img-gen-btn");
    this.btnEl?.addEventListener("click", () => {
      flushPromptHtmlCommit(this);
      this._handleGenerateOrCancel();
    });
  }
  _renderFooter(element_5927bd) {
    if (!element_5927bd) {
      return;
    }
    if (element_5927bd.dataset) {
      delete element_5927bd.dataset.deferredDetailsShell;
    }
    const _0x1095d3 = this._getCurrentWorkflow();
    element_5927bd.innerHTML = buildAudioWorkflowFooterHtml({
      workflow: _0x1095d3,
      nodeData: this._data,
      workflowItems: buildAudioWorkflowItems(AUDIO_WORKFLOW_VALIDATORS),
      debugIconHtml: DEBUG_WRENCH_ICON_HTML,
      labels: {
        advanced: aigenAudioText("controls.advancedSettings"),
        debugTitle: aigenAudioText("debug.buttonTitle"),
        generateTitle: aigenAudioText("buttons.generate")
      }
    });
    this.modelWrap = element_5927bd.querySelector(".img-model-wrap");
    this.btnEl = element_5927bd.querySelector(".img-gen-btn");
    const _0x5b779f = element_5927bd.querySelector(".debug-wrench-btn");
    const audioWorkflowSchemaSlotElements = collectAudioWorkflowSchemaSlotElements(element_5927bd);
    const modelTrigger = audioWorkflowSchemaSlotElements.modelTrigger;
    const _0x3e9d2b = element_5927bd.querySelector(".img-model-menu");
    const _0xdfddbd = element_5927bd.querySelector("[data-runninghub-toggle]");
    const _0x98249e = element_5927bd.querySelector(".runninghub-submenu");
    const _0x2d14d1 = element_5927bd.querySelector(".img-model-label");
    const advancedButton = audioWorkflowSchemaSlotElements.advancedButton;
    const advancedPanel = audioWorkflowSchemaSlotElements.advancedPanel;
    this._modelMenu = _0x3e9d2b;
    this._runninghubSubmenu = _0x98249e;
    this._modelLabelEl = _0x2d14d1;
    this._workflowSchemaSlotElements = audioWorkflowSchemaSlotElements;
    if (advancedButton && advancedPanel) {
      advancedButton.addEventListener("click", event_32259d => {
        event_32259d.stopPropagation();
        const _0x24f216 = advancedPanel.classList.toggle("show");
        advancedButton.classList.toggle("active", _0x24f216);
        advancedButton.setAttribute("aria-expanded", String(_0x24f216));
      });
    }
    element_5927bd.addEventListener("click", event => {
      const _0x3bfabd = event.target.closest?.("[data-ui-schema-field-help-url]");
      if (!_0x3bfabd || !element_5927bd.contains(_0x3bfabd)) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const _0x451f68 = String(_0x3bfabd.dataset.uiSchemaFieldHelpUrl || "").trim();
      if (_0x451f68) {
        openExternalLink(_0x451f68).catch(() => {});
      }
    });
    this._footerControllerCleanup?.();
    const _0x235a31 = bindNodeFooterController(element_5927bd, {
      onOutsideClose: () => {
        this._closeModelMenu();
        closeAudioWorkflowAdvancedPanel(this._workflowSchemaSlotElements);
      }
    });
    this._footerControllerCleanup = bindGenerationNodeCredentialLifecycle(this, _0x235a31);
    this._uiSchemaCleanup?.();
    this._uiSchemaCleanup = bindAudioWorkflowSchemaSlotControls({
      footer: element_5927bd,
      nodeId: this.nodeId,
      nodeData: this._data,
      store: AppStoreDefault
    });
    _0x5b779f?.addEventListener("click", event_197483 => {
      event_197483.stopPropagation();
      if (globalThis.window?.DEV_MODE !== true) {
        return;
      }
      flushPromptHtmlCommit(this);
      openDebugRequestWindow({
        prepare: async () => {
          const _0x7fdd26 = await this._buildPayload();
          if (!_0x7fdd26) {
            throw new Error("请先填写提示词或连接参考素材。");
          }
          return buildFinalApiDebugPreview(await buildGenerateAudioRequest(_0x7fdd26));
        }
      });
    });
    bindNodeModelMenuTrigger({
      root: element_5927bd,
      trigger: modelTrigger,
      menu: _0x3e9d2b,
      activateMenuKeyboard: activateMenuKeyboard
    });
    const _0x1ace5b = {
      listenConfigChanges: false,
      getProviderProfileId: () => {
        const _data = AppStoreDefault.getState?.()?.nodes?.[this.nodeId] || this._data || {};
        return _data.providerProfileId || _data.rhProviderProfileId || "";
      }
    };
    this._modelCredentialMenuCleanup?.();
    this._modelCredentialMenuCleanup = bindModelCredentialMenu(_0x3e9d2b, _0x1ace5b);
    modelTrigger?.addEventListener("click", () => {
      syncModelCredentialMenu(_0x3e9d2b, _0x1ace5b);
    });
    const _0x396ddd = element_2aba0b => {
      if (element_2aba0b.classList.contains("node-menu-group-header")) {
        return;
      }
      if (element_2aba0b.dataset.boundClick === "true") {
        return;
      }
      element_2aba0b.dataset.boundClick = "true";
      element_2aba0b.addEventListener("click", event_17797a => {
        event_17797a.stopPropagation();
        if (element_2aba0b.dataset.disabled === "true") {
          return;
        }
        const _0xc52273 = String(element_2aba0b.dataset.value || "").trim();
        if (!_0xc52273) {
          return;
        }
        const key = this._getCurrentWorkflow().key;
        this._setSelectedWorkflow(_0xc52273);
        if (this._getCurrentWorkflow().key !== key) {
          this._closeModelMenu();
        }
      });
    };
    _0x98249e?.querySelectorAll(".floating-menu-item").forEach(_0x396ddd);
    _0x3e9d2b?.querySelectorAll(".node-menu-submenu .floating-menu-item").forEach(_0x396ddd);
    _0xdfddbd?.addEventListener("click", event_56bb3e => {
      event_56bb3e.stopPropagation();
    });
    this.btnEl?.addEventListener("click", () => {
      flushPromptHtmlCommit(this);
      this._handleGenerateOrCancel();
    });
  }
  mount() {
    this._clearToolbarActionBindings();
    const element = document.createElement("div");
    element.classList.add("aigen-node-root", "aigen-audio-root");
    this._root = element;
    element.innerHTML = AUDIO_TOOLBAR_HTML;
    this.previewEl = document.createElement("div");
    this.previewEl.className = "node-card media-card audio-card aigen-audio-preview";
    this._audioCard = this.previewEl;
    const element2 = document.createElement("div");
    element2.className = "audio-main-surface";
    this._audioMainSurface = element2;
    this.previewEl.appendChild(element2);
    const element3 = document.createElement("div");
    element3.className = "waveform waveform-bg";
    element3.innerHTML = "<svg width=\"100%\" height=\"80\" viewBox=\"0 0 200 80\" preserveAspectRatio=\"none\">\n      <path d=\"" + WAVE_PATH + "\" stroke=\"var(--blue)\" stroke-width=\"2\" stroke-linecap=\"round\"/>\n      <path d=\"M0,40 L200,40\" stroke=\"var(--blue)\" stroke-width=\"1\" stroke-dasharray=\"2 4\" opacity=\"0.4\"/>\n    </svg>";
    element2.appendChild(element3);
    this._waveBgEl = element3;
    const element4 = document.createElement("div");
    element4.className = "waveform waveform-unplayed";
    element4.innerHTML = "<svg width=\"100%\" height=\"80\" viewBox=\"0 0 200 80\" preserveAspectRatio=\"none\">\n      <path d=\"" + WAVE_PATH + "\" stroke=\"var(--blue)\" stroke-width=\"2\" stroke-linecap=\"round\"/>\n      <path d=\"M0,40 L200,40\" stroke=\"var(--blue)\" stroke-width=\"1\" stroke-dasharray=\"2 4\" opacity=\"0.4\"/>\n    </svg>";
    element2.appendChild(element4);
    this._wavePlayed = element4;
    const _0x5e6924 = this.previewEl.querySelectorAll(".waveform-bg svg path");
    const _0x341687 = this.previewEl.querySelectorAll(".waveform-unplayed svg path");
    this._waveBgPath = _0x5e6924 && _0x5e6924.length ? _0x5e6924[0] : null;
    this._waveFgPath = _0x341687 && _0x341687.length ? _0x341687[0] : null;
    const element5 = document.createElement("div");
    element5.className = "media-progress-line";
    element2.appendChild(element5);
    this._progressLine = element5;
    const element6 = document.createElement("div");
    element6.className = "media-progress-bar";
    element2.appendChild(element6);
    this._bar = element6;
    const element7 = document.createElement("div");
    element7.className = "audio-controls";
    element7.innerHTML = "\n      <button type=\"button\" class=\"audio-play-btn\">\n        <svg width=\"12\" height=\"12\" viewBox=\"0 0 24 24\" fill=\"currentColor\"><polygon points=\"5 3 19 12 5 21 5 3\"/></svg>\n      </button>\n      <div class=\"audio-time-wrap\">\n        <span class=\"audio-time-display\">0:00 / 0:00</span>\n      </div>";
    element2.appendChild(element7);
    this._controlsEl = element7;
    this._playBtn = element7.querySelector(".audio-play-btn");
    this._timeEl = element7.querySelector(".audio-time-display");
    this.audioEl = document.createElement("audio");
    this.audioEl.className = "audio-player";
    this.audioEl.controls = false;
    this.audioEl.draggable = false;
    this.audioEl.preload = "none";
    this._progressController = createAudioPlaybackProgressController({
      audioEl: this.audioEl,
      wavePlayedEl: this._wavePlayed,
      progressLineEl: this._progressLine,
      timeEl: this._timeEl,
      trackEl: this._bar,
      formatTime: _0x2b5cc7 => this._fmtTime(_0x2b5cc7),
      shouldSuppressSync: () => this._isSeeking
    }).attach();
    const element8 = document.createElement("div");
    element8.className = "img-node-placeholder";
    Object.assign(element8.style, {
      display: "flex",
      flexDirection: "column",
      alignItems: "center",
      justifyContent: "center",
      gap: "8px",
      color: "var(--text-muted)",
      pointerEvents: "none",
      userSelect: "none"
    });
    element8.innerHTML = "\n            " + buildAudioPlaceholderSvg();
    this._placeholderEl = element8;
    element2.appendChild(this.audioEl);
    element2.appendChild(element8);
    syncPreviewNodeLoading(this.nodeId, this.previewEl, this._getPreviewGenerateButtonLoadingOptions());
    let _0x342c34 = {
      x: 0,
      y: 0
    };
    this.previewEl.addEventListener("pointerdown", event => {
      if (event.target.closest(".media-progress-bar")) {
        return;
      }
      _0x342c34 = {
        x: event.clientX,
        y: event.clientY
      };
    });
    this.previewEl.addEventListener("pointerup", event => {
      if (event.target.closest(".media-progress-bar") || event.target.closest(".audio-play-btn") || event.target.closest(".audio-controls") || event.target.closest(".audio-multi-toggle-btn") || event.target.closest(".multi-stack-backplate")) {
        return;
      }
      const _0x46f01a = Math.hypot(event.clientX - _0x342c34.x, event.clientY - _0x342c34.y);
      if (_0x46f01a >= 5) {
        return;
      }
      if (!this.audioEl || !this.audioEl.duration) {
        return;
      }
      const boundingClientRect = this.previewEl.getBoundingClientRect();
      const _0x381721 = Math.max(0, Math.min(1, (event.clientX - boundingClientRect.left) / boundingClientRect.width));
      const _0x172cfe = _0x381721 * this.audioEl.duration;
      this.audioEl.currentTime = _0x172cfe;
      this._progressController?.sync({
        currentTime: _0x172cfe,
        duration: this.audioEl.duration,
        force: true,
        showLine: true
      });
    });
    this._bar?.addEventListener("click", event_206b1d => {
      this._seekTo(event_206b1d.clientX);
    });
    this._playBtn?.addEventListener("pointerdown", event_454a55 => {
      event_454a55.stopPropagation();
      if (!this._currentSrc) {
        return;
      }
      if (this.audioEl.paused) {
        this._playAudio();
      } else {
        this.audioEl.pause();
      }
    });
    this.audioEl.addEventListener("play", () => this._setPlayIcon(false));
    this.audioEl.addEventListener("pause", () => {
      this._setPlaybackBuffering(false);
      this._setPlayIcon(true);
    });
    this.audioEl.addEventListener("waiting", () => {
      if (this.audioEl?.paused === false) {
        this._setPlaybackBuffering(true);
      }
    });
    this.audioEl.addEventListener("playing", () => {
      this._setPlaybackBuffering(false);
    });
    this.audioEl.addEventListener("ended", () => {
      this._setPlaybackBuffering(false);
    });
    this._unregisterAudioPlaybackClient?.();
    this._unregisterAudioPlaybackClient = registerAudioPlaybackClient(this.nodeId, {
      stopForExternalPlayback: () => this._stopAudioForExternalPlayback()
    });
    this._releaseRendererPlaybackPin?.();
    this._releaseRendererPlaybackPin = bindRendererMediaPlaybackPin(this.audioEl, this.nodeId);
    const _0x30cb83 = this._resolveNodeAudioUrl(this._data);
    if (_0x30cb83) {
      if (this._rendererMediaDeferred) {
        this._prepareDeferredAudio(_0x30cb83);
      } else {
        this._prepareAudio(_0x30cb83);
        this._applyResultWideLayout(this._data, false);
        this._setAudioPreviewResultState(true);
        this._syncAudioMultiResultStack(this._data);
      }
    } else {
      this._setAudioPreviewResultState(false);
      this._syncStatusOverlay(this._data, false);
      this._syncAudioMultiResultStack(this._data);
    }
    element.appendChild(this.previewEl);
    const element9 = document.createElement("div");
    element9.className = "text-prompt-panel";
    this._promptPanel = element9;
    this._syncModelProviderProfileControl();
    element9.addEventListener("pointerdown", event_3810cf => {
      event_3810cf.stopPropagation();
    });
    element9.addEventListener("dblclick", event => {
      if (!event.target.closest(".prompt-textarea")) {
        event.preventDefault();
        event.stopPropagation();
      }
    });
    this.refBarEl = document.createElement("div");
    this.refBarEl.className = "node-ref-bar";
    element9.appendChild(this.refBarEl);
    this.refBarEl.addEventListener("click", event => {
      if (handleRefThumbDeleteClick(this, event)) {
        return;
      }
      const _0x20b722 = event.target.closest(".rh-v5-ref-box[data-slot]");
      if (_0x20b722) {
        event.stopPropagation();
        event.preventDefault();
        const _0x2a3ba7 = String(_0x20b722.dataset.slot || "").trim();
        if (!_0x2a3ba7 || !this._audioRefUploadInput || this._audioRefUploadPending) {
          return;
        }
        this._audioRefUploadSlot = _0x2a3ba7;
        this._audioRefUploadAnchorNodeId = this.nodeId;
        this._audioRefUploadInput.accept = getAudioWorkflowSlots(this._getCurrentWorkflow().key, {
          includeImages: true
        }).find(_0x43550a => _0x43550a.slot === _0x2a3ba7)?.kind === "image" ? "image/png,image/jpeg,image/webp" : "audio/*";
        this._audioRefUploadInput.click();
        return;
      }
      const _0x88588f = event.target.closest(".prompt-attachment-btn");
      if (!_0x88588f || event._pickConnectHandled) {
        return;
      }
      event.stopPropagation();
      event.preventDefault();
      const pickConnectMode = AppStoreDefault.getState().pickConnectMode;
      if (pickConnectMode && pickConnectMode.active && pickConnectMode.sourceNodeId === this.nodeId) {
        AppStoreDefault.setPickConnectMode({
          active: false
        });
      } else {
        AppStoreDefault.setPickConnectMode({
          active: true,
          sourceNodeId: this.nodeId,
          handleDirection: "left",
          preferredRefSlot: undefined
        });
      }
      this._syncPickConnectVisualState();
    });
    this.refBarEl.addEventListener("pointerdown", event_25b1c6 => {
      if (event_25b1c6.target.closest(".prompt-attachment-btn, .ref-thumb-delete, .ref-upload-slot, .rh-v5-ref-box")) {
        event_25b1c6.stopPropagation();
      }
    });
    this._unbindRefThumbHoverPreview = bindRefThumbHoverPreview(this.refBarEl);
    this._audioRefUploadInput = document.createElement("input");
    this._audioRefUploadInput.type = "file";
    this._audioRefUploadInput.accept = "audio/*";
    this._audioRefUploadInput.style.display = "none";
    element9.appendChild(this._audioRefUploadInput);
    this._audioRefUploadInput.addEventListener("change", async _0x583a89 => {
      const _0x4b4867 = _0x583a89.target.files?.[0];
      const _0x23ab25 = String(this._audioRefUploadSlot || "").trim();
      const _0x1052d3 = String(this._audioRefUploadAnchorNodeId || "").trim();
      if (!_0x4b4867 || !_0x23ab25 || !_0x1052d3) {
        this._audioRefUploadInput.value = "";
        return;
      }
      if (this._audioRefUploadPending) {
        return;
      }
      const key = this._getCurrentWorkflow().key;
      const _root = this._root;
      const refBarEl = this.refBarEl;
      this._audioRefUploadPending = true;
      refBarEl?.setAttribute("aria-busy", "true");
      startLoading(refBarEl);
      this._updateSubmitButtonState();
      try {
        const kind = getAudioWorkflowSlots(this._getCurrentWorkflow().key, {
          includeImages: true
        }).find(_0x37f6b7 => _0x37f6b7.slot === _0x23ab25)?.kind || "audio";
        if (!String(_0x4b4867.type || "").startsWith(kind + "/")) {
          throw new Error(kind === "image" ? "请选择图片文件" : aigenAudioText("upload.audioOnly"));
        }
        const currentProjectId = window.currentProjectId || "default_v2_project";
        const response_413764 = await uploadFile(_0x4b4867, currentProjectId);
        if (this._root !== _root || !_root?.isConnected || this._getCurrentWorkflow().key !== key) {
          return;
        }
        const _0x1dc007 = String(response_413764?.url || "").trim();
        if (!_0x1dc007) {
          throw new Error(aigenAudioText("upload.missingUrl"));
        }
        const state = AppStoreDefault.getState();
        const _0xd613eb = state.nodes?.[_0x1052d3];
        if (!_0xd613eb) {
          throw new Error(aigenAudioText("upload.anchorMissing"));
        }
        const resultLocalPath = pickResultLocalPath(response_413764) || normalizeLocalPath(_0x1dc007);
        const _0x57ae2e = 320;
        const _0x2686c8 = kind === "image" ? 240 : 140;
        const {
          spacing: spacing,
          direction: direction,
          avoidOverlap: avoidOverlap
        } = getNodeSpawnPrefs();
        const _0x3310bb = direction === "down" ? "down" : "left";
        const _0x1b9c9d = Number(_0xd613eb.x) || 0;
        const _0x9aa0d9 = Number(_0xd613eb.y) || 0;
        const _0x47bda2 = Number(_0xd613eb.width) || 360;
        const _0x501f3b = Number(_0xd613eb.height) || 360;
        const _0x4dc505 = _0x9aa0d9 + Math.round((_0x501f3b - _0x2686c8) / 2);
        let _0x4c8da0 = _0x4dc505;
        if (_0x23ab25 === "audioRef" && this._getCurrentWorkflow().key === "voice_convert") {
          _0x4c8da0 = _0x4dc505 - Math.round(_0x2686c8 / 2) - 8;
        } else if (_0x23ab25 === "audioTarget" && this._getCurrentWorkflow().key === "voice_convert") {
          _0x4c8da0 = _0x4dc505 + Math.round(_0x2686c8 / 2) + 8;
        }
        const _0x4eb813 = _0x1b9c9d - spacing - _0x57ae2e;
        const _0x39fe27 = avoidOverlap ? findAvailablePosition(state.nodes || {}, _0x4eb813, _0x3310bb === "down" ? _0x9aa0d9 + _0x501f3b + spacing : _0x4c8da0, _0x57ae2e, _0x2686c8, spacing, _0x3310bb) : {
          x: _0x4eb813,
          y: _0x3310bb === "down" ? _0x9aa0d9 + _0x501f3b + spacing : _0x4c8da0
        };
        AppStoreDefault.batch(() => {
          const incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId);
          for (const _0x1e6975 of incomingEdges) {
            if (String(_0x1e6975?.refSlot || "") === _0x23ab25) {
              AppStoreDefault.removeEdge(_0x1e6975.id);
            }
          }
          removeCoveredAssetInputRefForConnection({
            targetId: this.nodeId,
            sourceKind: kind,
            refSlot: _0x23ab25
          });
          const id = generateId("node");
          AppStoreDefault.addNode({
            id: id,
            type: "source-" + kind,
            x: _0x39fe27.x,
            y: _0x39fe27.y,
            width: _0x57ae2e,
            height: _0x2686c8,
            src: _0x1dc007,
            localPath: resultLocalPath,
            assetId: response_413764.assetId || "",
            originalLocalPath: response_413764.originalLocalPath || response_413764.localPath || "",
            waveformLocalPath: response_413764.waveformLocalPath || "",
            derivativeStatus: response_413764.derivativeStatus || response_413764.status || "",
            mediaTaskId: response_413764.mediaTaskId || "",
            mediaTaskKind: response_413764.mediaTaskKind || "",
            mediaTaskStatus: response_413764.mediaTaskStatus || "",
            mediaTaskProgress: Number(response_413764.mediaTaskProgress || 0) || 0,
            mediaTaskError: response_413764.mediaTaskError || "",
            fileName: response_413764.filename || _0x4b4867.name || "",
            fileSize: _0x4b4867.size,
            name: _0x4b4867.name || aigenAudioText("upload.sourceAudioName"),
            ...(kind === "image" ? buildCanvasLocalImageFields(response_413764, {
              includeSrc: true
            }) : {})
          });
          AppStoreDefault.addEdge({
            id: generateId("edge"),
            sourceId: id,
            targetId: this.nodeId,
            refSlot: _0x23ab25,
            createdAt: Date.now()
          });
          AppStoreDefault.setSelectedNodes([this.nodeId]);
        });
        this._updateSubmitButtonState();
      } catch (error_44baa8) {
        window.showToast?.(error_44baa8?.message || aigenAudioText("upload.failedRetry"), "error");
      } finally {
        this._audioRefUploadPending = false;
        refBarEl?.removeAttribute("aria-busy");
        stopLoading(refBarEl);
        this._audioRefUploadInput.value = "";
        this._audioRefUploadSlot = "";
        this._audioRefUploadAnchorNodeId = "";
        this._updateSubmitButtonState();
      }
    });
    const element10 = document.createElement("div");
    element10.className = "prompt-input-wrapper";
    this._promptInputWrap = element10;
    this.promptEl = document.createElement("div");
    this.promptEl.className = "prompt-textarea custom-textarea";
    this.promptEl.contentEditable = "true";
    this.promptEl.spellcheck = false;
    syncAudioPromptPlaceholder(this.promptEl, this._getCurrentWorkflow().key);
    this._flushPromptHtmlCommit = () => flushPromptHtmlCommit(this);
    this.promptEl.addEventListener("input", _0x20982a => {
      schedulePromptHtmlCommit(this);
      checkSlashTrigger(_0x20982a, {
        promptEl: this.promptEl,
        nodeType: this._data.type,
        nodeId: this.nodeId,
        onGenerate: (_0x20aa32, _0x461098) => this._onGenerate(_0x20aa32, _0x461098)
      });
      _checkAtTrigger(this, _0x20982a);
      if (shouldSkipPromptTriggerForBulkInput(_0x20982a)) {
        return;
      }
      _syncEdgesOrderFromPills(this);
      this._updateSubmitButtonState();
    });
    this.promptEl.addEventListener("blur", () => {
      flushPromptHtmlCommit(this);
    });
    this.promptEl.addEventListener("mouseover", _0x53b1a6 => _handlePillHover(_0x53b1a6, this));
    this.promptEl.addEventListener("mouseout", _0x33ff33 => _handlePillOut(_0x33ff33, this));
    this.promptEl.addEventListener("keydown", event_5b6a28 => {
      if (handlePromptSelectAll(this, event_5b6a28)) {
        return;
      }
      if (_handleMentionMenuKeyboard(event_5b6a28)) {
        return;
      }
      if (handleSlashKeyboardNavigation(event_5b6a28)) {
        return;
      }
      if (shouldSubmitPromptByKeyboard(event_5b6a28)) {
        event_5b6a28.preventDefault();
        flushPromptHtmlCommit(this);
        this.btnEl?.click();
        return;
      }
      _handlePillKeyboard(this, event_5b6a28);
    });
    this.promptEl.addEventListener("paste", _0x3ee77a => {
      handlePromptPaste(this, _0x3ee77a);
    });
    if (!this._rendererDetailsDeferred && this._data.prompt) {
      this.promptEl.innerHTML = sanitizePromptHtml(this._data.prompt);
      _rehydratePromptPills(this);
    }
    element10.appendChild(this.promptEl);
    element9.appendChild(element10);
    this._promptPresetTrigger = createPromptPresetTriggerController({
      panel: element9,
      getPromptEl: () => this.promptEl,
      getNodeType: () => this._data?.type,
      getNodeId: () => this.nodeId,
      onGenerate: (_0x35c038, _0x15bd97) => this._onGenerate(_0x35c038, _0x15bd97)
    });
    if (!this._rendererDetailsDeferred) {
      this._syncPromptBoxSizeFromData(this._data);
      this._setupPromptBoxResize();
      this._syncWorkflowDefaults();
      this._syncPromptInputVisibility();
      this._syncAudioPromptHelpTip();
    }
    const element11 = document.createElement("div");
    element11.className = "prompt-panel-footer";
    this._renderInitialFooter(element11);
    this._docClickHandler = null;
    element9.appendChild(element11);
    element.appendChild(element9);
    attachNodePromptExpansion(this, {
      panel: element9
    });
    const element_2d9ae1 = element.querySelector(".node-floating-toolbar");
    if (element_2d9ae1) {
      element_2d9ae1.addEventListener("pointerdown", event_5db3c6 => event_5db3c6.stopPropagation());
      const _0x1fbb6a = element_2d9ae1.querySelector(".act-clip, .clip-btn");
      const _0x243185 = element_2d9ae1.querySelector(".act-separate, .separate-btn");
      const _0x1d6d99 = element_2d9ae1.querySelector(".act-voice-studio");
      const _0x5e5720 = element_2d9ae1.querySelector(".act-speed, .speed-btn");
      const _0x5ec68c = element_2d9ae1.querySelector(".act-upload");
      const _0x55066c = element_2d9ae1.querySelector(".act-download, .download-btn");
      const _0x481b74 = [1, 1.25, 1.5, 2];
      _0x1fbb6a?.addEventListener("pointerdown", event_39dead => {
        event_39dead.stopPropagation();
        AudioClipControllerDefault.init(this.nodeId);
      });
      this._toolbarActionCleanups.push(bindRunningHubToolbarTaskButton({
        button: _0x243185,
        getTask: () => getRunningAudioSeparationTaskForNode(this.nodeId),
        cancelTask: () => cancelAudioSeparationTaskForNode(this.nodeId, {
          notify: true
        }),
        cancelTooltip: aigenAudioText("toolbar.cancelAudioSeparation"),
        eventTypes: ["pointerdown", "click"]
      }));
      _0x243185?.addEventListener("pointerdown", event_325719 => {
        if (getRunningAudioSeparationTaskForNode(this.nodeId)) {
          event_325719.preventDefault();
          event_325719.stopPropagation();
          cancelAudioSeparationTaskForNode(this.nodeId, {
            notify: true
          });
          return;
        }
        event_325719.stopPropagation();
        runAudioSeparationFromNode(this.nodeId);
      });
      _0x5e5720?.addEventListener("pointerdown", event_159740 => {
        event_159740.stopPropagation();
        this._speedIdx = (this._speedIdx + 1) % _0x481b74.length;
        const _0x2810ca = _0x481b74[this._speedIdx];
        if (this.audioEl) {
          this.audioEl.playbackRate = _0x2810ca;
        }
        _0x5e5720.textContent = _0x2810ca.toFixed(1) + "x";
      });
      this._toolbarActionCleanups.push(bindPreviewUploadToolbarAction({
        button: _0x5ec68c
      }), bindAudioDownloadAction({
        button: _0x55066c,
        getNodeData: () => AppStoreDefault.getState().nodes?.[this.nodeId] || this._data || {},
        getAudioElement: () => this.audioEl,
        notifyMissing: () => window.showToast?.(aigenAudioText("download.missingAudio"), "warn")
      }), bindAudioVoiceStudioAction({
        button: _0x1d6d99,
        getNodeId: () => this.nodeId
      }));
    }
    if (!this._rendererDetailsDeferred) {
      this._renderRefBar();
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
    this._syncPickConnectVisualState();
    if (!this._rendererDetailsDeferred) {
      this._syncLocaleTexts();
    }
    this._unsubscribeLocale = onLocaleChange(() => {
      this._syncLocaleTexts({
        rerenderRefs: true
      });
    });
    queueMicrotask(() => {
      if (AppStoreDefault.getState().nodes?.[this.nodeId]) {
        this._maybeResumeRunningHubTask();
      }
    });
    return element;
  }
  hydrateDeferredDetails() {
    if (this._rendererDetailsDeferred !== true) {
      return false;
    }
    this._rendererDetailsDeferred = false;
    this._data = AppStoreDefault.getState?.()?.nodes?.[this.nodeId] || this._data;
    this._syncWorkflowDefaults();
    this._data = AppStoreDefault.getState?.()?.nodes?.[this.nodeId] || this._data;
    if (this.promptEl && document.activeElement !== this.promptEl && this._data?.prompt !== undefined) {
      if (!isVirtualizedPromptEditorCurrent(this, this._data.prompt)) {
        const _0x56278d = sanitizePromptHtml(this._data.prompt || "");
        if (this.promptEl.innerHTML !== _0x56278d) {
          clearVirtualizedPromptCommit(this);
          this.promptEl.innerHTML = _0x56278d;
          _rehydratePromptPills(this);
        }
      }
    }
    this._syncPromptBoxSizeFromData(this._data);
    this._setupPromptBoxResize();
    this._syncPromptInputVisibility();
    this._syncAudioPromptHelpTip();
    this._syncModelProviderProfileControl();
    this._renderFooter(this.footerEl);
    this._renderRefBar();
    this._syncPickConnectVisualState();
    this._syncLocaleTexts();
    return true;
  }
  _syncLocaleTexts(_0x393db5 = {}) {
    if (this._rendererDetailsDeferred) {
      return;
    }
    if (this.promptEl) {
      syncAudioPromptPlaceholder(this.promptEl, this._getCurrentWorkflow().key);
    }
    this._root?.querySelector?.(".debug-wrench-btn")?.setAttribute?.("title", aigenAudioText("debug.buttonTitle"));
    if (_0x393db5.rerenderRefs === true && this.refBarEl) {
      this._refBarWorkflowKey = "";
      this._renderRefBar();
    }
    this._updateSubmitButtonState();
  }
  _updateSubmitButtonState() {
    if (!this.btnEl) {
      return;
    }
    const _data = getStoreSnapshot().nodes?.[this.nodeId] || this._data || {};
    const generationButtonMode = resolveGenerationButtonMode(_data, {
      cancellable: String(_data?.provider || "runninghubwf").toLowerCase() === "runninghubwf",
      cancelInFlight: this._rhCancelInFlight === true
    });
    if (generationButtonMode.busy) {
      if (String(_data?.provider || "runninghubwf").toLowerCase() === "runninghubwf") {
        setGenerateButtonCancellableUi(this.btnEl, {
          title: aigenAudioText("buttons.generateCancellable"),
          tooltip: aigenAudioText("buttons.generateCancellable"),
          ariaLabel: aigenAudioText("buttons.cancelAudioGeneration"),
          color: "var(--red)",
          busy: true
        });
      } else {
        setGenerateButtonLoadingUi(this.btnEl, {
          title: aigenAudioText("buttons.generate"),
          disabled: true,
          ariaLabel: aigenAudioText("buttons.generate")
        });
      }
      this.btnEl.disabled = generationButtonMode.disabled;
      this.btnEl.style.cursor = generationButtonMode.cursor;
      return;
    }
    resetGenerateButtonIdleUi(this.btnEl, aigenAudioText("buttons.generate"));
    resetModelCredentialButtonState(this.btnEl);
    const {
      payload: payload,
      validation: validation
    } = this._buildPayloadSnapshot();
    const ok = validation.ok && !!payload.audioWorkflowKey && !this._audioRefUploadPending;
    if (!ok) {
      this.btnEl.disabled = true;
      this.btnEl.style.cursor = "var(--unavailable-cursor)";
    } else {
      this.btnEl.disabled = false;
      this.btnEl.style.cursor = "";
      applyModelCredentialButtonState(this.btnEl, {
        modelId: payload.audioWorkflowKey || _data?.model,
        provider: payload.provider || _data?.provider,
        providerProfileId: payload.providerProfileId || _data?.providerProfileId || _data?.rhProviderProfileId,
        adapterType: payload.adapterType
      });
    }
  }
  _getAudioElementSource() {
    return getMediaElementPlaybackSourceKey(this.audioEl);
  }
  _getAudioElementCurrentSource() {
    return getMediaElementCurrentSource(this.audioEl);
  }
  _isAudioElementReady() {
    if (!this.audioEl || !this._getAudioElementCurrentSource()) {
      return false;
    }
    const _0x32596b = Number(this.audioEl.readyState || 0);
    return _0x32596b >= 2;
  }
  _readAudioDurationSec() {
    const audioDurationSec = normalizeAudioDurationSec(this.audioEl?.duration);
    const _0x6b681b = getStoreSnapshot().nodes?.[this.nodeId];
    const audioDurationSec2 = pickAudioDurationSec(_0x6b681b?.audioDuration, !_0x6b681b ? this._data?.audioDuration : 0, !_0x6b681b ? this._data?.duration : 0);
    if (audioDurationSec2 > 0) {
      if (!(audioDurationSec > 0)) {
        return audioDurationSec2;
      }
      const _0x534a91 = Math.max(1, audioDurationSec2 * 0.25);
      if (Math.abs(audioDurationSec2 - audioDurationSec) > _0x534a91) {
        return audioDurationSec2;
      }
    }
    return audioDurationSec;
  }
  _syncKnownAudioDurationUi({
    currentTime = 0,
    showLine = false
  } = {}) {
    const _0x115d79 = this._readAudioDurationSec();
    if (!(_0x115d79 > 0)) {
      return false;
    }
    const _0x42a830 = Number(currentTime);
    const _0x46d104 = Number.isFinite(_0x42a830) ? Math.max(0, Math.min(_0x42a830, _0x115d79)) : 0;
    const _0x4c3fd4 = this._progressController?.sync({
      currentTime: _0x46d104,
      duration: _0x115d79,
      force: true,
      showLine: showLine
    });
    if (!showLine) {
      this._progressController?.hideLine?.();
    }
    if (!_0x4c3fd4 && this._timeEl) {
      this._timeEl.textContent = this._fmtTime(_0x46d104) + " / " + this._fmtTime(_0x115d79);
    }
    return true;
  }
  _applyResolvedAudioDuration(_0x5c38de, _0x41b34a = this._currentSrc) {
    if (_0x41b34a && this._currentSrc !== _0x41b34a) {
      return false;
    }
    const audioDurationSec = normalizeAudioDurationSec(_0x5c38de);
    if (!(audioDurationSec > 0)) {
      return false;
    }
    const _0xdf3927 = getStoreSnapshot().nodes?.[this.nodeId];
    const audioDurationSec2 = pickAudioDurationSec(_0xdf3927?.audioDuration, this._data?.audioDuration, this._data?.duration);
    if (audioDurationSec2 > 0) {
      if (Math.abs(audioDurationSec2 - audioDurationSec) <= 0.001) {
        return this._syncKnownAudioDurationUi({
          currentTime: this.audioEl?.currentTime || 0,
          showLine: Number(this.audioEl?.currentTime || 0) > 0
        });
      }
      const _0x16f1b5 = Math.max(1, audioDurationSec2 * 0.25);
      if (Math.abs(audioDurationSec2 - audioDurationSec) > _0x16f1b5) {
        return false;
      }
    }
    if (_0xdf3927) {
      AppStoreDefault.updateNodeData(this.nodeId, {
        audioDuration: audioDurationSec
      });
      this._data = {
        ...(this._data || {}),
        audioDuration: audioDurationSec
      };
      this._syncKnownAudioDurationUi({
        currentTime: this.audioEl?.currentTime || 0,
        showLine: Number(this.audioEl?.currentTime || 0) > 0
      });
    } else {
      this._data = {
        ...(this._data || {}),
        audioDuration: audioDurationSec
      };
      this._syncKnownAudioDurationUi({
        currentTime: this.audioEl?.currentTime || 0,
        showLine: Number(this.audioEl?.currentTime || 0) > 0
      });
    }
    return true;
  }
  _rememberAudioDuration(_0x452dc1 = this._currentSrc) {
    if (!this.audioEl || _0x452dc1 && this._currentSrc !== _0x452dc1) {
      return;
    }
    const _0x2f5561 = this._readAudioDurationSec();
    if (!(_0x2f5561 > 0)) {
      return;
    }
    this._applyResolvedAudioDuration(_0x2f5561, _0x452dc1);
  }
  _rewindEndedAudioIfNeeded() {
    if (!this.audioEl) {
      return;
    }
    const _0x419fc5 = this._readAudioDurationSec();
    if (!(_0x419fc5 > 0)) {
      return;
    }
    const _0x33ad33 = Number(this.audioEl.currentTime || 0);
    const isFinite = Number.isFinite(_0x33ad33) && _0x33ad33 >= _0x419fc5 - 0.05;
    if (this.audioEl.ended !== true && !isFinite) {
      return;
    }
    try {
      this.audioEl.currentTime = 0;
    } catch {}
    this._progressController?.sync({
      currentTime: 0,
      duration: _0x419fc5,
      force: true,
      showLine: true
    });
  }
  _clearPlaybackResume() {
    this._playbackResumeSource = "";
    this._playbackResumeTime = 0;
  }
  _restorePlaybackPosition(_0x30a965) {
    if (!this.audioEl || Number(this.audioEl.readyState || 0) < 1 || this._currentSrc !== _0x30a965 || this._playbackResumeSource !== _0x30a965) {
      return false;
    }
    const _0x131514 = Number(this._playbackResumeTime || 0);
    let _0x152e6d = Number.isFinite(_0x131514) ? Math.max(0, _0x131514) : 0;
    const _0x431ab2 = this._readAudioDurationSec();
    if (_0x431ab2 > 0) {
      _0x152e6d = Math.min(_0x152e6d, _0x431ab2);
      if (_0x152e6d >= _0x431ab2 - 0.05) {
        _0x152e6d = 0;
      }
    }
    try {
      this.audioEl.currentTime = _0x152e6d;
    } catch {
      return false;
    }
    this._clearPlaybackResume();
    if (_0x431ab2 > 0) {
      this._progressController?.sync({
        currentTime: _0x152e6d,
        duration: _0x431ab2,
        force: true,
        showLine: _0x152e6d > 0
      });
    }
    return true;
  }
  _clearAudioElementSource() {
    this._setPlaybackBuffering(false);
    this._audioPlayPending = false;
    if (!this.audioEl) {
      return;
    }
    this._audioPlayAttemptToken = Number(this._audioPlayAttemptToken || 0) + 1;
    if (this._audioPlayDeadlineTimer) {
      clearTimeout(this._audioPlayDeadlineTimer);
      this._audioPlayDeadlineTimer = null;
    }
    this._audioLoadToken = Number(this._audioLoadToken || 0) + 1;
    this._audioLoadInFlightSource = "";
    this._audioLoadInFlightPreload = "";
    try {
      this.audioEl.pause?.();
    } catch {}
    this.audioEl.removeAttribute?.("src");
    clearDesktopMediaPlaybackSourceMetadata(this.audioEl);
    this.audioEl.preload = "none";
    try {
      this.audioEl.load?.();
    } catch {}
  }
  _bindAudioLoadHandlers(_0x17f839) {
    if (!this.audioEl) {
      return;
    }
    const _0x9903df = () => {
      if (this._currentSrc === _0x17f839) {
        this._rememberAudioDuration(_0x17f839);
        this._restorePlaybackPosition(_0x17f839);
      }
    };
    const _0x5673cc = () => {
      if (this._currentSrc === _0x17f839) {
        this._rememberAudioDuration(_0x17f839);
        this._setPlaybackBuffering(false);
      }
    };
    this.audioEl.onloadedmetadata = _0x9903df;
    this.audioEl.ondurationchange = _0x9903df;
    this.audioEl.onloadeddata = _0x5673cc;
    this.audioEl.oncanplay = _0x5673cc;
    this.audioEl.onplaying = _0x5673cc;
    this.audioEl.onerror = () => {
      if (this._currentSrc === _0x17f839) {
        this._setPlaybackBuffering(false);
      }
    };
  }
  _prepareAudio(_0x13a8c3) {
    const _0x53c5a5 = String(_0x13a8c3 || "").trim();
    if (!_0x53c5a5) {
      if (typeof this._cancelDeferredWaveform === "function") {
        this._cancelDeferredWaveform();
        this._cancelDeferredWaveform = null;
      }
      this._cancelWaveformRequest();
      this._clearAudioElementSource();
      this._currentSrc = null;
      this._clearPlaybackResume();
      this._progressController?.reset();
      this._audioDurationProbeToken += 1;
      return false;
    }
    const _0x1573bb = this._currentSrc !== _0x53c5a5;
    this._currentSrc = _0x53c5a5;
    this._clearStatusOverlay();
    if (_0x1573bb) {
      this._progressController?.reset();
      this._clearPlaybackResume();
    }
    const _0x385dac = !!this._getAudioElementCurrentSource();
    const isMediaElementPlaybackSource2 = _0x385dac && isMediaElementPlaybackSource(this.audioEl, _0x53c5a5);
    if (this._getAudioElementSource() && !isMediaElementPlaybackSource2) {
      this._clearAudioElementSource();
    }
    if (!isMediaElementPlaybackSource2) {
      this.audioEl.preload = "none";
    }
    this._bindAudioLoadHandlers(_0x53c5a5);
    this._syncKnownAudioDurationUi({
      currentTime: 0,
      showLine: false
    });
    stopLoading(this.previewEl);
    this._ensureWaveform(_0x53c5a5);
    if (this._placeholderEl) {
      this._placeholderEl.style.display = "none";
    }
    this._setAudioPreviewResultState(true);
    this._syncStatusOverlay(this._data, true);
    return true;
  }
  _prepareDeferredAudio(_0x1b8600) {
    const _0xcacaaa = String(_0x1b8600 || "").trim();
    if (!_0xcacaaa) {
      return this._prepareAudio("");
    }
    if (this._currentSrc !== _0xcacaaa) {
      this._clearPlaybackResume();
    }
    this._currentSrc = _0xcacaaa;
    this._audioDurationProbeToken += 1;
    if (typeof this._cancelDeferredWaveform === "function") {
      this._cancelDeferredWaveform();
      this._cancelDeferredWaveform = null;
    }
    this._cancelWaveformRequest();
    this._clearStatusOverlay();
    this._progressController?.reset?.();
    this._syncKnownAudioDurationUi({
      currentTime: 0,
      showLine: false
    });
    if (this._placeholderEl) {
      this._placeholderEl.style.display = "none";
    }
    this._setAudioPreviewResultState(true);
    this._syncStatusOverlay(this._data, true);
    if (this._rendererWaveformVisible === true) {
      this._ensureWaveform(_0xcacaaa);
    }
    return true;
  }
  prepareRendererVisibleAudioSurface() {
    return this._rendererMediaDeferred === true && !!this.audioEl && !!this._currentSrc;
  }
  async hydrateDeferredMedia() {
    if (this._rendererMediaDeferred) {
      this._rendererMediaDeferred = false;
    }
    const _0x4003a4 = this._resolveNodeAudioUrl(this._data);
    if (_0x4003a4) {
      this._prepareAudio(_0x4003a4);
      this._applyResultWideLayout(this._data, false);
      this._syncAudioMultiResultStack(this._data);
    } else {
      this._setAudioPreviewResultState(false);
      this._syncStatusOverlay(this._data, false);
      this._syncAudioMultiResultStack(this._data);
    }
    return !!_0x4003a4 && !!this.audioEl;
  }
  async _loadAudio(_0x437155, {
    showLoading = true,
    preload = "auto"
  } = {}) {
    const _0x1e1abe = String(_0x437155 || "").trim();
    if (!_0x1e1abe) {
      return this._prepareAudio("");
    }
    const _0x4f5b29 = preload === "metadata" ? "metadata" : "auto";
    const _0x205893 = this._currentSrc !== _0x1e1abe;
    this._currentSrc = _0x1e1abe;
    this._clearStatusOverlay();
    if (_0x205893) {
      this._progressController?.reset();
      this._clearPlaybackResume();
    }
    this._bindAudioLoadHandlers(_0x1e1abe);
    const _0x499b1d = Number(this._audioLoadToken || 0) + 1;
    this._audioLoadToken = _0x499b1d;
    this._audioLoadInFlightSource = _0x1e1abe;
    this._audioLoadInFlightPreload = _0x4f5b29;
    try {
      const _0x10181 = !!this._getAudioElementCurrentSource();
      const _0x183da6 = !isMediaElementPlaybackSource(this.audioEl, _0x1e1abe) || !_0x10181;
      const _0x4d9538 = Number(this.audioEl?.networkState || 0);
      const _0x19d9d8 = Number(this.audioEl?.readyState || 0);
      const _0x3bb6fe = !_0x183da6 && _0x19d9d8 === 0 && (_0x4d9538 === 0 || _0x4d9538 === 1 || _0x4d9538 === 3);
      if (!_0x183da6 && this._isAudioElementReady()) {
        if (_0x4f5b29 === "auto" && this.audioEl.preload !== "auto") {
          this.audioEl.preload = "auto";
        }
        this._setPlaybackBuffering(false);
        return true;
      }
      if (showLoading && (_0x183da6 || _0x3bb6fe)) {
        this._setPlaybackBuffering(true);
      }
      if (!_0x183da6) {
        const _0x5f5cdd = _0x4f5b29 === "auto" || this.audioEl.preload === "auto" ? "auto" : "metadata";
        if (this.audioEl.preload !== _0x5f5cdd) {
          this.audioEl.preload = _0x5f5cdd;
        }
        if (_0x3bb6fe) {
          try {
            this.audioEl.load?.();
          } catch {}
        }
      } else {
        await attachMediaElementPlaybackSource(this.audioEl, _0x1e1abe, {
          preload: _0x4f5b29,
          warmRanges: false,
          shouldAssign: () => this._audioLoadToken === _0x499b1d && this._currentSrc === _0x1e1abe && this.audioEl?.isConnected !== false
        });
      }
      if (this._isAudioElementReady()) {
        this._setPlaybackBuffering(false);
      }
      if (this._placeholderEl) {
        this._placeholderEl.style.display = "none";
      }
      this._setAudioPreviewResultState(true);
      this._syncStatusOverlay(this._data, true);
      return true;
    } finally {
      if (this._audioLoadToken === _0x499b1d) {
        this._audioLoadInFlightSource = "";
        this._audioLoadInFlightPreload = "";
      }
    }
  }
  async _playAudio() {
    if (!this.audioEl || !this._currentSrc || this._audioPlayPending === true) {
      return;
    }
    this._audioPlayPending = true;
    beginAudioPlayback(this.nodeId);
    const _currentSrc = this._currentSrc;
    const _0x39c2ad = Number(this._audioPlayAttemptToken || 0) + 1;
    this._audioPlayAttemptToken = _0x39c2ad;
    if (this._audioPlayDeadlineTimer) {
      clearTimeout(this._audioPlayDeadlineTimer);
    }
    const _0x194ec9 = () => {
      if (this._audioPlayAttemptToken !== _0x39c2ad) {
        return;
      }
      this._audioPlayPending = false;
      if (this._audioPlayDeadlineTimer) {
        clearTimeout(this._audioPlayDeadlineTimer);
        this._audioPlayDeadlineTimer = null;
      }
    };
    this._audioPlayDeadlineTimer = setTimeout(() => {
      if (this._audioPlayAttemptToken !== _0x39c2ad || this._currentSrc !== _currentSrc) {
        return;
      }
      this._audioPlayDeadlineTimer = null;
      this._clearAudioElementSource();
      this._setPlayIcon(true);
    }, AUDIO_PLAY_LOADING_DEADLINE_MS);
    let _0x55770d = false;
    try {
      _0x55770d = await this._loadAudio(_currentSrc, {
        showLoading: true,
        preload: "metadata"
      });
    } catch (error_401cb3) {
      _0x194ec9();
      this._setPlaybackBuffering(false);
      if (error_401cb3?.name !== "AbortError") {
        console.warn("[AIGenAudioNode] load failed:", error_401cb3);
      }
      return;
    }
    if (!_0x55770d || !this._getAudioElementCurrentSource()) {
      _0x194ec9();
      this._setPlaybackBuffering(false);
      return;
    }
    this._restorePlaybackPosition(_currentSrc);
    this._rewindEndedAudioIfNeeded();
    let _0x33722b;
    try {
      _0x33722b = this.audioEl.play();
    } catch (error_332e4d) {
      _0x194ec9();
      this._setPlaybackBuffering(false);
      console.warn("[AIGenAudioNode] play failed:", error_332e4d);
      return;
    }
    if (_0x33722b && typeof _0x33722b.catch === "function") {
      _0x33722b.then(() => {
        _0x194ec9();
        this._setPlaybackBuffering(false);
      }).catch(_0x5b00bc => {
        _0x194ec9();
        this._setPlaybackBuffering(false);
        if (_0x5b00bc?.name === "AbortError") {
          return;
        }
        console.warn("[AIGenAudioNode] play failed:", _0x5b00bc);
      });
    } else {
      _0x194ec9();
      this._setPlaybackBuffering(false);
    }
  }
  _stopAudioForExternalPlayback() {
    if (!this.audioEl) {
      return;
    }
    if (typeof this._cancelDeferredWaveform === "function") {
      this._cancelDeferredWaveform();
      this._cancelDeferredWaveform = null;
    }
    const _0x5b37cb = !!this._getAudioElementCurrentSource();
    const _0x3938c4 = !!this._audioLoadInFlightSource;
    if (_0x5b37cb && this._currentSrc) {
      const _0x5a05ae = Number(this.audioEl.currentTime || 0);
      const _0x2a9c59 = Number.isFinite(_0x5a05ae) ? Math.max(0, _0x5a05ae) : 0;
      this._playbackResumeSource = this._currentSrc;
      this._playbackResumeTime = _0x2a9c59;
      this._syncKnownAudioDurationUi({
        currentTime: _0x2a9c59,
        showLine: _0x2a9c59 > 0
      });
    }
    if (_0x5b37cb || _0x3938c4) {
      this._clearAudioElementSource();
      if (_0x5b37cb) {
        this._syncKnownAudioDurationUi({
          currentTime: this._playbackResumeTime,
          showLine: this._playbackResumeTime > 0
        });
      }
    }
    this._setPlaybackBuffering(false);
    this._setPlayIcon(true);
  }
  getRendererMediaState() {
    return {
      deferred: this._rendererMediaDeferred === true,
      interactionActive: this._isSeeking === true
    };
  }
  suspendRendererMedia() {
    this.setRendererAudioSurfaceVisible(false);
    if (!this.audioEl || this.audioEl.paused === false) {
      return false;
    }
    this._stopAudioForExternalPlayback();
    return true;
  }
  _syncPromptBoxSizeFromData(_0x17b6f9 = this._data) {
    if (!this.promptEl || this._isPromptBoxResizing) {
      return;
    }
    const promptBoxHeightBounds = getPromptBoxHeightBounds(this._promptPanel);
    const promptBoxHeight = normalizePromptBoxHeight(_0x17b6f9?.promptBoxHeight, promptBoxHeightBounds);
    applyPromptBoxHeight(this.promptEl, promptBoxHeight);
  }
  _setupPromptBoxResize() {
    if (!this._promptPanel || this._promptResizeHandle) {
      return;
    }
    this._promptResizeHandle = true;
    const _0x193a90 = 20;
    const _0x28b3de = 10;
    const _0x2e1821 = () => getStoreSnapshot().ui?.promptBoxResizeEnabled !== false && !this._promptPanel.classList.contains("is-prompt-expanded");
    const _0x163847 = _0x18beae => !!_0x18beae?.closest(".floating-menu, .img-model-menu");
    const _0x41da7f = _0x32608b => {
      const boundingClientRect = this._promptPanel.getBoundingClientRect();
      return _0x32608b >= boundingClientRect.bottom - _0x193a90 && _0x32608b <= boundingClientRect.bottom + _0x28b3de;
    };
    const _0x1f67b0 = event => {
      if (!this._promptPanel) {
        return;
      }
      if (!_0x2e1821()) {
        this._promptPanel.classList.remove("is-resize-hover");
        return;
      }
      if (this._isPromptBoxResizing) {
        this._promptPanel.classList.add("is-resize-hover");
        return;
      }
      const _0x942914 = !_0x163847(event?.target) && _0x41da7f(event.clientY);
      this._promptPanel.classList.toggle("is-resize-hover", _0x942914);
    };
    this._promptPanel.addEventListener("pointermove", _0x1f67b0);
    this._promptPanel.addEventListener("pointerleave", () => {
      if (!this._isPromptBoxResizing) {
        this._promptPanel?.classList.remove("is-resize-hover");
      }
    });
    const _0x2c4823 = event => {
      if (!this._promptInputWrap || !this.promptEl) {
        return;
      }
      if (!_0x2e1821()) {
        return;
      }
      if (event.button !== 0) {
        return;
      }
      if (!_0x41da7f(event.clientY)) {
        return;
      }
      if (event.target?.closest(".prompt-submit") || _0x163847(event.target)) {
        return;
      }
      event.stopPropagation();
      event.preventDefault();
      const promptBoxHeightBounds = getPromptBoxHeightBounds(this._promptPanel);
      const clientY = event.clientY;
      const height = this.promptEl.getBoundingClientRect().height;
      this._isPromptBoxResizing = true;
      this._promptInputWrap.classList.add("is-resizing");
      this._promptPanel.classList.add("is-resize-hover");
      const _0x5657b3 = event2 => {
        event2.preventDefault();
        const promptBoxHeight = normalizePromptBoxHeight(height + (event2.clientY - clientY), promptBoxHeightBounds);
        applyPromptBoxHeight(this.promptEl, promptBoxHeight);
      };
      const _0x300cf3 = event_119860 => {
        event_119860.preventDefault();
        window.removeEventListener("pointermove", _0x5657b3);
        window.removeEventListener("pointerup", _0x300cf3);
        window.removeEventListener("pointercancel", _0x300cf3);
        const promptBoxHeight = normalizePromptBoxHeight(this.promptEl?.getBoundingClientRect().height, promptBoxHeightBounds);
        applyPromptBoxHeight(this.promptEl, promptBoxHeight);
        this._promptInputWrap.classList.remove("is-resizing");
        this._isPromptBoxResizing = false;
        this._promptPanel.classList.remove("is-resize-hover");
        _0x1f67b0(event_119860);
        AppStoreDefault.updateNodeData(this.nodeId, {
          promptBoxHeight: promptBoxHeight
        });
      };
      window.addEventListener("pointermove", _0x5657b3);
      window.addEventListener("pointerup", _0x300cf3);
      window.addEventListener("pointercancel", _0x300cf3);
      this._promptResizeCleanup = () => {
        this._promptPanel?.removeEventListener("pointerdown", _0x2c4823);
        this._promptPanel?.removeEventListener("pointermove", _0x1f67b0);
        window.removeEventListener("pointermove", _0x5657b3);
        window.removeEventListener("pointerup", _0x300cf3);
        window.removeEventListener("pointercancel", _0x300cf3);
      };
    };
    this._promptPanel.addEventListener("pointerdown", _0x2c4823);
    this._promptResizeCleanup = () => {
      this._promptPanel?.removeEventListener("pointerdown", _0x2c4823);
      this._promptPanel?.removeEventListener("pointermove", _0x1f67b0);
      this._promptPanel?.classList.remove("is-resize-hover");
    };
  }
  update(payload) {
    this._data = payload;
    this._syncPromptBoxSizeFromData(payload);
    this._syncWorkflowDefaults();
    const key = this._getCurrentWorkflow().key;
    this._enforceWorkflowAudioInputLimit();
    const _0x3bed1a = this._resolveNodeAudioUrl(payload);
    if (this._rendererMediaDeferred && _0x3bed1a) {
      if (_0x3bed1a !== this._currentSrc) {
        this._prepareDeferredAudio(_0x3bed1a);
      } else {
        this._syncKnownAudioDurationUi({
          currentTime: this.audioEl?.currentTime || 0,
          showLine: Number(this.audioEl?.currentTime || 0) > 0
        });
        this._setAudioPreviewResultState(true);
        this._syncStatusOverlay(payload, true);
      }
    } else if (_0x3bed1a && _0x3bed1a !== this._currentSrc && this.audioEl) {
      this._prepareAudio(_0x3bed1a);
      this._applyResultWideLayout(payload, false);
      this._syncStatusOverlay(payload, true);
    } else if (!_0x3bed1a && this.audioEl) {
      if (typeof this._cancelDeferredWaveform === "function") {
        this._cancelDeferredWaveform();
        this._cancelDeferredWaveform = null;
      }
      this._cancelWaveformRequest();
      this._clearAudioElementSource();
      this._currentSrc = null;
      this._clearPlaybackResume();
      this._progressController?.reset();
      this._audioDurationProbeToken += 1;
      this._setAudioPreviewResultState(false);
      this._syncStatusOverlay(payload, false);
    } else if (_0x3bed1a) {
      this._syncKnownAudioDurationUi({
        currentTime: this.audioEl?.currentTime || 0,
        showLine: Number(this.audioEl?.currentTime || 0) > 0
      });
      this._applyResultWideLayout(payload, false);
      this._setAudioPreviewResultState(true);
      this._syncStatusOverlay(payload, true);
    } else {
      this._syncStatusOverlay(payload, false);
    }
    if (_0x3bed1a && String(payload?.waveformLocalPath || "").trim() !== this._waveformLocalPath) {
      this._ensureWaveform(_0x3bed1a);
    }
    if (!this._rendererMediaDeferred) {
      this._syncAudioMultiResultStack(payload);
    }
    if (shouldShowGenerationBusyUi(payload)) {
      this._isGenerating = true;
      startLoading(this.previewEl);
    }
    if (this._rendererDetailsDeferred === true) {
      this._maybeResumeRunningHubTask();
      return;
    }
    if (doesAudioWorkflowAcceptTextInput(key) && document.activeElement !== this.promptEl && payload.prompt !== undefined) {
      if (!isVirtualizedPromptEditorCurrent(this, payload.prompt)) {
        const _0x1def43 = sanitizePromptHtml(payload.prompt || "");
        if (this.promptEl?.innerHTML !== _0x1def43) {
          clearVirtualizedPromptCommit(this);
          this.promptEl.innerHTML = _0x1def43;
          _rehydratePromptPills(this);
        }
      }
    }
    this._refreshWorkflowUi();
    const incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId);
    const _0x31b04e = [...incomingEdges];
    const _0x31a395 = _0x31b04e.map(_0x5340ae => [String(_0x5340ae?.id || ""), String(_0x5340ae?.sourceId || ""), String(_0x5340ae?.refSlot || ""), String(_0x5340ae?.sourceMediaKey || "")].join(":")).join("|");
    const _0x4a79a3 = _0x31b04e.map(_0x156e35 => {
      const _0x4e2042 = AppStoreDefault.getState().nodes?.[_0x156e35.sourceId] || {};
      const _0x23603a = Number(_0x4e2042._bizRev || 0);
      const _0x5d517a = Number.isFinite(Number(_0x4e2042.mainVideoIndex)) ? Math.max(0, Math.trunc(Number(_0x4e2042.mainVideoIndex))) : 0;
      const _0x178788 = Array.isArray(_0x4e2042.videos) ? _0x4e2042.videos[_0x5d517a] || _0x4e2042.videos[0] : null;
      const _0x348394 = [String(_0x4e2042.thumbId || ""), String(_0x4e2042.thumbUrl || ""), String(_0x178788?.thumbId || ""), String(_0x178788?.thumbUrl || ""), String(_0x178788?.localPath || ""), String(_0x178788?.videoUrl || ""), String(_0x4e2042.localPath || ""), String(_0x4e2042.src || ""), String(_0x4e2042.imageUrl || ""), String(_0x4e2042.videoUrl || ""), String(_0x4e2042.audioUrl || "")].join("|");
      return _0x156e35.id + ":" + _0x156e35.sourceId + ":" + String(_0x156e35?.refSlot || "") + ":" + String(_0x156e35?.sourceMediaKey || "") + ":" + _0x23603a + ":" + _0x348394;
    }).join("||");
    if (_0x31a395 !== this._lastEdgeSig || _0x4a79a3 !== this._lastRefMediaSig || key !== this._lastWorkflowKey) {
      this._lastEdgeSig = _0x31a395;
      this._lastRefMediaSig = _0x4a79a3;
      this._lastWorkflowKey = key;
      this._renderRefBar();
    }
    this._syncPickConnectVisualState();
    this._maybeResumeRunningHubTask();
    this._updateSubmitButtonState();
  }
  async _buildPayload(_0x2e68d2 = null) {
    this._uiSchemaCleanup?.flushPendingTextCommits?.();
    this._enforceWorkflowAudioInputLimit();
    const {
      payload: payload,
      validation: validation
    } = this._buildPayloadSnapshot(_0x2e68d2);
    if (!validation.ok) {
      window.showToast?.(validation.message, "warn");
      return null;
    }
    if (!(await this._validateAdvancedVoiceCloneDurations(payload.audioRefs))) {
      return null;
    }
    return payload;
  }
  _getPreviewGenerateButtonLoadingOptions() {
    return createPreviewGenerateButtonCallbacks(this, aigenAudioText("buttons.generate"));
  }
  async _handleAudioTaskFailure(_0x378f15, {
    payload: _0x30360d,
    recovering = false
  } = {}) {
    if (recovering) {
      return;
    }
    if (String(_0x378f15?.code || "") === "SUBSCRIPTION_REQUIRED") {
      const model = String(_0x378f15?.requiredModelId || "").trim() || this._getCurrentGateModelId() || this._data?.model || "";
      if (typeof window.handleSubscriptionRequired === "function") {
        await window.handleSubscriptionRequired({
          modelId: model,
          provider: "runninghubwf",
          error: _0x378f15
        });
      } else if (typeof window.openSubscriptionDialog === "function") {
        window.openSubscriptionDialog({
          modelId: model,
          provider: "runninghubwf"
        });
      } else {
        window.showToast?.(_0x378f15?.message || aigenAudioText("vip.needSubscription"), "warn");
      }
      return;
    }
    console.error("[AIGenAudioNode] 生成失败:", _0x378f15);
    const _0x46a4fa = showProviderApiKeyMissingToastForError(_0x378f15, {
      providerId: _0x30360d?.provider,
      model: _0x30360d?.audioWorkflowKey,
      adapterType: _0x30360d?.adapterType
    });
    if (!_0x46a4fa) {
      window.showToast?.(aigenAudioText("generation.failedWithError", {
        error: _0x378f15?.message || _0x378f15
      }), "error");
    }
  }
  async _onGenerate(_0x3fd86c = null, _0x1c76cf = {}) {
    if (this._audioRefUploadPending) {
      return;
    }
    if (this._isGenerating) {
      return;
    }
    if (_0x1c76cf?.insertPrompt === true) {
      insertPresetPromptIntoEditor({
        storeApi: AppStoreDefault,
        nodeId: this.nodeId,
        promptEl: this.promptEl,
        template: _0x3fd86c,
        inEdges: AppStoreDefault.getIncomingEdges(this.nodeId),
        nodes: AppStoreDefault.getState().nodes || {},
        allowedAssetTypes: ["text", "audio"]
      });
      this._updateSubmitButtonState();
      return;
    }
    if (shouldUsePromptPreviewForPreset(_0x3fd86c)) {
      const _0x2f0c79 = await this._buildPayload(_0x3fd86c);
      if (!_0x2f0c79) {
        this._updateSubmitButtonState();
        return;
      }
      previewPresetPromptInEditor({
        storeApi: AppStoreDefault,
        nodeId: this.nodeId,
        promptEl: this.promptEl,
        promptText: _0x2f0c79.prompt
      });
      this._updateSubmitButtonState();
      return;
    }
    if (isPreviewModeEnabled()) {
      if (!isPreviewNodeLoading(this.nodeId)) {
        startPreviewNodeLoading(this.nodeId, this.previewEl, this._getPreviewGenerateButtonLoadingOptions());
      }
      return;
    }
    if (!(await this._ensureVipAccessForCurrentWorkflow())) {
      this._updateSubmitButtonState();
      return;
    }
    const _0x364492 = this._getCurrentWorkflow();
    const _0x5d46fe = guardModelGenerationCredentials({
      modelId: _0x364492.key,
      provider: _0x364492.provider,
      providerProfileId: this._data?.providerProfileId || this._data?.rhProviderProfileId,
      adapterType: _0x364492.adapterType
    });
    if (!_0x5d46fe.ready) {
      this._updateSubmitButtonState();
      return;
    }
    const _0x31898a = await this._buildPayload(_0x3fd86c);
    if (!_0x31898a) {
      this._updateSubmitButtonState();
      return;
    }
    const _0x260e85 = String(_0x31898a?.provider || "").trim().toLowerCase() === "runninghub" && String(_0x31898a?.adapterType || "").trim() === "modelApi";
    if (_0x260e85) {
      await ensureConfig();
      const providerConfig = getProviderConfig("runninghub") || {};
      const _0x561a61 = String(providerConfig?.modelApiKey || _0x31898a?.apiKey || "").trim();
      if (!_0x561a61) {
        showProviderApiKeyMissingToast("请先填写 RunningHub 模型 API Key", {
          providerId: "runninghub",
          keyType: "modelApi",
          model: _0x31898a?.audioWorkflowKey,
          adapterType: _0x31898a?.adapterType
        });
        this._updateSubmitButtonState();
        return;
      }
      _0x31898a.apiKey = _0x561a61;
    }
    return this._audioTaskOrchestration.runGeneration({
      payload: _0x31898a,
      startedAt: Date.now()
    });
  }
  _renderRefBar() {
    if (!this.refBarEl) {
      return;
    }
    const key = this._getCurrentWorkflow().key;
    if (this._refBarWorkflowKey !== key) {
      this._refBarWorkflowKey = key;
      this.refBarEl.innerHTML = "";
      this.refBarEl.classList.remove("active", "rh-v5-refbar");
    }
    const audioWorkflowSlots = getAudioWorkflowSlots(key, {
      includeImages: true
    });
    const _0x454a64 = audioWorkflowSlots.length > 0;
    const promptAttachmentButtonHTML = createPromptAttachmentButtonHTML();
    const incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId);
    const nodes = AppStoreDefault.getState().nodes || {};
    const _0x3e1a77 = {};
    const _0x42165a = {
      text: 0,
      image: 0,
      video: 0,
      audio: 0
    };
    const _0x362853 = {
      text: aigenAudioText("assetTypes.text"),
      image: aigenAudioText("assetTypes.image"),
      video: aigenAudioText("assetTypes.video"),
      audio: aigenAudioText("assetTypes.audio")
    };
    if (!_0x454a64) {
      if (incomingEdges.length === 0) {
        const _0x196b6c = promptAttachmentButtonHTML;
        if (this._lastRefHTML !== _0x196b6c) {
          this._lastRefHTML = _0x196b6c;
          this.refBarEl.classList.remove("active", "rh-v5-refbar");
          this.refBarEl.innerHTML = _0x196b6c;
        }
        this._attachBtnIcon = this.refBarEl?.querySelector(".prompt-attachment-btn .btn-icon") || null;
        this._syncPickConnectVisualState();
        _syncPillLabels(this, _0x3e1a77);
        return;
      }
      this.refBarEl.classList.add("active");
      this.refBarEl.classList.remove("rh-v5-refbar");
      const _0x36b1a5 = [];
      for (const _0x212b92 of incomingEdges) {
        const _0x4b66a3 = nodes[_0x212b92.sourceId];
        if (!_0x4b66a3) {
          continue;
        }
        const _0x511bdc = String(_0x4b66a3.type || "");
        let _0x2c29a8 = "image";
        if (_0x511bdc.includes("text")) {
          _0x2c29a8 = "text";
        } else if (_0x511bdc.includes("video")) {
          _0x2c29a8 = "video";
        } else if (_0x511bdc.includes("audio")) {
          _0x2c29a8 = "audio";
        }
        _0x42165a[_0x2c29a8]++;
        _0x3e1a77[_0x212b92.sourceId] = "@" + _0x362853[_0x2c29a8] + _0x42165a[_0x2c29a8];
        const _0x2f363f = [String(_0x4b66a3?.thumbUrl || "").trim(), String(_0x4b66a3?.imageUrl || "").trim(), String(_0x4b66a3?.src || "").trim(), toLocalAssetUrl(_0x4b66a3?.localPath), String(_0x4b66a3?.audioUrl || "").trim()].filter(Boolean);
        const _0x10e4b3 = (_0x2c29a8 === "video" ? resolveReferenceVideoThumbnail(_0x4b66a3, _0x212b92).thumbUrl : "") || _0x2f363f.find(_0x5cffa2 => isLikelyImageUrl(_0x5cffa2)) || "";
        if (_0x10e4b3) {
          ensureThumbDecoded(_0x10e4b3);
        }
        const _0x2fa9e9 = _0x212b92.id + "|" + _0x212b92.sourceId + "|" + (_0x10e4b3 || _0x2c29a8 + "-fallback");
        _0x36b1a5.push({
          edgeId: _0x212b92.id,
          sourceId: _0x212b92.sourceId,
          sig: _0x2fa9e9,
          html: createReferenceInputThumbnailHtml({
            kind: _0x2c29a8,
            thumbnailUrl: _0x10e4b3
          })
        });
      }
      const _0x31ebbf = promptAttachmentButtonHTML + "<div class=\"ref-thumb-container\">" + _0x36b1a5.map(_0x484600 => "<div class=\"ref-thumb-wrap\" data-edge-id=\"" + _0x484600.edgeId + "\" data-source-id=\"" + _0x484600.sourceId + "\" data-sig=\"" + _0x484600.sig + "\" draggable=\"true\">" + _0x484600.html + "<button type=\"button\" class=\"ref-thumb-delete\" title=\"" + aigenAudioText("refs.remove") + "\">&times;</button></div>").join("") + "</div>";
      if (this._lastRefHTML !== _0x31ebbf) {
        this._lastRefHTML = _0x31ebbf;
        this.refBarEl.innerHTML = _0x31ebbf;
      }
      this._attachBtnIcon = this.refBarEl?.querySelector(".prompt-attachment-btn .btn-icon") || null;
      this._syncPickConnectVisualState();
      _syncPillLabels(this, _0x3e1a77);
      return;
    }
    const _0x477bfc = [];
    for (const _0x15f30d of incomingEdges) {
      const _0x2c91cc = nodes[_0x15f30d.sourceId];
      if (!_0x2c91cc) {
        continue;
      }
      const _0x34b380 = String(_0x2c91cc.type || "");
      let _0x229c35 = "image";
      if (_0x34b380.includes("text")) {
        _0x229c35 = "text";
      } else if (_0x34b380.includes("video")) {
        _0x229c35 = "video";
      } else if (_0x34b380.includes("audio")) {
        _0x229c35 = "audio";
      }
      _0x42165a[_0x229c35]++;
      _0x3e1a77[_0x15f30d.sourceId] = "@" + _0x362853[_0x229c35] + _0x42165a[_0x229c35];
      if (_0x229c35 === "audio") {
        _0x477bfc.push({
          edgeId: _0x15f30d.id,
          sourceId: _0x15f30d.sourceId,
          sourceType: _0x34b380,
          refSlot: String(_0x15f30d?.refSlot || ""),
          url: this._resolveAudioRefUrl(_0x2c91cc),
          edge: _0x15f30d,
          sourceNode: _0x2c91cc
        });
      }
    }
    const _data = nodes?.[this.nodeId] || this._data || {};
    const audioWorkflowInputPlan = buildAudioWorkflowInputPlan({
      workflowKey: key,
      audioRefs: _0x477bfc,
      assetInputRefs: getAssetInputRefsFromPromptAndNode(this.promptEl, {
        nodeData: _data,
        allowedTypes: ["audio"]
      })
    });
    const _0xac348a = {};
    audioWorkflowSlots.forEach(_0x36fcb7 => _0xac348a[_0x36fcb7.slot] = null);
    const _0x441cd0 = (_0x3c294f, _0x1ff0fb) => {
      const edge = _0x1ff0fb?.edge || {
        id: _0x1ff0fb?.edgeId,
        sourceId: _0x1ff0fb?.sourceId
      };
      const sourceNode = _0x1ff0fb?.sourceNode || nodes[_0x1ff0fb?.sourceId];
      if (!sourceNode) {
        return null;
      }
      const _0x371e1d = [String(sourceNode?.thumbUrl || "").trim(), String(sourceNode?.imageUrl || "").trim(), String(sourceNode?.src || "").trim(), toLocalAssetUrl(sourceNode?.localPath), String(sourceNode?.audioUrl || "").trim()].filter(Boolean);
      const _0x1d88f9 = _0x371e1d.find(_0x43a1b1 => isLikelyImageUrl(_0x43a1b1)) || "";
      if (_0x1d88f9) {
        ensureThumbDecoded(_0x1d88f9);
      }
      const _0x430fbe = _0x3c294f + "|" + edge.id + "|" + edge.sourceId + "|" + (_0x1d88f9 || "audio-fallback");
      return {
        edgeId: edge.id,
        sourceId: edge.sourceId,
        sig: _0x430fbe,
        html: createReferenceInputThumbnailHtml({
          kind: _0x1ff0fb.kind || "audio",
          thumbnailUrl: _0x1d88f9
        })
      };
    };
    const _0x2d833d = (_0x25c8ab, _0x1435a3) => {
      const assetInputRef = _0x1435a3?.assetInputRef || _0x1435a3 || {};
      const _0x5a97ae = [String(assetInputRef?.thumbUrl || "").trim(), String(assetInputRef?.nodeData?.thumbUrl || "").trim(), String(assetInputRef?.nodeData?.imageUrl || "").trim(), String(assetInputRef?.nodeData?.src || "").trim(), toLocalAssetUrl(assetInputRef?.nodeData?.localPath)].filter(Boolean);
      const _0xb69db = _0x5a97ae.find(_0xc7bfab => isLikelyImageUrl(_0xc7bfab)) || "";
      if (_0xb69db) {
        ensureThumbDecoded(_0xb69db);
      }
      const _0x1a38fe = String(assetInputRef.assetId || "");
      const _0x5ff3d1 = String(assetInputRef.itemIndex ?? "");
      const _0x146d59 = String(assetInputRef.assetMentionOccurrence ?? "");
      const _0x1d53ac = String(assetInputRef.assetRefSource || "prompt");
      const _0x4b4b17 = _0x25c8ab + "|asset:" + _0x1a38fe + ":" + _0x5ff3d1 + ":" + _0x146d59 + "|" + (_0xb69db || "audio-fallback");
      return {
        edgeId: "",
        sourceId: "asset:" + _0x1a38fe + ":" + _0x5ff3d1,
        sig: _0x4b4b17,
        html: createReferenceInputThumbnailHtml({
          kind: "audio",
          thumbnailUrl: _0xb69db
        }),
        virtual: true,
        assetId: _0x1a38fe,
        assetIndex: _0x5ff3d1,
        assetOccurrence: _0x146d59,
        assetRefSource: _0x1d53ac,
        refType: "audio"
      };
    };
    Object.entries(audioWorkflowInputPlan.slotItems).forEach(([_0x4a8d8e, _0x33493f]) => {
      if (!_0x33493f) {
        return;
      }
      _0xac348a[_0x4a8d8e] = _0x33493f.origin === "asset" ? _0x2d833d(_0x4a8d8e, _0x33493f) : _0x441cd0(_0x4a8d8e, _0x33493f);
    });
    for (const _0x5ae861 of buildAudioWorkflowImageSlotItems(key, incomingEdges, nodes)) {
      _0xac348a[_0x5ae861.refSlot] = _0x441cd0(_0x5ae861.refSlot, _0x5ae861);
    }
    this.refBarEl.classList.add("active", "rh-v5-refbar");
    let element_16eb05 = this.refBarEl.querySelector(".rh-v5-ref-container");
    const _0x5b1749 = !element_16eb05 || !this.refBarEl.querySelector(".prompt-attachment-btn") || element_16eb05.querySelectorAll("[data-slot]").length !== audioWorkflowSlots.length;
    if (_0x5b1749) {
      this.refBarEl.innerHTML = promptAttachmentButtonHTML + " <div class=\"ref-thumb-container rh-v5-ref-container\" aria-label=\"" + aigenAudioText("refs.inputAria") + "\">\n        " + audioWorkflowSlots.map(_0xbbac20 => "<button type=\"button\" class=\"ref-thumb-wrap ref-upload-slot rh-v5-ref-box\" data-slot=\"" + _0xbbac20.slot + "\" title=\"" + escapeInputSlotLabelHtml(_0xbbac20.label) + "\"><span class=\"ref-upload-label\">" + formatInputSlotLabelHtml(_0xbbac20.label) + "</span></button>").join("") + "\n      </div>";
      element_16eb05 = this.refBarEl.querySelector(".rh-v5-ref-container");
    }
    const _0x1b2e49 = (_0x3719f6, _0x305683, _0x5b5f91) => {
      if (!element_16eb05) {
        return;
      }
      const element_3dc264 = element_16eb05.querySelector("[data-slot=\"" + _0x3719f6 + "\"]");
      if (!_0x305683) {
        if (element_3dc264 && element_3dc264.tagName === "BUTTON" && element_3dc264.classList.contains("ref-upload-slot")) {
          return;
        }
        const element = document.createElement("button");
        element.type = "button";
        element.className = "ref-thumb-wrap ref-upload-slot rh-v5-ref-box";
        element.dataset.slot = _0x3719f6;
        element.title = _0x5b5f91;
        const element2 = document.createElement("span");
        element2.className = "ref-upload-label";
        element2.innerHTML = formatInputSlotLabelHtml(_0x5b5f91);
        element.appendChild(element2);
        if (element_3dc264) {
          element_3dc264.replaceWith(element);
        } else {
          element_16eb05.appendChild(element);
        }
        return;
      }
      const element = document.createElement("div");
      element.className = "ref-thumb-wrap rh-v5-ref-box" + (_0x305683.virtual ? " ref-thumb-wrap--asset" : "");
      element.setAttribute("draggable", _0x305683.virtual ? "false" : "true");
      element.dataset.slot = _0x3719f6;
      element.dataset.edgeId = _0x305683.edgeId;
      element.dataset.sourceId = _0x305683.sourceId;
      element.dataset.sig = _0x305683.sig;
      element.dataset.refOrigin = _0x305683.virtual ? "asset" : "node";
      if (_0x305683.virtual) {
        element.dataset.assetId = _0x305683.assetId || "";
        element.dataset.assetIndex = _0x305683.assetIndex || "";
        element.dataset.assetOccurrence = _0x305683.assetOccurrence || "";
        element.dataset.assetRefSource = _0x305683.assetRefSource || "prompt";
        element.dataset.refType = _0x305683.refType || "audio";
      }
      element.innerHTML = _0x305683.html + "<button type=\"button\" class=\"ref-thumb-delete\" title=\"" + aigenAudioText("refs.remove") + "\">&times;</button>";
      revealRefThumbMedia(element, _0x305683.sig);
      if (element_3dc264) {
        element_3dc264.replaceWith(element);
      } else {
        element_16eb05.appendChild(element);
      }
    };
    audioWorkflowSlots.forEach(_0x59c030 => _0x1b2e49(_0x59c030.slot, _0xac348a[_0x59c030.slot], _0x59c030.label));
    bindRefThumbFixedSlotDrag({
      owner: this,
      container: element_16eb05,
      store: AppStoreDefault,
      nodeId: this.nodeId,
      acceptMap: Object.fromEntries(audioWorkflowSlots.map(_0x3cca6b => [_0x3cca6b.slot, _0x3cca6b.kind || "audio"]))
    });
    this._attachBtnIcon = this.refBarEl?.querySelector(".prompt-attachment-btn .btn-icon") || null;
    this._syncPickConnectVisualState();
    _syncPillLabels(this, _0x3e1a77);
  }
  _clearToolbarActionBindings() {
    if (!Array.isArray(this._toolbarActionCleanups)) {
      this._toolbarActionCleanups = [];
      return;
    }
    for (const _0xee62f2 of this._toolbarActionCleanups.splice(0)) {
      _0xee62f2();
    }
  }
  unmount() {
    this._rendererWaveformVisible = false;
    this._releaseRendererPlaybackPin?.();
    this._releaseRendererPlaybackPin = null;
    this._clearToolbarActionBindings();
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
    this._unregisterAudioPlaybackClient?.();
    this._unregisterAudioPlaybackClient = null;
    this._flushPromptHtmlCommit?.();
    this._assetMentionRegistryUnsubscribe?.();
    this._assetMentionRegistryUnsubscribe = null;
    this._assetMentionRegistryRefreshPending = false;
    this._audioTaskOrchestration.dispose({
      preserveTask: shouldPreserveGenerationTaskOnUnmount(this.nodeId)
    });
    this._clearStatusOverlay();
    this._clearAudioMultiResultStack();
    this._closeModelMenu();
    if (this._docClickHandler) {
      document.removeEventListener("click", this._docClickHandler);
      this._docClickHandler = null;
    }
    if (this._unbindRefThumbHoverPreview) {
      this._unbindRefThumbHoverPreview();
      this._unbindRefThumbHoverPreview = null;
    }
    this._progressController?.destroy();
    this._progressController = null;
    if (typeof this._cancelDeferredWaveform === "function") {
      this._cancelDeferredWaveform();
      this._cancelDeferredWaveform = null;
    }
    this._cancelWaveformRequest();
    this._clearAudioElementSource();
    if (this._promptResizeCleanup) {
      this._promptResizeCleanup();
      this._promptResizeCleanup = null;
    }
    this._uiSchemaCleanup?.();
    this._uiSchemaCleanup = null;
    this._footerControllerCleanup?.();
    this._footerControllerCleanup = null;
    this._generationNodeHelpTip?.remove();
    this._generationNodeHelpTip = null;
    this._promptPresetTrigger?.remove();
    this._promptPresetTrigger = null;
    this._promptExpansion?.remove();
    this._promptExpansion = null;
    this._modelProviderProfileControl?.remove();
    this._modelProviderProfileControl = null;
    this._promptPanel?.classList.remove("is-resize-hover");
    this._promptInputWrap?.classList.remove("is-resizing");
    this._isPromptBoxResizing = false;
  }
}
