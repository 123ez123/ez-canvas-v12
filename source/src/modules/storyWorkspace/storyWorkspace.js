import { openDebugRequestWindow, renderRequestDebugButton } from "../debugRequestWindow.js";
import { createStoryAssetImageUploadController, bindStoryAssetImageDrop } from "./storyAssetImageUploadController.js";
import { hasWorkspaceScrollableOverflow } from "../workspaceWheelNavigation.js";
import { buildGenerationDebugPreview } from "../../utils/generationDebugPreview.js";
import { buildCanvasLocalImageFields } from "../../services/canvasMediaLocalService.js";
import { createWorkspacePresentationLifecycle } from "../workspacePresentationLifecycle.js";
import { createWorkspacePersistencePresentation } from "../workspacePersistencePresentation.js";
import { syncStoryClipAdjustmentMenu, canGenerateStoryClipAdjustment } from "./storyClipAdjustmentMenu.js";
import { normalizeStoryPromptLanguage } from "../../domain/storyGeneration/promptLanguage.js";
import { getAssetMentionCandidates, resolveAssetMentionRef, subscribeAssetMentionRegistry } from "../assetMentionRegistry.js";
import { createWorkspacePageTransitionController } from "../workspacePageTransition.js";
import { refreshWorkspaceProjectResultsInPlace } from "../workspaceProjectHome.js";
import { createWorkspaceMenuController, syncWorkspaceInlineMenuExpandedWidth } from "../workspaceMenuController.js";
import { bindAIGenTextModelSelector, renderAIGenTextModelSelectorMarkup } from "../../components/aigenText/modelSelector.js";
import { bindAIGenImageModelSelector, renderAIGenImageModelSelectorMarkup } from "../../components/aigenImage/modelSelector.js";
import { bindAIGenVideoModelSelector } from "../../components/aigenVideo/modelSelector.js";
import { buildAudioWorkflowFooterHtml } from "../../components/audio-node/audioFooterSchemaSlots.js";
import { bindAudioWorkflowSchemaSlotControls } from "../../components/audio-node/audioWorkflowSchemaSlotSync.js";
import { bindNodeFooterController, closeNodeFooterMenus, createFloatingModelMenuPortal } from "../../components/shared/nodeFooterControls.js";
import { createModelProviderProfileControl } from "../../components/shared/modelProviderProfileControl.js";
import { resolveModelExecution, resolveModelProvider } from "../../manifests/index.js";
import { hasPendingRuntimeManifestLoad, waitForRuntimeManifestLoad } from "../../manifests/runtimeManifestReadiness.js";
import { openImagePreview, openVideoPreview } from "../imagePreview.js";
import { showProviderApiKeyMissingToastForError } from "../providerApiKeyMissingToast.js";
import { resolveModelProviderProfileId } from "../modelProviderProfileSelection.js";
import { getDisplayModelName } from "../providers.js";
import { saveOutputFromUrl, uploadFile } from "../../services/projectService.js";
import { saveMediaDownload } from "../../services/downloadSaveService.js";
import { playCompletionSound } from "../../services/completionSoundService.js";
import { showGenerationCompleteNotification, subscribeGenerationCompleteNotificationClicks } from "../../services/completionNotificationService.js";
import { DEBUG_WRENCH_ICON_HTML } from "../../utils/debugRequestPreview.js";
import { createDemoStoryWorkspaceData } from "./storyWorkspaceData.js";
import { renderWorkspaceAssetSelectionActions, resolveWorkspaceCardMultiSelection, toggleWorkspaceAssetSelectAll, toggleWorkspaceAssetSelection } from "../workspaceAssetSelection.js";
import { buildWorkspaceAssetLibraryItems, createWorkspaceAssetLibraryDisclosure, getWorkspaceAssetLibraryMediaLabel, handleWorkspaceAssetLibraryImageError } from "../workspaceAssetLibrary.js";
import { renderWorkspaceImageDownloadButton, runWorkspaceImageDownloadAction, saveWorkspaceImageDownload } from "../workspaceImageDownload.js";
import { buildWorkspaceAssetHoverPreviewContent, consumeWorkspaceWheelDirection, isWorkspaceAssetHoverLandscape, renderWorkspaceAssetLoadingOverlay, renderWorkspaceAssetTabIcon, resolveWorkspaceTabTransitionDirection } from "../workspaceAssetPresentation.js";
import { renderStoryAddToLibraryIcon, renderStoryDeleteIcon, renderStoryUploadIcon } from "./storyWorkspaceIcons.js";
import { createStoryMediaHistoryMenuController } from "./storyMediaHistory.js";
import { captureStoryRequestPayload, buildStoryRequestDebugPreviewModel, closeStoryRequestDebugPreview, openStoryRequestDebugPreview } from "./storyRequestDebugPreview.js";
import { clearStoryAssetAppearanceReferenceImage, ensureStoryAssetBaseAppearance, getStoryAssetAppearance, getStoryAssetAppearances, getStoryAssetBaseAppearance, isStoryAssetBaseAppearance, normalizeStoryAsset, normalizeStoryWorkspaceAssetData, resolveStoryAssetAppearanceOriginalUrl, setStoryAssetAppearanceReferenceImage, setStoryAssetBaseAppearance, shouldGenerateStoryAssetBaseAppearanceFirst } from "./storyAssetAppearances.js";
import { buildMissingStoryAssetImageWarning, createStoryAssetSettingsWorkspacePresentation, getMissingStoryAssetImages, removeStoryAddedAssetAppearance } from "./storyAssetSettingsWorkspacePresentation.js";
import { createStoryAssetBatchGenerationController } from "./storyAssetBatchGenerationController.js";
import { createStoryAssetGenerationController } from "./storyAssetGenerationController.js";
import { createStoryAssetExtractionWorkspaceController, getStoryAssetBreakdownEpisodes, isStoryAssetExperimentalExtractionAvailable, shouldUseStoryAssetBatchedExtraction, shouldUseStoryAssetParallelExtraction } from "./storyAssetExtractionWorkspaceController.js";
import { buildStoryAssetStyleReferenceMentionCandidate, readStoryAssetPromptText, renderStoryAssetPromptMentions, STORY_ASSET_STYLE_REFERENCE_PILL_KIND } from "./storyAssetPromptMentions.js";
import { getStoryCharacterAssetPromptPreset, getStorySceneAssetPromptPreset, STORY_CHARACTER_ASSET_PROMPT_PRESET_NONE_ID, STORY_SCENE_ASSET_PROMPT_PRESET_NONE_ID } from "./storyAssetPromptPresets.js";
import { STORY_WORKSPACE_RUNNINGHUB_WORKFLOW_MODEL_IDS, getStoryWorkspaceModelChoice, getStoryWorkspaceModelOptions, resolveStoryWorkspaceModelId, resolveStoryVideoInputTextModelId } from "./storyWorkspaceModelCatalog.js";
import { createStoryWorkspaceSnapshot, hasStoryWorkspaceSnapshotChanged, mergeStoryWorkspaceHydratedProjects, parseStoryWorkspaceSnapshotPayload } from "./storyWorkspacePersistence.js";
import { buildStoryBackgroundTaskId, getStoryBackgroundTasks, isStoryBackgroundTaskActive } from "./storyBackgroundTasks.js";
import { createStoryProjectTaskWorkspaceController } from "./storyProjectTaskWorkspaceController.js";
import { createStoryProjectPersistenceWorkspaceController } from "./storyProjectPersistenceWorkspaceController.js";
import { createStoryProjectDataOwner } from "./storyProjectDataOwner.js";
import { createStoryCollaboration } from "./storyCollaboration.js";
import { isStoryCollaborationProject } from "./storyCollaborationPolicy.js";
import { renderStoryConceptionPage } from "./storyCollaborationPresentation.js";
import { openStoryProjectPage } from "./storyProjectNavigation.js";
import { runStoryEpisodeScriptBatchQueue } from "./storyEpisodeScriptBatchQueue.js";
import { createStoryEpisodeScriptWorkspaceController } from "./storyEpisodeScriptApplication.js";
import { createStoryEpisodeOutlineWorkspaceController } from "./storyEpisodeOutlineApplication.js";
import { createStoryEpisodeSplitWorkspaceController, isStoryEpisodeExperimentalSplitAvailable, resolveStoryEpisodeExperimentalErrorMessage, shouldUseStoryEpisodeExperimentalSplit } from "./storyEpisodeSplitWorkspaceController.js";
import { createStorySummaryGenerationWorkspaceController } from "./storySummaryGenerationWorkspaceController.js";
import { createStoryTaskBatchCancellationRegistry } from "./storyTaskBatchCancellation.js";
import { getStoryAssetExperimentalDraftDisplay, isStoryAssetLocalQualityRevalidationDraft } from "./storyAssetExtractionDraft.js";
import { STORY_STYLE_CUSTOM_ID, resolveStoryStyleSelection } from "./storyStyleCatalog.js";
import { renderStoryHome, renderStoryHomeModelBar, renderStoryHomeParamChevron, renderStoryHomeProjectResults, renderStoryProjectCard, renderStoryProjectSortControl, renderStoryScriptModeControl } from "./storyHomePresentation.js";
import { clearStoryHomeReferenceScript, handleStoryHomeDocumentDragLeave, handleStoryHomeDocumentDragOver, handleStoryHomeDocumentDrop } from "./storyHomeRewrite.js";
import { canGenerateStoryEpisodeScript, compileStoryEpisodeScripts, deriveStoryEpisodeAssetSummary, deriveStoryEpisodeStatus, getNextStoryEpisodeScriptIndex, getStoryEpisodeScriptBatchTargets, invalidateStoryEpisodeScriptsFrom, insertStoryEpisodeClip, removeStoryEpisodeClip, mergeStoryEpisodePlans, syncStoryPlanningVisualStyle } from "./storyPlanningData.js";
import { buildStoryClipInputSlotViewModel, updateStoryClipInput } from "./storyClipInputSlots.js";
import { createStoryClipVideoTaskWorkspaceController } from "./storyClipVideoTaskWorkspaceController.js";
import { createStoryClipInputWorkspaceController } from "./storyClipInputWorkspaceController.js";
import { createStoryClipProductionWorkspaceController } from "./storyClipProductionWorkspaceController.js";
import { createStoryClipResultSelectionController } from "./storyClipResultSelectionController.js";
import { storyClipProduction } from "./storyClipProduction.js";
import { createStoryClipProductionPresentation } from "./storyClipProductionPresentation.js";
import { createStoryScriptPlanningPresentation } from "./storyScriptPlanningPresentation.js";
import { createStoryAssetSettingsPresentation } from "./storyAssetSettingsPresentation.js";
import { createStoryAssetSettingsProjection, formatStoryAssetOccurrences, getStoryAssetBatchDirectMode, shouldRenderStoryAssetRoleTag } from "./storyAssetSettingsProjection.js";
import { addStoryLibraryAssetsToProject } from "./storyLibraryProjectAssignment.js";
import { createStoryLibraryAssignmentMenuPortal } from "./storyLibraryAppearanceMenuPortal.js";
import { createStoryWorkspaceChromePresentation } from "./storyWorkspaceChromePresentation.js";
import { renderStoryGenerationSpinner, syncStoryAsyncButton } from "./storyAsyncButtonPresentation.js";
import { createStoryWorkspaceChromeProjection, getStoryEpisodeToolbarOptions, getStoryProjectCanvasEpisodes } from "./storyWorkspaceChromeProjection.js";
import { backfillStoryVideoThumbnails } from "./storyVideoThumbnailBackfill.js";
import { bindStoryVideoPreviewPlayer } from "./storyVideoPlayback.js";
import { createStoryClipFrameProductionController } from "./storyClipFrameProductionController.js";
import { playAssetCreateFly } from "../assetCreateFly.js";
import { buildStoryClipFrameMentionCandidates, buildStoryClipFrameMentionId, createStoryClipFrameHoverAsset, getStoryClipFrameMediaType, normalizeStoryClipFrames, removeStoryClipFrame, resolveStoryClipFrameImageUrl, resolveStoryClipFrameMediaUrl, resolveStoryClipFrameMentionRef, STORY_CLIP_MEDIA_TYPE_VIDEO, upsertStoryClipFrame } from "./storyClipFrames.js";
import { canEnterStoryWorkspaceStep, canReuseStoryStepNavigation, createStoryWorkspaceNavigationTransaction, getStoryEpisodeGenerationControlState, getStoryVideoEpisodes, getStoryWorkspacePageTransitionDirection, getStoryWorkspaceTransitionDirection, normalizeStoryWorkspaceStep } from "./storyWorkspaceNavigationTransaction.js";
import { exportStoryClipVideos } from "./storyClipExport.js";
import { applyStoryAssetNativeDragPreview, hasStoryAssetDragData, readStoryAssetDragData, readStoryAssetDragItemIndex, writeStoryAssetDragData } from "./storyAssetDrag.js";
import { createStoryAssetPromptDragController } from "./storyAssetPromptDragController.js";
import { createStoryAssetHoverPreviewController } from "./storyAssetHoverPreviewController.js";
import { bindWorkspaceEntityContextMenu } from "../workspaceEntityContextMenu.js";
import { resolveStoryWorkspaceContextMenuItems } from "./storyWorkspaceContextMenu.js";
import { handleWorkspaceStepShortcut } from "../workspaceStepShortcut.js";
import { t } from "../../i18n/index.js";
import { _insertMentionPill, appendMentionPillToPrompt, bindPromptMentionHost, sanitizePromptHtmlForCommit } from "../nodePromptShared.js";
import { shouldSkipPromptTriggerForBulkInput } from "../promptTriggerComposition.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { STORY_REPLICATION_VIDEO_ACCEPT, findStoryReplicationEpisode, getStoryReplicationLocale, getStoryVideoReplicationFooterState, mergeStoryReplicationSourceFiles, reorderStoryVideoReplicationEpisodes, resolveStoryVideoReplicationClipVoiceAssetIds, resolveStoryVideoReplicationHomeTab, syncStoryVideoReplicationProject, validateStoryReplicationVideoFile } from "./storyVideoReplication.js";
import { renderStoryVideoReplicationEpisodeRail, renderStoryVideoReplicationPage, syncStoryVideoReplicationCardElement } from "./storyVideoReplicationPresentation.js";
import { bindStoryReplicationReview } from "./storyReplicationReviewController.js";
import { bindStoryReplicationReplacements } from "./storyReplicationReplacementController.js";
import { updateStoryReplicationReplacement } from "./storyReplicationReplacement.js";
import { selectStoryWorkspaceSurface, getStoryProjectWorkspaceMode } from "./storyWorkspaceSurface.js";
import { bindStoryReplicationIntake, syncStoryReplicationHomeSources } from "./storyReplicationIntakeController.js";
import { createStoryVideoReplicationWorkspaceController } from "./storyVideoReplicationWorkspaceController.js";
import { createStoryHomeWorkspaceController } from "./storyHomeWorkspaceController.js";
import { createAudioPlaybackSurfaceController } from "../../components/audio-node/audioPlaybackSurface.js";
import { clearDeletedStoryCanvasBindings } from "./storyEpisodeCanvas.js";
import { reconcileStoryCanvasMediaNodes } from "./storyCanvasMediaSync.js";
import { createStoryCanvasSyncWorkspaceController } from "./storyCanvasSyncWorkspaceController.js";
import { beginStoryClipTimePillEdit, buildStoryClipMentionCandidates, createStoryClipTimeMentionIcon, getStoryAssetIdFromMentionNodeId, getStoryEpisodeCharacterVoiceEnabled, getStoryClipMentionVoiceState, renderStoryClipPromptMentions, resolveStoryClipAssetMentionRef, setStoryEpisodeCharacterVoiceEnabled, setStoryClipMentionVoiceEnabled, syncStoryClipPromptPillHoverTarget, syncStoryClipPromptPillPresentation } from "./storyClipMentions.js";
import { clearStoryClipAdjustmentUndo } from "./storyClipAdjustment.js";
import { createStoryClipAdjustmentController } from "./storyClipAdjustmentController.js";
import { getStoryPromptModeLabel, normalizeStoryPromptMode, resolveStoryPromptModeDefaultVideoModelId } from "./storyPromptModes.js";
import { STORY_CHARACTER_VOICE_SAMPLE_MAX_CHARACTERS, clearStoryCharacterVoiceReference, hasStoryCharacterVoiceReference, normalizeStoryCharacterVoiceReference, replaceStoryCharacterVoiceReference, selectStoryCharacterVoiceWorkflow } from "./storyCharacterVoice.js";
import { createStoryCharacterVoiceWorkspaceController } from "./storyCharacterVoiceWorkspaceController.js";
import { bindStoryOutlineNavigation, jumpToStoryOutlineSection } from "./storyOutlineNavigation.js";
import { createStoryMarqueeSelectionController } from "./storyMarqueeSelection.js";
import { STORY_ASSET_HOVER_CARD_SELECTOR, applyStoryEpisodePanelRatiosToLayout, beginStoryHorizontalResizeSession, captureStoryAssetListScrollPosition, captureStoryWorkspaceNestedScrollPositions, findStoryAssetForHover, getStoryAssetHoverCard, getStoryAssetHoverCardAppearanceId, getStoryAssetHoverCardId, isStoryGenerateShortcut, normalizeStoryAssetDetailSplitRatio, normalizeStoryAssetSplitRatio, normalizeStoryEpisodePanelRatios, restoreStoryAssetListScrollPosition, restoreStoryWorkspaceNestedScrollPositions, scrollStoryClipPromptHistoryWithWheel, scrollStoryClipStripWithWheel, shouldPreserveStoryWorkspaceNestedWheel } from "./storyWorkspaceInteractions.js";
import { createStoryAssetLayoutResizeController } from "./storyAssetLayoutResizeController.js";
import { STORY_CUSTOM_STYLE_MAX_CHARACTERS, STORY_EPISODE_COUNT_MAX, STORY_EPISODE_COUNT_OPTIONS, STORY_HOME_GENERATION_PROMPTS, STORY_IDEA_MAX_CHARACTERS, STORY_SCRIPT_MAX_CHARACTERS, getNextStoryScriptMode, markStorySummaryDownstreamStale, normalizeGeneratedStoryContract, normalizeGeneratedStoryContinuityFacts, normalizeStoryAspectRatio, normalizeStoryEpisodeCount, normalizeStoryProjectPlanning, normalizeStorySceneMaxSeconds, normalizeStoryScriptMode, resolveGeneratedProjectTitle, resolveStoryTextProviderProfileId } from "./storyProjectPlanning.js";
import { deriveStoryProjectTaskState, reconcilePersistedStoryProjectTasks } from "./storyProjectTaskState.js";
import { buildStoryAssetBatchGenerationPlan, buildStoryAssetGenerationPayload, getStoryAssetGenerationControlState, isStoryAssetAppearanceLoading, isStoryAssetBatchLoading, isStoryAssetCardLoading, isStoryAssetVoiceLoading, normalizeStoryImageGenerationParams, runStoryAssetBatchGenerationPhases, setStoryAssetAppearanceGenerating, setStoryAssetVoiceGenerating, settleStoryAssetBatchLoading } from "./storyAssetGenerationState.js";
import { STORY_ASSET_TAB_LABELS, applyStoryLibraryAdditionUiState, applyStoryProjectUiState, createStoryProjectUiState, duplicateStoryProjectEntry, getStoryProjectHomeEntries, normalizeStoryEpisodeAssetRailTab, normalizeStoryProjectSortOrder, normalizeStoryProjectVoiceEditor, removeStoryProjectEntry } from "./storyProjectSession.js";
import { applyStoryEpisodeVideoModelDefault, applyStoryPromptModeVideoModelDefault, applyStoryAspectRatioToVideoGenerationParams, applyStoryVideoInitialModeDefault, formatStoryClipVideoGenerationDuration, getStoryVideoFixedInputVisibilityKey, normalizeStoryVideoGenerationParams, reconcileStoryClipVideoGenerationDurationChange, recoverUnavailableStoryVideoModelState, resolveStoryClipVideoGenerationParams, resolveStoryClipVideoGenerationSettings, resolveStoryVideoClipDurationConstraints, resolveStoryVideoProvider, seedStoryAspectRatioInVideoGenerationParams, syncStoryPromptModeForVideoModel } from "./storyVideoGenerationSettings.js";
import { getStoryEpisodeBatchControlState, getStoryEpisodeBatchTargets, getStoryEpisodeCardAction, isStoryAssetExtractionOperation, runStoryEpisodeSplitBatchTasks, setStoryEpisodeSplitRunning } from "./storyPlanningTaskState.js";
export { addStoryLibraryAssetsToProject, applyStoryAspectRatioToVideoGenerationParams, applyStoryProjectUiState, buildStoryAssetBatchGenerationPlan, buildStoryAssetGenerationPayload, createStoryProjectUiState, duplicateStoryProjectEntry, getStoryAssetBreakdownEpisodes, getStoryAssetGenerationControlState, getStoryEpisodeBatchControlState, getStoryEpisodeBatchTargets, getStoryEpisodeCardAction, getStoryProjectHomeEntries, isStoryAssetAppearanceLoading, isStoryAssetBatchLoading, isStoryAssetCardLoading, isStoryAssetExperimentalExtractionAvailable, isStoryEpisodeExperimentalSplitAvailable, isStoryAssetVoiceLoading, isStoryAssetExtractionOperation, normalizeStoryEpisodeAssetRailTab, normalizeStoryImageGenerationParams, normalizeStoryProjectSortOrder, normalizeStoryVideoGenerationParams, recoverUnavailableStoryVideoModelState, removeStoryProjectEntry, renderStoryProjectCard, renderStoryProjectSortControl, renderStoryScriptModeControl, resolveStoryEpisodeCardMedia, resolveStoryClipVideoGenerationSettings, resolveStoryVideoClipDurationConstraints, runStoryAssetBatchGenerationPhases, runStoryEpisodeSplitBatchTasks, seedStoryAspectRatioInVideoGenerationParams, setStoryAssetAppearanceGenerating, setStoryAssetVoiceGenerating, setStoryEpisodeSplitRunning, settleStoryAssetBatchLoading, shouldUseStoryEpisodeExperimentalSplit, shouldUseStoryAssetBatchedExtraction, shouldUseStoryAssetParallelExtraction, resolveStoryEpisodeExperimentalErrorMessage };
export { syncStoryCharacterVoicePlayerPreviewUi } from "./storyCharacterVoiceWorkspaceController.js";
const STORY_STEPS = Object.freeze([{
  id: 1,
  label: "剧情大纲"
}, {
  id: 2,
  label: "素材设定"
}, {
  id: 3,
  label: "分集视频"
}]);
const STORY_ASSET_TAB_ORDER = Object.freeze(["character", "scene", "prop", "library"]);
function escapeHtml(_0x44e744) {
  return String(_0x44e744 ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
function normalizeText(_0x5e7942) {
  return String(_0x5e7942 || "").trim();
}
export function syncStoryClipFrameCardSaveError(element_1206e2, _0x41ec7e = "") {
  if (!element_1206e2) {
    return false;
  }
  const text = normalizeText(_0x41ec7e);
  element_1206e2.classList?.toggle?.("is-save-error", Boolean(text));
  if (text) {
    element_1206e2.setAttribute?.("data-tooltip", text);
  } else {
    element_1206e2.removeAttribute?.("data-tooltip");
  }
  element_1206e2.removeAttribute?.("data-native-title");
  element_1206e2.removeAttribute?.("data-tooltip-source");
  element_1206e2.removeAttribute?.("title");
  return true;
}
export function toggleStoryAssetSelectAll(_0xc7f63b = [], _0x533058 = []) {
  return toggleWorkspaceAssetSelectAll(_0xc7f63b, _0x533058);
}
export function toggleStoryAssetSelection(_0x4d8b95 = [], _0x248c5c = "", _0x5747c5 = false) {
  return toggleWorkspaceAssetSelection(_0x4d8b95, _0x248c5c, _0x5747c5);
}
export function updateStoryAssetBatchButtonLabel(_0x53b1c6, _0x5b4cee = "") {
  const _0x417bfa = _0x53b1c6?.querySelector?.(".story-asset-batch-trigger-label");
  if (!_0x417bfa) {
    return false;
  }
  _0x417bfa.textContent = String(_0x5b4cee ?? "");
  return true;
}
export function toggleStoryEpisodeSelectAll(_0x3ce6f8 = [], _0x2d2ef3 = []) {
  return toggleStoryAssetSelectAll(_0x3ce6f8, _0x2d2ef3);
}
function toModelSearchText(_0x17dca5 = {}) {
  return [_0x17dca5.label, _0x17dca5.providerLabel, _0x17dca5.description, _0x17dca5.modelId].filter(Boolean).join(" ").toLowerCase();
}
function isUsableImageUrl(_0x6eb67f) {
  return /^(?:https?:|blob:|data:|\/|images\/|assets\/)/i.test(normalizeText(_0x6eb67f));
}
const storyClipProductionPresentation = createStoryClipProductionPresentation({
  localPathToUrl: localPathToUrl,
  isUsableImageUrl: isUsableImageUrl,
  renderImageOrEmpty: renderImageOrEmpty,
  renderDeleteIcon: renderStoryDeleteIcon,
  renderEpisodeCardActionIcon: renderStoryEpisodeCardActionIcon
});
const {
  resolveEpisodeCardMedia: resolveStoryEpisodeCardMedia
} = storyClipProductionPresentation;
const storyScriptPlanningPresentation = createStoryScriptPlanningPresentation();
const storyAssetSettingsProjection = createStoryAssetSettingsProjection({
  resolveLibraryReference: resolveAssetMentionRef
});
const storyAssetSettingsPresentation = createStoryAssetSettingsPresentation({
  renderAddToLibraryIcon: renderStoryAddToLibraryIcon,
  renderDeleteIcon: renderStoryDeleteIcon,
  renderDownloadButton: renderWorkspaceImageDownloadButton,
  renderHomeParamChevron: renderStoryHomeParamChevron,
  renderImage: renderImageOrEmpty,
  renderImageModelSelector: renderAIGenImageModelSelectorMarkup,
  renderLoadingOverlay: renderStoryAssetLoadingOverlay,
  renderPromptMentions: renderStoryAssetPromptMentions,
  renderSelectionActions: renderWorkspaceAssetSelectionActions,
  renderTabIcon: renderStoryAssetTabIcon,
  renderUploadIcon: renderStoryUploadIcon,
  renderVoiceFooter: buildAudioWorkflowFooterHtml
});
const storyAssetSettingsWorkspacePresentation = createStoryAssetSettingsWorkspacePresentation({
  projection: storyAssetSettingsProjection,
  presentation: storyAssetSettingsPresentation,
  getTabLabel: getStoryAssetTabLabel,
  renderTabIcon: renderStoryAssetTabIcon,
  renderPageFooter: renderPageFooter
});
const {
  getAppearanceActionKey: getStoryAssetAppearanceActionKey,
  getLibraryActionAssetIds: getStoryLibraryActionAssetIds,
  getSelectedAppearance: getSelectedAssetAppearance,
  getSelectedAppearanceIndex: getSelectedAssetAppearanceIndex,
  getSelectedAsset: getSelectedStoryAsset,
  getVisibleAssets: getVisibleStoryAssets,
  isAddedAppearance: isStoryAddedAssetAppearance,
  isSupportedCharacterVoiceFile: isSupportedStoryCharacterVoiceFile,
  renderAppearanceArrow: renderStoryAppearanceArrow,
  renderAssetBatchGenerationControl: renderStoryAssetBatchGenerationControl,
  renderAssetCard: renderStoryAssetCard,
  renderAssetDetail: renderStoryAssetDetail,
  renderAssetPreviewActions: renderStoryAssetPreviewActions,
  renderAssetPromptGenerationControl: renderStoryAssetPromptGenerationControl,
  renderAssetReferenceInput: renderStoryAssetReferenceInput,
  renderAssetsPage,
  renderClipNavigationArrow: renderStoryClipNavigationArrow,
  renderLibraryAddToProjectControl: renderStoryLibraryAddToProjectControl,
  renderLibrarySelectionActions: renderStoryLibrarySelectionActions,
  renderPreviewArrow: renderStoryPreviewArrow,
  renderVoiceIcon: renderStoryVoiceIcon,
  syncCharacterVoiceCapsuleState: syncStoryCharacterVoiceCapsuleState,
  syncCharacterVoicePlayerState: syncStoryCharacterVoicePlayerState
} = storyAssetSettingsWorkspacePresentation;
export { buildMissingStoryAssetImageWarning, formatStoryAssetOccurrences, getStoryAssetBatchDirectMode, getMissingStoryAssetImages, removeStoryAddedAssetAppearance, renderStoryAssetBatchGenerationControl, renderStoryAssetCard, renderStoryAssetDetail, renderStoryAssetPromptGenerationControl, renderStoryAssetReferenceInput, renderStoryLibraryAddToProjectControl, renderStoryLibrarySelectionActions, renderStoryPreviewArrow, shouldRenderStoryAssetRoleTag, syncStoryCharacterVoiceCapsuleState, syncStoryCharacterVoicePlayerState };
const storyWorkspaceChromeProjection = createStoryWorkspaceChromeProjection({
  steps: STORY_STEPS
});
const storyWorkspaceChromePresentation = createStoryWorkspaceChromePresentation();
export function getStoryAssetHoverGridColumns(_0x1ddee8) {
  const _0x247466 = Math.max(1, Math.floor(Number(_0x1ddee8) || 1));
  return Math.ceil(Math.sqrt(_0x247466));
}
export function isStoryAssetHoverLandscape(_0x22889f, _0x10f0e7) {
  return isWorkspaceAssetHoverLandscape(_0x22889f, _0x10f0e7);
}
export function getGeneratedStoryAssetHoverAppearances(_0xa38d8b = [], _0x18811e = "") {
  const text = normalizeText(_0x18811e);
  return (Array.isArray(_0xa38d8b) ? _0xa38d8b : []).filter(_0x3bbc84 => Boolean(normalizeText(_0x3bbc84?.imageUrl)) && (!text || normalizeText(_0x3bbc84?.id) === text));
}
export function buildStoryAssetHoverPreviewContent(_0x34d720, {
  appearanceId = "",
  selectedAssetId = "",
  selectedAppearanceId = "",
  mediaOnly = false
} = {}) {
  return buildWorkspaceAssetHoverPreviewContent(_0x34d720, {
    appearanceId: appearanceId,
    selectedAssetId: selectedAssetId,
    selectedAppearanceId: selectedAppearanceId,
    mediaOnly: mediaOnly,
    getAppearances: getStoryAssetAppearances,
    hasVoiceReference: hasStoryCharacterVoiceReference
  });
}
export function resolveStoryAppearanceWheelDelta(_0xafc94e) {
  const _0x2bd98c = Number(_0xafc94e?.deltaX || 0);
  const _0x4c042f = Number(_0xafc94e?.deltaY || 0);
  const _0x3b93fd = Math.abs(_0x4c042f) >= Math.abs(_0x2bd98c) ? _0x4c042f : _0x2bd98c;
  const _0x371466 = Number(_0xafc94e?.deltaMode || 0);
  const _0x24e095 = _0x371466 === 1 ? 16 : _0x371466 === 2 ? 800 : 1;
  return _0x3b93fd * _0x24e095;
}
export function consumeStoryWheelDirection(_0x379098, _0xafae45, {
  threshold = 24,
  lockDuration = 220,
  now = Date.now()
} = {}) {
  return consumeWorkspaceWheelDirection(_0x379098, _0xafae45, {
    threshold: threshold,
    lockDuration: lockDuration,
    now: now
  });
}
export function getStoryAssetTabLabel(_0x42ca7f) {
  return STORY_ASSET_TAB_LABELS[_0x42ca7f] || STORY_ASSET_TAB_LABELS.character;
}
export function getStoryAssetTabTransitionDirection(_0x40d8e5, _0x46e8e4) {
  return resolveWorkspaceTabTransitionDirection(_0x40d8e5, _0x46e8e4, STORY_ASSET_TAB_ORDER);
}
export function renderStoryAssetTabIcon(_0x5afc1c) {
  return renderWorkspaceAssetTabIcon(_0x5afc1c);
}
const STORY_ASSET_PACKAGE_CATEGORY = "剧本资产";
export function buildStoryAssetPackageItemRequest({
  project = {},
  asset = {},
  appearance = {},
  image = null
} = {}) {
  const text = normalizeText(project?.id);
  const text2 = normalizeText(asset?.id);
  const text3 = normalizeText(appearance?.id);
  const text4 = normalizeText(project?.title) || "未命名剧本";
  const _0x58c478 = ["scene", "prop"].includes(normalizeText(asset?.kind)) ? normalizeText(asset.kind) : "character";
  const storyAssetTabLabel = getStoryAssetTabLabel(_0x58c478);
  const text5 = normalizeText(asset?.name) || "未命名" + storyAssetTabLabel;
  const text6 = normalizeText(appearance?.name) || "基础形象";
  const _0x3f9c9c = image && typeof image === "object" ? image : {
    ...(appearance?.generatedImage && typeof appearance.generatedImage === "object" ? appearance.generatedImage : {}),
    imageUrl: normalizeText(appearance?.imageUrl)
  };
  return {
    packageKey: "story-project:" + text,
    packageName: text4,
    category: STORY_ASSET_PACKAGE_CATEGORY,
    itemKey: "story-appearance:" + text2 + ":" + text3,
    itemName: storyAssetTabLabel + "｜" + text5 + "｜" + text6,
    image: {
      ..._0x3f9c9c,
      imageUrl: normalizeText(_0x3f9c9c.imageUrl || _0x3f9c9c.displayUrl || _0x3f9c9c.url || appearance?.imageUrl)
    },
    metadata: {
      sourceKind: "story-workspace",
      sourceProjectId: text
    },
    itemMetadata: {
      sourceKind: "story-workspace",
      sourceProjectId: text,
      sourceStoryAssetId: text2,
      sourceStoryAppearanceId: text3,
      sourceStoryAssetKind: _0x58c478
    }
  };
}
function renderImageOrEmpty({
  imageUrl = "",
  fallbackImageUrl = "",
  workspaceAssetLibraryImage = false,
  alt = "",
  className = ""
} = {}) {
  if (isUsableImageUrl(imageUrl)) {
    const text = normalizeText(imageUrl);
    const text2 = normalizeText(fallbackImageUrl);
    const _0x2b60ca = workspaceAssetLibraryImage ? " data-workspace-asset-library-image" + (isUsableImageUrl(text2) && text2 !== text ? " data-workspace-asset-library-fallback-src=\"" + escapeHtml(text2) + "\"" : "") : "";
    return "<img class=\"" + escapeHtml(className) + "\" src=\"" + escapeHtml(text) + "\" alt=\"" + escapeHtml(alt) + "\" loading=\"lazy\" decoding=\"async\"" + _0x2b60ca + ">";
  }
  return "<div class=\"" + escapeHtml(className) + " story-media-empty\" role=\"img\" aria-label=\"" + escapeHtml(alt + "待生成") + "\">\n    <span>待生成</span>\n  </div>";
}
export { renderStoryGenerationSpinner };
export function renderStoryAssetLoadingOverlay({
  compact = false,
  title = "图片生成中",
  description = ""
} = {}) {
  return renderWorkspaceAssetLoadingOverlay({
    compact: compact,
    title: title,
    description: description
  });
}
function renderModelIcon(_0x51aed5, _0xed84a3 = "story-model-icon") {
  if (!_0x51aed5?.icon || !isUsableImageUrl(_0x51aed5.icon)) {
    return "";
  }
  return "<img class=\"" + escapeHtml(_0xed84a3) + "\" src=\"" + escapeHtml(_0x51aed5.icon) + "\" alt=\"\" loading=\"eager\" decoding=\"async\">";
}
function renderModelPicker(_0x1b2db8, _0x4587b7, _0x1d4dcb) {
  const _0x409373 = _0x1b2db8.models[_0x4587b7];
  const storyWorkspaceModelChoice = getStoryWorkspaceModelChoice(_0x4587b7, _0x409373);
  const storyWorkspaceModelOptions = getStoryWorkspaceModelOptions(_0x4587b7);
  const map = new Map();
  storyWorkspaceModelOptions.forEach(_0x13b65e => {
    if (!map.has(_0x13b65e.providerLabel)) {
      map.set(_0x13b65e.providerLabel, []);
    }
    map.get(_0x13b65e.providerLabel).push(_0x13b65e);
  });
  const _0xf10d38 = [...map.entries()].map(([_0x42cbac, _0x17c572]) => "<section class=\"story-model-group\">\n        <h4>" + escapeHtml(_0x42cbac) + "</h4>\n        " + _0x17c572.map(_0x6f28fb => "<button type=\"button\" class=\"story-model-option " + (_0x6f28fb.modelId === storyWorkspaceModelChoice?.modelId ? "is-selected" : "") + "\" data-story-model-option=\"" + escapeHtml(_0x6f28fb.modelId) + "\" data-story-model-kind=\"" + escapeHtml(_0x4587b7) + "\" data-story-model-search=\"" + escapeHtml(toModelSearchText(_0x6f28fb)) + "\" role=\"option\" aria-selected=\"" + (_0x6f28fb.modelId === storyWorkspaceModelChoice?.modelId) + "\">\n              " + renderModelIcon(_0x6f28fb) + "\n              <span class=\"story-model-option-copy\">\n                <strong>" + escapeHtml(_0x6f28fb.label) + "</strong>\n                <small>" + escapeHtml(_0x6f28fb.description || _0x6f28fb.providerLabel) + "</small>\n              </span>\n              " + (_0x6f28fb.vip ? "<span class=\"story-model-vip\">VIP</span>" : "") + "\n            </button>").join("") + "\n      </section>").join("");
  return "<div class=\"story-model-picker\" data-story-model-picker=\"" + escapeHtml(_0x1d4dcb) + "\">\n    <button type=\"button\" class=\"story-model-trigger\" data-story-model-trigger aria-haspopup=\"listbox\" aria-expanded=\"false\">\n      " + renderModelIcon(storyWorkspaceModelChoice) + "\n      <span class=\"story-model-trigger-copy\">\n        <small>" + (_0x4587b7 === "text" ? "文本模型" : _0x4587b7 === "image" ? "图像模型" : "视频模型") + "</small>\n        <strong>" + escapeHtml(storyWorkspaceModelChoice?.label || "选择模型") + "</strong>\n      </span>\n    </button>\n    <div class=\"story-model-popover\" data-story-model-popover role=\"listbox\">\n      <label class=\"story-model-search-wrap\">\n        <span>搜索模型</span>\n        <input type=\"search\" class=\"story-model-search\" data-story-model-search-input placeholder=\"输入模型或厂商名称\" autocomplete=\"off\">\n      </label>\n      <div class=\"story-model-options\">" + _0xf10d38 + "</div>\n    </div>\n  </div>";
}
export { getStoryEpisodeToolbarOptions, getStoryProjectCanvasEpisodes };
export function renderProjectToolbar(_0x24cd26) {
  return storyWorkspaceChromePresentation.renderToolbar(storyWorkspaceChromeProjection.projectToolbar(_0x24cd26));
}
export function getStoryScriptWorkflowStage(_0x589d5c = {}) {
  const project = _0x589d5c?.project || {};
  const _0x4c0699 = Array.isArray(_0x589d5c?.episodes) ? _0x589d5c.episodes : [];
  if (project.sourceMode === "upload-original") {
    if (compileStoryEpisodeScripts(_0x4c0699).complete) {
      return "scripts-complete";
    } else {
      return "scripts-pending";
    }
  }
  if (project.summaryStatus === "generating") {
    return "summary-generating";
  }
  if (!normalizeText(project.summary)) {
    return "summary-pending";
  }
  if (project.outlineStatus === "generating") {
    return "outline-generating";
  }
  if (project.outlineStatus === "stale") {
    return "outline-stale";
  }
  if (!_0x4c0699.length) {
    return "summary-ready";
  }
  if (compileStoryEpisodeScripts(_0x4c0699).complete) {
    return "scripts-complete";
  } else {
    return "scripts-pending";
  }
}
export function updateStorySummaryCharacterField(_0x54e216 = [], _0x2d6e47 = -1, _0x3d1b3e = "", _0x37cea5 = "") {
  const _0x269a2a = Array.isArray(_0x54e216) ? _0x54e216[_0x2d6e47] : null;
  const set = new Set(["name", "roleType", "fixedTraits", "visualAppearance", "voiceDescription", "coreTags", "profile", "motivation", "personality", "relationships", "arc"]);
  if (!_0x269a2a || !set.has(_0x3d1b3e)) {
    return false;
  }
  if (_0x3d1b3e === "coreTags") {
    _0x269a2a.coreTags = String(_0x37cea5 || "").split(/[、,，\n]+/).map(_0x15eaf6 => normalizeText(_0x15eaf6)).filter(Boolean);
  } else {
    _0x269a2a[_0x3d1b3e] = String(_0x37cea5 || "");
  }
  return true;
}
export function updateStoryEpisodeOutlineField(_0xb57c1 = {}, _0x548532 = "", _0x3cf9a0 = "", _0x5de148 = "") {
  if (!["synopsis", "hook"].includes(_0x3cf9a0) || !Array.isArray(_0xb57c1?.episodes)) {
    return false;
  }
  const index = _0xb57c1.episodes.findIndex(_0x3c0a8f => String(_0x3c0a8f?.id || "") === String(_0x548532 || ""));
  if (index < 0) {
    return false;
  }
  if (_0xb57c1.episodes[index]?.script?.fullText) {
    _0xb57c1.episodes = invalidateStoryEpisodeScriptsFrom(_0xb57c1.episodes, index);
  }
  _0xb57c1.episodes[index][_0x3cf9a0] = String(_0x5de148 ?? "");
  return true;
}
export function isStoryOutlineSectionOpen(_0x31fd43 = {}, _0x20d6fe = "", _0xbb1418 = false) {
  const outlineSectionOpenState = _0x31fd43?.outlineSectionOpenState;
  if (outlineSectionOpenState && Object.prototype.hasOwnProperty.call(outlineSectionOpenState, _0x20d6fe)) {
    return outlineSectionOpenState[_0x20d6fe] === true;
  }
  return Boolean(_0xbb1418);
}
function createStoryScriptPlanningEpisodeView(_0x5a000f, _0x33ea11, _0x2e954e) {
  const _0x100247 = Array.isArray(_0x5a000f.data?.episodes) ? _0x5a000f.data.episodes : [];
  const project = _0x5a000f.data?.project || {};
  const _0x4ab354 = Math.max(0, Math.trunc(Number(_0x2e954e) || 0));
  const _0x5b863c = Math.max(1, Math.trunc(Number(_0x33ea11?.number) || _0x4ab354 + 1));
  const id = _0x33ea11?.id;
  const text = normalizeText(id);
  const _0x5b4add = Boolean(_0x33ea11?.script?.fullText);
  const _0x38c6b3 = _0x5a000f.generatingEpisodeScriptId === id;
  const _0x140f17 = Array.isArray(_0x5a000f.selectedScriptEpisodeIds) ? _0x5a000f.selectedScriptEpisodeIds : [];
  const text2 = normalizeText(_0x5a000f.generatingEpisodeScriptId);
  return {
    id: text,
    index: _0x4ab354,
    number: _0x5b863c,
    title: _0x33ea11?.title || "",
    synopsis: _0x33ea11?.synopsis || "",
    hook: _0x33ea11?.hook || "",
    scriptFullText: _0x33ea11?.script?.fullText || "",
    isComplete: _0x5b4add,
    isGenerating: _0x38c6b3,
    isSelected: _0x140f17.includes(id),
    isOpen: text2 ? _0x38c6b3 : isStoryOutlineSectionOpen(_0x5a000f, "episode-" + text, _0x4ab354 < 2),
    canSelect: !_0x5b4add && _0x4ab354 >= getNextStoryEpisodeScriptIndex(_0x100247),
    canGenerate: project.sourceMode !== "upload-original" && project.outlineStatus !== "stale" && canGenerateStoryEpisodeScript(_0x100247, _0x4ab354),
    selectionMode: _0x5a000f.scriptSelectionMode === true,
    disabled: Boolean(_0x5a000f.storyPlanningOperation),
    generationMessage: _0x5a000f.episodeScriptGenerationStatus || "正在生成第 " + _0x5b863c + " 集完整剧本",
    allowRegeneration: project.sourceMode !== "upload-original" && project.outlineStatus !== "stale",
    regeneration: {
      isConfirming: normalizeText(_0x5a000f.pendingRegenerationTarget) === "episode-script:" + text,
      disabled: Boolean(_0x5a000f.storyPlanningOperation || _0x5a000f.isGeneratingStory)
    }
  };
}
function createStoryScriptPlanningEpisodeSectionView(_0x1dad0f) {
  const project = _0x1dad0f.data?.project || {};
  const _0x2dac08 = Array.isArray(_0x1dad0f.data?.episodes) ? _0x1dad0f.data.episodes : [];
  const _0x171f02 = compileStoryEpisodeScripts(_0x2dac08);
  const _0x5d9db3 = Array.isArray(_0x1dad0f.selectedScriptEpisodeIds) ? _0x1dad0f.selectedScriptEpisodeIds : [];
  const _0x340297 = _0x5d9db3.length ? getStoryEpisodeScriptBatchTargets(_0x2dac08, _0x5d9db3) : [];
  const _0x38b00d = _0x1dad0f.scriptSelectionMode === true;
  return {
    episodes: _0x2dac08.map((_0x20d702, _0x11b7b2) => createStoryScriptPlanningEpisodeView(_0x1dad0f, _0x20d702, _0x11b7b2)),
    isUploadedOriginal: project.sourceMode === "upload-original",
    isOutlineGenerating: _0x1dad0f.storyPlanningOperation === "planning-episode-outlines",
    loadingMessage: _0x1dad0f.storyPlanningStatus || "正在生成所有分集大纲...",
    complete: _0x171f02.complete,
    selectionMode: _0x38b00d,
    batchCount: _0x38b00d ? _0x340297.length : Math.max(0, _0x171f02.totalCount - _0x171f02.completedCount),
    isStale: project.outlineStatus === "stale",
    busy: Boolean(_0x1dad0f.storyPlanningOperation),
    batchGenerating: _0x1dad0f.storyPlanningOperation === "writing-episode-scripts",
    batchCancelRequested: _0x1dad0f.episodeScriptBatchCancelRequested === true
  };
}
export function renderStoryEpisodeOutlineItem(_0x85b252, _0x47eb0c, _0x9169ec) {
  return storyScriptPlanningPresentation.renderPlanning({
    kind: "episode-item",
    item: createStoryScriptPlanningEpisodeView(_0x85b252, _0x47eb0c, _0x9169ec)
  });
}
function renderStoryAssetContinuationIcon() {
  return "<svg viewBox=\"0 0 24 24\" aria-hidden=\"true\"><path d=\"M8 5.5 18 12 8 18.5Z\"/></svg>";
}
export function renderStoryEpisodeOutlineSection(_0x1cabbb) {
  return storyScriptPlanningPresentation.renderPlanning({
    kind: "episode-section",
    section: createStoryScriptPlanningEpisodeSectionView(_0x1cabbb)
  });
}
export function renderStoryTextRequestDebugAction({
  isDeveloperMode = false,
  action = "",
  title = "只预览下一次请求，不发送 API",
  disabled = false
} = {}) {
  if (!isDeveloperMode || !normalizeText(action)) {
    return "";
  }
  return renderRequestDebugButton("data-story-action=\"" + escapeHtml(action) + "\" title=\"" + escapeHtml(title) + "\" " + (disabled ? "disabled" : ""));
}
export function renderStoryScriptGenerationFooter(_0x196bdf) {
  const _0x3f9450 = compileStoryEpisodeScripts(_0x196bdf.data.episodes);
  const _0x58ca2f = Math.max(0, _0x3f9450.totalCount - _0x3f9450.completedCount);
  const nextStoryEpisodeScriptIndex = getNextStoryEpisodeScriptIndex(_0x196bdf.data.episodes);
  const _0x21861d = _0x196bdf.data.episodes[nextStoryEpisodeScriptIndex] || null;
  const _0x4b0158 = _0x21861d ? Math.max(1, Math.trunc(Number(_0x21861d.number) || nextStoryEpisodeScriptIndex + 1)) : 0;
  const _0x2aa7ab = Boolean(_0x196bdf.storyPlanningOperation);
  const _0x4cc4fa = _0x196bdf.storyPlanningOperation === "writing-episode-scripts";
  const _0x2bf247 = _0x196bdf.storyPlanningOperation === "writing-episode-script";
  const _0x4f1aba = _0x196bdf.episodeScriptBatchCancelRequested === true;
  const _0x4f7ccc = _0x196bdf.scriptSelectionMode ? getStoryEpisodeScriptBatchTargets(_0x196bdf.data.episodes, _0x196bdf.selectedScriptEpisodeIds) : [];
  const _0x5a3314 = _0x4f7ccc.length;
  const _0x4f1073 = _0x196bdf.scriptSelectionMode ? "data-story-action=\"generate-episode-scripts-batch\" data-story-script-batch-scope=\"selected\"" : "data-story-action=\"generate-next-episode-script\"";
  const _0x32e228 = _0x196bdf.scriptSelectionMode ? "生成 " + _0x5a3314 + " 集" : _0x21861d ? "生成第 " + _0x4b0158 + " 集" : "已全部生成";
  const _0x190e9c = _0x2aa7ab || (_0x196bdf.scriptSelectionMode ? !_0x5a3314 : !_0x21861d);
  const _0x2c95a7 = renderStoryTextRequestDebugAction({
    isDeveloperMode: Boolean(_0x196bdf.experimentalSplitAvailable),
    action: "debug-episode-script-request",
    title: "只预览下一集正文的实际请求，不发送 API",
    disabled: _0x2aa7ab || !_0x21861d
  });
  const _0x12aca6 = _0x4cc4fa ? "<button type=\"button\" class=\"story-primary-button\" data-story-action=\"cancel-episode-scripts-batch\" aria-label=\"取消尚未开始的分集\" " + (_0x4f1aba ? "disabled" : "") + ">" + (_0x4f1aba ? "已取消排队" : "取消") + "</button>" : "<button type=\"button\" class=\"story-secondary-button\" data-story-action=\"generate-episode-scripts-batch\" data-story-script-batch-scope=\"all\" " + (_0x2aa7ab || !_0x58ca2f ? "disabled" : "") + ">生成全集</button>\n       <button type=\"button\" class=\"story-primary-button\" " + _0x4f1073 + " " + (_0x190e9c ? "disabled" : "") + " aria-busy=\"" + _0x2bf247 + "\">" + (_0x2bf247 ? renderStoryGenerationSpinner({
    button: true
  }) : "") + escapeHtml(_0x2bf247 ? _0x196bdf.storyPlanningStatus || "正在生成分集正文" : _0x32e228) + "</button>";
  return renderPageFooter(_0x196bdf, {
    title: "分集大纲生成完成后，将按顺序生成剧本正文",
    hint: _0x196bdf.episodeScriptGenerationStatus || "已完成 " + _0x3f9450.completedCount + "/" + _0x3f9450.totalCount + " 集",
    actionsMarkup: "\n      " + _0x2c95a7 + "\n      " + _0x12aca6 + "\n      <button type=\"button\" class=\"story-secondary-button story-script-continue-button\" data-story-action=\"continue-to-assets\" aria-label=\"进入下一步：人设与素材拆解\" " + (_0x2aa7ab ? "disabled" : "") + ">" + renderStoryAssetContinuationIcon() + "</button>"
  });
}
export { getStoryAssetExperimentalDraftDisplay, isStoryAssetLocalQualityRevalidationDraft };
export function renderStoryAssetExtractionFooter(_0x6c4522 = {}) {
  const _0x44ae13 = Boolean(_0x6c4522.storyPlanningOperation);
  const _0xd72577 = _0x6c4522.storyPlanningOperation === "extracting-assets-experimental";
  const storyPlanningStatus = _0x6c4522.storyPlanningStatus || "正在提取角色、场景与道具";
  const storyAssetExperimentalDraftDisplay = getStoryAssetExperimentalDraftDisplay(_0x6c4522.data?.assetExtractionDraft);
  const storyAssetExperimentalDraftDisplay2 = getStoryAssetExperimentalDraftDisplay(_0x6c4522.data?.experimentalAssetExtractionDraft);
  const _0x15f9df = _0x6c4522.storyPlanningOperation === "extracting-assets-experimental" ? "混合提取中" : storyAssetExperimentalDraftDisplay2.hasProgress ? storyAssetExperimentalDraftDisplay2.actionLabel : "开发测试";
  const _0x539a78 = storyAssetExperimentalDraftDisplay2.hasProgress ? storyAssetExperimentalDraftDisplay2.summary : "开发测试 V1：先由本地 PP-UIE 建立候选清单；中短剧本仍把完整原文交给角色、场景、道具三条专用 API，超长剧本只提交受预算约束的剧情证据。每类最多一次且不自动重试；失败不会写入本地兜底提示词，也不会覆盖现有素材";
  const _0x190dfc = storyAssetExperimentalDraftDisplay2.hasProgress ? "" : " title=\"" + escapeHtml(_0x539a78) + "\"";
  const _0x2b04bb = _0x44ae13 ? storyPlanningStatus : storyAssetExperimentalDraftDisplay.hasProgress ? storyAssetExperimentalDraftDisplay.actionLabel : "下一步：提取角色、场景与道具";
  const _0x5b9d3a = !_0x44ae13 && storyAssetExperimentalDraftDisplay.needsModelChange ? "<div class=\"story-asset-recovery-model-picker\">\n        <span>切换文本模型</span>\n        " + renderAIGenTextModelSelectorMarkup({
    modelId: _0x6c4522.models?.text,
    provider: _0x6c4522.textProvider,
    providerProfileId: _0x6c4522.textProviderProfileId,
    includeRunningHubInternational: true,
    getDisplayModelName: getDisplayModelName,
    className: "story-asset-recovery-text-model-selector"
  }) + "\n      </div>" : "";
  const _0x36fce9 = _0x6c4522.experimentalAssetExtractionAvailable ? "<button type=\"button\" class=\"story-secondary-button story-experimental-asset-extraction\" data-story-action=\"extract-assets-experimental\"" + _0x190dfc + " " + (_0x44ae13 ? "disabled" : "") + " aria-busy=\"" + _0xd72577 + "\">" + (_0xd72577 ? renderStoryGenerationSpinner({
    button: true
  }) : "") + escapeHtml(_0x15f9df) + "</button>" : "";
  const _0x41b9f7 = renderStoryTextRequestDebugAction({
    isDeveloperMode: Boolean(_0x6c4522.experimentalAssetExtractionAvailable),
    action: "debug-asset-extraction-experimental-request",
    title: "只预览首批本地素材抽取输入，不运行模型",
    disabled: _0x44ae13
  });
  return renderPageFooter(_0x6c4522, {
    nextLabel: "下一步：提取角色、场景与道具",
    nextAction: "extract-assets",
    title: storyAssetExperimentalDraftDisplay.hasProgress ? "素材提取进度" : "",
    hint: storyAssetExperimentalDraftDisplay.summary || storyAssetExperimentalDraftDisplay2.summary,
    actionsMarkup: "\n      " + _0x41b9f7 + "\n      " + _0x36fce9 + "\n      " + _0x5b9d3a + "\n      " + renderRequestDebugButton("data-story-action=\"debug-asset-extraction-request\"") + "\n      <button type=\"button\" class=\"story-next-button\" data-story-action=\"extract-assets\" " + (_0x44ae13 ? "disabled" : "") + " aria-busy=\"" + _0x44ae13 + "\">" + (_0x44ae13 ? renderStoryGenerationSpinner({
      button: true
    }) : "") + "<span>" + escapeHtml(_0x2b04bb) + "</span>" + (_0x44ae13 ? "" : "<span class=\"story-next-arrow\" aria-hidden=\"true\">→</span>") + "</button>"
  });
}
export function renderStoryEpisodeOutlinePlanningFooter(_0x4ef772 = {}, {
  stale = false
} = {}) {
  const _0x461d2b = Boolean(_0x4ef772.storyPlanningOperation);
  const _0x51ce90 = stale ? "重新运行" : "生成分集大纲";
  const _0x483486 = renderStoryTextRequestDebugAction({
    isDeveloperMode: Boolean(_0x4ef772.experimentalSplitAvailable),
    action: "debug-episode-outline-request",
    title: "只预览生成分集大纲的实际请求，不发送 API",
    disabled: _0x461d2b
  });
  const _0x278789 = _0x461d2b ? _0x4ef772.storyPlanningStatus || "正在生成分集大纲" : _0x51ce90;
  return renderPageFooter(_0x4ef772, {
    nextLabel: _0x51ce90,
    nextAction: "plan-episode-outlines",
    title: stale ? "故事蓝图已修改" : "",
    hint: stale ? "现有分集内容仍然保留；重新运行后将按当前蓝图更新" : "",
    actionsMarkup: "\n      " + _0x483486 + "\n      <button type=\"button\" class=\"story-next-button\" data-story-action=\"plan-episode-outlines\" " + (_0x461d2b ? "disabled" : "") + " aria-busy=\"" + _0x461d2b + "\">" + (_0x461d2b ? renderStoryGenerationSpinner({
      button: true
    }) : "") + "<span>" + escapeHtml(_0x278789) + "</span>" + (_0x461d2b ? "" : "<span class=\"story-next-arrow\" aria-hidden=\"true\">→</span>") + "</button>"
  });
}
function createStoryScriptPlanningPageView(_0x3fa9e2, _0x29b368 = "") {
  const project = _0x3fa9e2.data?.project || {};
  const _0x3835c0 = Array.isArray(_0x3fa9e2.data?.episodes) ? _0x3fa9e2.data.episodes : [];
  const _0x2d7118 = project.sourceMode === "upload-original";
  const _0x42e7c9 = project.sourceMode === "upload-rewrite";
  const _0x5f133b = _0x3fa9e2.storyPlanningOperation === "planning-episode-outlines";
  const _0x415db6 = Boolean(_0x5f133b || _0x3fa9e2.scriptGenerationFocusMode && _0x3835c0.length);
  const isStoryOutlineSectionOpen2 = !_0x415db6 && isStoryOutlineSectionOpen(_0x3fa9e2, "original", true);
  const isStoryOutlineSectionOpen3 = !_0x415db6 && isStoryOutlineSectionOpen(_0x3fa9e2, "summary", true);
  const isStoryOutlineSectionOpen4 = _0x415db6 || isStoryOutlineSectionOpen(_0x3fa9e2, "episodes", true);
  const _0x510a05 = Boolean(_0x3fa9e2.storyPlanningOperation || _0x3fa9e2.isGeneratingStory);
  return {
    isUploadedOriginal: _0x2d7118,
    isUploadedRewrite: _0x42e7c9,
    originalCreative: project.originalCreative || project.sourceDocument?.text || "",
    rewriteInstruction: project.rewriteInstruction || "",
    originalOpen: isStoryOutlineSectionOpen2,
    summaryOpen: isStoryOutlineSectionOpen3,
    episodesOpen: isStoryOutlineSectionOpen4,
    summary: {
      status: project.summaryStatus,
      loadingMessage: _0x3fa9e2.generationStatus || "正在根据原始创意生成剧本摘要...",
      isStale: project.outlineStatus === "stale",
      episodeCount: normalizeStoryEpisodeCount(project.planning?.episodeCount),
      storyType: project.storyType,
      targetAudience: project.targetAudience,
      logline: project.logline,
      coreHook: project.coreHook,
      synopsis: project.summary,
      background: project.background,
      setting: project.setting,
      contract: project.storyContract,
      plotBeats: project.plotBeats,
      continuityFacts: project.continuityFacts,
      characters: project.characters || []
    },
    summaryRegeneration: {
      isConfirming: normalizeText(_0x3fa9e2.pendingRegenerationTarget) === "summary",
      disabled: _0x510a05
    },
    outlineRegeneration: {
      isConfirming: normalizeText(_0x3fa9e2.pendingRegenerationTarget) === "episode-outlines",
      disabled: _0x510a05
    },
    outlineStatus: project.outlineStatus,
    episodeSection: createStoryScriptPlanningEpisodeSectionView(_0x3fa9e2),
    footerMarkup: _0x29b368
  };
}
export function renderOutlinePage(_0x5cc5e1) {
  const project = _0x5cc5e1.data?.project || {};
  const storyScriptWorkflowStage = getStoryScriptWorkflowStage(_0x5cc5e1.data);
  const _0x3cbd4f = project.sourceMode === "upload-original";
  const _0x4db4ef = _0x5cc5e1.storyPlanningOperation === "planning-episode-outlines";
  const _0x3790fe = _0x4db4ef ? renderStoryEpisodeOutlinePlanningFooter(_0x5cc5e1, {
    stale: project.outlineStatus === "stale"
  }) : storyScriptWorkflowStage === "scripts-pending" ? _0x3cbd4f ? renderStoryAssetExtractionFooter(_0x5cc5e1) : renderStoryScriptGenerationFooter(_0x5cc5e1) : storyScriptWorkflowStage === "summary-ready" ? renderStoryEpisodeOutlinePlanningFooter(_0x5cc5e1) : storyScriptWorkflowStage === "outline-stale" ? renderStoryEpisodeOutlinePlanningFooter(_0x5cc5e1, {
    stale: true
  }) : storyScriptWorkflowStage === "scripts-complete" ? renderStoryAssetExtractionFooter(_0x5cc5e1) : "";
  return storyScriptPlanningPresentation.renderPlanning({
    kind: "page",
    page: createStoryScriptPlanningPageView(_0x5cc5e1, _0x3790fe)
  });
}
export function renderStoryAssetBreakdownPage(_0x168a8f = {}) {
  const storyAssetBreakdownEpisodes = getStoryAssetBreakdownEpisodes(_0x168a8f);
  const _0x497dff = Math.trunc(Number(_0x168a8f.assetBreakdownVisibleCount) || 0);
  const _0x5cfa6f = Math.min(storyAssetBreakdownEpisodes.length, Math.max(storyAssetBreakdownEpisodes.length ? 1 : 0, _0x497dff));
  const _0x2d32df = storyAssetBreakdownEpisodes.slice(0, _0x5cfa6f);
  return storyScriptPlanningPresentation.renderAssetBreakdown({
    episodes: _0x2d32df
  });
}
function renderStoryChapter(_0x568e62, _0x308431) {
  return "<article class=\"story-chapter-card\" data-story-chapter-index=\"" + _0x308431 + "\">\n    <label class=\"story-chapter-title\"><span>第 " + (_0x308431 + 1) + " 章</span><input type=\"text\" value=\"" + escapeHtml(_0x568e62.title || "") + "\" data-story-chapter-title=\"" + _0x308431 + "\"></label>\n    <label class=\"story-chapter-content\"><span>章节正文</span><textarea data-story-chapter-content=\"" + _0x308431 + "\">" + escapeHtml(_0x568e62.content || "") + "</textarea></label>\n  </article>";
}
export function renderStoryEpisodeCardActionIcon(_0x4120e9 = "generate") {
  if (_0x4120e9 === "edit") {
    return "<svg viewBox=\"0 0 24 24\" fill=\"none\" aria-hidden=\"true\"><path d=\"M5 19h4l10-10-4-4L5 15v4Z\"/><path d=\"m13.5 6.5 4 4M5 19l4-1\"/></svg>";
  }
  if (_0x4120e9 === "regenerate") {
    return "<svg viewBox=\"0 0 24 24\" fill=\"none\" aria-hidden=\"true\"><path d=\"M20 11a8 8 0 1 0-2.34 5.66\"/><path d=\"M20 4v7h-7\"/></svg>";
  }
  return "<svg viewBox=\"0 0 24 24\" fill=\"none\" aria-hidden=\"true\"><rect x=\"4\" y=\"5\" width=\"12\" height=\"14\" rx=\"2\"/><path d=\"M4 10h12M8 5v14M18.5 4v5M16 6.5h5\"/></svg>";
}
export function renderStoryEpisodeExperimentalSplitAction(_0x2fc103 = {}, {
  isDeveloperMode = false,
  disabled = false,
  busy = false
} = {}) {
  if (!isDeveloperMode) {
    return "";
  }
  const _0x2f0699 = Math.max(1, Math.trunc(Number(_0x2fc103?.number) || 1));
  const storyEpisodeCardAction = getStoryEpisodeCardAction(_0x2fc103);
  return "<button type=\"button\" class=\"story-episode-experimental-split story-episode-experimental-split--after-" + storyEpisodeCardAction.kind + "\" data-story-action=\"experimental-split-episode\" data-story-episode-id=\"" + escapeHtml(_0x2fc103?.id) + "\" aria-label=\"使用开发测试生成第 " + _0x2f0699 + " 集\" title=\"仅开发者模式可用：使用实验性分批生成流程，先规划整集蓝图，再分批生成 3–5 个片段\" " + (disabled ? "disabled" : "") + " aria-busy=\"" + busy + "\">" + (busy ? renderStoryGenerationSpinner({
    button: true
  }) : renderStoryEpisodeCardActionIcon("generate")) + "<span>" + (busy ? "生成中" : "开发测试") + "</span></button>";
}
export function renderStoryEpisodeExperimentalModeToggle(_0x2635d0 = false, {
  disabled = false
} = {}) {
  const _0xf03e25 = _0x2635d0 === true;
  const _0x474593 = _0xf03e25 ? "实验模式已开启：生成、重新生成和批量拆分将使用实验性分批生成流程；任务会逐批执行，耗时可能增加，结果仍在持续优化" : "开启后，生成、重新生成和批量拆分将使用实验性分批生成流程；任务会逐批执行，耗时可能增加，结果仍在持续优化";
  return "<button type=\"button\" class=\"story-experimental-mode-toggle " + (_0xf03e25 ? "is-active" : "") + "\" data-story-action=\"toggle-experimental-split-mode\" aria-pressed=\"" + _0xf03e25 + "\" aria-label=\"" + (_0xf03e25 ? "关闭" : "开启") + "实验模式\" title=\"" + _0x474593 + "\" " + (disabled ? "disabled" : "") + "><span class=\"story-experimental-mode-track\" aria-hidden=\"true\"><span class=\"story-experimental-mode-thumb\"></span></span><span class=\"story-experimental-mode-label\">实验模式</span></button>";
}
export function renderStoryEpisodeRequestDebugAction(_0x1d4105 = {}, {
  isDeveloperMode = false,
  disabled = false
} = {}) {
  if (!isDeveloperMode) {
    return "";
  }
  const _0x29fc35 = Math.max(1, Math.trunc(Number(_0x1d4105?.number) || 1));
  const storyEpisodeCardAction = getStoryEpisodeCardAction(_0x1d4105);
  return renderRequestDebugButton("data-story-action=\"debug-experimental-split-request\" data-story-episode-id=\"" + escapeHtml(_0x1d4105?.id) + "\" title=\"调试第 " + _0x29fc35 + " 集实验分批请求\" " + (disabled ? "disabled" : ""));
}
export function renderStoryEpisodeSplitDraftStatus(_0x7eb65c = {}, {
  disabled = false
} = {}) {
  const splitDraft = _0x7eb65c?.splitDraft;
  const _0xb9a597 = Array.isArray(splitDraft?.items) ? splitDraft.items : [];
  const _0x1e8949 = _0xb9a597.reduce((_0x39bbb1, _0x46a6ec) => _0x39bbb1 + (_0x46a6ec?.status === "valid" && Array.isArray(_0x46a6ec?.clips) ? _0x46a6ec.clips.length : 0), 0);
  const _0x242719 = _0xb9a597.filter(_0x484538 => _0x484538?.status !== "valid");
  const _0x3b6034 = _0x242719.length;
  if (!_0x3b6034) {
    return "";
  }
  const text = normalizeText((Array.isArray(splitDraft?.rejectedClips) ? splitDraft.rejectedClips : []).find(_0x455cf1 => normalizeText(_0x455cf1?.message))?.message || _0x242719.find(_0xfa9972 => normalizeText(_0xfa9972?.error?.message))?.error?.message);
  const _0x582a3a = _0x242719.some(_0x3d8e2d => Array.isArray(_0x3d8e2d?.rawClips) && _0x3d8e2d.rawClips.length > 0);
  const _0x181d67 = _0x1e8949 > 0 || _0x582a3a;
  const _0x2f7e73 = _0x1e8949 > 0 ? "应用 " + _0x1e8949 + " 个合格片段" : "重新校验已保存结果";
  const _0x582abf = _0x1e8949 > 0 ? "只应用已通过校验的片段，不调用模型" : "使用当前规则重新校验已保存的片段，不调用模型";
  const _0x182c47 = _0x181d67 ? "<button type=\"button\" class=\"story-secondary-button story-episode-split-draft-repair\" data-story-action=\"repair-episode-split-draft\" data-story-episode-id=\"" + escapeHtml(_0x7eb65c?.id) + "\" title=\"" + _0x582abf + "\" " + (disabled ? "disabled" : "") + ">" + _0x2f7e73 + "</button>" : "<span class=\"story-episode-split-draft-guidance\">请点击右上角重新生成</span>";
  return "<div class=\"story-episode-split-draft\" role=\"status\" aria-live=\"polite\">\n    <span class=\"story-episode-split-draft-copy\">本次返回未完全通过：已保留 " + _0x1e8949 + " 个合格片段和 " + _0x3b6034 + " 项原始错误；当前旧版本未被覆盖。" + (text ? " 失败原因：" + escapeHtml(text) : "") + "</span>\n    " + _0x182c47 + "\n  </div>";
}
function createStoryEpisodeCardPresentation(_0x349201, _0x296286) {
  const _0x419264 = _0x349201.selectedEpisodeIds.includes(_0x296286.id);
  const isArray = Array.isArray(_0x349201?.data?.assets);
  const _0x8af96d = isArray ? deriveStoryEpisodeAssetSummary(_0x296286, _0x349201.data.assets) : {
    characterCount: Number(_0x296286?.characterCount) || 0,
    sceneCount: Number(_0x296286?.sceneCount) || 0,
    propCount: Number(_0x296286?.propCount) || 0
  };
  const storyEpisodeGenerationControlState = getStoryEpisodeGenerationControlState(_0x349201, _0x296286.id);
  const isGenerating = storyEpisodeGenerationControlState.isGenerating;
  const storyEpisodeStatus = deriveStoryEpisodeStatus(_0x296286.clips);
  const storyEpisodeCardAction = getStoryEpisodeCardAction(_0x296286);
  const _0x1b757f = _0x349201.episodeSelectionMode === true;
  return {
    id: _0x296286.id,
    number: _0x296286.number,
    sequenceLabel: _0x349201.data?.project?.sourceMode === "video-replication" ? "视频 " + _0x296286.number : "第 " + _0x296286.number + " 集",
    title: _0x296286.title,
    status: storyEpisodeStatus,
    characterCount: _0x8af96d.characterCount,
    sceneCount: _0x8af96d.sceneCount,
    propCount: _0x8af96d.propCount,
    clipCount: _0x296286.clipCount,
    isChecked: _0x419264,
    isSelectionMode: _0x1b757f,
    isSplitting: isGenerating,
    disabled: storyEpisodeGenerationControlState.disabled,
    actionKind: storyEpisodeCardAction.kind,
    actionLabel: storyEpisodeCardAction.label,
    media: resolveStoryEpisodeCardMedia(_0x296286),
    experimentalActionMarkup: renderStoryEpisodeExperimentalSplitAction(_0x296286, {
      isDeveloperMode: Boolean(_0x349201.experimentalSplitAvailable),
      disabled: storyEpisodeGenerationControlState.disabled,
      busy: isGenerating
    }),
    requestDebugMarkup: renderStoryEpisodeRequestDebugAction(_0x296286, {
      isDeveloperMode: Boolean(_0x349201.experimentalSplitAvailable),
      disabled: storyEpisodeGenerationControlState.disabled
    }),
    splitDraftMarkup: renderStoryEpisodeSplitDraftStatus(_0x296286, {
      disabled: storyEpisodeGenerationControlState.disabled
    })
  };
}
export function renderEpisodeCard(_0x2da809, _0x351954) {
  return storyClipProductionPresentation.renderOverview({
    kind: "card",
    card: createStoryEpisodeCardPresentation(_0x2da809, _0x351954)
  });
}
export function renderEpisodesPage(_0x15aa3e) {
  const storyEpisodeBatchControlState = getStoryEpisodeBatchControlState(_0x15aa3e);
  const storyVideoEpisodes = getStoryVideoEpisodes(_0x15aa3e.data.episodes);
  const shouldUseStoryEpisodeExperimentalSplit2 = shouldUseStoryEpisodeExperimentalSplit(_0x15aa3e);
  const disabled = storyEpisodeBatchControlState.disabled || Array.isArray(_0x15aa3e.splittingEpisodeIds) && _0x15aa3e.splittingEpisodeIds.length > 0;
  const _0x506e1c = storyVideoEpisodes.length > 0 && storyVideoEpisodes.every(_0x3ff628 => _0x15aa3e.selectedEpisodeIds.includes(_0x3ff628.id));
  return storyClipProductionPresentation.renderOverview({
    kind: "page",
    title: _0x15aa3e.workspaceSurface === "replication" ? "视频列表" : "分集视频",
    eyebrow: _0x15aa3e.workspaceSurface === "replication" ? "分段提示词与视频制作" : "剧本拆分结果",
    description: _0x15aa3e.workspaceSurface === "replication" ? "选择视频生成分段提示词，完成后进入视频制作。" : "每一集会形成一套片段脚本；确认后可创建为新的画布页面。",
    experimentalMode: shouldUseStoryEpisodeExperimentalSplit2,
    experimentalModeToggleMarkup: renderStoryEpisodeExperimentalModeToggle(shouldUseStoryEpisodeExperimentalSplit2, {
      disabled: disabled
    }),
    selectionMode: _0x15aa3e.episodeSelectionMode === true,
    allEpisodesSelected: _0x506e1c,
    selectedCount: _0x15aa3e.selectedEpisodeIds.length,
    batchControl: storyEpisodeBatchControlState,
    cards: storyVideoEpisodes.map(_0x22bc20 => createStoryEpisodeCardPresentation(_0x15aa3e, _0x22bc20)),
    footerMarkup: renderPageFooter(_0x15aa3e, {
      nextLabel: "保存并返回项目列表",
      isLast: true
    })
  });
}
function renderPageFooter(_0x467f62, _0x213dfb = {}) {
  return storyWorkspaceChromePresentation.renderFooter(storyWorkspaceChromeProjection.projectFooter(_0x467f62, _0x213dfb));
}
function getSelectedEpisode(_0x4df084) {
  return _0x4df084.data.episodes.find(_0x34eb90 => _0x34eb90.id === _0x4df084.selectedEpisodeId) || _0x4df084.data.episodes[0];
}
function getSelectedClip(_0x48fe64, _0x46d8d8) {
  return _0x46d8d8?.clips?.find(_0x4668be => _0x4668be.id === _0x48fe64.selectedClipId) || _0x46d8d8?.clips?.[0] || null;
}
function getStoryEpisodeAssetRailHelp(_0x2131c1) {
  if (_0x2131c1 === "frames") {
    return "视频提取画面与裁剪片段，可拖入提示词或删除";
  }
  if (_0x2131c1 === "library") {
    return "连接画布素材库，可拖入提示词";
  }
  return "拖入提示词";
}
export function renderEpisodeAssetRail(_0x701095) {
  const selectedEpisode = getSelectedEpisode(_0x701095);
  const assets = deriveStoryEpisodeAssetSummary(selectedEpisode, _0x701095.data.assets).assets;
  const text = normalizeText(selectedEpisode?.id);
  const _0x2d05c2 = Array.isArray(selectedEpisode?.clips) ? selectedEpisode.clips : [];
  const set = new Set(_0x2d05c2.map(_0x5ae986 => normalizeText(_0x5ae986?.id)).filter(Boolean));
  const _0x6b9aab = normalizeStoryClipFrames(_0x701095.data.clipFrames).filter(_0x3fa25c => {
    const text2 = normalizeText(_0x3fa25c.episodeId);
    if (text2) {
      return text2 === text;
    }
    return set.has(normalizeText(_0x3fa25c.clipId));
  });
  const storyEpisodeAssetRailTab = normalizeStoryEpisodeAssetRailTab(_0x701095.episodeAssetRailTab);
  const _0x53273c = buildWorkspaceAssetLibraryItems({
    allowedTypes: null
  }).map(_0x183327 => {
    const text2 = normalizeText(_0x183327.mediaKind);
    return {
      ..._0x183327,
      mediaKind: text2,
      imageUrl: text2 === "image" ? normalizeText(_0x183327.thumbnailUrl || _0x183327.sourceUrl) : normalizeText(_0x183327.thumbnailUrl),
      typeLabel: getWorkspaceAssetLibraryMediaLabel(text2)
    };
  });
  return storyClipProductionPresentation.renderAssetRail({
    activeTab: storyEpisodeAssetRailTab,
    helpText: getStoryEpisodeAssetRailHelp(storyEpisodeAssetRailTab),
    assetKindLabels: Object.fromEntries(["character", "scene", "prop"].map(_0x7f84a0 => [_0x7f84a0, getStoryAssetTabLabel(_0x7f84a0)])),
    assets: assets.map(_0x351b47 => ({
      id: _0x351b47.id,
      name: _0x351b47.name,
      kind: _0x351b47.kind,
      imageUrl: getStoryAssetBaseAppearance(_0x351b47)?.imageUrl || getStoryAssetAppearances(_0x351b47).find(_0x43c92c => normalizeText(_0x43c92c.imageUrl))?.imageUrl || ""
    })),
    clips: _0x2d05c2.map(_0x41d616 => ({
      id: _0x41d616?.id,
      title: _0x41d616?.title
    })),
    frames: _0x6b9aab.map(_0x5ae60e => ({
      id: _0x5ae60e.id,
      name: _0x5ae60e.name,
      clipId: _0x5ae60e.clipId,
      clipTitle: _0x5ae60e.clipTitle,
      captureSavePending: _0x5ae60e.captureSavePending === true,
      mentionId: buildStoryClipFrameMentionId(_0x5ae60e.id),
      mediaType: getStoryClipFrameMediaType(_0x5ae60e),
      imageUrl: resolveStoryClipFrameImageUrl(_0x5ae60e),
      mediaUrl: resolveStoryClipFrameMediaUrl(_0x5ae60e)
    })),
    libraryAssets: _0x53273c
  });
}
function renderEpisodeDetail(_0x3524a1) {
  const selectedEpisode = getSelectedEpisode(_0x3524a1);
  const selectedClip = getSelectedClip(_0x3524a1, selectedEpisode);
  const project = _0x3524a1.data?.project || {};
  const storyStyleSelection = resolveStoryStyleSelection({
    styleId: project.videoStyleId,
    stylePrompt: project.videoStylePrompt,
    videoStyle: project.videoStyle
  });
  const _0x2cb0ab = [storyStyleSelection.label, normalizeStoryAspectRatio(project.aspectRatio)].filter(Boolean);
  const _0x544711 = (selectedEpisode?.clips || []).length > 1;
  if (selectedEpisode && _0x3524a1.selectedEpisodeId !== selectedEpisode.id) {
    _0x3524a1.selectedEpisodeId = selectedEpisode.id;
  }
  if (selectedClip && _0x3524a1.selectedClipId !== selectedClip.id) {
    _0x3524a1.selectedClipId = selectedClip.id;
  }
  const storyEpisodePanelRatios = normalizeStoryEpisodePanelRatios(_0x3524a1.episodeAssetPanelRatio, _0x3524a1.episodeEditorPanelRatio);
  const _0x270d03 = storyClipProduction.renderEpisode(_0x3524a1, selectedEpisode, selectedClip);
  return storyClipProductionPresentation.renderDetail({
    title: selectedClip?.title || "片段脚本",
    clipMeta: _0x2cb0ab,
    ratios: storyEpisodePanelRatios,
    hasMultipleClips: _0x544711,
    assetRailMarkup: renderEpisodeAssetRail(_0x3524a1),
    episodeRailMarkup: project.sourceMode === "video-replication" ? renderStoryVideoReplicationEpisodeRail(getStoryEpisodeToolbarOptions(_0x3524a1.data.episodes), _0x3524a1.selectedEpisodeId) : "",
    referenceSummary: _0x270d03.referenceSummary,
    promptSurface: _0x270d03.promptSurface,
    navigationMarkup: _0x544711 ? "" + renderStoryClipNavigationArrow("previous") + renderStoryClipNavigationArrow("next") : "",
    videoPreview: _0x270d03.videoPreview,
    timeline: _0x270d03.timeline
  });
}
function renderProjectPage(_0x15166c) {
  if (_0x15166c.step === 0 && _0x15166c.view === "project" && isStoryCollaborationProject(_0x15166c.data)) {
    return renderStoryConceptionPage(_0x15166c);
  }
  if (_0x15166c.view === "episode") {
    return renderEpisodeDetail(_0x15166c);
  }
  if (_0x15166c.step === 1 && _0x15166c.data?.project?.sourceMode === "video-replication") {
    const storyReplicationLocale = getStoryReplicationLocale(_0x15166c.data.project?.replication?.targetLocale);
    const storyStyleSelection = resolveStoryStyleSelection({
      styleId: _0x15166c.data.project?.videoStyleId,
      stylePrompt: _0x15166c.data.project?.videoStylePrompt,
      videoStyle: _0x15166c.data.project?.videoStyle
    });
    return renderStoryVideoReplicationPage({
      episodes: _0x15166c.data.episodes,
      targetLabel: storyReplicationLocale.label,
      styleLabel: storyStyleSelection.label,
      selectionMode: _0x15166c.replicationSelectionMode === true,
      footerMarkup: renderStoryVideoReplicationFooter(_0x15166c)
    });
  }
  if (_0x15166c.step === 1 && isStoryAssetExtractionOperation(_0x15166c.storyPlanningOperation)) {
    return renderStoryAssetBreakdownPage(_0x15166c);
  }
  if (_0x15166c.step === 2) {
    return renderAssetsPage(_0x15166c);
  }
  if (_0x15166c.step === 3) {
    return renderEpisodesPage(_0x15166c);
  }
  return renderOutlinePage(_0x15166c);
}
function renderStoryVideoReplicationFooter(_0x37abd1) {
  const storyVideoReplicationFooterState = getStoryVideoReplicationFooterState(_0x37abd1.data, {
    localizing: isStoryAssetExtractionOperation(_0x37abd1.storyPlanningOperation),
    planningStatus: _0x37abd1.storyPlanningStatus
  });
  return renderPageFooter(_0x37abd1, {
    title: storyVideoReplicationFooterState.title,
    hint: storyVideoReplicationFooterState.hint,
    actionsMarkup: "<button type=\"button\" class=\"story-next-button story-replication-next-button" + (storyVideoReplicationFooterState.actionAttention ? " is-attention" : "") + "\" data-story-action=\"" + storyVideoReplicationFooterState.action + "\" " + (storyVideoReplicationFooterState.actionDisabled ? "disabled" : "") + " aria-busy=\"" + storyVideoReplicationFooterState.busy + "\">" + (storyVideoReplicationFooterState.busy ? renderStoryGenerationSpinner({
      button: true
    }) : "") + "<span>" + escapeHtml(storyVideoReplicationFooterState.actionLabel) + "</span>" + (storyVideoReplicationFooterState.busy ? "" : "<span class=\"story-next-arrow\" aria-hidden=\"true\">→</span>") + "</button>"
  });
}
function findStoryAsset(_0x4c2840, _0x596473) {
  return _0x4c2840.data.assets.find(_0x514db8 => _0x514db8.id === _0x596473) || null;
}
function getStoryAssetPromptEditorContext(_0x28e5e1 = {}, _0xec64ce = null) {
  const text = normalizeText(_0xec64ce?.dataset?.storyAssetPromptAssetId);
  const text2 = normalizeText(_0xec64ce?.dataset?.storyAssetPromptAppearanceId);
  if (!text || !text2) {
    return {
      asset: null,
      appearance: null
    };
  }
  const _0x39c07b = (Array.isArray(_0x28e5e1?.data?.assets) ? _0x28e5e1.data.assets : []).find(_0x3a8001 => normalizeText(_0x3a8001?.id) === text) || null;
  const _0x849f43 = _0x39c07b ? getStoryAssetAppearances(_0x39c07b).find(_0x190382 => normalizeText(_0x190382?.id) === text2) || null : null;
  return {
    asset: _0x39c07b,
    appearance: _0x849f43
  };
}
export function updateStoryAssetPromptFromEditor(_0x53c1de = {}, _0x411af3 = null) {
  const {
    asset: asset,
    appearance: appearance
  } = getStoryAssetPromptEditorContext(_0x53c1de, _0x411af3);
  if (!asset || !appearance || asset.isLibraryAsset) {
    return false;
  }
  appearance.prompt = readStoryAssetPromptText(_0x411af3);
  if (normalizeText(getStoryAssetAppearances(asset)[0]?.id) === normalizeText(appearance.id)) {
    asset.prompt = appearance.prompt;
  }
  return true;
}
function updateSelectedClipPrompt(_0x105df3, _0x26cfb3) {
  const selectedEpisode = getSelectedEpisode(_0x105df3);
  const selectedClip = getSelectedClip(_0x105df3, selectedEpisode);
  if (selectedClip) {
    selectedClip.prompt = sanitizePromptHtmlForCommit(String(_0x26cfb3 || ""));
  }
}
function syncProjectChapterContent(_0x2473d7) {
  if (normalizeText(_0x2473d7?.outlineStatus) !== "completed" && !_0x2473d7?.compiledScript) {
    _0x2473d7.sourceChapters = (_0x2473d7.chapters || []).map(_0x312d32 => ({
      id: normalizeText(_0x312d32?.id),
      title: normalizeText(_0x312d32?.title),
      content: normalizeText(_0x312d32?.content)
    }));
  }
  const _0x330175 = (_0x2473d7.chapters || []).map(_0x55e981 => (normalizeText(_0x55e981.title) + "\n" + normalizeText(_0x55e981.content)).trim()).filter(Boolean).join("\n\n");
  _0x2473d7.plotScript = _0x330175;
  _0x2473d7.narrationScript = _0x330175;
}
export function reportStoryWorkspaceApiError(_0x280ed1, error, payload = {}) {
  const text = normalizeText(_0x280ed1) || "unknown-operation";
  const _0x59fbdc = Number(error?.status);
  const _0x45257d = {
    operation: text,
    message: normalizeText(error?.message || error) || "未知错误",
    model: normalizeText(payload?.model),
    provider: normalizeText(error?.provider || payload?.provider),
    status: Number.isFinite(_0x59fbdc) ? _0x59fbdc : null,
    code: error?.code ?? null,
    type: normalizeText(error?.type || error?.name) || "Error",
    retryable: typeof error?.retryable === "boolean" ? error.retryable : null,
    raw: error?.raw ?? null
  };
  globalThis.console?.error?.("[storyWorkspace][" + text + "] API 请求失败", _0x45257d, error);
  return _0x45257d;
}
export function resolveStoryTaskResultDestination(_0x36eb08 = {}, _0x2171ab = {}) {
  const _0x480299 = Array.isArray(_0x36eb08?.episodes) ? _0x36eb08.episodes : [];
  const _0x247295 = Array.isArray(_0x36eb08?.assets) ? _0x36eb08.assets : [];
  const text = normalizeText(_0x2171ab?.episodeId);
  const _0xbaca96 = _0x480299.find(_0x4e7fc6 => normalizeText(_0x4e7fc6?.id) === text);
  if (_0xbaca96 && Array.isArray(_0xbaca96.clips) && _0xbaca96.clips.length) {
    const text2 = normalizeText(_0x2171ab?.clipId);
    const _0x4b478b = _0xbaca96.clips.find(_0x43f5b8 => normalizeText(_0x43f5b8?.id) === text2) || _0xbaca96.clips[0];
    return {
      view: "episode",
      step: 3,
      episodeId: normalizeText(_0xbaca96.id),
      clipId: normalizeText(_0x4b478b?.id)
    };
  }
  const text2 = normalizeText(_0x2171ab?.assetId);
  const _0x316a12 = _0x247295.find(_0x2ae844 => normalizeText(_0x2ae844?.id) === text2);
  if (_0x316a12) {
    return {
      view: "project",
      step: 2,
      assetId: normalizeText(_0x316a12.id),
      assetFilter: normalizeText(_0x316a12.kind) || "character"
    };
  }
  const storyWorkspaceStep = normalizeStoryWorkspaceStep(_0x2171ab?.step);
  return {
    view: "project",
    step: storyWorkspaceStep,
    outlineSectionId: storyWorkspaceStep === 1 ? normalizeText(_0x2171ab?.outlineSectionId) : ""
  };
}
export function notifyStoryTaskResult(_0xff7ee1, _0x3b3f99, _0x4ea1e2 = "info", {
  details: _0xeb0ae4,
  duration: _0x59f311,
  toastOptions: _0x4b230d,
  consoleObject = globalThis.console
} = {}) {
  const _0x372b6c = _0x4ea1e2 === "warning" ? "warn" : String(_0x4ea1e2 || "info");
  const _0x394b9a = String(_0x3b3f99 || "").trim() || "任务状态已更新。";
  const error = consoleObject?.error || consoleObject?.log;
  if (_0x372b6c === "error" && typeof error === "function") {
    const _0x509a52 = {
      tone: _0x372b6c,
      message: _0x394b9a,
      timestamp: new Date().toISOString()
    };
    if (_0xeb0ae4 === undefined) {
      error.call(consoleObject, "[storyWorkspace][task-result]", _0x509a52);
    } else {
      error.call(consoleObject, "[storyWorkspace][task-result]", _0x509a52, _0xeb0ae4);
    }
  }
  if (typeof _0xff7ee1 !== "function") {
    return false;
  }
  if (_0x59f311 === undefined && _0x4b230d === undefined) {
    _0xff7ee1(_0x394b9a, _0x372b6c);
  } else {
    _0xff7ee1(_0x394b9a, _0x372b6c, _0x59f311, _0x4b230d);
  }
  return true;
}
export function notifyStoryTextGenerationComplete(_0x5abfe3, {
  playSound = playCompletionSound,
  showNotification = showGenerationCompleteNotification,
  navigationTarget = null
} = {}) {
  const _0x35c70e = String(_0x5abfe3 || "").trim() || "剧本工作室文本生成完成。";
  return Promise.allSettled([Promise.resolve().then(() => playSound("generation-success")), Promise.resolve().then(() => showNotification({
    body: _0x35c70e,
    ...(navigationTarget ? {
      navigation: navigationTarget
    } : {})
  }))]);
}
export function initStoryWorkspace({
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  adjustClipPrompt = null,
  generateStory = null,
  generateEpisodeScript = null,
  extractAssets = null,
  extractAssetsParallel = null,
  extractAssetsExperimental = null,
  planEpisodes = null,
  recoverEpisodeSplitDraft = null,
  splitEpisode = null,
  splitEpisodesBatch = null,
  splitEpisodeExperimental = null,
  reviewEpisodeSplit = null,
  extractDocumentText = null,
  analyzeSourceVideo = null,
  createEpisodeCanvas = null,
  createProjectCanvas = null,
  subscribeCanvasNodeDeletions = null,
  subscribeCanvasMediaNodeChanges = null,
  getCanvasMediaSnapshot = null,
  syncClipFrameToCanvas = null,
  deleteCanvasNodes = null,
  generateAssetImage = null,
  saveAssetPackageItem = null,
  saveMedia = saveMediaDownload,
  loadWorkspace = null,
  saveWorkspace = null,
  projectPackages = null,
  requestWorkspaceMode = () => false
} = {}) {
  if (!documentObject?.body) {
    return null;
  }
  const elementById = documentObject.getElementById("storyWorkspaceRoot");
  if (elementById?._storyWorkspaceApi) {
    return elementById._storyWorkspaceApi;
  }
  const elementById2 = documentObject.getElementById("v2-wrap");
  if (!elementById2) {
    return null;
  }
  const storyWorkspaceAssetData = normalizeStoryWorkspaceAssetData(createDemoStoryWorkspaceData());
  storyWorkspaceAssetData.project.planning = normalizeStoryProjectPlanning(storyWorkspaceAssetData.project, {
    allowDeveloperPromptModes: windowObject?.DEV_MODE === true
  });
  const storyWorkspaceModelId = resolveStoryWorkspaceModelId("text");
  const storyWorkspaceModelId2 = resolveStoryWorkspaceModelId("image");
  const storyWorkspaceModelId3 = resolveStoryWorkspaceModelId("video");
  const _0x46a1ea = {
    storyProjectSessionId: 1,
    storyProjectSessionById: {
      [normalizeText(storyWorkspaceAssetData.project?.id)]: 1
    },
    experimentalSplitAvailable: isStoryEpisodeExperimentalSplitAvailable(windowObject),
    experimentalAssetExtractionAvailable: isStoryAssetExperimentalExtractionAvailable(windowObject),
    developerModeAvailable: windowObject?.DEV_MODE === true,
    view: "home",
    step: 1,
    homeTab: "generate",
    uploadInputMode: "file",
    replicationSourceFiles: [],
    replicationSourcePreviewUrls: [],
    replicationTargetLocale: "zh-CN",
    idea: "",
    scriptFileName: "",
    scriptText: "",
    scriptCharacterCount: null,
    isGeneratingStory: false,
    isParsingDocument: false,
    canvasSyncPending: false,
    canvasSyncScope: "",
    hasCreatedProject: false,
    projectTitleEdited: false,
    projects: [],
    projectSearchQuery: "",
    projectSortOrder: "updated-desc",
    showArchivedProjects: false,
    openProjectMenuId: "",
    pendingDeleteProjectId: "",
    pendingDeleteAssetAppearanceKey: "",
    generationStatus: "",
    storyPlanningOperation: "",
    storyPlanningStatus: "",
    assetBreakdownEpisodes: [],
    assetBreakdownVisibleCount: 0,
    scriptSelectionMode: false,
    selectedScriptEpisodeIds: [],
    generatingEpisodeScriptId: "",
    isBatchGeneratingScripts: false,
    episodeScriptBatchId: "",
    episodeScriptBatchCancelRequested: false,
    scriptGenerationFocusMode: false,
    outlineSectionOpenState: {},
    pageScrollPositions: {},
    episodeScriptGenerationStatus: "",
    pendingRegenerationTarget: "",
    pendingClipInput: null,
    generatingClipId: "",
    generatingClipIds: [],
    pendingDeleteClipId: "",
    clipAdjustmentOpen: false,
    clipAdjustmentInstruction: "",
    clipAdjustmentPromptMode: "",
    clipAdjustmentPromptModeOpen: false,
    clipAdjustmentLanguage: "",
    clipAdjustmentLanguageOpen: false,
    clipPromptHistoryOpen: false,
    clipAdjustmentGeneratingIds: [],
    clipSelectionMode: false,
    selectedClipGenerationIds: [],
    clipBatchGenerationByEpisode: {},
    textProvider: getStoryWorkspaceModelChoice("text", storyWorkspaceModelId)?.provider || "",
    textProviderProfileId: "",
    imageProvider: resolveModelProvider(storyWorkspaceModelId2),
    imageGenerationParams: normalizeStoryImageGenerationParams(storyWorkspaceModelId2),
    imageGenerationParamsByModel: {},
    assetPromptPresetId: STORY_CHARACTER_ASSET_PROMPT_PRESET_NONE_ID,
    sceneAssetPromptPresetId: STORY_SCENE_ASSET_PROMPT_PRESET_NONE_ID,
    videoProvider: resolveStoryVideoProvider(storyWorkspaceModelId3),
    videoProviderProfileId: "",
    videoProviderProfileIdByModel: {},
    videoGenerationParams: applyStoryAspectRatioToVideoGenerationParams(storyWorkspaceModelId3, {}, storyWorkspaceAssetData.project?.aspectRatio),
    videoGenerationParamsByModel: {},
    scriptMode: "plot",
    assetFilter: "character",
    assetLibraryDisclosure: createWorkspaceAssetLibraryDisclosure(),
    assetSplitRatio: 50,
    assetDetailSplitRatio: 50,
    episodeAssetPanelRatio: 22,
    episodeEditorPanelRatio: 34,
    episodeAssetRailTab: "assets",
    assetSelectionMode: false,
    selectedAssetIds: [],
    exportingAssetAppearanceKey: "",
    experimentalSplitMode: false,
    episodeSelectionMode: false,
    selectedEpisodeIds: [],
    splittingEpisodeIds: [],
    episodeBatchSplitOperation: "",
    episodeBatchSplitStatus: "",
    episodeBatchSplitId: "",
    episodeBatchSplitCancelRequested: false,
    assetAppearanceIndexes: {},
    assetAppearanceMotion: "",
    selectedAssetId: storyWorkspaceAssetData.assets.find(_0x1618cb => _0x1618cb.kind === "character")?.id || "",
    selectedEpisodeId: storyWorkspaceAssetData.episodes[0]?.id || "",
    selectedClipId: storyWorkspaceAssetData.episodes[0]?.clips?.[0]?.id || "",
    pendingAssetUploadId: "",
    pendingAssetAppearanceId: "",
    pendingCharacterVoiceAssetId: "",
    characterVoiceEditor: null,
    characterVoicePanelMotion: "",
    generatingAppearanceKeys: [],
    generatingVoiceAssetIds: [],
    isBatchGenerating: false,
    batchGeneratingAssetIds: [],
    batchGeneratingAppearanceKeys: [],
    batchGeneratingVoiceAssetIds: [],
    assetBatchId: "",
    assetBatchCancelRequested: false,
    batchGenerationLabel: "",
    data: storyWorkspaceAssetData,
    models: {
      text: storyWorkspaceModelId,
      image: storyWorkspaceModelId2,
      video: storyWorkspaceModelId3
    }
  };
  const element = documentObject.createElement("section");
  element.id = "storyWorkspaceRoot";
  element.className = "story-workspace-root";
  element.dataset.uiStop = "1";
  element.hidden = true;
  element.setAttribute("aria-hidden", "true");
  element.innerHTML = "<div class=\"story-workspace-shell\" data-story-workspace-shell>\n    <div class=\"story-workspace-toolbar\" data-story-toolbar></div>\n    <div class=\"story-page-stage\" data-story-page-stage>\n      <main class=\"story-page-viewport\" data-story-page-viewport></main>\n      <div class=\"story-workspace-generation-loading storyboard-script-loading-overlay\" data-story-planning-loading role=\"status\" aria-live=\"polite\" hidden>\n        <div class=\"storyboard-script-loading-spinner\"></div>\n        <div class=\"storyboard-script-loading-label\" data-story-planning-loading-label>正在提取角色、场景与道具</div>\n        <div class=\"storyboard-script-loading-bar\"><div class=\"storyboard-script-loading-bar-fill\"></div></div>\n      </div>\n    </div>\n  </div>\n  <div class=\"story-canvas-sync-loading storyboard-script-loading-overlay\" data-story-canvas-sync-loading role=\"status\" aria-live=\"polite\" aria-label=\"正在加入画布\" aria-hidden=\"true\" tabindex=\"-1\" hidden>\n    <div class=\"storyboard-script-loading-spinner\"></div>\n    <strong class=\"storyboard-script-loading-label\">正在加入画布</strong>\n    <small>同步完成后将自动跳转到画布</small>\n  </div>\n  <div class=\"story-asset-hover-preview\" data-story-asset-hover-preview role=\"tooltip\" aria-hidden=\"true\"></div>\n  <div class=\"story-clip-video-history-menu\" data-story-clip-video-history-menu aria-hidden=\"true\"></div>\n  <input class=\"story-hidden-input\" type=\"file\" data-story-script-file accept=\".txt,.docx,.pdf\">\n  <input class=\"story-hidden-input\" type=\"file\" data-story-replication-video-file accept=\"" + STORY_REPLICATION_VIDEO_ACCEPT + "\" multiple>\n  <input class=\"story-hidden-input\" type=\"file\" data-story-asset-file accept=\"image/*\">\n  <input class=\"story-hidden-input\" type=\"file\" data-story-asset-reference-file accept=\"image/*\">\n  <input class=\"story-hidden-input\" type=\"file\" data-story-character-voice-file accept=\".mp3,.wav,.m4a,audio/mpeg,audio/wav,audio/x-wav,audio/mp4,audio/x-m4a\">\n  <input class=\"story-hidden-input\" type=\"file\" data-story-clip-input-file>";
  elementById2.appendChild(element);
  const storyLibraryAssignmentMenuPortal = createStoryLibraryAssignmentMenuPortal({
    storyRoot: element,
    windowObject: windowObject
  });
  const _0x2b640f = (_0x172f69 = element) => storyLibraryAssignmentMenuPortal.closeAppearance(_0x172f69);
  const _0x58a467 = _0x2b2445 => storyLibraryAssignmentMenuPortal.openAppearance(_0x2b2445);
  const _0x5ee54e = (_0x185d7b = element) => storyLibraryAssignmentMenuPortal.closeTarget(_0x185d7b);
  const _0x52458f = _0x51f59b => storyLibraryAssignmentMenuPortal.toggleTarget(_0x51f59b);
  const _0x1363a3 = element.querySelector("[data-story-toolbar]");
  const _0x2fa296 = element.querySelector("[data-story-workspace-shell]");
  const element_2437fb = element.querySelector("[data-story-page-stage]");
  const element_1f811e = element.querySelector("[data-story-page-viewport]");
  const _0x5e4bff = element.querySelector("[data-story-planning-loading]");
  const _0x24eba6 = element.querySelector("[data-story-planning-loading-label]");
  const _0x1b4991 = element.querySelector("[data-story-canvas-sync-loading]");
  const _0xdc6c4a = element.querySelector("[data-story-asset-hover-preview]");
  const _0x4b8bb0 = element.querySelector("[data-story-clip-video-history-menu]");
  const _0x222ec0 = element.querySelector("[data-story-script-file]");
  const _0x49803d = element.querySelector("[data-story-replication-video-file]");
  const _0x5f4c78 = element.querySelector("[data-story-asset-file]");
  const _0x3e617c = element.querySelector("[data-story-asset-reference-file]");
  const _0x21ef4b = element.querySelector("[data-story-character-voice-file]");
  const _0x3368b0 = element.querySelector("[data-story-clip-input-file]");
  let _0x145d9d = "";
  let _0x1d089a = null;
  let _0x2e3181 = null;
  let _0x49e1b2 = null;
  let _0x519284 = null;
  let _0x4c908e = null;
  let _0x111ca1 = "";
  let _0x485aec = "";
  let _0x278b76 = [];
  let _0xf91527 = "";
  const map = new Map();
  const map2 = new Map();
  let _0x111978 = 0;
  const storyAssetHoverPreviewController = createStoryAssetHoverPreviewController({
    previewElement: _0xdc6c4a,
    getState: () => _0x46a1ea,
    getSelectedAppearance: getSelectedAssetAppearance,
    buildContent: buildStoryAssetHoverPreviewContent,
    isStoryAssetHoverLandscape: isStoryAssetHoverLandscape,
    documentObject: documentObject,
    windowObject: windowObject
  });
  const _0x327677 = (..._0x10f601) => storyAssetHoverPreviewController.show(..._0x10f601);
  let _0x574db0 = null;
  const _0xa6b14f = {
    accumulator: 0,
    lockedUntil: 0
  };
  const weakMap = new WeakMap();
  const workspacePageTransitionController = createWorkspacePageTransitionController({
    windowObject: windowObject,
    disposePage: _0x397b4a
  });
  const map3 = new Map();
  const set = new Set();
  const set2 = new Set();
  const storyTaskBatchCancellationRegistry = createStoryTaskBatchCancellationRegistry();
  const storyTaskBatchCancellationRegistry2 = createStoryTaskBatchCancellationRegistry();
  const storyProjectDataOwner = createStoryProjectDataOwner({
    state: _0x46a1ea
  });
  let _0x4f49a2 = false;
  let _0x2988c5 = false;
  let _0x3e6e62 = null;
  const workspacePresentationLifecycle = createWorkspacePresentationLifecycle({
    getRoot: () => element,
    getContentKey: () => coordinator.getRevision()
  });
  const _0x434f23 = () => {
    const isStoryEpisodeExperimentalSplitAvailable2 = isStoryEpisodeExperimentalSplitAvailable(windowObject);
    const isStoryAssetExperimentalExtractionAvailable2 = isStoryAssetExperimentalExtractionAvailable(windowObject);
    const _0x395300 = windowObject?.DEV_MODE === true;
    if (_0x46a1ea.experimentalSplitAvailable === isStoryEpisodeExperimentalSplitAvailable2 && _0x46a1ea.experimentalAssetExtractionAvailable === isStoryAssetExperimentalExtractionAvailable2 && _0x46a1ea.developerModeAvailable === _0x395300) {
      return;
    }
    _0x46a1ea.experimentalSplitAvailable = isStoryEpisodeExperimentalSplitAvailable2;
    _0x46a1ea.experimentalAssetExtractionAvailable = isStoryAssetExperimentalExtractionAvailable2;
    _0x46a1ea.developerModeAvailable = _0x395300;
    _0x46a1ea.homeTab = resolveStoryVideoReplicationHomeTab(_0x46a1ea, _0x46a1ea.homeTab);
    if (_0x46a1ea.data?.project) {
      _0x46a1ea.data.project.planning = normalizeStoryProjectPlanning(_0x46a1ea.data.project, {
        allowDeveloperPromptModes: _0x395300
      });
      schedule({
        immediate: true
      });
    }
    if (_0x4f49a2) {
      return;
    }
    if (_0x2988c5) {
      _0x325d8d();
    }
  };
  windowObject?.addEventListener?.("aicanvas:runtime-info", _0x434f23);
  windowObject?.addEventListener?.("dev-mode-changed", _0x434f23);
  const _0x49e2b8 = (_0x408eff, _0x186488 = "info", _0x10cc93, _0x528d91) => {
    if (typeof windowObject?.showToast === "function") {
      if (_0x10cc93 === undefined && _0x528d91 === undefined) {
        windowObject.showToast(_0x408eff, _0x186488);
      } else {
        windowObject.showToast(_0x408eff, _0x186488, _0x10cc93, _0x528d91);
      }
    }
  };
  const _0x2678ed = (_0x687899, _0x530902 = {}) => ({
    source: "story-workspace",
    projectId: normalizeText(_0x687899?.projectId),
    ..._0x530902
  });
  const _0x1a8749 = (_0x21b702, _0x120544 = {}) => {
    const _0x1d31cc = _0x21b702?.credentialPromptShown === true || showProviderApiKeyMissingToastForError(_0x21b702, {
      ..._0x120544
    });
    if (_0x1d31cc) {
      notifyStoryTaskResult(null, _0x21b702?.getUserMessage?.() || _0x21b702?.message || "生成任务缺少可用的 API Key。", "error", {
        details: _0x21b702
      });
    }
    return _0x1d31cc;
  };
  const _0x255bec = (_0x556051, _0x1612b1 = "info", _0x52ef7c, _0x2337d2) => {
    if (_0x1612b1 === "error" && _0x52ef7c && _0x1a8749(_0x52ef7c)) {
      return true;
    }
    const _0x1b2f7e = Boolean(_0x2337d2?.projectId);
    return notifyStoryTaskResult(windowObject?.showToast, _0x556051, _0x1612b1, {
      details: _0x52ef7c,
      ...(_0x1b2f7e ? {
        duration: 10000,
        toastOptions: {
          ariaLabel: String(_0x556051 || "任务完成").trim() + "，点击查看结果",
          onClick: () => {
            _0x4eae3e(_0x2337d2);
          }
        }
      } : {})
    });
  };
  const _0x95f5c4 = (_0x3c39cf, _0x174666, _0x57a66d, {
    notificationMessage = _0x3c39cf,
    tone = "success",
    details: _0x35b180,
    showResultToast = true
  } = {}) => {
    const _0x1728b6 = _0x2678ed(_0x174666, _0x57a66d);
    const _0x2c2cd8 = showResultToast ? _0x255bec(_0x3c39cf, tone, _0x35b180, _0x1728b6) : false;
    notifyStoryTextGenerationComplete(notificationMessage, {
      navigationTarget: _0x1728b6
    });
    return _0x2c2cd8;
  };
  const _0x351b79 = (_0xcd301d, _0x4bf327, _0x4da01e, _0x4220c3, _0x10f4bb) => _0x95f5c4(_0xcd301d, _0x4da01e, _0x4220c3, {
    tone: _0x4bf327,
    details: _0x10f4bb
  });
  const _0x165554 = (_0x4202bc, _0x5e1129, _0x4e5cdc, {
    notificationMessage = _0x4202bc,
    tone = "success",
    details: _0x5b5abf
  } = {}) => _0x95f5c4(_0x4202bc, _0x5e1129, _0x4e5cdc, {
    notificationMessage: notificationMessage,
    tone: tone,
    details: _0x5b5abf
  });
  const _0x24fcb6 = subscribeGenerationCompleteNotificationClicks(_0x324a1b => {
    if (_0x324a1b?.source !== "story-workspace") {
      return;
    }
    _0x4eae3e(_0x324a1b);
  });
  function _0x222ace(_0x42ea3a) {
    return JSON.parse(JSON.stringify(_0x42ea3a));
  }
  const workspacePersistencePresentation = createWorkspacePersistencePresentation({
    getRoot: () => element
  });
  const storyProjectPersistenceWorkspaceController = createStoryProjectPersistenceWorkspaceController({
    state: _0x46a1ea,
    projectData: storyProjectDataOwner,
    windowObject: windowObject,
    saveWorkspace: saveWorkspace,
    onPersistenceState: _0x67edeb => workspacePersistencePresentation.update(_0x67edeb),
    projectPackages: projectPackages,
    advanceProjectSession: _0x4dd851 => advanceProjectSession(_0x46a1ea, _0x4dd851),
    openStoredProject: (..._0x42008a) => _0x3eea2e(..._0x42008a),
    render: (..._0x4c7a6d) => _0x325d8d(..._0x4c7a6d),
    showToast: _0x49e2b8
  });
  const {
    collectStoredProject: collectStoredProject,
    coordinator: coordinator,
    importProjectPackage: importProjectPackage,
    importProjectPackageResult: importProjectPackageResult,
    persistNow: persistNow,
    schedule: schedule,
    syncCurrentProjectEntry: syncCurrentProjectEntry
  } = storyProjectPersistenceWorkspaceController;
  const storyAssetLayoutResizeController = createStoryAssetLayoutResizeController({
    state: _0x46a1ea,
    viewportElement: element_1f811e,
    documentObject: documentObject,
    windowObject: windowObject,
    schedulePersistence: schedule
  });
  const {
    beginAssetDetailSplitResize: beginAssetDetailSplitResize,
    beginAssetSplitResize: beginAssetSplitResize
  } = storyAssetLayoutResizeController;
  function _0xcf5535(_0x5107a2 = {}) {
    const {
      changed: changed
    } = storyProjectDataOwner.applyChanges((_0x45d0f0, {
      isCurrent: _0x3b40e3
    }) => {
      const _0xd49dc7 = _0x3b40e3 ? new Set(normalizeStoryClipFrames(_0x45d0f0.clipFrames).map(_0x80aee8 => _0x80aee8.id)) : null;
      const _0x5395fb = clearDeletedStoryCanvasBindings(_0x45d0f0, _0x5107a2);
      if (_0x5395fb && _0xd49dc7) {
        const set3 = new Set(normalizeStoryClipFrames(_0x45d0f0.clipFrames).map(_0x309208 => _0x309208.id));
        _0xd49dc7.forEach(_0x4d8028 => {
          if (!set3.has(_0x4d8028)) {
            _0x4c04b3(_0x4d8028);
          }
        });
      }
      return _0x5395fb;
    });
    if (changed) {
      if (_0x2988c5 && _0x46a1ea.view === "episode") {
        if (!_0x1d3480({
          refreshContent: true
        })) {
          _0x325d8d();
        }
      }
      schedule({
        immediate: true
      });
    }
    return changed;
  }
  function _0x46f1f5(_0x5a15d0 = {}) {
    const {
      changed: changed,
      currentProjectChanged: currentProjectChanged
    } = storyProjectDataOwner.applyChanges((_0x4d743a, {
      isCurrent: _0x5d6207
    }) => {
      const _0x371fc1 = _0x5d6207 ? getSelectedEpisode(_0x46a1ea) : _0x4d743a.episodes?.[0] || null;
      const _0x2dc6b4 = _0x5d6207 ? getSelectedClip(_0x46a1ea, _0x371fc1) : _0x371fc1?.clips?.[0] || null;
      return reconcileStoryCanvasMediaNodes(_0x4d743a, {
        ..._0x5a15d0,
        episodeId: _0x371fc1?.id,
        clipId: _0x2dc6b4?.id
      });
    });
    if (!changed) {
      return false;
    }
    if (currentProjectChanged) {
      if (_0x2988c5 && _0x46a1ea.view === "episode") {
        if (!_0x1d3480({
          refreshContent: true
        })) {
          _0x325d8d();
        }
      }
    }
    schedule({
      immediate: true
    });
    return true;
  }
  const storyProjectTaskWorkspaceController = createStoryProjectTaskWorkspaceController({
    state: _0x46a1ea,
    activeClipGenerationControllers: map3,
    activeBackgroundExecutions: set2,
    activeBackgroundRecoveries: set,
    replicationAnalysisPromises: map,
    replicationSourceFileByEpisodeKey: map2,
    projectData: storyProjectDataOwner,
    getWorkspaceDestroyed: () => _0x4f49a2,
    stopAssetBreakdownProgress: (..._0x11c013) => stopStoryAssetBreakdownProgress(..._0x11c013),
    schedulePersistence: (..._0x23413d) => schedule(..._0x23413d),
    render: (..._0x21809d) => _0x325d8d(..._0x21809d)
  });
  const {
    advanceProjectSession: advanceProjectSession,
    beginSession: beginSession,
    createProjectToken: createProjectToken,
    createTaskBatch: createTaskBatch,
    createTokenForData: createTokenForData,
    finishBackgroundTask: finishBackgroundTask,
    getBackgroundExecutionKey: getBackgroundExecutionKey,
    invalidateRuntime: invalidateRuntime,
    isCurrent: isCurrent,
    isLive: isLive,
    persistChange: persistChange,
    registerProjectData: registerProjectData,
    resetTaskState: resetTaskState,
    restoreTaskState: restoreTaskState,
    startBackgroundTask: startBackgroundTask,
    syncProjectEntry: syncProjectEntry,
    syncTaskBatch: syncTaskBatch,
    updateBackgroundTask: updateBackgroundTask,
    updateBackgroundTaskBatch: updateBackgroundTaskBatch
  } = storyProjectTaskWorkspaceController;
  const storyCanvasSyncWorkspaceController = createStoryCanvasSyncWorkspaceController({
    state: _0x46a1ea,
    root: element,
    workspaceShell: _0x2fa296,
    loadingElement: _0x1b4991,
    documentObject: documentObject,
    operations: {
      createEpisodeCanvas: createEpisodeCanvas,
      createProjectCanvas: createProjectCanvas,
      syncClipFrame: syncClipFrameToCanvas
    },
    projectTasks: {
      createToken: () => createProjectToken(_0x46a1ea),
      isCurrent: isCurrent,
      isLive: isLive,
      syncEntry: syncProjectEntry
    },
    persistence: {
      schedule: schedule
    },
    presentation: {
      closeMenu: (..._0x3bd36f) => _0x285a4f(..._0x3bd36f),
      handleMediaNodeChanges: (..._0x25878a) => _0x46f1f5(..._0x25878a),
      refreshEpisodeRail: (..._0x1878cf) => _0x1d3480(..._0x1878cf),
      refreshToolbar: (..._0xd7ef13) => _0x3450fa(..._0xd7ef13),
      requestWorkspaceMode: requestWorkspaceMode,
      showToast: _0x49e2b8
    },
    getSelectedEpisode: _0x1f2cab => getSelectedEpisode({
      ..._0x46a1ea,
      data: _0x1f2cab
    }),
    getProjectCanvasEpisodes: (..._0x2d341e) => getStoryProjectCanvasEpisodes(..._0x2d341e),
    resolveClipGenerationSettings: (_0x51366b, _0x5de290) => resolveStoryClipVideoGenerationSettings(_0x51366b, _0x5de290, {
      fallbackModelId: _0x46a1ea.models.video,
      fallbackProvider: _0x46a1ea.videoProvider
    })
  });
  const {
    addProject: addProject,
    addSelectedEpisode: addSelectedEpisode,
    destroy: destroy,
    syncFrame: syncFrame
  } = storyCanvasSyncWorkspaceController;
  const storyClipVideoTaskWorkspaceController = createStoryClipVideoTaskWorkspaceController({
    state: _0x46a1ea,
    activeControllers: map3,
    createProjectToken: createProjectToken,
    createProjectTokenForData: createTokenForData,
    isProjectTaskLive: isLive,
    isProjectTaskCurrent: isCurrent,
    registerProjectData: registerProjectData,
    startBackgroundTask: startBackgroundTask,
    updateBackgroundTask: updateBackgroundTask,
    finishBackgroundTask: finishBackgroundTask,
    syncProjectEntry: syncProjectEntry,
    restoreProjectTaskState: restoreTaskState,
    schedulePersistence: (..._0x2507ef) => schedule(..._0x2507ef),
    refreshEpisodeCard: (..._0xe72a56) => _0xac701d(..._0xe72a56),
    refreshClipGeneration: (..._0x25061c) => _0x2bc6c6(..._0x25061c),
    render: (..._0x18083d) => _0x325d8d(..._0x18083d),
    showTaskResultToast: _0x255bec,
    showNavigableTaskResultToast: _0x351b79,
    getWorkspaceDestroyed: () => _0x4f49a2,
    windowObject: windowObject
  });
  const {
    createGenerationController: createGenerationController,
    getGenerationKey: getGenerationKey,
    replaceClip: replaceClip,
    resumeTask: resumeTask,
    resumeTasks: resumeTasks,
    syncBackgroundTask: syncBackgroundTask,
    waitForRecoveryManifest: waitForRecoveryManifest
  } = storyClipVideoTaskWorkspaceController;
  const storyClipInputWorkspaceController = createStoryClipInputWorkspaceController({
    state: _0x46a1ea,
    root: element,
    getSelectedEpisode: getSelectedEpisode,
    getSelectedClip: getSelectedClip,
    replaceClip: replaceClip,
    takePendingInputContext: () => {
      const pendingClipInput = _0x4c908e || _0x46a1ea.pendingClipInput;
      _0x4c908e = null;
      _0x46a1ea.pendingClipInput = null;
      return pendingClipInput;
    },
    createProjectToken: createProjectToken,
    isProjectTaskCurrent: isCurrent,
    isProjectTaskLive: isLive,
    syncProjectEntry: syncProjectEntry,
    schedulePersistence: (..._0x566655) => schedule(..._0x566655),
    render: (..._0x422107) => _0x325d8d(..._0x422107),
    showToast: _0x49e2b8
  });
  const {
    applyVideoSettings: applyVideoSettings,
    prepareVideoSettings: prepareVideoSettings,
    reconcileSelectedInputsForModel: reconcileSelectedInputsForModel,
    syncVideoDurationInPlace: syncVideoDurationInPlace,
    updateSelectedInput: updateSelectedInput,
    uploadSelectedInput: uploadSelectedInput
  } = storyClipInputWorkspaceController;
  const storyCharacterVoiceWorkspaceController = createStoryCharacterVoiceWorkspaceController({
    state: _0x46a1ea,
    root: element,
    documentObject: documentObject,
    windowObject: windowObject,
    projectTasks: {
      createToken: () => createProjectToken(_0x46a1ea),
      isCurrent: isCurrent,
      isLive: isLive,
      start: startBackgroundTask,
      update: updateBackgroundTask,
      finish: finishBackgroundTask
    },
    findAsset: _0x2ca6c4 => findStoryAsset(_0x46a1ea, _0x2ca6c4),
    render: _0x325d8d,
    schedulePersistence: schedule,
    showToast: _0x49e2b8,
    showTaskApiKeyError: _0x1a8749,
    showTaskResultToast: _0x255bec,
    showNavigableTaskResultToast: _0x351b79,
    isEditorSurfaceActive: () => _0x2988c5 && _0x46a1ea.view === "project" && _0x46a1ea.step === 2
  });
  const {
    closeEditor: closeEditor,
    generateSelected: generateSelected,
    openEditor: openEditor,
    playHistory: playHistory,
    playPreview: playPreview,
    requestGeneration: requestGeneration,
    restoreHistory: restoreHistory,
    stopPreview: stopPreview,
    syncPlayerUi: syncPlayerUi
  } = storyCharacterVoiceWorkspaceController;
  const storyAssetGenerationController = createStoryAssetGenerationController({
    state: _0x46a1ea,
    activeRecoveries: set,
    activeExecutions: set2,
    isWorkspaceDestroyed: () => _0x4f49a2,
    hasImageGenerator: () => typeof generateAssetImage === "function",
    generateImage: (..._0x3562fa) => generateAssetImage(..._0x3562fa),
    createProjectToken: () => createProjectToken(_0x46a1ea),
    createProjectTokenForData: createTokenForData,
    isProjectTaskLive: isLive,
    isProjectTaskCurrent: isCurrent,
    registerProjectData: registerProjectData,
    waitForRecoveryManifest: waitForRecoveryManifest,
    startBackgroundTask: startBackgroundTask,
    updateBackgroundTask: updateBackgroundTask,
    finishBackgroundTask: finishBackgroundTask,
    schedulePersistence: schedule,
    render: _0x325d8d,
    findAsset: _0xefd19b => findStoryAsset(_0x46a1ea, _0xefd19b),
    getSelectedAppearance: getSelectedAssetAppearance,
    showToast: _0x49e2b8,
    showTaskApiKeyError: _0x1a8749,
    showTaskResultToast: _0x255bec,
    notifyTaskResult: notifyStoryTaskResult,
    showNavigableTaskResultToast: _0x351b79
  });
  const {
    generateSelected: generateSelected2,
    requestAppearanceImage: requestAppearanceImage,
    resumePersistedTasks: resumePersistedTasks,
    showGenerationError: showGenerationError
  } = storyAssetGenerationController;
  const storyAssetBatchGenerationController = createStoryAssetBatchGenerationController({
    state: _0x46a1ea,
    windowObject: windowObject,
    cancellationRegistry: storyTaskBatchCancellationRegistry2,
    hasImageGenerator: () => typeof generateAssetImage === "function",
    createProjectToken: () => createProjectToken(_0x46a1ea),
    isProjectTaskLive: isLive,
    isProjectTaskCurrent: isCurrent,
    createTaskBatch: createTaskBatch,
    syncTaskBatch: syncTaskBatch,
    updateBackgroundTaskBatch: updateBackgroundTaskBatch,
    requestAppearanceImage: requestAppearanceImage,
    requestVoiceGeneration: requestGeneration,
    stopVoicePreview: stopPreview,
    render: _0x325d8d,
    refreshBatchLabel: _0xee9559,
    refreshAssetCard: _0x44d78e,
    refreshSelectedAsset: _0x3c03fa,
    schedulePersistence: schedule,
    showToast: _0x49e2b8,
    showAssetGenerationError: showGenerationError,
    showTaskApiKeyError: _0x1a8749,
    notifyTaskResult: notifyStoryTaskResult,
    showNavigableTaskResultToast: _0x351b79,
    notifyNavigableGenerationComplete: _0x95f5c4
  });
  const {
    cancel: cancel,
    generate: generate
  } = storyAssetBatchGenerationController;
  function _0xd49ffb(_0x9bbbdd) {
    return findStoryAssetForHover(_0x46a1ea, _0x9bbbdd, getVisibleStoryAssets(_0x46a1ea));
  }
  function _0xb2038d(_0x46ab52, _0x305336) {
    if (storyAssetPromptDragController.isActive() || _0x111ca1) {
      _0x1149d8();
      return;
    }
    if (_0x46ab52?.dataset?.storyReferenceSource === "library") {
      const assetMentionRef = resolveAssetMentionRef({
        assetId: _0x46ab52.dataset.storyReferenceAsset,
        itemIndex: Math.max(0, Math.trunc(Number(_0x46ab52.dataset.storyReferenceAssetIndex) || 0))
      });
      const text2 = assetMentionRef?.type === "image" ? normalizeText(assetMentionRef.thumbUrl || assetMentionRef.url) : normalizeText(assetMentionRef?.thumbUrl);
      if (!assetMentionRef || !text2) {
        _0x1149d8();
        return;
      }
      return _0x327677(_0x46ab52, _0x305336, {
        id: normalizeText(assetMentionRef.assetId),
        kind: "library",
        name: normalizeText(assetMentionRef.name) || "总素材",
        hoverTitle: normalizeText(assetMentionRef.assetName) || "总素材",
        imageUrl: text2,
        isLibraryAsset: true
      });
    }
    const text = normalizeText(_0x46ab52?.dataset?.storyReferenceFrame);
    if (text) {
      const _0x1700f1 = normalizeStoryClipFrames(_0x46a1ea.data.clipFrames).find(_0x4f6355 => _0x4f6355.id === text);
      return _0x327677(_0x46ab52, _0x305336, createStoryClipFrameHoverAsset(_0x1700f1, getStoryAssetHoverCardId(_0x46ab52)));
    }
    return _0x327677(_0x46ab52, _0x305336, _0xd49ffb(getStoryAssetHoverCardId(_0x46ab52)), getStoryAssetHoverCardAppearanceId(_0x46ab52));
  }
  function _0x1149d8() {
    storyAssetHoverPreviewController.hide();
  }
  _0x574db0 = createStoryMediaHistoryMenuController({
    menuElement: _0x4b8bb0,
    windowObject: windowObject,
    getMarkup: _0x1c86e7 => {
      if (_0x46a1ea.clipSelectionMode) {
        return "";
      }
      const selectedEpisode = getSelectedEpisode(_0x46a1ea);
      const text = normalizeText(_0x1c86e7?.dataset?.storyClipId);
      const _0x57e4c9 = (Array.isArray(selectedEpisode?.clips) ? selectedEpisode.clips : []).find(_0x15d7d6 => normalizeText(_0x15d7d6?.id) === text);
      if (_0x4b8bb0) {
        _0x4b8bb0.dataset.storyClipId = text;
      }
      return storyClipProduction.renderEpisode(_0x46a1ea, selectedEpisode, _0x57e4c9).videoHistoryMenu;
    }
  });
  function _0x38f6a7() {
    _0x574db0?.clearHideTimer();
  }
  function _0x2f87a6(_0x4c2af9 = {}) {
    _0x574db0?.hide(_0x4c2af9);
  }
  function _0x10b704(_0x2cb141, _0x3a54d1) {
    _0x574db0?.show(_0x2cb141, {
      event: _0x3a54d1
    });
  }
  function _0x566f3f(_0x80b0d2, _0x3d9380, {
    persist = false,
    layout = null
  } = {}) {
    const _0x59f33a = layout || element_1f811e.querySelector(".story-page.is-current .story-episode-detail-page") || element_1f811e.querySelector(".story-episode-detail-page");
    const storyEpisodePanelRatiosToLayout = applyStoryEpisodePanelRatiosToLayout(_0x59f33a, {
      assetSplitter: _0x59f33a?.querySelector?.("[data-story-episode-splitter=\"assets\"]"),
      previewSplitter: _0x59f33a?.querySelector?.("[data-story-episode-splitter=\"preview\"]")
    }, _0x80b0d2, _0x3d9380);
    _0x46a1ea.episodeAssetPanelRatio = storyEpisodePanelRatiosToLayout.left;
    _0x46a1ea.episodeEditorPanelRatio = storyEpisodePanelRatiosToLayout.center;
    if (persist) {
      schedule({
        uiOnly: true
      });
    }
  }
  function _0xd83589(_0x5a4b1f) {
    const element_6b5c5d = _0x5a4b1f.target.closest?.("[data-story-episode-splitter]");
    if (!element_6b5c5d) {
      return false;
    }
    const _0x44368d = element_6b5c5d.closest(".story-episode-detail-page");
    const storyEpisodeSplitter = element_6b5c5d.dataset.storyEpisodeSplitter;
    return beginStoryHorizontalResizeSession({
      event: _0x5a4b1f,
      splitter: element_6b5c5d,
      layout: _0x44368d,
      windowObject: windowObject,
      body: documentObject.body,
      resizingClass: "story-episode-resizing",
      onRatio: _0x5e90da => {
        if (storyEpisodeSplitter === "assets") {
          _0x566f3f(_0x5e90da, _0x46a1ea.episodeEditorPanelRatio, {
            layout: _0x44368d
          });
        } else {
          _0x566f3f(_0x46a1ea.episodeAssetPanelRatio, _0x5e90da - _0x46a1ea.episodeAssetPanelRatio, {
            layout: _0x44368d
          });
        }
      },
      onFinish: () => schedule({
        uiOnly: true
      })
    });
  }
  function _0x3450fa() {
    _0x1363a3.innerHTML = _0x46a1ea.view === "home" ? "" : renderProjectToolbar(_0x46a1ea);
  }
  function _0x697799(element_2b0950, element_55a0ba, payload) {
    if (!element_2b0950 || element_2b0950.dataset?.promptPillKind === "time") {
      return;
    }
    syncStoryClipPromptPillHoverTarget(element_2b0950);
    element_2b0950.querySelectorAll?.("[data-story-voice-separator], [data-story-voice-toggle]")?.forEach(_0x7d0562 => _0x7d0562.remove());
    element_2b0950.classList?.remove("has-story-voice-reference", "is-story-voice-enabled");
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    const storyAssetIdFromMentionNodeId = getStoryAssetIdFromMentionNodeId(element_2b0950.dataset?.assetId);
    const storyVideoReplicationClipVoiceAssetIds = resolveStoryVideoReplicationClipVoiceAssetIds(_0x46a1ea.data, payload);
    if (storyVideoReplicationClipVoiceAssetIds && !storyVideoReplicationClipVoiceAssetIds.includes(storyAssetIdFromMentionNodeId)) {
      setStoryClipMentionVoiceEnabled(element_2b0950, _0x46a1ea.data.assets, false);
      return;
    }
    const storyEpisodeCharacterVoiceEnabled = getStoryEpisodeCharacterVoiceEnabled(selectedEpisode, storyAssetIdFromMentionNodeId);
    if (typeof storyEpisodeCharacterVoiceEnabled === "boolean") {
      setStoryClipMentionVoiceEnabled(element_2b0950, _0x46a1ea.data.assets, storyEpisodeCharacterVoiceEnabled);
    }
    const storyClipMentionVoiceState = getStoryClipMentionVoiceState(element_2b0950, _0x46a1ea.data.assets, {
      voiceEnabled: storyEpisodeCharacterVoiceEnabled
    });
    if (!storyClipMentionVoiceState.available) {
      setStoryClipMentionVoiceEnabled(element_2b0950, _0x46a1ea.data.assets, false);
      return;
    }
    element_2b0950.classList?.add("has-story-voice-reference");
    element_2b0950.classList?.toggle("is-story-voice-enabled", storyClipMentionVoiceState.enabled);
    const element2 = documentObject.createElement("span");
    element2.className = "story-voice-pill-separator";
    element2.dataset.storyVoiceSeparator = "true";
    element2.setAttribute("aria-hidden", "true");
    element2.setAttribute("contenteditable", "false");
    element2.textContent = "·";
    const element3 = documentObject.createElement("button");
    element3.type = "button";
    element3.className = "story-voice-pill-toggle" + (storyClipMentionVoiceState.enabled ? " is-active" : "");
    element3.dataset.storyVoiceToggle = "true";
    element3.setAttribute("contenteditable", "false");
    element3.setAttribute("aria-pressed", String(storyClipMentionVoiceState.enabled));
    element3.setAttribute("aria-label", storyClipMentionVoiceState.enabled ? "关闭角色声音参考" : "启用角色声音参考");
    element3.innerHTML = renderStoryVoiceIcon(false);
    element3.addEventListener("mousedown", event_335457 => {
      event_335457.preventDefault();
      event_335457.stopPropagation();
    });
    element3.addEventListener("click", event_4b6c61 => {
      event_4b6c61.preventDefault();
      event_4b6c61.stopPropagation();
      const storyEpisodeCharacterVoiceEnabled2 = getStoryEpisodeCharacterVoiceEnabled(selectedEpisode, storyAssetIdFromMentionNodeId);
      const storyClipMentionVoiceState2 = getStoryClipMentionVoiceState(element_2b0950, _0x46a1ea.data.assets, {
        voiceEnabled: storyEpisodeCharacterVoiceEnabled2
      });
      const _0x2c7f78 = !storyClipMentionVoiceState2.enabled;
      setStoryEpisodeCharacterVoiceEnabled(selectedEpisode, storyAssetIdFromMentionNodeId, _0x2c7f78);
      element_55a0ba.querySelectorAll?.(".ref-pill")?.forEach(_0x53a82e => {
        if (getStoryAssetIdFromMentionNodeId(_0x53a82e.dataset?.assetId) !== storyAssetIdFromMentionNodeId) {
          return;
        }
        setStoryClipMentionVoiceEnabled(_0x53a82e, _0x46a1ea.data.assets, _0x2c7f78);
        _0x697799(_0x53a82e, element_55a0ba, payload);
      });
      payload.prompt = sanitizePromptHtmlForCommit(element_55a0ba.innerHTML);
      _0x10a1d2();
      schedule();
    });
    element_2b0950.appendChild(element2);
    element_2b0950.appendChild(element3);
  }
  function _0x43fb36() {
    const storyAsset = findStoryAsset(_0x46a1ea, _0x46a1ea.selectedAssetId);
    const _0x7c44c2 = storyAsset ? getSelectedAssetAppearance(_0x46a1ea, storyAsset) : null;
    return {
      asset: storyAsset,
      appearance: _0x7c44c2
    };
  }
  function _0x5e5e17(_0x21a960) {
    const storyAssetPromptEditorContext = getStoryAssetPromptEditorContext(_0x46a1ea, _0x21a960);
    if (!_0x21a960 || !storyAssetPromptEditorContext.asset || !storyAssetPromptEditorContext.appearance || storyAssetPromptEditorContext.asset.isLibraryAsset) {
      return null;
    }
    return {
      nodeId: "story-asset-prompt:" + storyAssetPromptEditorContext.asset.id,
      promptEl: _0x21a960,
      _data: {
        type: "ai-image",
        model: _0x46a1ea.models.image,
        provider: _0x46a1ea.imageProvider
      },
      getMentionCandidates: ({
        query = ""
      } = {}) => {
        const {
          asset: asset,
          appearance: appearance
        } = getStoryAssetPromptEditorContext(_0x46a1ea, _0x21a960);
        if (!asset || !appearance || asset.isLibraryAsset || !isStoryAssetBaseAppearance(asset, appearance)) {
          return [];
        }
        const storyAssetStyleReferenceMentionCandidate = buildStoryAssetStyleReferenceMentionCandidate(appearance, {
          query: query
        });
        if (storyAssetStyleReferenceMentionCandidate) {
          return [storyAssetStyleReferenceMentionCandidate];
        } else {
          return [];
        }
      },
      getMentionVisual: ({
        mention: _0x344d7f
      } = {}) => ({
        thumbUrl: normalizeText(_0x344d7f?.thumbUrl),
        iconType: "image"
      }),
      decorateMentionPill: ({
        pill: _0x11e2f9
      } = {}) => {
        _0x11e2f9?.classList?.add("story-asset-style-reference-pill");
        if (_0x11e2f9?.dataset) {
          _0x11e2f9.dataset.promptPillKind = STORY_ASSET_STYLE_REFERENCE_PILL_KIND;
        }
      },
      commitPromptHtml: () => {
        if (updateStoryAssetPromptFromEditor(_0x46a1ea, _0x21a960)) {
          schedule();
        }
      },
      getPromptHtml: () => {
        const {
          appearance: appearance
        } = getStoryAssetPromptEditorContext(_0x46a1ea, _0x21a960);
        return appearance?.prompt || "";
      }
    };
  }
  function _0x53df87(_0x5111da) {
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
    if (!_0x5111da || !selectedEpisode || !selectedClip) {
      return null;
    }
    return {
      nodeId: "story-clip:" + selectedClip.id,
      promptEl: _0x5111da,
      keepAssetMentionPills: true,
      _data: {
        type: "ai-video",
        model: _0x46a1ea.models.video,
        provider: _0x46a1ea.videoProvider,
        generationParams: _0x46a1ea.videoGenerationParams
      },
      getMentionMenuPages: () => [{
        id: "assets",
        label: "素材",
        icon: "assets"
      }, {
        id: "tools",
        label: "工具",
        icon: "tools"
      }],
      getMentionMenuDefaultPage: () => "assets",
      getMentionCandidates: ({
        query = ""
      } = {}) => buildStoryClipMentionCandidates({
        assets: _0x46a1ea.data.assets,
        episode: selectedEpisode,
        libraryCandidates: getAssetMentionCandidates(),
        clipFrames: _0x46a1ea.data.clipFrames,
        query: query,
        includeTime: true,
        includeClipFrames: true,
        defaultDuration: selectedClip.duration
      }).map(_0x329392 => _0x329392.pillKind === "time" ? {
        ..._0x329392,
        thumbNode: createStoryClipTimeMentionIcon(documentObject)
      } : _0x329392),
      onMentionCandidateHover: ({
        candidate: _0x4ec0a5,
        item: _0x4e7b93,
        event: _0x2b12a1
      } = {}) => {
        const text = normalizeText(_0x4ec0a5?.storyClipFrameId);
        if (text && _0x4e7b93) {
          const _0x21af42 = normalizeStoryClipFrames(_0x46a1ea.data.clipFrames).find(_0x4ab062 => _0x4ab062.id === text);
          const storyClipFrameImageUrl = resolveStoryClipFrameImageUrl(_0x21af42);
          if (!_0x21af42 || !storyClipFrameImageUrl) {
            _0x1149d8();
            return;
          }
          _0x327677(_0x4e7b93, _0x2b12a1, {
            id: "story-clip-frame-preview:" + _0x21af42.id,
            kind: "clip-frame",
            name: normalizeText(_0x4ec0a5.subtitle || _0x21af42.name) || "视频提取帧",
            hoverTitle: normalizeText(_0x4ec0a5.label) || "片段帧",
            imageUrl: storyClipFrameImageUrl,
            isLibraryAsset: true
          });
          return;
        }
        const text2 = normalizeText(_0x4ec0a5?.storyAssetId);
        const text3 = normalizeText(_0x4ec0a5?.storyAppearanceId);
        if (!text2 || !_0x4e7b93) {
          _0x1149d8();
          return;
        }
        _0x4e7b93.dataset.storyAssetHoverId = text2;
        if (text3) {
          _0x4e7b93.dataset.storyAssetHoverAppearanceId = text3;
        } else {
          delete _0x4e7b93.dataset.storyAssetHoverAppearanceId;
        }
        _0xb2038d(_0x4e7b93, _0x2b12a1);
      },
      onMentionCandidateHoverEnd: () => _0x1149d8(),
      getMentionVisual: ({
        mention: _0x2a83d8,
        pill: _0x1485c4
      } = {}) => {
        const text = normalizeText(_0x2a83d8?.pillKind || _0x1485c4?.dataset?.promptPillKind);
        if (text === "time") {
          return {
            thumbNode: createStoryClipTimeMentionIcon(documentObject)
          };
        }
        if (_0x2a83d8?.storyAssetId) {
          return {
            thumbUrl: normalizeText(_0x2a83d8.thumbUrl),
            iconType: "image"
          };
        }
        const storyClipFrameMentionRef = resolveStoryClipFrameMentionRef({
          dataset: {
            assetId: _0x2a83d8?.assetId || _0x1485c4?.dataset?.assetId
          }
        }, _0x46a1ea.data.clipFrames);
        if (storyClipFrameMentionRef) {
          return {
            thumbUrl: normalizeText(storyClipFrameMentionRef.thumbUrl || storyClipFrameMentionRef.url),
            iconType: "image"
          };
        }
        const storyClipAssetMentionRef = resolveStoryClipAssetMentionRef(_0x1485c4, _0x46a1ea.data.assets);
        if (!storyClipAssetMentionRef) {
          return null;
        }
        return {
          thumbUrl: normalizeText(storyClipAssetMentionRef.thumbUrl || storyClipAssetMentionRef.url),
          iconType: "image"
        };
      },
      decorateMentionPill: ({
        pill: element_4b6b1d
      } = {}) => {
        _0x697799(element_4b6b1d, _0x5111da, selectedClip);
        if (element_4b6b1d?.dataset?.refUnresolved === "true") {
          element_4b6b1d.setAttribute?.("data-tooltip", "缺少图片素材");
          element_4b6b1d.removeAttribute?.("data-native-title");
          element_4b6b1d.removeAttribute?.("data-tooltip-source");
          element_4b6b1d.removeAttribute?.("title");
        }
      },
      commitPromptHtml: _0x3fd6ba => {
        selectedClip.prompt = _0x3fd6ba;
        _0x10a1d2();
        schedule();
      },
      getPromptHtml: () => selectedClip.prompt,
      onPromptPillActivate: ({
        pill: _0x4fbcd5
      } = {}) => {
        if (_0x4fbcd5?.dataset?.promptPillKind !== "time") {
          return false;
        }
        beginStoryClipTimePillEdit({
          pill: _0x4fbcd5,
          documentObject: documentObject,
          onCommit: () => {
            selectedClip.prompt = sanitizePromptHtmlForCommit(_0x5111da.innerHTML);
            schedule();
          }
        });
        return true;
      }
    };
  }
  function _0x11dd8c(_0x937a4c, {
    assetIndex = 0,
    triggerRange = null
  } = {}) {
    const storyAsset = findStoryAsset(_0x46a1ea, _0x937a4c);
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
    if (!selectedClip) {
      return false;
    }
    const _0x159493 = element.querySelector("[data-story-clip-prompt]");
    const _0x471e3a = _0x53df87(_0x159493);
    let _0x544481 = storyAsset ? buildStoryClipMentionCandidates({
      assets: [storyAsset],
      episode: {
        assetIds: [storyAsset.id]
      }
    })[0] : null;
    if (!_0x544481) {
      _0x544481 = buildStoryClipFrameMentionCandidates(_0x46a1ea.data.clipFrames, {
        clips: selectedEpisode?.clips,
        episodeId: selectedEpisode?.id
      }).flatMap(_0x432cbc => _0x432cbc.mentionVariants || [_0x432cbc]).find(_0x211f35 => _0x211f35.assetId === normalizeText(_0x937a4c) && !_0x211f35.limitReason);
    }
    if (!_0x544481) {
      const assetMentionRef = resolveAssetMentionRef({
        assetId: _0x937a4c,
        itemIndex: Math.max(0, Math.trunc(Number(assetIndex) || 0))
      });
      _0x544481 = assetMentionRef ? buildStoryClipMentionCandidates({
        libraryCandidates: [assetMentionRef]
      })[0] : null;
    }
    if (!_0x471e3a || !_0x544481) {
      return false;
    }
    const _0xbc5a06 = triggerRange ? _insertMentionPill(_0x471e3a, {
      candidate: _0x544481,
      triggerRange: triggerRange,
      atIndex: triggerRange.startOffset
    }) : Boolean(appendMentionPillToPrompt(_0x471e3a, _0x544481));
    if (!_0xbc5a06) {
      return false;
    }
    _0x159493?.focus?.();
    return true;
  }
  const storyAssetPromptDragController = createStoryAssetPromptDragController({
    root: element,
    documentObject: documentObject,
    windowObject: windowObject,
    insertMention: _0x11dd8c,
    hideHoverPreview: _0x1149d8
  });
  const {
    begin: begin,
    finish: finish,
    handleWindowPointerCancel: handleWindowPointerCancel,
    handleWindowPointerMove: handleWindowPointerMove,
    handleWindowPointerUp: handleWindowPointerUp,
    hideCaret: hideCaret,
    showCaret: showCaret
  } = storyAssetPromptDragController;
  function _0x1db49e() {
    _0x111ca1 = "";
    _0x111978 = 0;
    storyAssetPromptDragController.clear();
  }
  const storyClipAdjustmentController = createStoryClipAdjustmentController({
    state: _0x46a1ea,
    root: element,
    documentObject: documentObject,
    adjustClipPrompt: adjustClipPrompt,
    getSelection: () => {
      const selectedEpisode = getSelectedEpisode(_0x46a1ea);
      return {
        episode: selectedEpisode,
        clip: getSelectedClip(_0x46a1ea, selectedEpisode)
      };
    },
    projectTasks: {
      createToken: () => createProjectToken(_0x46a1ea),
      isLive: isLive,
      isCurrent: isCurrent,
      syncEntry: syncProjectEntry
    },
    applyClipVideoSettings: applyVideoSettings,
    schedulePersistence: schedule,
    render: _0x325d8d,
    refreshPromptRestore: _0x5f2983,
    refreshReferenceSummary: _0x10a1d2,
    refreshTimeline: _0x85636a,
    notifyTextTaskComplete: _0x165554,
    showToast: _0x49e2b8,
    showTaskApiKeyError: _0x1a8749,
    showTaskResultToast: _0x255bec
  });
  const {
    applySelected: applySelected,
    discardSelected: discardSelected,
    generateCandidate: generateCandidate,
    regenerateSelected: regenerateSelected,
    resetUi: resetUi,
    restorePromptHistory: restorePromptHistory
  } = storyClipAdjustmentController;
  function _0x317855(_0x5bc2d5) {
    const _0xe052da = _0x5bc2d5?.querySelector?.("[data-story-clip-prompt]");
    const _0x269aa7 = _0x53df87(_0xe052da);
    if (!_0x269aa7) {
      return null;
    }
    const _0x34d1e8 = bindPromptMentionHost(_0x269aa7);
    syncStoryClipPromptPillPresentation(_0xe052da, _0x46a1ea.data.assets, _0x46a1ea.data.clipFrames);
    return _0x34d1e8;
  }
  function _0x1cc9d2(_0x334210) {
    const _0x292182 = _0x334210?.querySelector?.("[data-story-asset-prompt][contenteditable=\"true\"]");
    const _0xa4ed2a = _0x5e5e17(_0x292182);
    if (!_0xa4ed2a) {
      return null;
    }
    return bindPromptMentionHost(_0xa4ed2a, {
      commitHydratedPrompt: false
    });
  }
  function _0x3a9bd7(_0x3e49c1) {
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
    return bindStoryVideoPreviewPlayer(_0x3e49c1, {
      projectId: _0x46a1ea.data?.project?.id,
      episodeId: selectedEpisode?.id,
      clipId: selectedClip?.id
    });
  }
  const storyClipFrameProductionController = createStoryClipFrameProductionController({
    state: _0x46a1ea,
    viewportEl: element_1f811e,
    documentObject: documentObject,
    windowObject: windowObject,
    getSelection: () => {
      const selectedEpisode = getSelectedEpisode(_0x46a1ea);
      return {
        episode: selectedEpisode,
        clip: getSelectedClip(_0x46a1ea, selectedEpisode)
      };
    },
    projectTasks: {
      createToken: () => createProjectToken(_0x46a1ea),
      isLive: isLive,
      isCurrent: isCurrent,
      syncEntry: syncProjectEntry
    },
    schedulePersistence: schedule,
    syncFrameToCanvas: syncFrame,
    syncFrameRail: _0x1d3480,
    settleFrameCard: _0x141810,
    render: _0x325d8d,
    showToast: _0x49e2b8
  });
  const {
    captureSelected: captureSelected,
    trimSelected: trimSelected
  } = storyClipFrameProductionController;
  function _0x64e712(_0x12d036) {
    const element2 = documentObject.createElement("article");
    element2.className = "story-page";
    element2.innerHTML = _0x12d036;
    const _0x306abb = element2.querySelector("[data-story-marquee-page-surface]");
    if (_0x306abb?.dataset.storyMarqueePageSurface) {
      element2.dataset.storyMarqueeSurface = _0x306abb.dataset.storyMarqueePageSurface;
    }
    if (element2.querySelector(".story-outline-page")) {
      element2.classList.add("story-page--outline");
    }
    element2.querySelector(".story-assets-layout")?.style.setProperty("--story-assets-left", normalizeStoryAssetSplitRatio(_0x46a1ea.assetSplitRatio) + "%");
    element2.querySelector(".story-assets-page")?.style.setProperty("--story-assets-left", normalizeStoryAssetSplitRatio(_0x46a1ea.assetSplitRatio) + "%");
    const storyEpisodePanelRatios = normalizeStoryEpisodePanelRatios(_0x46a1ea.episodeAssetPanelRatio, _0x46a1ea.episodeEditorPanelRatio);
    const _0x23e5c5 = element2.querySelector(".story-episode-detail-page");
    _0x23e5c5?.style.setProperty("--story-episode-assets-width", storyEpisodePanelRatios.left + "%");
    _0x23e5c5?.style.setProperty("--story-episode-editor-width", storyEpisodePanelRatios.center + "%");
    _0x562f18(element2);
    windowObject.requestAnimationFrame?.(() => element2.querySelector("[data-workspace-episode-rail-item][aria-current=\"page\"]")?.scrollIntoView?.({
      block: "nearest",
      inline: "nearest"
    }));
    return element2;
  }
  function _0x562f18(element_462195) {
    const _0xa5578c = [];
    _0xa5578c.push(bindStoryReplicationIntake(element_462195, {
      state: _0x46a1ea,
      analyze: _0x476ab9 => storyVideoReplicationWorkspaceController.analyzeSelected(_0x476ab9),
      sync: syncCurrentProjectEntry,
      persist: () => schedule({
        immediate: true
      })
    }));
    _0xa5578c.push(bindStoryReplicationReplacements(element_462195, {
      state: _0x46a1ea,
      createProjectToken: () => createProjectToken(_0x46a1ea),
      isProjectTaskLive: isLive,
      syncProjectEntry: syncProjectEntry,
      schedulePersistence: schedule
    }));
    _0xa5578c.push(bindStoryReplicationReview(element_462195, {
      state: _0x46a1ea,
      createProjectToken: () => createProjectToken(_0x46a1ea),
      isProjectTaskLive: isLive,
      syncProjectEntry: syncProjectEntry,
      schedulePersistence: schedule,
      refreshFooter: () => refreshFooter(),
      reanalyze: _0x21f5c2 => storyVideoReplicationWorkspaceController.reanalyzeEpisode(_0x21f5c2),
      showToast: _0x49e2b8
    }));
    let _0x1cfc32 = false;
    const _0xee0d67 = () => {
      if (_0x1cfc32) {
        return;
      }
      _0x1cfc32 = true;
      for (const _0xc0e846 of _0xa5578c.reverse()) {
        try {
          _0xc0e846?.destroy?.();
        } catch (error_396f1c) {
          globalThis.console?.warn?.("[storyWorkspace] 页面控制器清理失败", error_396f1c);
        }
      }
      _0xa5578c.length = 0;
    };
    try {
      const _0x31c4cd = (element_2049d9, _0x1e49ae) => {
        if (!element_2049d9) {
          return;
        }
        const _0x20637d = _0x2fad51 => {
          _0x1e49ae(_0x2fad51);
        };
        element_2049d9.addEventListener("pointerdown", _0x20637d);
        _0xa5578c.push({
          destroy: () => element_2049d9.removeEventListener("pointerdown", _0x20637d)
        });
      };
      _0x31c4cd(element_462195.querySelector("[data-story-assets-splitter]"), beginAssetSplitResize);
      _0x31c4cd(element_462195.querySelector("[data-story-asset-detail-splitter]"), beginAssetDetailSplitResize);
      element_462195.querySelectorAll("[data-story-episode-splitter]").forEach(_0x5331ce => {
        _0x31c4cd(_0x5331ce, _0xd83589);
      });
      const _0x359a97 = _0x1cc9d2(element_462195);
      if (_0x359a97) {
        _0xa5578c.push(_0x359a97);
      }
      const _0x108a8d = _0x317855(element_462195);
      if (_0x108a8d) {
        _0xa5578c.push(_0x108a8d);
      }
      let _0x4993fb = _0x3a9bd7(element_462195);
      _0xa5578c.push({
        destroy() {
          _0x4993fb?.destroy?.();
          _0x4993fb = null;
        }
      });
      const _0x5bdc42 = bindStoryOutlineNavigation(element_462195, {
        windowObject: windowObject
      });
      if (_0x5bdc42) {
        _0xa5578c.push(_0x5bdc42);
      }
      let _0x17677b = null;
      const _0x28f492 = () => {
        _0x17677b?.destroy?.();
        _0x17677b = null;
        const element_299c6d = element_462195.querySelector("[data-aigen-text-model-selector]");
        if (!element_299c6d) {
          return;
        }
        const _0x552691 = Boolean(element_299c6d.classList?.contains("story-home-text-model-selector") && _0x46a1ea.view === "home" && _0x46a1ea.homeTab === "replication");
        _0x17677b = bindAIGenTextModelSelector(element_299c6d, {
          modelId: _0x46a1ea.models.text,
          provider: _0x46a1ea.textProvider,
          providerProfileId: _0x46a1ea.textProviderProfileId,
          getDisplayModelName: getDisplayModelName,
          documentObject: documentObject,
          onChange: ({
            modelId: _0x514ff9,
            provider: _0x2618a8,
            providerProfileId: _0x2c55b1
          }) => {
            if (_0x552691 && resolveStoryVideoInputTextModelId(_0x514ff9) !== _0x514ff9) {
              return;
            }
            _0x46a1ea.models.text = _0x514ff9;
            _0x46a1ea.textProvider = _0x2618a8;
            _0x46a1ea.textProviderProfileId = _0x2c55b1;
            schedule();
          }
        });
      };
      _0x28f492();
      _0xa5578c.push({
        destroy() {
          _0x17677b?.destroy?.();
          _0x17677b = null;
        }
      });
      const _0x7b1916 = element_462195.querySelector("[data-aigen-image-model-selector]");
      if (_0x7b1916) {
        const _0x142e35 = bindAIGenImageModelSelector(_0x7b1916, {
          modelId: _0x46a1ea.models.image,
          provider: _0x46a1ea.imageProvider,
          generationParams: _0x46a1ea.imageGenerationParams,
          generationParamsByModel: _0x46a1ea.imageGenerationParamsByModel,
          showSchemaControls: true,
          onChange: ({
            modelId: _0x11cc2a,
            provider: _0x23a5aa,
            generationParams: _0x92b68f,
            generationParamsByModel: _0x17c188
          }) => {
            _0x46a1ea.models.image = _0x11cc2a;
            _0x46a1ea.imageProvider = resolveModelProvider(_0x11cc2a, _0x23a5aa);
            _0x46a1ea.imageGenerationParams = normalizeStoryImageGenerationParams(_0x11cc2a, _0x92b68f);
            _0x46a1ea.imageGenerationParamsByModel = _0x17c188;
            schedule();
          },
          documentObject: documentObject,
          windowObject: windowObject,
          floatingMenuHost: element,
          schemaPopupPlacement: "portal-auto-up"
        });
        _0xa5578c.push(_0x142e35);
      }
      let _0x23fa8d = null;
      let _0x4c19c6 = null;
      const element_251da2 = element_462195.querySelector("[data-aigen-video-model-selector]");
      if (element_251da2) {
        const selectedClip = getSelectedClip(_0x46a1ea, getSelectedEpisode(_0x46a1ea));
        const storyClipVideoGenerationParams = resolveStoryClipVideoGenerationParams(selectedClip, _0x46a1ea.models.video, _0x46a1ea.videoGenerationParams);
        _0x23fa8d = bindAIGenVideoModelSelector(element_251da2, {
          modelId: _0x46a1ea.models.video,
          provider: _0x46a1ea.videoProvider,
          generationParams: storyClipVideoGenerationParams,
          generationParamsByModel: {
            ..._0x46a1ea.videoGenerationParamsByModel,
            [_0x46a1ea.models.video]: {
              ...storyClipVideoGenerationParams
            }
          },
          providerProfileId: _0x46a1ea.videoProviderProfileId,
          providerProfileIdByModel: _0x46a1ea.videoProviderProfileIdByModel,
          referenceCounts: storyClipProduction.getInputReferenceCounts(getSelectedClip(_0x46a1ea, getSelectedEpisode(_0x46a1ea))),
          showSchemaControls: true,
          runningHubWorkflowAllowedModelIds: STORY_WORKSPACE_RUNNINGHUB_WORKFLOW_MODEL_IDS,
          modelSubmenuPlacement: "viewport-auto",
          onChange: ({
            modelId: _0x9194ec,
            provider: _0x5cc25e,
            generationParams: _0x1e0ab0,
            generationParamsByModel: _0x5eb94e,
            providerProfileId: _0x54109,
            providerProfileIdByModel: _0x5e69ba,
            patch: _0x5332b9
          }) => {
            const video = _0x46a1ea.models.video;
            const selectedClip2 = getSelectedClip(_0x46a1ea, getSelectedEpisode(_0x46a1ea));
            const storyVideoGenerationParams = normalizeStoryVideoGenerationParams(video, _0x46a1ea.videoGenerationParams);
            const storyVideoFixedInputVisibilityKey = getStoryVideoFixedInputVisibilityKey(video, _0x46a1ea.videoProvider, storyVideoGenerationParams);
            const _0x58bd31 = Boolean(_0x46a1ea.videoGenerationParamsByModel?.[_0x9194ec]);
            const _0x12c539 = Boolean(_0x5332b9?.model) && !_0x58bd31;
            const _0x344bf9 = Boolean(_0x5332b9?.model) && _0x9194ec !== video;
            _0x46a1ea.models.video = _0x9194ec;
            if (_0x344bf9) {
              syncStoryPromptModeForVideoModel(_0x46a1ea, _0x9194ec, getSelectedEpisode(_0x46a1ea));
            }
            _0x46a1ea.videoProvider = resolveStoryVideoProvider(_0x9194ec, _0x5cc25e);
            _0x46a1ea.videoProviderProfileId = _0x54109;
            _0x46a1ea.videoProviderProfileIdByModel = _0x5e69ba;
            const storyVideoGenerationParams2 = normalizeStoryVideoGenerationParams(_0x9194ec, _0x12c539 ? applyStoryVideoInitialModeDefault(_0x9194ec, _0x1e0ab0) : _0x1e0ab0);
            let _0x9f160b = _0x12c539 ? applyStoryAspectRatioToVideoGenerationParams(_0x9194ec, storyVideoGenerationParams2, _0x46a1ea.data.project?.aspectRatio) : storyVideoGenerationParams2;
            const _0x13ea8f = reconcileStoryClipVideoGenerationDurationChange({
              clip: selectedClip2,
              previousModelId: video,
              modelId: _0x9194ec,
              previousGenerationParams: storyVideoGenerationParams,
              nextGenerationParams: _0x9f160b,
              generationParamsChanged: Boolean(_0x5332b9?.generationParams),
              modelChanged: _0x344bf9
            });
            _0x9f160b = _0x13ea8f.generationParams;
            if (_0x13ea8f.durationChanged) {
              syncVideoDurationInPlace(selectedClip2);
            }
            _0x46a1ea.videoGenerationParams = _0x9f160b;
            _0x46a1ea.videoGenerationParamsByModel = {
              ..._0x5eb94e,
              [video]: {
                ...storyVideoGenerationParams
              },
              [_0x9194ec]: {
                ..._0x46a1ea.videoGenerationParams
              }
            };
            reconcileSelectedInputsForModel();
            schedule();
            _0x4c19c6?.sync();
            const _0x146067 = storyVideoFixedInputVisibilityKey !== getStoryVideoFixedInputVisibilityKey(_0x46a1ea.models.video, _0x46a1ea.videoProvider, _0x46a1ea.videoGenerationParams);
            if (_0x46a1ea.view === "episode" && (_0x5332b9?.model || _0x146067)) {
              _0x325d8d();
            }
          },
          documentObject: documentObject,
          windowObject: windowObject,
          floatingMenuHost: element,
          schemaPopupPlacement: "portal-auto-up"
        });
        _0xa5578c.push(_0x23fa8d);
      }
      const _0x1ac022 = element_462195.querySelector("[data-story-video-provider-profile]");
      if (element_251da2 && _0x1ac022) {
        element_251da2.appendChild(_0x1ac022);
      }
      if (_0x1ac022) {
        _0x4c19c6 = createModelProviderProfileControl({
          panel: _0x1ac022,
          getNodeData: () => ({
            model: _0x46a1ea.models.video,
            provider: _0x46a1ea.videoProvider,
            providerProfileId: _0x46a1ea.videoProviderProfileId,
            providerProfileIdByModel: _0x46a1ea.videoProviderProfileIdByModel
          }),
          onChange: _0x2ce285 => {
            if (_0x23fa8d?.applyProviderProfilePatch?.(_0x2ce285)) {
              return;
            }
            _0x46a1ea.videoProviderProfileId = _0x2ce285.providerProfileId;
            _0x46a1ea.videoProviderProfileIdByModel = _0x2ce285.providerProfileIdByModel;
            schedule();
            _0x4c19c6?.sync();
          }
        });
        _0xa5578c.push({
          destroy: () => _0x4c19c6?.remove()
        });
      }
      const element_429c13 = element_462195.querySelector("[data-story-character-voice-panel]");
      if (element_429c13 && _0x46a1ea.characterVoiceEditor) {
        const element_1801cc = element_429c13.querySelector("[data-story-character-voice-model-footer]");
        const _0x3d9c5d = "story-character-voice-draft-" + _0x46a1ea.characterVoiceEditor.assetId;
        const _0x3475b4 = {
          getState: () => ({
            nodes: {
              [_0x3d9c5d]: _0x46a1ea.characterVoiceEditor?.nodeData || {}
            }
          }),
          updateNodeData: (_0x2e1556, _0x2e69ea = {}) => {
            if (!_0x46a1ea.characterVoiceEditor) {
              return;
            }
            _0x46a1ea.characterVoiceEditor.nodeData = {
              ...(_0x46a1ea.characterVoiceEditor.nodeData || {}),
              ..._0x2e69ea
            };
          }
        };
        if (element_1801cc) {
          const _0x39f05a = element_1801cc.querySelector(".img-model-btn-trigger");
          const _0x254fbb = element_1801cc.querySelector(".node-model-menu");
          const floatingModelMenuPortal = createFloatingModelMenuPortal({
            menu: _0x254fbb,
            trigger: _0x39f05a,
            host: element,
            documentObject: documentObject,
            windowObject: windowObject,
            portalClass: "aigen-audio-model-menu-portal",
            submenuPlacement: "viewport-auto-up"
          });
          _0xa5578c.push({
            destroy: bindAudioWorkflowSchemaSlotControls({
              footer: element_1801cc,
              nodeId: _0x3d9c5d,
              nodeData: _0x46a1ea.characterVoiceEditor.nodeData,
              store: _0x3475b4
            })
          });
          _0xa5578c.push({
            destroy: bindNodeFooterController(element_1801cc, {
              onOutsideClose: () => floatingModelMenuPortal.close()
            })
          });
          const _0xccd687 = event_4c7ae4 => {
            event_4c7ae4.stopPropagation();
            const _0x329bce = !floatingModelMenuPortal.isOpen();
            closeNodeFooterMenus(element_1801cc);
            if (_0x329bce) {
              floatingModelMenuPortal.open();
            } else {
              floatingModelMenuPortal.close();
            }
          };
          const _0x18a25f = event_3f645a => event_3f645a.stopPropagation();
          const _0x300910 = () => floatingModelMenuPortal.close();
          _0x39f05a?.addEventListener("click", _0xccd687);
          _0x254fbb?.addEventListener("click", _0x18a25f);
          element_1801cc.addEventListener("ui-schema-menu-before-open", _0x300910);
          _0xa5578c.push({
            destroy: () => {
              _0x39f05a?.removeEventListener("click", _0xccd687);
              _0x254fbb?.removeEventListener("click", _0x18a25f);
              element_1801cc.removeEventListener("ui-schema-menu-before-open", _0x300910);
              floatingModelMenuPortal.destroy();
            }
          });
          const _0x5f193b = event_4b4c51 => {
            const _0x28ca7b = event_4b4c51.target.closest(".node-menu-item[data-value]");
            if (!_0x28ca7b || !_0x254fbb?.contains(_0x28ca7b) || _0x28ca7b.dataset.disabled === "true") {
              return;
            }
            event_4b4c51.stopPropagation();
            _0x46a1ea.characterVoiceEditor = selectStoryCharacterVoiceWorkflow(_0x46a1ea.characterVoiceEditor, _0x28ca7b.dataset.value);
            _0x325d8d();
          };
          _0x254fbb?.addEventListener("click", _0x5f193b);
          _0xa5578c.push({
            destroy: () => _0x254fbb?.removeEventListener("click", _0x5f193b)
          });
          const _0x62721c = element_1801cc.querySelector(".rh-adv-btn");
          const _0x152355 = element_1801cc.querySelector(".rh-adv-panel");
          const _0x6e3eb8 = event_53e7f4 => {
            event_53e7f4.stopPropagation();
            const _0x29d1c2 = !_0x152355?.classList.contains("show");
            floatingModelMenuPortal.close();
            closeNodeFooterMenus(element_1801cc, _0x29d1c2 ? _0x152355 : null);
            _0x152355?.classList.toggle("show", _0x29d1c2);
            _0x62721c?.classList.toggle("active", _0x29d1c2);
            _0x62721c?.setAttribute("aria-expanded", String(_0x29d1c2));
          };
          _0x62721c?.addEventListener("click", _0x6e3eb8);
          _0xa5578c.push({
            destroy: () => _0x62721c?.removeEventListener("click", _0x6e3eb8)
          });
        }
        const _0x3ae5c8 = element_429c13.querySelector("[data-audio-playback-surface]");
        const audioPlaybackSurfaceController = createAudioPlaybackSurfaceController(_0x3ae5c8, {
          onBeforePlay: stopPreview,
          onError: () => _0x49e2b8("声音参考播放失败。", "warn")
        });
        if (audioPlaybackSurfaceController) {
          _0xa5578c.push(audioPlaybackSurfaceController);
        }
      }
      weakMap.set(element_462195, {
        destroy: _0xee0d67,
        refreshTextModelSelector: _0x28f492,
        refreshVideoPreview() {
          _0x4993fb?.destroy?.();
          _0x4993fb = _0x3a9bd7(element_462195);
        }
      });
      return element_462195;
    } catch (error_1cb106) {
      _0xee0d67();
      throw error_1cb106;
    }
  }
  function _0x397b4a(_0xed683a) {
    weakMap.get(_0xed683a)?.destroy?.();
    weakMap.delete(_0xed683a);
    _0xed683a?.remove?.();
  }
  function _0x14b1b7() {
    workspacePageTransitionController.cancel();
  }
  function _0x2fd8d9(_0x2c119d, _0x1e175a = "none", _0x170b7d = null, {
    transitionScope = "page"
  } = {}) {
    _0x5ee54e();
    _0x14b1b7();
    const element_5939f7 = element_1f811e.querySelector(".story-page.is-current");
    const element_4b3c52 = _0x64e712(_0x2c119d);
    if (!element_5939f7 || _0x1e175a === "none") {
      element_1f811e.querySelectorAll(":scope > .story-page").forEach(_0x504c0c => {
        if (_0x504c0c !== element_4b3c52) {
          _0x397b4a(_0x504c0c);
        }
      });
      element_1f811e.replaceChildren(element_4b3c52);
      element_4b3c52.classList.add("is-current");
      _0x170b7d?.();
      return {
        page: element_4b3c52,
        committed: Promise.resolve(true),
        committedImmediately: true
      };
    }
    const _0x3c2f6a = element_5939f7.querySelector("[data-story-assets-switch-region]");
    const _0x2690b4 = element_4b3c52.querySelector("[data-story-assets-switch-region]");
    const _0x3989aa = transitionScope === "asset-content" && _0x3c2f6a && _0x2690b4;
    const _0x54a13b = workspacePageTransitionController.start({
      current: element_5939f7,
      next: element_4b3c52,
      parent: element_1f811e,
      direction: _0x1e175a,
      transitionElement: _0x3989aa ? _0x2690b4 : element_4b3c52,
      classNames: {
        current: "is-current",
        scopeCurrent: _0x3989aa ? "story-page--asset-content-transition" : "",
        scopeNext: _0x3989aa ? "story-page--asset-content-transition" : "",
        scopeTarget: _0x3989aa ? "story-page--asset-content-transition-target" : ""
      },
      mount: () => element_1f811e.appendChild(element_4b3c52),
      onTransitionComplete: _0x170b7d
    });
    return {
      page: element_4b3c52,
      committed: _0x54a13b?.committed || Promise.resolve(false),
      committedImmediately: false
    };
  }
  function _0x1a3fa3() {
    if (_0x46a1ea.view === "home") {
      return "home";
    }
    const text = normalizeText(_0x46a1ea.data?.project?.id) || "draft";
    if (_0x46a1ea.view === "episode") {
      return "project:" + text + ":episode:" + (normalizeText(_0x46a1ea.selectedEpisodeId) || "selected");
    }
    if (_0x46a1ea.step === 1 && _0x46a1ea.data?.project?.sourceMode !== "video-replication" && isStoryAssetExtractionOperation(_0x46a1ea.storyPlanningOperation)) {
      return "project:" + text + ":asset-breakdown";
    }
    return "project:" + text + ":step:" + normalizeStoryWorkspaceStep(_0x46a1ea.step);
  }
  function _0x2b902c() {
    const element_3efc28 = element_1f811e.querySelector(".story-page.is-current");
    if (!element_3efc28) {
      return;
    }
    const _0x4441cd = {
      ...(_0x46a1ea.outlineSectionOpenState || {})
    };
    element_3efc28.querySelectorAll("details[data-story-outline-section]").forEach(_0xefcb31 => {
      _0x4441cd[_0xefcb31.dataset.storyOutlineSection] = _0xefcb31.open;
    });
    _0x46a1ea.outlineSectionOpenState = _0x4441cd;
    const _0x213049 = _0x145d9d || _0x1a3fa3();
    _0x46a1ea.pageScrollPositions = {
      ...(_0x46a1ea.pageScrollPositions || {}),
      [_0x213049]: {
        top: Math.max(0, Number(element_3efc28.scrollTop) || 0),
        left: Math.max(0, Number(element_3efc28.scrollLeft) || 0)
      }
    };
  }
  function _0x4fda69() {
    const _0x349361 = _0x46a1ea.view === "project" && _0x46a1ea.step === 2 && _0x46a1ea.storyPlanningOperation === "planning-episodes";
    element_2437fb.classList.toggle("is-planning", _0x349361);
    element_2437fb.setAttribute("aria-busy", String(_0x349361));
    _0x5e4bff.hidden = !_0x349361;
    if (_0x349361) {
      _0x24eba6.textContent = _0x46a1ea.storyPlanningStatus || "正在生成分镜视频";
    }
  }
  function _0x5677de() {
    if (_0x46a1ea.view !== "project" || _0x46a1ea.step !== 1) {
      return false;
    }
    if (_0x46a1ea.data?.project?.sourceMode === "video-replication") {
      return refreshFooter();
    }
    const _0x1829d3 = element_1f811e.querySelector(".story-page.is-current .story-page-footer");
    if (!_0x1829d3) {
      return false;
    }
    const element2 = documentObject.createElement("template");
    element2.innerHTML = renderStoryAssetExtractionFooter(_0x46a1ea).trim();
    const firstElementChild = element2.content.firstElementChild;
    if (!firstElementChild) {
      return false;
    }
    _0x1829d3.replaceWith(firstElementChild);
    return true;
  }
  function _0x325d8d({
    direction = "none",
    updateToolbar = true,
    capturePageState = true,
    onTransitionComplete = null,
    transitionScope = "page"
  } = {}) {
    _0x3e6e62?.sync();
    if (!_0x2988c5) {
      workspacePresentationLifecycle.invalidate();
      return Promise.resolve(false);
    }
    _0x2f87a6();
    const _0x5d4f6f = element_1f811e.querySelector(".story-page.is-current");
    const _0x54268f = _0x145d9d || _0x1a3fa3();
    const _0x2323f5 = _0x1a3fa3();
    const _0x4f63ff = direction === "none" && _0x54268f === _0x2323f5 ? captureStoryWorkspaceNestedScrollPositions(_0x5d4f6f) : null;
    if (capturePageState) {
      _0x2b902c();
    }
    const _0x13fb8e = _0x46a1ea.pageScrollPositions?.[_0x2323f5] || {};
    if (updateToolbar) {
      _0x3450fa();
    }
    const _0x1c4e5f = _0x2fd8d9(_0x46a1ea.view === "home" ? renderStoryHome(_0x46a1ea) : renderProjectPage(_0x46a1ea), direction, onTransitionComplete, {
      transitionScope: transitionScope
    });
    const page = _0x1c4e5f.page;
    if (page) {
      page.scrollTop = Math.max(0, Number(_0x13fb8e.top) || 0);
      page.scrollLeft = Math.max(0, Number(_0x13fb8e.left) || 0);
      restoreStoryWorkspaceNestedScrollPositions(page, _0x4f63ff);
    }
    if (_0x1c4e5f.committedImmediately) {
      _0x145d9d = _0x2323f5;
    } else {
      _0x1c4e5f.committed.then(_0x5b77bd => {
        if (_0x5b77bd && page.isConnected && page.classList.contains("is-current")) {
          _0x145d9d = _0x2323f5;
        }
      }, () => {});
    }
    _0x4fda69();
    syncPlayerUi();
    return _0x1c4e5f.committed.then(_0x17356c => {
      if (_0x17356c) {
        _0x3e6e62?.sync();
      }
      return _0x17356c;
    });
  }
  function _0x136276() {
    if (_0x46a1ea.view !== "project" || _0x46a1ea.step !== 2) {
      return null;
    }
    return element_1f811e.querySelector(".story-page.is-current");
  }
  function _0x1d3480({
    refreshContent = false
  } = {}) {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const _0x562c81 = element_1f811e.querySelector(".story-page.is-current");
    const element_b1ad0f = _0x562c81?.querySelector("[data-story-episode-asset-rail]");
    if (!_0x562c81 || !element_b1ad0f) {
      return false;
    }
    if (refreshContent) {
      const element2 = documentObject.createElement("div");
      element2.innerHTML = renderEpisodeAssetRail(_0x46a1ea);
      const firstElementChild = element2.firstElementChild;
      ["assets", "frames", "library"].forEach(_0x5cfff8 => {
        const _0x1503b4 = element_b1ad0f.querySelector("[data-story-episode-asset-panel=\"" + _0x5cfff8 + "\"]");
        const _0x1b4545 = firstElementChild?.querySelector("[data-story-episode-asset-panel=\"" + _0x5cfff8 + "\"]");
        if (_0x1503b4 && _0x1b4545) {
          _0x1503b4.innerHTML = _0x1b4545.innerHTML;
        }
        const _0x1f671a = element_b1ad0f.querySelector("[data-story-episode-asset-count=\"" + _0x5cfff8 + "\"]");
        const _0x13794b = firstElementChild?.querySelector("[data-story-episode-asset-count=\"" + _0x5cfff8 + "\"]");
        if (_0x1f671a && _0x13794b) {
          _0x1f671a.textContent = _0x13794b.textContent;
        }
      });
    }
    const storyEpisodeAssetRailTab = normalizeStoryEpisodeAssetRailTab(_0x46a1ea.episodeAssetRailTab);
    element_b1ad0f.dataset.activeTab = storyEpisodeAssetRailTab;
    element_b1ad0f.querySelectorAll("[data-story-episode-asset-tab]").forEach(element_5efca6 => {
      const _0x36fba7 = element_5efca6.dataset.storyEpisodeAssetTab === storyEpisodeAssetRailTab;
      element_5efca6.classList.toggle("is-active", _0x36fba7);
      element_5efca6.setAttribute("aria-selected", String(_0x36fba7));
      element_5efca6.tabIndex = _0x36fba7 ? 0 : -1;
    });
    element_b1ad0f.querySelectorAll("[data-story-episode-asset-panel]").forEach(element_18a6c7 => {
      const _0x24adc0 = element_18a6c7.dataset.storyEpisodeAssetPanel === storyEpisodeAssetRailTab;
      element_18a6c7.classList.toggle("is-active", _0x24adc0);
      element_18a6c7.setAttribute("aria-hidden", String(!_0x24adc0));
      element_18a6c7.inert = !_0x24adc0;
    });
    const _0x1fc215 = element_b1ad0f.querySelector("[data-story-episode-asset-help]");
    if (_0x1fc215) {
      _0x1fc215.textContent = getStoryEpisodeAssetRailHelp(storyEpisodeAssetRailTab);
    }
    return true;
  }
  function _0x141810(_0x49405f, {
    errorMessage = ""
  } = {}) {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const text = normalizeText(_0x49405f);
    const element_13de24 = [...element_1f811e.querySelectorAll("[data-story-reference-frame]")].find(_0x147014 => _0x147014.dataset.storyReferenceFrame === text);
    if (!element_13de24) {
      return false;
    }
    element_13de24.setAttribute("aria-busy", "false");
    const _0x3e844c = element_13de24.closest(".story-episode-frame-card")?.querySelector("[data-story-action=\"delete-clip-frame\"]");
    if (_0x3e844c) {
      _0x3e844c.disabled = false;
    }
    syncStoryClipFrameCardSaveError(element_13de24, errorMessage);
    return true;
  }
  function _0xac701d(_0x163c36) {
    if (_0x46a1ea.view !== "project" || _0x46a1ea.step !== 3) {
      return false;
    }
    const _0x22f033 = element_1f811e.querySelector(".story-page.is-current");
    const _0x40a0f0 = _0x46a1ea.data.episodes.find(_0x508c6f => _0x508c6f.id === _0x163c36);
    const _0x50175b = [...(_0x22f033?.querySelectorAll(".story-episode-card[data-story-marquee-id]") || [])].find(_0x17e429 => _0x17e429.dataset.storyMarqueeId === _0x163c36);
    if (!_0x22f033 || !_0x40a0f0 || !_0x50175b) {
      return false;
    }
    const element2 = documentObject.createElement("div");
    element2.innerHTML = renderEpisodeCard(_0x46a1ea, _0x40a0f0);
    const firstElementChild = element2.firstElementChild;
    if (!firstElementChild) {
      return false;
    }
    _0x50175b.replaceWith(firstElementChild);
    return true;
  }
  function _0x44d78e(_0x36e30c) {
    const _0x270b71 = _0x136276();
    const storyAsset = findStoryAsset(_0x46a1ea, _0x36e30c);
    const element_47809f = [...(_0x270b71?.querySelectorAll("[data-story-asset-id]") || [])].find(_0x358960 => _0x358960.dataset.storyAssetId === _0x36e30c);
    if (!_0x270b71 || !storyAsset || !element_47809f) {
      return false;
    }
    const element2 = documentObject.createElement("div");
    element2.innerHTML = renderStoryAssetCard(_0x46a1ea, storyAsset);
    const firstElementChild = element2.firstElementChild;
    if (!firstElementChild) {
      return false;
    }
    (element_47809f.closest(".story-asset-card-shell") || element_47809f).replaceWith(firstElementChild);
    return true;
  }
  function _0x3c03fa() {
    const element_5f9c17 = _0x136276();
    const visibleStoryAssets = getVisibleStoryAssets(_0x46a1ea);
    const selectedStoryAsset = getSelectedStoryAsset(_0x46a1ea, visibleStoryAssets);
    const element_2cb85c = element_5f9c17?.querySelector(".story-asset-detail");
    if (!element_5f9c17 || !selectedStoryAsset || selectedStoryAsset.isLibraryAsset || !element_2cb85c) {
      return false;
    }
    element_5f9c17.querySelectorAll("[data-story-asset-id]").forEach(element_27dd4e => {
      element_27dd4e.classList.toggle("is-selected", element_27dd4e.dataset.storyAssetId === selectedStoryAsset.id);
    });
    const storyAssetAppearances = getStoryAssetAppearances(selectedStoryAsset);
    const selectedAssetAppearanceIndex = getSelectedAssetAppearanceIndex(_0x46a1ea, selectedStoryAsset);
    const selectedAssetAppearance = getSelectedAssetAppearance(_0x46a1ea, selectedStoryAsset) || selectedStoryAsset;
    const _0x4c669b = storyAssetAppearances.length > 1;
    const storyAssetGenerationControlState = getStoryAssetGenerationControlState(_0x46a1ea, selectedStoryAsset.id, selectedAssetAppearance.id);
    const isGenerating = storyAssetGenerationControlState.isGenerating;
    const element_2fbf9f = element_2cb85c.querySelector(".story-asset-preview-slide");
    const element_9b931f = element_2cb85c.querySelector(".story-asset-preview-wrap");
    element_9b931f?.querySelectorAll(".story-asset-preview-slide--outgoing").forEach(_0x2ac034 => _0x2ac034.remove());
    if (element_2fbf9f && element_9b931f && _0x46a1ea.assetAppearanceMotion) {
      const element_541d7d = element_2fbf9f.cloneNode(true);
      element_541d7d.classList.remove("img-preview-loading");
      element_541d7d.classList.add("story-asset-preview-slide--outgoing", "is-sliding-" + _0x46a1ea.assetAppearanceMotion);
      element_541d7d.removeAttribute("aria-busy");
      element_541d7d.setAttribute("aria-hidden", "true");
      element_541d7d.querySelector(".img-loading-overlay")?.remove();
      element_2fbf9f.after(element_541d7d);
      const _0x33849e = () => element_541d7d.remove();
      element_541d7d.addEventListener("animationend", _0x33849e, {
        once: true
      });
      windowObject.setTimeout(_0x33849e, 460);
    }
    element_2cb85c.classList.remove("is-sliding-next", "is-sliding-previous");
    if (_0x46a1ea.assetAppearanceMotion) {
      element_2cb85c.offsetWidth;
      element_2cb85c.classList.add("is-sliding-" + _0x46a1ea.assetAppearanceMotion);
    }
    if (element_2fbf9f) {
      element_2fbf9f.classList.toggle("img-preview-loading", isGenerating);
      element_2fbf9f.setAttribute("aria-busy", String(isGenerating));
      element_2fbf9f.innerHTML = "" + renderImageOrEmpty({
        imageUrl: selectedAssetAppearance.imageUrl,
        alt: selectedStoryAsset.name + " · " + (selectedAssetAppearance.name || "形象"),
        className: "story-asset-preview"
      }) + (isGenerating ? renderStoryAssetLoadingOverlay() : "");
    }
    if (element_9b931f) {
      const element2 = documentObject.createElement("div");
      element2.innerHTML = renderStoryAssetPreviewActions({
        state: _0x46a1ea,
        asset: selectedStoryAsset,
        appearance: selectedAssetAppearance,
        generationControl: storyAssetGenerationControlState
      });
      const _0x44a6e1 = element_9b931f.querySelector(".story-asset-preview-actions");
      const firstElementChild = element2.firstElementChild;
      if (_0x44a6e1 && firstElementChild) {
        _0x44a6e1.replaceWith(firstElementChild);
      }
      element_9b931f.dataset.storyAppearanceWheel = String(_0x4c669b);
      if (_0x4c669b) {
        element_9b931f.tabIndex = 0;
        element_9b931f.setAttribute("aria-label", "滚动鼠标滚轮或按左右方向键切换形象");
      } else {
        element_9b931f.removeAttribute("tabindex");
        element_9b931f.removeAttribute("aria-label");
        element_9b931f.removeAttribute("title");
      }
      element_9b931f.querySelectorAll(".story-appearance-arrow").forEach(_0x4c1bef => {
        _0x4c1bef.remove();
      });
    }
    const _0x1dd574 = element_2cb85c.querySelector(".story-asset-preview-caption");
    syncStoryCharacterVoiceCapsuleState(_0x1dd574?.querySelector("[data-story-character-voice-capsule]"), selectedStoryAsset);
    syncStoryCharacterVoicePlayerState(_0x1dd574, selectedStoryAsset);
    if (_0x4c669b && element_9b931f) {
      element_9b931f.insertAdjacentHTML("beforeend", "" + renderStoryAppearanceArrow("previous") + renderStoryAppearanceArrow("next"));
    }
    const _0x313f31 = _0x1dd574?.querySelector("strong");
    const _0x3785a7 = _0x1dd574?.querySelector("[data-story-asset-caption-meta]");
    if (_0x313f31) {
      _0x313f31.textContent = selectedStoryAsset.name;
    }
    if (_0x3785a7) {
      _0x3785a7.textContent = (selectedAssetAppearance.name || selectedStoryAsset.role || "素材") + " · " + formatStoryAssetOccurrences(selectedAssetAppearance.occurrences || selectedStoryAsset.occurrences || "当前项目") + (_0x4c669b ? " · " + (selectedAssetAppearanceIndex + 1) + "/" + storyAssetAppearances.length : "");
    }
    const element_14879a = _0x1dd574?.querySelector(".story-base-appearance-button");
    if (element_14879a) {
      const isStoryAssetBaseAppearance2 = isStoryAssetBaseAppearance(selectedStoryAsset, selectedAssetAppearance);
      const _0x32d550 = Boolean(isStoryAssetCardLoading(_0x46a1ea, selectedStoryAsset.id));
      element_14879a.classList.toggle("is-active", isStoryAssetBaseAppearance2);
      element_14879a.classList.toggle("is-disabled", _0x32d550);
      element_14879a.setAttribute("aria-pressed", String(isStoryAssetBaseAppearance2));
      element_14879a.setAttribute("aria-disabled", String(_0x32d550));
      element_14879a.textContent = isStoryAssetBaseAppearance2 ? "基础形象" : "设为基础形象";
    }
    const _0x42286d = element_2cb85c.querySelector(".story-asset-prompt-field");
    const _0x17b08d = _0x42286d?.querySelector("[data-story-asset-prompt]");
    const isStoryAssetBaseAppearance2 = isStoryAssetBaseAppearance(selectedStoryAsset, selectedAssetAppearance);
    const element_24e186 = _0x1dd574?.querySelector(".story-asset-caption-tags");
    const _0xf368ec = element_24e186?.querySelector(":scope > .story-asset-style-reference-control");
    if (_0x46a1ea.allowAssetStyleReference !== false && isStoryAssetBaseAppearance2 && element_24e186) {
      const element2 = documentObject.createElement("div");
      element2.innerHTML = renderStoryAssetReferenceInput(selectedAssetAppearance, {
        disabled: storyAssetGenerationControlState.disabled
      });
      const firstElementChild = element2.firstElementChild;
      if (firstElementChild && _0xf368ec) {
        _0xf368ec.replaceWith(firstElementChild);
      } else if (firstElementChild) {
        element_24e186.insertBefore(firstElementChild, element_24e186.querySelector("[data-story-character-voice-capsule]"));
      }
    } else {
      _0xf368ec?.remove();
    }
    if (_0x17b08d) {
      _0x17b08d.dataset.storyAssetPromptAssetId = selectedStoryAsset.id;
      _0x17b08d.dataset.storyAssetPromptAppearanceId = selectedAssetAppearance.id;
      _0x17b08d.innerHTML = renderStoryAssetPromptMentions(selectedAssetAppearance.prompt || "", selectedAssetAppearance);
    }
    const _0x4b05fe = element_2cb85c.querySelector("[data-story-home-param-trigger=\"asset-preset\"]");
    if (_0x4b05fe) {
      _0x4b05fe.disabled = storyAssetGenerationControlState.disabled;
    }
    const element_193b33 = element_2cb85c.querySelector("[data-story-action=\"generate-asset\"]");
    if (element_193b33) {
      element_193b33.disabled = storyAssetGenerationControlState.disabled;
      syncStoryAsyncButton(element_193b33, storyAssetGenerationControlState.isGenerating);
      const _0x44d93f = element_193b33.querySelector("[data-story-asset-generate-label]");
      if (_0x44d93f) {
        _0x44d93f.textContent = storyAssetGenerationControlState.label;
      }
    }
    return true;
  }
  function _0x348dde(_0x3c3aa1) {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const _0x150177 = element_1f811e.querySelector(".story-page.is-current");
    const _0x242d97 = _0x150177?.querySelector(".story-clip-editor");
    const element_863a17 = _0x150177?.querySelector(".story-video-preview");
    const element_29eb1e = _0x150177?.querySelector(".story-clip-timeline");
    if (!_0x150177 || !_0x242d97 || !element_863a17 || !element_29eb1e) {
      return false;
    }
    const element2 = documentObject.createElement("div");
    element2.innerHTML = renderEpisodeDetail(_0x46a1ea);
    const firstElementChild = element2.firstElementChild;
    const _0xbb144a = firstElementChild?.querySelector(".story-clip-editor");
    const element_38b0c0 = firstElementChild?.querySelector(".story-video-preview");
    const _0x2e921f = element_38b0c0?.querySelector("[data-story-clip-preview-slide]");
    if (!_0xbb144a || !element_38b0c0 || !_0x2e921f) {
      return false;
    }
    const _0x55ef3a = _0x3c3aa1 === "previous" ? "previous" : "next";
    const element_5ed96c = element_863a17.querySelector("[data-story-clip-preview-slide]:not(.story-clip-preview-slide--outgoing)");
    weakMap.get(_0x150177)?.destroy?.();
    weakMap.delete(_0x150177);
    _0x242d97.replaceWith(_0xbb144a);
    element_38b0c0.classList.add("is-sliding-" + _0x55ef3a);
    if (element_5ed96c) {
      element_5ed96c.classList.add("story-clip-preview-slide--outgoing", "is-sliding-" + _0x55ef3a);
      element_5ed96c.setAttribute("aria-hidden", "true");
      element_38b0c0.appendChild(element_5ed96c);
    }
    element_863a17.replaceWith(element_38b0c0);
    element_29eb1e.querySelectorAll("[data-story-clip-id]").forEach(element_11bb5b => {
      const _0x2e30ce = element_11bb5b.dataset.storyClipId === _0x46a1ea.selectedClipId;
      element_11bb5b.classList.toggle("is-selected", _0x2e30ce);
      element_11bb5b.setAttribute("aria-current", _0x2e30ce ? "true" : "false");
    });
    _0x562f18(_0x150177);
    const _0x4547be = () => {
      element_5ed96c?.querySelector("video")?.pause?.();
      element_5ed96c?.remove();
      element_38b0c0.classList.remove("is-sliding-next", "is-sliding-previous");
    };
    element_5ed96c?.addEventListener("animationend", _0x4547be, {
      once: true
    });
    windowObject.setTimeout(_0x4547be, 460);
    windowObject.requestAnimationFrame(() => {
      element_29eb1e.querySelector("[data-story-clip-id].is-selected")?.scrollIntoView?.({
        block: "nearest",
        inline: "nearest"
      });
    });
    return true;
  }
  function _0xda21ad(_0x23482b) {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const element_3f58c8 = element_1f811e.querySelector(".story-page.is-current");
    const _0x9742d4 = element_3f58c8?.querySelector(".story-video-preview");
    const element_3d02bb = _0x9742d4?.querySelector("[data-story-clip-preview-slide]:not(.story-clip-preview-slide--outgoing)");
    if (!element_3f58c8 || !_0x9742d4 || !element_3d02bb) {
      return false;
    }
    const element2 = documentObject.createElement("div");
    element2.innerHTML = renderEpisodeDetail(_0x46a1ea);
    const firstElementChild = element2.firstElementChild;
    const element_4541fd = firstElementChild?.querySelector(".story-video-preview");
    const _0x190b03 = element_4541fd?.querySelector("[data-story-clip-preview-slide]");
    if (!element_4541fd || !_0x190b03) {
      return false;
    }
    const _0x4778c9 = _0x23482b === "previous" ? "previous" : "next";
    weakMap.get(element_3f58c8)?.destroy?.();
    weakMap.delete(element_3f58c8);
    element_4541fd.classList.add("is-result-sliding-" + _0x4778c9);
    element_3d02bb.classList.add("story-clip-preview-slide--outgoing", "is-result-sliding-" + _0x4778c9);
    element_3d02bb.setAttribute("aria-hidden", "true");
    element_4541fd.appendChild(element_3d02bb);
    _0x9742d4.replaceWith(element_4541fd);
    const _0x52c1f2 = [...element_3f58c8.querySelectorAll(".story-clip-card-shell[data-story-clip-id]")].find(_0x4f3fa6 => _0x4f3fa6.dataset.storyClipId === _0x46a1ea.selectedClipId);
    const _0x2ae88d = [...(firstElementChild?.querySelectorAll(".story-clip-card-shell[data-story-clip-id]") || [])].find(_0x5ea38b => _0x5ea38b.dataset.storyClipId === _0x46a1ea.selectedClipId);
    if (_0x52c1f2 && _0x2ae88d) {
      _0x52c1f2.replaceWith(_0x2ae88d);
    }
    _0x562f18(element_3f58c8);
    const _0xeb7d5d = () => {
      element_3d02bb.querySelector("video")?.pause?.();
      element_3d02bb.remove();
      element_4541fd.classList.remove("is-result-sliding-next", "is-result-sliding-previous");
    };
    element_3d02bb.addEventListener("animationend", _0xeb7d5d, {
      once: true
    });
    windowObject.setTimeout(_0xeb7d5d, 460);
    return true;
  }
  function _0x85636a() {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const _0x140aee = element_1f811e.querySelector(".story-page.is-current");
    const element_104926 = _0x140aee?.querySelector(".story-clip-timeline");
    if (!_0x140aee || !element_104926) {
      return false;
    }
    const _0x2b1137 = element_104926.querySelector(".story-clip-strip");
    const element2 = documentObject.createElement("div");
    element2.innerHTML = renderEpisodeDetail(_0x46a1ea);
    const element_477370 = element2.firstElementChild?.querySelector(".story-clip-timeline");
    if (!element_477370) {
      return false;
    }
    const _0x2fdfdb = Math.max(0, Number(_0x2b1137?.scrollLeft) || 0);
    element_104926.replaceWith(element_477370);
    const _0x545483 = element_477370.querySelector(".story-clip-strip");
    if (_0x545483) {
      _0x545483.scrollLeft = _0x2fdfdb;
    }
    return true;
  }
  function _0x10a1d2() {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const element_318b0d = element_1f811e.querySelector(".story-page.is-current [data-story-clip-reference-summary]");
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
    if (!element_318b0d || !selectedEpisode || !selectedClip) {
      return false;
    }
    const _0xc4b2c1 = storyClipProduction.renderEpisode(_0x46a1ea, selectedEpisode, selectedClip);
    const referenceCounts = _0xc4b2c1.referenceCounts;
    ["image", "audio", "video"].forEach(_0x5f0a7e => {
      const _0x39df41 = element_318b0d.querySelector("[data-story-reference-count=\"" + _0x5f0a7e + "\"]");
      if (_0x39df41) {
        _0x39df41.textContent = String(referenceCounts[_0x5f0a7e + "Count"]);
      }
    });
    element_318b0d.setAttribute("aria-label", "参考素材，图片 " + referenceCounts.imageCount + "，音频 " + referenceCounts.audioCount + "，视频 " + referenceCounts.videoCount);
    const element_5223ae = element_1f811e.querySelector(".story-page.is-current [data-story-clip-prompt-surface] .story-clip-prompt-toolbar > .node-ref-bar");
    if (element_5223ae) {
      const element2 = documentObject.createElement("div");
      element2.innerHTML = _0xc4b2c1.referenceBar;
      const firstElementChild = element2.firstElementChild;
      const _0x5269b3 = element_5223ae.querySelector(".ref-thumb-container--readonly");
      const _0x10f5b0 = firstElementChild?.querySelector(".ref-thumb-container--readonly");
      const _0x1439c0 = _0x65cfea => Array.from(_0x65cfea?.querySelectorAll?.("[data-ref-readonly-key]") || []).map(_0x274a59 => _0x274a59.dataset.refReadonlyKey || "").join("|");
      if (_0x1439c0(_0x5269b3) !== _0x1439c0(_0x10f5b0)) {
        if (_0x5269b3 && _0x10f5b0) {
          _0x5269b3.replaceWith(_0x10f5b0);
        } else if (_0x5269b3) {
          _0x5269b3.remove();
        } else if (_0x10f5b0) {
          element_5223ae.appendChild(_0x10f5b0);
        }
        if (firstElementChild) {
          element_5223ae.className = firstElementChild.className;
        }
      }
    }
    return true;
  }
  function _0x5f2983() {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const _0x2353d3 = element_1f811e.querySelector(".story-page.is-current");
    const element_5cd04d = _0x2353d3?.querySelector("[data-story-clip-prompt]");
    const _0x5bc4c2 = _0x2353d3?.querySelector(".story-clip-adjustment-control");
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
    if (!_0x2353d3 || !element_5cd04d || !_0x5bc4c2 || !selectedEpisode || !selectedClip) {
      return false;
    }
    element_5cd04d.innerHTML = renderStoryClipPromptMentions(selectedClip.prompt || "", {
      assets: _0x46a1ea.data.assets,
      episode: selectedEpisode,
      clipFrames: _0x46a1ea.data.clipFrames
    });
    syncStoryClipPromptPillPresentation(element_5cd04d, _0x46a1ea.data.assets, _0x46a1ea.data.clipFrames);
    element_5cd04d.querySelectorAll(".ref-pill").forEach(_0x63d64a => {
      _0x697799(_0x63d64a, element_5cd04d, selectedClip);
    });
    const element2 = documentObject.createElement("div");
    element2.innerHTML = storyClipProduction.renderEpisode(_0x46a1ea, selectedEpisode, selectedClip).adjustmentControl;
    const firstElementChild = element2.firstElementChild;
    if (!firstElementChild) {
      return false;
    }
    _0x5bc4c2.replaceWith(firstElementChild);
    return true;
  }
  function _0x3b0a58() {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const _0x16f2db = element_1f811e.querySelector(".story-page.is-current");
    const element_22f8d7 = _0x16f2db?.querySelector(".story-clip-adjustment-control");
    const element_2cf772 = element_22f8d7?.querySelector("[data-story-action=\"toggle-clip-adjustment\"]");
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
    if (!_0x16f2db || !element_22f8d7 || !element_2cf772 || !selectedEpisode || !selectedClip) {
      return false;
    }
    const _0x1906df = element_22f8d7.querySelector("[data-story-clip-adjustment-bar]");
    const adjustmentBar = storyClipProduction.renderEpisode(_0x46a1ea, selectedEpisode, selectedClip).adjustmentBar;
    element_2cf772.setAttribute("aria-expanded", String(_0x46a1ea.clipAdjustmentOpen === true));
    if (!adjustmentBar) {
      _0x1906df?.remove();
      return true;
    }
    const element2 = documentObject.createElement("div");
    element2.innerHTML = adjustmentBar;
    const firstElementChild = element2.firstElementChild;
    if (!firstElementChild) {
      return false;
    }
    if (_0x1906df) {
      _0x1906df.replaceWith(firstElementChild);
    } else {
      element_22f8d7.appendChild(firstElementChild);
    }
    return true;
  }
  function _0x562e1e({
    focus = ""
  } = {}) {
    const _0x166626 = element_1f811e.querySelector(".story-page.is-current [data-story-clip-prompt-history]");
    const element_d1f6a2 = _0x166626?.querySelector("[data-story-action=\"toggle-clip-prompt-history\"]");
    const element_143005 = _0x166626?.querySelector("[data-story-clip-prompt-history-panel]");
    if (!_0x166626 || !element_d1f6a2 || !element_143005) {
      return false;
    }
    const _0x466c60 = _0x46a1ea.clipPromptHistoryOpen === true;
    element_d1f6a2.setAttribute("aria-expanded", String(_0x466c60));
    element_143005.hidden = !_0x466c60;
    if (focus === "trigger") {
      element_d1f6a2.focus();
    }
    if (focus === "first") {
      element_143005.querySelector("[data-story-action=\"restore-clip-prompt-history\"]")?.focus();
    }
    return true;
  }
  function _0x18e104(_0x1f1a73 = {}) {
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    return syncStoryClipAdjustmentMenu({
      state: _0x46a1ea,
      root: element_1f811e,
      episode: selectedEpisode,
      clip: getSelectedClip(_0x46a1ea, selectedEpisode),
      ..._0x1f1a73
    });
  }
  function _0x2bc6c6() {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const _0x46270b = element_1f811e.querySelector(".story-page.is-current");
    const _0x149d86 = _0x46270b?.querySelector(".story-clip-selection-controls");
    const _0x4fbecc = _0x46270b?.querySelector("[data-story-clip-preview-slide]");
    const element_55bd3d = _0x46270b?.querySelector(".story-clip-timeline");
    if (!_0x46270b || !_0x149d86 || !_0x4fbecc || !element_55bd3d) {
      return false;
    }
    const element2 = documentObject.createElement("div");
    element2.innerHTML = renderEpisodeDetail(_0x46a1ea);
    const firstElementChild = element2.firstElementChild;
    const _0x54f06d = firstElementChild?.querySelector(".story-clip-selection-controls");
    const _0x478cc6 = firstElementChild?.querySelector("[data-story-clip-preview-slide]");
    const _0x3999a0 = firstElementChild?.querySelector(".story-clip-timeline");
    const _0xa2b7ab = Array.from(element_55bd3d.querySelectorAll(".story-clip-card-shell[data-story-clip-id]"));
    const _0x2a9940 = Array.from(_0x3999a0?.querySelectorAll?.(".story-clip-card-shell[data-story-clip-id]") || []);
    if (!_0x54f06d || !_0x478cc6 || !_0x3999a0 || _0xa2b7ab.length !== _0x2a9940.length) {
      return false;
    }
    const map4 = new Map(_0xa2b7ab.map(_0x5991d0 => [normalizeText(_0x5991d0.dataset.storyClipId), _0x5991d0]));
    if (_0x2a9940.some(_0x2ddf33 => !map4.has(normalizeText(_0x2ddf33.dataset.storyClipId)))) {
      return false;
    }
    if (_0x149d86.outerHTML !== _0x54f06d.outerHTML) {
      _0x149d86.replaceWith(_0x54f06d);
    }
    if (_0x4fbecc.innerHTML !== _0x478cc6.innerHTML) {
      _0x4fbecc.innerHTML = _0x478cc6.innerHTML;
      weakMap.get(_0x46270b)?.refreshVideoPreview?.();
    }
    _0x2a9940.forEach(_0x5af3c2 => {
      const _0x3c59ce = map4.get(normalizeText(_0x5af3c2.dataset.storyClipId));
      if (_0x3c59ce?.outerHTML !== _0x5af3c2.outerHTML) {
        _0x3c59ce.replaceWith(_0x5af3c2);
      }
    });
    return true;
  }
  function _0x36221b() {
    if (_0x46a1ea.view !== "episode") {
      return false;
    }
    const element_3f3cff = element_1f811e.querySelector(".story-page.is-current");
    const element_4efde7 = element_3f3cff?.querySelector(".story-clip-timeline");
    if (!element_3f3cff || !element_4efde7) {
      return false;
    }
    const _0xb0f53e = element_3f3cff.querySelector(".story-clip-selection-controls");
    const element2 = documentObject.createElement("div");
    element2.innerHTML = storyClipProduction.renderEpisode(_0x46a1ea, getSelectedEpisode(_0x46a1ea)).selectionControls;
    const firstElementChild = element2.firstElementChild;
    if (_0xb0f53e && firstElementChild) {
      _0xb0f53e.replaceWith(firstElementChild);
    }
    const set3 = new Set((Array.isArray(_0x46a1ea.selectedClipGenerationIds) ? _0x46a1ea.selectedClipGenerationIds : []).map(_0x8c6fb2 => normalizeText(_0x8c6fb2)).filter(Boolean));
    element_4efde7.classList.toggle("is-selection-mode", _0x46a1ea.clipSelectionMode);
    const _0x1c4851 = element_4efde7.querySelector(".story-clip-timeline-header small");
    if (_0x1c4851) {
      _0x1c4851.textContent = _0x46a1ea.clipSelectionMode ? "点击片段选择需要生成的视频" : "点击片段切换提示词和视频结果";
    }
    element_4efde7.querySelectorAll("[data-story-clip-id]").forEach(element_394fc6 => {
      const _0x5cb944 = set3.has(normalizeText(element_394fc6.dataset.storyClipId));
      element_394fc6.classList.toggle("is-selection-mode", _0x46a1ea.clipSelectionMode);
      element_394fc6.classList.toggle("is-checked", _0x46a1ea.clipSelectionMode && _0x5cb944);
      if (!_0x46a1ea.clipSelectionMode) {
        element_394fc6.classList.remove("is-marquee-hit");
      }
      element_394fc6.setAttribute("aria-pressed", _0x46a1ea.clipSelectionMode ? String(_0x5cb944) : "false");
      const _0xbafd09 = element_394fc6.closest(".story-clip-card-shell");
      const _0x8ce14b = !_0x46a1ea.clipSelectionMode && normalizeText(_0x46a1ea.pendingDeleteClipId) === normalizeText(element_394fc6.dataset.storyClipId);
      _0xbafd09?.classList.toggle("is-delete-confirming", _0x8ce14b);
      const _0x1db203 = _0xbafd09?.querySelector(".story-clip-delete-trigger");
      const _0x28df11 = _0xbafd09?.querySelector(".story-clip-delete-confirm");
      if (_0x1db203) {
        _0x1db203.hidden = _0x46a1ea.clipSelectionMode || _0x8ce14b;
      }
      if (_0x28df11) {
        _0x28df11.hidden = _0x46a1ea.clipSelectionMode || !_0x8ce14b;
      }
      let element_379566 = element_394fc6.querySelector(".story-clip-select-indicator");
      if (!_0x46a1ea.clipSelectionMode) {
        element_379566?.remove();
        return;
      }
      if (!element_379566) {
        element_379566 = documentObject.createElement("span");
        element_379566.className = "story-asset-select-indicator story-clip-select-indicator";
        element_379566.setAttribute("aria-hidden", "true");
        element_394fc6.prepend(element_379566);
      }
      element_379566.textContent = _0x5cb944 ? "✓" : "";
    });
    return true;
  }
  function _0xee9559() {
    const _0x402e26 = _0x136276()?.querySelectorAll("[data-story-asset-batch-control]") || [];
    const _0x2c75ca = storyAssetSettingsProjection.projectAssetControl("batch-generation", {
      state: _0x46a1ea
    });
    let _0x215e76 = false;
    _0x402e26.forEach(_0x59e424 => {
      _0x215e76 = updateStoryAssetBatchButtonLabel(_0x59e424, _0x2c75ca.label) || _0x215e76;
    });
    return _0x215e76;
  }
  function _0x2131c3({
    previousMode = "",
    surface = "story"
  } = {}) {
    if (_0x4f49a2) {
      return null;
    }
    if (_0x46a1ea.workspaceSurface !== surface) {
      syncCurrentProjectEntry();
    }
    const storyWorkspaceSurface = selectStoryWorkspaceSurface(_0x46a1ea, surface);
    if (storyWorkspaceSurface) {
      workspacePresentationLifecycle.invalidate();
    }
    _0x2988c5 = true;
    if (workspacePresentationLifecycle.activate()) {
      _0x325d8d({
        capturePageState: previousMode === "story"
      });
    }
    _0x3e6e62?.sync();
    return element;
  }
  function _0x124c22({
    nextMode = ""
  } = {}) {
    if (["story", "replication"].includes(nextMode)) {
      return true;
    }
    if (_0x4f49a2) {
      return false;
    }
    closeStoryRequestDebugPreview(documentObject);
    if (_0x2988c5) {
      _0x2b902c();
      schedule({
        immediate: true
      });
    }
    _0x2988c5 = false;
    _0x3e6e62?.sync();
    _0x1149d8();
    _0x2f87a6();
    stopPreview();
    _0x1b3da4();
    _0x1c1572();
    _0x2c03e7();
    _0x285a4f();
    _0x36cc45();
    workspacePresentationLifecycle.deactivate();
    return true;
  }
  function _0x1b3da4(_0x2c3073 = null) {
    element.querySelectorAll(".story-model-picker.is-open").forEach(element_351f1d => {
      if (element_351f1d === _0x2c3073) {
        return;
      }
      element_351f1d.classList.remove("is-open");
      element_351f1d.querySelector("[data-story-model-trigger]")?.setAttribute("aria-expanded", "false");
    });
  }
  function _0x1c1572(_0x2920ee = null) {
    element.querySelectorAll(".story-home-param-picker.is-open").forEach(element_168ccd => {
      if (element_168ccd === _0x2920ee) {
        return;
      }
      element_168ccd.classList.remove("is-open");
      element_168ccd.querySelector("[data-story-home-param-trigger]")?.setAttribute("aria-expanded", "false");
    });
  }
  function _0x358f94(_0x31c366 = "") {
    const text = normalizeText(_0x31c366);
    _0x46a1ea.openProjectMenuId = text;
    element.querySelectorAll("[data-story-open-project]").forEach(element_2229ba => {
      const _0x4858aa = normalizeText(element_2229ba.dataset.storyOpenProject) === text;
      element_2229ba.classList.toggle("is-menu-open", _0x4858aa);
      const _0x108717 = element_2229ba.querySelector("[data-story-action=\"toggle-project-menu\"]");
      const element_101863 = element_2229ba.querySelector("[data-story-project-menu]");
      _0x108717?.setAttribute("aria-expanded", String(_0x4858aa));
      if (element_101863) {
        element_101863.hidden = !_0x4858aa;
        element_101863.setAttribute("aria-hidden", String(!_0x4858aa));
      }
    });
  }
  function _0x2ed527() {
    element.querySelectorAll("[data-story-project-sort-wrap].is-open").forEach(element_bc8bf5 => {
      element_bc8bf5.classList.remove("is-open");
      element_bc8bf5.querySelector("[data-story-action=\"toggle-project-sort-menu\"]")?.setAttribute("aria-expanded", "false");
      element_bc8bf5.querySelector("[data-story-project-sort-menu]")?.setAttribute("aria-hidden", "true");
    });
  }
  function _0x2b965c(element_3c0dd7, element_4c5d14) {
    const element_153e29 = element_3c0dd7?.querySelector("[data-story-project-sort-menu]");
    if (!element_3c0dd7 || !element_4c5d14 || !element_153e29) {
      return;
    }
    _0x2ed527();
    element_3c0dd7.classList.add("is-open");
    element_4c5d14.setAttribute("aria-expanded", "true");
    element_153e29.setAttribute("aria-hidden", "false");
  }
  function _0x2c03e7(_0x5959ee = null) {
    element.querySelectorAll(".story-asset-batch-menu-wrap.is-open").forEach(element_1491ad => {
      if (element_1491ad === _0x5959ee) {
        return;
      }
      _0x5ee54e(element_1491ad);
      element_1491ad.classList.remove("is-open");
      element_1491ad.querySelector(".story-asset-batch-trigger")?.setAttribute("aria-expanded", "false");
    });
  }
  function _0x54519a(element_eddcd, element_253562) {
    const _0x139b8a = element_eddcd?.querySelector(".story-asset-batch-menu");
    if (!element_eddcd || !element_253562 || !_0x139b8a) {
      return;
    }
    _0x2c03e7(element_eddcd);
    _0x5ee54e(element_eddcd);
    syncWorkspaceInlineMenuExpandedWidth(_0x139b8a);
    element_eddcd.classList.add("is-open");
    element_253562.setAttribute("aria-expanded", "true");
  }
  const workspaceMenuController = createWorkspaceMenuController({
    root: element,
    wrapperSelector: ".story-canvas-sync-menu-wrap",
    triggerSelector: "[data-story-action=\"toggle-canvas-sync-menu\"]",
    menuSelector: ".story-canvas-sync-menu",
    optionSelector: ".story-canvas-sync-option"
  });
  function _0x285a4f(_0x50dcc7 = null) {
    workspaceMenuController.close(_0x50dcc7);
  }
  function _0xcf8eeb(_0x44b77f, _0xd2d898) {
    return workspaceMenuController.open(_0x44b77f, _0xd2d898);
  }
  function _0x21ef38(_0xa8e284) {
    return workspaceMenuController.handleKeyDown(_0xa8e284);
  }
  function _0x36cc45(_0x4c44ab = null) {
    element.querySelectorAll(".story-character-voice-history-wrap.is-open").forEach(element_57fe2b => {
      if (element_57fe2b === _0x4c44ab) {
        return;
      }
      element_57fe2b.classList.remove("is-open");
      element_57fe2b.querySelector("[data-story-action=\"toggle-character-voice-history\"]")?.setAttribute("aria-expanded", "false");
      element_57fe2b.querySelector(".story-character-voice-history-panel")?.setAttribute("aria-hidden", "true");
    });
  }
  function _0x38e6d9(element_16cd9f, _0x24ddfe) {
    const _0x36b72c = element_16cd9f?.querySelector("[data-story-style-library]");
    const element_2a6097 = element_16cd9f?.querySelector("[data-story-style-custom-editor]");
    if (!_0x36b72c || !element_2a6097) {
      return;
    }
    _0x36b72c.hidden = _0x24ddfe;
    element_2a6097.hidden = !_0x24ddfe;
    element_16cd9f.classList.toggle("is-custom-editing", _0x24ddfe);
    if (_0x24ddfe) {
      windowObject.requestAnimationFrame(() => {
        const _0x273e69 = element_2a6097.querySelector("[data-story-style-custom-input]");
        _0x273e69?.focus();
        _0x273e69?.setSelectionRange?.(_0x273e69.value.length, _0x273e69.value.length);
      });
    }
  }
  function _0x1b7596(_0x292fda) {
    const storyStyleCategory = _0x292fda?.querySelector("[data-story-style-category].is-active")?.dataset.storyStyleCategory || "all";
    const _0x22aa89 = normalizeText(_0x292fda?.querySelector("[data-story-style-search-input]")?.value).toLowerCase();
    let _0x5ee1cf = 0;
    _0x292fda?.querySelectorAll("[data-story-style-card-category]").forEach(_0xf8cbc5 => {
      const storyStyleCardCategory = _0xf8cbc5.dataset.storyStyleCardCategory;
      const _0x595708 = storyStyleCategory === "all" || storyStyleCardCategory === storyStyleCategory;
      const _0xa09f6d = !_0x22aa89 || String(_0xf8cbc5.dataset.storyStyleSearch || "").includes(_0x22aa89);
      _0xf8cbc5.hidden = !_0x595708 || !_0xa09f6d;
      if (!_0xf8cbc5.hidden) {
        _0x5ee1cf += 1;
      }
    });
    const _0x9ccae4 = _0x292fda?.querySelector("[data-story-style-empty]");
    if (_0x9ccae4) {
      _0x9ccae4.hidden = _0x5ee1cf > 0;
    }
  }
  function _0x285965(_0x3cc250) {
    const storyAspectRatio = normalizeStoryAspectRatio(_0x3cc250);
    _0x46a1ea.data.project.aspectRatio = storyAspectRatio;
    _0x46a1ea.videoGenerationParams = applyStoryAspectRatioToVideoGenerationParams(_0x46a1ea.models.video, _0x46a1ea.videoGenerationParams, storyAspectRatio);
    _0x46a1ea.videoGenerationParamsByModel = {
      ..._0x46a1ea.videoGenerationParamsByModel,
      [_0x46a1ea.models.video]: {
        ..._0x46a1ea.videoGenerationParams
      }
    };
    schedule();
    _0x325d8d();
  }
  function _0x4f7f0e(_0x437320, _0x514229, {
    renderWorkspace = true
  } = {}) {
    const storyProjectPlanning = normalizeStoryProjectPlanning(_0x46a1ea.data.project, {
      allowDeveloperPromptModes: _0x46a1ea.developerModeAvailable
    });
    if (_0x437320 === "targetLocale") {
      _0x46a1ea.replicationTargetLocale = getStoryReplicationLocale(_0x514229).value;
      if (_0x46a1ea.hasCreatedProject && updateStoryReplicationReplacement(_0x46a1ea.data, {
        field: _0x437320,
        value: _0x46a1ea.replicationTargetLocale
      })) {
        syncCurrentProjectEntry();
      }
      schedule();
      _0x325d8d();
      return;
    }
    const _0xd9d0f0 = _0x437320 === "episodeCount" ? normalizeStoryEpisodeCount(_0x514229) : _0x437320 === "promptMode" ? normalizeStoryPromptMode(_0x514229, {
      allowDeveloperModes: _0x46a1ea.developerModeAvailable
    }) : normalizeStorySceneMaxSeconds(_0x514229);
    _0x46a1ea.data.project.planning = {
      ...storyProjectPlanning,
      [_0x437320]: _0xd9d0f0
    };
    if (_0x437320 === "promptMode" && applyStoryPromptModeVideoModelDefault(_0x46a1ea, _0xd9d0f0)) {
      reconcileSelectedInputsForModel();
    }
    schedule();
    if (renderWorkspace) {
      _0x325d8d();
    }
    return _0xd9d0f0;
  }
  function _0x503bb7(_0x8a3b04) {
    const _0x8c2e6f = Number(_0x8a3b04?.value);
    if (!Number.isInteger(_0x8c2e6f) || _0x8c2e6f < 1 || _0x8c2e6f > STORY_EPISODE_COUNT_MAX) {
      _0x8a3b04?.setAttribute("aria-invalid", "true");
      _0x49e2b8("请输入 1-" + STORY_EPISODE_COUNT_MAX + " 的整数集数。", "warn");
      _0x8a3b04?.focus();
      return false;
    }
    _0x8a3b04?.setAttribute("aria-invalid", "false");
    const _0x4b749b = _0x4f7f0e("episodeCount", _0x8c2e6f, {
      renderWorkspace: false
    });
    _0x245a75(_0x8a3b04, _0x4b749b);
    return true;
  }
  function _0x245a75(_0x3e0c03, _0x3c596b) {
    const element_343491 = _0x3e0c03?.closest(".story-episode-count-custom-editor");
    const element_15544b = element_343491?.closest(".story-planning-picker");
    if (!element_343491 || !element_15544b) {
      return false;
    }
    const _0x58ff14 = !STORY_EPISODE_COUNT_OPTIONS.includes(_0x3c596b);
    element_343491.classList.toggle("is-selected", _0x58ff14);
    element_343491.setAttribute("aria-selected", String(_0x58ff14));
    _0x3e0c03.value = _0x58ff14 ? String(_0x3c596b) : "";
    element_15544b.querySelectorAll("[data-story-planning-field=\"episodeCount\"]").forEach(element_333e56 => {
      const _0x256eab = Number(element_333e56.dataset.storyPlanningOption) === _0x3c596b;
      element_333e56.classList.toggle("is-selected", _0x256eab);
      element_333e56.setAttribute("aria-selected", String(_0x256eab));
    });
    const _0x4fb68a = element_15544b.querySelector("[data-story-planning-trigger-label]");
    if (_0x4fb68a) {
      _0x4fb68a.textContent = _0x3c596b + "集";
    }
    return true;
  }
  function _0x517088(_0x290c70) {
    windowObject.setTimeout(() => {
      if (!_0x290c70?.isConnected) {
        return;
      }
      if (normalizeText(_0x290c70.value)) {
        _0x503bb7(_0x290c70);
      } else {
        _0x245a75(_0x290c70, normalizeStoryEpisodeCount(_0x46a1ea.data.project?.planning?.episodeCount));
      }
    }, 0);
  }
  function _0x318be6(_0x5dd2b3) {
    const storyStyleSelection = resolveStoryStyleSelection({
      styleId: _0x5dd2b3
    });
    if (storyStyleSelection.isCustom) {
      return;
    }
    const stylePrompt = resolveStoryStyleSelection({
      styleId: _0x46a1ea.data.project.videoStyleId,
      stylePrompt: _0x46a1ea.data.project.videoStylePrompt,
      videoStyle: _0x46a1ea.data.project.videoStyle
    }).stylePrompt;
    _0x46a1ea.data.project.videoStyleId = storyStyleSelection.styleId;
    _0x46a1ea.data.project.videoStylePrompt = storyStyleSelection.stylePrompt;
    _0x46a1ea.data.project.videoStyle = storyStyleSelection.label;
    storyProjectDataOwner.replaceCurrent(syncStoryPlanningVisualStyle(_0x46a1ea.data, {
      previousStyle: stylePrompt,
      visualStyle: storyStyleSelection.stylePrompt
    }));
    schedule();
    _0x325d8d();
  }
  function _0x5c142d(_0x509880) {
    const _0x4d9bdf = normalizeText(_0x509880?.value).slice(0, STORY_CUSTOM_STYLE_MAX_CHARACTERS);
    if (!_0x4d9bdf) {
      _0x49e2b8("请输入自定义风格提示词。", "warn");
      _0x509880?.focus();
      return;
    }
    const stylePrompt = resolveStoryStyleSelection({
      styleId: _0x46a1ea.data.project.videoStyleId,
      stylePrompt: _0x46a1ea.data.project.videoStylePrompt,
      videoStyle: _0x46a1ea.data.project.videoStyle
    }).stylePrompt;
    _0x46a1ea.data.project.videoStyleId = STORY_STYLE_CUSTOM_ID;
    _0x46a1ea.data.project.videoStylePrompt = _0x4d9bdf;
    _0x46a1ea.data.project.customVideoStylePrompt = _0x4d9bdf;
    _0x46a1ea.data.project.videoStyle = _0x4d9bdf;
    storyProjectDataOwner.replaceCurrent(syncStoryPlanningVisualStyle(_0x46a1ea.data, {
      previousStyle: stylePrompt,
      visualStyle: _0x4d9bdf
    }));
    schedule();
    _0x325d8d();
  }
  const _0x95f061 = _0x4e571e => openStoryProjectPage({
    state: _0x46a1ea,
    canEnterStep: canEnterStoryWorkspaceStep,
    render: _0x325d8d
  }, _0x4e571e);
  function _0x3eea2e(_0x269844) {
    const text = normalizeText(_0x269844);
    const text2 = normalizeText(_0x46a1ea.data?.project?.id);
    const entry = storyProjectDataOwner.getEntry(text);
    _0x46a1ea.pendingDeleteAssetAppearanceKey = "";
    if (text && text === text2 && _0x46a1ea.hasCreatedProject) {
      applyStoryProjectUiState(_0x46a1ea, entry?.ui, _0x46a1ea.data);
      restoreTaskState(_0x46a1ea.data);
      const selectedEpisode = getSelectedEpisode(_0x46a1ea);
      prepareVideoSettings(getSelectedClip(_0x46a1ea, selectedEpisode), {
        episode: selectedEpisode,
        enteringEpisode: _0x46a1ea.view === "episode"
      });
      _0x95f061({
        restoreView: true
      });
      restoreStoryAssetBreakdownProgress();
      schedule({
        immediate: true
      });
      resumeTasks();
      resumePersistedTasks();
      return;
    }
    if (!entry?.data) {
      return;
    }
    const _0x2268ce = storyProjectDataOwner.activate(text, {
      beforeActivate: () => {
        stopStoryAssetBreakdownProgress({
          clearState: true
        });
        resetTaskState();
      }
    });
    if (!_0x2268ce) {
      return;
    }
    _0x46a1ea.scriptMode = normalizeStoryScriptMode(_0x46a1ea.data.project?.scriptMode);
    _0x46a1ea.data.project.planning = normalizeStoryProjectPlanning(_0x46a1ea.data.project, {
      allowDeveloperPromptModes: _0x46a1ea.developerModeAvailable
    });
    const sourceDocument = _0x46a1ea.data.project?.sourceDocument;
    if (sourceDocument && typeof sourceDocument === "object") {
      _0x46a1ea.scriptFileName = String(sourceDocument.fileName || "");
      _0x46a1ea.scriptText = String(sourceDocument.text || "").slice(0, STORY_SCRIPT_MAX_CHARACTERS);
      _0x46a1ea.scriptCharacterCount = Number.isFinite(sourceDocument.characterCount) ? sourceDocument.characterCount : _0x46a1ea.scriptText.length;
    }
    _0x46a1ea.assetSelectionMode = false;
    _0x46a1ea.selectedAssetIds = [];
    _0x46a1ea.scriptSelectionMode = false;
    _0x46a1ea.selectedScriptEpisodeIds = [];
    _0x46a1ea.characterVoiceEditor = null;
    _0x46a1ea.characterVoicePanelMotion = "";
    _0x46a1ea.pendingCharacterVoiceAssetId = "";
    _0x46a1ea.pendingDeleteClipId = "";
    _0x46a1ea.pendingDeleteAssetAppearanceKey = "";
    _0x46a1ea.clipSelectionMode = false;
    _0x46a1ea.selectedClipGenerationIds = [];
    applyStoryProjectUiState(_0x46a1ea, _0x2268ce.ui, _0x46a1ea.data);
    restoreTaskState(_0x46a1ea.data);
    _0x46a1ea.projectTitleEdited = _0x2268ce.projectTitleEdited === true;
    _0x46a1ea.hasCreatedProject = true;
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    prepareVideoSettings(getSelectedClip(_0x46a1ea, selectedEpisode), {
      episode: selectedEpisode,
      enteringEpisode: _0x46a1ea.view === "episode"
    });
    _0x95f061({
      restoreView: true
    });
    restoreStoryAssetBreakdownProgress();
    schedule({
      immediate: true
    });
    resumeTasks();
    resumePersistedTasks();
  }
  function _0x28433b(_0x136d3a) {
    const element_542cfd = element_1f811e.querySelector(".story-page.is-current");
    if (!element_542cfd) {
      return false;
    }
    if (_0x136d3a.outlineSectionId) {
      return jumpToStoryOutlineSection(element_542cfd, _0x136d3a.outlineSectionId, {
        windowObject: windowObject
      });
    }
    const _0x14c745 = _0x136d3a.assetId ? "storyAssetId" : _0x136d3a.clipId ? "storyClipId" : "";
    const assetId = _0x136d3a.assetId || _0x136d3a.clipId;
    if (!_0x14c745 || !assetId) {
      return false;
    }
    const _0x95ea86 = _0x136d3a.assetId ? "[data-story-asset-id]" : "[data-story-clip-id]";
    const element_55e53d = [...element_542cfd.querySelectorAll(_0x95ea86)].find(_0x1f6607 => normalizeText(_0x1f6607?.dataset?.[_0x14c745]) === assetId);
    if (!element_55e53d) {
      return false;
    }
    const _0x3d0942 = () => element_55e53d.scrollIntoView?.({
      behavior: "smooth",
      block: "nearest",
      inline: "nearest"
    });
    if (typeof windowObject?.requestAnimationFrame === "function") {
      windowObject.requestAnimationFrame(_0x3d0942);
    } else {
      _0x3d0942();
    }
    return true;
  }
  async function _0x4eae3e(_0x218bdd = {}) {
    const text = normalizeText(_0x218bdd.projectId);
    if (!text) {
      return false;
    }
    if (normalizeText(_0x46a1ea.data?.project?.id) !== text) {
      const _0x23e047 = _0x46a1ea.projects.some(_0x3dfa14 => normalizeText(_0x3dfa14?.id || _0x3dfa14?.data?.project?.id) === text);
      if (!_0x23e047) {
        _0x49e2b8("对应的剧本项目已不存在。", "warn");
        return false;
      }
      _0x3eea2e(text);
    }
    if (normalizeText(_0x46a1ea.data?.project?.id) !== text) {
      _0x49e2b8("无法打开任务对应的剧本项目。", "warn");
      return false;
    }
    requestWorkspaceMode(getStoryProjectWorkspaceMode(_0x46a1ea.data?.project));
    const storyTaskResultDestination = resolveStoryTaskResultDestination(_0x46a1ea.data, _0x218bdd);
    if (storyTaskResultDestination.view === "episode") {
      const _0x38f002 = await _0x3a3838(storyTaskResultDestination.episodeId, storyTaskResultDestination.clipId);
      if (!_0x38f002) {
        return false;
      }
      _0x28433b(storyTaskResultDestination);
      return true;
    }
    if (!(await _0x2b8231(storyTaskResultDestination.step, {
      assetId: storyTaskResultDestination.assetId,
      assetFilter: storyTaskResultDestination.assetFilter,
      outlineSectionId: storyTaskResultDestination.outlineSectionId
    }))) {
      return false;
    }
    _0x28433b(storyTaskResultDestination);
    return true;
  }
  function _0x27e3d7(_0x29579e) {
    const text = normalizeText(_0x29579e);
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    const index = _0x46a1ea.data.episodes.findIndex(_0x1b3ad8 => _0x1b3ad8.id === selectedEpisode?.id);
    const _0x563e25 = removeStoryEpisodeClip(selectedEpisode, text);
    if (!text || !_0x563e25 || index < 0) {
      _0x46a1ea.pendingDeleteClipId = "";
      _0x325d8d();
      _0x49e2b8("删除片段失败，请刷新后重试。", "error");
      return false;
    }
    _0x46a1ea.data.episodes[index] = _0x563e25.episode;
    _0x46a1ea.pendingDeleteClipId = "";
    _0x46a1ea.selectedClipGenerationIds = _0x46a1ea.selectedClipGenerationIds.filter(_0x24e147 => normalizeText(_0x24e147) !== text);
    const _0x55f78a = _0x563e25.episode.clips.find(_0x24309b => normalizeText(_0x24309b?.id) === normalizeText(_0x46a1ea.selectedClipId));
    const nextClip = _0x55f78a || _0x563e25.nextClip || null;
    _0x46a1ea.selectedClipId = nextClip?.id || "";
    applyVideoSettings(nextClip);
    schedule({
      immediate: true
    });
    _0x325d8d();
    _0x49e2b8("片段已删除。", "success");
    return true;
  }
  function _0x4c04b3(_0x338430) {
    const storyClipFrameMentionId = buildStoryClipFrameMentionId(_0x338430);
    if (!storyClipFrameMentionId) {
      return 0;
    }
    const _0x183cc0 = _0x4a8821 => {
      let _0x342a22 = 0;
      _0x4a8821?.querySelectorAll?.(".ref-pill")?.forEach(_0x5cffc3 => {
        if (normalizeText(_0x5cffc3.dataset?.assetId) !== storyClipFrameMentionId) {
          return;
        }
        _0x5cffc3.remove?.();
        _0x342a22 += 1;
      });
      return _0x342a22;
    };
    let _0x8635c8 = 0;
    const selectedClip = getSelectedClip(_0x46a1ea, getSelectedEpisode(_0x46a1ea));
    const _0x41d6ca = element.querySelector("[data-story-clip-prompt]");
    if (_0x41d6ca && selectedClip) {
      const _0x40f7ce = _0x183cc0(_0x41d6ca);
      if (_0x40f7ce) {
        selectedClip.prompt = sanitizePromptHtmlForCommit(_0x41d6ca.innerHTML);
        _0x8635c8 += _0x40f7ce;
      }
    }
    _0x46a1ea.data.episodes.forEach(_0x559fb3 => {
      (_0x559fb3?.clips || []).forEach(payload => {
        if (!normalizeText(payload?.prompt).includes(storyClipFrameMentionId)) {
          return;
        }
        const element2 = documentObject.createElement("div");
        element2.innerHTML = payload.prompt;
        const _0x242af9 = _0x183cc0(element2);
        if (!_0x242af9) {
          return;
        }
        payload.prompt = sanitizePromptHtmlForCommit(element2.innerHTML);
        _0x8635c8 += _0x242af9;
      });
    });
    return _0x8635c8;
  }
  async function _0x3e4f00(_0x4baedf) {
    const text = normalizeText(_0x4baedf);
    const storyClipFrames = normalizeStoryClipFrames(_0x46a1ea.data.clipFrames);
    const _0x5d7bac = storyClipFrames.find(_0x33cc6e => _0x33cc6e.id === text);
    if (!_0x5d7bac) {
      _0x49e2b8("删除失败，当前内容已不存在。", "error");
      return false;
    }
    if (_0x5d7bac.captureSavePending === true) {
      _0x49e2b8("请等待当前片段帧保存完成。", "info");
      return false;
    }
    if (typeof deleteCanvasNodes === "function" && normalizeText(_0x5d7bac.canvasId) && normalizeText(_0x5d7bac.canvasNodeId)) {
      try {
        await deleteCanvasNodes({
          canvasId: _0x5d7bac.canvasId,
          nodeIds: [_0x5d7bac.canvasNodeId]
        });
      } catch (error_5c097c) {
        _0x49e2b8(error_5c097c?.message || "关联画布节点删除失败。", "error");
        return false;
      }
    }
    const _0x4a3d7c = _0x4c04b3(text);
    _0x46a1ea.data.clipFrames = removeStoryClipFrame(storyClipFrames, text);
    _0x1149d8();
    _0x10a1d2();
    if (!_0x1d3480({
      refreshContent: true
    })) {
      _0x325d8d();
    }
    schedule({
      immediate: true
    });
    const _0xbfe2ab = getStoryClipFrameMediaType(_0x5d7bac) === STORY_CLIP_MEDIA_TYPE_VIDEO ? "视频片段" : "片段帧";
    _0x49e2b8(_0x4a3d7c > 0 ? _0xbfe2ab + "已删除，相关提示词引用已移除。" : _0xbfe2ab + "已删除。", "success");
    return true;
  }
  const storyVideoReplicationWorkspaceController = createStoryVideoReplicationWorkspaceController({
    state: _0x46a1ea,
    viewport: element_1f811e,
    documentObject: documentObject,
    windowObject: windowObject,
    analyzeSourceVideo: analyzeSourceVideo,
    analysisPromises: map,
    sourceFileByEpisodeKey: map2,
    createProjectToken: () => createProjectToken(_0x46a1ea),
    beginProjectSession: () => beginSession(),
    isProjectTaskLive: isLive,
    isProjectTaskCurrent: isCurrent,
    startBackgroundTask: startBackgroundTask,
    updateBackgroundTask: updateBackgroundTask,
    finishBackgroundTask: finishBackgroundTask,
    syncProjectEntry: syncProjectEntry,
    syncCurrentProjectEntry: syncCurrentProjectEntry,
    schedulePersistence: schedule,
    openProject: _0x95f061,
    renderFooter: renderStoryVideoReplicationFooter,
    showToast: _0x49e2b8,
    showNavigableTaskResultToast: _0x351b79,
    notifyTextTaskComplete: _0x165554
  });
  const {
    createSourcePreviewUrl: createSourcePreviewUrl,
    refreshFooter: refreshFooter,
    releaseSourcePreviewUrls: releaseSourcePreviewUrls,
    retryFailedAnalysis: retryFailedAnalysis,
    revokeSourcePreviewUrl: revokeSourcePreviewUrl,
    runAnalysis: runAnalysis,
    startFromHome: startFromHome
  } = storyVideoReplicationWorkspaceController;
  const storyHomeWorkspaceController = createStoryHomeWorkspaceController({
    state: _0x46a1ea,
    root: element,
    viewport: element_1f811e,
    documentObject: documentObject,
    windowObject: windowObject,
    projectData: storyProjectDataOwner,
    extractDocumentText: extractDocumentText,
    syncCurrentProjectEntry: syncCurrentProjectEntry,
    beginProjectSession: () => beginSession(),
    advanceProjectSession: advanceProjectSession,
    invalidateProjectRuntime: invalidateRuntime,
    releaseReplicationSourcePreviewUrls: releaseSourcePreviewUrls,
    schedulePersistence: schedule,
    render: _0x325d8d,
    showToast: _0x49e2b8,
    showTaskResultToast: _0x255bec,
    refreshTextModelSelector: _0x47f54f => weakMap.get(_0x47f54f)?.refreshTextModelSelector?.()
  });
  const {
    deleteProject: deleteProject,
    duplicateProject: duplicateProject,
    focusProjectTitle: focusProjectTitle,
    resetCreationState: resetCreationState,
    selectScriptFile: selectScriptFile,
    selectScriptMode: selectScriptMode,
    setProjectArchived: setProjectArchived,
    switchTab: switchTab,
    syncGenerateState: syncGenerateState
  } = storyHomeWorkspaceController;
  function _0xd9145d({
    overlayId = "story-planning-confirm-overlay",
    title: _0x3f8a11,
    message: _0x3a3434,
    choices = [],
    fallbackValue = null
  } = {}) {
    if (!documentObject?.body) {
      return Promise.resolve(fallbackValue);
    }
    documentObject.getElementById(overlayId)?.remove();
    return new Promise(_0x63948b => {
      const element2 = documentObject.createElement("div");
      element2.id = overlayId;
      element2.className = "custom-confirm-overlay";
      const element3 = documentObject.createElement("div");
      element3.className = "custom-confirm-box";
      const element4 = documentObject.createElement("div");
      element4.className = "confirm-title";
      element4.textContent = _0x3f8a11 || "重新生成";
      const element5 = documentObject.createElement("div");
      element5.className = "confirm-msg";
      element5.textContent = _0x3a3434 || "请选择如何处理已有生成结果。";
      const element6 = documentObject.createElement("div");
      element6.className = "confirm-btns";
      element3.append(element4, element5, element6);
      element2.appendChild(element3);
      documentObject.body.appendChild(element2);
      let _0x4ce6b9 = false;
      let _0x2996a0 = null;
      const _0x2dbd6d = _0x55a25b => {
        if (_0x4ce6b9) {
          return;
        }
        _0x4ce6b9 = true;
        documentObject.removeEventListener("keydown", _0x4f0a5c, true);
        element2.remove();
        _0x63948b(_0x55a25b);
      };
      const _0x4f0a5c = event => {
        if (event.key !== "Escape") {
          return;
        }
        event.preventDefault();
        _0x2dbd6d(null);
      };
      element2.addEventListener("click", _0x5dc6cf => {
        if (_0x5dc6cf.target === element2) {
          _0x2dbd6d(null);
        }
      });
      choices.forEach(_0x4deea5 => {
        const element7 = documentObject.createElement("button");
        element7.type = "button";
        element7.className = "confirm-btn " + (_0x4deea5.primary ? "confirm-ok" : "confirm-cancel");
        element7.textContent = _0x4deea5.label;
        element7.addEventListener("click", () => _0x2dbd6d(_0x4deea5.value));
        element6.appendChild(element7);
        if (_0x4deea5.autofocus) {
          _0x2996a0 = element7;
        }
      });
      documentObject.addEventListener("keydown", _0x4f0a5c, true);
      _0x2996a0?.focus?.();
    });
  }
  const storyAssetExtractionWorkspaceController = createStoryAssetExtractionWorkspaceController({
    state: _0x46a1ea,
    windowObject: windowObject,
    extractAssets: extractAssets,
    extractAssetsParallel: extractAssetsParallel,
    extractAssetsExperimental: extractAssetsExperimental,
    host: {
      createStoryProjectTaskToken: createProjectToken,
      finishStoryProjectBackgroundTask: finishBackgroundTask,
      goToStep: (..._0x4e2a07) => _0x2b8231(..._0x4e2a07),
      isProjectTaskCurrent: isCurrent,
      isProjectTaskLive: isLive,
      notifyNavigableTextTaskComplete: _0x165554,
      persistWorkspaceNow: persistNow,
      refreshStoryAssetExtractionFooterInPlace: _0x5677de,
      refreshStoryReplicationFooterInPlace: refreshFooter,
      registerStoryProjectData: registerProjectData,
      render: (..._0x38f2f7) => _0x325d8d(..._0x38f2f7),
      reportStoryWorkspaceApiError: reportStoryWorkspaceApiError,
      requestStoryWorkspaceChoice: _0xd9145d,
      resetStoryDownstreamUiState: (..._0x464643) => _0x59c3fd(..._0x464643),
      scheduleWorkspacePersistence: schedule,
      showTaskResultToast: _0x255bec,
      showToast: _0x49e2b8,
      startStoryProjectBackgroundTask: startBackgroundTask,
      syncCompiledEpisodeScripts: (..._0x68ba56) => _0x91d0fb(..._0x68ba56),
      syncStoryPlanningLoading: _0x4fda69,
      syncStoryProjectTaskEntry: syncProjectEntry,
      updateStoryProjectBackgroundTask: updateBackgroundTask
    }
  });
  const {
    continueToProjectAssets: continueToProjectAssets,
    extractProjectAssets: extractProjectAssets,
    getStoryPlanningAgentContext: getStoryPlanningAgentContext,
    openEpisodeStage: openEpisodeStage,
    requestPlanningRegenerationMode: requestPlanningRegenerationMode,
    restoreStoryAssetBreakdownProgress: restoreStoryAssetBreakdownProgress,
    setStoryPlanningOperation: setStoryPlanningOperation,
    stopStoryAssetBreakdownProgress: stopStoryAssetBreakdownProgress
  } = storyAssetExtractionWorkspaceController;
  const storyEpisodeOutlineWorkspaceController = createStoryEpisodeOutlineWorkspaceController({
    state: _0x46a1ea,
    planEpisodes: planEpisodes,
    host: {
      showToast: _0x49e2b8,
      showTaskResultToast: _0x255bec,
      requestChoice: _0xd9145d,
      requestRegenerationMode: requestPlanningRegenerationMode,
      createProjectTaskToken: () => createProjectToken(_0x46a1ea),
      getPlanningContext: getStoryPlanningAgentContext,
      isProjectTaskLive: isLive,
      isProjectTaskCurrent: isCurrent,
      startBackgroundTask: startBackgroundTask,
      updateBackgroundTask: updateBackgroundTask,
      finishBackgroundTask: finishBackgroundTask,
      persistNow: persistNow,
      persistenceRequired: () => typeof saveWorkspace === "function" && coordinator.isReady(),
      setPlanningOperation: setStoryPlanningOperation,
      syncPlanningLoading: _0x4fda69,
      registerProjectData: registerProjectData,
      resetDownstreamUi: _0x59c3fd,
      schedulePersistence: schedule,
      notifyComplete: _0x165554,
      render: _0x325d8d
    }
  });
  function _0x2eae7b(_0x19b80b = {}) {
    return storyEpisodeOutlineWorkspaceController.execute(_0x19b80b);
  }
  function _0x91d0fb(_0x13e1b2 = _0x46a1ea.data) {
    const _0x35d263 = compileStoryEpisodeScripts(_0x13e1b2.episodes);
    const project = _0x13e1b2.project || {};
    project.chapters = _0x35d263.chapters;
    project.plotScript = _0x35d263.fullText;
    project.narrationScript = _0x35d263.fullText;
    project.compiledScript = _0x35d263.complete ? {
      revision: Number(project.compiledScript?.revision || 0) + 1,
      episodeIds: _0x13e1b2.episodes.map(_0xec9e50 => _0xec9e50.id),
      fullText: _0x35d263.fullText,
      confirmedAt: Date.now()
    } : null;
    return _0x35d263;
  }
  function _0x59c3fd({
    selectedEpisodeId = ""
  } = {}) {
    _0x46a1ea.assetSelectionMode = _0x46a1ea.replicationSelectionMode = false;
    _0x46a1ea.selectedAssetIds = [];
    _0x46a1ea.selectedAssetId = "";
    _0x46a1ea.assetAppearanceIndexes = {};
    _0x46a1ea.characterVoiceEditor = null;
    _0x46a1ea.episodeSelectionMode = false;
    _0x46a1ea.selectedEpisodeIds = [];
    _0x46a1ea.selectedEpisodeId = selectedEpisodeId;
    _0x46a1ea.selectedClipId = "";
    _0x46a1ea.pendingDeleteClipId = "";
    _0x46a1ea.clipSelectionMode = false;
    _0x46a1ea.selectedClipGenerationIds = [];
    _0x46a1ea.scriptSelectionMode = false;
    _0x46a1ea.selectedScriptEpisodeIds = [];
  }
  const storySummaryGenerationWorkspaceController = createStorySummaryGenerationWorkspaceController({
    state: _0x46a1ea,
    windowObject: windowObject,
    generateStory: generateStory,
    startReplicationFromHome: (..._0x4924ca) => startFromHome(..._0x4924ca),
    createProjectToken: () => createProjectToken(_0x46a1ea),
    beginProjectSession: () => beginSession(),
    isProjectTaskLive: isLive,
    isProjectTaskCurrent: isCurrent,
    registerProjectData: registerProjectData,
    startBackgroundTask: startBackgroundTask,
    updateBackgroundTask: updateBackgroundTask,
    finishBackgroundTask: finishBackgroundTask,
    syncProjectEntry: syncProjectEntry,
    syncCurrentProjectEntry: syncCurrentProjectEntry,
    persistNow: persistNow,
    schedulePersistence: schedule,
    requiresDurableRunPersistence: () => typeof saveWorkspace === "function" && coordinator.isReady(),
    openProject: _0x95f061,
    render: _0x325d8d,
    showToast: _0x49e2b8,
    showTaskResultToast: _0x255bec,
    notifyTextTaskComplete: _0x165554,
    requestChoice: _0xd9145d,
    extractProjectAssets: extractProjectAssets,
    resetDownstreamUi: _0x59c3fd,
    reportApiError: reportStoryWorkspaceApiError
  });
  const {
    generateFromHome: generateFromHome,
    regenerateSummary: regenerateSummary
  } = storySummaryGenerationWorkspaceController;
  const storyEpisodeScriptWorkspaceController = createStoryEpisodeScriptWorkspaceController({
    state: _0x46a1ea,
    generateEpisodeScript: generateEpisodeScript,
    host: {
      createProjectTaskToken: () => createProjectToken(_0x46a1ea),
      isProjectTaskLive: isLive,
      isProjectTaskCurrent: isCurrent,
      getPlanningContext: getStoryPlanningAgentContext,
      requestChoice: _0xd9145d,
      startBackgroundTask: startBackgroundTask,
      updateBackgroundTask: updateBackgroundTask,
      finishBackgroundTask: finishBackgroundTask,
      persistNow: persistNow,
      persistenceRequired: () => typeof saveWorkspace === "function" && coordinator.isReady(),
      renderPlanningProgress: () => {
        if (_0x46a1ea.view === "project" && _0x46a1ea.step === 1) {
          _0x325d8d();
        }
      },
      registerProjectData: registerProjectData,
      resetDownstreamUi: _0x59c3fd,
      syncCompiledScripts: _0x91d0fb,
      schedulePersistence: schedule
    }
  });
  async function _0x5eac7c(_0x2f9551, _0x4eac61 = createProjectToken(_0x46a1ea), {
    batch = null,
    regeneration = false
  } = {}) {
    return await storyEpisodeScriptWorkspaceController.request(_0x2f9551, _0x4eac61, {
      batch: batch,
      regeneration: regeneration
    });
  }
  async function _0x32896f(_0x15bf45, {
    regeneration = false
  } = {}) {
    if (_0x46a1ea.storyPlanningOperation) {
      return false;
    }
    const index = _0x46a1ea.data.episodes.findIndex(_0x112525 => _0x112525.id === _0x15bf45);
    if (index < 0) {
      return false;
    }
    if (!regeneration && !canGenerateStoryEpisodeScript(_0x46a1ea.data.episodes, index)) {
      _0x49e2b8("请先完成第 " + (getNextStoryEpisodeScriptIndex(_0x46a1ea.data.episodes) + 1) + " 集剧本。", "warn");
      return false;
    }
    const _0xba7819 = _0x46a1ea.data.episodes[index];
    _0x46a1ea.scriptGenerationFocusMode = true;
    _0x46a1ea.generatingEpisodeScriptId = _0xba7819.id;
    _0x46a1ea.episodeScriptGenerationStatus = "正在生成第 " + (index + 1) + " 集完整剧本";
    setStoryPlanningOperation("writing-episode-script", _0x46a1ea.episodeScriptGenerationStatus);
    const projectToken = createProjectToken(_0x46a1ea);
    try {
      const _0x29086c = await _0x5eac7c(_0xba7819, projectToken, {
        regeneration: regeneration
      });
      if (!isLive(projectToken)) {
        return false;
      }
      _0x165554("第 " + (index + 1) + " 集完整剧本生成完成。", projectToken, {
        step: 1,
        outlineSectionId: "episode-" + _0x15bf45
      });
      return Boolean(_0x29086c);
    } catch (error_24c9c6) {
      if (!isLive(projectToken)) {
        return false;
      }
      reportStoryWorkspaceApiError("write-episode-script", error_24c9c6, {
        model: _0x46a1ea.models.text,
        provider: _0x46a1ea.textProvider,
        episodeId: _0x15bf45
      });
      _0x255bec(error_24c9c6?.message || "第 " + (index + 1) + " 集剧本生成失败。", "error", error_24c9c6);
      return false;
    } finally {
      if (isCurrent(projectToken)) {
        _0x46a1ea.generatingEpisodeScriptId = "";
        _0x46a1ea.episodeScriptGenerationStatus = "";
        _0x46a1ea.storyPlanningOperation = "";
        _0x46a1ea.storyPlanningStatus = "";
        _0x325d8d();
      }
    }
  }
  function _0x3f794e() {
    if (_0x46a1ea.storyPlanningOperation !== "writing-episode-scripts") {
      return false;
    }
    const text = normalizeText(_0x46a1ea.episodeScriptBatchId);
    if (!text) {
      return false;
    }
    const _0x38bc3a = getStoryBackgroundTasks(_0x46a1ea.data).find(_0x10c914 => isStoryBackgroundTaskActive(_0x10c914) && _0x10c914.batch?.id === text);
    if (!_0x38bc3a) {
      return false;
    }
    const text2 = normalizeText(_0x46a1ea.generatingEpisodeScriptId);
    const _0x377669 = (Array.isArray(_0x38bc3a.batch?.pendingEpisodeIds) ? _0x38bc3a.batch.pendingEpisodeIds : []).map(_0x2f5377 => normalizeText(_0x2f5377)).filter(_0x3170f9 => _0x3170f9 && _0x3170f9 !== text2);
    if (!_0x377669.length) {
      _0x49e2b8("当前集正在生成，暂无可取消的排队分集。", "info");
      return false;
    }
    if (!storyTaskBatchCancellationRegistry.request(text)) {
      return false;
    }
    const index = _0x46a1ea.data.episodes.findIndex(_0x36ba90 => normalizeText(_0x36ba90?.id) === text2);
    const _0x2ac439 = index >= 0 ? "已取消后续 " + _0x377669.length + " 集排队，正在完成第 " + (index + 1) + " 集" : "已取消后续 " + _0x377669.length + " 集排队，正在完成当前集";
    const projectToken = createProjectToken(_0x46a1ea);
    updateBackgroundTaskBatch(projectToken, text, {
      cancelRequested: true,
      cancelledEpisodeIds: _0x377669,
      pendingEpisodeIds: text2 ? [text2] : [],
      label: _0x2ac439
    });
    _0x46a1ea.episodeScriptBatchCancelRequested = true;
    _0x46a1ea.episodeScriptGenerationStatus = _0x2ac439;
    _0x46a1ea.storyPlanningStatus = _0x2ac439;
    _0x325d8d();
    _0x49e2b8("已取消后续 " + _0x377669.length + " 集排队；当前集会继续生成。", "info");
    return true;
  }
  async function _0x2338f9({
    selectedOnly = false
  } = {}) {
    if (_0x46a1ea.storyPlanningOperation) {
      return false;
    }
    if (selectedOnly && !_0x46a1ea.selectedScriptEpisodeIds.length) {
      _0x49e2b8("请先选择从下一集开始的连续分集。", "info");
      return false;
    }
    const storyEpisodeScriptBatchTargets = getStoryEpisodeScriptBatchTargets(_0x46a1ea.data.episodes, selectedOnly ? _0x46a1ea.selectedScriptEpisodeIds : []);
    if (!storyEpisodeScriptBatchTargets.length) {
      _0x49e2b8(selectedOnly ? "请选择从下一集开始的连续分集。" : "没有待生成的分集剧本。", "info");
      return false;
    }
    _0x46a1ea.isBatchGeneratingScripts = true;
    _0x46a1ea.scriptGenerationFocusMode = true;
    const projectToken = createProjectToken(_0x46a1ea);
    const data = projectToken.data;
    const taskBatch = createTaskBatch("episode-scripts", {
      total: storyEpisodeScriptBatchTargets.length,
      completed: 0,
      targetEpisodeIds: storyEpisodeScriptBatchTargets.map(_0x36e966 => _0x36e966.id),
      pendingEpisodeIds: storyEpisodeScriptBatchTargets.map(_0xd8fd01 => _0xd8fd01.id),
      label: "批量生成 0/" + storyEpisodeScriptBatchTargets.length
    });
    _0x46a1ea.episodeScriptBatchId = taskBatch.id;
    _0x46a1ea.episodeScriptBatchCancelRequested = false;
    setStoryPlanningOperation("writing-episode-scripts", "准备按顺序生成 " + storyEpisodeScriptBatchTargets.length + " 集");
    let _0x5c1cf5 = 0;
    try {
      const response_155727 = await runStoryEpisodeScriptBatchQueue({
        targets: storyEpisodeScriptBatchTargets,
        batchId: taskBatch.id,
        isLive: () => isLive(projectToken),
        isCancellationRequested: _0x1c9c34 => storyTaskBatchCancellationRegistry.isRequested(_0x1c9c34),
        beforeTarget: ({
          target: _0x541640,
          completed: _0x26c211,
          total: _0x1c9cb7,
          pendingTargets: _0x3dfe93
        }) => {
          const index = data.episodes.findIndex(_0x53e3a8 => _0x53e3a8.id === _0x541640.id);
          const _0x2ae114 = "正在生成第 " + (index + 1) + " 集 · " + (_0x26c211 + 1) + "/" + _0x1c9cb7;
          syncTaskBatch(projectToken, taskBatch, {
            completed: _0x26c211,
            pendingEpisodeIds: _0x3dfe93.map(_0x21f401 => _0x21f401.id),
            label: _0x2ae114
          });
          if (isCurrent(projectToken)) {
            _0x46a1ea.generatingEpisodeScriptId = _0x541640.id;
            _0x46a1ea.episodeScriptGenerationStatus = _0x2ae114;
            _0x325d8d();
          }
        },
        runTarget: async _0x4ec52e => {
          const index = data.episodes.findIndex(_0x105eef => _0x105eef.id === _0x4ec52e.id);
          return _0x5eac7c(data.episodes[index], projectToken, {
            batch: taskBatch
          });
        },
        afterTarget: ({
          completed: _0x52d574,
          total: _0x4ff28c,
          pendingTargets: _0x4ffcee,
          cancelRequested: _0x557868
        }) => {
          _0x5c1cf5 = _0x52d574;
          syncTaskBatch(projectToken, taskBatch, {
            completed: _0x5c1cf5,
            cancelRequested: _0x557868,
            pendingEpisodeIds: _0x4ffcee.map(_0x34f58d => _0x34f58d.id),
            label: _0x557868 ? "批量生成已停止 · 完成 " + _0x5c1cf5 + "/" + _0x4ff28c : "批量生成 " + _0x5c1cf5 + "/" + _0x4ff28c
          });
        }
      });
      if (response_155727.status === "interrupted") {
        return false;
      }
      if (response_155727.status === "cancelled") {
        _0x165554(response_155727.cancelled ? "当前集已完成，已取消剩余 " + response_155727.cancelled + " 集排队。" : "当前集已完成，批量生成已停止。", projectToken, {
          step: 1,
          outlineSectionId: "episodes"
        });
        if (isCurrent(projectToken)) {
          _0x46a1ea.scriptSelectionMode = false;
          _0x46a1ea.selectedScriptEpisodeIds = [];
        }
        return true;
      }
      _0x165554("已按顺序完成 " + _0x5c1cf5 + " 集完整剧本。", projectToken, {
        step: 1,
        outlineSectionId: "episodes"
      });
      if (isCurrent(projectToken)) {
        _0x46a1ea.scriptSelectionMode = false;
        _0x46a1ea.selectedScriptEpisodeIds = [];
      }
      return true;
    } catch (error_3d57a8) {
      if (!isLive(projectToken)) {
        return false;
      }
      reportStoryWorkspaceApiError("write-episode-scripts-batch", error_3d57a8, {
        model: _0x46a1ea.models.text,
        provider: _0x46a1ea.textProvider,
        completed: _0x5c1cf5
      });
      _0x255bec("已完成 " + _0x5c1cf5 + " 集；" + (error_3d57a8?.message || "后续分集生成失败。"), "error", error_3d57a8);
      return false;
    } finally {
      storyTaskBatchCancellationRegistry.clear(taskBatch.id);
      if (isCurrent(projectToken)) {
        _0x46a1ea.isBatchGeneratingScripts = false;
        _0x46a1ea.generatingEpisodeScriptId = "";
        _0x46a1ea.episodeScriptBatchId = "";
        _0x46a1ea.episodeScriptBatchCancelRequested = false;
        _0x46a1ea.episodeScriptGenerationStatus = "";
        _0x46a1ea.storyPlanningOperation = "";
        _0x46a1ea.storyPlanningStatus = "";
        _0x325d8d();
      }
    }
  }
  async function _0x43f9b8(_0x2f654b) {
    if (_0x46a1ea.storyPlanningOperation) {
      return false;
    }
    if (_0x46a1ea.data.project?.sourceMode === "upload-original") {
      _0x49e2b8("上传剧本保持原稿，不支持 AI 扩写分集正文。", "info");
      return false;
    }
    const index = _0x46a1ea.data.episodes.findIndex(_0x4ccd8a => _0x4ccd8a.id === _0x2f654b);
    if (index < 0 || !normalizeText(_0x46a1ea.data.episodes[index]?.script?.fullText)) {
      _0x49e2b8("当前分集正文尚未生成。", "info");
      return false;
    }
    return _0x32896f(_0x2f654b, {
      regeneration: true
    });
  }
  function _0x2b8472(_0x366594) {
    const nextStoryEpisodeScriptIndex = getNextStoryEpisodeScriptIndex(_0x46a1ea.data.episodes);
    const index = _0x46a1ea.data.episodes.findIndex(_0x4d4d92 => _0x4d4d92.id === _0x366594);
    if (index < nextStoryEpisodeScriptIndex || index < 0) {
      return false;
    }
    const _0xe05917 = _0x46a1ea.selectedScriptEpisodeIds.includes(_0x366594);
    const _0x3de2a9 = _0xe05917 ? index : index + 1;
    _0x46a1ea.selectedScriptEpisodeIds = _0x46a1ea.data.episodes.slice(nextStoryEpisodeScriptIndex, _0x3de2a9).map(_0x5b2c56 => _0x5b2c56.id);
    _0x325d8d();
    return true;
  }
  const storyEpisodeSplitWorkspaceController = createStoryEpisodeSplitWorkspaceController({
    state: _0x46a1ea,
    windowObject: windowObject,
    operations: {
      recoverDraft: recoverEpisodeSplitDraft,
      review: reviewEpisodeSplit,
      splitExperimental: splitEpisodeExperimental,
      splitStandard: splitEpisode
    },
    projectTasks: storyProjectTaskWorkspaceController,
    persistence: {
      isDurableRequired: () => typeof saveWorkspace === "function" && coordinator.isReady(),
      persistNow: persistNow,
      schedule: schedule
    },
    presentation: {
      getGenerationControl: _0x5e98b2 => getStoryEpisodeGenerationControlState(_0x46a1ea, _0x5e98b2),
      notifyComplete: _0x165554,
      notifyGenerationResult: _0x95f5c4,
      openEpisode: (..._0x1c3399) => _0x3a3838(..._0x1c3399),
      render: (..._0x1a3f20) => _0x325d8d(..._0x1a3f20),
      requestChoice: _0xd9145d,
      showTaskResult: _0x255bec,
      showToast: _0x49e2b8
    },
    getPlanningContext: getStoryPlanningAgentContext
  });
  const {
    cancelBatch: cancelBatch,
    recoverDraft: recoverDraft,
    splitBatch: splitBatch,
    splitEpisode: splitEpisode2,
    splitEpisodeExperimental: splitEpisodeExperimental2
  } = storyEpisodeSplitWorkspaceController;
  async function _0x4c50e1() {
    if (!isStoryEpisodeExperimentalSplitAvailable(windowObject)) {
      return false;
    }
    if (_0x46a1ea.storyPlanningOperation) {
      return false;
    }
    if (typeof planEpisodes !== "function") {
      _0x49e2b8("分集规划 Agent 尚未初始化。", "error");
      return false;
    }
    const storyWorkspaceAssetData2 = normalizeStoryWorkspaceAssetData(_0x222ace(_0x46a1ea.data));
    const storyPlanningAgentContext = getStoryPlanningAgentContext(storyWorkspaceAssetData2);
    try {
      const _0x38ccd2 = () => captureStoryRequestPayload(_0x5d5097 => planEpisodes({
        project: storyPlanningAgentContext.project,
        constraints: storyPlanningAgentContext.project.planning,
        model: storyPlanningAgentContext.model,
        provider: storyPlanningAgentContext.provider,
        providerProfileId: storyPlanningAgentContext.providerProfileId,
        request: _0x5d5097
      }));
      openStoryRequestDebugPreview({
        documentObject: documentObject,
        windowObject: windowObject,
        preparePayload: _0x38ccd2,
        title: "分集大纲请求调试",
        subtitle: "以下是点击“生成分集大纲”后构造的实际请求；本次仅预览，不会发送到 API。"
      });
      return true;
    } catch (error_60770e) {
      reportStoryWorkspaceApiError("debug-episode-outline-request", error_60770e);
      _0x49e2b8(error_60770e?.message || "分集大纲调试请求构建失败。", "error");
      return false;
    }
  }
  async function _0x193fa2() {
    if (!isStoryEpisodeExperimentalSplitAvailable(windowObject)) {
      return false;
    }
    if (_0x46a1ea.storyPlanningOperation) {
      return false;
    }
    if (typeof generateEpisodeScript !== "function") {
      _0x49e2b8("完整分集剧本 Agent 尚未初始化。", "error");
      return false;
    }
    const storyWorkspaceAssetData2 = normalizeStoryWorkspaceAssetData(_0x222ace(_0x46a1ea.data));
    const nextStoryEpisodeScriptIndex = getNextStoryEpisodeScriptIndex(storyWorkspaceAssetData2.episodes);
    const _0x5105e0 = storyWorkspaceAssetData2.episodes[nextStoryEpisodeScriptIndex];
    if (!_0x5105e0) {
      _0x49e2b8("没有待生成的分集正文。", "info");
      return false;
    }
    const storyPlanningAgentContext = getStoryPlanningAgentContext(storyWorkspaceAssetData2);
    try {
      const _0x365e1f = () => captureStoryRequestPayload(_0x21bade => generateEpisodeScript({
        project: storyPlanningAgentContext.project,
        episode: _0x5105e0,
        previousEpisode: nextStoryEpisodeScriptIndex > 0 ? storyWorkspaceAssetData2.episodes[nextStoryEpisodeScriptIndex - 1] : null,
        nextEpisode: storyWorkspaceAssetData2.episodes[nextStoryEpisodeScriptIndex + 1] || null,
        model: storyPlanningAgentContext.model,
        provider: storyPlanningAgentContext.provider,
        providerProfileId: storyPlanningAgentContext.providerProfileId,
        request: _0x21bade
      }));
      openStoryRequestDebugPreview({
        documentObject: documentObject,
        windowObject: windowObject,
        preparePayload: _0x365e1f,
        title: "第 " + (_0x5105e0.number || nextStoryEpisodeScriptIndex + 1) + " 集正文请求调试",
        subtitle: "以下是下一集正文生成时构造的实际请求；本次仅预览，不会发送到 API。"
      });
      return true;
    } catch (error_62c712) {
      reportStoryWorkspaceApiError("debug-episode-script-request", error_62c712, {
        episodeId: _0x5105e0.id
      });
      _0x49e2b8(error_62c712?.message || "分集正文调试请求构建失败。", "error");
      return false;
    }
  }
  async function _0x48ed5a() {
    if (!isStoryAssetExperimentalExtractionAvailable(windowObject)) {
      return false;
    }
    if (_0x46a1ea.storyPlanningOperation) {
      return false;
    }
    if (typeof extractAssetsExperimental !== "function") {
      _0x49e2b8("混合素材开发测试尚未初始化。", "error");
      return false;
    }
    const storyWorkspaceAssetData2 = normalizeStoryWorkspaceAssetData(_0x222ace(_0x46a1ea.data));
    const storyPlanningAgentContext = getStoryPlanningAgentContext(storyWorkspaceAssetData2);
    try {
      const _0x3881fd = () => captureStoryRequestPayload(_0x1d6431 => extractAssetsExperimental({
        ...storyPlanningAgentContext,
        episodes: storyWorkspaceAssetData2.episodes,
        resumeDraft: storyWorkspaceAssetData2.experimentalAssetExtractionDraft,
        preferLocal: false,
        request: _0x1d6431
      }));
      openStoryRequestDebugPreview({
        documentObject: documentObject,
        windowObject: windowObject,
        preparePayload: _0x3881fd,
        title: "混合素材抽取 API 请求调试",
        subtitle: "以下是开发链路构造的首个 API 请求；中短剧本预览角色专用请求，超长剧本因本次不运行本地模型而预览备用分批请求。仅供调试，不会发送到 API。"
      });
      return true;
    } catch (error_4e1db2) {
      reportStoryWorkspaceApiError("debug-asset-extraction-experimental-request", error_4e1db2);
      _0x49e2b8(error_4e1db2?.message || "混合素材抽取调试请求构建失败。", "error");
      return false;
    }
  }
  async function _0x23c461(_0xba3925, _0x1bdf00 = true) {
    if (!isStoryEpisodeExperimentalSplitAvailable(windowObject)) {
      return false;
    }
    const storyEpisodeGenerationControlState = getStoryEpisodeGenerationControlState(_0x46a1ea, _0xba3925);
    if (storyEpisodeGenerationControlState.disabled) {
      return false;
    }
    const _0x409ca3 = _0x1bdf00 ? splitEpisodeExperimental : splitEpisode;
    if (typeof _0x409ca3 !== "function") {
      _0x49e2b8("实验分批拆分 Agent 尚未初始化。", "error");
      return false;
    }
    const storyWorkspaceAssetData2 = normalizeStoryWorkspaceAssetData(_0x222ace(_0x46a1ea.data));
    const _0x24fe1d = storyWorkspaceAssetData2.episodes.find(_0x2abd7f => _0x2abd7f.id === _0xba3925);
    if (!_0x24fe1d) {
      return false;
    }
    const storyPlanningAgentContext = getStoryPlanningAgentContext(storyWorkspaceAssetData2);
    const index = storyWorkspaceAssetData2.episodes.findIndex(_0x452e43 => _0x452e43.id === _0x24fe1d.id);
    const _0x40a9aa = index > 0 ? storyWorkspaceAssetData2.episodes[index - 1] : null;
    const _0x30a3b5 = index >= 0 ? storyWorkspaceAssetData2.episodes[index + 1] || null : null;
    const _0x50f957 = _0x24fe1d?.experimentalSplitDraft?.status === "completed" ? null : _0x24fe1d?.experimentalSplitDraft || null;
    try {
      const _0x29716a = () => captureStoryRequestPayload(_0x3b14a7 => _0x409ca3({
        project: storyPlanningAgentContext.project,
        episode: _0x24fe1d,
        previousEpisode: _0x40a9aa,
        nextEpisode: _0x30a3b5,
        assets: storyWorkspaceAssetData2.assets,
        constraints: storyPlanningAgentContext.project.planning,
        model: storyPlanningAgentContext.model,
        provider: storyPlanningAgentContext.provider,
        providerProfileId: storyPlanningAgentContext.providerProfileId,
        promptExperiment: _0x1bdf00,
        resumeDraft: _0x50f957,
        request: _0x3b14a7
      }));
      openStoryRequestDebugPreview({
        documentObject: documentObject,
        windowObject: windowObject,
        preparePayload: _0x29716a,
        title: "第 " + (_0x24fe1d.number || "") + " 集请求调试",
        subtitle: "下一次分镜生成构造的请求；本次仅预览，不会发送到 API。"
      });
      return true;
    } catch (error_a6da64) {
      reportStoryWorkspaceApiError("debug-experimental-split-request", error_a6da64, {
        episodeId: _0x24fe1d.id
      });
      _0x49e2b8(error_a6da64?.message || "调试请求构建失败。", "error");
      return false;
    }
  }
  const storyClipProductionWorkspaceController = createStoryClipProductionWorkspaceController({
    state: _0x46a1ea,
    root: element,
    documentObject: documentObject,
    windowObject: windowObject,
    activeControllers: map3,
    projectTasks: {
      createToken: () => createProjectToken(_0x46a1ea),
      isLive: isLive,
      isCurrent: isCurrent,
      register: registerProjectData,
      createBatch: createTaskBatch,
      syncBatch: syncTaskBatch
    },
    createGenerationController: createGenerationController,
    render: _0x325d8d,
    refreshGeneration: _0x2bc6c6,
    persistWorkspaceNow: persistNow,
    schedulePersistence: schedule,
    showToast: _0x49e2b8,
    showTaskApiKeyError: _0x1a8749,
    showTaskResultToast: _0x255bec,
    showNavigableTaskResultToast: _0x351b79,
    notifyNavigableGenerationComplete: _0x95f5c4
  });
  const {
    generateSelection: generateSelection,
    runtime: runtime
  } = storyClipProductionWorkspaceController;
  async function _0x3e0a11(_0x27c0ca, _0x4af836 = null) {
    const selectedEpisode = getSelectedEpisode(_0x46a1ea);
    const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
    if (!selectedEpisode || _0x27c0ca === "current" && !selectedClip) {
      _0x49e2b8("请先选择要导出的片段。", "warn");
      return false;
    }
    const _0x250012 = _0x4af836?.disabled === true;
    if (_0x4af836 && "disabled" in _0x4af836) {
      _0x4af836.disabled = true;
    }
    syncStoryAsyncButton(_0x4af836, true);
    try {
      const _0x51f8f3 = await exportStoryClipVideos({
        project: _0x46a1ea.data.project,
        episode: selectedEpisode,
        clip: selectedClip,
        mode: _0x27c0ca
      });
      if (_0x51f8f3?.canceled) {
        return false;
      }
      if (!_0x51f8f3?.success) {
        throw new Error(_0x51f8f3?.error || _0x51f8f3?.message || "视频片段导出失败。");
      }
      const _0x3d8569 = Math.max(0, Number(_0x51f8f3.exportedCount) || 0);
      const _0x2f294c = Math.max(0, Number(_0x51f8f3.skippedCount) || 0);
      _0x49e2b8(_0x2f294c ? "已导出 " + _0x3d8569 + " 个片段，跳过 " + _0x2f294c + " 个无可用视频的片段。" : _0x27c0ca === "current" ? "当前片段已导出。" : "已导出本集 " + _0x3d8569 + " 个片段。", "success");
      return true;
    } catch (error_f8ee10) {
      _0x49e2b8(error_f8ee10?.message || "视频片段导出失败。", "error");
      return false;
    } finally {
      syncStoryAsyncButton(_0x4af836, false);
      if (_0x4af836 && "disabled" in _0x4af836) {
        _0x4af836.disabled = _0x250012;
      }
    }
  }
  async function _0xd62ad3(_0x273333) {
    const selectedStoryAsset = getSelectedStoryAsset(_0x46a1ea, getVisibleStoryAssets(_0x46a1ea));
    const _0x484014 = selectedStoryAsset ? getSelectedAssetAppearance(_0x46a1ea, selectedStoryAsset) : null;
    const text = normalizeText(_0x484014?.imageUrl);
    if (!selectedStoryAsset || !_0x484014 || !text) {
      _0x49e2b8("当前没有可下载的图片。", "warn");
      return false;
    }
    const text2 = normalizeText(_0x484014.name);
    const text3 = normalizeText(selectedStoryAsset.name) || "生成图片";
    const _0x5e9779 = text2 && text2 !== text3 && text2 !== "基础形象" ? [text3, text2].join("-") : text3;
    try {
      syncStoryAsyncButton(_0x273333, true, {
        spinnerOnly: true
      });
      const _0x540e77 = await runWorkspaceImageDownloadAction(_0x273333, () => saveWorkspaceImageDownload({
        imageRef: text,
        filenameBase: _0x5e9779,
        saveMedia: saveMedia
      }));
      if (!_0x540e77 || _0x540e77.canceled) {
        return false;
      }
      if (_0x540e77.success === false) {
        throw new Error(_0x540e77.error || "图片下载失败，请稍后重试。");
      }
      _0x49e2b8("图片已保存。", "success");
      return true;
    } catch (error_114272) {
      _0x49e2b8(error_114272?.message || "图片下载失败，请稍后重试。", "error");
      return false;
    } finally {
      syncStoryAsyncButton(_0x273333, false);
    }
  }
  async function _0x16077c() {
    const storyAsset = findStoryAsset(_0x46a1ea, _0x46a1ea.selectedAssetId);
    const _0x489868 = storyAsset ? getSelectedAssetAppearance(_0x46a1ea, storyAsset) : null;
    if (!storyAsset || !_0x489868 || storyAsset.isLibraryAsset) {
      _0x49e2b8("当前形象不可加入总素材。", "warn");
      return false;
    }
    if (!normalizeText(_0x489868.imageUrl)) {
      _0x49e2b8("请先生成或上传当前形象。", "warn");
      return false;
    }
    if (typeof saveAssetPackageItem !== "function") {
      _0x49e2b8("总素材服务尚未初始化。", "error");
      return false;
    }
    const _0x40d6df = storyAsset.id + ":" + _0x489868.id;
    if (normalizeText(_0x46a1ea.exportingAssetAppearanceKey) === _0x40d6df) {
      return false;
    }
    const projectToken = createProjectToken(_0x46a1ea);
    const _0x3cec21 = element.querySelector(".story-page.is-current .story-asset-detail .story-asset-preview");
    const _0x40e220 = _0x3cec21?.getBoundingClientRect?.() || null;
    let _0x5a4704 = false;
    _0x46a1ea.exportingAssetAppearanceKey = _0x40d6df;
    _0x325d8d();
    try {
      let storyAssetPackageItemRequest = buildStoryAssetPackageItemRequest({
        project: projectToken.data.project,
        asset: storyAsset,
        appearance: _0x489868
      });
      const text = normalizeText(storyAssetPackageItemRequest.image?.imageUrl || _0x489868.imageUrl);
      const _0x3fe0bf = Boolean(normalizeText(storyAssetPackageItemRequest.image?.localPath || storyAssetPackageItemRequest.image?.originalLocalPath || storyAssetPackageItemRequest.image?.displayLocalPath));
      if (!_0x3fe0bf && /^(?:https?:|blob:|data:)/i.test(text)) {
        const _0x1066b4 = await saveOutputFromUrl(text, {
          kind: "image",
          ext: "png",
          dedupeKey: ["story-asset-package", normalizeText(projectToken.projectId), normalizeText(storyAsset.id), normalizeText(_0x489868.id), text].join(":")
        });
        if (_0x1066b4?.error) {
          throw new Error(_0x1066b4.error);
        }
        const text2 = normalizeText(_0x1066b4?.displayUrl || _0x1066b4?.url || _0x1066b4?.originalUrl || _0x1066b4?.thumbUrl);
        if (!text2) {
          throw new Error("保存当前形象失败：缺少稳定图片地址。");
        }
        storyAssetPackageItemRequest = buildStoryAssetPackageItemRequest({
          project: projectToken.data.project,
          asset: storyAsset,
          appearance: _0x489868,
          image: {
            ...storyAssetPackageItemRequest.image,
            ...(_0x1066b4 && typeof _0x1066b4 === "object" ? _0x1066b4 : {}),
            imageUrl: text2
          }
        });
      }
      const _0xf92be2 = await saveAssetPackageItem(storyAssetPackageItemRequest);
      if (!isLive(projectToken)) {
        return false;
      }
      const text2 = normalizeText(_0xf92be2?.imageUrl || storyAssetPackageItemRequest.image?.imageUrl);
      if (text2) {
        _0x489868.imageUrl = text2;
      }
      _0x489868.totalAssetRef = {
        assetId: normalizeText(_0xf92be2?.assetId),
        itemIndex: Math.max(0, Math.trunc(Number(_0xf92be2?.itemIndex) || 0)),
        itemKey: storyAssetPackageItemRequest.itemKey,
        imageUrl: text2,
        updatedAt: Date.now()
      };
      schedule({
        immediate: true
      });
      _0x49e2b8(_0xf92be2?.itemCreated === false ? "已更新总素材中的当前形象。" : "当前形象已加入总素材。", "success");
      _0x5a4704 = true;
      return true;
    } catch (error_37f51d) {
      if (isLive(projectToken)) {
        _0x49e2b8(error_37f51d?.message || "加入总素材失败，请稍后重试。", "error");
      }
      return false;
    } finally {
      if (isCurrent(projectToken)) {
        _0x46a1ea.exportingAssetAppearanceKey = "";
        _0x325d8d();
        if (_0x5a4704 && _0x3cec21 && _0x40e220) {
          playAssetCreateFly({
            fromRect: _0x40e220,
            contentElement: _0x3cec21,
            toElement: element.querySelector("[data-story-asset-filter=\"library\"]"),
            documentObject: documentObject,
            windowObject: windowObject
          });
        }
      }
    }
  }
  function _0x3ae2fd(_0x119390 = "", _0x4ac01d = "", _0x4c69ef = false, _0x238705 = null) {
    const storyAsset = findStoryAsset(_0x46a1ea, _0x119390);
    if (!storyAsset) {
      _0x49e2b8("请选择本剧已有的角色、场景或道具。", "warn");
      return false;
    }
    const visibleStoryAssets = getVisibleStoryAssets(_0x46a1ea);
    const storyLibraryActionAssetIds = _0x238705 || getStoryLibraryActionAssetIds(_0x46a1ea, visibleStoryAssets);
    if (normalizeText(_0x4ac01d) && storyLibraryActionAssetIds.length !== 1) {
      _0x49e2b8("替换已有形象时只能选择一张总素材图片。", "warn");
      return false;
    }
    const _0x47ef66 = addStoryLibraryAssetsToProject(_0x46a1ea.data.assets, visibleStoryAssets, storyLibraryActionAssetIds, storyAsset.id, {
      targetAppearanceId: _0x4ac01d,
      createAppearance: _0x4c69ef
    });
    const _0x521094 = [..._0x47ef66.updatedAppearanceIds, ..._0x47ef66.existingAssetIds, ..._0x47ef66.addedAssetIds];
    if (!_0x521094.length) {
      _0x49e2b8("请选择总素材中的图片后再加入项目。", "warn");
      return false;
    }
    _0x2c03e7();
    _0x46a1ea.data.assets = _0x47ef66.assets;
    const storyAsset2 = findStoryAsset(_0x46a1ea, storyAsset.id);
    const _0x38f22a = _0x521094.at(-1) || "";
    const index = getStoryAssetAppearances(storyAsset2).findIndex(_0x1ff33f => normalizeText(_0x1ff33f?.id) === _0x38f22a);
    applyStoryLibraryAdditionUiState(_0x46a1ea, {
      targetAssetId: storyAsset.id,
      selectedAppearanceIndex: index
    });
    _0x325d8d();
    schedule({
      immediate: true
    });
    if (_0x47ef66.updatedAppearanceIds.length) {
      _0x49e2b8("已更新" + storyAsset.name + "的所选形象。", "success");
    } else if (_0x47ef66.addedAssetIds.length) {
      _0x49e2b8("已为" + storyAsset.name + "新增 " + _0x47ef66.addedAssetIds.length + " 个形象。", "success");
    } else {
      _0x49e2b8("所选图片已在" + storyAsset.name + "的形象中。", "info");
    }
    return true;
  }
  function _0x3841b3(_0x3aa5b1, _0x299845 = _0x46a1ea.selectedAssetId) {
    const storyAsset = findStoryAsset(_0x46a1ea, _0x299845);
    const _0x2ced55 = storyAsset ? getStoryAssetAppearances(storyAsset) : [];
    if (_0x2ced55.length < 2) {
      return;
    }
    const selectedAssetAppearanceIndex = getSelectedAssetAppearanceIndex(_0x46a1ea, storyAsset);
    const _0x2a7157 = (selectedAssetAppearanceIndex + _0x3aa5b1 + _0x2ced55.length) % _0x2ced55.length;
    _0x46a1ea.assetAppearanceIndexes = {
      ..._0x46a1ea.assetAppearanceIndexes,
      [storyAsset.id]: _0x2a7157
    };
    _0x46a1ea.pendingDeleteAssetAppearanceKey = "";
    _0x46a1ea.assetAppearanceMotion = _0x3aa5b1 > 0 ? "next" : "previous";
    const element_5b27dc = [...element.querySelectorAll(".story-asset-card[data-story-asset-id]")].find(_0x4727ce => _0x4727ce.dataset.storyAssetId === _0x299845);
    if (element_5b27dc) {
      const element2 = documentObject.createElement("div");
      element2.innerHTML = renderStoryAssetCard(_0x46a1ea, storyAsset);
      const _0x58d9a9 = element_5b27dc.querySelector(".story-replacement-comparison") ? ".story-replacement-comparison > span:last-child" : ".story-asset-card-media";
      element_5b27dc.querySelector(_0x58d9a9).innerHTML = element2.querySelector(_0x58d9a9).innerHTML;
      element_5b27dc.querySelector(".story-asset-card-copy").innerHTML = element2.querySelector(".story-asset-card-copy").innerHTML;
      const _0xec8816 = element_5b27dc.parentElement.querySelector("[data-story-action=\"request-delete-asset-appearance\"]");
      if (_0xec8816) {
        _0xec8816.disabled = element2.querySelector("[data-story-action=\"request-delete-asset-appearance\"]").disabled;
      }
    }
    if (_0x299845 === _0x46a1ea.selectedAssetId && !_0x3c03fa()) {
      _0x325d8d();
    }
    _0x46a1ea.assetAppearanceMotion = "";
    schedule({
      uiOnly: true
    });
  }
  function _0x44ce09(event) {
    const _0x227fb9 = event.target.closest?.("[data-story-appearance-wheel=\"true\"], [data-story-card-appearance-wheel]");
    if (!_0x227fb9 || _0x46a1ea.view !== "project" || _0x46a1ea.step !== 2) {
      return false;
    }
    for (let target = event.target; target && target !== _0x227fb9; target = target.parentElement) {
      if (hasWorkspaceScrollableOverflow(target, windowObject.getComputedStyle(target))) {
        return false;
      }
    }
    event.preventDefault();
    const _0x2c82b3 = consumeStoryWheelDirection(event, _0xa6b14f);
    if (_0x2c82b3) {
      _0x3841b3(_0x2c82b3, _0x227fb9.dataset.storyCardAppearanceWheel || _0x46a1ea.selectedAssetId);
    }
    return true;
  }
  const storyClipResultSelectionController = createStoryClipResultSelectionController({
    state: _0x46a1ea,
    viewport: element_1f811e,
    documentObject: documentObject,
    getSelectedEpisode: getSelectedEpisode,
    getSelectedClip: getSelectedClip,
    resetAdjustmentUi: resetUi,
    applyVideoSettings: applyVideoSettings,
    refreshSelectedClip: _0x348dde,
    refreshSelectedVideoResult: _0xda21ad,
    refreshHistory: _0x34cce9 => _0x574db0?.refresh?.(_0x34cce9),
    hideHistory: _0x2f87a6,
    render: _0x325d8d,
    schedulePersistence: schedule
  });
  const {
    deleteVideoResult: deleteVideoResult,
    handleNavigationWheel: handleNavigationWheel,
    selectVideoResult: selectVideoResult,
    switchSelectedClip: switchSelectedClip,
    switchSelectedVideoResult: switchSelectedVideoResult
  } = storyClipResultSelectionController;
  function _0x19eb45(_0x379279) {
    if (!_0x379279?.closest?.(".story-page")?.classList.contains("is-current")) {
      return null;
    }
    const text = normalizeText(_0x379279?.dataset?.storyMarqueeSurface);
    if (text === "assets") {
      return {
        enabled: _0x46a1ea.view === "project" && _0x46a1ea.step === 2 && !_0x46a1ea.isBatchGenerating,
        selectedIds: _0x46a1ea.selectedAssetIds,
        commit(_0x4a8513) {
          _0x46a1ea.selectedAssetIds = _0x46a1ea.assetFilter === "library" ? _0x4a8513.filter(_0x17a8cc => {
            const _0x5dea22 = getVisibleStoryAssets(_0x46a1ea).find(_0x2a5455 => normalizeText(_0x2a5455?.id) === normalizeText(_0x17a8cc));
            return normalizeText(_0x5dea22?.mediaKind).toLowerCase() === "image" && normalizeText(_0x5dea22?.sourceUrl || _0x5dea22?.imageUrl);
          }) : _0x4a8513;
          _0x46a1ea.assetSelectionMode = _0x46a1ea.selectedAssetIds.length > 0;
          _0x325d8d();
        }
      };
    }
    if (text === "episodes") {
      return {
        enabled: _0x46a1ea.view === "project" && _0x46a1ea.step === 3 && !getStoryEpisodeBatchControlState(_0x46a1ea).disabled,
        selectedIds: _0x46a1ea.selectedEpisodeIds,
        commit(_0x641ed0) {
          _0x46a1ea.episodeSelectionMode = true;
          _0x46a1ea.selectedEpisodeIds = _0x641ed0;
          _0x325d8d();
        }
      };
    }
    if (text === "clips") {
      const generationState = storyClipProduction.getGenerationState(_0x46a1ea, getSelectedEpisode(_0x46a1ea));
      return {
        enabled: _0x46a1ea.view === "episode" && !generationState.isBatchGenerating,
        selectedIds: _0x46a1ea.selectedClipGenerationIds,
        commit(_0x24d9a6) {
          const set3 = new Set(generationState.generatingClipIds);
          _0x46a1ea.pendingDeleteClipId = "";
          _0x46a1ea.clipSelectionMode = true;
          _0x46a1ea.selectedClipGenerationIds = _0x24d9a6.filter(_0x49c1cd => !set3.has(normalizeText(_0x49c1cd)));
          _0x285a4f();
          _0x36221b();
        }
      };
    }
    return null;
  }
  const storyMarqueeSelectionController = createStoryMarqueeSelectionController({
    root: element,
    documentObject: documentObject,
    windowObject: windowObject,
    getConfig: _0x19eb45,
    onActivate: _0x1149d8
  });
  const _0x23b2fd = ["[data-story-marquee-item]", "button", "a[href]", "input", "textarea", "select", "label", "img", "video", "audio", "canvas", "[contenteditable='true']", "[role='button']", "[role='option']", "[role='menuitem']", "[role='slider']", "[tabindex]"].join(",");
  function _0x4d9c6e(_0x357570) {
    const _0x199a6c = element_1f811e.querySelector(".story-page.is-current");
    const target = _0x357570?.target;
    if (!_0x199a6c?.contains(target) || !target?.closest) {
      return false;
    }
    if (target.closest(_0x23b2fd)) {
      return false;
    }
    if (_0x46a1ea.view === "project" && _0x46a1ea.step === 2 && _0x46a1ea.assetSelectionMode && !_0x46a1ea.isBatchGenerating) {
      _0x46a1ea.assetSelectionMode = false;
      _0x46a1ea.selectedAssetIds = [];
      _0x325d8d();
    } else if (_0x46a1ea.view === "project" && _0x46a1ea.step === 3 && _0x46a1ea.episodeSelectionMode) {
      _0x46a1ea.episodeSelectionMode = false;
      _0x46a1ea.selectedEpisodeIds = [];
      _0x325d8d();
    } else if (_0x46a1ea.view === "episode" && _0x46a1ea.clipSelectionMode) {
      _0x46a1ea.clipSelectionMode = false;
      _0x46a1ea.selectedClipGenerationIds = [];
      _0x36221b();
    } else {
      return false;
    }
    storyMarqueeSelectionController.cancel();
    return true;
  }
  const storyWorkspaceNavigationTransaction = createStoryWorkspaceNavigationTransaction({
    state: _0x46a1ea,
    toolbarEl: _0x1363a3,
    windowObject: windowObject,
    renderAdapter: {
      render: _0x325d8d,
      renderToolbar: _0x3450fa,
      capturePageState: _0x2b902c
    },
    onClipSelected: prepareVideoSettings,
    onCommit: () => schedule({
      uiOnly: true
    }),
    notify: _0x49e2b8
  });
  async function _0x2b8231(_0x368d7e, _0x346969 = {}) {
    return storyWorkspaceNavigationTransaction.navigate({
      ..._0x346969,
      view: "project",
      step: _0x368d7e
    });
  }
  function _0x528815(_0x1275dc) {
    const storyWorkspaceStep = normalizeStoryWorkspaceStep(_0x1275dc);
    if (_0x46a1ea.data?.project?.outlineStatus === "stale" && storyWorkspaceStep > 1) {
      _0x49e2b8("故事蓝图已修改，请先重新运行分集规划。", "warn");
      return;
    }
    if (_0x46a1ea.step === 2 && storyWorkspaceStep === 3) {
      openEpisodeStage();
    } else {
      _0x2b8231(storyWorkspaceStep);
    }
  }
  function _0x3afecb(_0x1c0ef6) {
    return handleWorkspaceStepShortcut(_0x1c0ef6, {
      enabled: _0x2988c5 && !_0x46a1ea.canvasSyncPending && ["project", "episode"].includes(_0x46a1ea.view),
      stepCount: STORY_STEPS.length + (isStoryCollaborationProject(_0x46a1ea.data) ? 1 : 0),
      navigate: _0x256675 => _0x528815(_0x256675 - (isStoryCollaborationProject(_0x46a1ea.data) ? 1 : 0))
    });
  }
  async function _0x3a3838(_0x46e29a, _0x3a506b = "", _0x1a6082 = null) {
    const _0x5277dd = _0x1a6082?.disabled === true;
    _0x1a6082?.classList?.add("is-opening");
    syncStoryAsyncButton(_0x1a6082, true);
    if (_0x1a6082 && "disabled" in _0x1a6082) {
      _0x1a6082.disabled = true;
    }
    try {
      if (hasPendingRuntimeManifestLoad()) {
        await waitForRuntimeManifestLoad({
          timeoutMs: 500
        });
      }
      return storyWorkspaceNavigationTransaction.navigate({
        view: "episode",
        episodeId: _0x46e29a,
        clipId: _0x3a506b
      });
    } finally {
      _0x1a6082?.classList?.remove("is-opening");
      syncStoryAsyncButton(_0x1a6082, false);
      if (_0x1a6082 && "disabled" in _0x1a6082) {
        _0x1a6082.disabled = _0x5277dd;
      }
    }
  }
  function _0x35babf(_0x579e96) {
    const storyModelKind = _0x579e96.dataset.storyModelKind;
    const storyModelOption = _0x579e96.dataset.storyModelOption;
    if (!storyModelKind || !storyModelOption) {
      return;
    }
    _0x46a1ea.models[storyModelKind] = resolveStoryWorkspaceModelId(storyModelKind, storyModelOption);
    schedule();
    _0x325d8d();
  }
  function _0x3c63e9(_0x526bea) {
    return resolveStoryWorkspaceContextMenuItems({
      event: _0x526bea,
      root: element,
      projects: _0x46a1ea.projects,
      state: _0x46a1ea,
      libraryAssets: getVisibleStoryAssets(_0x46a1ea),
      getTabLabel: getStoryAssetTabLabel,
      commands: {
        addLibraryAssets: (_0x3fc99c, _0x1f3c59, _0x11f4d6, _0x5e9098) => _0x3ae2fd(_0x1f3c59, _0x11f4d6, _0x5e9098, _0x3fc99c),
        openProject: _0x3eea2e,
        renameProject(_0x5af5f1) {
          _0x46a1ea.openProjectMenuId = "";
          _0x325d8d();
          focusProjectTitle(_0x5af5f1);
        },
        duplicateProject: duplicateProject,
        collectProject: _0x72bfeb => void collectStoredProject(_0x72bfeb),
        setProjectArchived: setProjectArchived,
        requestDeleteProject(_0x31466d) {
          _0x46a1ea.openProjectMenuId = "";
          _0x46a1ea.pendingDeleteProjectId = _0x31466d;
          _0x325d8d();
        }
      }
    });
  }
  windowObject?.addEventListener?.("keydown", _0x3afecb, true);
  const _0x337499 = bindWorkspaceEntityContextMenu(element, {
    resolveItems: _0x3c63e9,
    beforeOpen() {
      if (!_0x46a1ea.openProjectMenuId) {
        return;
      }
      _0x46a1ea.openProjectMenuId = "";
      _0x325d8d();
    }
  });
  windowObject?.addEventListener?.("pointermove", handleWindowPointerMove, true);
  windowObject?.addEventListener?.("pointerup", handleWindowPointerUp, true);
  windowObject?.addEventListener?.("pointercancel", handleWindowPointerCancel, true);
  element.addEventListener("pointerdown", event_1f3a3c => {
    event_1f3a3c.stopPropagation();
    _0x1149d8();
    if (!event_1f3a3c.target.closest?.("[data-story-clip-video-history-menu]")) {
      _0x2f87a6();
    }
    if (begin(event_1f3a3c)) {
      return;
    }
    storyMarqueeSelectionController.begin(event_1f3a3c);
  });
  element.addEventListener("pointerover", _0x373ecc => {
    const _0x3b716a = _0x373ecc.target.closest?.("[data-story-library-appearance-target]");
    if (_0x3b716a && (!_0x373ecc.relatedTarget || !_0x3b716a.contains(_0x373ecc.relatedTarget))) {
      _0x58a467(_0x3b716a);
    }
    const _0x3b03b9 = _0x373ecc.target.closest?.(".story-clip-card-shell[data-story-video-history=\"true\"]");
    if (_0x3b03b9 && element.contains(_0x3b03b9) && (!_0x373ecc.relatedTarget || !_0x3b03b9.contains(_0x373ecc.relatedTarget))) {
      _0x10b704(_0x3b03b9, _0x373ecc);
    }
    const storyAssetHoverCard = getStoryAssetHoverCard(_0x373ecc.target);
    if (!storyAssetHoverCard || !element.contains(storyAssetHoverCard)) {
      return;
    }
    if (_0x373ecc.relatedTarget && storyAssetHoverCard.contains(_0x373ecc.relatedTarget)) {
      return;
    }
    _0xb2038d(storyAssetHoverCard, _0x373ecc);
  });
  element.addEventListener("focusin", _0x4cea28 => {
    const _0xbeacd = _0x4cea28.target.closest?.("[data-story-library-appearance-target]");
    if (_0xbeacd) {
      _0x58a467(_0xbeacd);
    }
  });
  element.addEventListener("pointermove", _0x496a69 => {
    if (storyMarqueeSelectionController.update(_0x496a69)) {
      return;
    }
    const storyAssetHoverCard = getStoryAssetHoverCard(_0x496a69.target);
    if (!storyAssetHoverCard) {
      if (storyAssetHoverPreviewController.getHoveredAssetId()) {
        _0x1149d8();
      }
      return;
    }
    _0xb2038d(storyAssetHoverCard, _0x496a69);
  });
  element.addEventListener("pointerup", _0x4ca197 => {
    storyMarqueeSelectionController.finish(_0x4ca197);
  });
  element.addEventListener("pointercancel", _0x25632e => {
    storyMarqueeSelectionController.finish(_0x25632e, {
      cancelled: true
    });
  });
  element.addEventListener("lostpointercapture", _0x36c275 => {
    if (finish(_0x36c275, {
      cancelled: true
    })) {
      return;
    }
    storyAssetPromptDragController.cancelSession();
    storyMarqueeSelectionController.finish(_0x36c275, {
      cancelled: true
    });
  });
  element.addEventListener("dragstart", event => {
    const element_be2210 = event.target.closest?.("article[data-story-replication-episode-id]");
    if (element_be2210) {
      if (!event.target.closest?.("[data-story-replication-drag-handle]")) {
        event.preventDefault();
        return;
      }
      _0x485aec = normalizeText(element_be2210.dataset.storyReplicationEpisodeId);
      if (!_0x485aec) {
        event.preventDefault();
        return;
      }
      _0x278b76 = [...(element_be2210.closest("[data-story-replication-grid]")?.querySelectorAll("article[data-story-replication-episode-id]") || [])].map(_0xb89ebb => normalizeText(_0xb89ebb.dataset.storyReplicationEpisodeId));
      event.dataTransfer?.setData?.("application/x-story-replication-episode", _0x485aec);
      if (event.dataTransfer) {
        event.dataTransfer.effectAllowed = "move";
      }
      element_be2210.classList.add("is-reordering");
      element_be2210.closest("[data-story-replication-grid]")?.classList.add("is-reordering");
      return;
    }
    const element_238165 = event.target.closest?.("[data-story-reference-asset]");
    if (element_238165) {
      if (storyAssetPromptDragController.hasSession()) {
        event.preventDefault();
        return;
      }
      const text = normalizeText(element_238165.dataset.storyReferenceAsset);
      const _0x176cc = Math.max(0, Math.trunc(Number(element_238165.dataset.storyReferenceAssetIndex) || 0));
      if (!writeStoryAssetDragData(event.dataTransfer, text, _0x176cc)) {
        return;
      }
      applyStoryAssetNativeDragPreview(event.dataTransfer, element_238165);
      _0x111ca1 = text;
      _0x111978 = _0x176cc;
      element_238165.classList.add("is-story-asset-dragging");
      _0x1149d8();
      return;
    }
    if (event.target.closest?.("[data-story-marquee-item]")) {
      event.preventDefault();
    }
  });
  element.addEventListener("dragend", () => {
    if (_0x485aec) {
      const element_3c0fa8 = element.querySelector("[data-story-replication-grid]");
      if (element_3c0fa8 && _0x278b76.length) {
        const map4 = new Map([...element_3c0fa8.querySelectorAll("article[data-story-replication-episode-id]")].map(_0x1c261b => [normalizeText(_0x1c261b.dataset.storyReplicationEpisodeId), _0x1c261b]));
        _0x278b76.forEach(_0x11c7f2 => {
          const _0x210ea3 = map4.get(_0x11c7f2);
          if (_0x210ea3) {
            element_3c0fa8.appendChild(_0x210ea3);
          }
        });
      }
      element.querySelectorAll(".story-replication-card.is-reordering").forEach(element_5eef29 => element_5eef29.classList.remove("is-reordering"));
      element.querySelector("[data-story-replication-grid]")?.classList.remove("is-reordering");
      _0x485aec = "";
      _0x278b76 = [];
    }
    _0x1db49e();
  });
  element.addEventListener("keydown", event => {
    const element_40d17c = event.target.closest?.("[data-story-replication-drag-handle]");
    if (!element_40d17c || !["ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight"].includes(event.key)) {
      return;
    }
    const element_54cc34 = element_40d17c.closest("article[data-story-replication-episode-id]");
    const text = normalizeText(element_54cc34?.dataset.storyReplicationEpisodeId);
    const index = _0x46a1ea.data.episodes.findIndex(_0x36bb45 => normalizeText(_0x36bb45?.id) === text);
    const _0x247e3b = ["ArrowUp", "ArrowLeft"].includes(event.key) ? -1 : 1;
    const _0x2a0fae = index + _0x247e3b;
    if (index < 0 || _0x2a0fae < 0 || _0x2a0fae >= _0x46a1ea.data.episodes.length) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const _0x3ba063 = _0x46a1ea.data.episodes.map(_0x118619 => _0x118619.id);
    [_0x3ba063[index], _0x3ba063[_0x2a0fae]] = [_0x3ba063[_0x2a0fae], _0x3ba063[index]];
    _0x46a1ea.data.episodes = reorderStoryVideoReplicationEpisodes(_0x46a1ea.data.episodes, _0x3ba063);
    syncStoryVideoReplicationProject(_0x46a1ea.data);
    const element_5108c3 = element_54cc34.closest("[data-story-replication-grid]");
    const _0x5d1be4 = [...(element_5108c3?.querySelectorAll("article[data-story-replication-episode-id]") || [])].find(_0x3b60aa => normalizeText(_0x3b60aa.dataset.storyReplicationEpisodeId) === _0x3ba063[index]);
    if (element_5108c3 && _0x5d1be4) {
      element_5108c3.insertBefore(element_54cc34, _0x247e3b < 0 ? _0x5d1be4 : _0x5d1be4.nextSibling);
      _0x46a1ea.data.episodes.forEach((_0x1db4ce, _0x33a737) => {
        const _0x151412 = [...element_5108c3.querySelectorAll("article[data-story-replication-episode-id]")].find(_0x4d0879 => normalizeText(_0x4d0879.dataset.storyReplicationEpisodeId) === _0x1db4ce.id);
        syncStoryVideoReplicationCardElement(_0x151412, _0x1db4ce, _0x33a737);
      });
      element_54cc34.querySelector("[data-story-replication-drag-handle]")?.focus();
    }
    schedule({
      immediate: true
    });
  });
  element.addEventListener("pointerout", _0x4d5a25 => {
    const _0x58ad9f = _0x4d5a25.target.closest?.(".story-clip-card-shell[data-story-video-history=\"true\"]");
    if (_0x58ad9f && (!_0x4d5a25.relatedTarget || !_0x58ad9f.contains(_0x4d5a25.relatedTarget)) && !_0x4b8bb0?.contains(_0x4d5a25.relatedTarget)) {
      _0x2f87a6({
        delayed: true
      });
    }
    const storyAssetHoverCard = getStoryAssetHoverCard(_0x4d5a25.target);
    if (!storyAssetHoverCard || getStoryAssetHoverCardId(storyAssetHoverCard) !== storyAssetHoverPreviewController.getHoveredAssetId()) {
      return;
    }
    if (_0x4d5a25.relatedTarget && storyAssetHoverCard.contains(_0x4d5a25.relatedTarget)) {
      return;
    }
    _0x1149d8();
  });
  element.addEventListener("dblclick", event => {
    event.stopPropagation();
    const element_190a9f = event.target.closest?.("img.story-asset-preview");
    if (!element_190a9f || !element.contains(element_190a9f)) {
      return;
    }
    const _0x3650f9 = element_190a9f.closest("[data-story-asset-detail-layout]") ? findStoryAsset(_0x46a1ea, _0x46a1ea.selectedAssetId) : null;
    const _0x1a3d64 = _0x3650f9 ? getSelectedAssetAppearance(_0x46a1ea, _0x3650f9) : null;
    const storyAssetAppearanceOriginalUrl = _0x1a3d64 && resolveStoryAssetAppearanceOriginalUrl(_0x1a3d64) || normalizeText(element_190a9f.currentSrc || element_190a9f.getAttribute("src"));
    if (!isUsableImageUrl(storyAssetAppearanceOriginalUrl)) {
      return;
    }
    event.preventDefault();
    openImagePreview(storyAssetAppearanceOriginalUrl, {
      alt: element_190a9f.alt || "素材图片预览"
    });
  });
  element.addEventListener("wheel", event => {
    event.stopPropagation();
    if (_0x44ce09(event)) {
      return;
    }
    if (handleNavigationWheel(event)) {
      return;
    }
    if (scrollStoryClipPromptHistoryWithWheel(event)) {
      return;
    }
    if (scrollStoryClipStripWithWheel(event)) {
      return;
    }
    if (shouldPreserveStoryWorkspaceNestedWheel(event.target)) {
      return;
    }
    const _0x411dfa = element_1f811e.querySelector(".story-page.is-current");
    if (!_0x411dfa) {
      return;
    }
    event.preventDefault();
    _0x411dfa.scrollTop += Number(event.deltaY || 0);
    _0x411dfa.scrollLeft += Number(event.deltaX || 0);
  }, {
    passive: false
  });
  element_1f811e.addEventListener("scroll", _0x191495 => {
    const target = _0x191495.target;
    if (!_0x2988c5 || !target?.matches?.(".story-page.is-current")) {
      return;
    }
    const _0x36ca2c = _0x145d9d || _0x1a3fa3();
    _0x46a1ea.pageScrollPositions = {
      ...(_0x46a1ea.pageScrollPositions || {}),
      [_0x36ca2c]: {
        top: Math.max(0, Number(target.scrollTop) || 0),
        left: Math.max(0, Number(target.scrollLeft) || 0)
      }
    };
    schedule({
      uiOnly: true
    });
  }, true);
  element.addEventListener("keydown", event => {
    const _0x5cb2b2 = event.target.closest?.("[data-story-custom-episode-count-input]");
    if (_0x5cb2b2) {
      if (event.key === "Enter") {
        event.preventDefault();
        event.stopPropagation();
        _0x503bb7(_0x5cb2b2);
      } else if (event.key === "Escape") {
        event.preventDefault();
        event.stopPropagation();
        _0x245a75(_0x5cb2b2, normalizeStoryEpisodeCount(_0x46a1ea.data.project?.planning?.episodeCount));
      }
      return;
    }
    const element_5b2fc3 = event.target.closest?.("[data-story-action=\"toggle-clip-adjustment-mode\"]");
    if (element_5b2fc3 && ["ArrowDown", "ArrowUp"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      const storyAdjustmentKind = element_5b2fc3.closest("[data-story-adjustment-kind]")?.dataset.storyAdjustmentKind || "mode";
      _0x46a1ea[storyAdjustmentKind === "language" ? "clipAdjustmentLanguageOpen" : "clipAdjustmentPromptModeOpen"] = true;
      _0x46a1ea[storyAdjustmentKind === "language" ? "clipAdjustmentPromptModeOpen" : "clipAdjustmentLanguageOpen"] = false;
      _0x18e104({
        kind: storyAdjustmentKind === "language" ? "mode" : "language"
      });
      _0x18e104({
        kind: storyAdjustmentKind,
        focus: "selected"
      });
      return;
    }
    const element_4cfca0 = event.target.closest?.("[data-story-clip-adjustment-mode-option]");
    if (element_4cfca0 && ["ArrowDown", "ArrowUp", "Home", "End"].includes(event.key)) {
      const _0x2c1074 = element_4cfca0.closest("[role=listbox]");
      const _0x56396a = [...(_0x2c1074?.querySelectorAll("[data-story-clip-adjustment-mode-option]") || [])];
      const _0x2e2f97 = Math.max(0, _0x56396a.indexOf(element_4cfca0));
      const _0x53169d = event.key === "Home" ? 0 : event.key === "End" ? _0x56396a.length - 1 : (_0x2e2f97 + (event.key === "ArrowDown" ? 1 : -1) + _0x56396a.length) % _0x56396a.length;
      event.preventDefault();
      event.stopPropagation();
      _0x56396a[_0x53169d]?.focus();
      return;
    }
    if (event.key === "Enter" && event.target.matches?.("[data-story-clip-adjustment-instruction]")) {
      event.preventDefault();
      event.stopPropagation();
      generateCandidate();
      return;
    }
    if (_0x21ef38(event)) {
      return;
    }
    if (_0x3afecb(event)) {
      return;
    }
    if (event.key === "Escape") {
      if (_0x46a1ea.clipPromptHistoryOpen) {
        event.preventDefault();
        event.stopPropagation();
        _0x46a1ea.clipPromptHistoryOpen = false;
        _0x562e1e({
          focus: "trigger"
        });
        return;
      }
      if (_0x46a1ea.clipAdjustmentPromptModeOpen || _0x46a1ea.clipAdjustmentLanguageOpen) {
        event.preventDefault();
        event.stopPropagation();
        const _0x25aa87 = _0x46a1ea.clipAdjustmentLanguageOpen ? "language" : "mode";
        _0x46a1ea.clipAdjustmentPromptModeOpen = _0x46a1ea.clipAdjustmentLanguageOpen = false;
        _0x18e104({
          kind: _0x25aa87,
          focus: "trigger"
        });
        return;
      }
      storyMarqueeSelectionController.cancel();
      _0x1b3da4();
      _0x1c1572();
      _0x2c03e7();
      _0x285a4f();
    }
    const _0x1c2eee = event.target.closest?.("[data-story-appearance-wheel=\"true\"], [data-story-card-appearance-wheel]");
    if (_0x1c2eee && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      _0x3841b3(event.key === "ArrowRight" ? 1 : -1, _0x1c2eee.dataset.storyCardAppearanceWheel || _0x46a1ea.selectedAssetId);
      return;
    }
    const _0x128033 = event.target.closest?.("[data-story-clip-navigation=\"true\"]");
    if (_0x128033 && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      switchSelectedClip(event.key === "ArrowRight" ? 1 : -1);
      return;
    }
    if (storyAssetLayoutResizeController.handleKeyDown(event)) {
      return;
    }
    const _0x1118bb = event.target.closest?.("[data-story-episode-splitter]");
    if (_0x1118bb && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      const _0x3e62f9 = event.key === "ArrowLeft" ? -2 : 2;
      if (_0x1118bb.dataset.storyEpisodeSplitter === "assets") {
        _0x566f3f(_0x46a1ea.episodeAssetPanelRatio + _0x3e62f9, _0x46a1ea.episodeEditorPanelRatio, {
          persist: true
        });
      } else {
        _0x566f3f(_0x46a1ea.episodeAssetPanelRatio, _0x46a1ea.episodeEditorPanelRatio + _0x3e62f9, {
          persist: true
        });
      }
      return;
    }
    if (!_0x2988c5 || _0x46a1ea.view !== "home") {
      return;
    }
    if (!isStoryGenerateShortcut(event)) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    if (_0x46a1ea.homeTab === "collaborate") {
      _0x3e6e62.start();
    } else {
      generateFromHome();
    }
  });
  element.addEventListener("toggle", _0x2d1f39 => {
    const target = _0x2d1f39.target;
    if (!target?.matches?.("details[data-story-outline-section]")) {
      return;
    }
    const storyOutlineSection = target.dataset.storyOutlineSection;
    _0x46a1ea.outlineSectionOpenState = {
      ...(_0x46a1ea.outlineSectionOpenState || {}),
      [storyOutlineSection]: target.open
    };
    schedule({
      uiOnly: true
    });
    if (!target.open) {
      return;
    }
    if (!_0x46a1ea.scriptGenerationFocusMode || !["original", "summary"].includes(storyOutlineSection)) {
      return;
    }
    if (["writing-episode-script", "writing-episode-scripts"].includes(_0x46a1ea.storyPlanningOperation)) {
      return;
    }
    _0x46a1ea.scriptGenerationFocusMode = false;
  }, true);
  element.addEventListener("error", handleWorkspaceAssetLibraryImageError, true);
  element.addEventListener("click", event => {
    if (storyMarqueeSelectionController.consumeClick(event)) {
      return;
    }
    if (_0x4d9c6e(event)) {
      return;
    }
    const _0x332eda = element.querySelector("[data-story-custom-episode-count-input]");
    const text = normalizeText(_0x332eda?.value) || _0x332eda?.closest(".story-episode-count-custom-editor")?.classList.contains("is-selected");
    if (_0x332eda && text && event.target.closest("[data-story-action=\"generate-story\"]") && !_0x503bb7(_0x332eda)) {
      event.preventDefault();
      return;
    }
    if (_0x46a1ea.openProjectMenuId && !event.target.closest("[data-story-project-menu-wrap]")) {
      _0x358f94("");
    }
    if (!event.target.closest("[data-story-project-sort-wrap]")) {
      _0x2ed527();
    }
    if (!event.target.closest(".story-home-param-picker")) {
      _0x1c1572();
    }
    if (!event.target.closest(".story-asset-batch-menu-wrap, [data-story-library-target-menu], [data-story-library-appearance-menu]")) {
      _0x2c03e7();
    }
    if (!event.target.closest(".story-canvas-sync-menu-wrap")) {
      _0x285a4f();
    }
    if (!event.target.closest(".story-character-voice-history-wrap")) {
      _0x36cc45();
    }
    const _0x227d09 = event.target.closest("[data-story-select-script-episode]");
    if (_0x227d09 && (_0x46a1ea.scriptSelectionMode || event.shiftKey === true) && !event.target.closest("[data-story-action]")) {
      event.preventDefault();
      _0x46a1ea.scriptSelectionMode = true;
      _0x2b8472(_0x227d09.dataset.storySelectScriptEpisode);
      return;
    }
    const element_ce73e3 = event.target.closest("[data-story-home-param-trigger]");
    if (element_ce73e3) {
      const element_e82a49 = element_ce73e3.closest(".story-home-param-picker");
      const _0x325dc0 = !element_e82a49.classList.contains("is-open");
      _0x1b3da4();
      _0x1c1572(element_e82a49);
      element_e82a49.classList.toggle("is-open", _0x325dc0);
      element_ce73e3.setAttribute("aria-expanded", String(_0x325dc0));
      return;
    }
    const _0x135ae3 = event.target.closest("[data-story-asset-preset-option]");
    if (_0x135ae3) {
      if (_0x135ae3.dataset.storyAssetPresetKind === "scene") {
        _0x46a1ea.sceneAssetPromptPresetId = getStorySceneAssetPromptPreset(_0x135ae3.dataset.storyAssetPresetOption).id;
      } else {
        _0x46a1ea.assetPromptPresetId = getStoryCharacterAssetPromptPreset(_0x135ae3.dataset.storyAssetPresetOption).id;
      }
      _0x1c1572();
      _0x325d8d();
      return;
    }
    const _0x2e12f5 = event.target.closest("[data-story-aspect-ratio-option]");
    if (_0x2e12f5) {
      _0x285965(_0x2e12f5.dataset.storyAspectRatioOption);
      return;
    }
    const _0x1e65f1 = event.target.closest("[data-story-planning-option]");
    if (_0x1e65f1) {
      _0x4f7f0e(_0x1e65f1.dataset.storyPlanningField, _0x1e65f1.dataset.storyPlanningOption);
      return;
    }
    const _0x5de9c4 = event.target.closest("[data-story-style-option]");
    if (_0x5de9c4) {
      _0x318be6(_0x5de9c4.dataset.storyStyleOption);
      return;
    }
    const element_34cef0 = event.target.closest("[data-story-style-category]");
    if (element_34cef0) {
      const _0x5d7322 = element_34cef0.closest(".story-style-picker");
      _0x5d7322?.querySelectorAll("[data-story-style-category]").forEach(element_3cead9 => {
        const _0x53db53 = element_3cead9 === element_34cef0;
        element_3cead9.classList.toggle("is-active", _0x53db53);
        element_3cead9.setAttribute("aria-selected", String(_0x53db53));
      });
      _0x1b7596(_0x5d7322);
      return;
    }
    const element_4653a0 = event.target.closest("[data-story-style-custom]");
    if (element_4653a0) {
      _0x38e6d9(element_4653a0.closest(".story-style-picker"), true);
      return;
    }
    const element_660bee = event.target.closest("[data-story-style-custom-back]");
    if (element_660bee) {
      _0x38e6d9(element_660bee.closest(".story-style-picker"), false);
      return;
    }
    const element_3ee75a = event.target.closest("[data-story-style-custom-confirm]");
    if (element_3ee75a) {
      _0x5c142d(element_3ee75a.closest(".story-style-picker")?.querySelector("[data-story-style-custom-input]"));
      return;
    }
    const _0x1724c7 = event.target.closest("[data-story-model-option]");
    if (_0x1724c7) {
      _0x35babf(_0x1724c7);
      return;
    }
    const element_4b96d0 = event.target.closest("[data-story-model-trigger]");
    if (element_4b96d0) {
      const element_2fc949 = element_4b96d0.closest(".story-model-picker");
      const _0x12f14d = !element_2fc949.classList.contains("is-open");
      _0x1c1572();
      _0x1b3da4(element_2fc949);
      element_2fc949.classList.toggle("is-open", _0x12f14d);
      element_4b96d0.setAttribute("aria-expanded", String(_0x12f14d));
      if (_0x12f14d) {
        element_2fc949.querySelector("[data-story-model-search-input]")?.focus();
      }
      return;
    }
    const _0x3a4018 = event.target.closest("[data-story-home-tab]");
    if (_0x3a4018) {
      switchTab(_0x3a4018.dataset.storyHomeTab);
      return;
    }
    const _0x515b34 = event.target.closest("[data-story-step]");
    if (_0x515b34) {
      _0x528815(_0x515b34.dataset.storyStep);
      return;
    }
    if (_0x46a1ea.assetLibraryDisclosure?.toggleFromTarget(event.target)) {
      return;
    }
    const _0x3b2a94 = event.target.closest("[data-story-asset-filter]");
    if (_0x3b2a94) {
      const text = normalizeText(_0x3b2a94.dataset.storyAssetFilter);
      const storyAssetTabTransitionDirection = getStoryAssetTabTransitionDirection(_0x46a1ea.assetFilter, text);
      if (storyAssetTabTransitionDirection === "none") {
        return;
      }
      _0x46a1ea.characterVoiceEditor = null;
      _0x46a1ea.characterVoicePanelMotion = "";
      _0x46a1ea.pendingCharacterVoiceAssetId = "";
      _0x46a1ea.assetFilter = text;
      _0x46a1ea.selectedAssetId = "";
      _0x46a1ea.pendingDeleteAssetAppearanceKey = "";
      _0x46a1ea.assetSelectionMode = false;
      _0x46a1ea.selectedAssetIds = [];
      const element_42a7dc = _0x136276()?.querySelector(".story-asset-tabs");
      if (element_42a7dc) {
        element_42a7dc.dataset.activeTab = text;
        element_42a7dc.querySelectorAll("[data-story-asset-filter]").forEach(element_240bca => {
          const _0x34a72e = element_240bca.dataset.storyAssetFilter === text;
          element_240bca.classList.toggle("is-active", _0x34a72e);
          element_240bca.setAttribute("aria-selected", String(_0x34a72e));
          element_240bca.tabIndex = _0x34a72e ? 0 : -1;
        });
      }
      _0x325d8d({
        direction: storyAssetTabTransitionDirection,
        updateToolbar: false,
        transitionScope: "asset-content"
      });
      schedule({
        uiOnly: true
      });
      return;
    }
    const _0xec277d = event.target.closest("[data-story-episode-asset-tab]");
    if (_0xec277d) {
      _0x46a1ea.episodeAssetRailTab = normalizeStoryEpisodeAssetRailTab(_0xec277d.dataset.storyEpisodeAssetTab);
      if (!_0x1d3480()) {
        _0x325d8d();
      }
      schedule({
        uiOnly: true
      });
      return;
    }
    const _0x415aa7 = event.target.closest("[data-story-asset-id]");
    if (_0x415aa7) {
      const storyAssetId = _0x415aa7.dataset.storyAssetId;
      const selectedAssetId = _0x46a1ea.selectedAssetId;
      const _0x705076 = _0x46a1ea.selectedAssetId !== storyAssetId;
      const _0x55574c = Boolean(_0x46a1ea.characterVoiceEditor);
      if (_0x705076) {
        updateStoryAssetPromptFromEditor(_0x46a1ea, _0x136276()?.querySelector?.("[data-story-asset-prompt][contenteditable=\"true\"]"));
        stopPreview();
        _0x46a1ea.characterVoiceEditor = null;
        _0x46a1ea.characterVoicePanelMotion = "";
        _0x46a1ea.pendingCharacterVoiceAssetId = "";
        _0x46a1ea.pendingDeleteAssetAppearanceKey = "";
      }
      _0x46a1ea.selectedAssetId = storyAssetId;
      if (!_0x46a1ea.isBatchGenerating) {
        const _0xf63a98 = _0x46a1ea.assetFilter === "library" ? getVisibleStoryAssets(_0x46a1ea).find(_0x2bad94 => _0x2bad94.id === storyAssetId) : null;
        const _0x14c8a8 = _0x46a1ea.assetFilter !== "library" || Boolean(normalizeText(_0xf63a98?.mediaKind).toLowerCase() === "image" && normalizeText(_0xf63a98?.sourceUrl || _0xf63a98?.imageUrl));
        const workspaceCardMultiSelection = resolveWorkspaceCardMultiSelection({
          selectedIds: _0x46a1ea.selectedAssetIds,
          itemId: storyAssetId,
          activeItemId: selectedAssetId,
          selectionMode: _0x46a1ea.assetSelectionMode,
          shiftKey: event.shiftKey === true,
          enabled: _0x14c8a8
        });
        if (workspaceCardMultiSelection.handled) {
          _0x46a1ea.assetSelectionMode = workspaceCardMultiSelection.selectionMode;
          _0x46a1ea.selectedAssetIds = workspaceCardMultiSelection.selectedIds;
        }
      }
      if (!_0x46a1ea.isBatchGenerating || _0x55574c || _0x705076 && !_0x3c03fa()) {
        _0x325d8d();
      }
      schedule({
        uiOnly: true
      });
      return;
    }
    const _0x523035 = event.target.closest("[data-story-select-episode]");
    if (_0x523035 && (_0x46a1ea.episodeSelectionMode || event.shiftKey === true)) {
      const storySelectEpisode = _0x523035.dataset.storySelectEpisode;
      if (getStoryEpisodeGenerationControlState(_0x46a1ea, storySelectEpisode).disabled) {
        return;
      }
      const workspaceCardMultiSelection = resolveWorkspaceCardMultiSelection({
        selectedIds: _0x46a1ea.selectedEpisodeIds,
        itemId: storySelectEpisode,
        activeItemId: _0x46a1ea.selectedEpisodeId,
        selectionMode: _0x46a1ea.episodeSelectionMode,
        shiftKey: event.shiftKey === true
      });
      if (workspaceCardMultiSelection.handled) {
        _0x46a1ea.episodeSelectionMode = workspaceCardMultiSelection.selectionMode;
        _0x46a1ea.selectedEpisodeIds = workspaceCardMultiSelection.selectedIds;
        _0x325d8d();
      }
      return;
    }
    const _0x239a42 = event.target.closest("[data-story-open-episode]");
    if (_0x239a42) {
      const storyOpenEpisode = _0x239a42.dataset.storyOpenEpisode;
      if (getStoryEpisodeGenerationControlState(_0x46a1ea, storyOpenEpisode).disabled) {
        return;
      }
      _0x3a3838(storyOpenEpisode, "", _0x239a42);
      return;
    }
    const _0x20c08f = event.target.closest("[data-story-insert-after-clip-id]");
    if (_0x20c08f) {
      if (_0x46a1ea.clipSelectionMode) {
        return;
      }
      const selectedEpisode = getSelectedEpisode(_0x46a1ea);
      const _0x27b27b = insertStoryEpisodeClip(selectedEpisode, _0x20c08f.dataset.storyInsertAfterClipId, {
        promptMode: selectedEpisode?.promptMode || _0x46a1ea.data.project?.planning?.promptMode
      });
      const index = _0x46a1ea.data.episodes.findIndex(_0x1e2b74 => _0x1e2b74.id === selectedEpisode?.id);
      if (!_0x27b27b || index < 0) {
        _0x49e2b8("新增片段失败，请刷新后重试。", "error");
        return;
      }
      _0x46a1ea.data.episodes[index] = _0x27b27b.episode;
      resetUi({
        close: true
      });
      _0x46a1ea.selectedClipId = _0x27b27b.clip.id;
      _0x46a1ea.pendingDeleteClipId = "";
      _0x46a1ea.selectedClipGenerationIds = [];
      applyVideoSettings(_0x27b27b.clip);
      schedule({
        immediate: true
      });
      _0x325d8d();
      _0x49e2b8("已新增片段。", "success");
      return;
    }
    const _0x97dec = event.target.closest(".story-clip-card[data-story-clip-id]");
    if (_0x97dec) {
      const storyClipId = _0x97dec.dataset.storyClipId;
      const workspaceCardMultiSelection = resolveWorkspaceCardMultiSelection({
        selectedIds: _0x46a1ea.selectedClipGenerationIds,
        itemId: storyClipId,
        activeItemId: _0x46a1ea.selectedClipId,
        selectionMode: _0x46a1ea.clipSelectionMode,
        shiftKey: event.shiftKey === true
      });
      if (workspaceCardMultiSelection.handled) {
        const generationState = storyClipProduction.getGenerationState(_0x46a1ea, getSelectedEpisode(_0x46a1ea));
        if (generationState.isBatchGenerating || generationState.generatingClipIds.includes(normalizeText(storyClipId))) {
          return;
        }
        _0x46a1ea.pendingDeleteClipId = "";
        _0x46a1ea.clipSelectionMode = workspaceCardMultiSelection.selectionMode;
        _0x46a1ea.selectedClipGenerationIds = workspaceCardMultiSelection.selectedIds;
        _0x285a4f();
        _0x36221b();
      } else {
        const selectedEpisode = getSelectedEpisode(_0x46a1ea);
        const _0x4cddc2 = Array.isArray(selectedEpisode?.clips) ? selectedEpisode.clips : [];
        const index = _0x4cddc2.findIndex(_0x3e283c => _0x3e283c.id === _0x46a1ea.selectedClipId);
        const index2 = _0x4cddc2.findIndex(_0x36716f => _0x36716f.id === storyClipId);
        const _0x45fbac = _0x46a1ea.selectedClipId !== storyClipId;
        const _0x1afdbe = index2 >= 0 && index2 < index ? "previous" : "next";
        _0x46a1ea.pendingDeleteClipId = "";
        if (_0x45fbac) {
          resetUi({
            close: true
          });
        }
        _0x46a1ea.selectedClipId = storyClipId;
        applyVideoSettings(getSelectedClip(_0x46a1ea, selectedEpisode));
        if (_0x45fbac) {
          if (!_0x348dde(_0x1afdbe)) {
            _0x325d8d();
          }
        } else {
          _0x36221b();
        }
        schedule({
          uiOnly: true
        });
      }
      return;
    }
    const element_4e0f56 = event.target.closest("[data-story-clip-prompt-surface] .ref-thumb-delete");
    if (element_4e0f56) {
      const _0x4d5064 = element_4e0f56.closest("[data-slot]");
      if (!_0x4d5064) {
        return;
      }
      updateSelectedInput({
        kind: _0x4d5064.dataset.kind,
        slotId: _0x4d5064.dataset.slot,
        value: null
      });
      return;
    }
    const _0x5dff99 = event.target.closest("[data-story-clip-prompt-surface] .ref-upload-slot[data-slot]");
    if (_0x5dff99) {
      const kind = _0x5dff99.dataset.kind;
      const projectToken = createProjectToken(_0x46a1ea);
      const selectedEpisode = getSelectedEpisode(_0x46a1ea);
      const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
      _0x46a1ea.pendingClipInput = {
        kind: kind,
        slotId: _0x5dff99.dataset.slot
      };
      _0x4c908e = {
        ..._0x46a1ea.pendingClipInput,
        projectToken: projectToken,
        episodeId: selectedEpisode?.id,
        clipId: selectedClip?.id
      };
      _0x3368b0.accept = kind === "image" ? "image/*" : kind === "audio" ? "audio/*" : "video/*";
      _0x3368b0.click();
      return;
    }
    const _0x10a85e = event.target.closest("[data-story-clip-prompt-surface] .prompt-attachment-btn");
    if (_0x10a85e) {
      const selectedEpisode = getSelectedEpisode(_0x46a1ea);
      const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
      const storyClipInputSlotViewModel = buildStoryClipInputSlotViewModel({
        modelId: _0x46a1ea.models.video,
        provider: _0x46a1ea.videoProvider,
        inputs: selectedClip?.inputs
      });
      const _0x2eebe4 = storyClipInputSlotViewModel.groups.filter(_0x5ab3ed => _0x5ab3ed.slots.some(_0x84babc => !_0x84babc.input?.url)).map(_0x341779 => _0x341779.kind);
      if (!_0x2eebe4.length) {
        _0x49e2b8("当前视频模型的入参槽已满。", "warn");
        return;
      }
      const projectToken = createProjectToken(_0x46a1ea);
      _0x46a1ea.pendingClipInput = {
        kind: "",
        slotId: ""
      };
      _0x4c908e = {
        ..._0x46a1ea.pendingClipInput,
        projectToken: projectToken,
        episodeId: selectedEpisode?.id,
        clipId: selectedClip?.id
      };
      _0x3368b0.accept = _0x2eebe4.map(_0x7e4978 => _0x7e4978 + "/*").join(",");
      _0x3368b0.click();
      return;
    }
    const _0x4a9925 = event.target.closest("[data-story-script-mode]");
    if (_0x4a9925) {
      selectScriptMode(getNextStoryScriptMode(_0x46a1ea.scriptMode));
      return;
    }
    const _0x4724dc = event.target.closest("[data-story-asset-batch-mode]");
    if (_0x4724dc) {
      _0x2c03e7();
      generate(_0x4724dc.dataset.storyAssetBatchMode);
      return;
    }
    const _0xe82f45 = event.target.closest("[data-story-library-target-asset-id]");
    if (_0xe82f45) {
      _0x3ae2fd(_0xe82f45.dataset.storyLibraryTargetAssetId, _0xe82f45.dataset.storyLibraryTargetAppearanceId, _0xe82f45.dataset.storyLibraryTargetCreateAppearance === "true");
      return;
    }
    const _0x5400c2 = event.target.closest("[data-story-library-appearance-target]");
    if (_0x5400c2) {
      _0x58a467(_0x5400c2);
      return;
    }
    const _0x24fc39 = event.target.closest("[data-story-library-target-kind]");
    if (_0x24fc39) {
      _0x52458f(_0x24fc39);
      return;
    }
    const _0x563bf4 = event.target.closest("[data-story-character-voice-history-play]");
    if (_0x563bf4) {
      playHistory(_0x46a1ea.characterVoiceEditor?.assetId, _0x563bf4.dataset.storyCharacterVoiceHistoryPlay);
      return;
    }
    const _0x1d816e = event.target.closest("[data-story-character-voice-history-restore]");
    if (_0x1d816e) {
      restoreHistory(_0x46a1ea.characterVoiceEditor?.assetId, _0x1d816e.dataset.storyCharacterVoiceHistoryRestore);
      return;
    }
    const _0x108bed = event.target.closest("[data-story-open-project]");
    if (_0x108bed && !event.target.closest("[data-story-action]")) {
      if (event.target.closest("[data-story-project-title]")) {
        return;
      }
      _0x3eea2e(_0x108bed.dataset.storyOpenProject);
      return;
    }
    const element_923d8 = event.target.closest("[data-story-action]");
    const storyAction = element_923d8?.dataset.storyAction;
    if (!storyAction) {
      return;
    }
    const revision = coordinator.getRevision();
    if (["request-inline-regeneration", "confirm-inline-regeneration", "cancel-inline-regeneration", "request-delete-asset-appearance", "confirm-delete-asset-appearance", "cancel-delete-asset-appearance"].includes(storyAction)) {
      event.preventDefault();
      event.stopPropagation();
    }
    if (storyAction === "toggle-clip-adjustment") {
      _0x46a1ea.clipAdjustmentOpen = !_0x46a1ea.clipAdjustmentOpen;
      _0x46a1ea.clipAdjustmentPromptModeOpen = false;
      _0x46a1ea.clipAdjustmentLanguageOpen = false;
      _0x46a1ea.clipAdjustmentLanguage = "";
      _0x46a1ea.clipPromptHistoryOpen = false;
      _0x562e1e();
      if (_0x46a1ea.clipAdjustmentOpen) {
        const selectedEpisode = getSelectedEpisode(_0x46a1ea);
        const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
        _0x46a1ea.clipAdjustmentPromptMode = "";
      }
      _0x3b0a58();
      if (_0x46a1ea.clipAdjustmentOpen) {
        element.querySelector("[data-story-clip-adjustment-instruction]")?.focus();
      }
    } else if (storyAction === "toggle-clip-prompt-history") {
      _0x46a1ea.clipPromptHistoryOpen = !_0x46a1ea.clipPromptHistoryOpen;
      const _0x503d4f = _0x46a1ea.clipAdjustmentOpen === true;
      _0x46a1ea.clipAdjustmentOpen = false;
      _0x46a1ea.clipAdjustmentPromptModeOpen = false;
      if (_0x503d4f) {
        _0x3b0a58();
      }
      _0x562e1e({
        focus: _0x46a1ea.clipPromptHistoryOpen ? "first" : "trigger"
      });
    } else if (storyAction === "restore-clip-prompt-history") {
      restorePromptHistory(element_923d8.dataset.storyClipPromptHistoryId);
    } else if (storyAction === "toggle-clip-adjustment-mode") {
      const storyAdjustmentKind = element_923d8.closest("[data-story-adjustment-kind]")?.dataset.storyAdjustmentKind || "mode";
      const _0xf868de = storyAdjustmentKind === "language" ? "clipAdjustmentLanguageOpen" : "clipAdjustmentPromptModeOpen";
      _0x46a1ea[_0xf868de] = !_0x46a1ea[_0xf868de];
      _0x46a1ea[storyAdjustmentKind === "language" ? "clipAdjustmentPromptModeOpen" : "clipAdjustmentLanguageOpen"] = false;
      _0x18e104({
        kind: storyAdjustmentKind === "language" ? "mode" : "language"
      });
      _0x18e104({
        kind: storyAdjustmentKind,
        focus: _0x46a1ea[_0xf868de] ? "selected" : "trigger"
      });
    } else if (storyAction === "select-clip-adjustment-mode") {
      const storyAdjustmentKind = element_923d8.closest("[data-story-adjustment-kind]")?.dataset.storyAdjustmentKind || "mode";
      _0x46a1ea[storyAdjustmentKind === "language" ? "clipAdjustmentLanguage" : "clipAdjustmentPromptMode"] = storyAdjustmentKind === "language" ? normalizeStoryPromptLanguage(element_923d8.dataset.storyClipAdjustmentModeOption) : normalizeStoryPromptMode(element_923d8.dataset.storyClipAdjustmentModeOption, {
        allowDeveloperModes: true
      });
      _0x46a1ea.clipAdjustmentPromptModeOpen = false;
      _0x46a1ea.clipAdjustmentLanguageOpen = false;
      _0x18e104({
        kind: storyAdjustmentKind,
        focus: "instruction",
        updateSelection: true
      });
    } else if (storyAction === "generate-clip-adjustment") {
      generateCandidate();
    } else if (storyAction === "regenerate-clip-adjustment") {
      regenerateSelected();
    } else if (storyAction === "use-ai-clip-prompt") {
      applySelected();
    } else if (storyAction === "keep-current-clip-prompt") {
      discardSelected();
    } else if (storyAction === "choose-script" || storyAction === "choose-rewrite-script") {
      _0x222ec0?.click();
    } else if (storyAction === "remove-rewrite-script") {
      clearStoryHomeReferenceScript(_0x46a1ea);
      schedule({
        immediate: true
      });
      _0x325d8d();
      element.querySelector("[data-story-idea-input]")?.focus();
    } else if (storyAction === "choose-replication-videos") {
      _0xf91527 = "";
      _0x49803d?.click();
    } else if (storyAction === "reupload-replication-video") {
      const text = normalizeText(element_923d8.dataset.storyReplicationEpisodeId);
      const storyReplicationEpisode = findStoryReplicationEpisode(_0x46a1ea.data, text);
      const text2 = normalizeText(_0x46a1ea.data?.project?.id);
      if (storyReplicationEpisode && _0x46a1ea.data?.project?.sourceMode === "video-replication" && storyReplicationEpisode.replication?.status === "failed" && !normalizeText(storyReplicationEpisode.sourceVideo?.videoRef)) {
        if (map.has(text2)) {
          _0x49e2b8("请等待当前视频解析完成后再重新上传。", "info");
        } else {
          _0xf91527 = text;
          _0x49803d?.click();
        }
      }
    } else if (storyAction === "remove-replication-video") {
      const _0x46bece = Math.trunc(Number(element_923d8.dataset.storyReplicationFileIndex));
      if (_0x46bece >= 0 && _0x46bece < _0x46a1ea.replicationSourceFiles.length) {
        revokeSourcePreviewUrl(_0x46a1ea.replicationSourcePreviewUrls[_0x46bece]);
        _0x46a1ea.replicationSourceFiles = _0x46a1ea.replicationSourceFiles.filter((_0x1efd04, _0x572687) => _0x572687 !== _0x46bece);
        _0x46a1ea.replicationSourcePreviewUrls = _0x46a1ea.replicationSourcePreviewUrls.filter((_0x2dbbba, _0x4bec78) => _0x4bec78 !== _0x46bece);
        const _0x3981fd = element_1f811e.querySelector(".story-page.is-current .story-home-composer-body");
        if (_0x3981fd) {
          syncStoryReplicationHomeSources(_0x3981fd, _0x46a1ea);
        }
        syncGenerateState();
      }
    } else if (storyAction === "paste-script") {
      _0x46a1ea.uploadInputMode = "paste";
      _0x46a1ea.scriptFileName = normalizeText(_0x46a1ea.scriptText) ? "粘贴文本" : "";
      _0x325d8d();
      element.querySelector("[data-story-paste-input]")?.focus();
    } else if (storyAction === "debug-story-summary" || storyAction === "debug-story-home") {
      if (windowObject?.DEV_MODE !== true) {
        return;
      }
      openDebugRequestWindow({
        documentObject: documentObject,
        windowObject: windowObject,
        title: "剧本摘要请求调试",
        prepare: async () => {
          const _0x2e47ab = await captureStoryRequestPayload(_0x46cf3e => storySummaryGenerationWorkspaceController.preview({
            home: storyAction === "debug-story-home",
            captureRequest: _0x46cf3e
          }));
          return {
            tabs: buildStoryRequestDebugPreviewModel(_0x2e47ab).tabs
          };
        }
      });
      return;
    } else if (storyAction === "generate-story") {
      generateFromHome();
    } else if (storyAction === "preview-replication-video") {
      const storyReplicationEpisode = findStoryReplicationEpisode(_0x46a1ea.data, element_923d8.dataset.storyReplicationEpisodeId);
      const text = normalizeText(storyReplicationEpisode?.sourceVideo?.videoRef);
      if (text) {
        openVideoPreview(text, {
          ariaLabel: (normalizeText(storyReplicationEpisode?.title) || "原视频") + "预览",
          loop: false
        });
      }
    } else if (storyAction === "retry-replication-analysis") {
      retryFailedAnalysis();
    } else if (storyAction === "localize-replication-assets") {
      extractProjectAssets({
        advance: true
      });
    } else if (storyAction === "request-inline-regeneration") {
      if (_0x46a1ea.storyPlanningOperation || _0x46a1ea.isGeneratingStory) {
        return;
      }
      const text = normalizeText(element_923d8.dataset.storyRegenerationTarget);
      if (_0x46a1ea.data?.project?.outlineStatus === "stale" && text.startsWith("episode-script:")) {
        _0x49e2b8("故事蓝图已修改，请先重新运行分集规划。", "warn");
        return;
      }
      _0x46a1ea.pendingRegenerationTarget = text;
      _0x325d8d();
    } else if (storyAction === "cancel-inline-regeneration") {
      _0x46a1ea.pendingRegenerationTarget = "";
      _0x325d8d();
    } else if (storyAction === "confirm-inline-regeneration") {
      const text = normalizeText(element_923d8.dataset.storyRegenerationTarget);
      if (!text || text !== _0x46a1ea.pendingRegenerationTarget) {
        return;
      }
      _0x46a1ea.pendingRegenerationTarget = "";
      if (text === "summary") {
        regenerateSummary();
      } else if (text === "episode-outlines") {
        _0x2eae7b({
          advance: false,
          confirmRegeneration: false
        });
      } else if (text.startsWith("episode-script:")) {
        _0x43f9b8(element_923d8.dataset.storyEpisodeId);
      }
    } else if (storyAction === "debug-episode-outline-request") {
      if (!isStoryEpisodeExperimentalSplitAvailable(windowObject)) {
        return;
      }
      _0x4c50e1();
    } else if (storyAction === "debug-episode-script-request") {
      if (!isStoryEpisodeExperimentalSplitAvailable(windowObject)) {
        return;
      }
      _0x193fa2();
    } else if (storyAction === "debug-asset-extraction-request") {
      if (windowObject?.DEV_MODE !== true) {
        return;
      }
      openStoryRequestDebugPreview({
        documentObject: documentObject,
        windowObject: windowObject,
        title: "素材提取请求调试",
        preparePayload: () => captureStoryRequestPayload(_0x579549 => storyAssetExtractionWorkspaceController.preview(_0x579549)),
        subtitle: "预览当前提取链路的首个请求，不运行本地模型或发送 API。"
      });
      return;
    } else if (storyAction === "debug-asset-extraction-experimental-request") {
      if (!isStoryAssetExperimentalExtractionAvailable(windowObject)) {
        return;
      }
      _0x48ed5a();
    } else if (storyAction === "plan-episode-outlines") {
      _0x2eae7b({
        advance: false,
        confirmRegeneration: true
      });
    } else if (storyAction === "generate-episode-script") {
      _0x32896f(element_923d8.dataset.storyEpisodeId);
    } else if (storyAction === "generate-next-episode-script") {
      const nextStoryEpisodeScriptIndex = getNextStoryEpisodeScriptIndex(_0x46a1ea.data.episodes);
      const _0x1ebfe4 = _0x46a1ea.data.episodes[nextStoryEpisodeScriptIndex];
      if (_0x1ebfe4) {
        _0x32896f(_0x1ebfe4.id);
      }
    } else if (storyAction === "continue-to-assets") {
      continueToProjectAssets();
    } else if (storyAction === "generate-episode-scripts-batch") {
      _0x2338f9({
        selectedOnly: element_923d8.dataset.storyScriptBatchScope === "selected"
      });
    } else if (storyAction === "cancel-episode-scripts-batch") {
      _0x3f794e();
    } else if (storyAction === "toggle-script-selection") {
      _0x46a1ea.scriptSelectionMode = true;
      _0x46a1ea.selectedScriptEpisodeIds = [];
      _0x325d8d();
    } else if (storyAction === "cancel-script-selection") {
      _0x46a1ea.scriptSelectionMode = false;
      _0x46a1ea.selectedScriptEpisodeIds = [];
      _0x325d8d();
    } else if (storyAction === "select-all-script-episodes") {
      _0x46a1ea.selectedScriptEpisodeIds = getStoryEpisodeScriptBatchTargets(_0x46a1ea.data.episodes, []).map(_0x44c1dd => _0x44c1dd.id);
      _0x325d8d();
    } else if (storyAction === "select-script-episode") {
      event.preventDefault();
      _0x2b8472(element_923d8.dataset.storyEpisodeId);
    } else if (storyAction === "toggle-project-sort-menu") {
      event.preventDefault();
      event.stopPropagation();
      const _0x26a330 = element_923d8.closest("[data-story-project-sort-wrap]");
      const _0x444511 = !_0x26a330?.classList.contains("is-open");
      _0x358f94("");
      _0x1c1572();
      if (_0x444511) {
        _0x2b965c(_0x26a330, element_923d8);
      } else {
        _0x2ed527();
      }
    } else if (storyAction === "select-project-sort") {
      event.preventDefault();
      event.stopPropagation();
      _0x46a1ea.projectSortOrder = normalizeStoryProjectSortOrder(element_923d8.dataset.storyProjectSortOption);
      _0x358f94("");
      _0x2ed527();
      _0x325d8d({
        capturePageState: false
      });
    } else if (storyAction === "toggle-project-menu") {
      event.preventDefault();
      event.stopPropagation();
      const text = normalizeText(element_923d8.dataset.storyProjectId);
      _0x46a1ea.pendingDeleteProjectId = "";
      const _0x4e6c18 = _0x46a1ea.openProjectMenuId !== text;
      _0x2ed527();
      _0x358f94(_0x4e6c18 ? text : "");
    } else if (storyAction === "rename-project") {
      const text = normalizeText(element_923d8.dataset.storyProjectId);
      _0x46a1ea.openProjectMenuId = "";
      _0x325d8d();
      focusProjectTitle(text);
    } else if (storyAction === "duplicate-project") {
      duplicateProject(element_923d8.dataset.storyProjectId);
    } else if (storyAction === "collect-project") {
      collectStoredProject(element_923d8.dataset.storyProjectId);
    } else if (storyAction === "import-project") {
      importProjectPackage();
    } else if (storyAction === "archive-project") {
      setProjectArchived(element_923d8.dataset.storyProjectId, true);
    } else if (storyAction === "unarchive-project") {
      setProjectArchived(element_923d8.dataset.storyProjectId, false);
    } else if (storyAction === "toggle-archived-projects") {
      _0x46a1ea.showArchivedProjects = !_0x46a1ea.showArchivedProjects;
      _0x46a1ea.openProjectMenuId = "";
      _0x46a1ea.pendingDeleteProjectId = "";
      _0x325d8d();
    } else if (storyAction === "request-delete-project") {
      _0x46a1ea.openProjectMenuId = "";
      _0x46a1ea.pendingDeleteProjectId = normalizeText(element_923d8.dataset.storyProjectId);
      _0x325d8d();
    } else if (storyAction === "cancel-delete-project") {
      _0x46a1ea.pendingDeleteProjectId = "";
      _0x325d8d();
    } else if (storyAction === "confirm-delete-project") {
      deleteProject(element_923d8.dataset.storyProjectId);
    } else if (storyAction === "delete-clip-frame") {
      event.preventDefault();
      event.stopPropagation();
      _0x3e4f00(element_923d8.dataset.storyClipFrameId);
    } else if (storyAction === "request-delete-clip") {
      if (_0x46a1ea.clipSelectionMode) {
        return;
      }
      if (storyClipProduction.getGenerationState(_0x46a1ea, getSelectedEpisode(_0x46a1ea)).busy) {
        _0x49e2b8("请等待当前视频生成任务完成。", "info");
        return;
      }
      _0x46a1ea.pendingDeleteClipId = normalizeText(element_923d8.dataset.storyClipDeleteId);
      _0x325d8d();
    } else if (storyAction === "cancel-delete-clip") {
      _0x46a1ea.pendingDeleteClipId = "";
      _0x325d8d();
    } else if (storyAction === "confirm-delete-clip") {
      if (storyClipProduction.getGenerationState(_0x46a1ea, getSelectedEpisode(_0x46a1ea)).busy) {
        _0x46a1ea.pendingDeleteClipId = "";
        _0x325d8d();
        _0x49e2b8("请等待当前视频生成任务完成。", "info");
        return;
      }
      _0x27e3d7(element_923d8.dataset.storyClipDeleteId);
    } else if (storyAction === "extract-assets") {
      extractProjectAssets({
        advance: true
      });
    } else if (storyAction === "extract-assets-experimental") {
      if (!isStoryAssetExperimentalExtractionAvailable(windowObject)) {
        return;
      }
      extractProjectAssets({
        advance: true,
        experimental: true
      });
    } else if (storyAction === "plan-episodes") {
      _0x2eae7b({
        advance: true
      });
    } else if (storyAction === "open-episode-stage") {
      openEpisodeStage({
        confirmMissingImages: true
      });
    } else if (storyAction === "toggle-experimental-split-mode") {
      const storyEpisodeBatchControlState = getStoryEpisodeBatchControlState(_0x46a1ea);
      if (storyEpisodeBatchControlState.disabled || Array.isArray(_0x46a1ea.splittingEpisodeIds) && _0x46a1ea.splittingEpisodeIds.length > 0) {
        return;
      }
      _0x46a1ea.experimentalSplitMode = !shouldUseStoryEpisodeExperimentalSplit(_0x46a1ea);
      schedule();
      _0x325d8d();
    } else if (storyAction === "toggle-episode-selection") {
      _0x46a1ea.episodeSelectionMode = true;
      _0x46a1ea.selectedEpisodeIds = [];
      _0x325d8d();
    } else if (storyAction === "cancel-episode-selection") {
      storyMarqueeSelectionController.cancel();
      _0x46a1ea.episodeSelectionMode = false;
      _0x46a1ea.selectedEpisodeIds = [];
      _0x325d8d();
    } else if (storyAction === "toggle-all-episodes") {
      _0x46a1ea.selectedEpisodeIds = toggleStoryEpisodeSelectAll(getStoryVideoEpisodes(_0x46a1ea.data.episodes), _0x46a1ea.selectedEpisodeIds);
      _0x325d8d();
    } else if (storyAction === "split-selected-episodes") {
      splitBatch({
        selectionMode: true
      });
    } else if (storyAction === "split-all-episodes") {
      splitBatch({
        selectionMode: false
      });
    } else if (storyAction === "cancel-episode-split-batch") {
      cancelBatch();
    } else if (storyAction === "split-episode") {
      splitEpisode2(element_923d8.dataset.storyEpisodeId, {
        openAfter: false
      });
    } else if (storyAction === "experimental-split-episode") {
      if (!isStoryEpisodeExperimentalSplitAvailable(windowObject)) {
        return;
      }
      splitEpisodeExperimental2(element_923d8.dataset.storyEpisodeId);
    } else if (storyAction === "debug-episode-split-request") {
      _0x23c461(element_923d8.dataset.storyEpisodeId, shouldUseStoryEpisodeExperimentalSplit(_0x46a1ea));
      return;
    } else if (storyAction === "debug-experimental-split-request") {
      if (!isStoryEpisodeExperimentalSplitAvailable(windowObject)) {
        return;
      }
      _0x23c461(element_923d8.dataset.storyEpisodeId);
    } else if (storyAction === "regenerate-episode") {
      splitEpisode2(element_923d8.dataset.storyEpisodeId, {
        openAfter: false
      });
    } else if (storyAction === "repair-episode-split-draft") {
      recoverDraft(element_923d8.dataset.storyEpisodeId);
    } else if (storyAction === "new-story") {
      resetCreationState();
      _0x325d8d();
      element.querySelector("[data-story-idea-input]")?.focus();
    } else if (storyAction === "back-home") {
      schedule({
        immediate: true
      });
      _0x46a1ea.view = "home";
      _0x325d8d({
        direction: "backward"
      });
    } else if (storyAction === "previous-step") {
      _0x2b8231(_0x46a1ea.step - 1);
    } else if (storyAction === "finish-story-workbench") {
      _0x46a1ea.view = "home";
      schedule({
        immediate: true
      });
      _0x325d8d({
        direction: "backward"
      });
      _0x49e2b8("剧本工作室已保存。", "success");
    } else if (storyAction === "request-delete-asset-appearance") {
      if (element_923d8.dataset.storyCardAppearanceId) {
        _0x46a1ea.selectedAssetId = element_923d8.dataset.storyCardAppearanceId;
      }
      const storyAsset = findStoryAsset(_0x46a1ea, _0x46a1ea.selectedAssetId);
      const _0x563bfc = storyAsset ? getSelectedAssetAppearance(_0x46a1ea, storyAsset) : null;
      const storyAssetAppearanceActionKey = getStoryAssetAppearanceActionKey(storyAsset, _0x563bfc);
      if (!storyAsset || !_0x563bfc || !storyAssetAppearanceActionKey) {
        return;
      }
      if (!isStoryAddedAssetAppearance(_0x563bfc) || getStoryAssetAppearances(storyAsset).length <= 1) {
        _0x49e2b8("剧本识别出的原始形象不能删除。", "warn");
        return;
      }
      if (isStoryAssetAppearanceLoading(_0x46a1ea, storyAsset.id, _0x563bfc.id) || normalizeText(_0x46a1ea.exportingAssetAppearanceKey) === storyAssetAppearanceActionKey) {
        _0x49e2b8("请等待当前形象任务完成。", "info");
        return;
      }
      _0x46a1ea.pendingDeleteAssetAppearanceKey = storyAssetAppearanceActionKey;
      _0x325d8d();
    } else if (storyAction === "cancel-delete-asset-appearance") {
      _0x46a1ea.pendingDeleteAssetAppearanceKey = "";
      _0x325d8d();
    } else if (storyAction === "confirm-delete-asset-appearance") {
      const storyAsset = findStoryAsset(_0x46a1ea, _0x46a1ea.selectedAssetId);
      const _0x4d3fcf = storyAsset ? getSelectedAssetAppearance(_0x46a1ea, storyAsset) : null;
      const storyAssetAppearanceActionKey = getStoryAssetAppearanceActionKey(storyAsset, _0x4d3fcf);
      if (!storyAsset || !_0x4d3fcf || !storyAssetAppearanceActionKey || storyAssetAppearanceActionKey !== normalizeText(_0x46a1ea.pendingDeleteAssetAppearanceKey)) {
        return;
      }
      if (isStoryAssetAppearanceLoading(_0x46a1ea, storyAsset.id, _0x4d3fcf.id) || normalizeText(_0x46a1ea.exportingAssetAppearanceKey) === storyAssetAppearanceActionKey) {
        _0x46a1ea.pendingDeleteAssetAppearanceKey = "";
        _0x325d8d();
        _0x49e2b8("请等待当前形象任务完成。", "info");
        return;
      }
      const _0x14117f = removeStoryAddedAssetAppearance(storyAsset, _0x4d3fcf.id);
      _0x46a1ea.pendingDeleteAssetAppearanceKey = "";
      if (!_0x14117f.removed) {
        _0x325d8d();
        _0x49e2b8("剧本识别出的原始形象不能删除。", "warn");
        return;
      }
      _0x46a1ea.assetAppearanceIndexes = {
        ..._0x46a1ea.assetAppearanceIndexes,
        [storyAsset.id]: _0x14117f.nextIndex
      };
      schedule({
        immediate: true
      });
      _0x325d8d();
      _0x49e2b8("追加形象已删除，原始形象仍保留。", "success");
    } else if (storyAction === "upload-asset") {
      _0x46a1ea.pendingAssetUploadId = _0x46a1ea.selectedAssetId;
      const storyAsset = findStoryAsset(_0x46a1ea, _0x46a1ea.selectedAssetId);
      _0x46a1ea.pendingAssetAppearanceId = getSelectedAssetAppearance(_0x46a1ea, storyAsset)?.id || "";
      _0x1d089a = {
        projectToken: createProjectToken(_0x46a1ea),
        assetId: _0x46a1ea.pendingAssetUploadId,
        appearanceId: _0x46a1ea.pendingAssetAppearanceId
      };
      _0x5f4c78?.click();
    } else if (storyAction === "upload-asset-reference") {
      const storyAsset = findStoryAsset(_0x46a1ea, _0x46a1ea.selectedAssetId);
      const _0x551327 = storyAsset ? getSelectedAssetAppearance(_0x46a1ea, storyAsset) : null;
      if (!storyAsset || !_0x551327 || !isStoryAssetBaseAppearance(storyAsset, _0x551327)) {
        _0x49e2b8("只有基础形象可以上传风格参考。", "warn");
      } else if (isStoryAssetAppearanceLoading(_0x46a1ea, storyAsset.id, _0x551327.id)) {
        _0x49e2b8("请等待当前生成或上传任务完成。", "info");
      } else {
        _0x2e3181 = {
          projectToken: createProjectToken(_0x46a1ea),
          assetId: storyAsset.id,
          appearanceId: _0x551327.id
        };
        _0x3e617c?.click();
      }
    } else if (storyAction === "remove-asset-reference") {
      const storyAsset = findStoryAsset(_0x46a1ea, _0x46a1ea.selectedAssetId);
      const _0x3c76b2 = storyAsset ? getSelectedAssetAppearance(_0x46a1ea, storyAsset) : null;
      if (storyAsset && _0x3c76b2 && !isStoryAssetAppearanceLoading(_0x46a1ea, storyAsset.id, _0x3c76b2.id) && clearStoryAssetAppearanceReferenceImage(_0x3c76b2)) {
        _0x44d78e(storyAsset.id);
        _0x3c03fa();
        schedule({
          immediate: true
        });
        _0x49e2b8("风格参考已删除。", "success");
      }
    } else if (storyAction === "play-character-voice") {
      playPreview(element_923d8.dataset.storyVoiceAssetId || _0x46a1ea.selectedAssetId);
    } else if (storyAction === "open-character-voice") {
      openEditor(_0x46a1ea.selectedAssetId);
    } else if (storyAction === "close-character-voice") {
      closeEditor();
    } else if (storyAction === "upload-character-voice") {
      _0x46a1ea.pendingCharacterVoiceAssetId = _0x46a1ea.characterVoiceEditor?.assetId || "";
      _0x49e1b2 = {
        projectToken: createProjectToken(_0x46a1ea),
        assetId: _0x46a1ea.pendingCharacterVoiceAssetId,
        editor: _0x46a1ea.characterVoiceEditor
      };
      _0x21ef4b?.click();
    } else if (storyAction === "remove-character-voice") {
      const storyAsset = findStoryAsset(_0x46a1ea, _0x46a1ea.characterVoiceEditor?.assetId);
      if (storyAsset) {
        stopPreview();
        clearStoryCharacterVoiceReference(storyAsset);
        schedule({
          immediate: true
        });
        _0x325d8d();
        _0x49e2b8("已移除角色声音参考。", "success");
      }
    } else if (storyAction === "toggle-character-voice-history") {
      const _0x4501b2 = element_923d8.closest(".story-character-voice-history-wrap");
      const _0x3437c6 = _0x4501b2?.querySelector(".story-character-voice-history-panel");
      const _0x34e60c = !_0x4501b2?.classList.contains("is-open");
      _0x36cc45(_0x4501b2);
      _0x4501b2?.classList.toggle("is-open", _0x34e60c);
      element_923d8.setAttribute("aria-expanded", String(_0x34e60c));
      _0x3437c6?.setAttribute("aria-hidden", String(!_0x34e60c));
    } else if (storyAction === "generate-character-voice") {
      generateSelected();
    } else if (storyAction === "download-asset-image") {
      _0xd62ad3(element_923d8);
    } else if (storyAction === "add-asset-appearance-to-library") {
      _0x16077c();
    } else if (storyAction === "previous-appearance") {
      _0x3841b3(-1, element_923d8.dataset.storyCardAppearanceId || _0x46a1ea.selectedAssetId);
    } else if (storyAction === "next-appearance") {
      _0x3841b3(1, element_923d8.dataset.storyCardAppearanceId || _0x46a1ea.selectedAssetId);
    } else if (storyAction === "previous-clip") {
      switchSelectedClip(-1);
    } else if (storyAction === "next-clip") {
      switchSelectedClip(1);
    } else if (storyAction === "previous-video-result") {
      switchSelectedVideoResult(-1);
    } else if (storyAction === "next-video-result") {
      switchSelectedVideoResult(1);
    } else if (storyAction === "select-video-result") {
      selectVideoResult(element_923d8.dataset.storyClipId, element_923d8.dataset.storyVideoResultIndex);
    } else if (storyAction === "delete-video-result") {
      deleteVideoResult(element_923d8.dataset.storyClipId, element_923d8.dataset.storyVideoResultIndex);
    } else if (storyAction === "capture-video-frame") {
      captureSelected(element_923d8);
    } else if (storyAction === "trim-video") {
      trimSelected(element_923d8);
    } else if (storyAction === "set-base-appearance") {
      const storyAsset = findStoryAsset(_0x46a1ea, _0x46a1ea.selectedAssetId);
      const _0xbf1519 = storyAsset ? getSelectedAssetAppearance(_0x46a1ea, storyAsset) : null;
      if (storyAsset && isStoryAssetCardLoading(_0x46a1ea, storyAsset.id)) {
        _0x49e2b8("请等待当前生成任务完成。", "info");
      } else if (!storyAsset || !_0xbf1519) {
        _0x49e2b8("当前形象不可用。", "warn");
      } else if (setStoryAssetBaseAppearance(storyAsset, _0xbf1519.id)) {
        _0x44d78e(storyAsset.id);
        _0x3c03fa();
        schedule({
          immediate: true
        });
        _0x49e2b8("已设为基础形象；生成后会作为其他形象的参考。", "success");
      }
    } else if (storyAction === "toggle-asset-selection") {
      _0x46a1ea.assetSelectionMode = true;
      _0x46a1ea.selectedAssetIds = [];
      _0x325d8d();
    } else if (storyAction === "cancel-asset-selection") {
      storyMarqueeSelectionController.cancel();
      _0x46a1ea.assetSelectionMode = false;
      _0x46a1ea.selectedAssetIds = [];
      _0x325d8d();
    } else if (storyAction === "toggle-all-assets") {
      const visibleStoryAssets = getVisibleStoryAssets(_0x46a1ea);
      _0x46a1ea.selectedAssetIds = toggleStoryAssetSelectAll(_0x46a1ea.assetFilter === "library" ? visibleStoryAssets.filter(_0x2dbda4 => normalizeText(_0x2dbda4?.mediaKind).toLowerCase() === "image" && normalizeText(_0x2dbda4?.sourceUrl || _0x2dbda4?.imageUrl)) : visibleStoryAssets, _0x46a1ea.selectedAssetIds);
      _0x325d8d();
    } else if (storyAction === "add-library-assets-to-project") {
      const _0x4478d5 = element_923d8.closest(".story-asset-batch-menu-wrap");
      const _0xa8fb9d = !_0x4478d5?.classList.contains("is-open");
      if (_0xa8fb9d) {
        _0x54519a(_0x4478d5, element_923d8);
      } else {
        _0x2c03e7();
      }
    } else if (storyAction === "cancel-asset-batch-generation") {
      cancel();
    } else if (storyAction === "batch-generate-assets") {
      _0x1b3da4();
      _0x1c1572();
      const storyAssetBatchDirectMode = element_923d8.dataset.storyAssetBatchDirectMode;
      if (storyAssetBatchDirectMode) {
        _0x2c03e7();
        generate(storyAssetBatchDirectMode);
        return;
      }
      const _0x1bc21 = element_923d8.closest(".story-asset-batch-menu-wrap");
      const _0x401d96 = !_0x1bc21?.classList.contains("is-open");
      if (_0x401d96) {
        _0x54519a(_0x1bc21, element_923d8);
      } else {
        _0x2c03e7();
      }
    } else if (storyAction === "toggle-clip-selection") {
      _0x46a1ea.pendingDeleteClipId = "";
      _0x46a1ea.clipSelectionMode = true;
      _0x46a1ea.selectedClipGenerationIds = [];
      _0x285a4f();
      _0x36221b();
    } else if (storyAction === "select-all-clips") {
      const selectedEpisode = getSelectedEpisode(_0x46a1ea);
      const set3 = new Set(storyClipProduction.getGenerationState(_0x46a1ea, selectedEpisode).generatingClipIds);
      _0x46a1ea.selectedClipGenerationIds = (selectedEpisode?.clips || []).filter(_0xae2bb7 => !set3.has(normalizeText(_0xae2bb7?.id))).map(_0x163912 => normalizeText(_0x163912?.id)).filter(Boolean);
      _0x36221b();
    } else if (storyAction === "cancel-clip-selection") {
      storyMarqueeSelectionController.cancel();
      _0x46a1ea.clipSelectionMode = false;
      _0x46a1ea.selectedClipGenerationIds = [];
      _0x36221b();
    } else if (storyAction === "episode-back") {
      storyMarqueeSelectionController.cancel();
      _0x46a1ea.clipSelectionMode = false;
      _0x46a1ea.selectedClipGenerationIds = [];
      _0x2b8231(canEnterStoryWorkspaceStep(_0x46a1ea.data, 3) ? 3 : 1);
    } else if (storyAction === "toggle-canvas-sync-menu") {
      const _0x3b5040 = element_923d8.closest(".story-canvas-sync-menu-wrap");
      const _0x88e807 = !_0x3b5040?.classList.contains("is-open");
      _0x2c03e7();
      if (_0x88e807) {
        _0xcf8eeb(_0x3b5040, element_923d8);
      } else {
        _0x285a4f();
      }
    } else if (storyAction === "sync-episode-to-canvas") {
      _0x285a4f();
      addSelectedEpisode();
    } else if (storyAction === "sync-project-to-canvas") {
      _0x285a4f();
      addProject();
    } else if (storyAction === "export-current-clip") {
      const _0x49b5a2 = element_923d8.closest(".story-clip-export-menu-wrap")?.querySelector(".story-menu-trigger");
      _0x285a4f();
      _0x3e0a11("current", _0x49b5a2);
    } else if (storyAction === "export-episode-clips") {
      const _0x2d6971 = element_923d8.closest(".story-clip-export-menu-wrap")?.querySelector(".story-menu-trigger");
      _0x285a4f();
      _0x3e0a11("episode", _0x2d6971);
    } else if (storyAction === "cancel-clip-batch-generation") {
      runtime.cancelBatch();
    } else if (["debug-asset-image", "debug-clip-video", "debug-character-voice"].includes(storyAction)) {
      if (windowObject?.DEV_MODE !== true) {
        return;
      }
      openDebugRequestWindow({
        documentObject: documentObject,
        windowObject: windowObject,
        title: "剧本工作室请求调试",
        prepare: async () => buildGenerationDebugPreview(storyAction === "debug-asset-image" ? storyAssetGenerationController.previewSelected() : storyAction === "debug-character-voice" ? storyCharacterVoiceWorkspaceController.previewSelected() : runtime.previewSelection())
      });
      return;
    } else if (storyAction === "generate-clip-video") {
      generateSelection();
    } else if (storyAction === "generate-asset") {
      generateSelected2();
    }
    if (coordinator.getRevision() === revision) {
      schedule({
        action: storyAction
      });
    }
  });
  element.addEventListener("input", _0x46c48f => {
    if (_0x46c48f.target.matches("[data-story-custom-episode-count-input]")) {
      const _0x4f7b64 = String(_0x46c48f.target.value || "").replace(/\D+/gu, "").slice(0, 3);
      _0x46c48f.target.value = _0x4f7b64 && Number(_0x4f7b64) > STORY_EPISODE_COUNT_MAX ? String(STORY_EPISODE_COUNT_MAX) : _0x4f7b64;
      return;
    }
    if (_0x46c48f.target.matches("[data-story-clip-adjustment-instruction]")) {
      _0x46a1ea.clipAdjustmentInstruction = String(_0x46c48f.target.value || "").slice(0, 600);
      const selectedEpisode = getSelectedEpisode(_0x46a1ea);
      const selectedClip = getSelectedClip(_0x46a1ea, selectedEpisode);
      const storyPromptMode = normalizeStoryPromptMode(selectedClip?.promptMode || selectedEpisode?.promptMode || _0x46a1ea.data.project?.planning?.promptMode, {
        allowDeveloperModes: true
      });
      const storyPromptMode2 = normalizeStoryPromptMode(_0x46a1ea.clipAdjustmentPromptMode || storyPromptMode, {
        allowDeveloperModes: true
      });
      const _0x33d17e = _0x46c48f.target.closest("[data-story-clip-adjustment-bar]")?.querySelector("[data-story-action=\"generate-clip-adjustment\"]");
      if (_0x33d17e) {
        _0x33d17e.disabled = !canGenerateStoryClipAdjustment(_0x46a1ea, selectedEpisode, selectedClip);
      }
      return;
    }
    if (_0x46c48f.target.matches("[data-story-project-search]")) {
      const _0x3438d2 = String(_0x46c48f.target.value || "").slice(0, 120);
      _0x46a1ea.projectSearchQuery = _0x3438d2;
      _0x46a1ea.openProjectMenuId = "";
      _0x46c48f.target.value = _0x3438d2;
      const _0x1145cc = refreshWorkspaceProjectResultsInPlace({
        root: _0x46c48f.target.closest?.(".story-home-page") || element,
        documentObject: documentObject,
        renderResults: () => renderStoryHomeProjectResults(_0x46a1ea)
      });
      if (!_0x1145cc) {
        _0x325d8d({
          capturePageState: false
        });
      }
      const _0x502d2f = _0x1145cc ? _0x46c48f.target : element.querySelector("[data-story-project-search]");
      _0x502d2f?.focus();
      _0x502d2f?.setSelectionRange?.(_0x3438d2.length, _0x3438d2.length);
      return;
    }
    if (_0x46c48f.target.matches("[data-story-character-voice-sample]")) {
      if (_0x46a1ea.characterVoiceEditor) {
        _0x46a1ea.characterVoiceEditor.sampleText = String(_0x46c48f.target.value || "").slice(0, STORY_CHARACTER_VOICE_SAMPLE_MAX_CHARACTERS);
      }
      return;
    }
    if (_0x46c48f.target.matches("[data-story-character-voice-description]")) {
      if (_0x46a1ea.characterVoiceEditor) {
        _0x46a1ea.characterVoiceEditor.voiceDescription = String(_0x46c48f.target.value || "").slice(0, 600);
      }
      return;
    }
    if (_0x46c48f.target.matches("[data-story-style-search-input]")) {
      _0x1b7596(_0x46c48f.target.closest(".story-style-picker"));
      return;
    }
    if (_0x46c48f.target.matches("[data-story-style-custom-input]")) {
      const _0x541333 = String(_0x46c48f.target.value || "").slice(0, STORY_CUSTOM_STYLE_MAX_CHARACTERS);
      if (_0x46c48f.target.value !== _0x541333) {
        _0x46c48f.target.value = _0x541333;
      }
      const _0x1e0257 = _0x46c48f.target.closest(".story-style-custom-editor")?.querySelector("[data-story-style-custom-count]");
      if (_0x1e0257) {
        _0x1e0257.textContent = _0x541333.length + " / " + STORY_CUSTOM_STYLE_MAX_CHARACTERS;
      }
      return;
    }
    if (_0x46c48f.target.matches("[data-story-idea-input]")) {
      _0x46a1ea.idea = _0x46c48f.target.value.slice(0, STORY_IDEA_MAX_CHARACTERS);
      syncGenerateState();
    } else if (_0x46c48f.target.matches("[data-story-paste-input]")) {
      _0x46a1ea.scriptText = _0x46c48f.target.value.slice(0, STORY_SCRIPT_MAX_CHARACTERS);
      _0x46a1ea.scriptCharacterCount = _0x46a1ea.scriptText.length;
      _0x46a1ea.scriptFileName = normalizeText(_0x46a1ea.scriptText) ? "粘贴文本" : "";
      if (!_0x46a1ea.hasCreatedProject) {
        _0x46a1ea.data.project.sourceDocument = normalizeText(_0x46a1ea.scriptText) ? {
          fileName: "粘贴文本",
          text: _0x46a1ea.scriptText,
          characterCount: _0x46a1ea.scriptText.length
        } : null;
      }
      syncGenerateState();
    } else if (_0x46c48f.target.matches("[data-story-outline-field]")) {
      const _0x385373 = {
        "story-type": "storyType",
        "story-target-audience": "targetAudience",
        "story-logline": "logline",
        "story-summary": "summary",
        "story-background": "background",
        "story-setting": "setting",
        "story-core-hook": "coreHook"
      };
      const _0x26576e = _0x385373[_0x46c48f.target.dataset.storyOutlineField];
      if (_0x26576e) {
        _0x46a1ea.data.project[_0x26576e] = _0x46c48f.target.value;
        markStorySummaryDownstreamStale(_0x46a1ea.data);
      }
    } else if (_0x46c48f.target.matches("[data-story-contract-field]")) {
      const text = normalizeText(_0x46c48f.target.dataset.storyContractField);
      if (Object.hasOwn(STORY_CONTRACT_FIELD_LABELS, text)) {
        _0x46a1ea.data.project.storyContract ||= normalizeGeneratedStoryContract();
        _0x46a1ea.data.project.storyContract[text] = _0x46c48f.target.value;
        markStorySummaryDownstreamStale(_0x46a1ea.data);
      }
    } else if (_0x46c48f.target.matches("[data-story-plot-beat-index][data-story-plot-beat-field]")) {
      const _0x5c02a3 = Number(_0x46c48f.target.dataset.storyPlotBeatIndex);
      const text = normalizeText(_0x46c48f.target.dataset.storyPlotBeatField);
      const _0x136171 = _0x46a1ea.data.project?.plotBeats?.[_0x5c02a3];
      if (_0x136171 && ["stage", "event", "consequence"].includes(text)) {
        _0x136171[text] = _0x46c48f.target.value;
        markStorySummaryDownstreamStale(_0x46a1ea.data);
      }
    } else if (_0x46c48f.target.matches("[data-story-continuity-facts]")) {
      _0x46a1ea.data.project.continuityFacts = normalizeGeneratedStoryContinuityFacts(String(_0x46c48f.target.value || "").split(/\r?\n/u));
      markStorySummaryDownstreamStale(_0x46a1ea.data);
    } else if (_0x46c48f.target.matches("[data-story-summary-character-field]")) {
      if (updateStorySummaryCharacterField(_0x46a1ea.data.project?.characters, Number(_0x46c48f.target.dataset.storySummaryCharacterIndex), _0x46c48f.target.dataset.storySummaryCharacterField, _0x46c48f.target.value)) {
        markStorySummaryDownstreamStale(_0x46a1ea.data);
      }
    } else if (_0x46c48f.target.matches("[data-story-episode-synopsis], [data-story-episode-hook]")) {
      const _0x47add3 = _0x46c48f.target.matches("[data-story-episode-hook]") ? "hook" : "synopsis";
      const _0x1d5b16 = _0x47add3 === "hook" ? _0x46c48f.target.dataset.storyEpisodeHook : _0x46c48f.target.dataset.storyEpisodeSynopsis;
      if (updateStoryEpisodeOutlineField(_0x46a1ea.data, _0x1d5b16, _0x47add3, _0x46c48f.target.value)) {
        _0x91d0fb();
      }
    } else if (_0x46c48f.target.matches("[data-story-episode-script]")) {
      const _0x5da5a3 = _0x46a1ea.data.episodes.find(_0x429ce6 => _0x429ce6.id === _0x46c48f.target.dataset.storyEpisodeScript);
      if (_0x5da5a3?.script) {
        _0x5da5a3.script.fullText = _0x46c48f.target.value;
        _0x5da5a3.script.generatedAt = Date.now();
        _0x91d0fb();
      }
    } else if (_0x46c48f.target.matches("[data-story-chapter-title]")) {
      const _0x272da8 = _0x46a1ea.data.project.chapters?.[Number(_0x46c48f.target.dataset.storyChapterTitle)];
      if (_0x272da8) {
        _0x272da8.title = _0x46c48f.target.value;
        syncProjectChapterContent(_0x46a1ea.data.project);
      }
    } else if (_0x46c48f.target.matches("[data-story-chapter-content]")) {
      const _0x3ce468 = _0x46a1ea.data.project.chapters?.[Number(_0x46c48f.target.dataset.storyChapterContent)];
      if (_0x3ce468) {
        _0x3ce468.content = _0x46c48f.target.value;
        syncProjectChapterContent(_0x46a1ea.data.project);
      }
    } else if (_0x46c48f.target.matches("[data-story-clip-prompt]")) {
      clearStoryClipAdjustmentUndo(getSelectedClip(_0x46a1ea, getSelectedEpisode(_0x46a1ea)));
      if (shouldSkipPromptTriggerForBulkInput(_0x46c48f)) {
        return;
      }
      updateSelectedClipPrompt(_0x46a1ea, _0x46c48f.target.innerHTML);
      _0x10a1d2();
    } else if (_0x46c48f.target.matches("[data-story-asset-prompt]")) {
      if (shouldSkipPromptTriggerForBulkInput(_0x46c48f)) {
        return;
      }
      updateStoryAssetPromptFromEditor(_0x46a1ea, _0x46c48f.target);
    } else if (_0x46c48f.target.matches("[data-story-model-search-input]")) {
      const _0x24cbb2 = normalizeText(_0x46c48f.target.value).toLowerCase();
      const _0xdc9c05 = _0x46c48f.target.closest(".story-model-picker");
      _0xdc9c05?.querySelectorAll("[data-story-model-option]").forEach(_0x3d52b6 => {
        _0x3d52b6.hidden = Boolean(_0x24cbb2) && !String(_0x3d52b6.dataset.storyModelSearch || "").includes(_0x24cbb2);
      });
      return;
    } else if (_0x46c48f.target.matches("[data-story-project-title]")) {
      const _0x2941cd = String(_0x46c48f.target.value || "").slice(0, 120);
      const storyProjectTitle = _0x46c48f.target.dataset.storyProjectTitle;
      const _0x18767b = _0x46a1ea.projects.find(_0x1cad03 => String(_0x1cad03?.id) === String(storyProjectTitle));
      if (_0x18767b?.data?.project) {
        _0x18767b.data.project.title = _0x2941cd;
        _0x18767b.title = _0x2941cd;
        _0x18767b.projectTitleEdited = true;
        _0x18767b.updatedAt = Date.now();
      }
      if (String(_0x46a1ea.data.project?.id) === String(storyProjectTitle)) {
        _0x46a1ea.data.project.title = _0x2941cd;
        _0x46a1ea.projectTitleEdited = true;
      }
    }
    schedule();
  });
  element.addEventListener("change", _0x41147b => {
    if (_0x41147b.target.matches("[data-story-custom-episode-count-input]")) {
      _0x517088(_0x41147b.target);
      return;
    }
    if (!_0x41147b.target.matches("[data-story-project-title]")) {
      return;
    }
    const text = normalizeText(_0x41147b.target.value) || "未命名故事";
    const storyProjectTitle = _0x41147b.target.dataset.storyProjectTitle;
    const _0x1bc302 = _0x46a1ea.projects.find(_0x3ab393 => String(_0x3ab393?.id) === String(storyProjectTitle));
    if (_0x1bc302?.data?.project) {
      _0x1bc302.data.project.title = text;
      _0x1bc302.title = text;
      _0x1bc302.projectTitleEdited = true;
      _0x1bc302.updatedAt = Date.now();
    }
    if (String(_0x46a1ea.data.project?.id) === String(storyProjectTitle)) {
      _0x46a1ea.data.project.title = text;
      _0x46a1ea.projectTitleEdited = true;
    }
    _0x41147b.target.value = text;
    schedule({
      immediate: true
    });
  });
  _0x222ec0?.addEventListener("change", async () => {
    const _0x1be4f2 = _0x222ec0.files?.[0];
    if (!_0x1be4f2) {
      return;
    }
    await selectScriptFile(_0x1be4f2);
    _0x222ec0.value = "";
  });
  function _0x5387e9(_0x30fe3a = []) {
    const _0x7efffe = Array.from(_0x30fe3a || []);
    const _0x5f001a = [];
    _0x7efffe.forEach(_0x7b3079 => {
      const response_2cbd2f = validateStoryReplicationVideoFile(_0x7b3079);
      if (response_2cbd2f.ok) {
        _0x5f001a.push(_0x7b3079);
      } else {
        _0x49e2b8(response_2cbd2f.error, "warn");
      }
    });
    if (!_0x5f001a.length) {
      return false;
    }
    const replicationSourceFiles = _0x46a1ea.replicationSourceFiles;
    const replicationSourcePreviewUrls = _0x46a1ea.replicationSourcePreviewUrls;
    _0x46a1ea.replicationSourceFiles = mergeStoryReplicationSourceFiles(replicationSourceFiles, _0x5f001a);
    const map4 = new Map(replicationSourceFiles.map((_0x37d9a9, _0x451e49) => [_0x37d9a9, replicationSourcePreviewUrls[_0x451e49] || ""]));
    _0x46a1ea.replicationSourcePreviewUrls = _0x46a1ea.replicationSourceFiles.map(_0x12fe76 => map4.get(_0x12fe76) || createSourcePreviewUrl(_0x12fe76));
    const _0x3ad1ba = element_1f811e.querySelector(".story-page.is-current .story-home-composer-body");
    if (_0x3ad1ba && _0x46a1ea.view === "home" && _0x46a1ea.homeTab === "replication") {
      syncStoryReplicationHomeSources(_0x3ad1ba, _0x46a1ea);
      syncGenerateState();
    } else {
      _0x325d8d({
        capturePageState: false
      });
    }
    return true;
  }
  _0x49803d?.addEventListener("change", () => {
    const _0x2d14b4 = _0xf91527;
    _0xf91527 = "";
    if (_0x2d14b4 && _0x46a1ea.data?.project?.sourceMode === "video-replication") {
      const _0x2d14ec = _0x49803d.files?.[0];
      const response_328ab0 = validateStoryReplicationVideoFile(_0x2d14ec);
      if (!response_328ab0.ok) {
        _0x49e2b8(response_328ab0.error, "warn");
      } else {
        const projectToken = createProjectToken(_0x46a1ea);
        const text = normalizeText(projectToken.projectId);
        map2.set(text + ":" + _0x2d14b4, _0x2d14ec);
        runAnalysis(projectToken, [{
          episodeId: _0x2d14b4,
          file: _0x2d14ec
        }]);
      }
      _0x49803d.value = "";
      return;
    }
    _0x5387e9(_0x49803d.files);
    _0x49803d.value = "";
  });
  const storyAssetImageUploadController = createStoryAssetImageUploadController({
    state: _0x46a1ea,
    createProjectToken: () => createProjectToken(_0x46a1ea),
    isProjectTaskLive: isLive,
    isProjectTaskCurrent: isCurrent,
    getSelectedAppearance: getSelectedAssetAppearance,
    isLoading: isStoryAssetAppearanceLoading,
    setGenerating: setStoryAssetAppearanceGenerating,
    startTask: startBackgroundTask,
    finishTask: finishBackgroundTask,
    applyImageResult: storyAssetGenerationController.applyImageResult,
    showToast: _0x49e2b8,
    refresh: _0x3289a9 => {
      _0x44d78e(_0x3289a9);
      if (_0x46a1ea.selectedAssetId === _0x3289a9) {
        _0x3c03fa();
      }
    }
  });
  const _0x56114e = bindStoryAssetImageDrop(element, {
    state: _0x46a1ea,
    ...storyAssetImageUploadController
  });
  _0x5f4c78?.addEventListener("change", async () => {
    const _0x50a072 = _0x5f4c78.files?.[0];
    const _0x27175c = _0x1d089a;
    _0x1d089a = null;
    _0x46a1ea.pendingAssetUploadId = "";
    _0x46a1ea.pendingAssetAppearanceId = "";
    _0x5f4c78.value = "";
    await storyAssetImageUploadController.upload(_0x50a072, _0x27175c);
  });
  _0x3e617c?.addEventListener("change", async () => {
    const _0x1dafce = _0x3e617c.files?.[0];
    const _0x3441d7 = _0x2e3181;
    _0x2e3181 = null;
    const projectToken = _0x3441d7?.projectToken;
    const _0x153a63 = projectToken?.data?.assets?.find(_0x490ed2 => normalizeText(_0x490ed2?.id) === normalizeText(_0x3441d7.assetId));
    const _0x1e0218 = getStoryAssetAppearances(_0x153a63).find(_0x15022e => normalizeText(_0x15022e?.id) === normalizeText(_0x3441d7?.appearanceId));
    const _0x5a2d5e = normalizeText(_0x1dafce?.name).toLowerCase();
    const _0x3db489 = String(_0x1dafce?.type || "").toLowerCase().startsWith("image/") || /\.(?:avif|bmp|gif|jpe?g|png|webp)$/u.test(_0x5a2d5e);
    if (!_0x1dafce || !projectToken || !_0x153a63 || !_0x1e0218 || !isLive(projectToken)) {
      _0x3e617c.value = "";
      return;
    }
    if (!_0x3db489) {
      if (isCurrent(projectToken)) {
        _0x49e2b8("风格参考只支持图片文件。", "warn");
      }
      _0x3e617c.value = "";
      return;
    }
    if (!isStoryAssetBaseAppearance(_0x153a63, _0x1e0218)) {
      if (isCurrent(projectToken)) {
        _0x49e2b8("当前形象已不再是基础形象，风格参考未上传。", "warn");
      }
      _0x3e617c.value = "";
      return;
    }
    const storyBackgroundTaskId = buildStoryBackgroundTaskId("asset-reference-image-upload", {
      assetId: _0x153a63.id,
      appearanceId: _0x1e0218.id
    });
    if (isCurrent(projectToken)) {
      setStoryAssetAppearanceGenerating(_0x46a1ea, _0x153a63.id, _0x1e0218.id, true);
      _0x325d8d();
    }
    startBackgroundTask(projectToken, {
      id: storyBackgroundTaskId,
      type: "asset-image-upload",
      scope: {
        assetId: _0x153a63.id,
        appearanceId: _0x1e0218.id
      },
      label: "上传" + (normalizeText(_0x153a63.name) || "基础形象") + "风格参考",
      message: "正在保存风格参考"
    });
    try {
      const _0x4fdcf8 = await uploadFile(_0x1dafce, projectToken.projectId);
      if (!isLive(projectToken)) {
        return;
      }
      if (!buildCanvasLocalImageFields(_0x4fdcf8).imageUrl) {
        throw new Error("风格参考保存结果缺少可用地址");
      }
      setStoryAssetAppearanceReferenceImage(_0x1e0218, _0x4fdcf8);
      finishBackgroundTask(projectToken, storyBackgroundTaskId, {
        status: "succeeded",
        message: "风格参考已保存"
      });
      if (isCurrent(projectToken)) {
        _0x325d8d();
        _0x49e2b8("风格参考已上传，并已补充提示词。", "success");
      }
    } catch (error_8f3db9) {
      if (!isLive(projectToken)) {
        return;
      }
      finishBackgroundTask(projectToken, storyBackgroundTaskId, {
        status: "failed",
        message: "风格参考保存失败",
        error: error_8f3db9?.message || "风格参考上传失败，请稍后重试。"
      });
      if (isCurrent(projectToken)) {
        _0x49e2b8(error_8f3db9?.message || "风格参考上传失败，请稍后重试。", "error");
      }
    } finally {
      if (isCurrent(projectToken)) {
        setStoryAssetAppearanceGenerating(_0x46a1ea, _0x153a63.id, _0x1e0218.id, false);
        _0x325d8d();
      }
      _0x3e617c.value = "";
    }
  });
  async function _0x5d3162(_0x4fae05, _0x140274) {
    const _0x8f1d86 = _0x519284 || {};
    _0x519284 = null;
    const projectToken = _0x8f1d86.projectToken || createProjectToken(_0x46a1ea);
    const _0x5590ee = projectToken.data?.assets?.find(_0x4d0333 => normalizeText(_0x4d0333?.id) === normalizeText(_0x140274));
    if (!_0x4fae05 || !_0x5590ee || _0x5590ee.kind !== "character") {
      return;
    }
    const _0x2a7996 = isCurrent(projectToken) ? _0x46a1ea : deriveStoryProjectTaskState(projectToken.data);
    if (isStoryAssetVoiceLoading(_0x2a7996, _0x5590ee.id)) {
      if (isCurrent(projectToken)) {
        _0x49e2b8("请等待当前生成任务完成。", "info");
      }
      return;
    }
    const _0xc09fe3 = _0x8f1d86.editor?.assetId === _0x5590ee.id ? _0x8f1d86.editor : _0x46a1ea.characterVoiceEditor?.assetId === _0x5590ee.id ? _0x46a1ea.characterVoiceEditor : null;
    if (!isSupportedStoryCharacterVoiceFile(_0x4fae05)) {
      if (_0xc09fe3) {
        _0xc09fe3.error = "仅支持 MP3、WAV 或 M4A 音频文件。";
      }
      if (isCurrent(projectToken)) {
        _0x325d8d();
      }
      return;
    }
    const storyBackgroundTaskId = buildStoryBackgroundTaskId("asset-voice-upload", {
      assetId: _0x5590ee.id
    });
    if (isCurrent(projectToken)) {
      setStoryAssetVoiceGenerating(_0x46a1ea, _0x5590ee.id, true);
      if (_0x46a1ea.characterVoiceEditor?.assetId === _0x5590ee.id) {
        _0x46a1ea.characterVoiceEditor.isGenerating = true;
      }
      _0x325d8d();
    }
    startBackgroundTask(projectToken, {
      id: storyBackgroundTaskId,
      type: "asset-voice-upload",
      scope: {
        assetId: _0x5590ee.id
      },
      label: "上传" + (normalizeText(_0x5590ee.name) || "角色") + "声音",
      message: "正在保存本地音频"
    });
    try {
      const _0x4eb8bd = await uploadFile(_0x4fae05, projectToken.projectId);
      if (!isLive(projectToken)) {
        return false;
      }
      const storyCharacterVoiceReference = normalizeStoryCharacterVoiceReference({
        source: "upload",
        audioUrl: _0x4eb8bd?.displayUrl || _0x4eb8bd?.url || _0x4eb8bd?.originalUrl || _0x4eb8bd?.localUrl,
        localPath: _0x4eb8bd?.localPath || _0x4eb8bd?.originalLocalPath || _0x4eb8bd?.path,
        fileName: _0x4fae05.name,
        sampleText: _0xc09fe3?.sampleText,
        voiceDescription: _0xc09fe3?.voiceDescription,
        updatedAt: Date.now()
      });
      if (!storyCharacterVoiceReference) {
        throw new Error("音频保存结果缺少可用地址");
      }
      if (isCurrent(projectToken)) {
        stopPreview();
      }
      replaceStoryCharacterVoiceReference(_0x5590ee, storyCharacterVoiceReference);
      finishBackgroundTask(projectToken, storyBackgroundTaskId, {
        status: "succeeded",
        message: "本地音频已保存"
      });
      if (isCurrent(projectToken)) {
        if (_0x46a1ea.characterVoiceEditor?.assetId === _0x5590ee.id) {
          _0x46a1ea.characterVoiceEditor.error = "";
        }
        _0x325d8d();
        _0x49e2b8("角色声音参考已上传。", "success");
      }
      return true;
    } catch (error_5ba2b7) {
      if (!isLive(projectToken)) {
        return false;
      }
      if (_0xc09fe3) {
        _0xc09fe3.error = error_5ba2b7?.message || "声音参考上传失败。";
      }
      finishBackgroundTask(projectToken, storyBackgroundTaskId, {
        status: "failed",
        message: "本地音频保存失败",
        error: error_5ba2b7?.message || "声音参考上传失败。"
      });
      if (isCurrent(projectToken)) {
        if (_0x46a1ea.characterVoiceEditor?.assetId === _0x5590ee.id) {
          _0x46a1ea.characterVoiceEditor.error = error_5ba2b7?.message || "声音参考上传失败。";
        }
        _0x325d8d();
      }
      return false;
    } finally {
      if (isCurrent(projectToken)) {
        setStoryAssetVoiceGenerating(_0x46a1ea, _0x5590ee.id, false);
        if (_0x46a1ea.characterVoiceEditor?.assetId === _0x5590ee.id) {
          _0x46a1ea.characterVoiceEditor.isGenerating = false;
        }
        _0x325d8d();
      }
    }
  }
  _0x21ef4b?.addEventListener("change", async () => {
    const _0x2b854b = _0x21ef4b.files?.[0];
    const _0x33e426 = _0x49e1b2 || {
      projectToken: createProjectToken(_0x46a1ea),
      assetId: _0x46a1ea.pendingCharacterVoiceAssetId,
      editor: _0x46a1ea.characterVoiceEditor
    };
    _0x49e1b2 = null;
    _0x46a1ea.pendingCharacterVoiceAssetId = "";
    _0x519284 = _0x33e426;
    await _0x5d3162(_0x2b854b, _0x33e426.assetId);
    _0x21ef4b.value = "";
  });
  _0x3368b0?.addEventListener("change", async () => {
    const _0x5c6238 = _0x3368b0.files?.[0];
    await uploadSelectedInput(_0x5c6238);
    _0x3368b0.value = "";
  });
  element.addEventListener("dragover", event => {
    if (projectPackages?.hasProjectPackageDrag?.(event.dataTransfer)) {
      event.preventDefault();
      event.stopPropagation();
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "copy";
      }
      return;
    }
    const element_155b41 = event.target.closest("[data-story-replication-grid]");
    if (element_155b41 && _0x485aec) {
      event.preventDefault();
      event.stopPropagation();
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "move";
      }
      const element_c8e084 = [...element_155b41.querySelectorAll("article[data-story-replication-episode-id]")].find(_0x45c44c => normalizeText(_0x45c44c.dataset.storyReplicationEpisodeId) === _0x485aec);
      const element_541b9d = event.target.closest("article[data-story-replication-episode-id]");
      if (element_c8e084 && element_541b9d && element_541b9d !== element_c8e084) {
        const boundingClientRect = element_541b9d.getBoundingClientRect();
        const boundingClientRect2 = element_c8e084.getBoundingClientRect();
        const _0x11d101 = Math.abs(boundingClientRect2.top - boundingClientRect.top) < Math.max(8, boundingClientRect.height * 0.35);
        const _0x1e995b = _0x11d101 ? Number(event.clientX) > boundingClientRect.left + boundingClientRect.width / 2 : Number(event.clientY) > boundingClientRect.top + boundingClientRect.height / 2;
        element_155b41.insertBefore(element_c8e084, _0x1e995b ? element_541b9d.nextSibling : element_541b9d);
      }
      return;
    }
    const element_5c456c = event.target.closest("[data-story-clip-prompt-surface]");
    if (element_5c456c && (_0x111ca1 || hasStoryAssetDragData(event.dataTransfer))) {
      event.preventDefault();
      event.stopPropagation();
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "copy";
      }
      element_5c456c.classList.add("is-story-asset-drop-target");
      showCaret(element_5c456c.querySelector?.("[data-story-clip-prompt]"), event);
      return;
    }
    const element_47299f = event.target.closest("[data-story-character-voice-drop]");
    if (element_47299f) {
      event.preventDefault();
      event.stopPropagation();
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "copy";
      }
      element_47299f.classList.add("is-dragover");
      return;
    }
    const element_1a8e21 = event.target.closest("[data-story-replication-drop]");
    if (element_1a8e21) {
      event.preventDefault();
      event.stopPropagation();
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "copy";
      }
      element_1a8e21.classList.add("is-dragover");
      return;
    }
    handleStoryHomeDocumentDragOver(event);
  });
  element.addEventListener("dragleave", _0x4df31e => {
    const element_652bf1 = _0x4df31e.target.closest("[data-story-clip-prompt-surface]");
    if (element_652bf1 && !element_652bf1.contains(_0x4df31e.relatedTarget)) {
      element_652bf1.classList.remove("is-story-asset-drop-target");
      hideCaret();
    }
    const element_391d30 = _0x4df31e.target.closest("[data-story-character-voice-drop]");
    if (element_391d30 && !element_391d30.contains(_0x4df31e.relatedTarget)) {
      element_391d30.classList.remove("is-dragover");
    }
    handleStoryHomeDocumentDragLeave(_0x4df31e);
    const element_388011 = _0x4df31e.target.closest("[data-story-replication-drop]");
    if (element_388011 && !element_388011.contains(_0x4df31e.relatedTarget)) {
      element_388011.classList.remove("is-dragover");
    }
  });
  element.addEventListener("drop", async event => {
    if (projectPackages?.importProjectFromDrop?.(event)) {
      return;
    }
    const element_4bae25 = event.target.closest("[data-story-replication-grid]");
    if (element_4bae25 && _0x485aec) {
      event.preventDefault();
      event.stopPropagation();
      const _0x1ee9ed = [...element_4bae25.querySelectorAll("article[data-story-replication-episode-id]")].map(_0x32da59 => normalizeText(_0x32da59.dataset.storyReplicationEpisodeId));
      _0x46a1ea.data.episodes = reorderStoryVideoReplicationEpisodes(_0x46a1ea.data.episodes, _0x1ee9ed);
      syncStoryVideoReplicationProject(_0x46a1ea.data);
      _0x46a1ea.data.episodes.forEach((_0x53f937, _0x2ae800) => {
        const _0x571047 = [...element_4bae25.querySelectorAll("article[data-story-replication-episode-id]")].find(_0x31876a => normalizeText(_0x31876a.dataset.storyReplicationEpisodeId) === _0x53f937.id);
        syncStoryVideoReplicationCardElement(_0x571047, _0x53f937, _0x2ae800);
      });
      element_4bae25.querySelectorAll(".story-replication-card.is-reordering").forEach(element_4bcd76 => element_4bcd76.classList.remove("is-reordering"));
      _0x485aec = "";
      _0x278b76 = [];
      element_4bae25.classList.remove("is-reordering");
      schedule({
        immediate: true
      });
      return;
    }
    const element_472e9c = event.target.closest("[data-story-clip-prompt-surface]");
    const storyAssetDragData = readStoryAssetDragData(event.dataTransfer) || _0x111ca1;
    const storyAssetDragItemIndex = readStoryAssetDragItemIndex(event.dataTransfer) || _0x111978;
    if (element_472e9c && storyAssetDragData) {
      event.preventDefault();
      event.stopPropagation();
      const _0x4ed411 = element_472e9c.querySelector?.("[data-story-clip-prompt]");
      const _0x22daf5 = showCaret(_0x4ed411, event);
      _0x1db49e();
      if (!_0x11dd8c(storyAssetDragData, {
        assetIndex: storyAssetDragItemIndex,
        triggerRange: _0x22daf5
      })) {
        _0x49e2b8("素材引用添加失败，请重试。", "error");
      }
      return;
    }
    const element_3b5d92 = event.target.closest("[data-story-character-voice-drop]");
    if (element_3b5d92) {
      event.preventDefault();
      event.stopPropagation();
      element_3b5d92.classList.remove("is-dragover");
      const _0x4bfa91 = event.dataTransfer?.files?.[0];
      await _0x5d3162(_0x4bfa91, _0x46a1ea.characterVoiceEditor?.assetId);
      return;
    }
    const element_1087e5 = event.target.closest("[data-story-replication-drop]");
    if (element_1087e5) {
      event.preventDefault();
      event.stopPropagation();
      element_1087e5.classList.remove("is-dragover");
      _0x5387e9(event.dataTransfer?.files);
      return;
    }
    await handleStoryHomeDocumentDrop(event, selectScriptFile);
  });
  documentObject.addEventListener("click", _0x8b8711 => {
    if (storyClipProduction.shouldCloseAdjustmentOnOutsideClick(_0x46a1ea, _0x8b8711.target)) {
      _0x46a1ea.clipAdjustmentOpen = false;
      _0x46a1ea.clipAdjustmentPromptModeOpen = false;
      _0x46a1ea.clipAdjustmentLanguageOpen = false;
      _0x3b0a58();
    } else if ((_0x46a1ea.clipAdjustmentPromptModeOpen || _0x46a1ea.clipAdjustmentLanguageOpen) && !_0x8b8711.target.closest?.("[data-story-clip-adjustment-mode]")) {
      _0x46a1ea.clipAdjustmentPromptModeOpen = false;
      _0x46a1ea.clipAdjustmentLanguageOpen = false;
      _0x18e104();
      _0x18e104({
        kind: "language"
      });
    }
    if (storyClipProduction.shouldClosePromptHistoryOnOutsideClick(_0x46a1ea, _0x8b8711.target)) {
      _0x46a1ea.clipPromptHistoryOpen = false;
      _0x562e1e();
    }
    if (!element.contains(_0x8b8711.target)) {
      _0x358f94("");
      _0x2ed527();
      _0x1b3da4();
      _0x1c1572();
      _0x2c03e7();
      _0x285a4f();
      _0x36cc45();
    }
  });
  const _0x212ece = subscribeAssetMentionRegistry(() => {
    if (_0x2988c5 && _0x46a1ea.view === "project" && _0x46a1ea.step === 2 && _0x46a1ea.assetFilter === "library") {
      _0x325d8d();
      return;
    }
    if (_0x2988c5 && _0x46a1ea.view === "episode") {
      if (!_0x1d3480({
        refreshContent: true
      })) {
        _0x325d8d();
      }
    }
  });
  const _0x38486f = typeof subscribeCanvasNodeDeletions === "function" ? subscribeCanvasNodeDeletions(_0xcf5535) : null;
  const _0x562088 = typeof subscribeCanvasMediaNodeChanges === "function" ? subscribeCanvasMediaNodeChanges(_0x46f1f5) : null;
  async function _0x1fa6f3() {
    if (typeof loadWorkspace !== "function") {
      coordinator.setReady(true);
      return;
    }
    const revision = coordinator.getRevision();
    const storyWorkspaceSnapshot = createStoryWorkspaceSnapshot(_0x46a1ea);
    let _0xaef52e = false;
    let _0x35594a = false;
    try {
      const workspace = await loadWorkspace();
      await waitForRuntimeManifestLoad({
        timeoutMs: 500
      });
      const storyWorkspaceSnapshotPayload = parseStoryWorkspaceSnapshotPayload(workspace);
      if (storyWorkspaceSnapshotPayload) {
        const _0x5b03a3 = storyWorkspaceSnapshotPayload.projects.map(_0x296119 => {
          const _0x52a81e = _0x296119?.data ? normalizeStoryWorkspaceAssetData(_0x296119.data) : _0x296119?.data;
          reconcilePersistedStoryProjectTasks(_0x52a81e);
          return {
            ..._0x296119,
            data: _0x52a81e
          };
        });
        const hasStoryWorkspaceSnapshotChanged2 = coordinator.getRevision() !== revision || hasStoryWorkspaceSnapshotChanged(storyWorkspaceSnapshot, createStoryWorkspaceSnapshot(_0x46a1ea));
        if (hasStoryWorkspaceSnapshotChanged2) {
          storyProjectDataOwner.restoreEntries(mergeStoryWorkspaceHydratedProjects(_0x46a1ea.projects, _0x5b03a3), {
            preserveLive: true
          });
          _0xaef52e = _0x5b03a3.length > 0;
          coordinator.schedule();
        } else {
          storyProjectDataOwner.restoreEntries(_0x5b03a3);
          advanceProjectSession(_0x46a1ea);
          storyProjectDataOwner.replaceCurrent(normalizeStoryWorkspaceAssetData(storyWorkspaceSnapshotPayload.currentData));
          reconcilePersistedStoryProjectTasks(_0x46a1ea.data);
          _0x46a1ea.data.project.planning = normalizeStoryProjectPlanning(_0x46a1ea.data.project, {
            allowDeveloperPromptModes: _0x46a1ea.developerModeAvailable
          });
          _0x46a1ea.hasCreatedProject = storyWorkspaceSnapshotPayload.hasCreatedProject === true;
          _0x46a1ea.projectTitleEdited = storyWorkspaceSnapshotPayload.projectTitleEdited === true;
          _0x46a1ea.models = {
            ..._0x46a1ea.models,
            ...storyWorkspaceSnapshotPayload.models
          };
          _0x46a1ea.textProvider = storyWorkspaceSnapshotPayload.modelProviders?.text || getStoryWorkspaceModelChoice("text", _0x46a1ea.models.text)?.provider || _0x46a1ea.textProvider;
          _0x46a1ea.textProviderProfileId = resolveStoryTextProviderProfileId(_0x46a1ea.textProvider, storyWorkspaceSnapshotPayload.modelProviderProfiles?.text || _0x46a1ea.textProviderProfileId);
          _0x46a1ea.imageProvider = resolveModelProvider(_0x46a1ea.models.image, storyWorkspaceSnapshotPayload.modelProviders?.image || _0x46a1ea.imageProvider);
          _0x46a1ea.imageGenerationParams = normalizeStoryImageGenerationParams(_0x46a1ea.models.image, storyWorkspaceSnapshotPayload.modelParams?.image);
          _0x46a1ea.imageGenerationParamsByModel = storyWorkspaceSnapshotPayload.modelParams?.imageByModel && typeof storyWorkspaceSnapshotPayload.modelParams.imageByModel === "object" ? {
            ...storyWorkspaceSnapshotPayload.modelParams.imageByModel
          } : {};
          _0x46a1ea.videoProvider = resolveStoryVideoProvider(_0x46a1ea.models.video, storyWorkspaceSnapshotPayload.modelProviders?.video || _0x46a1ea.videoProvider);
          _0x46a1ea.videoProviderProfileIdByModel = storyWorkspaceSnapshotPayload.modelProviderProfiles?.videoByModel && typeof storyWorkspaceSnapshotPayload.modelProviderProfiles.videoByModel === "object" ? {
            ...storyWorkspaceSnapshotPayload.modelProviderProfiles.videoByModel
          } : {};
          _0x46a1ea.videoProviderProfileId = resolveModelProviderProfileId({
            model: _0x46a1ea.models.video,
            providerProfileId: storyWorkspaceSnapshotPayload.modelProviderProfiles?.video || _0x46a1ea.videoProviderProfileId,
            providerProfileIdByModel: _0x46a1ea.videoProviderProfileIdByModel
          });
          _0x46a1ea.videoGenerationParams = normalizeStoryVideoGenerationParams(_0x46a1ea.models.video, storyWorkspaceSnapshotPayload.modelParams?.video);
          _0x46a1ea.videoGenerationParamsByModel = storyWorkspaceSnapshotPayload.modelParams?.videoByModel && typeof storyWorkspaceSnapshotPayload.modelParams.videoByModel === "object" ? {
            ...storyWorkspaceSnapshotPayload.modelParams.videoByModel
          } : {};
          _0x46a1ea.view = ["home", "project", "episode"].includes(storyWorkspaceSnapshotPayload.ui.view) ? storyWorkspaceSnapshotPayload.ui.view : "home";
          const storyWorkspaceStep = normalizeStoryWorkspaceStep(storyWorkspaceSnapshotPayload.ui.step);
          _0x46a1ea.step = canEnterStoryWorkspaceStep(_0x46a1ea.data, storyWorkspaceStep) ? storyWorkspaceStep : _0x46a1ea.data.project.collaboration?.stage === "writing" ? 0 : 1;
          if (_0x46a1ea.view === "episode" && !canEnterStoryWorkspaceStep(_0x46a1ea.data, 3)) {
            _0x46a1ea.view = "project";
          }
          _0x46a1ea.homeTab = resolveStoryVideoReplicationHomeTab(_0x46a1ea, storyWorkspaceSnapshotPayload.ui.homeTab);
          _0x46a1ea.replicationTargetLocale = getStoryReplicationLocale(storyWorkspaceSnapshotPayload.ui.replicationTargetLocale || "zh-CN").value;
          _0x46a1ea.scriptMode = normalizeStoryScriptMode(storyWorkspaceSnapshotPayload.ui.scriptMode || _0x46a1ea.data.project?.scriptMode);
          _0x46a1ea.uploadInputMode = storyWorkspaceSnapshotPayload.ui.uploadInputMode === "paste" ? "paste" : "file";
          _0x46a1ea.idea = String(storyWorkspaceSnapshotPayload.ui.idea || "").slice(0, STORY_IDEA_MAX_CHARACTERS);
          _0x46a1ea.scriptFileName = String(storyWorkspaceSnapshotPayload.ui.scriptFileName || "");
          _0x46a1ea.scriptText = String(storyWorkspaceSnapshotPayload.ui.scriptText || "").slice(0, STORY_SCRIPT_MAX_CHARACTERS);
          _0x46a1ea.scriptCharacterCount = Number.isFinite(storyWorkspaceSnapshotPayload.ui.scriptCharacterCount) ? storyWorkspaceSnapshotPayload.ui.scriptCharacterCount : null;
          const sourceDocument = _0x46a1ea.data.project?.sourceDocument;
          if (sourceDocument && typeof sourceDocument === "object") {
            _0x46a1ea.scriptFileName = String(sourceDocument.fileName || _0x46a1ea.scriptFileName);
            _0x46a1ea.scriptText = String(sourceDocument.text || _0x46a1ea.scriptText).slice(0, STORY_SCRIPT_MAX_CHARACTERS);
            _0x46a1ea.scriptCharacterCount = Number.isFinite(sourceDocument.characterCount) ? sourceDocument.characterCount : _0x46a1ea.scriptText.length;
          }
          _0x46a1ea.assetFilter = storyWorkspaceSnapshotPayload.ui.assetFilter || _0x46a1ea.assetFilter;
          _0x46a1ea.assetSplitRatio = normalizeStoryAssetSplitRatio(storyWorkspaceSnapshotPayload.ui.assetSplitRatio);
          _0x46a1ea.assetDetailSplitRatio = normalizeStoryAssetDetailSplitRatio(storyWorkspaceSnapshotPayload.ui.assetDetailSplitRatio);
          const storyEpisodePanelRatios = normalizeStoryEpisodePanelRatios(storyWorkspaceSnapshotPayload.ui.episodeAssetPanelRatio, storyWorkspaceSnapshotPayload.ui.episodeEditorPanelRatio);
          _0x46a1ea.episodeAssetPanelRatio = storyEpisodePanelRatios.left;
          _0x46a1ea.episodeEditorPanelRatio = storyEpisodePanelRatios.center;
          _0x46a1ea.episodeAssetRailTab = normalizeStoryEpisodeAssetRailTab(storyWorkspaceSnapshotPayload.ui.episodeAssetRailTab);
          _0x46a1ea.assetAppearanceIndexes = storyWorkspaceSnapshotPayload.ui.assetAppearanceIndexes && typeof storyWorkspaceSnapshotPayload.ui.assetAppearanceIndexes === "object" ? {
            ...storyWorkspaceSnapshotPayload.ui.assetAppearanceIndexes
          } : {};
          _0x46a1ea.outlineSectionOpenState = storyWorkspaceSnapshotPayload.ui.outlineSectionOpenState && typeof storyWorkspaceSnapshotPayload.ui.outlineSectionOpenState === "object" ? {
            ...storyWorkspaceSnapshotPayload.ui.outlineSectionOpenState
          } : {};
          _0x46a1ea.pageScrollPositions = storyWorkspaceSnapshotPayload.ui.pageScrollPositions && typeof storyWorkspaceSnapshotPayload.ui.pageScrollPositions === "object" ? {
            ...storyWorkspaceSnapshotPayload.ui.pageScrollPositions
          } : {};
          _0x46a1ea.experimentalSplitMode = storyWorkspaceSnapshotPayload.ui.experimentalSplitMode === true;
          _0x46a1ea.selectedAssetId = storyWorkspaceSnapshotPayload.ui.selectedAssetId || "";
          _0x46a1ea.selectedEpisodeId = storyWorkspaceSnapshotPayload.ui.selectedEpisodeId || "";
          _0x46a1ea.selectedClipId = storyWorkspaceSnapshotPayload.ui.selectedClipId || "";
          _0x46a1ea.characterVoiceEditor = normalizeStoryProjectVoiceEditor(storyWorkspaceSnapshotPayload.ui.characterVoiceEditor, _0x46a1ea.data);
          restoreTaskState(_0x46a1ea.data);
          const selectedEpisode = getSelectedEpisode(_0x46a1ea);
          _0x35594a = prepareVideoSettings(getSelectedClip(_0x46a1ea, selectedEpisode), {
            episode: selectedEpisode,
            enteringEpisode: _0x46a1ea.view === "episode"
          });
          _0xaef52e = true;
          if (_0x46a1ea.workspaceSurface) {
            selectStoryWorkspaceSurface(_0x46a1ea, _0x46a1ea.workspaceSurface);
          }
          if (_0x2988c5) {
            _0x325d8d({
              capturePageState: false
            });
          }
        }
      }
    } catch (error_1cca5c) {
      console.warn("[storyWorkspace] 用户数据加载失败", error_1cca5c);
      coordinator.setHydrationError(error_1cca5c);
      _0x49e2b8("历史剧本项目加载失败，已暂停自动保存以防覆盖数据。", "error", 10000);
      return;
    }
    coordinator.setReady(true);
    if (typeof getCanvasMediaSnapshot === "function") {
      _0x46f1f5(getCanvasMediaSnapshot() || {});
    }
    if (_0x35594a) {
      schedule({
        immediate: true
      });
    }
    if (_0xaef52e && !_0x4f49a2) {
      for (const _0x2526f9 of storyProjectDataOwner.getAllData()) {
        resumeTasks(_0x2526f9);
        resumePersistedTasks(_0x2526f9);
      }
    }
    if (_0xaef52e && !_0x4f49a2) {
      backfillStoryVideoThumbnails(storyProjectDataOwner.getAllData(), {
        concurrency: 1
      }).then(_0x366f19 => {
        if (_0x4f49a2 || !_0x366f19.updatedCount) {
          return;
        }
        schedule({
          immediate: true
        });
        if (!_0x2988c5) {
          return;
        }
        if (_0x46a1ea.view === "project" && _0x46a1ea.step === 3) {
          _0x366f19.changedEpisodeIds.forEach(_0x24b6c9 => {
            _0xac701d(_0x24b6c9);
          });
        } else if (_0x46a1ea.view === "episode" && _0x366f19.changedEpisodeIds.includes(normalizeText(_0x46a1ea.selectedEpisodeId))) {
          _0x2f87a6();
          _0x85636a();
        }
      }).catch(_0x2fe38f => {
        console.warn("[storyWorkspace] 历史视频缩略图补全失败", _0x2fe38f);
      });
    }
  }
  _0x3e6e62 = createStoryCollaboration({
    state: _0x46a1ea,
    root: element,
    projectData: storyProjectDataOwner,
    save: schedule,
    render: _0x325d8d,
    beginProjectSession: beginSession,
    isActive: () => _0x2988c5,
    showToast: _0x49e2b8,
    resetCreationState: resetCreationState
  });
  const _0x1a903c = {
    collaboration: _0x3e6e62,
    activate: _0x2131c3,
    deactivate: _0x124c22,
    isActive: () => _0x2988c5,
    getProjectWorkspaceMode: () => getStoryProjectWorkspaceMode(_0x46a1ea.data?.project),
    openHome() {
      _0x46a1ea.view = "home";
      if (_0x2988c5) {
        _0x325d8d();
      } else {
        requestWorkspaceMode(_0x46a1ea.workspaceSurface || "story");
      }
    },
    openProject() {
      requestWorkspaceMode(getStoryProjectWorkspaceMode(_0x46a1ea.data?.project));
      _0x95f061();
    },
    importProjectPackageResult: importProjectPackageResult,
    destroy() {
      _0x56114e.destroy();
      _0x124c22();
      _0x3e6e62.destroy();
      _0x4f49a2 = true;
      workspacePresentationLifecycle.dispose();
      releaseSourcePreviewUrls();
      closeStoryRequestDebugPreview(documentObject);
      storyWorkspaceNavigationTransaction.destroy();
      workspacePageTransitionController.destroy();
      storyMarqueeSelectionController.destroy();
      map3.forEach(_0x2f29b4 => _0x2f29b4.pause());
      map3.clear();
      map.clear();
      map2.clear();
      destroy();
      stopStoryAssetBreakdownProgress({
        clearState: true
      });
      storyAssetHoverPreviewController.destroy();
      _0x574db0?.destroy();
      _0x574db0 = null;
      _0x1db49e();
      storyCharacterVoiceWorkspaceController.destroy();
      coordinator.destroy({
        flush: true,
        force: true
      }).catch(() => {});
      workspacePersistencePresentation.destroy();
      _0x24fcb6?.();
      _0x212ece?.();
      _0x38486f?.();
      _0x562088?.();
      element_1f811e.querySelectorAll(":scope > .story-page").forEach(_0x397b4a);
      _0x337499();
      element.removeEventListener("error", handleWorkspaceAssetLibraryImageError, true);
      windowObject?.removeEventListener?.("pointermove", handleWindowPointerMove, true);
      windowObject?.removeEventListener?.("pointerup", handleWindowPointerUp, true);
      windowObject?.removeEventListener?.("pointercancel", handleWindowPointerCancel, true);
      storyLibraryAssignmentMenuPortal.destroy();
      windowObject?.removeEventListener?.("keydown", _0x3afecb, true);
      windowObject?.removeEventListener?.("aicanvas:runtime-info", _0x434f23);
      windowObject?.removeEventListener?.("dev-mode-changed", _0x434f23);
      element.remove();
    }
  };
  element._storyWorkspaceApi = _0x1a903c;
  _0x1fa6f3();
  return _0x1a903c;
}
