import { openDebugRequestWindow } from "../../modules/debugRequestWindow.js";
import { APIMART_DREAMINA_VIDEO_DEFAULT_MODEL, buildDreaminaStyleVideoNodeNormalizationPatch, ensureDreaminaStyleVideoModelForTask, getDreaminaStyleVideoDurationRange, getDreaminaStyleVideoResolutionOptions, getDreaminaVideoTaskParamVisibility, isApimartDreaminaVideoModel, isDreaminaStyleVideoModel, isDreaminaVideoRouteModeEnabled, normalizeDreaminaVideoAspectRatio, normalizeDreaminaStyleVideoDuration, getDreaminaStyleVideoDefaultModel, normalizeDreaminaStyleVideoModel, normalizeDreaminaStyleVideoResolution, normalizeDreaminaVideoRouteMode, resolveDreaminaStyleVideoProvider, resolveDreaminaVideoTaskType, validateDreaminaVideoRouteSelection } from "../../modules/dreaminaVideoModelHelper.js";
import { normalizeProviderId, resolveModelExecution, resolveModelProvider } from "../../manifests/index.js";
import { buildFixedInputAssetSlotMap, getFixedInputSlotConfigFromManifest, resolveFixedInputSlotForRef } from "../../modules/fixedInputAssetRefs.js";
import { flushPromptHtmlCommit, resolvePromptTextWithTextRefs } from "../../modules/nodePromptShared.js";
import { resolveEffectiveInputKind } from "../../modules/modelInputPolicy.js";
import { getGenerationRatioSizeWithDom } from "../../modules/generationRatioSource.js";
import { DEBUG_WRENCH_ICON_HTML, buildFinalApiDebugPreview } from "../../utils/debugRequestPreview.js";
import { getNodeDefaultSize } from "../../services/fileService.js";
import { releasePayloadObjectUrlLease } from "../../services/payloadObjectUrlLease.js";
import { resolveGenerationButtonMode } from "../../core/generationTaskUiState.js";
import { showRunningHubMediaUploadGuideForError } from "../../modules/runningHubMediaUploadGuide.js";
import { applyModelCredentialButtonState, bindModelCredentialMenu, resetModelCredentialButtonState, syncModelCredentialMenu } from "../../modules/modelCredentialUi.js";
import { resetGenerateButtonIdleUi, setGenerateButtonCancellableUi, setGenerateButtonLoadingUi } from "../../modules/previewGenerateButtonUi.js";
import { evaluateGenerationPromptBoundary } from "../../modules/generationPromptPolicy.js";
import { getSegmentRetakeValidation } from "../../modules/videoRetake/segmentRetakeSession.js";
import { decorateSegmentRetakeParameterNodeData, decorateSegmentRetakeParameterSchemaFields, getSegmentRetakeAllowedModelIdsForNode, isSegmentRetakeEditing } from "../../modules/videoRetake/segmentRetakeModelPolicy.js";
import { rememberSegmentRetakeModelSelection } from "../../modules/videoRetake/segmentRetakeModelPreference.js";
import { buildUiSchemaParamPatch, bindUiSchemaFieldControls, bindModelUiSchemaControls, hasVisibleModelUiSchema, renderModelUiSchemaControls, renderUiSchemaFields, syncModelUiSchemaControls } from "../aigenImage/uiSchemaRenderer.js";
import { applyImageSchemaRatioResizeAnimation, animateImageSchemaRatioResizeFlip, armImageSchemaRatioResizeAnimation, buildGenerationModelSelectionPayload, buildImageSchemaAspectRatioDisplayPatch, GENERATION_MANUAL_DISPLAY_SIZE_FIELD, GENERATION_RATIO_RESIZE_ANIMATION_MS } from "../shared/generationDisplayPolicy.js";
import { VIDEO_DISPLAY_RATIO_RESULT_FIELDS, buildVideoSchemaAspectRatioDisplayPatch } from "./videoSchemaAspectRatioDisplayPatch.js";
import { restoreLegacyVideoRatioPopupAfterSync, syncLegacyVideoRatioFooter } from "./legacyVideoRatioPopup.js";
import { isRunningHubVideoWorkflowModel, resolveVideoAdvancedSchemaTarget } from "./videoAdvancedSchemaTarget.js";
import { renderNodeModelTrigger } from "../shared/nodeModelMenu.js";
import { bindLazyVideoModelMenu, buildVideoModelMenuHTML, renderVideoModelTriggerIconHTML } from "./modelSelectorShared.js";
import { bindNodeFooterController, closeNodeFooterMenus, syncNodeFooterAdvancedButtonState } from "../shared/nodeFooterControls.js";
import { ADVANCED_SETTINGS_TUNE_ICON_MARKUP } from "../sharedIconMarkup.js";
import { bindGenerationNodeCredentialLifecycle } from "../shared/generationNodeCredentialLifecycle.js";
import { RH_AI_APP_PERSISTENT_ADVANCED_CLASS, isCustomAiAppManifest, isRunningHubAiAppManifest, shouldAllowEmptyCustomAiAppInputs } from "../shared/rhAiAppNodeBehavior.js";
import { buildVideoWorkflowDisplayParamsPatch, buildVideoWorkflowGenerationParamsPatch, buildVideoWorkflowModelSelectionPatch, getRunningHubVideoWorkflowFpsOptions, getRunningHubVideoParameterPanelPolicy, getPlainGenerationParams, hasRunningHubVideoWorkflowUiPlacement, isRunningHubVideoWorkflowManifest } from "./runningHubVideoUiSchema.js";
import { arePlainObjectsEqual, buildAgnesVideoLogoHTML, buildAgnesVideoMenuItemsHtml, buildApimartVideoMenuItemsHtml, buildApimartVideoLogoHTML, buildCustomProviderVideoLogoHTML, buildCustomProviderVideoMenuGroups, getComfyUiVideoWorkflowIconHtml, buildComfyUiVideoWorkflowMenuGroups, buildDreaminaVideoLogoHTML, buildDreaminaOfficialVideoMenuItems, buildDreaminaTaskModelMenuHtml, buildRunningHubVideoModelApiMenuItems, buildRunningHubVideoWorkflowMenuItems, buildRhAiAppVideoMenuItems, buildVolcengineOfficialVideoMenuItems, buildVolcengineVideoLogoHTML, getDefaultRunningHubVideoWorkflowModelId, getDreaminaTaskModelMenuItems, getDreaminaTaskModelMenuMeta, getRhV54FpsOptions, normalizeRhStandardFps, normalizeRhV54Fps } from "./parameterPanelModelHelpers.js";
import { buildDreaminaParamPatch, buildDreaminaModelSelectionParamPatch, buildDreaminaParamSchemaFields, buildDreaminaRouteModeUpdate, buildDreaminaStorePatchFromNormalization, getDreaminaEffectiveNodeData, resolveDreaminaRememberedRouteModel } from "./dreaminaParameterSchema.js";
import { renderVideoFooterShell } from "./footerShell.js";
import { buildRhWorkflowFieldPatch, buildVideoModelApiModelSelectionPatch, getManifestInputPolicyEdgeIdsToRemove, getPanelModelManifest, isHappyHorsePanelModel, isRhAiAppPanelModel } from "./parameterPanelModelSelectionPolicy.js";
import { DEFAULT_VIDEO_MODEL_API_FOOTER_PLACEMENT_ORDER, VIDEO_MODE_ALL_REFERENCE_VALUE, VIDEO_MODE_FIRST_LAST_VALUE, formatVideoRatioResolutionLabel, getDreaminaProviderLabel, getVideoCancelTooltip, getVideoGenerateTitle, getVideoModeLabel, manifestFixedSlotVisibilityReferencesField, manifestHelpVariantsReferenceField, manifestPromptVariantsReferenceField, resolveVideoAdaptiveRatioSource, resolveVideoModelApiFooterPlacementOrder, resolveVideoPromptPlaceholder, shouldShowVideoPromptInput, videoPanelText, wrapUiSchemaPlacementControls } from "./parameterPanelPresentationPolicy.js";
function bindVideoPanelEvent(element_3fa72b, _0x1b94b0, _0x4d43b6, _0x490799) {
  if (!element_3fa72b || typeof _0x490799 !== "function") {
    return;
  }
  const _0x1f705c = "__videoPanel_" + _0x1b94b0 + "_" + _0x4d43b6;
  const _0x3f558d = element_3fa72b[_0x1f705c];
  if (_0x3f558d) {
    element_3fa72b.removeEventListener(_0x1b94b0, _0x3f558d);
  }
  element_3fa72b[_0x1f705c] = _0x490799;
  element_3fa72b.addEventListener(_0x1b94b0, _0x490799);
}
function bindVideoPanelClick(_0x319499, _0x1ae1e4, _0x4edd90) {
  bindVideoPanelEvent(_0x319499, "click", _0x1ae1e4, _0x4edd90);
}
function bindVideoPanelInput(_0x41397f, _0x51b96a, _0x288f71) {
  bindVideoPanelEvent(_0x41397f, "input", _0x51b96a, _0x288f71);
}
function getDefaultVideoModelId() {
  return getDefaultRunningHubVideoWorkflowModelId();
}
function normalizeRhVideoFpsByPolicy(_0x42ef1d, _0x37b40f) {
  if (_0x42ef1d?.sourceFrameCountFps === "v54") {
    return normalizeRhV54Fps(_0x37b40f);
  } else {
    return normalizeRhStandardFps(_0x37b40f);
  }
}
function findPreferredVideoEdge(_0x23a309, _0x485457) {
  return _0x23a309.find(_0x1fc980 => {
    const _0x617e5d = _0x485457?.nodes?.[_0x1fc980?.sourceId];
    const _0x25fb8c = String(_0x617e5d?.type || "");
    return _0x25fb8c === "source-video" || _0x25fb8c === "video" || _0x25fb8c === "ai-video";
  });
}
export function createVideoNodeParameterPanelModule(_0x48639e) {
  const {
    store: store,
    api: api,
    getDisplayModelName: getDisplayModelName,
    PROVIDERS_META: PROVIDERS_META,
    getAIGenerationNodeSize: getAIGenerationNodeSize,
    getDisplayedMediaSizeFromNode: getDisplayedMediaSizeFromNode,
    activateMenuKeyboard: activateMenuKeyboard,
    isVideoVipModel: isVideoVipModel,
    readStoreState = () => store.getStateRaw?.() || store.getState?.() || {}
  } = _0x48639e;
  class _0x1bdde9 {
    _getRhVideoAdvancedSchemaNodeData(_0x23b13a = {}) {
      const _0x564946 = String(_0x23b13a?.model || "").trim();
      const runningHubVideoParameterPanelPolicy = getRunningHubVideoParameterPanelPolicy(_0x564946);
      let _0x261627 = _0x23b13a;
      if (runningHubVideoParameterPanelPolicy.sourceFrameCountFps) {
        const rhVideoFpsByPolicy = normalizeRhVideoFpsByPolicy(runningHubVideoParameterPanelPolicy, _0x23b13a?.rhVideoFps);
        _0x261627 = {
          ..._0x261627,
          rhVideoSourceFrameCount: this._getRhV5SourceVideoFrameCount?.(rhVideoFpsByPolicy) || 0
        };
      }
      if (runningHubVideoParameterPanelPolicy.maskVideoDisablesSubtractSubject !== true) {
        return _0x261627;
      }
      const _0x356c04 = (store.getIncomingEdges(this.nodeId) || []).some(_0x25fa08 => {
        const _0x377a8a = String(_0x25fa08?.refSlot || "").trim();
        return _0x377a8a === "videoMask" || _0x377a8a === "maskVideo";
      });
      if (!_0x356c04) {
        return _0x261627;
      }
      return {
        ..._0x261627,
        rhV54HasMaskVideo: true,
        rhSubtractSubject: false,
        generationParams: {
          ...getPlainGenerationParams(_0x261627?.generationParams),
          rhSubtractSubject: false
        }
      };
    }
    _buildVideoModelMenuHtml(_0x4ad627 = "") {
      const segmentRetakeAllowedModelIdsForNode = getSegmentRetakeAllowedModelIdsForNode(this._data);
      return buildVideoModelMenuHTML({
        activeModel: _0x4ad627 || this._data?.model,
        provider: this._data?.provider,
        subscriptionState: (typeof store.getStateRaw === "function" ? store.getStateRaw() : store.getState())?.subscription || {},
        allowedModelIds: segmentRetakeAllowedModelIdsForNode
      });
    }
    _getVideoAdvancedSchemaTarget(_0x214acb = this._data) {
      return resolveVideoAdvancedSchemaTarget(_0x214acb, {
        fallbackNodeData: this._data,
        buildRunningHubNodeData: _0x2f28b0 => this._getRhVideoAdvancedSchemaNodeData(_0x2f28b0)
      });
    }
    _renderVideoAdvancedControlsHtml(_0x13323f = this._data) {
      const _0x12c8dc = this._getVideoAdvancedSchemaTarget(_0x13323f);
      if (_0x12c8dc) {
        return renderModelUiSchemaControls(_0x12c8dc.modelId, _0x12c8dc.nodeData, {
          placement: _0x12c8dc.placement
        });
      } else {
        return "";
      }
    }
    _hasVisibleVideoAdvancedControls(_0x131ecc = this._data) {
      const _0x56c643 = this._getVideoAdvancedSchemaTarget(_0x131ecc);
      return !!_0x56c643 && hasVisibleModelUiSchema(_0x56c643.modelId, _0x56c643.nodeData, {
        placement: _0x56c643.placement
      });
    }
    _renderFooterShell(_0x170879) {
      renderVideoFooterShell(this, _0x170879, {
        DEBUG_WRENCH_ICON_HTML: DEBUG_WRENCH_ICON_HTML,
        getDefaultVideoModelId: getDefaultVideoModelId,
        getDisplayModelName: getDisplayModelName,
        getVideoCancelTooltip: getVideoCancelTooltip,
        getVideoGenerateTitle: getVideoGenerateTitle,
        renderNodeModelTrigger: renderNodeModelTrigger,
        videoPanelText: videoPanelText
      });
    }
    _renderFooterImpl(element_2e20ea) {
      if (element_2e20ea?.dataset) {
        delete element_2e20ea.dataset.deferredDetailsShell;
      }
      let _0xe9bf93 = false;
      const element_215184 = element_2e20ea.querySelector(".rh-vram-adv-panel");
      if (element_215184) {
        _0xe9bf93 = element_215184.classList.contains("show");
      }
      const _0x103340 = decorateSegmentRetakeParameterNodeData(this._data);
      const _0x360dc4 = this._isDreaminaVideoNode(_0x103340) ? this._syncDreaminaTaskState(_0x103340, {
        syncStore: !_0x103340?.segmentRetake
      }) : null;
      if (_0x360dc4?.nodeData) {
        this._data = decorateSegmentRetakeParameterNodeData(_0x360dc4.nodeData);
      }
      const _0x32cb49 = decorateSegmentRetakeParameterNodeData(this._data);
      const _0x1f6ce3 = Boolean(_0x360dc4);
      const defaultVideoModelId = String(this._data.model || "").trim() || getDefaultVideoModelId();
      const panelModelManifest = getPanelModelManifest({
        ...this._data,
        model: defaultVideoModelId
      });
      const isRunningHubAiAppManifest2 = isRunningHubAiAppManifest(panelModelManifest);
      const isCustomAiAppManifest2 = isCustomAiAppManifest(panelModelManifest);
      const _0x4448ae = !_0x1f6ce3 && isRunningHubAiAppManifest2;
      if (isRunningHubVideoWorkflowManifest(defaultVideoModelId)) {
        const videoWorkflowGenerationParamsPatch = buildVideoWorkflowGenerationParamsPatch(this._data, defaultVideoModelId);
        const videoWorkflowDisplayParamsPatch = buildVideoWorkflowDisplayParamsPatch(defaultVideoModelId, videoWorkflowGenerationParamsPatch.generationParams, {
          v54FpsOptions: getRhV54FpsOptions()
        });
        const _0x158eef = Object.entries(videoWorkflowDisplayParamsPatch).some(([_0x4207cf, _0x212d12]) => this._data?.[_0x4207cf] !== _0x212d12);
        if (videoWorkflowGenerationParamsPatch.generationParams && (!arePlainObjectsEqual(videoWorkflowGenerationParamsPatch.generationParams, getPlainGenerationParams(this._data.generationParams)) || !arePlainObjectsEqual(videoWorkflowGenerationParamsPatch.generationParamsByModel, getPlainGenerationParams(this._data.generationParamsByModel)) || _0x158eef)) {
          const _0x5e1a9c = {
            ...videoWorkflowGenerationParamsPatch,
            ...videoWorkflowDisplayParamsPatch
          };
          store.updateNodeData(this.nodeId, _0x5e1a9c);
          this._data = {
            ...this._data,
            ..._0x5e1a9c
          };
        }
      }
      const _0x557f4c = defaultVideoModelId.includes("seedance");
      const resolution = _0x360dc4?.nodeData?.resolution || this._data.resolution || (_0x557f4c ? "720p" : "1080p");
      const _0x57bcc0 = this._getModelParamVisibility(defaultVideoModelId, this._data.provider);
      const _0x395748 = this._isRunninghubWorkflowModel(defaultVideoModelId, this._data.provider);
      const _0x553425 = this._resolveModelExecution(defaultVideoModelId, this._data.provider);
      const _0x354043 = !_0x1f6ce3 && panelModelManifest?.kind !== "video";
      const _0x559ab3 = !_0x1f6ce3 && !_0x395748 && _0x553425?.modelManifest?.adapterType === "modelApi" && _0x553425?.modelManifest?.kind === "video";
      const _0x51c6cd = !_0x1f6ce3 && !_0x395748 && !isRunningHubAiAppManifest2 && !_0x559ab3 && !_0x354043;
      const _0x17cde8 = _0x559ab3 ? String(_0x553425?.canonicalModelId || _0x553425?.modelManifest?.modelId || defaultVideoModelId).trim() : defaultVideoModelId;
      const _0x542a37 = _0x395748;
      const _0x35e911 = _0x542a37 ? renderModelUiSchemaControls(defaultVideoModelId, this._data, {
        placement: "instance",
        variant: "instanceToggle"
      }) : "";
      const hasRunningHubVideoWorkflowUiPlacement2 = hasRunningHubVideoWorkflowUiPlacement(defaultVideoModelId, "videoParams");
      const hasRunningHubVideoWorkflowUiPlacement3 = hasRunningHubVideoWorkflowUiPlacement(defaultVideoModelId, "resolution");
      const _0x1447ba = hasRunningHubVideoWorkflowUiPlacement2 ? this._getRhVideoAdvancedSchemaNodeData(this._data) : this._data;
      const _0x5bd3d2 = hasRunningHubVideoWorkflowUiPlacement2 ? renderModelUiSchemaControls(defaultVideoModelId, _0x1447ba, {
        placement: "videoParams",
        unwrap: true,
        rhVideoFpsOptions: getRunningHubVideoWorkflowFpsOptions(defaultVideoModelId, {
          v54FpsOptions: getRhV54FpsOptions()
        })
      }) : "";
      const _0x13ee4d = hasRunningHubVideoWorkflowUiPlacement3 ? renderModelUiSchemaControls(defaultVideoModelId, _0x1447ba, {
        placement: "resolution"
      }) : "";
      const _0xe2730e = _0x559ab3 ? renderModelUiSchemaControls(_0x17cde8, _0x32cb49, {
        placement: "mode"
      }) : "";
      const _0x5953c6 = _0x559ab3 ? renderModelUiSchemaControls(_0x17cde8, _0x32cb49, {
        placement: "resolution"
      }) : "";
      const _0x3925e9 = _0x395748 || isRunningHubAiAppManifest2 ? renderModelUiSchemaControls(defaultVideoModelId, this._data, {
        placement: "mode"
      }) : "";
      const _0x30caa8 = this._hasVisibleVideoAdvancedControls(this._data);
      const _0x289f40 = _0x30caa8 ? this._renderVideoAdvancedControlsHtml(this._data) : "";
      const _0xa5c28d = this._getModelIconHTML(defaultVideoModelId, this._data.provider);
      const _0x332049 = this._getRatioIconHTML(this._data.aspectRatio || "自适应");
      const videoRatioResolutionLabel = formatVideoRatioResolutionLabel(this._data.aspectRatio, resolution);
      const _0x48d6e5 = "\n                <div class=\"img-rp-quality-area\">\n                  <div class=\"img-rp-section-label\">" + videoPanelText("resolution") + "</div>\n                  <div class=\"img-rp-quality-segmented\">\n                    <button type=\"button\" class=\"img-rp-quality-item " + (resolution === "480p" ? "active" : "") + " " + (_0x557f4c ? "is-disabled" : "") + "\" data-value=\"480p\" " + (_0x557f4c ? "disabled title=\"" + videoPanelText("resolutionUnavailable") + "\"" : "") + ">480p</button>\n                    <button type=\"button\" class=\"img-rp-quality-item " + (resolution === "720p" ? "active" : "") + "\" data-value=\"720p\">720p</button>\n                    <button type=\"button\" class=\"img-rp-quality-item " + (resolution === "1080p" ? "active" : "") + " " + (_0x557f4c ? "is-disabled" : "") + "\" data-value=\"1080p\" " + (_0x557f4c ? "disabled title=\"" + videoPanelText("resolutionUnavailable") + "\"" : "") + ">1080p</button>\n                  </div>\n                </div>\n                <div class=\"img-rp-ratio-area\">\n                  <div class=\"img-rp-section-label\">" + videoPanelText("aspectRatio") + "</div>\n                  <div class=\"img-rp-ratio-split\">\n                    <div class=\"img-rp-ratio-left\">\n                      <button type=\"button\" class=\"img-rp-large-adaptive active\" data-label=\"自适应\" data-w=\"1\" data-h=\"1\">\n                        <svg width=\"24\" height=\"24\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><rect x=\"3\" y=\"3\" width=\"18\" height=\"18\" rx=\"2\"/><path d=\"M3 9h18\"/><path d=\"M9 21V9\"/></svg>\n                        <span>" + videoPanelText("adaptive") + "</span>\n                      </button>\n                    </div>\n                    <div class=\"img-rp-ratio-right\">\n                      <button type=\"button\" class=\"img-rp-ratio-item\" data-label=\"1:1\" data-w=\"1\" data-h=\"1\"><span class=\"img-rp-icon img-rp-sq\"></span><span>1:1</span></button>\n                      <button type=\"button\" class=\"img-rp-ratio-item\" data-label=\"9:16\" data-w=\"9\" data-h=\"16\"><span class=\"img-rp-icon img-rp-tall\"></span><span>9:16</span></button>\n                      <button type=\"button\" class=\"img-rp-ratio-item\" data-label=\"16:9\" data-w=\"16\" data-h=\"9\"><span class=\"img-rp-icon img-rp-wide\"></span><span>16:9</span></button>\n                      <button type=\"button\" class=\"img-rp-ratio-item\" data-label=\"3:4\" data-w=\"3\" data-h=\"4\"><span class=\"img-rp-icon img-rp-p34\"></span><span>3:4</span></button>\n                      <button type=\"button\" class=\"img-rp-ratio-item\" data-label=\"4:3\" data-w=\"4\" data-h=\"3\"><span class=\"img-rp-icon img-rp-l43\"></span><span>4:3</span></button>\n                      <button type=\"button\" class=\"img-rp-ratio-item is-disabled\" data-label=\"3:2\" data-w=\"3\" data-h=\"2\" disabled><span class=\"img-rp-icon img-rp-l32\"></span><span>3:2</span></button>\n                      <button type=\"button\" class=\"img-rp-ratio-item is-disabled\" data-label=\"2:3\" data-w=\"2\" data-h=\"3\" disabled><span class=\"img-rp-icon img-rp-p23\"></span><span>2:3</span></button>\n                      <button type=\"button\" class=\"img-rp-ratio-item is-disabled\" data-label=\"5:4\" data-w=\"5\" data-h=\"4\" disabled><span class=\"img-rp-icon img-rp-l54\"></span><span>5:4</span></button>\n                      <button type=\"button\" class=\"img-rp-ratio-item is-disabled\" data-label=\"4:5\" data-w=\"4\" data-h=\"5\" disabled><span class=\"img-rp-icon img-rp-p45\"></span><span>4:5</span></button>\n                      <button type=\"button\" class=\"img-rp-ratio-item\" data-label=\"21:9\" data-w=\"21\" data-h=\"9\"><span class=\"img-rp-icon img-rp-ultra\"></span><span>21:9</span></button>\n                    </div>\n                  </div>\n                </div>\n      ";
      const _0x3fa1e8 = _0x559ab3 ? resolveVideoModelApiFooterPlacementOrder(_0x553425?.modelManifest) : DEFAULT_VIDEO_MODEL_API_FOOTER_PLACEMENT_ORDER;
      const _0x5aec2d = _0x3fa1e8.indexOf("mode");
      const _0x487b66 = _0x3fa1e8.indexOf("resolution");
      const _0x5ddeea = _0x559ab3 && _0xe2730e && _0x5aec2d >= 0 && _0x487b66 >= 0 && _0x5aec2d < _0x487b66;
      const _0x528c49 = wrapUiSchemaPlacementControls(_0xe2730e);
      const _0x1559ff = wrapUiSchemaPlacementControls(_0x5953c6);
      const _0x1bcd33 = wrapUiSchemaPlacementControls(_0x3925e9);
      element_2e20ea.innerHTML = "\n          <div class=\"img-model-pills\">\n            <div class=\"img-model-wrap\">\n              " + renderNodeModelTrigger({
        iconHtml: _0xa5c28d,
        label: getDisplayModelName(defaultVideoModelId)
      }) + "\n              <div class=\"floating-menu img-model-menu node-model-menu\" data-node-menu-kind=\"video\" data-lazy-model-menu=\"video\"></div>\n            </div>\n            " + (_0x354043 ? "<button type=\"button\" class=\"img-pill-btn\" data-video-model-unavailable=\"true\" disabled aria-disabled=\"true\" title=\"" + videoPanelText("modelUnavailable") + "\">" + videoPanelText("modelUnavailable") + "</button>" : "") + "\n            " + (_0x1f6ce3 ? "" : _0x1bcd33) + "\n            " + (_0x1f6ce3 || _0x4448ae ? "" : _0x5ddeea ? _0x528c49 : "") + "\n            " + (_0x1f6ce3 || _0x4448ae ? "" : hasRunningHubVideoWorkflowUiPlacement2 && _0x5bd3d2 ? _0x5bd3d2 : "") + "\n            " + (_0x1f6ce3 || _0x4448ae ? "" : _0x13ee4d ? wrapUiSchemaPlacementControls(_0x13ee4d) : !hasRunningHubVideoWorkflowUiPlacement2 && _0x5953c6 ? _0x1559ff : _0x51c6cd ? "<div class=\"img-ratio-wrap\"" + (_0x57bcc0.ratio ? "" : " hidden") + ">\n              <button type=\"button\" class=\"img-pill-btn img-ratio-btn\">\n                <span class=\"img-ratio-icon-slot\">" + _0x332049 + "</span>\n                <span class=\"img-ratio-label\">" + videoRatioResolutionLabel + "</span>\n              </button>\n              <div class=\"img-ratio-popup\">\n                " + _0x48d6e5 + "\n              </div>\n            </div>" : "") + "\n            " + (_0x1f6ce3 || _0x4448ae || _0x354043 ? "" : _0x559ab3 ? _0x5ddeea ? "" : _0xe2730e ? _0x528c49 : "" : _0x51c6cd ? "<div class=\"vid-mode-wrap\"" + (_0x57bcc0.mode ? "" : " hidden") + ">\n              <button type=\"button\" class=\"img-pill-btn vid-mode-btn\">\n                <span class=\"vid-mode-label\">" + getVideoModeLabel(this._data.mode) + "</span>\n              </button>\n              <div class=\"floating-menu vid-mode-menu\">\n                <div class=\"floating-menu-item video-mode-item " + (!this._data.mode || this._data.mode === VIDEO_MODE_ALL_REFERENCE_VALUE ? "active" : "") + "\" data-value=\"" + VIDEO_MODE_ALL_REFERENCE_VALUE + "\">\n                  <svg class=\"video-mode-icon\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><path d=\"M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z\"/></svg>\n                  <span class=\"floating-menu-label\">" + videoPanelText("mode.allReference") + "</span>\n                </div>\n                <div class=\"floating-menu-item video-mode-item " + (this._data.mode === VIDEO_MODE_FIRST_LAST_VALUE ? "active" : "") + "\" data-value=\"" + VIDEO_MODE_FIRST_LAST_VALUE + "\">\n                  <svg class=\"video-mode-icon\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><rect x=\"3\" y=\"3\" width=\"18\" height=\"18\" rx=\"2\"/><path d=\"M7 7h10M7 17h10\"/></svg>\n                  <span class=\"floating-menu-label\">" + videoPanelText("mode.firstLastFrame") + "</span>\n                </div>\n              </div>\n            </div>" : "") + "\n            " + (_0x51c6cd ? "<div class=\"vid-duration-wrap\"" + (_0x57bcc0.duration ? "" : " hidden") + ">\n              <button type=\"button\" class=\"img-pill-btn vid-duration-btn\">\n                <span class=\"vid-duration-label\">" + (this._data.duration || "5") + "S</span>\n              </button>\n              <div class=\"floating-menu vid-duration-pop\">\n                <div class=\"vid-duration-title\">" + videoPanelText("duration") + "</div>\n                <input type=\"range\" class=\"vid-duration-slider\" min=\"4\" max=\"15\" step=\"1\" value=\"" + (this._data.duration || 5) + "\">\n                <div class=\"vid-duration-bounds\">\n                  <span class=\"vid-duration-min\">4S</span>\n                  <span class=\"vid-duration-max\">15S</span>\n                </div>\n              </div>\n            </div>" : "") + "\n          </div>\n          <div class=\"prompt-actions\">\n            <button type=\"button\" class=\"img-pill-btn rh-adv2-btn advanced-settings-icon-button\" data-tooltip=\"" + videoPanelText("advancedSettings") + "\" aria-label=\"" + videoPanelText("advancedSettings") + "\" aria-expanded=\"false\"" + (_0x30caa8 && !isRunningHubAiAppManifest2 ? "" : " hidden") + ">" + ADVANCED_SETTINGS_TUNE_ICON_MARKUP + "</button>\n            <div class=\"ui-schema-placement ui-schema-instance-slot\"" + (_0x542a37 && _0x35e911 ? "" : " hidden") + ">\n              " + _0x35e911 + "\n            </div>\n            <button type=\"button\" class=\"prompt-submit debug-wrench-btn\" title=\"" + videoPanelText("debugApiParams") + "\">\n              " + DEBUG_WRENCH_ICON_HTML + "\n            </button>\n                  <button type=\"button\" class=\"prompt-submit img-gen-btn\" " + (_0x354043 ? "disabled aria-disabled=\"true\" title=\"" + videoPanelText("modelUnavailable") + "\"" : _0x395748 ? "data-tooltip=\"" + getVideoCancelTooltip() + "\"" : "title=\"" + getVideoGenerateTitle() + "\"") + ">\n                    <svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"19\" x2=\"12\" y2=\"5\"/><polyline points=\"5 12 12 5 19 12\"/></svg>\n                  </button>\n          </div>";
      const _0x3fc802 = _0x289f40 ? "\n          <div class=\"rh-vram-adv-panel" + (isCustomAiAppManifest2 ? " show " + RH_AI_APP_PERSISTENT_ADVANCED_CLASS : "") + "\">\n            " + _0x289f40 + "\n          </div>\n        " : "";
      if (_0x360dc4) {
        this._decorateDreaminaFooter(element_2e20ea, _0x360dc4);
      }
      if (_0x3fc802) {
        element_2e20ea.insertAdjacentHTML("beforeend", _0x3fc802);
      }
      this.rhVramAdvPanelEl = element_2e20ea.querySelector(".rh-vram-adv-panel");
      this._uiSchemaCleanup?.();
      this._uiSchemaCleanup = _0x360dc4 ? bindUiSchemaFieldControls(element_2e20ea, {
        getNodeData: () => decorateSegmentRetakeParameterNodeData(this._getDreaminaEffectiveNodeData(store.getState?.().nodes?.[this.nodeId] || this._data || {})),
        commitFieldValue: (_0x28c55c, _0x5aba37, _0xb1b6ec) => this._commitDreaminaSchemaField(_0x28c55c, _0x5aba37, _0xb1b6ec)
      }) : bindModelUiSchemaControls(element_2e20ea, {
        nodeId: this.nodeId,
        nodeData: this._data,
        store: store,
        decorateNodeData: _0x30169c => decorateSegmentRetakeParameterNodeData(this._getRhVideoAdvancedSchemaNodeData(_0x30169c)),
        buildPatch: (_0x332d5e, _0x458ecc, _0x3ff4f7, _0x4e3bab) => {
          const _0x2f3a0a = String(_0x458ecc || "").trim();
          const _0x493e6a = store.getState?.() || {};
          const manifestInputPolicyEdgeIdsToRemove = getManifestInputPolicyEdgeIdsToRemove({
            latest: _0x332d5e,
            fieldId: _0x2f3a0a,
            value: _0x3ff4f7,
            inEdges: store.getIncomingEdges?.(this.nodeId) || [],
            nodes: _0x493e6a.nodes || {}
          });
          const _0x309e36 = Array.isArray(manifestInputPolicyEdgeIdsToRemove) ? manifestInputPolicyEdgeIdsToRemove : [];
          if (_0x309e36.length > 0) {
            const _0x6ae6aa = () => {
              _0x309e36.forEach(_0x417d6f => store.removeEdge?.(_0x417d6f));
            };
            if (typeof store.batch === "function") {
              store.batch(_0x6ae6aa);
            } else {
              _0x6ae6aa();
            }
          }
          return {
            ...buildRhWorkflowFieldPatch(_0x332d5e, _0x458ecc, _0x3ff4f7, _0x4e3bab),
            ...this._buildModelApiAspectRatioDisplayPatch(_0x332d5e, _0x458ecc, _0x3ff4f7, _0x4e3bab),
            ...this._buildRunningHubWorkflowAspectRatioDisplayPatch(_0x332d5e, _0x458ecc, _0x3ff4f7, _0x4e3bab)
          };
        },
        afterCommit: (_0x4a6676, _0x11f951, _0x42599b) => {
          const _0x452a68 = String(_0x4a6676 || "").trim();
          const panelModelManifest2 = getPanelModelManifest(_0x42599b);
          const _0x2e91d3 = manifestHelpVariantsReferenceField(panelModelManifest2, _0x452a68);
          const _0x4c4ae8 = manifestPromptVariantsReferenceField(panelModelManifest2, _0x452a68);
          const _0x3f7158 = manifestFixedSlotVisibilityReferencesField(panelModelManifest2, _0x452a68);
          if (_0x2e91d3 || _0x4c4ae8 || _0x3f7158) {
            this._data = {
              ...(this._data || {}),
              ...(_0x42599b || {})
            };
            if (_0x2e91d3) {
              this._syncGenerationNodeHelpTip?.();
            }
            if (_0x4c4ae8) {
              this._syncDreaminaPromptPlaceholder?.(this._data);
            }
            if (_0x3f7158) {
              this._renderRefBar?.();
            }
            this._updateSubmitButtonState?.();
          }
        }
      });
      if ((_0xe9bf93 && !isRunningHubAiAppManifest2 || isCustomAiAppManifest2) && this.rhVramAdvPanelEl) {
        this.rhVramAdvPanelEl.classList.add("show");
      }
      syncNodeFooterAdvancedButtonState(element_2e20ea);
      this.btnEl = element_2e20ea.querySelector(".img-gen-btn");
      this._bindFooterEvents(element_2e20ea);
    }
    _ensureVideoAdvancedPanel(element_2a11cf) {
      if (!element_2a11cf) {
        return null;
      }
      const element_5c2f36 = (this.rhVramAdvPanelEl && (typeof element_2a11cf.contains !== "function" || element_2a11cf.contains(this.rhVramAdvPanelEl)) ? this.rhVramAdvPanelEl : null) || element_2a11cf.querySelector?.(".rh-vram-adv-panel");
      const _data = store.getState?.().nodes?.[this.nodeId] || this._data || {};
      const isRhAiAppPanelModel2 = isRhAiAppPanelModel(_data);
      const isCustomAiAppManifest2 = isCustomAiAppManifest(getPanelModelManifest(_data));
      if (!this._hasVisibleVideoAdvancedControls(_data)) {
        element_5c2f36?.classList?.remove("show", RH_AI_APP_PERSISTENT_ADVANCED_CLASS);
        syncNodeFooterAdvancedButtonState(element_2a11cf);
        return null;
      }
      if (element_5c2f36) {
        this.rhVramAdvPanelEl = element_5c2f36;
        element_5c2f36.classList.toggle(RH_AI_APP_PERSISTENT_ADVANCED_CLASS, isCustomAiAppManifest2);
        if (isCustomAiAppManifest2) {
          element_5c2f36.classList.add("show");
        }
        if (isRhAiAppPanelModel2 && !isCustomAiAppManifest2) {
          element_5c2f36.classList.remove("show");
        }
        return element_5c2f36;
      }
      const _0x1d3ba7 = this._renderVideoAdvancedControlsHtml(_data);
      element_2a11cf.insertAdjacentHTML?.("beforeend", "\n          <div class=\"rh-vram-adv-panel" + (isCustomAiAppManifest2 ? " show " + RH_AI_APP_PERSISTENT_ADVANCED_CLASS : "") + "\">\n            " + _0x1d3ba7 + "\n          </div>\n        ");
      this.rhVramAdvPanelEl = element_2a11cf.querySelector?.(".rh-vram-adv-panel") || null;
      return this.rhVramAdvPanelEl;
    }
    _runVipRetryOnce(_0x4d58ae) {
      let _0x1be053 = false;
      return () => {
        if (_0x1be053) {
          return;
        }
        _0x1be053 = true;
        this._vipSelectionRetryInProgress = true;
        try {
          _0x4d58ae();
        } finally {
          this._vipSelectionRetryInProgress = false;
        }
      };
    }
    _guardVipSelection(_0x3fdd01, _0x51f474 = null, _0x55af3f = null) {
      const _0xa75edd = String(_0x3fdd01 || "");
      let _0x520a80 = "";
      let _0x4615a5 = _0x55af3f;
      if (typeof _0x51f474 === "function") {
        _0x4615a5 = _0x51f474;
      } else {
        _0x520a80 = String(_0x51f474 || "").trim();
      }
      if (!isVideoVipModel(_0xa75edd, _0x520a80)) {
        return true;
      }
      const isModelAllowedBySubscription = window.isModelAllowedBySubscription;
      const _0x28b21b = typeof isModelAllowedBySubscription === "function" ? isModelAllowedBySubscription(_0xa75edd, _0x520a80) : true;
      if (_0x28b21b) {
        return true;
      }
      if (this._vipSelectionRetryInProgress) {
        return false;
      }
      if (typeof window.openSubscriptionDialog === "function") {
        window.openSubscriptionDialog({
          modelId: _0xa75edd,
          provider: _0x520a80,
          onSuccess: _0x4615a5
        });
      } else {
        window.showToast?.(videoPanelText("vipRequired"), "warn");
      }
      return false;
    }
    _bindFooterEvents(element_1db7d2) {
      this._footerControllerCleanup?.();
      const element_18838f = element_1db7d2.querySelector(".img-model-btn-trigger");
      const element_3e5794 = element_1db7d2.querySelector(".img-model-menu");
      const _0xc99963 = {
        listenConfigChanges: false,
        getProviderProfileId: () => {
          const _data = store.getState?.()?.nodes?.[this.nodeId] || this._data || {};
          return _data.providerProfileId || _data.rhProviderProfileId || "";
        }
      };
      this._modelCredentialMenuCleanup?.();
      this._modelCredentialMenuCleanup = bindModelCredentialMenu(element_3e5794, _0xc99963);
      const _0x10ef3c = element_1db7d2.querySelector(".dreamina-task-model-btn");
      const element_5bcf4f = element_1db7d2.querySelector(".dreamina-task-model-menu");
      const _0x32ac96 = element_1db7d2.querySelector(".img-ratio-btn:not([data-ui-schema-menu-trigger])");
      const element_4bf4d2 = element_1db7d2.querySelector(".img-ratio-popup");
      const _0x12bded = element_1db7d2.querySelector(".img-ratio-label");
      const _0xc431e2 = element_1db7d2.querySelector(".img-ratio-icon-slot");
      const _0x5f33c3 = element_1db7d2.querySelector(".vid-mode-btn");
      const element_26f8aa = element_1db7d2.querySelector(".vid-mode-menu");
      const _0x3d9993 = element_1db7d2.querySelector(".vid-mode-label");
      const _0x467abc = element_1db7d2.querySelector(".vid-duration-btn");
      const element_15f9f1 = element_1db7d2.querySelector(".vid-duration-pop");
      const _0x127bf6 = element_1db7d2.querySelector(".vid-duration-slider");
      const _0x5731ca = element_1db7d2.querySelector(".vid-duration-label");
      const element_271e21 = element_1db7d2.querySelector(".rh-adv2-btn");
      const _0x225d7a = () => this._ensureVideoAdvancedPanel(element_1db7d2);
      const _0x2c7a2b = () => {
        element_4bf4d2?.classList.remove("show");
      };
      const _0x39d9e0 = () => {
        element_15f9f1?.classList.remove("show");
      };
      const _0x2c9245 = this._isDreaminaVideoNode(this._data);
      const _0x4da863 = decorateSegmentRetakeParameterNodeData(_0x2c9245 ? this._getDreaminaEffectiveNodeData(this._data) : this._getRhVideoAdvancedSchemaNodeData(this._data));
      syncModelUiSchemaControls(element_1db7d2, _0x4da863);
      const _0xdbeeaa = _0x4f2768 => {
        const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
        const {
          payload: payload,
          displayPatch = {}
        } = buildGenerationModelSelectionPayload({
          payload: _0x4f2768,
          store: store,
          nodeId: this.nodeId,
          nodeData: _data,
          fallbackNodeData: this._data,
          minSide: getAIGenerationNodeSize().width,
          inputKinds: ["image", "video"],
          resultMediaElement: this.videoEl,
          resultFields: VIDEO_DISPLAY_RATIO_RESULT_FIELDS
        });
        if (Object.keys(displayPatch).length > 0) {
          applyImageSchemaRatioResizeAnimation(this, {
            nodeId: this.nodeId,
            previewEl: this.previewEl,
            nodeData: _data,
            patch: displayPatch
          });
        }
        const _0x181b3d = {
          ...(store.getState().nodes?.[this.nodeId] || this._data || {}),
          ...payload
        };
        store.updateNodeData(this.nodeId, payload);
        this._data = _0x181b3d;
        rememberSegmentRetakeModelSelection(_data, _0x181b3d.model);
        this._lastFooterSig = "";
        this._renderFooter(element_1db7d2);
        return _0x181b3d;
      };
      const _0x542ba9 = () => store.getState().nodes?.[this.nodeId] || this._data || {};
      const _0x2e29b5 = ({
        model: _0x37fcbb,
        provider: _0x50325c,
        useRememberedRouteModel = false
      } = {}) => {
        const _0x1ddbc9 = String(_0x37fcbb || "").trim();
        if (!_0x1ddbc9) {
          return null;
        }
        const _0x257c3a = _0x542ba9();
        const _0x2e193d = this._getDreaminaEffectiveNodeData(_0x257c3a);
        const _0x134002 = this._syncDreaminaTaskState(_0x257c3a, {
          syncStore: false
        });
        const nodeData = _0x134002?.nodeData || _0x2e193d || _0x257c3a;
        const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0x1ddbc9, _0x50325c || nodeData?.provider || "dreamina");
        const resolvedTaskType = _0x134002?.resolvedTaskType || this._getResolvedDreaminaTaskType(nodeData, _0x134002?.summary);
        const routeMode = _0x134002?.routeMode || normalizeDreaminaVideoRouteMode(nodeData?.dreaminaRouteMode, nodeData?.mode);
        const _0x13f2a9 = _0x257c3a?.segmentRetake ? getDreaminaTaskModelMenuItems(resolvedTaskType, dreaminaStyleVideoProvider, {
          allowedModelIds: getSegmentRetakeAllowedModelIdsForNode(_0x257c3a)
        }) : [];
        const _0x1914ce = _0x13f2a9.some(_0x5e0074 => _0x5e0074.model === _0x1ddbc9) ? _0x1ddbc9 : _0x13f2a9[0]?.model || _0x1ddbc9;
        const dreaminaStyleVideoModelForTask = ensureDreaminaStyleVideoModelForTask(resolvedTaskType, _0x1914ce, dreaminaStyleVideoProvider) || _0x1914ce;
        const _0x4a1ecc = _0x13f2a9.length ? _0x1914ce : useRememberedRouteModel ? resolveDreaminaRememberedRouteModel(nodeData, {
          provider: dreaminaStyleVideoProvider,
          routeMode: routeMode,
          taskType: resolvedTaskType,
          fallbackModel: dreaminaStyleVideoModelForTask
        }) || dreaminaStyleVideoModelForTask : dreaminaStyleVideoModelForTask;
        const dreaminaStyleVideoResolution = normalizeDreaminaStyleVideoResolution(resolvedTaskType, _0x4a1ecc, nodeData?.resolution || nodeData?.videoSize, dreaminaStyleVideoProvider);
        const dreaminaStyleVideoDuration = normalizeDreaminaStyleVideoDuration(resolvedTaskType, _0x4a1ecc, nodeData?.duration, dreaminaStyleVideoProvider);
        const _0x3fe2ee = {
          provider: dreaminaStyleVideoProvider,
          model: _0x4a1ecc
        };
        return _0xdbeeaa({
          ..._0x3fe2ee,
          ...this._buildDreaminaModelSelectionParamPatch(nodeData, {
            model: _0x4a1ecc,
            provider: dreaminaStyleVideoProvider,
            taskType: resolvedTaskType,
            fallbackValues: {
              dreaminaRouteMode: routeMode,
              aspectRatio: nodeData?.aspectRatio,
              ...(dreaminaStyleVideoResolution ? {
                resolution: dreaminaStyleVideoResolution
              } : {}),
              duration: dreaminaStyleVideoDuration
            }
          })
        });
      };
      const _0x1562bb = bindLazyVideoModelMenu({
        trigger: element_18838f,
        menu: element_3e5794,
        getActiveModel: () => String(_0x542ba9()?.model || this._data?.model || "").trim() || getDefaultVideoModelId(),
        renderMenuHtml: _0x40ce1c => this._buildVideoModelMenuHtml(_0x40ce1c),
        onPrepared: _0x10957b => {
          syncModelCredentialMenu(_0x10957b, _0xc99963);
        }
      });
      if (element_18838f && element_3e5794) {
        element_18838f.addEventListener("click", event_489dea => {
          event_489dea.stopPropagation();
          const now = _0x1562bb.prepareNow();
          if (!now) {
            return;
          }
          const _0x1acdeb = !now.classList.contains("show");
          closeNodeFooterMenus(element_1db7d2, element_3e5794);
          element_5bcf4f?.classList.remove("show");
          now.classList.toggle("show", _0x1acdeb);
          if (_0x1acdeb) {
            activateMenuKeyboard(now);
          }
        });
      }
      if (_0x32ac96 && element_4bf4d2) {
        bindVideoPanelClick(_0x32ac96, "ratio-trigger", event_57c374 => {
          event_57c374.stopPropagation();
          if (_0x32ac96.disabled || !String(element_4bf4d2.innerHTML || "").trim()) {
            return;
          }
          element_4bf4d2.classList.toggle("show");
          element_3e5794.classList.remove("show");
          element_5bcf4f?.classList.remove("show");
          if (element_26f8aa) {
            element_26f8aa.classList.remove("show");
          }
          _0x39d9e0();
          _0x225d7a()?.classList.remove("show");
        });
      }
      if (_0x10ef3c && element_5bcf4f) {
        bindVideoPanelClick(_0x10ef3c, "dreamina-task-model-trigger", event_3c929b => {
          event_3c929b.stopPropagation();
          if (_0x10ef3c.disabled) {
            return;
          }
          element_5bcf4f.classList.toggle("show");
          element_3e5794.classList.remove("show");
          _0x2c7a2b();
          if (element_26f8aa) {
            element_26f8aa.classList.remove("show");
          }
          _0x39d9e0();
          _0x225d7a()?.classList.remove("show");
          if (element_5bcf4f.classList.contains("show")) {
            activateMenuKeyboard(element_5bcf4f);
          }
        });
      }
      if (_0x5f33c3 && element_26f8aa) {
        bindVideoPanelClick(_0x5f33c3, "mode-trigger", event_431985 => {
          event_431985.stopPropagation();
          element_26f8aa.classList.toggle("show");
          element_3e5794.classList.remove("show");
          element_5bcf4f?.classList.remove("show");
          _0x2c7a2b();
          _0x39d9e0();
          _0x225d7a()?.classList.remove("show");
          if (element_26f8aa.classList.contains("show")) {
            activateMenuKeyboard(element_26f8aa);
          }
        });
      }
      if (_0x467abc && element_15f9f1) {
        bindVideoPanelClick(_0x467abc, "duration-trigger", event_297603 => {
          event_297603.stopPropagation();
          element_15f9f1.classList.toggle("show");
          element_3e5794.classList.remove("show");
          element_5bcf4f?.classList.remove("show");
          _0x2c7a2b();
          if (element_26f8aa) {
            element_26f8aa.classList.remove("show");
          }
          _0x225d7a()?.classList.remove("show");
        });
      }
      const _0x5ce415 = () => {
        closeNodeFooterMenus(element_1db7d2);
      };
      element_3e5794?.addEventListener("click", event_5a1ba3 => {
        event_5a1ba3.stopPropagation();
        const element_1e290a = event_5a1ba3.target?.closest?.(".floating-menu-item");
        if (!element_1e290a || !element_3e5794.contains(element_1e290a)) {
          return;
        }
        if (element_1e290a.hasAttribute("data-node-menu-submenu")) {
          return;
        }
        if (element_1e290a.closest(".apimart-video-submenu")) {
          const value2 = element_1e290a.dataset.value || APIMART_DREAMINA_VIDEO_DEFAULT_MODEL;
          if (isApimartDreaminaVideoModel(value2, "apimart")) {
            _0x2e29b5({
              model: value2,
              provider: "apimart",
              useRememberedRouteModel: true
            });
            return;
          }
        }
        if (element_1e290a.closest(".runninghub-submenu")) {
          if (element_1e290a.dataset.disabled === "true") {
            window.showToast?.(videoPanelText("videoGenerationUnavailable"), "warn");
            _0x5ce415();
            return;
          }
          const value = element_1e290a.dataset.value;
          if (!value) {
            return;
          }
          const _0x4a6850 = this._runVipRetryOnce(() => element_1e290a.click());
          if (!this._guardVipSelection(value, _0x4a6850)) {
            _0x5ce415();
            return;
          }
          const provider = element_1e290a.dataset.provider || null;
          const _0x39150f = store.getState().nodes?.[this.nodeId] || {};
          const _0x10f22b = {
            model: value,
            provider: provider,
            providerProfileId: element_1e290a.dataset.credentialResolvedProviderProfileId || undefined
          };
          if (this._isRunninghubWorkflowModel(value, provider)) {
            Object.assign(_0x10f22b, buildVideoWorkflowModelSelectionPatch(_0x39150f, value, {
              preserveMaskTouchedState: true,
              v54FpsOptions: getRhV54FpsOptions()
            }));
          } else {
            const modelExecution = resolveModelExecution(value, {
              providerHint: provider
            });
            if (modelExecution?.modelManifest?.kind === "video" && modelExecution?.modelManifest?.adapterType === "modelApi") {
              Object.assign(_0x10f22b, buildVideoModelApiModelSelectionPatch(_0x39150f, modelExecution.canonicalModelId || value, provider || modelExecution?.modelManifest?.provider || null, _0x10f22b));
            }
          }
          _0xdbeeaa(_0x10f22b);
          return;
        }
        if (element_1e290a.dataset.disabled === "true") {
          window.showToast?.(videoPanelText("videoGenerationUnavailable"), "warn");
          _0x5ce415();
          return;
        }
        const value = element_1e290a.dataset.value;
        if (!value) {
          return;
        }
        const provider = element_1e290a.dataset.provider || "dreamina";
        if (isDreaminaStyleVideoModel(value, provider)) {
          const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(value, provider);
          const _0xbcdc6c = this._runVipRetryOnce(() => element_1e290a.click());
          if (!this._guardVipSelection(value, dreaminaStyleVideoProvider, _0xbcdc6c)) {
            _0x5ce415();
            return;
          }
          _0x2e29b5({
            model: value,
            provider: dreaminaStyleVideoProvider,
            useRememberedRouteModel: true
          });
          return;
        }
        const _0x281fda = this._runVipRetryOnce(() => element_1e290a.click());
        if (!this._guardVipSelection(value, _0x281fda)) {
          _0x5ce415();
          return;
        }
        const _0x5c9820 = {
          model: value
        };
        _0x5c9820.provider = element_1e290a.dataset.provider || null;
        const _0x5298fa = store.getState().nodes?.[this.nodeId] || {};
        if (this._isRunninghubWorkflowModel(value, _0x5c9820.provider)) {
          Object.assign(_0x5c9820, buildVideoWorkflowModelSelectionPatch(_0x5298fa, value, {
            v54FpsOptions: getRhV54FpsOptions()
          }));
        } else {
          const modelExecution = resolveModelExecution(value, {
            providerHint: _0x5c9820.provider
          });
          if (modelExecution?.modelManifest?.kind === "video" && modelExecution?.modelManifest?.adapterType === "modelApi") {
            Object.assign(_0x5c9820, buildVideoModelApiModelSelectionPatch(_0x5298fa, modelExecution.canonicalModelId || value, _0x5c9820.provider || modelExecution?.modelManifest?.provider || null, _0x5c9820));
          }
        }
        if (value.includes("seedance") && (!this._data.resolution || this._data.resolution !== "720p")) {
          _0x5c9820.resolution = "720p";
        }
        _0xdbeeaa(_0x5c9820);
      });
      element_5bcf4f?.querySelectorAll(".floating-menu-item").forEach(_0x183897 => bindVideoPanelClick(_0x183897, "dreamina-task-model-item", () => {
        if (_0x183897.dataset.disabled === "true") {
          window.showToast?.(videoPanelText("smartMultiframeUnavailable"), "warn");
          element_5bcf4f.classList.remove("show");
          return;
        }
        const _0xb1fff0 = String(_0x183897.dataset.value || "").trim();
        if (!_0xb1fff0) {
          return;
        }
        const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0xb1fff0, _0x183897.dataset.provider || this._data?.provider || "dreamina");
        const _0x4488ff = this._runVipRetryOnce(() => _0x183897.click());
        if (!this._guardVipSelection(_0xb1fff0, dreaminaStyleVideoProvider, _0x4488ff)) {
          element_5bcf4f.classList.remove("show");
          return;
        }
        _0x2e29b5({
          model: _0xb1fff0,
          provider: dreaminaStyleVideoProvider,
          useRememberedRouteModel: false
        });
      }));
      if (element_271e21) {
        bindVideoPanelClick(element_271e21, "rh-advanced-trigger", event_5182ef => {
          event_5182ef.stopPropagation();
          const element_5e969e = _0x225d7a();
          if (!element_5e969e) {
            return;
          }
          const _0x37f6a4 = !element_5e969e.classList.contains("show");
          element_5e969e.classList.toggle("show", _0x37f6a4);
          element_271e21.setAttribute?.("aria-expanded", String(_0x37f6a4));
          element_3e5794.classList.remove("show");
          _0x2c7a2b();
          if (element_26f8aa) {
            element_26f8aa.classList.remove("show");
          }
          _0x39d9e0();
        });
        const _0x3b68e3 = _0x225d7a();
        if (_0x3b68e3) {
          bindVideoPanelClick(_0x3b68e3, "rh-advanced-panel-stop", event_1e67bd => event_1e67bd.stopPropagation());
        }
      }
      if (element_26f8aa && _0x3d9993) {
        element_26f8aa.querySelectorAll(".floating-menu-item").forEach(_0x3189a8 => bindVideoPanelClick(_0x3189a8, "mode-item", () => {
          if (_0x2c9245) {
            const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0x3189a8.dataset.routeMode || _0x3189a8.dataset.value);
            if (!dreaminaVideoRouteMode) {
              return;
            }
            this._commitDreaminaRouteMode(dreaminaVideoRouteMode, this._data);
            element_26f8aa.classList.remove("show");
            return;
          }
          const value = _0x3189a8.dataset.value;
          store.updateNodeData(this.nodeId, {
            mode: value
          });
          _0x3d9993.textContent = getVideoModeLabel(value);
          element_26f8aa.classList.remove("show");
          element_26f8aa.querySelectorAll(".floating-menu-item").forEach(element_4f95c9 => element_4f95c9.classList.toggle("active", element_4f95c9 === _0x3189a8));
        }));
      }
      if (_0x2c9245 && element_26f8aa) {
        const _0x4115b0 = () => {
          const _0x1d58d6 = [];
          element_26f8aa.querySelectorAll(".dreamina-transition-prompt").forEach(_0x2aea91 => {
            const _0x373366 = Number(_0x2aea91.dataset.index);
            if (Number.isFinite(_0x373366)) {
              _0x1d58d6[_0x373366] = _0x2aea91.value;
            }
          });
          const _0xa06a46 = [];
          element_26f8aa.querySelectorAll(".dreamina-transition-duration").forEach(_0x599146 => {
            const _0x5de5ee = Number(_0x599146.dataset.index);
            if (Number.isFinite(_0x5de5ee)) {
              _0xa06a46[_0x5de5ee] = _0x599146.value;
            }
          });
          store.updateNodeData(this.nodeId, {
            dreaminaTransitionPrompts: _0x1d58d6,
            dreaminaTransitionDurations: _0xa06a46
          });
        };
        element_26f8aa.querySelectorAll(".dreamina-transition-prompt").forEach(element_46bcba => {
          element_46bcba.addEventListener("input", _0x4115b0);
          element_46bcba.addEventListener("click", event_4d64ee => event_4d64ee.stopPropagation());
        });
        element_26f8aa.querySelectorAll(".dreamina-transition-duration").forEach(element_364cc2 => {
          element_364cc2.addEventListener("input", _0x4115b0);
          element_364cc2.addEventListener("change", _0x4115b0);
          element_364cc2.addEventListener("click", event_21b952 => event_21b952.stopPropagation());
        });
      }
      if (_0x127bf6 && _0x5731ca) {
        bindVideoPanelInput(_0x127bf6, "duration-slider", () => {
          if (_0x2c9245) {
            const _0x44e33b = this._syncDreaminaTaskState(this._data, {
              syncStore: false
            });
            const resolvedTaskType = _0x44e33b?.resolvedTaskType || this._getResolvedDreaminaTaskType();
            const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(this._data?.model, this._data?.provider);
            const dreaminaStyleVideoModelForTask = ensureDreaminaStyleVideoModelForTask(resolvedTaskType, this._data?.model, dreaminaStyleVideoProvider);
            const dreaminaStyleVideoDuration = normalizeDreaminaStyleVideoDuration(resolvedTaskType, dreaminaStyleVideoModelForTask, _0x127bf6.value, dreaminaStyleVideoProvider);
            _0x5731ca.textContent = dreaminaStyleVideoDuration + "S";
            this._commitDreaminaParamValues({
              duration: dreaminaStyleVideoDuration
            }, this._data);
            return;
          }
          const value = _0x127bf6.value;
          _0x5731ca.textContent = value + "S";
          store.updateNodeData(this.nodeId, {
            duration: parseInt(value, 10)
          });
        });
      }
      if (_0x12bded) {
        element_4bf4d2?.querySelectorAll(".img-rp-quality-item").forEach(element_321fd1 => bindVideoPanelClick(element_321fd1, "ratio-quality-item", () => {
          if (element_321fd1.hasAttribute("disabled")) {
            return;
          }
          if (element_321fd1.closest("[data-ui-schema-field]")) {
            return;
          }
          if (_0x2c9245 && element_321fd1.dataset.dreaminaKind === "resolution") {
            const _0x33a48d = String(element_321fd1.dataset.value || "").trim();
            if (!_0x33a48d) {
              return;
            }
            this._commitDreaminaParamValues({
              resolution: _0x33a48d
            }, this._data);
            const _0x2d67d0 = {
              ...this._getDreaminaEffectiveNodeData(store.getState().nodes?.[this.nodeId] || this._data || {})
            };
            const _0x597a8b = this._getDreaminaRatioDisplayState(_0x2d67d0);
            _0x12bded.textContent = _0x597a8b?.ratioLabelText || formatVideoRatioResolutionLabel(_0x2d67d0.aspectRatio || "1:1", _0x33a48d);
            if (_0xc431e2) {
              _0xc431e2.innerHTML = this._getRatioIconHTML(_0x597a8b?.ratioIconLabel || _0x2d67d0.aspectRatio || "1:1");
            }
            const parentElement = element_321fd1.parentElement;
            parentElement?.querySelectorAll(".img-rp-quality-item").forEach(element_503e8f => element_503e8f.classList.remove("active"));
            element_321fd1.classList.add("active");
            return;
          }
          store.updateNodeData(this.nodeId, {
            resolution: element_321fd1.dataset.value
          });
          _0x12bded.textContent = formatVideoRatioResolutionLabel(this._data.aspectRatio, element_321fd1.dataset.value);
          const parentElement = element_321fd1.parentElement;
          parentElement?.querySelectorAll(".img-rp-quality-item").forEach(element_4b9535 => element_4b9535.classList.remove("active"));
          element_321fd1.classList.add("active");
        }));
      }
      const _0x2595ad = _0x25d72c => {
        const _0x7a3a33 = String(_0x25d72c || "").trim();
        if (!_0x7a3a33 || _0x7a3a33 === "自适应") {
          return {
            w: 1,
            h: 1,
            label: "自适应"
          };
        }
        const _0x4a618d = _0x7a3a33.match(/^(\d+(?:\.\d+)?)\s*:\s*(\d+(?:\.\d+)?)$/);
        if (!_0x4a618d) {
          return null;
        }
        return {
          w: parseFloat(_0x4a618d[1]),
          h: parseFloat(_0x4a618d[2]),
          label: _0x4a618d[1] + ":" + _0x4a618d[2]
        };
      };
      const _0x3e9509 = (_0x3df20a = "", _0x4f09c8 = false) => {
        const _0x231a8b = String(_0x3df20a || "").trim();
        const _0x213bce = !!_0x4f09c8 || _0x231a8b === "自适应";
        element_1db7d2.querySelectorAll(".img-rp-ratio-item:not([data-ui-schema-value]),.img-rp-large-adaptive:not([data-ui-schema-value])").forEach(element_b967e => element_b967e.classList.remove("active"));
        if (_0x213bce) {
          element_1db7d2.querySelector(".img-rp-large-adaptive:not([data-ui-schema-value])")?.classList.add("active");
          return;
        }
        element_1db7d2.querySelectorAll(".img-rp-ratio-item:not([data-ui-schema-value])").forEach(element_500614 => element_500614.classList.toggle("active", String(element_500614.dataset.label || "").trim() === _0x231a8b));
      };
      const _0x18f469 = (_0x1b5425, _0x270675, _0x12ddf1, _0x255dac = {}) => {
        const _0x363fbc = _0x255dac?.persistAspectRatio !== false;
        const _0xde52ca = _0x255dac?.forceManualDisplaySize === true;
        const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
        if (!_0xde52ca && _data?.[GENERATION_MANUAL_DISPLAY_SIZE_FIELD] === true) {
          return;
        }
        const width2 = _data.width || this._data.width || 300;
        const height2 = _data.height || this._data.height || 300;
        const aIGenerationNodeSize = getAIGenerationNodeSize(_0x1b5425, _0x270675);
        const width = aIGenerationNodeSize.width;
        const height = aIGenerationNodeSize.height;
        const _0x2bc19f = width - width2;
        const _0x41848d = height - height2;
        if (_0x2bc19f !== 0 || _0x41848d !== 0) {
          armImageSchemaRatioResizeAnimation(this, this.nodeId, GENERATION_RATIO_RESIZE_ANIMATION_MS);
        }
        const _0x25ccd5 = {
          width: width,
          height: height,
          x: Math.round((_data.x ?? this._data.x ?? 0) - _0x2bc19f / 2),
          y: Math.round((_data.y ?? this._data.y ?? 0) - _0x41848d)
        };
        if (_0xde52ca) {
          _0x25ccd5[GENERATION_MANUAL_DISPLAY_SIZE_FIELD] = false;
        }
        if (_0x363fbc) {
          if (this._isDreaminaVideoNode(this._data)) {
            Object.assign(_0x25ccd5, this._buildDreaminaParamPatch(this._data, {
              aspectRatio: _0x12ddf1
            }));
          } else {
            _0x25ccd5.aspectRatio = _0x12ddf1;
          }
        }
        store.updateNodeData(this.nodeId, _0x25ccd5);
        const _0x4250d5 = store.getState().nodes?.[this.nodeId] || {
          ..._data,
          ..._0x25ccd5
        };
        this._data = _0x4250d5;
        const _0x5ac1f8 = this._getDreaminaRatioDisplayState(_0x4250d5);
        const footerEl = this.footerEl || element_1db7d2;
        const ratioLabelText = _0x5ac1f8?.ratioLabelText || formatVideoRatioResolutionLabel(_0x12ddf1, _0x4250d5.resolution || "1080p");
        const _0xc1c452 = this._getRatioIconHTML(_0x5ac1f8?.ratioIconLabel || _0x12ddf1);
        syncLegacyVideoRatioFooter({
          footer: footerEl,
          fallbackLabel: _0x12bded,
          fallbackIconSlot: _0xc431e2,
          labelText: ratioLabelText,
          iconHtml: _0xc1c452
        });
        restoreLegacyVideoRatioPopupAfterSync({
          footer: footerEl,
          fallbackPopup: element_4bf4d2
        });
        animateImageSchemaRatioResizeFlip(this, {
          nodeId: this.nodeId,
          previewEl: this.previewEl,
          nodeData: {
            width: width2,
            height: height2
          },
          patch: {
            width: width,
            height: height
          },
          ms: GENERATION_RATIO_RESIZE_ANIMATION_MS,
          deferStart: false
        });
      };
      const _0x4e1348 = (_0x541f18, _0x1788cc = {}) => {
        const _0x1ae714 = _0x2595ad(_0x541f18);
        if (!_0x1ae714) {
          return;
        }
        _0x18f469(_0x1ae714.w, _0x1ae714.h, _0x1ae714.label, _0x1788cc);
        _0x3e9509(_0x1ae714.label, false);
      };
      if (!_0x2c9245) {
        element_1db7d2.querySelectorAll(".img-rp-ratio-item:not([data-ui-schema-value])").forEach(element_58087d => bindVideoPanelClick(element_58087d, "ratio-item", () => {
          if (element_58087d.hasAttribute("disabled") || element_58087d.classList.contains("disabled") || element_58087d.getAttribute("aria-disabled") === "true") {
            return;
          }
          _0x4e1348(element_58087d.dataset.label, {
            forceManualDisplaySize: true
          });
        }));
      }
      const _0x13a449 = (_0x225547 = {}) => {
        const state = store.getState();
        const _0x260b04 = state.nodes?.[this.nodeId];
        const _0x55ad40 = String(_0x260b04?.model || "");
        const adaptiveRatio = getRunningHubVideoParameterPanelPolicy(_0x55ad40).adaptiveRatio || {};
        let incomingEdges = store.getIncomingEdges(this.nodeId);
        if (adaptiveRatio.scopeTargetEdges === true) {
          incomingEdges = incomingEdges.filter(_0x3ec679 => _0x3ec679?.targetId === this.nodeId);
        }
        incomingEdges = incomingEdges.filter(_0x265c73 => {
          const _0x5644e1 = String(_0x265c73?.refSlot || "").toLowerCase();
          if (_0x5644e1.includes("mask")) {
            return false;
          }
          const effectiveInputKind = resolveEffectiveInputKind(state.nodes?.[_0x265c73?.sourceId], _0x265c73);
          return effectiveInputKind === "image" || effectiveInputKind === "video";
        });
        const _0x3993a1 = (_0x43819a, _0x139973) => {
          const _0xde205a = Number(_0x43819a);
          const _0x2017ce = Number(_0x139973);
          if (!Number.isFinite(_0xde205a) || !(_0xde205a > 0)) {
            return false;
          }
          if (!Number.isFinite(_0x2017ce) || !(_0x2017ce > 0)) {
            return false;
          }
          _0x18f469(_0xde205a, _0x2017ce, "自适应", _0x225547);
          return true;
        };
        if (incomingEdges.length > 0) {
          const videoAdaptiveRatioSource = resolveVideoAdaptiveRatioSource({
            inEdges: incomingEdges,
            nodes: state.nodes,
            nodeData: _0x260b04,
            adaptivePolicy: adaptiveRatio
          });
          if (videoAdaptiveRatioSource.fallbackSquare) {
            _0x18f469(1, 1, "自适应", _0x225547);
            return;
          }
          const edge = videoAdaptiveRatioSource.edge;
          if (!edge) {
            return;
          }
          const sourceId = edge.sourceId;
          const _0x23c351 = state.nodes[sourceId];
          const generationRatioSizeWithDom = getGenerationRatioSizeWithDom({
            nodeId: sourceId,
            nodeData: _0x23c351,
            edge: edge,
            includeNodeFrame: true
          });
          if (_0x3993a1(generationRatioSizeWithDom?.width, generationRatioSizeWithDom?.height)) {
            return;
          }
          const _0x36f46e = String(_0x23c351?.type || "");
          const _0x28375c = _0x36f46e === "ai-video" || _0x36f46e === "source-video" || _0x36f46e === "video";
          if (_0x28375c) {
            const displayedMediaSizeFromNode = getDisplayedMediaSizeFromNode(sourceId, "video");
            const _0x46b94a = Number(displayedMediaSizeFromNode?.w || 0);
            const _0x5351a2 = Number(displayedMediaSizeFromNode?.h || 0);
            if (_0x3993a1(_0x46b94a, _0x5351a2)) {
              return;
            }
            const _0x3fe561 = Number(edge?.sourceMediaW || 0);
            const _0x238e93 = Number(edge?.sourceMediaH || 0);
            if (_0x3993a1(_0x3fe561, _0x238e93)) {
              return;
            }
            const _0x148635 = Number(_0x23c351?.mainVideoIndex);
            const _0x5563ab = Number.isFinite(_0x148635) ? Math.max(0, Math.trunc(_0x148635)) : 0;
            const _0x181d24 = Array.isArray(_0x23c351?.videos) ? _0x23c351.videos : [];
            let _0x58e029 = _0x5563ab;
            const _0x36c4d0 = String(edge?.sourceMediaKey || "").trim();
            if (_0x36c4d0 && _0x181d24.length) {
              const index = _0x181d24.findIndex(_0x2cc848 => {
                const _0x5f5c04 = String(_0x2cc848?.localPath || "").trim() || String(_0x2cc848?.videoUrl || "").trim();
                return _0x5f5c04 === _0x36c4d0;
              });
              if (index >= 0) {
                _0x58e029 = index;
              }
            }
            const _0x4851e5 = _0x181d24[_0x58e029];
            const _0xeffe15 = Number(_0x4851e5?.videoWidth || 0);
            const _0x5b539d = Number(_0x4851e5?.videoHeight || 0);
            if (_0x3993a1(_0xeffe15, _0x5b539d)) {
              return;
            }
            const _0x4b35f3 = Number(_0x23c351?.selectedVideoWidth || 0);
            const _0x1b0797 = Number(_0x23c351?.selectedVideoHeight || 0);
            if (_0x3993a1(_0x4b35f3, _0x1b0797)) {
              return;
            }
            const _0x55e4ef = ++this._adaptiveSrcRetryToken;
            setTimeout(() => {
              if (_0x55e4ef !== this._adaptiveSrcRetryToken) {
                return;
              }
              const _0x1c23bc = store.getState().nodes?.[this.nodeId];
              if (!_0x1c23bc) {
                return;
              }
              const _0x4d4f86 = this._getDreaminaEffectiveNodeData(_0x1c23bc);
              if (String(_0x4d4f86.aspectRatio || "自适应") !== "自适应") {
                return;
              }
              const _0x49a39f = store.getState().nodes?.[sourceId];
              if (_0x49a39f) {
                const _0x29f0f8 = Number(edge?.sourceMediaW || 0);
                const _0x328582 = Number(edge?.sourceMediaH || 0);
                if (_0x3993a1(_0x29f0f8, _0x328582)) {
                  return;
                }
                const _0xfc0480 = Number(_0x49a39f.mainVideoIndex);
                const _0x33474e = Number.isFinite(_0xfc0480) ? Math.max(0, Math.trunc(_0xfc0480)) : 0;
                const _0x45c9a8 = Array.isArray(_0x49a39f.videos) ? _0x49a39f.videos : [];
                let _0x534a2b = _0x33474e;
                const _0x3cb891 = String(edge?.sourceMediaKey || "").trim();
                if (_0x3cb891 && _0x45c9a8.length) {
                  const index = _0x45c9a8.findIndex(_0x47fb37 => {
                    const _0xe47aec = String(_0x47fb37?.localPath || "").trim() || String(_0x47fb37?.videoUrl || "").trim();
                    return _0xe47aec === _0x3cb891;
                  });
                  if (index >= 0) {
                    _0x534a2b = index;
                  }
                }
                const _0x29ce6c = _0x45c9a8[_0x534a2b];
                const _0x4af68f = Number(_0x29ce6c?.videoWidth || 0);
                const _0x723a36 = Number(_0x29ce6c?.videoHeight || 0);
                if (_0x3993a1(_0x4af68f, _0x723a36)) {
                  return;
                }
                const _0x47721d = Number(_0x49a39f.selectedVideoWidth || 0);
                const _0x394c1e = Number(_0x49a39f.selectedVideoHeight || 0);
                if (_0x3993a1(_0x47721d, _0x394c1e)) {
                  return;
                }
              }
              const displayedMediaSizeFromNode2 = getDisplayedMediaSizeFromNode(sourceId, "video");
              const _0x263a9a = Number(displayedMediaSizeFromNode2?.w || 0);
              const _0x1be06e = Number(displayedMediaSizeFromNode2?.h || 0);
              if (_0x263a9a > 0 && _0x1be06e > 0) {
                _0x18f469(_0x263a9a, _0x1be06e, "自适应", _0x225547);
              }
            }, 160);
            _0x18f469(1, 1, "自适应", _0x225547);
            return;
          }
          const displayedMediaSizeFromNode = getDisplayedMediaSizeFromNode(sourceId, "image");
          const _0x470190 = Number(displayedMediaSizeFromNode?.w || 0);
          const _0x31e0e3 = Number(displayedMediaSizeFromNode?.h || 0);
          if (_0x3993a1(_0x470190, _0x31e0e3)) {
            return;
          }
          if (_0x23c351) {
            const _0xf1dbab = Number(_0x23c351.width || 0);
            const _0x1aeedb = Number(_0x23c351.height || 0);
            if (_0x3993a1(_0xf1dbab, _0x1aeedb)) {
              return;
            }
          }
          _0x18f469(1, 1, "自适应", _0x225547);
          return;
        }
        const _0x4cd675 = Boolean(_0x260b04?.videos && _0x260b04.videos.length || _0x260b04?.localPath || _0x260b04?.thumbUrl || _0x260b04?.videoUrl || _0x260b04?.src);
        if (_0x4cd675) {
          const videoWidth = this.videoEl?.videoWidth || 0;
          const videoHeight = this.videoEl?.videoHeight || 0;
          if (_0x3993a1(videoWidth, videoHeight)) {
            return;
          }
          return;
        }
        _0x18f469(1, 1, "自适应", _0x225547);
      };
      this._runAdaptiveRatio = (_0x60f7c3 = {}) => {
        const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
        const _0x19af7c = element_1db7d2.querySelector(".img-rp-large-adaptive:not([data-ui-schema-value])");
        if (this._isDreaminaVideoNode(_data)) {
          this._commitDreaminaSchemaAspectRatio("自适应", _data, _0x60f7c3);
          _0x3e9509("自适应", true);
          _0x19af7c?.classList.add("active");
          return;
        }
        _0x13a449(_0x60f7c3);
        _0x3e9509("自适应", true);
        _0x19af7c?.classList.add("active");
      };
      this._applyStoredAspectRatio = () => {
        const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
        const _0x190b60 = this._getDreaminaRatioDisplayState(_data);
        const _0x3efe4c = String(_0x190b60?.currentRatio || "").trim() || "自适应";
        if (_0x3efe4c === "自适应") {
          this._runAdaptiveRatio?.();
          return;
        }
        _0x4e1348(_0x3efe4c, {
          persistAspectRatio: true
        });
      };
      this._applyDreaminaSchemaAspectRatio = _0xbb22b7 => {
        const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
        this._commitDreaminaSchemaAspectRatio(_0xbb22b7, _data, {
          forceManualDisplaySize: true
        });
      };
      const _0x1ebd85 = element_1db7d2.querySelector(".img-rp-large-adaptive:not([data-ui-schema-value])");
      if (_0x1ebd85 && !_0x2c9245) {
        bindVideoPanelClick(_0x1ebd85, "adaptive-ratio", () => this._runAdaptiveRatio({
          forceManualDisplaySize: true
        }));
      }
      bindVideoPanelClick(this.btnEl, "submit", () => {
        flushPromptHtmlCommit(this);
        this._handleGenerateOrCancel();
      });
      const _0x1bf0c9 = element_1db7d2.querySelector(".debug-wrench-btn");
      _0x1bf0c9?.addEventListener("click", event_2c75a9 => {
        event_2c75a9.stopPropagation();
        if (globalThis.window?.DEV_MODE !== true) {
          return;
        }
        flushPromptHtmlCommit(this);
        openDebugRequestWindow({
          prepare: async () => {
            const _0x5b0a21 = await this._buildPayload();
            if (!_0x5b0a21) {
              throw new Error("请先填写提示词或连接参考素材。");
            }
            try {
              return buildFinalApiDebugPreview(await api.buildGenerateVideoRequest(_0x5b0a21));
            } finally {
              releasePayloadObjectUrlLease(_0x5b0a21);
            }
          }
        });
      });
      const _0x2234ea = bindNodeFooterController(element_1db7d2, {
        onDocumentClick: (_0x57b447, {
          isInsideRoot: _0x61cbb4
        }) => {
          const footerEl = this.footerEl;
          if (!footerEl) {
            return;
          }
          if (_0x61cbb4) {
            closeNodeFooterMenus(footerEl);
          }
          footerEl.querySelector(".img-model-menu")?.classList.remove("show");
          footerEl.querySelector(".dreamina-task-model-menu")?.classList.remove("show");
          const _0x4df560 = footerEl.querySelector(".img-ratio-popup");
          _0x4df560?.classList.remove("show");
          footerEl.querySelector(".vid-mode-menu")?.classList.remove("show");
          const _0x3b1958 = footerEl.querySelector(".vid-duration-pop");
          _0x3b1958?.classList.remove("show");
          const _0x20fbe4 = footerEl.querySelector(".rh-vram-adv-panel");
          if (!_0x20fbe4?.classList?.contains?.(RH_AI_APP_PERSISTENT_ADVANCED_CLASS)) {
            _0x20fbe4?.classList.remove("show");
          }
          syncNodeFooterAdvancedButtonState(footerEl);
        }
      });
      const _0x416a25 = () => {
        _0x1562bb.destroy();
        _0x2234ea();
      };
      this._footerControllerCleanup = bindGenerationNodeCredentialLifecycle(this, _0x416a25);
      if (element_4bf4d2) {
        bindVideoPanelClick(element_4bf4d2, "ratio-popup-stop", event_22c122 => event_22c122.stopPropagation());
      }
      if (element_15f9f1) {
        bindVideoPanelClick(element_15f9f1, "duration-popup-stop", event_1c36fd => event_1c36fd.stopPropagation());
      }
      if (element_26f8aa) {
        bindVideoPanelClick(element_26f8aa, "mode-menu-stop", event_19488e => event_19488e.stopPropagation());
      }
      if (element_5bcf4f) {
        bindVideoPanelClick(element_5bcf4f, "dreamina-task-model-menu-stop", event_395e77 => event_395e77.stopPropagation());
      }
    }
    _isDreaminaVideoNode(payload = this._data) {
      return isDreaminaStyleVideoModel(payload?.model, payload?.provider);
    }
    _getDreaminaEffectiveNodeData(_0x4d319d = this._data) {
      return getDreaminaEffectiveNodeData(_0x4d319d);
    }
    _buildDreaminaParamPatch(_0xd12c3c = this._data, _0x3d67cc = {}) {
      return buildDreaminaParamPatch(_0xd12c3c, _0x3d67cc);
    }
    _buildDreaminaModelSelectionParamPatch(_0x5e5534 = this._data, _0x4e3dfc = {}) {
      return buildDreaminaModelSelectionParamPatch(_0x5e5534, _0x4e3dfc);
    }
    _commitDreaminaParamValues(_0x452fa1 = {}, _0x19efa9 = this._data, _0x31df87 = {}) {
      const _0x5c36fb = this._getDreaminaEffectiveNodeData(_0x19efa9) || this._getDreaminaEffectiveNodeData(store.getState().nodes?.[this.nodeId] || this._data || {});
      const _0x3a0047 = {
        ..._0x5c36fb,
        ..._0x31df87
      };
      const _0xe676e5 = this._buildDreaminaParamPatch(_0x3a0047, _0x452fa1);
      const _0x160ce1 = {
        ...(_0x31df87 && typeof _0x31df87 === "object" ? _0x31df87 : {}),
        ..._0xe676e5
      };
      store.updateNodeData(this.nodeId, _0x160ce1);
      this._data = this._getDreaminaEffectiveNodeData({
        ..._0x5c36fb,
        ..._0x160ce1
      });
      return this._data;
    }
    _commitDreaminaRouteMode(_0x38beb3, _0x4a02b0 = this._data) {
      const state = store.getState();
      const dreaminaRouteModeUpdate = buildDreaminaRouteModeUpdate({
        nextRouteMode: _0x38beb3,
        baseNodeData: _0x4a02b0,
        incoming: store.getIncomingEdges(this.nodeId) || [],
        nodes: state.nodes || {}
      });
      if (dreaminaRouteModeUpdate.disabled) {
        window.showToast?.(videoPanelText("smartMultiframeUnavailable"), "warn");
        this._data = dreaminaRouteModeUpdate.nodeData;
        return this._data;
      }
      const _0x581a8f = Array.isArray(dreaminaRouteModeUpdate.edgeIdsToRemove) ? dreaminaRouteModeUpdate.edgeIdsToRemove : [];
      const patch = dreaminaRouteModeUpdate.patch || {};
      if (_0x581a8f.length > 0 || Object.keys(patch).length > 0) {
        store.batch(() => {
          _0x581a8f.forEach(_0x376ff1 => store.removeEdge(_0x376ff1));
          if (Object.keys(patch).length > 0) {
            store.updateNodeData(this.nodeId, patch);
          }
        });
      }
      this._data = dreaminaRouteModeUpdate.nodeData || this._getDreaminaEffectiveNodeData({
        ..._0x4a02b0,
        ...patch
      });
      return this._data;
    }
    _commitDreaminaSchemaField(_0x5d3e92, _0x5c917b, _0x3efe51 = this._data) {
      const _0x57627c = String(_0x5d3e92 || "").trim();
      const _0xb72508 = this._getDreaminaEffectiveNodeData(_0x3efe51);
      if (_0x57627c === "dreaminaRouteMode") {
        return this._commitDreaminaRouteMode(_0x5c917b, _0xb72508);
      }
      const _0xaf5c65 = this._getResolvedDreaminaTaskType(_0xb72508);
      const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0xb72508?.model, _0xb72508?.provider);
      const dreaminaStyleVideoModelForTask = ensureDreaminaStyleVideoModelForTask(_0xaf5c65, _0xb72508?.model, dreaminaStyleVideoProvider);
      if (_0x57627c === "resolution") {
        const dreaminaStyleVideoResolution = normalizeDreaminaStyleVideoResolution(_0xaf5c65, dreaminaStyleVideoModelForTask, _0x5c917b, dreaminaStyleVideoProvider);
        return this._commitDreaminaParamValues({
          resolution: dreaminaStyleVideoResolution
        }, _0xb72508);
      }
      if (_0x57627c === "duration") {
        const dreaminaStyleVideoDuration = normalizeDreaminaStyleVideoDuration(_0xaf5c65, dreaminaStyleVideoModelForTask, _0x5c917b, dreaminaStyleVideoProvider);
        return this._commitDreaminaParamValues({
          duration: dreaminaStyleVideoDuration
        }, _0xb72508);
      }
      if (_0x57627c === "aspectRatio") {
        return this._commitDreaminaSchemaAspectRatio(_0x5c917b, _0xb72508, {
          forceManualDisplaySize: true
        });
      }
      const uiSchemaParamPatch = buildUiSchemaParamPatch(_0xb72508, _0x57627c, _0x5c917b);
      store.updateNodeData(this.nodeId, uiSchemaParamPatch);
      this._data = this._getDreaminaEffectiveNodeData({
        ..._0xb72508,
        ...uiSchemaParamPatch
      });
      return this._data;
    }
    _normalizeDreaminaNodeData(_0x493db4, _0x480a7f = {}) {
      const _0x4028a2 = _0x480a7f?.syncStore !== false;
      const _0x3683f4 = this._getDreaminaEffectiveNodeData(_0x493db4);
      const dreaminaStyleVideoNodeNormalizationPatch = buildDreaminaStyleVideoNodeNormalizationPatch(_0x3683f4);
      if (!dreaminaStyleVideoNodeNormalizationPatch) {
        return _0x3683f4;
      }
      const dreaminaStorePatchFromNormalization = buildDreaminaStorePatchFromNormalization(_0x3683f4, dreaminaStyleVideoNodeNormalizationPatch);
      const _0x3b4028 = this._getDreaminaEffectiveNodeData({
        ..._0x3683f4,
        ...dreaminaStorePatchFromNormalization
      });
      const _0x27f4d4 = readStoreState().nodes?.[this.nodeId];
      if (_0x4028a2 && _0x27f4d4 && Object.keys(dreaminaStorePatchFromNormalization).length > 0) {
        store.updateNodeData(this.nodeId, dreaminaStorePatchFromNormalization);
      }
      return _0x3b4028;
    }
    _getDreaminaReferenceSummary(_0x39486c = this._data) {
      const incomingEdges = store.getIncomingEdges(this.nodeId) || [];
      const nodes = readStoreState().nodes || {};
      const _0x4eb5e2 = [];
      for (const _0x39e95b of incomingEdges) {
        const _0x2cf59c = nodes?.[_0x39e95b.sourceId];
        if (!_0x2cf59c) {
          continue;
        }
        const _0xbbb00e = String(_0x2cf59c.type || "");
        let _0x53b1b9 = "";
        if (_0xbbb00e.includes("video")) {
          _0x53b1b9 = "video";
        } else if (_0xbbb00e.includes("audio")) {
          _0x53b1b9 = "audio";
        } else if (_0xbbb00e.includes("image")) {
          _0x53b1b9 = "image";
        } else if (_0xbbb00e.includes("text")) {
          _0x53b1b9 = "text";
        }
        if (!_0x53b1b9) {
          continue;
        }
        if (_0x53b1b9 === "image") {
          const _0x95bcf2 = !!_0x2cf59c.thumbId || !!_0x2cf59c.thumbUrl || !!_0x2cf59c.imageUrl || !!_0x2cf59c.src || !!_0x2cf59c.localPath;
          if (!_0x95bcf2) {
            continue;
          }
        } else if (_0x53b1b9 === "video") {
          const isArray = Array.isArray(_0x2cf59c.videos) && _0x2cf59c.videos.length > 0 || !!_0x2cf59c.thumbId || !!_0x2cf59c.thumbUrl || !!_0x2cf59c.videoUrl || !!_0x2cf59c.src || !!_0x2cf59c.localPath;
          if (!isArray) {
            continue;
          }
        } else if (_0x53b1b9 === "audio") {
          const _0x318f4 = !!_0x2cf59c.audioUrl || !!_0x2cf59c.src || !!_0x2cf59c.localPath;
          if (!_0x318f4) {
            continue;
          }
        } else if (_0x53b1b9 === "text") {
          const _0x41daee = !!String(_0x2cf59c.outputText || _0x2cf59c.text || _0x2cf59c.content || "").trim();
          if (!_0x41daee) {
            continue;
          }
        }
        _0x4eb5e2.push({
          edgeId: String(_0x39e95b.id || ""),
          sourceId: String(_0x39e95b.sourceId || ""),
          kind: _0x53b1b9,
          refSlot: String(_0x39e95b.refSlot || "")
        });
      }
      const _0x595f7f = _0x4eb5e2.filter(_0x2f5155 => _0x2f5155.kind === "image");
      const _0xed31db = _0x4eb5e2.filter(_0x1ee99f => _0x1ee99f.kind === "video");
      const _0x2c0f92 = _0x4eb5e2.filter(_0x2aad01 => _0x2aad01.kind === "audio");
      const _0x26de6a = _0x4eb5e2.filter(_0x262773 => _0x262773.kind === "text");
      return {
        items: _0x4eb5e2,
        images: _0x595f7f,
        videos: _0xed31db,
        audios: _0x2c0f92,
        texts: _0x26de6a,
        imageCount: _0x595f7f.length,
        videoCount: _0xed31db.length,
        audioCount: _0x2c0f92.length,
        textCount: _0x26de6a.length,
        signature: _0x4eb5e2.map((_0x3d0dc2, _0x45b67d) => _0x45b67d + ":" + _0x3d0dc2.edgeId + ":" + _0x3d0dc2.sourceId + ":" + _0x3d0dc2.kind + ":" + _0x3d0dc2.refSlot).join("|")
      };
    }
    _getResolvedDreaminaTaskType(_0x310d29 = this._data, _0x59ab30 = null) {
      if (!this._isDreaminaVideoNode(_0x310d29)) {
        return "";
      }
      const _0x3137e4 = this._getDreaminaEffectiveNodeData(_0x310d29);
      const _0x5a8807 = _0x59ab30 || this._getDreaminaReferenceSummary(_0x3137e4);
      return resolveDreaminaVideoTaskType({
        routeMode: normalizeDreaminaVideoRouteMode(_0x3137e4?.dreaminaRouteMode, _0x3137e4?.mode),
        imageCount: _0x5a8807.imageCount,
        videoCount: _0x5a8807.videoCount,
        audioCount: _0x5a8807.audioCount
      });
    }
    _commitDreaminaSchemaAspectRatio(_0x493a2a, _0x5b7203 = this._data, _0x279903 = {}) {
      const _0x3c3141 = this._getDreaminaEffectiveNodeData(_0x5b7203);
      const _0x5864b3 = _0x279903?.forceManualDisplaySize === true;
      const dreaminaVideoAspectRatio = normalizeDreaminaVideoAspectRatio(_0x493a2a, {
        preserveAdaptive: true
      });
      if (!_0x5864b3 && _0x3c3141?.[GENERATION_MANUAL_DISPLAY_SIZE_FIELD] === true) {
        const _0x2a7003 = this._buildDreaminaParamPatch(_0x3c3141, {
          aspectRatio: dreaminaVideoAspectRatio
        });
        store.updateNodeData(this.nodeId, _0x2a7003);
        this._data = this._getDreaminaEffectiveNodeData({
          ..._0x3c3141,
          ..._0x2a7003
        });
        return this._data;
      }
      const imageSchemaAspectRatioDisplayPatch = buildImageSchemaAspectRatioDisplayPatch({
        store: store,
        nodeId: this.nodeId,
        nodeData: _0x3c3141,
        fallbackNodeData: this._data,
        ratioValue: dreaminaVideoAspectRatio,
        minSide: getAIGenerationNodeSize().width,
        inputKinds: ["image", "video"],
        resultMediaElement: this.videoEl,
        resultFields: VIDEO_DISPLAY_RATIO_RESULT_FIELDS
      });
      const _0x26a03d = this._buildDreaminaParamPatch(_0x3c3141, {
        aspectRatio: dreaminaVideoAspectRatio
      });
      const _0x56a249 = {
        ...(_0x5864b3 ? {
          [GENERATION_MANUAL_DISPLAY_SIZE_FIELD]: false
        } : {}),
        ...imageSchemaAspectRatioDisplayPatch,
        ..._0x26a03d
      };
      applyImageSchemaRatioResizeAnimation(this, {
        nodeId: this.nodeId,
        previewEl: this.previewEl,
        nodeData: _0x3c3141,
        patch: imageSchemaAspectRatioDisplayPatch
      });
      store.updateNodeData(this.nodeId, _0x56a249);
      this._data = this._getDreaminaEffectiveNodeData({
        ..._0x3c3141,
        ..._0x56a249
      });
      return this._data;
    }
    _buildModelApiAspectRatioDisplayPatch(payload, _0x49fbd7, _0x2c2c48, _0x176888 = {}) {
      const _0x5d8b47 = this._resolveModelExecution(payload?.model, payload?.provider);
      return buildVideoSchemaAspectRatioDisplayPatch({
        owner: this,
        store: store,
        nodeId: this.nodeId,
        latestNodeData: payload,
        fallbackNodeData: this._data,
        resolved: _0x5d8b47,
        fieldId: _0x49fbd7,
        value: _0x2c2c48,
        schemaPatch: _0x176888,
        adapterType: "modelApi",
        minSide: getAIGenerationNodeSize().width,
        previewEl: this.previewEl,
        resultMediaElement: this.videoEl
      });
    }
    _buildRunningHubWorkflowAspectRatioDisplayPatch(payload, _0x4d5b39, _0x2eb67a, _0x1e2c3d = {}) {
      const _0xc741c0 = this._resolveModelExecution(payload?.model, payload?.provider);
      return buildVideoSchemaAspectRatioDisplayPatch({
        owner: this,
        store: store,
        nodeId: this.nodeId,
        latestNodeData: payload,
        fallbackNodeData: this._data,
        resolved: _0xc741c0,
        fieldId: _0x4d5b39,
        value: _0x2eb67a,
        schemaPatch: _0x1e2c3d,
        adapterType: "workflow",
        minSide: getAIGenerationNodeSize().width,
        previewEl: this.previewEl,
        resultMediaElement: this.videoEl
      });
    }
    _getDreaminaRatioDisplayState(_0x20fc6d = this._data, _0x193ae9 = null) {
      if (!this._isDreaminaVideoNode(_0x20fc6d)) {
        return null;
      }
      const _0x465840 = _0x193ae9 || this._syncDreaminaTaskState(_0x20fc6d, {
        syncStore: false
      });
      const nodeData = _0x465840?.nodeData || _0x20fc6d;
      const summary = _0x465840?.summary || this._getDreaminaReferenceSummary(nodeData);
      const resolvedTaskType = _0x465840?.resolvedTaskType || this._getResolvedDreaminaTaskType(nodeData, summary);
      const dreaminaStyleVideoModelForTask = ensureDreaminaStyleVideoModelForTask(resolvedTaskType, nodeData?.model, nodeData?.provider) || normalizeDreaminaStyleVideoModel(nodeData?.model, nodeData?.provider);
      const dreaminaStyleVideoResolution = normalizeDreaminaStyleVideoResolution(resolvedTaskType, dreaminaStyleVideoModelForTask, nodeData?.resolution || nodeData?.videoSize, nodeData?.provider);
      const _0x4efbc9 = String(nodeData?.aspectRatio || "").trim();
      const _0xdda32d = _0x4efbc9 === "自适应" || _0x4efbc9 === "自适应" || _0x4efbc9 === "auto" ? "自适应" : _0x4efbc9 === "5:4" ? "4:3" : _0x4efbc9 === "4:5" ? "3:4" : _0x4efbc9 ? normalizeDreaminaVideoAspectRatio(_0x4efbc9) : "自适应";
      const dreaminaStyleVideoResolutionOptions = getDreaminaStyleVideoResolutionOptions(resolvedTaskType, dreaminaStyleVideoModelForTask, nodeData?.provider);
      const _0x1360e6 = Number(summary?.imageCount || 0) > 0;
      return {
        nodeData: nodeData,
        summary: summary,
        resolvedTaskType: resolvedTaskType,
        currentModel: dreaminaStyleVideoModelForTask,
        currentResolution: dreaminaStyleVideoResolution,
        currentRatio: _0xdda32d,
        resolutionOptions: dreaminaStyleVideoResolutionOptions,
        hasImageRefs: _0x1360e6,
        ratioLabelText: formatVideoRatioResolutionLabel(_0xdda32d, dreaminaStyleVideoResolution || "720p"),
        ratioIconLabel: _0xdda32d
      };
    }
    _syncDreaminaTaskState(_0x486915 = this._data, _0xf7ab74 = {}) {
      if (!this._isDreaminaVideoNode(_0x486915)) {
        return {
          nodeData: _0x486915,
          summary: this._getDreaminaReferenceSummary(_0x486915),
          resolvedTaskType: "",
          routeMode: ""
        };
      }
      const _0x253da8 = _0xf7ab74?.syncStore !== false;
      let _0xb1d5b9 = this._normalizeDreaminaNodeData(_0x486915, {
        syncStore: _0x253da8
      });
      const _0x28a701 = this._getDreaminaReferenceSummary(_0xb1d5b9);
      const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0xb1d5b9?.dreaminaRouteMode, _0xb1d5b9?.mode);
      const dreaminaVideoTaskType = resolveDreaminaVideoTaskType({
        routeMode: dreaminaVideoRouteMode,
        imageCount: _0x28a701.imageCount,
        videoCount: _0x28a701.videoCount,
        audioCount: _0x28a701.audioCount
      });
      const _0x3c9415 = {};
      if (dreaminaVideoTaskType !== "multiframe2video") {
        const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0xb1d5b9?.model, _0xb1d5b9?.provider);
        const dreaminaStyleVideoModelForTask = ensureDreaminaStyleVideoModelForTask(dreaminaVideoTaskType, _0xb1d5b9?.model, dreaminaStyleVideoProvider);
        if (dreaminaStyleVideoModelForTask && dreaminaStyleVideoModelForTask !== String(_0xb1d5b9?.model || "").trim()) {
          _0x3c9415.model = dreaminaStyleVideoModelForTask;
        }
        const dreaminaStyleVideoResolution = normalizeDreaminaStyleVideoResolution(dreaminaVideoTaskType, dreaminaStyleVideoModelForTask || _0xb1d5b9?.model, _0xb1d5b9?.resolution || _0xb1d5b9?.videoSize, dreaminaStyleVideoProvider);
        if (dreaminaStyleVideoResolution && dreaminaStyleVideoResolution !== String(_0xb1d5b9?.resolution || "").trim()) {
          _0x3c9415.resolution = dreaminaStyleVideoResolution;
        }
        const dreaminaStyleVideoDuration = normalizeDreaminaStyleVideoDuration(dreaminaVideoTaskType, dreaminaStyleVideoModelForTask || _0xb1d5b9?.model, _0xb1d5b9?.duration, dreaminaStyleVideoProvider);
        if (Number(dreaminaStyleVideoDuration) !== Number(_0xb1d5b9?.duration)) {
          _0x3c9415.duration = dreaminaStyleVideoDuration;
        }
      }
      if (_0x28a701.imageCount <= 0) {
        const dreaminaVideoAspectRatio = normalizeDreaminaVideoAspectRatio(_0xb1d5b9?.aspectRatio, {
          preserveAdaptive: true
        });
        if (dreaminaVideoAspectRatio !== String(_0xb1d5b9?.aspectRatio || "").trim() && String(_0xb1d5b9?.aspectRatio || "").trim()) {
          _0x3c9415.aspectRatio = dreaminaVideoAspectRatio;
        }
      }
      if (dreaminaVideoRouteMode !== String(_0xb1d5b9?.dreaminaRouteMode || "").trim()) {
        _0x3c9415.dreaminaRouteMode = dreaminaVideoRouteMode;
      }
      const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0xb1d5b9?.model, _0xb1d5b9?.provider);
      if (String(_0xb1d5b9?.provider || "").trim().toLowerCase() !== dreaminaStyleVideoProvider) {
        _0x3c9415.provider = dreaminaStyleVideoProvider;
      }
      if (Object.keys(_0x3c9415).length > 0) {
        const dreaminaStorePatchFromNormalization = buildDreaminaStorePatchFromNormalization(_0xb1d5b9, _0x3c9415);
        _0xb1d5b9 = this._getDreaminaEffectiveNodeData({
          ..._0xb1d5b9,
          ...dreaminaStorePatchFromNormalization
        });
        const _0x533cab = store.getState().nodes?.[this.nodeId];
        if (_0x253da8 && _0x533cab) {
          store.updateNodeData(this.nodeId, dreaminaStorePatchFromNormalization);
        }
      }
      return {
        nodeData: _0xb1d5b9,
        summary: _0x28a701,
        resolvedTaskType: dreaminaVideoTaskType,
        routeMode: dreaminaVideoRouteMode
      };
    }
    _syncDreaminaPromptPlaceholder(payload = this._data) {
      if (!this.promptEl) {
        return;
      }
      const _0x18886c = this.promptEl.dataset ||= {};
      if (!this._isDreaminaVideoNode(payload)) {
        const _0xe69ff = this._resolveModelExecution(payload?.model, payload?.provider);
        _0x18886c.placeholder = resolveVideoPromptPlaceholder(_0xe69ff?.modelManifest, payload);
        return;
      }
      const _0x4d4ca7 = this._getDreaminaEffectiveNodeData(payload);
      const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(_0x4d4ca7?.dreaminaRouteMode, _0x4d4ca7?.mode);
      _0x18886c.placeholder = dreaminaVideoRouteMode === "frames2video" ? videoPanelText("dreaminaPrompt.frames2video") : videoPanelText("dreaminaPrompt.reference");
    }
    _decorateDreaminaFooter(element_5bdcb7, _0x103996) {
      const _0x404d1f = _0x103996 || this._syncDreaminaTaskState(decorateSegmentRetakeParameterNodeData(this._data), {
        syncStore: false
      });
      const _0x1bc865 = decorateSegmentRetakeParameterNodeData(_0x404d1f?.nodeData || this._data);
      const _0x3caeb3 = this._getDreaminaRatioDisplayState(_0x1bc865, _0x404d1f);
      const resolvedTaskType = _0x3caeb3?.resolvedTaskType || _0x404d1f?.resolvedTaskType || "text2video";
      const dreaminaRouteMode = _0x1bc865?.dreaminaRouteMode || _0x404d1f?.routeMode || "auto";
      const summary = _0x3caeb3?.summary || _0x404d1f?.summary || this._getDreaminaReferenceSummary(_0x1bc865);
      const dreaminaVideoTaskParamVisibility = getDreaminaVideoTaskParamVisibility(resolvedTaskType);
      const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0x1bc865?.model, _0x1bc865?.provider);
      const currentModel = _0x3caeb3?.currentModel || ensureDreaminaStyleVideoModelForTask(resolvedTaskType, _0x1bc865?.model, dreaminaStyleVideoProvider) || normalizeDreaminaStyleVideoModel(_0x1bc865?.model, dreaminaStyleVideoProvider);
      const _0x33a5b0 = isSegmentRetakeEditing(_0x1bc865) ? _0x1bc865?.resolution : _0x3caeb3?.currentResolution || normalizeDreaminaStyleVideoResolution(resolvedTaskType, currentModel, _0x1bc865?.resolution || _0x1bc865?.videoSize, dreaminaStyleVideoProvider);
      const currentRatio = _0x3caeb3?.currentRatio || normalizeDreaminaVideoAspectRatio(_0x1bc865?.aspectRatio);
      const _0x4d2125 = isSegmentRetakeEditing(_0x1bc865) ? _0x1bc865?.duration : normalizeDreaminaStyleVideoDuration(resolvedTaskType, currentModel, _0x1bc865?.duration, dreaminaStyleVideoProvider);
      const dreaminaStyleVideoDurationRange = getDreaminaStyleVideoDurationRange(resolvedTaskType, currentModel, dreaminaStyleVideoProvider);
      const element_5b4cc2 = element_5bdcb7.querySelector(".img-model-pills");
      const _0x122ae9 = element_5bdcb7.querySelector(".img-model-wrap");
      const element_3b06b2 = element_5bdcb7.querySelector(".img-model-btn-trigger");
      const _0x4966e2 = element_5bdcb7.querySelector(".img-model-label");
      const _0x22efff = element_5bdcb7.querySelector(".img-model-menu");
      if (_0x122ae9) {
        _0x122ae9.hidden = false;
      }
      if (_0x4966e2) {
        _0x4966e2.textContent = getDreaminaProviderLabel(dreaminaStyleVideoProvider);
      }
      if (element_3b06b2) {
        const _0x4c3848 = this._getModelIconHTML(currentModel, dreaminaStyleVideoProvider);
        const firstElementChild = element_3b06b2.firstElementChild;
        if (firstElementChild) {
          firstElementChild.outerHTML = _0x4c3848;
        } else {
          element_3b06b2.insertAdjacentHTML("afterbegin", _0x4c3848);
        }
      }
      _0x22efff?.querySelectorAll(".floating-menu-item").forEach(element_274488 => {
        const _0x2f103e = String(element_274488.dataset.value || "").trim();
        const _0x47bf91 = String(element_274488.dataset.provider || "").trim().toLowerCase();
        const _0x526597 = dreaminaStyleVideoProvider === "dreamina" ? _0x47bf91 === "dreamina" || _0x2f103e === "dreamina/text2video" : dreaminaStyleVideoProvider === "apimart" ? _0x47bf91 === "apimart" && isApimartDreaminaVideoModel(_0x2f103e, _0x47bf91) : _0x47bf91 === dreaminaStyleVideoProvider && isDreaminaStyleVideoModel(_0x2f103e, _0x47bf91);
        element_274488.classList.toggle("active", _0x526597);
      });
      let element_47e427 = element_5bdcb7.querySelector(".dreamina-task-model-wrap");
      if (!element_47e427) {
        element_47e427 = document.createElement("div");
        element_47e427.className = "dreamina-task-model-wrap";
        element_47e427.innerHTML = "\n        <button type=\"button\" class=\"img-pill-btn dreamina-task-model-btn\">\n          <span class=\"dreamina-task-model-label\"></span>\n        </button>\n        <div class=\"floating-menu dreamina-task-model-menu\"></div>\n      ";
        _0x122ae9?.insertAdjacentElement("afterend", element_47e427);
      }
      const _0x488c88 = element_47e427.querySelector(".dreamina-task-model-btn");
      const _0x280e07 = element_47e427.querySelector(".dreamina-task-model-label");
      const _0x3826f0 = element_47e427.querySelector(".dreamina-task-model-menu");
      const segmentRetakeAllowedModelIdsForNode = getSegmentRetakeAllowedModelIdsForNode(_0x1bc865);
      const dreaminaTaskModelMenuMeta = getDreaminaTaskModelMenuMeta(currentModel, dreaminaStyleVideoProvider);
      if (_0x280e07) {
        _0x280e07.textContent = dreaminaTaskModelMenuMeta?.title || getDisplayModelName(currentModel || getDreaminaStyleVideoDefaultModel(resolvedTaskType, dreaminaStyleVideoProvider));
      }
      if (_0x3826f0) {
        _0x3826f0.innerHTML = buildDreaminaTaskModelMenuHtml(currentModel, resolvedTaskType, dreaminaStyleVideoProvider, {
          allowedModelIds: segmentRetakeAllowedModelIdsForNode
        });
      }
      const _0x586a89 = !isDreaminaVideoRouteModeEnabled(dreaminaRouteMode) || getDreaminaTaskModelMenuItems(resolvedTaskType, dreaminaStyleVideoProvider, {
        allowedModelIds: segmentRetakeAllowedModelIdsForNode
      }).length <= 0;
      if (_0x488c88) {
        _0x488c88.disabled = _0x586a89;
      }
      element_5bdcb7.querySelector(".img-ratio-wrap")?.remove();
      element_5bdcb7.querySelector(".vid-mode-wrap")?.remove();
      element_5bdcb7.querySelector(".vid-duration-wrap")?.remove();
      element_5bdcb7.querySelectorAll("[data-dreamina-video-param-schema]").forEach(_0x6432ea => _0x6432ea.remove());
      const _0x406cda = decorateSegmentRetakeParameterNodeData(this._getDreaminaEffectiveNodeData({
        ..._0x1bc865,
        provider: dreaminaStyleVideoProvider,
        model: currentModel,
        generationParams: {
          ...getPlainGenerationParams(_0x1bc865?.generationParams),
          dreaminaRouteMode: dreaminaRouteMode,
          aspectRatio: currentRatio,
          duration: _0x4d2125,
          ...(_0x33a5b0 ? {
            resolution: _0x33a5b0
          } : {})
        }
      }));
      const dreaminaParamSchemaFields = buildDreaminaParamSchemaFields({
        routeMode: dreaminaRouteMode,
        currentRatio: currentRatio,
        currentResolution: _0x33a5b0,
        currentDuration: _0x4d2125,
        durationRange: dreaminaStyleVideoDurationRange,
        resolutionOptions: _0x3caeb3?.resolutionOptions || []
      });
      const _0x33b4d4 = decorateSegmentRetakeParameterSchemaFields(_0x1bc865, dreaminaParamSchemaFields);
      const _0x5d27d = (_0x108bc3, _0x45404c, _0xf63276 = {}) => {
        if (!_0x45404c.length) {
          return null;
        }
        const _0x5cca8c = renderUiSchemaFields(_0x45404c, _0x406cda, {
          sourceId: "dreamina-video-normal-params",
          ..._0xf63276
        });
        if (!_0x5cca8c) {
          return null;
        }
        const element = document.createElement("div");
        element.className = "ui-schema-placement " + _0x108bc3;
        element.dataset.dreaminaVideoParamSchema = "1";
        element.innerHTML = _0x5cca8c;
        return element;
      };
      const _0x48eb62 = dreaminaVideoTaskParamVisibility.mode ? _0x5d27d("dreamina-video-mode-schema", [_0x33b4d4.mode]) : null;
      const _0x2afd75 = dreaminaVideoTaskParamVisibility.ratio ? _0x5d27d("dreamina-video-ratio-schema", [_0x33b4d4.resolution, _0x33b4d4.aspectRatio], {
        placement: "resolution"
      }) : null;
      const _0x387c33 = dreaminaVideoTaskParamVisibility.duration ? _0x5d27d("dreamina-video-duration-schema", [_0x33b4d4.duration]) : null;
      if (element_5b4cc2) {
        const _0x45d8de = [_0x122ae9, element_47e427, _0x48eb62, _0x2afd75, _0x387c33].filter(Boolean);
        _0x45d8de.forEach(_0x4c516f => element_5b4cc2.appendChild(_0x4c516f));
      }
      this._syncDreaminaPromptPlaceholder(_0x406cda);
    }
    _resolveModelExecution(_0x502b12, _0x4300e4) {
      return resolveModelExecution(_0x502b12, {
        providerHint: _0x4300e4
      }) || resolveModelExecution(_0x502b12) || null;
    }
    _getModelProviderId(_0x4546ea, _0x39ca79) {
      const _0xa9d7f9 = this._resolveModelExecution(_0x4546ea, _0x39ca79);
      const providerId = normalizeProviderId(_0xa9d7f9?.modelManifest?.provider);
      if (providerId) {
        return providerId;
      }
      return resolveModelProvider(_0x4546ea, _0x39ca79, {
        allowPrefixInference: false
      }) || null;
    }
    _isRunninghubWorkflowModel(_0x68fe8c, _0x56dbdf) {
      return isRunningHubVideoWorkflowModel(_0x68fe8c, _0x56dbdf);
    }
    _getModelIconHTML(_0x2def8d, _0x268f50) {
      return renderVideoModelTriggerIconHTML({
        model: _0x2def8d,
        provider: _0x268f50,
        providersMeta: PROVIDERS_META,
        resolveExecution: (_0x2fcb09, _0x4484d3) => this._resolveModelExecution(_0x2fcb09, _0x4484d3),
        resolveProviderId: (_0x51872b, _0x29f0b3) => this._getModelProviderId(_0x51872b, _0x29f0b3)
      });
    }
    _getModelParamVisibility(_0x563b47, _0x55c718) {
      if (isDreaminaStyleVideoModel(_0x563b47, _0x55c718)) {
        const _0x3a15ec = this._getResolvedDreaminaTaskType();
        return getDreaminaVideoTaskParamVisibility(_0x3a15ec);
      }
      const _0x3cbd70 = this._getModelProviderId(_0x563b47, _0x55c718);
      if (_0x3cbd70 === "runninghub" || _0x3cbd70 === "runninghubwf") {
        return {
          ratio: true,
          mode: false,
          duration: false
        };
      }
      return {
        ratio: true,
        mode: true,
        duration: true
      };
    }
    _getRatioIconHTML(_0x49c17c) {
      if (_0x49c17c === "自适应") {
        return "<svg class=\"video-ratio-auto-icon\" width=\"12\" height=\"12\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><rect x=\"3\" y=\"3\" width=\"18\" height=\"18\" rx=\"2\"/><path d=\"M3 9h18\"/><path d=\"M9 21V9\"/></svg>";
      }
      const _0x3ca6bb = {
        "1:1": "img-rp-sq",
        "9:16": "img-rp-tall",
        "16:9": "img-rp-wide",
        "3:4": "img-rp-p34",
        "4:3": "img-rp-l43",
        "3:2": "img-rp-l32",
        "2:3": "img-rp-p23",
        "5:4": "img-rp-l54",
        "4:5": "img-rp-p45",
        "21:9": "img-rp-ultra"
      };
      const _0x3ed951 = _0x3ca6bb[_0x49c17c] || "img-rp-sq";
      return "<span class=\"img-rp-icon video-ratio-icon " + _0x3ed951 + "\"></span>";
    }
    _updateSubmitButtonState() {
      if (!this.btnEl) {
        return;
      }
      if (this._segmentRetakePreparing === true) {
        const videoGenerateTitle = getVideoGenerateTitle();
        setGenerateButtonLoadingUi(this.btnEl, {
          title: videoGenerateTitle,
          disabled: true,
          ariaLabel: videoGenerateTitle
        });
        this.btnEl.setAttribute?.("aria-busy", "true");
        return;
      }
      const _0x52ff8c = typeof store.getStateRaw === "function" ? store.getStateRaw() : typeof store.getState === "function" ? store.getState() : {};
      const nodes = _0x52ff8c?.nodes || {};
      const _0x36b07e = typeof store.getIncomingEdges === "function" ? store.getIncomingEdges(this.nodeId) : [];
      const _0x46a4d3 = decorateSegmentRetakeParameterNodeData(nodes?.[this.nodeId] || this._data || {});
      const _0x5d0342 = this._isRunninghubWorkflowModel(_0x46a4d3?.model, _0x46a4d3?.provider);
      const generationButtonMode = resolveGenerationButtonMode(_0x46a4d3, {
        cancellable: _0x5d0342,
        cancelInFlight: this._rhCancelInFlight === true
      });
      if (generationButtonMode.busy) {
        if (_0x5d0342) {
          const videoCancelTooltip = getVideoCancelTooltip();
          setGenerateButtonCancellableUi(this.btnEl, {
            title: videoCancelTooltip,
            tooltip: videoCancelTooltip,
            ariaLabel: videoPanelText("cancelGenerateAria"),
            color: "var(--red)",
            busy: true
          });
        } else {
          const videoGenerateTitle = getVideoGenerateTitle();
          setGenerateButtonLoadingUi(this.btnEl, {
            title: videoGenerateTitle,
            disabled: true,
            ariaLabel: videoGenerateTitle
          });
        }
        this.btnEl.disabled = generationButtonMode.disabled;
        return;
      }
      resetGenerateButtonIdleUi(this.btnEl, getVideoGenerateTitle());
      resetModelCredentialButtonState(this.btnEl);
      const _0x3d6039 = () => applyModelCredentialButtonState(this.btnEl, {
        modelId: _0x46a4d3?.model,
        provider: _0x46a4d3?.provider,
        providerProfileId: _0x46a4d3?.providerProfileId || _0x46a4d3?.rhProviderProfileId
      });
      if (!this._isDreaminaVideoNode(_0x46a4d3) && getPanelModelManifest(_0x46a4d3)?.kind !== "video") {
        const _0x30e3af = videoPanelText("modelUnavailable");
        this.btnEl.disabled = true;
        this.btnEl.title = _0x30e3af;
        this.btnEl.setAttribute?.("aria-label", _0x30e3af);
        return;
      }
      const promptTextWithTextRefs = resolvePromptTextWithTextRefs({
        promptEl: this.promptEl,
        inEdges: _0x36b07e,
        nodes: nodes
      });
      if (_0x46a4d3.segmentRetake && !getSegmentRetakeValidation(_0x46a4d3.segmentRetake).ok) {
        this.btnEl.disabled = true;
        return;
      }
      if (this._isDreaminaVideoNode(_0x46a4d3)) {
        const _0x4dfd1a = this._syncDreaminaTaskState(_0x46a4d3, {
          syncStore: !_0x46a4d3?.segmentRetake
        });
        this._data = decorateSegmentRetakeParameterNodeData(_0x4dfd1a.nodeData || this._data);
        const summary = _0x4dfd1a.summary || this._getDreaminaReferenceSummary();
        const resolvedTaskType = _0x4dfd1a.resolvedTaskType || this._getResolvedDreaminaTaskType();
        const routeMode = _0x4dfd1a.routeMode || "multimodal2video";
        if (!isDreaminaVideoRouteModeEnabled(routeMode)) {
          this.btnEl.disabled = true;
          return;
        }
        const _0x233d3c = validateDreaminaVideoRouteSelection({
          routeMode: routeMode,
          taskType: resolvedTaskType,
          model: _0x46a4d3?.model,
          provider: _0x46a4d3?.provider,
          imageCount: summary.imageCount,
          videoCount: summary.videoCount,
          audioCount: summary.audioCount
        });
        let _0x471aba = !_0x233d3c;
        if (_0x471aba) {
          if (resolvedTaskType === "text2video") {
            _0x471aba = !!promptTextWithTextRefs;
          } else if (resolvedTaskType === "image2video") {
            _0x471aba = !!promptTextWithTextRefs && summary.imageCount === 1;
          } else if (resolvedTaskType === "frames2video") {
            _0x471aba = !!promptTextWithTextRefs && summary.imageCount === 2;
          } else if (resolvedTaskType === "multiframe2video") {
            _0x471aba = false;
          } else if (resolvedTaskType === "multimodal2video") {
            _0x471aba = !!promptTextWithTextRefs && (summary.imageCount > 0 || summary.videoCount > 0 || summary.audioCount > 0);
          }
        }
        this.btnEl.disabled = !_0x471aba;
        if (_0x471aba) {
          _0x3d6039();
        }
        return;
      }
      const _0x4eef14 = () => evaluateGenerationPromptBoundary({
        model: _0x46a4d3?.model,
        provider: _0x46a4d3?.provider,
        promptText: promptTextWithTextRefs,
        hasInput: false
      }).ok;
      if (isHappyHorsePanelModel(_0x46a4d3)) {
        this.btnEl.disabled = !promptTextWithTextRefs;
        if (promptTextWithTextRefs) {
          _0x3d6039();
        }
        return;
      }
      const shouldAllowEmptyCustomAiAppInputs2 = shouldAllowEmptyCustomAiAppInputs(getPanelModelManifest(_0x46a4d3));
      const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(this._data || {});
      const _0x22f516 = (fixedInputSlotConfigFromManifest?.fixedSlots || []).filter(_0x17cfe8 => _0x17cfe8?.required === true);
      const _0x91f27f = (fixedInputSlotConfigFromManifest?.exclusiveGroups || []).filter(_0x506c2c => _0x506c2c?.required === true || Number(_0x506c2c?.min || 0) > 0);
      if (!shouldAllowEmptyCustomAiAppInputs2 && (_0x22f516.length > 0 || _0x91f27f.length > 0)) {
        const _data = nodes?.[this.nodeId] || this._data || {};
        const set = new Set();
        const set2 = new Set(fixedInputSlotConfigFromManifest.visibleSlots || []);
        for (const _0x1aca3a of _0x36b07e) {
          const _0x374320 = nodes[_0x1aca3a.sourceId];
          if (!_0x374320) {
            continue;
          }
          const effectiveInputKind = resolveEffectiveInputKind(_0x374320, _0x1aca3a);
          const {
            slot: slot
          } = resolveFixedInputSlotForRef({
            fixedInputConfig: fixedInputSlotConfigFromManifest,
            refSlot: _0x1aca3a?.refSlot,
            kind: effectiveInputKind,
            occupiedSlots: set,
            sourceNode: _0x374320
          });
          if (slot && set2.has(slot)) {
            set.add(slot);
          }
        }
        const fixedInputAssetSlotMap = buildFixedInputAssetSlotMap(this.promptEl, {
          slotOrderByType: fixedInputSlotConfigFromManifest.slotOrderByType,
          visibleSlots: fixedInputSlotConfigFromManifest.visibleSlots,
          exclusiveGroups: fixedInputSlotConfigFromManifest.exclusiveGroups,
          slotById: fixedInputSlotConfigFromManifest.slotById,
          occupiedSlots: set,
          nodeData: _data
        });
        const _0x4b9f5b = _0x22f516.every(_0x2eae58 => {
          const _0x272faa = String(_0x2eae58?.id || "").trim();
          return !!_0x272faa && (set.has(_0x272faa) || !!fixedInputAssetSlotMap[_0x272faa]);
        });
        const _0x11ab47 = _0x91f27f.every(_0x4137d6 => {
          const _0x4a5d2f = Array.isArray(_0x4137d6?.slots) ? _0x4137d6.slots : [];
          return _0x4a5d2f.some(_0x2d3e8d => set.has(_0x2d3e8d) || !!fixedInputAssetSlotMap[_0x2d3e8d]);
        });
        const _0x574eaf = _0x4b9f5b && _0x11ab47;
        this.btnEl.disabled = !_0x574eaf || !_0x4eef14();
        if (!this.btnEl.disabled) {
          _0x3d6039();
        }
        return;
      }
      this.btnEl.disabled = !_0x4eef14();
      if (!this.btnEl.disabled) {
        _0x3d6039();
      }
    }
  }
  return _0x1bdde9.prototype;
}
