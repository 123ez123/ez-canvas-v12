import { openDebugRequestWindow } from "../../modules/debugRequestWindow.js";
import { buildSourceMediaNodePayload, getAIGenerationNodeSize, getAutoMediaSizeByShortSide, getNodeDefaultSize } from "../../services/fileService.js";
import { revokeTrackedMediaObjectUrl } from "../../services/mediaObjectUrlRegistry.js";
import { releasePayloadObjectUrlLease } from "../../services/payloadObjectUrlLease.js";
import { disposeImageObjectUrls, hydrateStoredImageThumbsInBackground } from "./imageObjectUrlLifecycle.js";
import { buildImageNodeStorageFields, pickCanvasImageLocalPath, pickCanvasThumbLocalPath, toLocalPathUrl } from "../../services/imageDerivativeService.js";
import { buildCanvasImageResultIdentityKey, isCanvasLowZoomActive, pickImageLodUrl, setNodeMediaLodHoverPromoted, shouldUseLowZoomImageThumbnail, versionCanvasImageDisplayUrl } from "../../modules/canvasImageLod.js";
import { preloadCanvasImage } from "../../modules/canvasMediaScheduler.js";
import { assignCanvasImageDisplaySource, clearCanvasImageDisplayHandoff, deferCanvasImageDisplayFallbackRelease } from "../../modules/canvasImageDisplayHandoff.js";
import { commit } from "../../modules/history.js";
import { startNodeResizePreview } from "../../modules/interaction/nodeResizePreview.js";
import { applyPromptBoxHeight, getPromptBoxHeightBounds, normalizePromptBoxHeight } from "../promptBoxResize.js";
import { buildDreaminaImageNodeNormalizationPatch, normalizeDreaminaImageModel } from "./dreaminaModelMenuHelper.js";
import { getNanoBananaModeLabel, getNanoBananaModeOptions, getNanoBananaSelectionFromModel, getNanoBananaAllowedRatioLabels, isNanoBananaFamily, normalizeNanoBananaRatioForFamily } from "../../modules/nanoBananaModeRules.js";
import { buildMainImageRatioLabel, isImageSizeOptionDisabledForProviderModel, isRunningHubGptImage2OfficialModel, normalizeImageSizeForProviderModel, shouldDisableImageSizeControl } from "../../modules/imageModelCapabilities.js";
import { syncPreviewNodeLoading } from "../../modules/previewMode.js";
import { subscribeAssetMentionRegistry } from "../../modules/assetMentionRegistry.js";
import { removeCoveredAssetInputRefForConnection } from "../../modules/promptAssetInputOverride.js";
import { getExclusiveSlotsForFixedSlot, getFixedInputSlotConfigFromManifest } from "../../modules/fixedInputAssetRefs.js";
import { flushPromptHtmlCommit, getPromptAssetInputRefsFromNode, handlePromptPaste, handlePromptSelectAll, handleRefThumbDeleteClick, resolvePromptTextWithTextRefs, schedulePromptHtmlCommit, shouldSubmitPromptByKeyboard } from "../../modules/nodePromptShared.js";
import { shouldSkipPromptTriggerForBulkInput } from "../../modules/promptTriggerComposition.js";
import { getTargetInputPolicy, isInputKindAllowed, isRhPersonReplaceV3Model, isRhPersonReplaceWorkflowModel, isRhQwenImageEditModel, resolveEffectiveInputKind, RH_QWEN_IMAGE_EDIT_MODEL } from "../../modules/modelInputPolicy.js";
import { isImageFreeAngleOnlyModel } from "../../modules/imageFunctionModelMenu.js";
import { sanitizePromptHtml } from "../../utils/dom.js";
import { DEBUG_WRENCH_ICON_HTML, buildFinalApiDebugPreview } from "../../utils/debugRequestPreview.js";
import { createPromptAttachmentButtonHTML } from "../refAttachmentButton.js";
import { attachGenerationNodePromptTools } from "../generationNodeHelpTip.js";
import { attachNodePromptExpansion } from "../nodePromptExpansion.js";
import { createModelProviderProfileControl } from "../shared/modelProviderProfileControl.js";
import { buildModelProviderProfileSelectionPatch } from "../../modules/modelProviderProfileSelection.js";
import { applyModelCredentialButtonState, bindModelCredentialMenu, resetModelCredentialButtonState, syncModelCredentialMenu } from "../../modules/modelCredentialUi.js";
import { isVipModel } from "../../modules/subscriptionAccess.js";
import { buildImageModelMenuHTML, buildNanoBananaModeMenuHTML, buildRunningHubGptImage2OfficialPatch, escapeHtmlAttr, getImagePromptPlaceholderForModel, getImageSizeCapabilityProvider, isApimartGptImage2Selection, isGrsaiGptImage2Selection, isRunningHubGptImage2Selection, renderImageModelTriggerIconHTML, shouldShowNanoBananaModeSelector } from "./uiModuleModelHelpers.js";
import { bindImageModelMenuGroups } from "./imageModelMenuBinding.js";
import { AI_IMAGE_MIN_SIZE, GENERATION_MANUAL_DISPLAY_SIZE_FIELD, applyImageSchemaRatioResizeAnimation, buildGenerationModelSelectionDisplayPatch, buildImageSchemaAspectRatioDisplayPatch } from "../shared/generationDisplayPolicy.js";
import { buildImageInputGateClearPatch, getImageInputGateUploadedUrl, getImageNodeInputGate, getImageNodeRootClass, shouldUseImageWorkflowBusyButton } from "./imageNodeManifestPolicies.js";
import { bindModelUiSchemaControls, buildModelUiSchemaDefaultParams, renderModelUiSchemaControls, sanitizeModelUiSchemaParams, syncModelUiSchemaControls } from "./uiSchemaRenderer.js";
import { buildUiSchemaVisibilitySignature } from "./uiSchemaVisibility.js";
import { bindNodeFooterController, bindNodeModelMenuPrewarm, closeNodeFooterMenus } from "../shared/nodeFooterControls.js";
import { ADVANCED_SETTINGS_TUNE_ICON_MARKUP } from "../sharedIconMarkup.js";
import { bindGenerationNodeCredentialLifecycle } from "../shared/generationNodeCredentialLifecycle.js";
import { RH_AI_APP_PERSISTENT_ADVANCED_CLASS, buildRhAiAppResultDisplayPatch, isCustomAiAppManifest, isRunningHubAiAppManifest, resolveCustomAiAppNodeManifest, shouldAllowEmptyCustomAiAppInputs } from "../shared/rhAiAppNodeBehavior.js";
import { bindResultImageDragOutGesture } from "./resultImageDragOut.js";
import { buildFixedSlotOccupancy, countManifestInputRecords, getMissingManifestInputRequirement } from "./manifestInputRequirements.js";
import { MULTI_RESULT_BACKPLATE_CLASS, MULTI_RESULT_STACK_WRAP_CLASS, buildMultiResultCollapsedFrame, buildMultiResultExpandedSlotMap, buildMultiResultBackplateItems, clearMultiResultStackClasses, createMultiResultBackplates, getMultiResultBackplateCount, getMultiResultBackplateDomIdentityKey, getMultiResultBackplateIdentityKey, getMultiResultBackplateKey, resolveMultiResultMainSwap, shouldRefreshMultiResultStackDom, shouldEnableMultiResultLayerDragOut, syncMultiResultStackClasses } from "./multiResultStackBackplates.js";
import { getModelManifest, isWorkflowModel } from "../../manifests/index.js";
import { resetGenerateButtonIdleUi, setGenerateButtonCancellableUi, setGenerateButtonLoadingUi } from "../../modules/previewGenerateButtonUi.js";
import { evaluateGenerationPromptBoundary } from "../../modules/generationPromptPolicy.js";
import { onLocaleChange, t } from "../../i18n/index.js";
import { getTaskMessage, resolveGenerationButtonMode } from "../../core/generationTaskUiState.js";
import { DEFAULT_IMAGE_NODE_MODEL, DEFAULT_IMAGE_NODE_PROVIDER } from "./defaults.js";
const AIGEN_IMAGE_HIDDEN_SOURCE_CLEAR_DELAY_MS = 1200;
const AIGEN_IMAGE_LOD_HOVER_REFRESH_DELAY_MS = 160;
const AIGEN_IMAGE_MULTI_STACK_MOTION_DURATION_MS = 500;
const AIGEN_IMAGE_BACKPLATE_MEDIA_HIDE_CLEAR_DELAY_MS = 180;
function getPlainUiSchemaParams(_0x10a1ff) {
  if (_0x10a1ff && typeof _0x10a1ff === "object" && !Array.isArray(_0x10a1ff)) {
    return _0x10a1ff;
  } else {
    return {};
  }
}
export function shouldShowImagePromptInput(payload) {
  if (!payload || typeof payload !== "object") {
    return true;
  }
  if (payload?.prompt?.visible === false) {
    return false;
  }
  if (payload?.prompt?.hidden === true) {
    return false;
  }
  return true;
}
function getRhAiAppImageResultMediaKey(_0x17338e = {}) {
  const _0x38b0fc = Array.isArray(_0x17338e?.images) ? _0x17338e.images : [];
  const _0x1b8599 = Number(_0x17338e?.mainImageIndex);
  const _0x411635 = Number.isFinite(_0x1b8599) ? Math.max(0, Math.trunc(_0x1b8599)) : 0;
  const _0x33104b = _0x38b0fc[Math.min(_0x411635, Math.max(0, _0x38b0fc.length - 1))] || {};
  return [_0x33104b.displayLocalPath, _0x33104b.localPath, _0x33104b.originalLocalPath, _0x33104b.imageUrl, _0x33104b.sourceUrl, _0x33104b.thumbUrl, _0x33104b.thumbId, _0x17338e?.imageUrl, _0x17338e?.sourceUrl, _0x17338e?.thumbUrl].map(_0x4f56bb => String(_0x4f56bb || "").trim()).find(Boolean) || "";
}
export function resolveUploadedImageReferenceUrl(_0xabb965 = {}) {
  const imageNodeStorageFields = buildImageNodeStorageFields(_0xabb965);
  return String(_0xabb965?.displayUrl || "").trim() || String(_0xabb965?.originalUrl || "").trim() || String(_0xabb965?.url || "").trim() || toLocalPathUrl(imageNodeStorageFields.displayLocalPath || imageNodeStorageFields.originalLocalPath || imageNodeStorageFields.localPath);
}
function flushAIGenImageReferenceUploadNodes(_0x226c24 = []) {
  const _0x38eb7d = Array.from(new Set(_0x226c24.map(_0x5c1cff => String(_0x5c1cff || "").trim()).filter(Boolean)));
  if (_0x38eb7d.length === 0) {
    return false;
  }
  const v2Renderer = globalThis.window?.v2Renderer;
  if (typeof v2Renderer?.flushNodes === "function") {
    try {
      if (v2Renderer.flushNodes(_0x38eb7d) === true) {
        return true;
      }
    } catch {}
  }
  if (typeof v2Renderer?.flushNode !== "function") {
    return false;
  }
  let _0x36ba6e = false;
  for (const _0x376f5d of _0x38eb7d) {
    try {
      _0x36ba6e = v2Renderer.flushNode(_0x376f5d) === true || _0x36ba6e;
    } catch {}
  }
  return _0x36ba6e;
}
export function hasImageInputForUiSchemaNodeData({
  nodeId = "",
  nodeData = {},
  state = {},
  incomingEdges = null
} = {}) {
  if (!nodeData || typeof nodeData !== "object") {
    return false;
  }
  if (nodeData.hasInputImages === true) {
    return true;
  }
  const _0x521f85 = [nodeData.inputUrls, nodeData.image_urls, nodeData.inputImageUrls, nodeData.referenceImageUrls];
  if (_0x521f85.some(_0x444695 => Array.isArray(_0x444695) ? _0x444695.some(_0x49c6fa => String(_0x49c6fa || "").trim()) : String(_0x444695 || "").trim())) {
    return true;
  }
  if (getPromptAssetInputRefsFromNode(nodeData, {
    allowedTypes: ["image"]
  }).some(_0x472a48 => String(_0x472a48?.url || "").trim())) {
    return true;
  }
  const nodes = state?.nodes || {};
  const targetInputPolicy = getTargetInputPolicy({
    ...nodeData,
    type: nodeData.type || "ai-image"
  });
  const _0x548471 = Array.isArray(incomingEdges) ? incomingEdges : Object.values(state?.edges || {});
  return _0x548471.some(_0x1770d8 => {
    if (!_0x1770d8 || String(_0x1770d8.targetId || "") !== String(nodeId || "")) {
      return false;
    }
    const _0x2dd158 = nodes[_0x1770d8.sourceId];
    if (!_0x2dd158) {
      return false;
    }
    const effectiveInputKind = resolveEffectiveInputKind(_0x2dd158, _0x1770d8);
    return effectiveInputKind === "image" && isInputKindAllowed(targetInputPolicy, effectiveInputKind);
  });
}
function collectSubmitButtonInputRecords({
  latestNode = {},
  nodes = {},
  inEdges = [],
  imageInputGate = {}
} = {}) {
  const targetInputPolicy = getTargetInputPolicy({
    ...latestNode,
    type: latestNode?.type || "ai-image"
  });
  const _0x2842a5 = String(imageInputGate?.kind || "").trim();
  const _0x22a391 = [];
  if (_0x2842a5 === "image" && getImageInputGateUploadedUrl(latestNode, imageInputGate)) {
    _0x22a391.push({
      kind: "image",
      refSlot: ""
    });
  }
  (Array.isArray(inEdges) ? inEdges : []).forEach(_0xd576dc => {
    const _0x521e91 = nodes?.[_0xd576dc?.sourceId];
    if (!_0x521e91) {
      return;
    }
    const effectiveInputKind = resolveEffectiveInputKind(_0x521e91, _0xd576dc);
    if (!effectiveInputKind || !isInputKindAllowed(targetInputPolicy, effectiveInputKind)) {
      return;
    }
    if (_0x2842a5 && effectiveInputKind !== _0x2842a5) {
      return;
    }
    if (effectiveInputKind === "text") {
      const _0x499b43 = String(_0x521e91.outputText || _0x521e91.text || _0x521e91.content || _0x521e91.prompt || _0x521e91.label || "").trim();
      if (!_0x499b43) {
        return;
      }
    }
    _0x22a391.push({
      kind: effectiveInputKind,
      refSlot: _0xd576dc?.refSlot || ""
    });
  });
  return _0x22a391;
}
export function createAIGenerateNodeUiModule(_0xdf108b) {
  const {
    store: store,
    api: api,
    getDisplayModelName: getDisplayModelName,
    _handlePillHover: _handlePillHover,
    _handlePillOut: _handlePillOut,
    _syncEdgesOrderFromPills: _syncEdgesOrderFromPills,
    _syncPillLabels: _syncPillLabels,
    _checkAtTrigger: _checkAtTrigger,
    _populateMentionMenu: _populateMentionMenu,
    _insertMentionPill: _insertMentionPill,
    _handlePillKeyboard: _handlePillKeyboard,
    _rehydratePromptPills: _rehydratePromptPills,
    _handleMentionMenuKeyboard: _handleMentionMenuKeyboard,
    TEXT_TOOLBAR_HTML: TEXT_TOOLBAR_HTML,
    bindTextToolbarEvents: bindTextToolbarEvents,
    IMAGE_TOOLBAR_HTML: IMAGE_TOOLBAR_HTML,
    bindImageToolbarEvents: bindImageToolbarEvents,
    showDevToast: showDevToast,
    getImage: getImage,
    openNodeImagePreview: openNodeImagePreview,
    getPromptPresets: getPromptPresets,
    openCustomPresetsManager: openCustomPresetsManager,
    startLoading: startLoading,
    stopLoading: stopLoading,
    bindRefThumbHoverPreview: bindRefThumbHoverPreview,
    ensureThumbDecoded: ensureThumbDecoded,
    revealRefThumbMedia: revealRefThumbMedia,
    getRefKindByNodeType: getRefKindByNodeType,
    uploadFile: uploadFile,
    ensureConfig: ensureConfig,
    getProviderConfig: getProviderConfig,
    generateId: generateId,
    checkSlashTrigger: checkSlashTrigger,
    handleSlashKeyboardNavigation: handleSlashKeyboardNavigation,
    closeSlashMenu: closeSlashMenu,
    activateMenuKeyboard: activateMenuKeyboard,
    ImageFreeAngleController: ImageFreeAngleController
  } = _0xdf108b;
  const _0x416d2a = () => typeof store.getStateRaw === "function" ? store.getStateRaw() : store.getState();
  class _0x58f975 {
    refreshModelRegistryUi() {
      return this._refreshModelRegistryUi?.() === true;
    }
    _getUiSchemaRenderNodeData(_0x51409a = this._data) {
      return {
        ...(_0x51409a || {}),
        hasInputImages: hasImageInputForUiSchemaNodeData({
          nodeId: this.nodeId,
          nodeData: _0x51409a || {},
          state: _0x416d2a() || {}
        })
      };
    }
    _shouldUseLowZoomThumbnail() {
      return shouldUseLowZoomImageThumbnail({
        nodeId: this.nodeId,
        rootEl: this._root,
        store: store
      });
    }
    _pickImageDisplayUrl(_0x320d20 = "", _0x4b6425 = "", _0x36e62a = {}) {
      const _0x32a336 = _0x36e62a && Object.prototype.hasOwnProperty.call(_0x36e62a, "lowZoomThumbnail");
      return pickImageLodUrl({
        mainUrl: _0x320d20,
        thumbUrl: _0x4b6425,
        lowZoomThumbnail: _0x32a336 ? !!_0x36e62a.lowZoomThumbnail : this._shouldUseLowZoomThumbnail()
      });
    }
    _applyImageElementLod(_0xafc3aa, _0x11831d = "full") {
      if (!_0xafc3aa) {
        return;
      }
      _0xafc3aa.dataset.lodSrc = _0x11831d === "thumb" ? "thumb" : "full";
    }
    _getImageDisplayElements() {
      const _0x464ea2 = [];
      if (this.imgEl) {
        _0x464ea2.push(this.imgEl);
      }
      for (const _0xf0e11a of this._multiImagesContainer?.querySelectorAll?.("img") || []) {
        if (_0xf0e11a && !_0x464ea2.includes(_0xf0e11a)) {
          _0x464ea2.push(_0xf0e11a);
        }
      }
      return _0x464ea2;
    }
    _isImageObjectUrlReferenced(_0x377b6e, _0x509159) {
      if (!_0x377b6e || !_0x509159) {
        return false;
      }
      return [_0x377b6e.getAttribute?.("src"), _0x377b6e.currentSrc, _0x377b6e.src, _0x377b6e.dataset?.lazySrc, _0x377b6e.dataset?.lazyPreviewSrc].some(_0x1b703e => String(_0x1b703e || "").trim() === _0x509159);
    }
    _queueImageObjectUrlRelease(_0x574cce) {
      const _0x1dae4d = String(_0x574cce || "").trim();
      if (!_0x1dae4d.startsWith("blob:")) {
        return false;
      }
      if (!this._pendingImageObjectUrlReleases) {
        this._pendingImageObjectUrlReleases = new Set();
      }
      if (!this._imageObjectUrlReleaseCallbacks) {
        this._imageObjectUrlReleaseCallbacks = new Map();
      }
      this._pendingImageObjectUrlReleases.add(_0x1dae4d);
      if (!this._imageObjectUrlReleaseCallbacks.has(_0x1dae4d)) {
        this._imageObjectUrlReleaseCallbacks.set(_0x1dae4d, () => {
          this._flushPendingImageObjectUrlReleases();
        });
      }
      this._flushPendingImageObjectUrlReleases();
      return true;
    }
    _flushPendingImageObjectUrlReleases() {
      const _pendingImageObjectUrlReleases = this._pendingImageObjectUrlReleases;
      if (!_pendingImageObjectUrlReleases?.size) {
        return 0;
      }
      const _0x338361 = this._getImageDisplayElements();
      let _0x4fc8a5 = 0;
      for (const _0x5011aa of [..._pendingImageObjectUrlReleases]) {
        const _0xfc91fd = this._imageObjectUrlReleaseCallbacks?.get(_0x5011aa);
        const _0x532fa0 = _0x338361.some(_0x17d663 => deferCanvasImageDisplayFallbackRelease(_0x17d663, _0x5011aa, _0xfc91fd));
        const _0x2e8dcd = _0x338361.some(_0xff7e9 => this._isImageObjectUrlReferenced(_0xff7e9, _0x5011aa));
        if (_0x532fa0 || _0x2e8dcd) {
          continue;
        }
        revokeTrackedMediaObjectUrl(_0x5011aa);
        _pendingImageObjectUrlReleases.delete(_0x5011aa);
        this._imageObjectUrlReleaseCallbacks?.delete(_0x5011aa);
        _0x4fc8a5 += 1;
      }
      return _0x4fc8a5;
    }
    _disposeImageObjectUrls() {
      disposeImageObjectUrls(this);
    }
    _syncReferenceUploadUi(_0x4ff56b = "") {
      if (typeof this._renderRefBar === "function") {
        Promise.resolve(this._renderRefBar()).catch(() => {});
      }
      if (typeof this._updateSubmitButtonState === "function") {
        this._updateSubmitButtonState();
      }
      flushAIGenImageReferenceUploadNodes([this.nodeId, _0x4ff56b]);
    }
    async _handleReferenceUploadFile(_0x94f153) {
      const currentProjectId = window.currentProjectId || "default_v2_project";
      const response_42fd31 = await uploadFile(_0x94f153, currentProjectId);
      const uploadedImageReferenceUrl = resolveUploadedImageReferenceUrl(response_42fd31);
      if (!uploadedImageReferenceUrl) {
        throw new Error(t("aigenImage.upload.missingUrl"));
      }
      const _0x16a9d9 = store.getState().nodes?.[this.nodeId];
      const imageNodeInputGate = getImageNodeInputGate(_0x16a9d9?.model);
      const _0x35063a = String(imageNodeInputGate.kind || "") === "image";
      const isRhPersonReplaceWorkflowModel2 = isRhPersonReplaceWorkflowModel(_0x16a9d9?.model);
      const isRhQwenImageEditModel2 = isRhQwenImageEditModel(_0x16a9d9?.model);
      const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(_0x16a9d9 || {});
      const _0x374329 = Number(_0x16a9d9?.x) || 0;
      const _0x2384db = Number(_0x16a9d9?.y) || 0;
      const _0x1fa451 = Number(_0x16a9d9?.width) || 360;
      const _0x57646c = Number(_0x16a9d9?.height) || 360;
      const imageNodeStorageFields = buildImageNodeStorageFields(response_42fd31);
      const localPath = response_42fd31.localPath || imageNodeStorageFields.localPath || imageNodeStorageFields.originalLocalPath || String(uploadedImageReferenceUrl || "").replace(/^\//, "");
      const id = generateId("source-image");
      const _0xe7dc5 = 260;
      const _0x3de309 = 260;
      const _0x17a2fd = 24;
      const _0x4d5694 = _0x374329 - _0x17a2fd - _0xe7dc5;
      const _0x4ce324 = _0x2384db + Math.round((_0x57646c - _0x3de309) / 2);
      let _0x523bad = _0x4ce324;
      const _0x575c94 = String(this._pendingRefSlot || "").trim();
      let _0x2ed9e3 = _0x575c94;
      const _0x4cb314 = (fixedInputSlotConfigFromManifest?.visibleSlots || []).filter(_0x2a14bf => fixedInputSlotConfigFromManifest?.slotKindById?.[_0x2a14bf] === "image");
      const _0x35370c = !!_0x575c94 && _0x4cb314.includes(_0x575c94);
      if (isRhPersonReplaceWorkflowModel2) {
        const _0x3c9569 = _0x575c94 === "replacedImage" ? 1 : 0;
        const _0x4e6aeb = _0x3c9569 === 0 ? -Math.round(_0x3de309 / 2) - 12 : Math.round(_0x3de309 / 2) + 12;
        _0x523bad = _0x4ce324 + _0x4e6aeb;
      } else if (_0x35370c) {
        const _0x387beb = Math.max(0, _0x4cb314.indexOf(_0x575c94));
        const _0xa1f66c = (_0x4cb314.length - 1) / 2;
        _0x523bad = _0x4ce324 + Math.round((_0x387beb - _0xa1f66c) * (_0x3de309 + 24));
      }
      store.batch(() => {
        const incomingEdges = store.getIncomingEdges(this.nodeId);
        if (_0x35063a) {
          for (const _0x4c94d2 of incomingEdges) {
            store.removeEdge(_0x4c94d2.id);
          }
        } else if (isRhPersonReplaceWorkflowModel2) {
          const _0x277a87 = ["replaceTarget", "replacedImage"];
          let _0x133ee8 = _0x277a87.includes(_0x575c94) ? _0x575c94 : "";
          if (!_0x133ee8) {
            const set = new Set(incomingEdges.map(_0x5e6ec0 => String(_0x5e6ec0.refSlot || "")).filter(_0x238e67 => _0x277a87.includes(_0x238e67)));
            _0x133ee8 = _0x277a87.find(_0x13118d => !set.has(_0x13118d)) || "";
            if (!_0x133ee8) {
              let _0x474ab8 = null;
              for (const _0xc8e2b2 of incomingEdges) {
                const _0x473387 = String(_0xc8e2b2.refSlot || "");
                if (!_0x277a87.includes(_0x473387)) {
                  continue;
                }
                const _0x1f9ad6 = Number(_0xc8e2b2.createdAt) || 0;
                if (!_0x474ab8 || _0x1f9ad6 < (Number(_0x474ab8.createdAt) || 0)) {
                  _0x474ab8 = _0xc8e2b2;
                }
              }
              if (!_0x474ab8 && incomingEdges.length > 0) {
                _0x474ab8 = incomingEdges[0];
              }
              if (_0x474ab8) {
                _0x133ee8 = String(_0x474ab8.refSlot || "") || _0x277a87[0];
                store.removeEdge(_0x474ab8.id);
              } else {
                _0x133ee8 = _0x277a87[0];
              }
            }
          } else {
            for (const _0x4aa21d of incomingEdges) {
              if (String(_0x4aa21d.refSlot || "") === _0x133ee8) {
                store.removeEdge(_0x4aa21d.id);
              }
            }
          }
          _0x2ed9e3 = _0x133ee8;
        } else if (_0x35370c) {
          const exclusiveSlotsForFixedSlot = getExclusiveSlotsForFixedSlot(fixedInputSlotConfigFromManifest?.exclusiveGroups, _0x2ed9e3);
          const set = new Set(exclusiveSlotsForFixedSlot.length ? exclusiveSlotsForFixedSlot : [_0x2ed9e3]);
          for (const _0x2228b8 of incomingEdges) {
            if (set.has(String(_0x2228b8.refSlot || ""))) {
              store.removeEdge(_0x2228b8.id);
            }
          }
        } else if (isRhQwenImageEditModel2) {
          const _0x341af9 = incomingEdges.filter(_0x2b6ab0 => {
            const _0x1cd704 = store.getState().nodes?.[_0x2b6ab0.sourceId];
            return getRefKindByNodeType(_0x1cd704?.type || "") === "image";
          });
          if (_0x341af9.length >= 3) {
            const _0x928699 = _0x341af9.reduce((_0x4a5b1b, _0x1c900c) => (Number(_0x1c900c.createdAt) || 0) < (Number(_0x4a5b1b.createdAt) || 0) ? _0x1c900c : _0x4a5b1b);
            if (_0x928699?.id) {
              store.removeEdge(_0x928699.id);
            }
          }
        } else {
          for (const _0x1106fa of incomingEdges) {
            store.removeEdge(_0x1106fa.id);
          }
        }
        if (_0x35063a) {
          store.updateNodeData(this.nodeId, buildImageInputGateClearPatch(imageNodeInputGate));
        }
        removeCoveredAssetInputRefForConnection({
          targetId: this.nodeId,
          sourceKind: "image",
          refSlot: isRhPersonReplaceWorkflowModel2 || _0x35370c ? _0x2ed9e3 : ""
        });
        store.addNode(buildSourceMediaNodePayload({
          id: id,
          type: "source-image",
          x: _0x4d5694,
          y: _0x523bad,
          width: _0xe7dc5,
          height: _0x3de309,
          src: uploadedImageReferenceUrl,
          localPath: localPath,
          assetId: response_42fd31.assetId || "",
          derivativeStatus: response_42fd31.derivativeStatus || response_42fd31.status || "",
          ...imageNodeStorageFields,
          fileName: response_42fd31.filename || _0x94f153.name || "",
          thumbUrl: null,
          needsAutoResize: true
        }));
        store.addEdge({
          id: generateId("edge"),
          sourceId: id,
          targetId: this.nodeId,
          ...((isRhPersonReplaceWorkflowModel2 || _0x35370c) && _0x2ed9e3 ? {
            refSlot: _0x2ed9e3,
            createdAt: Date.now()
          } : {
            createdAt: Date.now()
          })
        });
        store.setSelectedNodes([this.nodeId]);
      });
      this._syncReferenceUploadUi(id);
      await new Promise(_0x43c334 => {
        const image = new Image();
        image.onload = () => {
          const naturalWidth = image.naturalWidth || 1000;
          const naturalHeight = image.naturalHeight || 1000;
          const {
            width: width,
            height: height
          } = getAutoMediaSizeByShortSide(naturalWidth, naturalHeight);
          if (store.getState().nodes?.[id]) {
            store.updateNodeData(id, {
              width: width,
              height: height,
              needsAutoResize: false,
              x: _0x374329 - _0x17a2fd - width,
              y: (isRhPersonReplaceWorkflowModel2 || _0x35370c) && _0x2ed9e3 ? _0x523bad + Math.round((_0x3de309 - height) / 2) : _0x2384db + Math.round((_0x57646c - height) / 2)
            });
            this._syncReferenceUploadUi(id);
          }
          _0x43c334();
        };
        image.onerror = () => _0x43c334();
        image.src = uploadedImageReferenceUrl;
      });
      return id;
    }
    _ensureImageDisplayDecoded(_0x21f770 = "") {
      const _0x271ca6 = String(_0x21f770 || "").trim();
      if (!_0x271ca6 || typeof Image !== "function") {
        return Promise.resolve(true);
      }
      return preloadCanvasImage(_0x271ca6, {
        decode: true,
        priority: 30,
        fetchPriority: "auto"
      }).then(() => true);
    }
    _setImageElementDisplaySource(_0x24cc68, _0x1d6534 = {}, _0x2127f7 = {}) {
      if (!_0x24cc68?.dataset) {
        return;
      }
      const _0x1f0f74 = String(_0x1d6534?.url || "").trim();
      const _0x471cef = versionCanvasImageDisplayUrl(_0x1f0f74, _0x2127f7?.versionKey);
      const _0x5eb0f9 = _0x1d6534?.lod === "thumb" ? "thumb" : "full";
      const _0x3d1052 = String(_0x2127f7?.previewLod?.url || "").trim();
      const _0x2d4019 = versionCanvasImageDisplayUrl(_0x3d1052, _0x2127f7?.versionKey);
      const _0x21a114 = _0x2127f7?.previewLod?.lod === "full" ? "full" : "thumb";
      const _0x3ad8be = _0x2127f7?.display !== false;
      if (!_0x471cef) {
        this._clearLazyImageDisplaySource(_0x24cc68);
        if (_0x3ad8be) {
          _0x24cc68.style.display = "none";
        }
        return;
      }
      const _0x4a6e3a = String(_0x24cc68.getAttribute?.("src") || "").trim();
      const _0x1d47dd = !!_0x4a6e3a && _0x4a6e3a !== _0x471cef && _0x24cc68.style.display !== "none";
      const _0x5f0209 = (Number(_0x24cc68._imageDisplayDecodeToken) || 0) + 1;
      _0x24cc68._imageDisplayDecodeToken = _0x5f0209;
      if (_0x1d47dd && _0x2d4019 && _0x2d4019 !== _0x471cef && _0x4a6e3a !== _0x2d4019) {
        this._cancelLazyImageDisplayClear(_0x24cc68);
        assignCanvasImageDisplaySource(_0x24cc68, _0x2d4019);
        this._applyImageElementLod(_0x24cc68, _0x21a114);
        if (_0x3ad8be) {
          _0x24cc68.style.display = "block";
        }
      }
      let _0x205e38 = false;
      const error_354f60 = () => {
        if (_0x205e38) {
          return;
        }
        if (_0x24cc68._imageDisplayDecodeToken !== _0x5f0209) {
          return;
        }
        _0x205e38 = true;
        this._cancelLazyImageDisplayClear(_0x24cc68);
        if (_0x24cc68.getAttribute?.("src") !== _0x471cef) {
          assignCanvasImageDisplaySource(_0x24cc68, _0x471cef);
        }
        this._flushPendingImageObjectUrlReleases();
        this._applyImageElementLod(_0x24cc68, _0x5eb0f9);
        if (_0x3ad8be) {
          _0x24cc68.style.display = "block";
        }
      };
      if (_0x4a6e3a === _0x471cef || !_0x1d47dd) {
        error_354f60();
        return;
      }
      this._ensureImageDisplayDecoded(_0x471cef).then(error_354f60).catch(error_354f60);
    }
    _setLazyImageDisplaySource(_0x11fb58, _0x5c674f = {}, _0x15316a = {}) {
      if (!_0x11fb58?.dataset) {
        return;
      }
      const _0x2cece2 = String(_0x5c674f?.url || "").trim();
      const _0x3c9d62 = _0x5c674f?.lod === "thumb" ? "thumb" : "full";
      if (_0x2cece2) {
        _0x11fb58.dataset.lazySrc = _0x2cece2;
      } else {
        delete _0x11fb58.dataset.lazySrc;
      }
      const _0x14a6b6 = String(_0x15316a?.previewLod?.url || "").trim();
      if (_0x14a6b6) {
        _0x11fb58.dataset.lazyPreviewSrc = _0x14a6b6;
      } else {
        delete _0x11fb58.dataset.lazyPreviewSrc;
      }
      _0x11fb58.dataset.lazyPreviewLodSrc = _0x15316a?.previewLod?.lod === "full" ? "full" : "thumb";
      const _0x1c91df = String(_0x15316a?.versionKey || "").trim();
      if (_0x1c91df) {
        _0x11fb58.dataset.lazyVersionKey = _0x1c91df;
      } else {
        delete _0x11fb58.dataset.lazyVersionKey;
      }
      _0x11fb58.dataset.lazyLodSrc = _0x3c9d62;
      this._applyImageElementLod(_0x11fb58, _0x3c9d62);
    }
    _cancelLazyImageDisplayClear(_0x4cfddd) {
      if (!_0x4cfddd?._lazyImageDisplayClearTimer) {
        return;
      }
      clearTimeout(_0x4cfddd._lazyImageDisplayClearTimer);
      _0x4cfddd._lazyImageDisplayClearTimer = null;
    }
    _loadLazyImageDisplaySource(_0x8e70c6) {
      if (!_0x8e70c6?.dataset) {
        return;
      }
      const _0x409075 = String(_0x8e70c6.dataset.lazySrc || "").trim();
      if (!_0x409075) {
        this._clearLazyImageDisplaySource(_0x8e70c6);
        return;
      }
      this._cancelLazyImageDisplayClear(_0x8e70c6);
      this._setImageElementDisplaySource(_0x8e70c6, {
        url: _0x409075,
        lod: _0x8e70c6.dataset.lazyLodSrc || "full"
      }, {
        versionKey: _0x8e70c6.dataset.lazyVersionKey || "",
        previewLod: {
          url: _0x8e70c6.dataset.lazyPreviewSrc || "",
          lod: _0x8e70c6.dataset.lazyPreviewLodSrc || "thumb"
        }
      });
    }
    _clearLazyImageDisplaySource(element_e2404e) {
      if (!element_e2404e) {
        return;
      }
      this._cancelLazyImageDisplayClear(element_e2404e);
      element_e2404e._imageDisplayDecodeToken = (Number(element_e2404e._imageDisplayDecodeToken) || 0) + 1;
      clearCanvasImageDisplayHandoff(element_e2404e);
      if (typeof element_e2404e.removeAttribute === "function") {
        element_e2404e.removeAttribute("src");
      }
      this._flushPendingImageObjectUrlReleases();
    }
    _scheduleClearLazyImageDisplaySource(_0x33eb4d, _0x8e551c = 0) {
      if (!_0x33eb4d) {
        return;
      }
      this._cancelLazyImageDisplayClear(_0x33eb4d);
      const _0x4244a5 = Math.max(0, Number(_0x8e551c) || 0);
      _0x33eb4d._lazyImageDisplayClearTimer = setTimeout(() => {
        _0x33eb4d._lazyImageDisplayClearTimer = null;
        this._clearLazyImageDisplaySource(_0x33eb4d);
      }, _0x4244a5);
    }
    _getResultImageDragOutNodeData() {
      const _0x3826cc = typeof store.getStateRaw === "function" ? store.getStateRaw() : typeof store.getState === "function" ? store.getState() : {};
      return _0x3826cc?.nodes?.[this.nodeId] || this._data || {};
    }
    _removeCurrentNodeFromSelection() {
      const _0x47729d = typeof store.getStateRaw === "function" ? store.getStateRaw() : typeof store.getState === "function" ? store.getState() : {};
      const _0x40c96c = Array.isArray(_0x47729d?.selectedNodeIds) ? _0x47729d.selectedNodeIds : [];
      if (!_0x40c96c.includes(this.nodeId)) {
        return;
      }
      store.setSelectedNodes?.(_0x40c96c.filter(_0x35ed4c => _0x35ed4c !== this.nodeId));
    }
    _bindResultImageDragOut(element_4930cf, _0x55779e = {}) {
      if (!element_4930cf) {
        return () => false;
      }
      let _0x18507a = false;
      const _0x3737e2 = () => {
        _0x18507a = true;
        setTimeout(() => {
          _0x18507a = false;
        }, 450);
      };
      const _0x38d662 = () => {
        const _0x44fdad = this._getResultImageDragOutNodeData();
        const _0x126cad = Array.isArray(_0x44fdad?.images) ? _0x44fdad.images : [];
        const imageIndex = typeof _0x55779e.getImageIndex === "function" ? _0x55779e.getImageIndex() : _0x55779e.imageIndex;
        const _0xb647f7 = Number.isFinite(Number(imageIndex)) ? Math.floor(Number(imageIndex)) : -1;
        return _0x126cad[_0xb647f7] || null;
      };
      const _0xc43bad = () => {
        const _0x3c97f2 = typeof _0x55779e.getFallbackSize === "function" ? _0x55779e.getFallbackSize() : null;
        return {
          width: Number(_0x3c97f2?.width) || Number(this.previewEl?.offsetWidth) || Number(this._data?.width) || 320,
          height: Number(_0x3c97f2?.height) || Number(this.previewEl?.offsetHeight) || Number(this._data?.height) || 320
        };
      };
      bindResultImageDragOutGesture(element_4930cf, {
        image: _0x38d662,
        isEnabled: () => {
          const _0xe33c1f = this._getResultImageDragOutNodeData();
          const isArray = !!_0xe33c1f?.isImagesExpanded && Array.isArray(_0xe33c1f.images) && _0xe33c1f.images.length > 1;
          if (!isArray) {
            return false;
          }
          if (typeof _0x55779e.isEnabled === "function") {
            return _0x55779e.isEnabled(_0xe33c1f) !== false;
          } else {
            return true;
          }
        },
        getViewport: () => {
          const _0x3cd592 = typeof store.getStateRaw === "function" ? store.getStateRaw() : typeof store.getState === "function" ? store.getState() : {};
          return _0x3cd592?.viewport || {
            x: 0,
            y: 0,
            zoom: 1
          };
        },
        getGhostSourceElement: _0x55779e.getGhostSourceElement,
        getFallbackSrc: _0x55779e.getFallbackSrc,
        getGhostSize: () => {
          const element_323462 = _0x55779e.getGhostSourceElement?.() || element_4930cf;
          if (element_323462 && typeof element_323462.getBoundingClientRect === "function") {
            const boundingClientRect = element_323462.getBoundingClientRect();
            if (boundingClientRect.width > 0 && boundingClientRect.height > 0) {
              return {
                width: boundingClientRect.width,
                height: boundingClientRect.height
              };
            }
          }
          return _0xc43bad();
        },
        getNodeFallbackSize: _0xc43bad,
        createId: () => generateId("source-image"),
        addNode: _0x46e272 => store.addNode?.(_0x46e272),
        setSelectedNodes: _0x3def84 => store.setSelectedNodes?.(_0x3def84),
        commit: commit,
        showToast: (_0x3d794d, _0x587113) => {
          if (typeof globalThis.window?.showToast === "function") {
            globalThis.window.showToast(_0x3d794d, _0x587113);
          } else if (typeof showDevToast === "function") {
            showDevToast(_0x3d794d);
          }
        },
        markClickSuppressed: _0x3737e2,
        onDragStart: () => {
          element_4930cf.classList?.add("is-result-drag-source");
        },
        onDragEnd: () => {
          element_4930cf.classList?.remove("is-result-drag-source");
        }
      });
      return () => _0x18507a;
    }
    _runVipRetryOnce(_0x5197dc) {
      let _0x2c0a95 = false;
      return () => {
        if (_0x2c0a95) {
          return;
        }
        _0x2c0a95 = true;
        this._vipSelectionRetryInProgress = true;
        try {
          _0x5197dc();
        } finally {
          this._vipSelectionRetryInProgress = false;
        }
      };
    }
    _guardVipSelection(_0x560c7a, _0x1118d6 = "", _0x19a643 = null) {
      const _0x1d8518 = String(_0x560c7a || "").trim();
      const _0x530775 = String(_0x1118d6 || "").trim();
      if (!isVipModel(_0x1d8518, _0x530775)) {
        return true;
      }
      const isModelAllowedBySubscription = window.isModelAllowedBySubscription;
      const _0x49c796 = typeof isModelAllowedBySubscription === "function" ? isModelAllowedBySubscription(_0x1d8518, _0x530775) : true;
      if (_0x49c796) {
        return true;
      }
      if (this._vipSelectionRetryInProgress) {
        return false;
      }
      if (typeof window.openSubscriptionDialog === "function") {
        window.openSubscriptionDialog({
          modelId: _0x1d8518,
          provider: _0x530775,
          onSuccess: _0x19a643
        });
      } else {
        window.showToast?.(t("aigenImage.access.vipRequired"), "warn");
      }
      return false;
    }
    mount() {
      this._data = this._normalizeLegacySeedreamModel(this._data);
      this._data = this._normalizeDreaminaNodeData(this._data, {
        syncStore: false
      });
      const element = document.createElement("div");
      element.className = "aigen-node-root aigen-image-node-root";
      if (this.isNoResult) {
        element.classList.add("no-result");
      }
      this._root = element;
      element.innerHTML = IMAGE_TOOLBAR_HTML;
      this.previewEl = document.createElement("div");
      this.previewEl.className = "img-node-preview aigen-node-preview-fill aigen-image-preview";
      this.imgEl = document.createElement("img");
      this.imgEl.draggable = false;
      this.imgEl.className = "v2-media-preview aigen-image-media";
      const element2 = document.createElement("div");
      element2.className = "img-node-placeholder aigen-media-placeholder";
      element2.innerHTML = "\n            <svg class=\"placeholder-icon-svg\" width=\"40\" height=\"40\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.2\" style=\"transition:all 0.2s;\">\n                <rect x=\"3\" y=\"3\" width=\"18\" height=\"18\" rx=\"2\"/>\n                <circle cx=\"8.5\" cy=\"8.5\" r=\"1.5\"/>\n                <polyline points=\"21 15 16 10 5 21\"/>\n            </svg>";
      this._maskOverlay = document.createElement("img");
      this._maskOverlay.className = "node-img-mask-overlay aigen-image-mask-overlay";
      this.previewEl.appendChild(this.imgEl);
      this.previewEl.appendChild(this._maskOverlay);
      this.previewEl.appendChild(element2);
      this._placeholderEl = element2;
      syncPreviewNodeLoading(this.nodeId, this.previewEl, this._getPreviewGenerateButtonLoadingOptions?.());
      element.appendChild(this.previewEl);
      const element3 = document.createElement("div");
      element3.className = "node-resizer";
      element.appendChild(element3);
      this._applyMaskPreview(this._data?.maskPreviewUrl || this._data?.maskPreview);
      this.imgEl.addEventListener("load", () => {
        if (this.imgEl?.dataset?.lodSrc === "thumb") {
          return;
        }
        const _0xd9f1c0 = Number(this.imgEl?.naturalWidth || 0);
        const _0x3e2bd4 = Number(this.imgEl?.naturalHeight || 0);
        if (!(_0xd9f1c0 > 0) || !(_0x3e2bd4 > 0)) {
          return;
        }
        const _0x3cf9d4 = store.getState().nodes?.[this.nodeId];
        if (!_0x3cf9d4) {
          return;
        }
        const _0x4519ff = {};
        if (Number(_0x3cf9d4.imageWidth || 0) !== _0xd9f1c0) {
          _0x4519ff.imageWidth = _0xd9f1c0;
        }
        if (Number(_0x3cf9d4.imageHeight || 0) !== _0x3e2bd4) {
          _0x4519ff.imageHeight = _0x3e2bd4;
        }
        if (isRunningHubAiAppManifest(getModelManifest(_0x3cf9d4?.model))) {
          Object.assign(_0x4519ff, buildRhAiAppResultDisplayPatch({
            nodeData: _0x3cf9d4,
            mediaWidth: _0xd9f1c0,
            mediaHeight: _0x3e2bd4,
            mediaKey: getRhAiAppImageResultMediaKey(_0x3cf9d4),
            shortSide: getAIGenerationNodeSize().width
          }));
        }
        if (Object.keys(_0x4519ff).length > 0) {
          store.updateNodeData(this.nodeId, _0x4519ff);
        }
      });
      if (this._rendererMediaDeferred !== true) {
        this._loadAndDisplayImage();
      }
      const _0x4f8b = () => {
        if (this._rendererMediaDeferred === true) {
          return;
        }
        const _0x3f34bc = Array.isArray(this._data?.images) ? this._data.images : [];
        if (_0x3f34bc.length > 1) {
          this._loadAndDisplayImage({
            force: true
          });
        }
      };
      if (typeof requestAnimationFrame === "function") {
        requestAnimationFrame(_0x4f8b);
      } else {
        setTimeout(_0x4f8b, 0);
      }
      const _0x4a1b13 = () => Array.isArray(this._data?.images) && this._data.images.length > 1;
      const _0x414e9c = () => !_0x4a1b13() && (isCanvasLowZoomActive() || this.imgEl?.dataset?.lodSrc === "thumb");
      const _0x1d1b2e = () => {
        if (!_0x414e9c()) {
          return;
        }
        this._loadAndDisplayImage({
          force: true
        });
      };
      const _0x5d2fc5 = (_0x43564d = 0) => {
        if (this._lowZoomHoverRefreshTimer) {
          clearTimeout(this._lowZoomHoverRefreshTimer);
          this._lowZoomHoverRefreshTimer = null;
        }
        if (_0x43564d > 0) {
          this._lowZoomHoverRefreshTimer = setTimeout(() => {
            this._lowZoomHoverRefreshTimer = null;
            if (_0x414e9c()) {
              setNodeMediaLodHoverPromoted(this._root, true);
            }
            _0x1d1b2e();
          }, _0x43564d);
          return;
        }
        setNodeMediaLodHoverPromoted(this._root, false);
        _0x1d1b2e();
      };
      element.addEventListener("pointerenter", () => _0x5d2fc5(AIGEN_IMAGE_LOD_HOVER_REFRESH_DELAY_MS));
      element.addEventListener("pointerleave", () => _0x5d2fc5(0));
      this.imgEl.addEventListener("dblclick", async event_56e619 => {
        event_56e619.stopPropagation();
        await openNodeImagePreview(this._data, {
          currentSrc: this.imgEl.currentSrc || this.imgEl.src || ""
        });
      });
      const element4 = document.createElement("div");
      element4.className = "text-prompt-panel";
      element4.addEventListener("pointerdown", event_5e6fee => {
        event_5e6fee.stopPropagation();
      });
      this._promptPanel = element4;
      element.addEventListener("v2-node:free-angle", event_479190 => {
        event_479190.stopPropagation();
        this._switchToFreeAngle();
      });
      element4.addEventListener("dblclick", event => {
        if (!event.target.closest(".prompt-textarea")) {
          event.preventDefault();
          event.stopPropagation();
        }
      });
      this.refBarEl = document.createElement("div");
      this.refBarEl.className = "node-ref-bar";
      this.refBarEl.innerHTML = createPromptAttachmentButtonHTML({
        stroke: "var(--white-90)"
      });
      element4.appendChild(this.refBarEl);
      this.refBarEl.addEventListener("click", event => {
        const _0x3d5027 = event.target.closest(".prompt-attachment-btn");
        if (!_0x3d5027) {
          return;
        }
        if (event._pickConnectHandled) {
          return;
        }
        event.stopPropagation();
        event.preventDefault();
        const pickConnectMode = store.getState().pickConnectMode;
        if (pickConnectMode && pickConnectMode.active && pickConnectMode.sourceNodeId === this.nodeId) {
          store.setPickConnectMode({
            active: false
          });
        } else {
          store.setPickConnectMode({
            active: true,
            sourceNodeId: this.nodeId,
            handleDirection: "left"
          });
        }
      });
      this.refBarEl.addEventListener("pointerdown", event_477042 => {
        const _0x5a64f = event_477042.target.closest(".prompt-attachment-btn");
        if (_0x5a64f) {
          event_477042.stopPropagation();
        }
      });
      this._unbindRefThumbHoverPreview = bindRefThumbHoverPreview(this.refBarEl);
      this._refUploadInput = document.createElement("input");
      this._refUploadInput.type = "file";
      this._refUploadInput.accept = "image/*";
      this._refUploadInput.style.display = "none";
      element4.appendChild(this._refUploadInput);
      this._refUploadInput.addEventListener("change", async _0x1e20d7 => {
        const _0x2e5b2c = _0x1e20d7.target.files?.[0];
        if (!_0x2e5b2c) {
          return;
        }
        try {
          await this._handleReferenceUploadFile(_0x2e5b2c);
        } catch (error_226dba) {
          window.showToast?.(error_226dba?.message || t("aigenImage.upload.failedRetry"), "error");
        } finally {
          this._pendingRefSlot = "";
          this._refUploadInput.value = "";
        }
      });
      this.refBarEl.addEventListener("click", event => {
        if (handleRefThumbDeleteClick(this, event)) {
          return;
        }
        const _0x39cb91 = event.target.closest(".ref-upload-delete");
        if (_0x39cb91) {
          event.stopPropagation();
          event.preventDefault();
          store.updateNodeData(this.nodeId, buildImageInputGateClearPatch(getImageNodeInputGate(this._data?.model)));
          return;
        }
        const _0x1f296a = event.target.closest(".ref-upload-slot");
        if (_0x1f296a) {
          event.stopPropagation();
          event.preventDefault();
          const _0x5108a9 = store.getState().nodes?.[this.nodeId];
          const _0x515ad0 = String(getImageNodeInputGate(_0x5108a9?.model).kind || "") === "image";
          const isRhPersonReplaceWorkflowModel2 = isRhPersonReplaceWorkflowModel(_0x5108a9?.model);
          const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(_0x5108a9 || {});
          const _0x20c1a9 = String(_0x1f296a.dataset.refSlot || _0x1f296a.dataset.slot || "").trim();
          const _0x516f2b = !!_0x20c1a9 && fixedInputSlotConfigFromManifest?.visibleSlots?.includes(_0x20c1a9) && fixedInputSlotConfigFromManifest?.slotKindById?.[_0x20c1a9] === "image";
          if (_0x515ad0 || isRhPersonReplaceWorkflowModel2 || _0x516f2b) {
            this._pendingRefSlot = _0x20c1a9;
            this._refUploadInput?.click();
          }
        }
      });
      this.refBarEl.addEventListener("pointerdown", event_2eb431 => {
        if (event_2eb431.target.closest(".ref-thumb-wrap, .ref-upload-slot, .ref-upload-delete, .ref-thumb-delete")) {
          event_2eb431.stopPropagation();
        }
      });
      const element5 = document.createElement("div");
      element5.className = "prompt-input-wrapper";
      element5.classList.add("is-resizable");
      this._promptInputWrap = element5;
      this.promptEl = document.createElement("div");
      this.promptEl.className = "prompt-textarea custom-textarea";
      this.promptEl.contentEditable = "true";
      this.promptEl.spellcheck = false;
      this._syncPromptPlaceholder(this._data);
      document.documentElement.classList.add("node-prompt-styles-ready");
      this._flushPromptHtmlCommit = () => flushPromptHtmlCommit(this);
      this.promptEl.addEventListener("input", _0x4775fd => {
        schedulePromptHtmlCommit(this);
        this._checkAtTrigger(_0x4775fd);
        checkSlashTrigger(_0x4775fd, {
          promptEl: this.promptEl,
          nodeType: this._data.type,
          nodeId: this.nodeId,
          onGenerate: (_0x2ea092, _0x1a7cef) => this._onGenerate(_0x2ea092, _0x1a7cef)
        });
        if (shouldSkipPromptTriggerForBulkInput(_0x4775fd)) {
          return;
        }
        _syncEdgesOrderFromPills(this);
        this._updateSubmitButtonState();
      });
      this.promptEl.addEventListener("blur", () => {
        flushPromptHtmlCommit(this);
      });
      this.promptEl.addEventListener("mouseover", _0x31d89f => {
        _handlePillHover(_0x31d89f, this);
      });
      this.promptEl.addEventListener("mouseout", _0x4e378e => {
        _handlePillOut(_0x4e378e, this);
      });
      this.promptEl.addEventListener("keydown", event_6a834b => {
        if (handlePromptSelectAll(this, event_6a834b)) {
          return;
        }
        if (_handleMentionMenuKeyboard(event_6a834b)) {
          return;
        }
        if (handleSlashKeyboardNavigation(event_6a834b)) {
          return;
        }
        if (shouldSubmitPromptByKeyboard(event_6a834b)) {
          event_6a834b.preventDefault();
          flushPromptHtmlCommit(this);
          this.btnEl?.click();
          return;
        }
        _handlePillKeyboard(this, event_6a834b);
      });
      this.promptEl.addEventListener("paste", _0x58236d => {
        handlePromptPaste(this, _0x58236d);
      });
      element5.appendChild(this.promptEl);
      this._syncPromptBoxSizeFromData(this._data);
      this._setupPromptBoxResize();
      if (this._data.prompt) {
        this.promptEl.innerHTML = sanitizePromptHtml(this._data.prompt);
        _rehydratePromptPills(this);
      }
      this._syncPromptInputVisibility(this._data);
      element4.appendChild(element5);
      if (isImageFreeAngleOnlyModel(this._data?.model)) {
        const _0x5c710c = {
          model: DEFAULT_IMAGE_NODE_MODEL,
          provider: DEFAULT_IMAGE_NODE_PROVIDER
        };
        this._data = {
          ...this._data,
          ..._0x5c710c
        };
        store.updateNodeData(this.nodeId, _0x5c710c);
      }
      attachGenerationNodePromptTools(this, {
        panel: element4,
        kind: "image",
        getKey: () => this._data?.model,
        getLabel: () => getDisplayModelName(this._data?.model)
      });
      attachNodePromptExpansion(this, {
        panel: element4
      });
      this._modelProviderProfileControl?.remove?.();
      this._modelProviderProfileControl = createModelProviderProfileControl({
        panel: element4,
        getNodeData: () => _0x416d2a().nodes?.[this.nodeId] || this._data || {},
        onChange: _0x4f4d21 => store.updateNodeData(this.nodeId, _0x4f4d21)
      });
      const element6 = document.createElement("div");
      element6.className = "prompt-panel-footer";
      this.footerEl = element6;
      const dreaminaImageModel = normalizeDreaminaImageModel(this._data.model || DEFAULT_IMAGE_NODE_MODEL, this._data?.provider);
      const customAiAppNodeManifest = resolveCustomAiAppNodeManifest({
        ...this._data,
        model: dreaminaImageModel
      });
      const isCustomAiAppManifest2 = isCustomAiAppManifest(customAiAppNodeManifest);
      const _0x37fee0 = isCustomAiAppManifest2;
      const isRhQwenImageEditModel2 = isRhQwenImageEditModel(dreaminaImageModel);
      const _0x2ede84 = this._data?.generationParams && typeof this._data.generationParams === "object" && !Array.isArray(this._data.generationParams) ? this._data.generationParams : {};
      const imageSize = _0x2ede84.imageSize;
      const nanoBananaSelectionFromModel = getNanoBananaSelectionFromModel(dreaminaImageModel, imageSize || "2K", this._data?.provider) || null;
      const _0xec96da = this._getUiSchemaRenderNodeData(this._data);
      const _0x2295a8 = renderModelUiSchemaControls(dreaminaImageModel, _0xec96da, {
        placement: "mode",
        variant: "pillMenu"
      });
      const _0x5c6166 = renderModelUiSchemaControls(dreaminaImageModel, _0xec96da, {
        placement: "resolution",
        variant: "resolutionPill"
      });
      const _0x143a9f = renderModelUiSchemaControls(dreaminaImageModel, _0xec96da, {
        placement: "advanced",
        variant: "advancedRow"
      });
      const _0x1eeb03 = renderModelUiSchemaControls(dreaminaImageModel, _0xec96da, {
        placement: "instance",
        variant: "instanceToggle"
      });
      const _0x34a830 = renderModelUiSchemaControls(dreaminaImageModel, _0xec96da, {
        placement: "batch",
        variant: "pillMenu"
      });
      const _0x5b7da8 = Boolean(_0x143a9f.trim());
      element6.innerHTML = "\n          <div class=\"img-model-pills\">\n            <div class=\"img-model-wrap\" style=\"position:relative;\">\n              <button type=\"button\" class=\"img-pill-btn img-model-btn-trigger\">\n                " + renderImageModelTriggerIconHTML({
        model: dreaminaImageModel,
        provider: this._data?.provider
      }) + "\n                <span class=\"img-model-label\">" + getDisplayModelName(dreaminaImageModel) + "</span>\n              </button>\n              <span class=\"img-model-menu-lazy-anchor\" data-lazy-model-menu=\"image\"></span>\n            </div>\n            <div class=\"ui-schema-placement ui-schema-mode-slot\" style=\"" + (_0x2295a8 ? "" : "display:none;") + "\">\n              " + _0x2295a8 + "\n            </div>\n            <div class=\"ui-schema-placement ui-schema-resolution-slot\" style=\"" + (_0x5c6166 ? "" : "display:none;") + "\">\n              " + _0x5c6166 + "\n            </div>\n          </div>\n          <div class=\"prompt-actions\">\n            <div class=\"rh-adv-wrap\" style=\"position:relative;" + (_0x5b7da8 && !isCustomAiAppManifest2 ? "" : "display:none;") + "\">\n              <button type=\"button\" class=\"img-pill-btn rh-adv-btn advanced-settings-icon-button\" data-tooltip=\"" + escapeHtmlAttr(t("aigenImage.controls.advancedSettings")) + "\" aria-label=\"" + escapeHtmlAttr(t("aigenImage.controls.advancedSettings")) + "\" aria-expanded=\"false\">" + ADVANCED_SETTINGS_TUNE_ICON_MARKUP + "</button>\n            </div>\n            <div class=\"ui-schema-placement ui-schema-batch-slot\" style=\"" + (_0x34a830 ? "" : "display:none;") + "\">\n              " + _0x34a830 + "\n            </div>\n            <div class=\"ui-schema-placement ui-schema-instance-slot\" style=\"" + (_0x1eeb03 ? "" : "display:none;") + "\">\n              " + _0x1eeb03 + "\n            </div>\n            <button type=\"button\" class=\"prompt-submit debug-wrench-btn\" title=\"" + t("aigenImage.controls.debugApiParams") + "\">\n              " + DEBUG_WRENCH_ICON_HTML + "\n            </button>\n            <button type=\"button\" class=\"prompt-submit img-gen-btn\" title=\"" + t("aigenImage.controls.generate") + "\">\n              <svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"19\" x2=\"12\" y2=\"5\"/><polyline points=\"5 12 12 5 19 12\"/></svg>\n            </button>\n          </div>";
      element6.insertAdjacentHTML("beforeend", "\n            <div class=\"rh-adv-panel" + (_0x37fee0 && _0x5b7da8 ? " show " + RH_AI_APP_PERSISTENT_ADVANCED_CLASS : "") + "\">\n              " + _0x143a9f + "\n            </div>\n      ");
      const element_4a8d80 = element6.querySelector(".rh-adv-panel");
      this.rhAdvPanelEl = element_4a8d80;
      this.modelWrap = element6.querySelector(".img-model-wrap");
      this.rhAdvWrap = element6.querySelector(".rh-adv-wrap");
      this.uiSchemaModeSlot = element6.querySelector(".ui-schema-mode-slot");
      this.uiSchemaResolutionSlot = element6.querySelector(".ui-schema-resolution-slot");
      this.uiSchemaInstanceSlot = element6.querySelector(".ui-schema-instance-slot");
      this.uiSchemaBatchSlot = element6.querySelector(".ui-schema-batch-slot");
      this.btnEl = element6.querySelector(".img-gen-btn");
      const _0x26e396 = element6.querySelector(".debug-wrench-btn");
      this._syncImageLocale = () => {
        const _0x5859ae = t("aigenImage.controls.advancedSettings");
        const _0x5e08a4 = element6.querySelector(".rh-adv-btn");
        _0x5e08a4?.setAttribute("data-tooltip", _0x5859ae);
        _0x5e08a4?.setAttribute("aria-label", _0x5859ae);
        _0x26e396?.setAttribute("title", t("aigenImage.controls.debugApiParams"));
        this.btnEl?.setAttribute("title", t("aigenImage.controls.generate"));
        this._syncPromptPlaceholder?.(this._data);
        this._lastRefHTML = "";
        this._renderRefBar?.();
        this._updateSubmitButtonState?.();
      };
      this._unbindImageLocaleChange?.();
      this._unbindImageLocaleChange = onLocaleChange(() => this._syncImageLocale?.());
      this._syncImageLocale();
      this._uiSchemaCleanup?.();
      this._uiSchemaCleanup = bindModelUiSchemaControls(element6, {
        nodeId: this.nodeId,
        nodeData: this._data,
        store: store,
        buildPatch: (_0x4b0f95, _0x2e8c30, _0x14fc3c) => {
          if (_0x2e8c30 !== "aspectRatio") {
            return {};
          }
          return this._buildSchemaAspectRatioDisplayPatch(_0x4b0f95, _0x14fc3c, {
            forceManualDisplaySize: true
          });
        },
        afterCommit: (_0x1eddbf, _0x743b53, _0x47833e, _0x200e6a = {}) => {
          if (_0x1eddbf === "aspectRatio") {
            this._applySchemaAspectRatioResizeAnimation(_0x200e6a.latest, _0x200e6a.patch);
          }
        },
        decorateNodeData: _0x35f268 => this._getUiSchemaRenderNodeData(_0x35f268)
      });
      this._uiSchemaModel = dreaminaImageModel;
      this._applyModelParamVisibility();
      _0x26e396?.addEventListener("click", event_2d10c6 => {
        event_2d10c6.stopPropagation();
        if (globalThis.window?.DEV_MODE !== true) {
          return;
        }
        flushPromptHtmlCommit(this);
        openDebugRequestWindow({
          prepare: async () => {
            const _0xf797c = await this._buildPayload();
            if (!_0xf797c) {
              throw new Error("请先填写提示词或连接参考素材。");
            }
            try {
              return buildFinalApiDebugPreview(await api.buildGenerateImageRequest(_0xf797c));
            } finally {
              releasePayloadObjectUrlLease(_0xf797c);
            }
          }
        });
      });
      const _0x5770c8 = element6.querySelector(".img-model-btn-trigger");
      let _0x260dab = null;
      const _0x239d96 = element6.querySelector(".img-model-label");
      const _0x35cc64 = element6.querySelector(".rh-res-popup");
      const element_3767a7 = element6.querySelector(".rh-adv-btn");
      const _0x23adb4 = () => {
        element6.querySelectorAll(".ui-schema-floating-menu").forEach(element_2b4886 => element_2b4886.classList.remove("show"));
        element6.querySelectorAll(".ui-schema-popup").forEach(_0x1855d0 => {
          _0x1855d0.style.display = "none";
        });
      };
      const _0x377663 = () => _0x260dab && _0x260dab.isConnected ? _0x260dab : null;
      const _0x2da6dd = ({
        keepModelMenu = false
      } = {}) => {
        if (!keepModelMenu) {
          _0x377663()?.classList.remove("show");
        }
        if (_0x35cc64) {
          _0x35cc64.style.display = "none";
        }
        if (element_4a8d80 && !element_4a8d80.classList.contains(RH_AI_APP_PERSISTENT_ADVANCED_CLASS)) {
          element_4a8d80.classList.remove("show");
          element_3767a7?.setAttribute("aria-expanded", "false");
        }
      };
      const _0x438d2e = _0x4a2494 => _0x4a2494 && typeof _0x4a2494 === "object" && !Array.isArray(_0x4a2494) ? {
        ..._0x4a2494
      } : {};
      const _0x3c6061 = (_0x7b44e2, _0x1c1383, _0x4fa7dd, _0x247725 = {}) => {
        const _0xac8f0f = String(_0x7b44e2?.model || "").trim();
        const _0x1d986f = String(_0x1c1383 || "").trim();
        const _0x2966fd = _0x438d2e(_0x7b44e2?.generationParamsByModel);
        if (_0xac8f0f) {
          _0x2966fd[_0xac8f0f] = _0x438d2e(_0x7b44e2?.generationParams);
        }
        const _0x3ae0b1 = Object.prototype.hasOwnProperty.call(_0x247725, "generationParams");
        const _0x29d338 = _0x3ae0b1 ? _0x438d2e(_0x247725.generationParams) : {};
        const _0x5dfd0b = _0x1d986f ? _0x2966fd[_0x1d986f] : undefined;
        const modelUiSchemaDefaultParams = buildModelUiSchemaDefaultParams(_0x1d986f);
        const modelManifest = getModelManifest(_0x1d986f);
        const set = new Set((modelManifest?.uiSchema?.fields || []).map(_0x50aecd => String(_0x50aecd?.id || "").trim()));
        const _0x32a38e = {};
        ["imageSize", "aspectRatio", "mode", "batchSize"].forEach(_0x5ad31b => {
          if (set.has(_0x5ad31b) && Object.prototype.hasOwnProperty.call(_0x247725, _0x5ad31b)) {
            _0x32a38e[_0x5ad31b] = _0x247725[_0x5ad31b];
          }
        });
        const _0x5d22db = {
          ...modelUiSchemaDefaultParams,
          ..._0x438d2e(_0x5dfd0b),
          ...(_0x3ae0b1 ? _0x29d338 : {}),
          ..._0x32a38e
        };
        const _0x42ec5d = sanitizeModelUiSchemaParams(_0x1d986f, Object.fromEntries(Object.entries(_0x5d22db).filter(([_0x1c4465]) => set.has(_0x1c4465))));
        const {
          generationParams: generationParams,
          ..._0x5deb68
        } = _0x247725;
        const _0x34c50e = {
          ..._0x5deb68
        };
        set.forEach(_0x1e9588 => {
          delete _0x34c50e[_0x1e9588];
        });
        const modelProviderProfileSelectionPatch = buildModelProviderProfileSelectionPatch(_0x7b44e2, _0x1d986f, _0x247725?.providerProfileId);
        const generationModelSelectionDisplayPatch = buildGenerationModelSelectionDisplayPatch({
          store: store,
          nodeId: this.nodeId,
          nodeData: _0x7b44e2,
          fallbackNodeData: this._data,
          modelId: _0x1d986f,
          generationParams: _0x42ec5d,
          minSide: getAIGenerationNodeSize().width,
          getRefKindByNodeType: getRefKindByNodeType,
          resultMediaElement: this.imgEl
        });
        return {
          ..._0x34c50e,
          ...modelProviderProfileSelectionPatch,
          model: _0x1d986f,
          provider: _0x4fa7dd,
          generationParams: _0x42ec5d,
          generationParamsByModel: _0x2966fd,
          ...generationModelSelectionDisplayPatch
        };
      };
      const _0x300bb3 = {
        listenConfigChanges: false,
        getProviderProfileId: () => {
          const _data = _0x416d2a().nodes?.[this.nodeId] || this._data || {};
          return _data.providerProfileId || _data.rhProviderProfileId || "";
        }
      };
      const _0x232a22 = _0x265121 => {
        this._modelCredentialMenuCleanup?.();
        this._modelCredentialMenuCleanup = bindModelCredentialMenu(_0x265121, _0x300bb3);
        bindImageModelMenuGroups({
          modelMenu: _0x265121,
          modelTrigger: _0x5770c8,
          modelLabel: _0x239d96,
          nodeId: this.nodeId,
          store: store,
          fallbackNodeData: this._data,
          buildModelPatch: _0x3c6061,
          workflowSelectionPolicy: {
            onDisabled: () => window.showToast?.(t("aigenImage.modelMenu.unavailable", {
              model: t("aigenImage.modelMenu.personReplaceV3.title")
            }), "warn"),
            beforeSelect: ({
              item: _0x2aba4f,
              model: _0x3f5559,
              provider: _0x2f71eb
            }) => {
              const _0x2ed797 = this._runVipRetryOnce(() => _0x2aba4f.click());
              return this._guardVipSelection(_0x3f5559, _0x2f71eb, _0x2ed797);
            }
          },
          afterSelect: ({
            latestNode: _0x12deb0,
            patch: _0x2b2e50
          }) => this._applySchemaAspectRatioResizeAnimation(_0x12deb0, _0x2b2e50)
        });
      };
      const _0x51f9df = () => {
        const _0x21e1bf = _0x377663();
        if (_0x21e1bf) {
          return _0x21e1bf;
        }
        if (!this.modelWrap) {
          return null;
        }
        const _data = _0x416d2a().nodes?.[this.nodeId] || this._data || {};
        const dreaminaImageModel2 = normalizeDreaminaImageModel(_data.model || DEFAULT_IMAGE_NODE_MODEL, _data.provider);
        const _0x2f86c2 = _data?.generationParams && typeof _data.generationParams === "object" && !Array.isArray(_data.generationParams) ? _data.generationParams : {};
        const nanoBananaSelectionFromModel2 = getNanoBananaSelectionFromModel(dreaminaImageModel2, _0x2f86c2.imageSize || "2K", _data?.provider) || null;
        const element7 = document.createElement("template");
        element7.innerHTML = buildImageModelMenuHTML({
          activeModel: dreaminaImageModel2,
          nanoSelection: nanoBananaSelectionFromModel2
        }).trim();
        const firstElementChild = element7.content.firstElementChild;
        if (!firstElementChild) {
          return null;
        }
        const _0x5df5fc = this.modelWrap.querySelector("[data-lazy-model-menu='image']");
        if (_0x5df5fc) {
          _0x5df5fc.replaceWith(firstElementChild);
        } else {
          this.modelWrap.appendChild(firstElementChild);
        }
        _0x260dab = firstElementChild;
        _0x232a22(firstElementChild);
        return firstElementChild;
      };
      const _0x52b466 = () => {
        const _0x443c5e = _0x51f9df();
        if (_0x443c5e) {
          syncModelCredentialMenu(_0x443c5e, _0x300bb3);
        }
        return _0x443c5e;
      };
      const _0x3a2b53 = bindNodeModelMenuPrewarm({
        trigger: _0x5770c8,
        prepare: _0x52b466
      });
      this._refreshModelRegistryUi = () => {
        this._modelCredentialMenuCleanup?.();
        this._modelCredentialMenuCleanup = null;
        _0x377663()?.remove();
        _0x260dab = null;
        const _data = _0x416d2a().nodes?.[this.nodeId] || this._data || {};
        const element7 = document.createElement("template");
        element7.innerHTML = renderImageModelTriggerIconHTML({
          model: _data.model || DEFAULT_IMAGE_NODE_MODEL,
          provider: _data.provider
        }).trim();
        const firstElementChild = element7.content.firstElementChild;
        const firstElementChild2 = _0x5770c8?.firstElementChild;
        if (firstElementChild && firstElementChild2) {
          firstElementChild2.replaceWith(firstElementChild);
        }
        if (this.modelWrap && !this.modelWrap.querySelector("[data-lazy-model-menu='image']")) {
          const element8 = document.createElement("span");
          element8.className = "img-model-menu-lazy-anchor";
          element8.dataset.lazyModelMenu = "image";
          this.modelWrap.appendChild(element8);
        }
        this._updateSubmitButtonState?.();
        return true;
      };
      _0x5770c8?.addEventListener("click", event_5723e2 => {
        event_5723e2.stopPropagation();
        const now = _0x3a2b53.prepareNow();
        if (!now) {
          return;
        }
        const _0x37fcad = !now.classList.contains("show");
        closeNodeFooterMenus(element6, now);
        _0x2da6dd({
          keepModelMenu: true
        });
        _0x23adb4();
        now.classList.toggle("show", _0x37fcad);
        if (_0x37fcad && typeof activateMenuKeyboard === "function") {
          activateMenuKeyboard(now);
        }
      });
      if (element_3767a7 && element_4a8d80) {
        element_3767a7.addEventListener("click", event_f132e2 => {
          event_f132e2.stopPropagation();
          const _0xde00f9 = element_4a8d80.classList.toggle("show");
          element_3767a7.setAttribute("aria-expanded", String(_0xde00f9));
          _0x377663()?.classList.remove("show");
          if (_0x35cc64) {
            _0x35cc64.style.display = "none";
          }
          _0x23adb4();
        });
        element_4a8d80.addEventListener("click", event_633748 => event_633748.stopPropagation());
      }
      this.btnEl.addEventListener("click", () => {
        flushPromptHtmlCommit(this);
        this._handleGenerateOrCancel();
      });
      this._footerControllerCleanup?.();
      const _0x58beb7 = bindNodeFooterController(element6, {
        onDocumentClick: () => {
          _0x377663()?.classList.remove("show");
          if (_0x35cc64) {
            _0x35cc64.style.display = "none";
          }
          _0x23adb4();
        }
      });
      const _0x223d3b = () => {
        _0x3a2b53.destroy();
        _0x58beb7();
      };
      this._footerControllerCleanup = bindGenerationNodeCredentialLifecycle(this, _0x223d3b);
      element6.appendChild(document.createTextNode(""));
      element4.appendChild(element6);
      element.appendChild(element4);
      if (this._rendererMediaDeferred === true) {
        this._renderRefBarPendingWhenVisible = true;
      } else {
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
          if (!_0x416d2a().nodes?.[this.nodeId]) {
            return;
          }
          _rehydratePromptPills(this);
          if (this._rendererMediaDeferred === true) {
            this._renderRefBarPendingWhenVisible = true;
            return;
          }
          this._renderRefBar();
          this._updateSubmitButtonState();
        });
      });
      const imageNodeRootClass = getImageNodeRootClass(this._data?.model);
      if (imageNodeRootClass) {
        element.classList.add(imageNodeRootClass);
      }
      if (isRhPersonReplaceWorkflowModel(this._data?.model)) {
        element.classList.add("rh-person-replace-v3-node");
      }
      const _0x54d609 = element.querySelector(".node-floating-toolbar");
      bindImageToolbarEvents(_0x54d609, this.nodeId);
      this._qualityBtns = element ? Array.from(element.querySelectorAll(".img-rp-quality-item")) : [];
      const element_3286df = this.refBarEl?.querySelector(".prompt-attachment-btn");
      this._attachBtnIcon = element_3286df ? element_3286df.querySelector(".btn-icon") : null;
      if (element3) {
        element3.addEventListener("pointerdown", event_67e404 => {
          const _0xca0afa = store.getStateRaw().ui?.imageVideoNodeResizeEnabled === true;
          const _0x50c3f8 = document.getElementById("v2-wrap")?.classList.contains("v2-media-node-resize-enabled");
          if (!_0xca0afa || !_0x50c3f8) {
            return;
          }
          if (event_67e404.button !== 0) {
            return;
          }
          event_67e404.preventDefault();
          event_67e404.stopPropagation();
          startNodeResizePreview({
            event: event_67e404,
            nodeId: this.nodeId,
            getNode: () => store.getStateRaw().nodes?.[this.nodeId] || this._data,
            getViewport: () => store.getStateRaw().viewport,
            resolveSize: ({
              startWidth: _0x425053,
              startHeight: _0x431e14,
              dx: _0x1d7e40,
              dy: _0x244dcb
            }) => {
              const _0x3ed1b7 = _0x425053 / _0x431e14;
              const _0x58a27b = Math.max(_0x1d7e40 / _0x425053, _0x244dcb / _0x431e14);
              const _0x38222a = Math.max(AI_IMAGE_MIN_SIZE / _0x425053, AI_IMAGE_MIN_SIZE / _0x431e14);
              const _0x407400 = Math.max(_0x38222a, 1 + _0x58a27b);
              const _0x30bcbb = Math.max(AI_IMAGE_MIN_SIZE, Math.round(_0x425053 * _0x407400));
              const _0xdaaa99 = Math.max(AI_IMAGE_MIN_SIZE, Math.round(_0x30bcbb / _0x3ed1b7));
              return {
                width: _0x30bcbb,
                height: _0xdaaa99
              };
            },
            buildFinalPatch: ({
              startNode: _0x30e32c,
              startSize: _0x585d57,
              finalSize: _0x424c02
            }) => {
              const _0x3f9ff2 = {};
              if (_0x30e32c?.needsAutoResize) {
                _0x3f9ff2.needsAutoResize = false;
              }
              const _0x395e58 = Math.round(Number(_0x585d57?.width) || 0) !== Math.round(Number(_0x424c02?.width) || 0) || Math.round(Number(_0x585d57?.height) || 0) !== Math.round(Number(_0x424c02?.height) || 0);
              if (_0x395e58) {
                _0x3f9ff2[GENERATION_MANUAL_DISPLAY_SIZE_FIELD] = true;
              }
              return _0x3f9ff2;
            },
            applyPatch: _0x140a46 => store.updateNodeData(this.nodeId, _0x140a46),
            commit: commit
          });
        });
      }
      this._updateSubmitButtonState();
      queueMicrotask(() => {
        if (_0x416d2a().nodes?.[this.nodeId]) {
          this.resumeGeneration?.();
        }
      });
      return element;
    }
    hydrateDeferredMedia() {
      if (this._rendererMediaDeferred !== true) {
        return;
      }
      this._rendererMediaDeferred = false;
      this._loadAndDisplayImage({
        force: true
      });
      this._applyMaskPreview(this._data?.maskPreviewUrl || this._data?.maskPreview);
      this._renderRefBarPendingWhenVisible = false;
      this._renderRefBar?.();
    }
    async _switchToFreeAngle() {
      if (!this._promptPanel) {
        return;
      }
      if (ImageFreeAngleController.active && ImageFreeAngleController.nodeId === this.nodeId) {
        ImageFreeAngleController._exit();
        return;
      }
      if (window.v2FocusOnNodeAtZoomPercent) {
        window.v2FocusOnNodeAtZoomPercent(this.nodeId, 60);
      }
      const _0xdd1911 = this._root.querySelector(".act-multiangle");
      await ImageFreeAngleController.render(this.nodeId, this._promptPanel, () => this._switchToPrompt(), () => this._onGenerate(), _0xdd1911);
    }
    _switchToPrompt() {
      if (!this._promptPanel) {
        return;
      }
      this._promptPanel.innerHTML = "";
      const _0x176bf8 = this.modelWrap?.closest(".prompt-panel-footer");
      const _0x5a3b54 = this.promptEl?.closest(".prompt-input-wrapper");
      if (this.refBarEl) {
        this._promptPanel.appendChild(this.refBarEl);
      }
      if (_0x5a3b54) {
        this._promptPanel.appendChild(_0x5a3b54);
      }
      if (_0x176bf8) {
        this._promptPanel.appendChild(_0x176bf8);
      }
      this._renderRefBar();
      this._generationNodeHelpTip?.sync();
      this._modelProviderProfileControl?.sync();
    }
    _updateSubmitButtonState() {
      if (!this.btnEl) {
        return;
      }
      if (this._generationSubmitInFlight === true) {
        setGenerateButtonLoadingUi(this.btnEl, {
          title: t("aigenImage.task.submitting"),
          disabled: true,
          ariaLabel: t("aigenImage.task.submitting")
        });
        return;
      }
      const _0xfcf703 = _0x416d2a() || {};
      const nodes = _0xfcf703?.nodes || {};
      const _data = nodes?.[this.nodeId] || this._data || {};
      const _0x188052 = typeof store.getIncomingEdges === "function" ? store.getIncomingEdges(this.nodeId) : [];
      const promptTextWithTextRefs = resolvePromptTextWithTextRefs({
        promptEl: this.promptEl,
        inEdges: _0x188052,
        nodes: nodes
      });
      const _0x100d5a = this._isRunninghubWorkflowModel(_data?.model, _data?.provider);
      const imageNodeInputGate = getImageNodeInputGate(_data?.model);
      const _0x280d22 = String(imageNodeInputGate.kind || "") === "image";
      const customAiAppNodeManifest = resolveCustomAiAppNodeManifest(_data);
      const modelManifest = customAiAppNodeManifest || getModelManifest(_data?.model);
      const shouldAllowEmptyCustomAiAppInputs2 = shouldAllowEmptyCustomAiAppInputs(modelManifest);
      const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(_data, {
        manifest: modelManifest
      });
      const submitButtonInputRecords = collectSubmitButtonInputRecords({
        latestNode: _data,
        nodes: nodes,
        inEdges: _0x188052,
        imageInputGate: imageNodeInputGate
      });
      const _0x6a9544 = countManifestInputRecords(submitButtonInputRecords);
      const fixedSlotOccupancy = buildFixedSlotOccupancy({
        fixedInputConfig: fixedInputSlotConfigFromManifest,
        inputRecords: submitButtonInputRecords
      });
      const _0x6b8354 = shouldAllowEmptyCustomAiAppInputs2 ? null : getMissingManifestInputRequirement({
        inputSlots: modelManifest?.inputSlots,
        fixedInputConfig: fixedInputSlotConfigFromManifest,
        inputCounts: _0x6a9544,
        occupiedFixedSlots: fixedSlotOccupancy
      });
      const _0x4ffce9 = Object.values(_0x6a9544).some(_0x1791d4 => Number(_0x1791d4) > 0);
      const shouldUseImageWorkflowBusyButton2 = shouldUseImageWorkflowBusyButton(_data?.model);
      const generationButtonMode = resolveGenerationButtonMode(_data, {
        cancellable: _0x100d5a,
        cancelInFlight: this._rhCancelInFlight === true
      });
      if (generationButtonMode.busy) {
        if (_0x100d5a) {
          setGenerateButtonCancellableUi(this.btnEl, {
            title: t("aigenImage.controls.cancelTaskTooltip"),
            tooltip: t("aigenImage.controls.cancelTaskTooltip"),
            ariaLabel: t("aigenImage.controls.cancelGenerate"),
            busy: shouldUseImageWorkflowBusyButton2
          });
        } else {
          setGenerateButtonLoadingUi(this.btnEl, {
            title: t("aigenImage.controls.generate"),
            disabled: true,
            ariaLabel: t("aigenImage.controls.generate")
          });
        }
        this.btnEl.disabled = generationButtonMode.disabled;
        this.btnEl.style.cursor = generationButtonMode.cursor;
        return;
      }
      resetGenerateButtonIdleUi(this.btnEl, t("aigenImage.controls.generate"));
      resetModelCredentialButtonState(this.btnEl);
      const _0x3c3758 = () => applyModelCredentialButtonState(this.btnEl, {
        modelId: _data?.model,
        provider: _data?.provider,
        providerProfileId: _data?.providerProfileId || _data?.rhProviderProfileId
      });
      if (_0x100d5a) {
        if (_0x6b8354) {
          this.btnEl.disabled = true;
          this.btnEl.style.cursor = "var(--unavailable-cursor)";
          return;
        }
        if (_0x280d22) {
          const _0x214e90 = !!getImageInputGateUploadedUrl(_data, imageNodeInputGate);
          const _0x13b79c = _0x188052.some(_0x547c47 => getRefKindByNodeType(nodes[_0x547c47.sourceId]?.type || "") === "image");
          const _0x3a9dd2 = _0x214e90 || _0x13b79c;
          this.btnEl.disabled = !_0x3a9dd2;
          this.btnEl.style.cursor = _0x3a9dd2 ? "" : "var(--unavailable-cursor)";
          if (_0x3a9dd2) {
            _0x3c3758();
          }
          return;
        }
        this.btnEl.disabled = false;
        this.btnEl.style.cursor = "";
        _0x3c3758();
        return;
      }
      const response_412306 = evaluateGenerationPromptBoundary({
        model: _data?.model,
        provider: _data?.provider,
        promptText: promptTextWithTextRefs,
        hasInput: _0x4ffce9
      });
      this.btnEl.disabled = !response_412306.ok;
      this.btnEl.style.cursor = response_412306.ok ? "" : "var(--unavailable-cursor)";
      if (response_412306.ok) {
        _0x3c3758();
      }
    }
    _hydrateStoredThumbsInBackground(_0x468e58, _0x57b2b3) {
      return hydrateStoredImageThumbsInBackground(this, _0x468e58, _0x57b2b3, getImage);
    }
    async _loadAndDisplayImage(_0x316b44 = {}) {
      if (this._rendererMediaDeferred === true && _0x316b44?.force !== true) {
        return;
      }
      const _0x539e4c = (Number(this._imageDisplayLoadToken) || 0) + 1;
      this._imageDisplayLoadToken = _0x539e4c;
      const _0x2845fe = () => this._imageDisplayLoadToken !== _0x539e4c;
      const _0x43cce6 = _0x316b44?.force === true;
      const images = this._data.images || [];
      if (images.length === 0 && (this._data.imageUrl || this._data.localPath || this._data.thumbUrl || this._data.thumbId)) {
        images.push({
          imageUrl: this._data.imageUrl,
          sourceUrl: this._data.sourceUrl,
          thumbUrl: this._data.thumbUrl,
          sourceId: this._data.sourceId,
          thumbId: this._data.thumbId,
          localPath: this._data.localPath,
          originalLocalPath: this._data.originalLocalPath,
          displayLocalPath: this._data.displayLocalPath,
          thumbLocalPath: this._data.thumbLocalPath
        });
      }
      const _0x25b55f = String(this._data.rhStatusMessage || "").trim() || (String(this._data.jobStatus || "").toLowerCase() === "error" ? getTaskMessage(this._data) : "");
      const rhStatusCode = this._data.rhStatusCode;
      if (_0x25b55f && images.length === 0) {
        this.imgEl.style.display = "none";
        delete this.imgEl.dataset.lodSrc;
        clearCanvasImageDisplayHandoff(this.imgEl);
        this.imgEl.src = "";
        if (this._placeholderEl) {
          this._placeholderEl.style.display = "none";
        }
        if (this._multiImagesContainer) {
          this._multiImagesContainer.querySelectorAll?.("img").forEach(_0x3367c5 => clearCanvasImageDisplayHandoff(_0x3367c5));
          this._multiImagesContainer.remove();
          this._multiImagesContainer = null;
        }
        this._flushPendingImageObjectUrlReleases();
        clearMultiResultStackClasses({
          previewEl: this.previewEl,
          stackWrap: this._multiStackWrap
        });
        this._multiStackWrap = null;
        this._multiBackdropWrap = null;
        this._multiBackplateKeyStr = "";
        if (!this._statusOverlayEl) {
          this._statusOverlayEl = document.createElement("div");
          Object.assign(this._statusOverlayEl.style, {
            position: "absolute",
            inset: "0",
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            pointerEvents: "none"
          });
          this.previewEl.appendChild(this._statusOverlayEl);
        }
        this._statusOverlayEl.innerHTML = "";
        this._statusOverlayEl.appendChild(this._createStatusCard(_0x25b55f, rhStatusCode));
        return;
      }
      if (this._statusOverlayEl) {
        this._statusOverlayEl.remove();
        this._statusOverlayEl = null;
      }
      const isImagesExpanded = this._data.isImagesExpanded || false;
      let mainImageIndex = this._data.mainImageIndex || 0;
      if (mainImageIndex >= images.length) {
        mainImageIndex = 0;
      }
      const multiResultBackplateItems = buildMultiResultBackplateItems({
        imageCount: images.length,
        mainIndex: mainImageIndex
      });
      const _0x47d50c = images.map((_0x39e3bf, _0x1789d5) => buildCanvasImageResultIdentityKey(_0x39e3bf, this._data, _0x1789d5)).join(",");
      const _0x3ff57b = images.map((_0x569d2e, _0x585fb6) => buildCanvasImageResultIdentityKey(_0x569d2e, this._data, _0x585fb6));
      const _0x89761d = _0x47d50c !== this._lastImagesKeyStr;
      const _0x378430 = mainImageIndex !== this._lastMainIdx;
      const _0x577532 = isImagesExpanded !== this._lastIsExpanded;
      const _0x2ff2a0 = this._shouldUseLowZoomThumbnail() ? "thumb" : "full";
      const _0x37cfff = _0x2ff2a0 !== this._lastImageLodMode;
      const shouldRefreshMultiResultStackDom2 = shouldRefreshMultiResultStackDom({
        imageCount: images.length,
        previewEl: this.previewEl,
        containerEl: this._multiImagesContainer,
        stackWrap: this._multiStackWrap,
        backdropWrap: this._multiBackdropWrap,
        backplateItems: multiResultBackplateItems
      });
      if (!_0x43cce6 && !_0x89761d && !_0x378430 && !_0x577532 && !_0x37cfff && !shouldRefreshMultiResultStackDom2) {
        return;
      }
      this._lastImagesKeyStr = _0x47d50c;
      this._lastMainIdx = mainImageIndex;
      this._lastIsExpanded = isImagesExpanded;
      this._lastImageLodMode = _0x2ff2a0;
      if (this._currentSourceId !== this._data.sourceId || this._currentLocalPath !== pickCanvasImageLocalPath(this._data)) {
        if (this._cachedSourceUrl && this._cachedSourceUrl.startsWith("blob:")) {
          this._queueImageObjectUrlRelease(this._cachedSourceUrl);
        }
        this._cachedSourceUrl = null;
        this._currentSourceId = this._data.sourceId;
        this._currentLocalPath = pickCanvasImageLocalPath(this._data);
      }
      if (images.length === 0) {
        this.imgEl.style.display = "none";
        delete this.imgEl.dataset.lodSrc;
        clearCanvasImageDisplayHandoff(this.imgEl);
        this.imgEl.src = "";
        if (this._placeholderEl) {
          this._placeholderEl.style.display = "flex";
        }
        if (this._multiImagesContainer) {
          this._multiImagesContainer.querySelectorAll?.("img").forEach(_0x44ecb7 => clearCanvasImageDisplayHandoff(_0x44ecb7));
          this._multiImagesContainer.remove();
          this._multiImagesContainer = null;
        }
        this._flushPendingImageObjectUrlReleases();
        clearMultiResultStackClasses({
          previewEl: this.previewEl,
          stackWrap: this._multiStackWrap
        });
        this._multiStackWrap = null;
        this._multiBackdropWrap = null;
        this._multiBackplateKeyStr = "";
        return;
      }
      if (_0x47d50c !== this._resolvedUrlsKey || !this._resolvedMainUrls || !this._resolvedAuxUrls) {
        const set = new Set(images.map(_0x1c852f => _0x1c852f.thumbId).filter(Boolean));
        for (const [_0xf26ebc, _0x340134] of this._thumbObjectUrls.entries()) {
          if (!set.has(_0xf26ebc)) {
            if (_0x340134 && String(_0x340134).startsWith("blob:")) {
              this._queueImageObjectUrlRelease(_0x340134);
            }
            this._thumbObjectUrls.delete(_0xf26ebc);
          }
        }
        const _0x5b652f = [];
        const _0x4f634d = [];
        const _0x5633d6 = [];
        for (const _0x583516 of images) {
          const _0x18e3b4 = toLocalPathUrl(pickCanvasImageLocalPath(_0x583516));
          const _0x44ddfa = toLocalPathUrl(pickCanvasThumbLocalPath(_0x583516));
          const _0x2d4819 = [_0x583516.imageUrl, _0x583516.sourceUrl, _0x583516.thumbUrl].map(_0x59a77e => toLocalPathUrl(_0x59a77e)).find(Boolean) || "";
          const _0x5ab6ce = _0x583516.thumbId ? this._thumbObjectUrls.get(_0x583516.thumbId) || "" : "";
          const _0xc29f45 = _0x18e3b4 || _0x2d4819 || _0x5ab6ce;
          const _0x5cf255 = _0x44ddfa || _0xc29f45 || _0x2d4819 || _0x5ab6ce;
          if (_0x583516.thumbId && !_0x5ab6ce) {
            _0x5633d6.push(_0x583516.thumbId);
          }
          _0x5b652f.push(_0xc29f45);
          _0x4f634d.push(_0x5cf255);
        }
        if (_0x2845fe()) {
          return;
        }
        this._resolvedUrlsKey = _0x47d50c;
        this._resolvedMainUrls = _0x5b652f;
        this._resolvedAuxUrls = _0x4f634d;
        this._hydrateStoredThumbsInBackground(_0x5633d6, _0x47d50c);
      }
      const _resolvedMainUrls = this._resolvedMainUrls || [];
      const _resolvedAuxUrls = this._resolvedAuxUrls || _resolvedMainUrls;
      if (this._placeholderEl) {
        const _0x54fc8d = [..._resolvedMainUrls, ..._resolvedAuxUrls].some(Boolean);
        const _0x1dadf6 = images.some(_0x12550c => Boolean(_0x12550c?.error));
        this._placeholderEl.style.display = _0x54fc8d || _0x1dadf6 ? "none" : "flex";
      }
      if (images.length === 1) {
        if (this._multiImagesContainer) {
          this._multiImagesContainer.querySelectorAll?.("img").forEach(_0x1ebdcc => clearCanvasImageDisplayHandoff(_0x1ebdcc));
          this._multiImagesContainer.remove();
          this._multiImagesContainer = null;
          this._flushPendingImageObjectUrlReleases();
        }
        clearMultiResultStackClasses({
          previewEl: this.previewEl,
          stackWrap: this._multiStackWrap
        });
        this._multiStackWrap = null;
        this._multiBackdropWrap = null;
        this._multiBackplateKeyStr = "";
        const _0x3d26d9 = images[0];
        if (_0x3d26d9.error) {
          this.imgEl.style.display = "none";
          delete this.imgEl.dataset.lodSrc;
          clearCanvasImageDisplayHandoff(this.imgEl);
          this.imgEl.src = "";
          this._flushPendingImageObjectUrlReleases();
          this._multiImagesContainer = document.createElement("div");
          Object.assign(this._multiImagesContainer.style, {
            position: "absolute",
            inset: "0",
            display: "flex",
            alignItems: "center",
            justifyContent: "center"
          });
          this._multiImagesContainer.appendChild(this._createErrorCard(_0x3d26d9.error));
          this.previewEl.appendChild(this._multiImagesContainer);
        } else {
          const _0x12b73e = this._pickImageDisplayUrl(_resolvedMainUrls[0], _resolvedAuxUrls[0], {
            lowZoomThumbnail: true
          });
          const _0x495ef6 = this._pickImageDisplayUrl(_resolvedMainUrls[0], _resolvedAuxUrls[0]);
          this._setImageElementDisplaySource(this.imgEl, _0x495ef6, {
            versionKey: _0x3ff57b[0],
            previewLod: _0x12b73e
          });
        }
        return;
      }
      this.imgEl.style.display = "none";
      this._root?.style.setProperty("overflow", "visible");
      const _0x280eb7 = this._pickImageDisplayUrl(_resolvedMainUrls[mainImageIndex], _resolvedAuxUrls[mainImageIndex]);
      this._setImageElementDisplaySource(this.imgEl, _0x280eb7, {
        display: false,
        versionKey: _0x3ff57b[mainImageIndex]
      });
      if (!this._multiImagesContainer) {
        this._multiImagesContainer = document.createElement("div");
        this._multiImagesContainer.className = "multi-images-container";
        this._multiImagesContainer.style.width = "100%";
        this._multiImagesContainer.style.height = "100%";
        this._multiImagesContainer.style.position = "absolute";
        this._multiImagesContainer.style.top = "0";
        this._multiImagesContainer.style.left = "0";
        this.previewEl.appendChild(this._multiImagesContainer);
      }
      this._multiImagesContainer.style.width = "100%";
      this._multiImagesContainer.style.height = "100%";
      this._multiImagesContainer.style.display = "block";
      const _0x1631db = images.length;
      const _0x5eeb9e = AIGEN_IMAGE_MULTI_STACK_MOTION_DURATION_MS;
      let _0x5e236a = () => {};
      const multiResultBackplateKey = getMultiResultBackplateKey(multiResultBackplateItems);
      const multiResultBackplateIdentityKey = getMultiResultBackplateIdentityKey(multiResultBackplateItems);
      const width = this._data.width || this._root.clientWidth || 320;
      const height = this._data.height || this._root.clientHeight || Math.round(width * 9 / 16);
      const _0x115e48 = (_0x887566, _0xfa2a51 = {}) => {
        const immediateDisplayLod = _0xfa2a51?.immediateDisplayLod;
        for (let _0x4d8803 = 0; _0x4d8803 < _0x1631db; _0x4d8803 += 1) {
          const _0x35d435 = _0x4d8803 === _0x887566;
          const _0x2c5af4 = this._multiLayerEls[_0x4d8803];
          const _0x28a4de = this._multiErrorEls[_0x4d8803];
          if (_0x2c5af4) {
            if (_0x35d435) {
              if (immediateDisplayLod?.url) {
                this._setImageElementDisplaySource(_0x2c5af4, immediateDisplayLod, {
                  display: true,
                  versionKey: _0x3ff57b[_0x4d8803]
                });
              }
              this._loadLazyImageDisplaySource(_0x2c5af4);
            } else {
              this._scheduleClearLazyImageDisplaySource(_0x2c5af4, AIGEN_IMAGE_HIDDEN_SOURCE_CLEAR_DELAY_MS);
            }
            _0x2c5af4.style.display = _0x35d435 ? "block" : "none";
            _0x2c5af4.style.pointerEvents = _0x35d435 ? "" : "none";
            if (_0x35d435) {
              _0x2c5af4.style.transform = "rotate(0deg) scale(1)";
              _0x2c5af4.style.opacity = "1";
              _0x2c5af4.style.zIndex = _0x1631db + 1;
              _0x2c5af4.style.boxShadow = "0 4px 12px var(--black-40)";
            }
          }
          if (_0x28a4de) {
            _0x28a4de.style.display = _0x35d435 ? "flex" : "none";
            _0x28a4de.style.zIndex = _0x35d435 ? _0x1631db + 1 : _0x4d8803;
          }
        }
        this._lastMainIdx = _0x887566;
      };
      const _0xa8721c = _0x15d7f3 => {
        if (!_0x15d7f3?._multiBackplateMediaHideTimer) {
          return;
        }
        clearTimeout(_0x15d7f3._multiBackplateMediaHideTimer);
        _0x15d7f3._multiBackplateMediaHideTimer = null;
      };
      const _0x333c4d = (_0x18911b, _0x36edb0 = {}) => {
        if (!_0x18911b) {
          return false;
        }
        const _0x191c2b = Number(_0x18911b.consumedImageIndex);
        const _0x55df44 = Number(_0x18911b.replacementImageIndex);
        if (!Number.isFinite(_0x191c2b) || !Number.isFinite(_0x55df44)) {
          return false;
        }
        const element_3cfc04 = this._multiBackplateEls?.[_0x191c2b];
        if (!element_3cfc04) {
          return false;
        }
        if (element_3cfc04._multiBackplateRetargetMediaTimer) {
          clearTimeout(element_3cfc04._multiBackplateRetargetMediaTimer);
          element_3cfc04._multiBackplateRetargetMediaTimer = null;
        }
        this._multiBackplateEls[_0x191c2b] = null;
        this._multiBackplateEls[_0x55df44] = element_3cfc04;
        element_3cfc04.dataset.imageIndex = String(_0x55df44);
        const _0x5c6656 = () => {
          const _0x7a2b31 = images[_0x55df44];
          const _0x588db5 = element_3cfc04.querySelector(".multi-stack-backplate-media");
          if (_0x7a2b31?.error) {
            if (_0x588db5) {
              _0xa8721c(_0x588db5);
              this._clearLazyImageDisplaySource(_0x588db5);
              _0x588db5.remove?.();
            }
            return;
          }
          const _0x12c841 = this._pickImageDisplayUrl(_resolvedMainUrls[_0x55df44], _resolvedAuxUrls[_0x55df44], {
            lowZoomThumbnail: false
          });
          const _0x353378 = _0x588db5 || (() => {
            const element = document.createElement("img");
            element.className = "multi-stack-backplate-media";
            element.decoding = "async";
            element.draggable = false;
            element.addEventListener("dragstart", event_3786e0 => event_3786e0.preventDefault());
            element_3cfc04.appendChild(element);
            return element;
          })();
          _0xa8721c(_0x353378);
          this._setLazyImageDisplaySource(_0x353378, _0x12c841, {
            versionKey: _0x3ff57b[_0x55df44]
          });
          this._clearLazyImageDisplaySource(_0x353378);
          _0x353378.style.opacity = "0";
          _0x353378.style.transform = "scale(1.02)";
        };
        const _0x1129f7 = Math.max(0, Number(_0x36edb0?.deferMediaSwitchMs) || 0);
        if (_0x1129f7 > 0 && element_3cfc04.classList?.contains("is-expanded-card")) {
          element_3cfc04._multiBackplateRetargetMediaTimer = setTimeout(() => {
            element_3cfc04._multiBackplateRetargetMediaTimer = null;
            _0x5c6656();
          }, _0x1129f7);
          return true;
        }
        _0x5c6656();
        return true;
      };
      const _0xec8173 = _0x23b68d => {
        const _0xaf79d1 = store.getState().nodes[this.nodeId];
        const images2 = _0xaf79d1.images || [];
        if (images2.length === 0) {
          return;
        }
        const _0x2d2010 = images2[_0x23b68d] ? _0x23b68d : 0;
        const _0x237a1e = images2[_0x2d2010] || images2[0];
        const _0x4c9df4 = this._multiBackplateEls?.[_0x2d2010];
        const _0xd06d3b = _0x4c9df4?.querySelector(".multi-stack-backplate-media");
        const _0x5872e4 = _0xd06d3b ? {
          url: _0xd06d3b.currentSrc || _0xd06d3b.src || _0xd06d3b.dataset?.lazySrc || "",
          lod: _0xd06d3b.dataset?.lazyLodSrc || "full"
        } : null;
        const multiResultMainSwap = resolveMultiResultMainSwap({
          imageCount: images2.length,
          previousMainIndex: mainImageIndex,
          nextMainIndex: _0x2d2010
        });
        _0x115e48(_0x2d2010, {
          immediateDisplayLod: _0x5872e4
        });
        if (_0x333c4d(multiResultMainSwap, {
          deferMediaSwitchMs: _0x5eeb9e + AIGEN_IMAGE_BACKPLATE_MEDIA_HIDE_CLEAR_DELAY_MS + 40
        })) {
          const multiResultBackplateItems2 = buildMultiResultBackplateItems({
            imageCount: images2.length,
            mainIndex: _0x2d2010
          });
          this._multiBackplateKeyStr = getMultiResultBackplateKey(multiResultBackplateItems2);
        }
        syncMultiResultStackClasses({
          previewEl: this.previewEl,
          stackWrap: this._multiStackWrap,
          isActive: _0x1631db > 1,
          isExpanded: false
        });
        _0x345af8(this._multiToggleBtn, false);
        _0x5e236a(false);
        setTimeout(() => {
          store.updateNodeData(this.nodeId, {
            mainImageIndex: _0x2d2010,
            isImagesExpanded: false,
            imageUrl: _0x237a1e.imageUrl,
            sourceUrl: _0x237a1e.sourceUrl,
            thumbUrl: _0x237a1e.thumbUrl,
            sourceId: _0x237a1e.sourceId,
            thumbId: _0x237a1e.thumbId,
            ...buildImageNodeStorageFields(_0x237a1e)
          });
        }, _0x5eeb9e);
      };
      const _0x345af8 = (_0xda7e18, _0x1b4ec3) => {
        if (!_0xda7e18) {
          return;
        }
        const _0x2bfb86 = {
          bg: "var(--black-45)",
          color: "var(--white-90)",
          border: "1px solid var(--white-15)"
        };
        const _0xec908e = {
          bg: "var(--black-70)",
          color: "var(--white-80)",
          border: "1px solid transparent"
        };
        const _0x44e90d = _0x1b4ec3 ? _0xec908e : _0x2bfb86;
        _0xda7e18.innerHTML = _0x1b4ec3 ? "<span>" + t("aigenImage.result.imageCount", {
          count: _0x1631db
        }) + "</span><svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"9 18 15 12 9 6\"></polyline></svg>" : "<span>" + t("aigenImage.result.imageCount", {
          count: _0x1631db
        }) + "</span><svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><polyline points=\"6 9 12 15 18 9\"></polyline></svg>";
        _0xda7e18.style.background = _0x44e90d.bg;
        _0xda7e18.style.color = _0x44e90d.color;
        _0xda7e18.style.border = _0x44e90d.border;
      };
      const multiResultBackplateCount = getMultiResultBackplateCount(_0x1631db);
      const _0x401984 = this._multiStackWrap?.parentNode === this._multiImagesContainer;
      const _0x4486f8 = Number(this._multiBackdropWrap?.children?.length) || 0;
      const multiResultBackplateDomIdentityKey = getMultiResultBackplateDomIdentityKey(this._multiBackdropWrap);
      const _0x5945a8 = _0x89761d || _0x378430 || !_0x401984 || _0x4486f8 !== multiResultBackplateCount || multiResultBackplateDomIdentityKey !== multiResultBackplateIdentityKey || this._multiBackplateKeyStr !== multiResultBackplateKey;
      if (_0x5945a8) {
        this._multiImagesContainer.querySelectorAll?.("img").forEach(_0x3a2ed1 => clearCanvasImageDisplayHandoff(_0x3a2ed1));
        this._multiImagesContainer.innerHTML = "";
        this._flushPendingImageObjectUrlReleases();
        this._multiLayerEls = [];
        this._multiErrorEls = [];
        this._multiBackplateEls = [];
        this._multiToggleBtn = null;
        this._multiBackdropWrap = null;
        this._multiStackCardsLaidOut = false;
        this._multiStackWrap = document.createElement("div");
        this._multiStackWrap.className = MULTI_RESULT_STACK_WRAP_CLASS;
        Object.assign(this._multiStackWrap.style, {
          position: "relative",
          width: "100%",
          height: "100%"
        });
        this._multiBackdropWrap = createMultiResultBackplates(document, _0x1631db, {
          items: multiResultBackplateItems
        });
        if (this._multiBackdropWrap) {
          this._multiStackWrap.appendChild(this._multiBackdropWrap);
          this._multiBackdropWrap.querySelectorAll("." + MULTI_RESULT_BACKPLATE_CLASS).forEach(element_4ec966 => {
            const _0x4ba860 = Number(element_4ec966.dataset?.imageIndex);
            if (!Number.isFinite(_0x4ba860)) {
              return;
            }
            this._multiBackplateEls[_0x4ba860] = element_4ec966;
            const _0x4e3761 = this._pickImageDisplayUrl(_resolvedMainUrls[_0x4ba860], _resolvedAuxUrls[_0x4ba860], {
              lowZoomThumbnail: false
            });
            const _0x54338f = images[_0x4ba860];
            if (!_0x54338f?.error) {
              const element = document.createElement("img");
              element.className = "multi-stack-backplate-media";
              this._setLazyImageDisplaySource(element, _0x4e3761, {
                versionKey: _0x3ff57b[_0x4ba860]
              });
              element.decoding = "async";
              element.draggable = false;
              element.addEventListener("dragstart", event_5e7b6a => event_5e7b6a.preventDefault());
              element_4ec966.appendChild(element);
            }
            const _0x34a8e8 = this._bindResultImageDragOut(element_4ec966, {
              imageIndex: _0x4ba860,
              getImageIndex: () => Number(element_4ec966.dataset?.imageIndex),
              getGhostSourceElement: () => element_4ec966.querySelector("img") || element_4ec966,
              getFallbackSrc: () => {
                const _0x396fbf = Number(element_4ec966.dataset?.imageIndex);
                const _0x482e3b = this._pickImageDisplayUrl(_resolvedMainUrls[_0x396fbf], _resolvedAuxUrls[_0x396fbf], {
                  lowZoomThumbnail: false
                });
                return element_4ec966.querySelector("img")?.currentSrc || element_4ec966.querySelector("img")?.src || _0x482e3b.url || "";
              },
              getFallbackSize: () => ({
                width: this.previewEl?.offsetWidth || this._data?.width || 320,
                height: this.previewEl?.offsetHeight || this._data?.height || 320
              })
            });
            element_4ec966.addEventListener("pointerdown", event_724559 => {
              const _0x183a25 = store.getState().nodes[this.nodeId];
              if (_0x183a25?.isImagesExpanded) {
                event_724559.stopPropagation();
              }
            });
            element_4ec966.addEventListener("click", event_18ea00 => {
              if (_0x34a8e8()) {
                event_18ea00.preventDefault();
                event_18ea00.stopPropagation();
                return;
              }
              const _0x1e1dfd = store.getState().nodes[this.nodeId];
              if (!_0x1e1dfd?.isImagesExpanded) {
                return;
              }
              event_18ea00.stopPropagation();
              const _0xd2299a = Number(element_4ec966.dataset?.imageIndex);
              _0xec8173(_0xd2299a);
            });
          });
        }
        this._multiBackplateKeyStr = multiResultBackplateKey;
        for (let _0x5f40e5 = _0x1631db - 1; _0x5f40e5 >= 0; _0x5f40e5--) {
          const element = document.createElement("img");
          const _0x2cae9f = this._pickImageDisplayUrl(_resolvedMainUrls[_0x5f40e5], _resolvedAuxUrls[_0x5f40e5]);
          this._setLazyImageDisplaySource(element, _0x2cae9f, {
            versionKey: _0x3ff57b[_0x5f40e5],
            previewLod: this._pickImageDisplayUrl(_resolvedMainUrls[_0x5f40e5], _resolvedAuxUrls[_0x5f40e5], {
              lowZoomThumbnail: true
            })
          });
          this._applyImageElementLod(element, _0x2cae9f.lod);
          element.decoding = "async";
          element.draggable = false;
          element.addEventListener("dragstart", event_2b1aee => event_2b1aee.preventDefault());
          element.style.position = "absolute";
          element.style.top = "0";
          element.style.left = "0";
          element.style.width = "100%";
          element.style.height = "100%";
          element.style.objectFit = "contain";
          element.style.borderRadius = "18px";
          element.style.transition = "all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1)";
          element.style.transformOrigin = "top left";
          element.classList.add("v2-media-preview");
          const _0x5559af = this._bindResultImageDragOut(element, {
            imageIndex: _0x5f40e5,
            isEnabled: _0x22ea9e => shouldEnableMultiResultLayerDragOut({
              isImagesExpanded: _0x22ea9e?.isImagesExpanded,
              imageCount: _0x22ea9e?.images?.length,
              imageIndex: _0x5f40e5,
              mainImageIndex: _0x22ea9e?.mainImageIndex
            }),
            getGhostSourceElement: () => element,
            getFallbackSrc: () => element.currentSrc || element.src || "",
            getFallbackSize: () => ({
              width: this.previewEl?.offsetWidth || this._data?.width || 320,
              height: this.previewEl?.offsetHeight || this._data?.height || 320
            })
          });
          element.addEventListener("click", event_24ed01 => {
            if (_0x5559af()) {
              event_24ed01.preventDefault();
              event_24ed01.stopPropagation();
              return;
            }
            const _0x420934 = store.getState().nodes[this.nodeId];
            if (_0x420934.isImagesExpanded) {
              event_24ed01.stopPropagation();
              _0xec8173(this._lastMainIdx || 0);
            }
          });
          element.addEventListener("dblclick", async event_274749 => {
            event_274749.stopPropagation();
            const _lastMainIdx = this._lastMainIdx || 0;
            const _0x34fed4 = store.getState().nodes[this.nodeId];
            const images2 = _0x34fed4.images || [];
            const _0x59e652 = images2[_lastMainIdx] || images2[0];
            await openNodeImagePreview(_0x59e652, {
              currentSrc: element.currentSrc || element.src || ""
            });
          });
          if (images[_0x5f40e5].error) {
            const _0x335595 = this._createErrorCard(images[_0x5f40e5].error);
            _0x335595.style.position = "absolute";
            _0x335595.style.inset = "0";
            this._multiErrorEls[_0x5f40e5] = _0x335595;
            this._multiStackWrap.appendChild(_0x335595);
          } else {
            this._multiLayerEls[_0x5f40e5] = element;
            this._multiStackWrap.appendChild(element);
          }
        }
        this._multiToggleBtn = document.createElement("div");
        this._multiToggleBtn.className = "multi-toggle-btn";
        Object.assign(this._multiToggleBtn.style, {
          position: "absolute",
          top: "8px",
          right: "8px",
          zIndex: 1005,
          padding: "6px 12px",
          borderRadius: "6px",
          display: "flex",
          alignItems: "center",
          gap: "6px",
          cursor: "pointer",
          userSelect: "none",
          fontSize: "15px",
          fontWeight: "500",
          backdropFilter: "blur(4px)",
          transition: "all 0.2s cubic-bezier(0.25, 0.8, 0.25, 1)"
        });
        this._multiToggleBtn.addEventListener("pointerdown", event_1363bf => {
          if (event_1363bf.button !== 0) {
            return;
          }
          event_1363bf.preventDefault();
          event_1363bf.stopPropagation();
          const _0x1aa59e = store.getState().nodes[this.nodeId];
          const _0x477cc9 = !!_0x1aa59e.isImagesExpanded;
          if (_0x477cc9) {
            _0xec8173(_0x1aa59e.mainImageIndex ?? this._lastMainIdx ?? 0);
          } else {
            this._removeCurrentNodeFromSelection();
            store.updateNodeData(this.nodeId, {
              isImagesExpanded: true
            });
          }
        });
        this._multiToggleBtn.addEventListener("mouseenter", () => _0x345af8(this._multiToggleBtn, true));
        this._multiToggleBtn.addEventListener("mouseleave", () => {
          const _0x3971ea = store.getState().nodes[this.nodeId];
          _0x345af8(this._multiToggleBtn, !!_0x3971ea.isImagesExpanded);
        });
        this._multiToggleBtn.addEventListener("click", event_230e13 => {
          event_230e13.preventDefault();
          event_230e13.stopPropagation();
        });
        this._multiStackWrap.appendChild(this._multiToggleBtn);
        this._multiImagesContainer.appendChild(this._multiStackWrap);
      }
      syncMultiResultStackClasses({
        previewEl: this.previewEl,
        stackWrap: this._multiStackWrap,
        isActive: _0x1631db > 1,
        isExpanded: isImagesExpanded
      });
      _0x345af8(this._multiToggleBtn, isImagesExpanded);
      for (let _0x184e6d = 0; _0x184e6d < _0x1631db; _0x184e6d++) {
        const _0x5aa777 = _0x184e6d === mainImageIndex;
        const _0x37b094 = this._multiLayerEls[_0x184e6d];
        const _0x243b28 = this._multiErrorEls[_0x184e6d];
        if (_0x37b094) {
          const _0x233681 = this._pickImageDisplayUrl(_resolvedMainUrls[_0x184e6d], _resolvedAuxUrls[_0x184e6d]);
          this._setLazyImageDisplaySource(_0x37b094, _0x233681, {
            versionKey: _0x3ff57b[_0x184e6d],
            previewLod: this._pickImageDisplayUrl(_resolvedMainUrls[_0x184e6d], _resolvedAuxUrls[_0x184e6d], {
              lowZoomThumbnail: true
            })
          });
          this._applyImageElementLod(_0x37b094, _0x233681.lod);
          if (_0x5aa777) {
            this._loadLazyImageDisplaySource(_0x37b094);
          } else {
            this._scheduleClearLazyImageDisplaySource(_0x37b094, AIGEN_IMAGE_HIDDEN_SOURCE_CLEAR_DELAY_MS);
          }
          _0x37b094.style.display = _0x5aa777 ? "block" : "none";
          _0x37b094.style.pointerEvents = _0x5aa777 ? "" : "none";
          if (_0x5aa777) {
            _0x37b094.style.transform = "rotate(0deg) scale(1)";
            _0x37b094.style.opacity = "1";
            _0x37b094.style.zIndex = _0x1631db + 1;
            _0x37b094.style.boxShadow = "0 4px 12px var(--black-40)";
          }
        }
        if (_0x243b28) {
          _0x243b28.style.display = _0x5aa777 ? "flex" : "none";
          _0x243b28.style.zIndex = _0x5aa777 ? _0x1631db + 1 : _0x184e6d;
        }
      }
      const offsetWidth = this.previewEl.offsetWidth || width;
      const offsetHeight = this.previewEl.offsetHeight || height;
      const _0xe45732 = 12;
      const _0x453d2 = 38;
      const _0x2e2f29 = 18;
      const _0x198f7a = Math.max(1, offsetWidth - _0x453d2 - 4);
      const _0x24e702 = Math.max(1, offsetHeight - _0x2e2f29 * 2);
      const _0x2db073 = (_0x154b36, _0x31737e) => {
        const float = Number.parseFloat(_0x154b36);
        if (Number.isFinite(float)) {
          return float;
        } else {
          return _0x31737e;
        }
      };
      const _0x252ed5 = _0x45580f => "translate(" + _0x45580f.x + "px, " + _0x45580f.y + "px) rotate(" + _0x45580f.rotate + "deg) scale(" + _0x45580f.scale + ")";
      const _0x1a3d6c = "all 0.46s cubic-bezier(0.175, 0.885, 0.32, 1.27), filter 0.4s ease-out";
      const _0x50babe = (_0x3082f3, node) => {
        Object.assign(_0x3082f3.style, {
          top: node.top + "px",
          left: node.left + "px",
          width: node.width + "px",
          height: node.height + "px",
          opacity: String(node.opacity),
          pointerEvents: node.pointerEvents,
          zIndex: String(node.zIndex),
          borderRadius: node.borderRadius,
          transform: node.transform,
          filter: node.filter,
          transformOrigin: node.transformOrigin
        });
      };
      const _0x17f173 = ({
        plate: element_4642eb,
        fromFrame: _0x3be10b,
        toFrame: _0x51e8d9
      }) => {
        if (!element_4642eb) {
          return;
        }
        element_4642eb.style.transition = "none";
        _0x50babe(element_4642eb, _0x3be10b);
        element_4642eb.getBoundingClientRect?.();
        requestAnimationFrame(() => {
          element_4642eb.style.transition = _0x1a3d6c;
          _0x50babe(element_4642eb, _0x51e8d9);
        });
      };
      const _0x4287de = () => {
        return buildMultiResultExpandedSlotMap({
          imageCount: _0x1631db,
          mainIndex: mainImageIndex,
          previewWidth: offsetWidth,
          previewHeight: offsetHeight,
          gap: _0xe45732
        });
      };
      _0x5e236a = _0x285333 => {
        const _0x1a3929 = _0x4287de();
        const _0x330008 = this._multiBackdropWrap?.querySelectorAll?.("." + MULTI_RESULT_BACKPLATE_CLASS);
        _0x330008?.forEach(element_2d73cb => {
          const _0x1bab53 = Number(element_2d73cb.dataset?.imageIndex);
          const _0x2f45e9 = Math.max(1, Number(element_2d73cb.dataset?.stackIndex) || 1);
          const multiResultCollapsedFrame = buildMultiResultCollapsedFrame(_0x2f45e9);
          const _0x3ab917 = _0x1a3929.get(_0x1bab53);
          const _0x165729 = !!_0x285333 && !!_0x3ab917;
          const _0x4c317d = element_2d73cb.querySelector(".multi-stack-backplate-media");
          const _0x4320f0 = element_2d73cb.classList.contains("is-expanded-card");
          const _multiStackCardsLaidOut = !_0x165729 && _0x4320f0 && this._multiStackCardsLaidOut;
          const _0x500ee6 = {
            top: _0x2db073(element_2d73cb.style.top, _0x2e2f29),
            left: _0x2db073(element_2d73cb.style.left, _0x453d2),
            width: _0x2db073(element_2d73cb.style.width, _0x198f7a),
            height: _0x2db073(element_2d73cb.style.height, _0x24e702)
          };
          const _0x2aa419 = _0x252ed5(multiResultCollapsedFrame);
          const _0xe68f89 = {
            top: _0x2e2f29,
            left: _0x453d2,
            width: _0x198f7a,
            height: _0x24e702,
            opacity: multiResultCollapsedFrame.opacity,
            pointerEvents: "none",
            zIndex: _0x2f45e9,
            borderRadius: "0 var(--radius-16) var(--radius-16) 0",
            transform: _0x2aa419,
            filter: "brightness(0.86) saturate(0.92)",
            transformOrigin: "center right"
          };
          const _0x35b41d = {
            top: _0x165729 ? _0x3ab917.top : _0x500ee6.top,
            left: _0x165729 ? _0x3ab917.left : _0x500ee6.left,
            width: offsetWidth,
            height: offsetHeight,
            opacity: 1,
            pointerEvents: "auto",
            zIndex: _0x165729 ? 2 + _0x3ab917.order : _0x2f45e9,
            borderRadius: "18px",
            transform: "translate(0px, 0px) rotate(0deg) scale(1)",
            filter: "brightness(1) saturate(1)",
            transformOrigin: "bottom left"
          };
          const _0x2e42d4 = _0x4320f0 ? _0x35b41d : _0xe68f89;
          const _0x3e92a9 = _0x165729 ? _0x35b41d : _0xe68f89;
          const _0x2b05d4 = !!this._multiStackCardsLaidOut && _0x4320f0 !== _0x165729;
          element_2d73cb.classList.toggle("is-expanded-card", _0x165729);
          element_2d73cb.style.display = "block";
          if (_0x4c317d) {
            if (_0x165729) {
              _0xa8721c(_0x4c317d);
              this._loadLazyImageDisplaySource(_0x4c317d);
            } else if (_multiStackCardsLaidOut) {
              this._cancelLazyImageDisplayClear(_0x4c317d);
              _0xa8721c(_0x4c317d);
              _0x4c317d._multiBackplateMediaHideTimer = setTimeout(() => {
                _0x4c317d._multiBackplateMediaHideTimer = null;
                if (element_2d73cb.classList.contains("is-expanded-card")) {
                  return;
                }
                _0x4c317d.style.opacity = "0";
                _0x4c317d.style.transform = "scale(1.02)";
                this._scheduleClearLazyImageDisplaySource(_0x4c317d, AIGEN_IMAGE_BACKPLATE_MEDIA_HIDE_CLEAR_DELAY_MS);
              }, _0x5eeb9e);
            } else {
              _0xa8721c(_0x4c317d);
              this._clearLazyImageDisplaySource(_0x4c317d);
            }
            _0x4c317d.style.opacity = _0x165729 || _multiStackCardsLaidOut ? "1" : "0";
            _0x4c317d.style.transform = _0x165729 || _multiStackCardsLaidOut ? "scale(1)" : "scale(1.02)";
          }
          if (_0x2b05d4) {
            _0x17f173({
              plate: element_2d73cb,
              fromFrame: _0x2e42d4,
              toFrame: _0x3e92a9
            });
          } else {
            element_2d73cb.style.transition = _0x1a3d6c;
            _0x50babe(element_2d73cb, _0x3e92a9);
          }
        });
        this._multiStackCardsLaidOut = true;
      };
      if (this._expandPanel && this._expandPanel.parentNode) {
        this._expandPanel.parentNode.removeChild(this._expandPanel);
      }
      this._expandPanel = null;
      if (isImagesExpanded) {
        this._root.style.position = "relative";
        this._root.style.setProperty("overflow", "visible");
      }
      _0x5e236a(isImagesExpanded);
    }
    _createErrorCard(_0x20f41c) {
      const element = document.createElement("div");
      element.className = "gen-error-card";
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
      element.innerHTML = "\n            <svg width=\"24\" height=\"24\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"var(--red)\" stroke-width=\"2\">\n                <circle cx=\"12\" cy=\"12\" r=\"10\"/><line x1=\"12\" y1=\"8\" x2=\"12\" y2=\"12\"/><line x1=\"12\" y1=\"16\" x2=\"12.01\" y2=\"16\"/>\n            </svg>\n            <span style=\"color:var(--red);font-size:12px;font-weight:600;line-height:1.4;\">" + t("aigenImage.result.restrictedOrFailed") + "</span>\n        ";
      const element2 = document.createElement("span");
      Object.assign(element2.style, {
        color: "var(--white-50)",
        fontSize: "11px",
        lineHeight: "1.5",
        wordBreak: "break-all"
      });
      element2.textContent = String(_0x20f41c || "");
      element.appendChild(element2);
      return element;
    }
    _createStatusCard(_0x47b103, _0x58be38) {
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
      const _0x2a0f32 = Number(_0x58be38) === 0;
      const _0x48c712 = _0x2a0f32 ? "var(--green)" : "var(--white-80)";
      const _0x1e1e07 = _0x47b103;
      element.innerHTML = "\n            <svg width=\"24\" height=\"24\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"" + _0x48c712 + "\" stroke-width=\"2\">\n                <circle cx=\"12\" cy=\"12\" r=\"10\"/><path d=\"" + (_0x2a0f32 ? "M8 12l2.5 2.5L16 9" : "M12 8v5") + "\" />" + (_0x2a0f32 ? "" : "<line x1=\"12\" y1=\"16\" x2=\"12.01\" y2=\"16\" />") + "\n            </svg>\n            <span style=\"color:" + _0x48c712 + ";font-size:12px;font-weight:600;line-height:1.4;\">" + _0x1e1e07 + "</span>\n        ";
      return element;
    }
    _syncPromptPlaceholder(_0x2680ec = this._data) {
      if (!this.promptEl) {
        return;
      }
      this.promptEl.dataset.placeholder = getImagePromptPlaceholderForModel(_0x2680ec?.model);
    }
    _syncPromptBoxSizeFromData(_0x1fb7e8 = this._data) {
      if (!this.promptEl || this._isPromptBoxResizing) {
        return;
      }
      const promptBoxHeightBounds = getPromptBoxHeightBounds(this._promptPanel);
      const promptBoxHeight = normalizePromptBoxHeight(_0x1fb7e8?.promptBoxHeight, promptBoxHeightBounds);
      applyPromptBoxHeight(this.promptEl, promptBoxHeight);
    }
    _syncPromptInputVisibility(_0x2f5fc7 = this._data) {
      if (!this._promptInputWrap) {
        return true;
      }
      const shouldShowImagePromptInput2 = shouldShowImagePromptInput(getModelManifest(_0x2f5fc7?.model));
      this._promptInputWrap.hidden = !shouldShowImagePromptInput2;
      this._promptInputWrap.classList?.toggle("is-hidden-by-model", !shouldShowImagePromptInput2);
      if (this.promptEl) {
        this.promptEl.contentEditable = shouldShowImagePromptInput2 ? "true" : "false";
        this.promptEl.setAttribute?.("aria-hidden", shouldShowImagePromptInput2 ? "false" : "true");
        if (!shouldShowImagePromptInput2 && typeof document !== "undefined" && document.activeElement === this.promptEl) {
          this.promptEl.blur?.();
        }
      }
      if (!shouldShowImagePromptInput2) {
        this._promptPanel?.classList?.remove("is-resize-hover");
      }
      return shouldShowImagePromptInput2;
    }
    _setupPromptBoxResize() {
      if (!this._promptPanel || this._promptResizeHandle) {
        return;
      }
      this._promptResizeHandle = true;
      const _0x1c67c5 = 20;
      const _0x354e30 = 10;
      const _0x4da5f4 = () => store.getStateRaw().ui?.promptBoxResizeEnabled !== false && !this._promptPanel.classList.contains("is-prompt-expanded");
      const _0xa5c1a5 = () => this._promptInputWrap?.hidden === true || this._promptInputWrap?.classList?.contains("is-hidden-by-model");
      const _0x518aa6 = _0x2184c1 => !!_0x2184c1?.closest(".floating-menu, .img-model-menu");
      const _0x2aa195 = _0x429e65 => {
        const boundingClientRect = this._promptPanel.getBoundingClientRect();
        return _0x429e65 >= boundingClientRect.bottom - _0x1c67c5 && _0x429e65 <= boundingClientRect.bottom + _0x354e30;
      };
      const _0x103c31 = event => {
        if (!this._promptPanel) {
          return;
        }
        if (!_0x4da5f4()) {
          this._promptPanel.classList.remove("is-resize-hover");
          return;
        }
        if (_0xa5c1a5()) {
          this._promptPanel.classList.remove("is-resize-hover");
          return;
        }
        if (this._isPromptBoxResizing) {
          this._promptPanel.classList.add("is-resize-hover");
          return;
        }
        const _0x4ba402 = !_0x518aa6(event?.target) && _0x2aa195(event.clientY);
        this._promptPanel.classList.toggle("is-resize-hover", _0x4ba402);
      };
      this._promptPanel.addEventListener("pointermove", _0x103c31);
      this._promptPanel.addEventListener("pointerleave", () => {
        if (!this._isPromptBoxResizing) {
          this._promptPanel?.classList.remove("is-resize-hover");
        }
      });
      const _0x2fdacb = event => {
        if (!this._promptInputWrap || !this.promptEl) {
          return;
        }
        if (!_0x4da5f4()) {
          return;
        }
        if (_0xa5c1a5()) {
          return;
        }
        if (event.button !== 0) {
          return;
        }
        if (!_0x2aa195(event.clientY)) {
          return;
        }
        if (event.target?.closest(".prompt-submit") || _0x518aa6(event.target)) {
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
        const _0x5d736e = event2 => {
          event2.preventDefault();
          const promptBoxHeight = normalizePromptBoxHeight(height + (event2.clientY - clientY), promptBoxHeightBounds);
          applyPromptBoxHeight(this.promptEl, promptBoxHeight);
        };
        const _0x2b7cb3 = event_4c54e8 => {
          event_4c54e8.preventDefault();
          window.removeEventListener("pointermove", _0x5d736e);
          window.removeEventListener("pointerup", _0x2b7cb3);
          window.removeEventListener("pointercancel", _0x2b7cb3);
          const promptBoxHeight = normalizePromptBoxHeight(this.promptEl?.getBoundingClientRect().height, promptBoxHeightBounds);
          applyPromptBoxHeight(this.promptEl, promptBoxHeight);
          this._promptInputWrap.classList.remove("is-resizing");
          this._isPromptBoxResizing = false;
          this._promptPanel.classList.remove("is-resize-hover");
          _0x103c31(event_4c54e8);
          store.updateNodeData(this.nodeId, {
            promptBoxHeight: promptBoxHeight
          });
        };
        window.addEventListener("pointermove", _0x5d736e);
        window.addEventListener("pointerup", _0x2b7cb3);
        window.addEventListener("pointercancel", _0x2b7cb3);
      };
      this._promptPanel.addEventListener("pointerdown", _0x2fdacb);
    }
    _isRunninghubWorkflowModel(_0x281236, _0x20c13d) {
      return isWorkflowModel(_0x281236, _0x20c13d || "runninghubwf");
    }
    _normalizeLegacySeedreamModel(_0x18e1d6, _0x3cc0d7 = {}) {
      const _0x9943c0 = _0x3cc0d7?.syncStore !== false;
      const _0x5bf73e = _0x18e1d6 || {};
      const _0x415937 = String(_0x5bf73e.model || "").trim();
      const _0x4ec0d3 = _0x415937.toLowerCase();
      let _0x21f93e = "";
      let _0x7118e5 = "";
      if (_0x4ec0d3.startsWith("apimart/seedream-")) {
        return _0x18e1d6;
      } else if (_0x4ec0d3.startsWith("ppio/seedream-")) {
        _0x21f93e = "nano-banana-2";
        _0x7118e5 = "grsai";
      } else {
        return _0x18e1d6;
      }
      const _0x21e67c = {};
      if (_0x415937 !== _0x21f93e) {
        _0x21e67c.model = _0x21f93e;
      }
      if (String(_0x5bf73e.provider || "").trim() !== _0x7118e5) {
        _0x21e67c.provider = _0x7118e5;
      }
      if (String(_0x5bf73e.imageSize || "").trim().toUpperCase() === "3K") {
        _0x21e67c.imageSize = "2K";
      }
      if (Object.keys(_0x21e67c).length === 0) {
        return _0x5bf73e;
      }
      const _0x1a9ca2 = {
        ..._0x5bf73e,
        ..._0x21e67c
      };
      const _0x6e6e38 = store.getState().nodes?.[this.nodeId];
      if (_0x9943c0 && _0x6e6e38) {
        store.updateNodeData(this.nodeId, _0x21e67c);
      }
      return _0x1a9ca2;
    }
    _normalizeDreaminaNodeData(_0x239172, _0x5aea88 = {}) {
      const _0x2b193b = _0x5aea88?.syncStore !== false;
      const _0x56f053 = this._normalizeLegacySeedreamModel(_0x239172, {
        syncStore: _0x2b193b
      });
      const dreaminaImageNodeNormalizationPatch = buildDreaminaImageNodeNormalizationPatch(_0x56f053);
      if (!dreaminaImageNodeNormalizationPatch) {
        return _0x56f053;
      }
      const _0x19a8d2 = {
        ...(_0x56f053 || {}),
        ...dreaminaImageNodeNormalizationPatch
      };
      const _0x1047af = store.getState().nodes?.[this.nodeId];
      if (_0x2b193b && _0x1047af) {
        store.updateNodeData(this.nodeId, dreaminaImageNodeNormalizationPatch);
      }
      return _0x19a8d2;
    }
    _buildSchemaAspectRatioDisplayPatch(_0x3da8b7, _0x29b324, _0x1b4781 = {}) {
      const _data = _0x3da8b7 || (store.getState?.() || {}).nodes?.[this.nodeId] || this._data || {};
      const _0x20dc31 = _0x1b4781?.forceManualDisplaySize === true;
      if (!_0x20dc31 && _data?.[GENERATION_MANUAL_DISPLAY_SIZE_FIELD] === true) {
        return {};
      }
      const imageSchemaAspectRatioDisplayPatch = buildImageSchemaAspectRatioDisplayPatch({
        store: store,
        nodeId: this.nodeId,
        nodeData: _data,
        ratioValue: _0x29b324,
        minSide: getAIGenerationNodeSize().width,
        getRefKindByNodeType: getRefKindByNodeType,
        resultMediaElement: this.imgEl
      });
      if (_0x20dc31) {
        return {
          [GENERATION_MANUAL_DISPLAY_SIZE_FIELD]: false,
          ...imageSchemaAspectRatioDisplayPatch
        };
      } else {
        return imageSchemaAspectRatioDisplayPatch;
      }
    }
    _applySchemaAspectRatioResizeAnimation(_0x3a5dc1, node) {
      if (!node || node.width === undefined || node.height === undefined) {
        return;
      }
      applyImageSchemaRatioResizeAnimation(this, {
        nodeId: this.nodeId,
        previewEl: this.previewEl,
        nodeData: _0x3a5dc1,
        patch: node
      });
    }
    runAdaptiveRatio() {
      const _data = (store.getState?.() || {}).nodes?.[this.nodeId] || this._data || {};
      const _0x39a07d = this._buildSchemaAspectRatioDisplayPatch(_data, "自适应");
      if (Object.keys(_0x39a07d).length > 0) {
        store.updateNodeData(this.nodeId, _0x39a07d);
        this._applySchemaAspectRatioResizeAnimation(_data, _0x39a07d);
      }
    }
    _applyModelParamVisibility(_0x437697 = this._data) {
      if (!_0x437697) {
        return;
      }
      const _0x2103d1 = this._getUiSchemaRenderNodeData(_0x437697);
      const uiSchemaVisibilitySignature = buildUiSchemaVisibilitySignature(_0x437697.model, _0x2103d1);
      const customAiAppNodeManifest = resolveCustomAiAppNodeManifest(_0x437697);
      const isCustomAiAppManifest2 = isCustomAiAppManifest(customAiAppNodeManifest);
      const _0x159af2 = isCustomAiAppManifest2;
      const _0x1ce7fa = (_0x11e938, _0x4be902) => {
        if (!_0x11e938) {
          return;
        }
        const _0x2fec96 = renderModelUiSchemaControls(_0x437697.model, _0x2103d1, {
          placement: _0x4be902,
          variant: _0x4be902 === "mode" ? "pillMenu" : _0x4be902 === "resolution" ? "resolutionPill" : _0x4be902 === "advanced" ? "advancedRow" : _0x4be902 === "instance" ? "instanceToggle" : _0x4be902 === "batch" ? "pillMenu" : undefined
        });
        _0x11e938.innerHTML = _0x2fec96;
        _0x11e938.style.display = _0x2fec96 ? "" : "none";
      };
      if (this._uiSchemaModel !== _0x437697.model || this._uiSchemaVisibilitySignature !== uiSchemaVisibilitySignature) {
        _0x1ce7fa(this.uiSchemaModeSlot, "mode");
        _0x1ce7fa(this.uiSchemaResolutionSlot, "resolution");
        _0x1ce7fa(this.rhAdvPanelEl, "advanced");
        _0x1ce7fa(this.uiSchemaInstanceSlot, "instance");
        _0x1ce7fa(this.uiSchemaBatchSlot, "batch");
        this._uiSchemaModel = _0x437697.model;
        this._uiSchemaVisibilitySignature = uiSchemaVisibilitySignature;
        this._qwenFirstImageModeBtns = [];
      }
      syncModelUiSchemaControls(this.modelWrap?.closest(".prompt-panel-footer"), _0x2103d1);
      const _0x12062f = renderModelUiSchemaControls(_0x437697.model, _0x2103d1, {
        placement: "advanced",
        variant: "advancedRow"
      });
      const _0x2820e0 = Boolean(_0x12062f.trim());
      if (this.rhAdvWrap) {
        this.rhAdvWrap.style.display = _0x2820e0 && !isCustomAiAppManifest2 ? "" : "none";
      }
      const _0x438add = this.rhAdvPanelEl?.classList?.contains(RH_AI_APP_PERSISTENT_ADVANCED_CLASS);
      if (this.rhAdvPanelEl) {
        this.rhAdvPanelEl.classList.toggle(RH_AI_APP_PERSISTENT_ADVANCED_CLASS, _0x159af2 && _0x2820e0);
      }
      if (this.rhAdvPanelEl && _0x159af2 && _0x2820e0) {
        this.rhAdvPanelEl.classList.add("show");
      }
      if (this.rhAdvPanelEl && !_0x159af2 && _0x438add) {
        this.rhAdvPanelEl.classList.remove("show");
      }
      if (this.rhAdvPanelEl && !_0x2820e0) {
        this.rhAdvPanelEl.classList.remove("show");
      }
      this.rhAdvWrap?.querySelector?.(".rh-adv-btn")?.setAttribute("aria-expanded", String(this.rhAdvPanelEl?.classList?.contains?.("show") === true));
    }
  }
  return _0x58f975.prototype;
}
