import { openDebugRequestWindow, closeDebugRequestWindow } from "../debugRequestWindow.js";
import { buildGenerationDebugPreview } from "../../utils/generationDebugPreview.js";
import { createWorkspacePresentationLifecycle } from "../workspacePresentationLifecycle.js";
import { createWorkspacePersistencePresentation } from "../workspacePersistencePresentation.js";
import { refreshPersonReplacementWorkspaceAssets } from "./personReplacementWorkspaceSnapshot.js";
import { PERSON_REPLACEMENT_ORIENTATIONS, PERSON_REPLACEMENT_SCOPES, PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE, PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME, PERSON_REPLACEMENT_VIDEO_MODEL_IDS, formatPersonReplacementScopeLabel, formatPersonReplacementPersonLabel, getPersonReplacementCharacterBaseImageRef, isGeneratedPersonReplacementLabel, resolvePersonReplacementVideoParameterPolicy } from "./personReplacementProject.js";
import { applyPersonReplacementShotSceneReference, assignPersonReplacementShotPersonMapping, clearPersonReplacementShotPersonMappings } from "./personReplacementShotMapping.js";
import { buildPersonReplacementPromptMentionCandidates, resolvePersonReplacementPromptMentionRef } from "./personReplacementPromptMentions.js";
import { applyPersonReplacementPromptControlAction, syncPersonReplacementPromptModeControl } from "./personReplacementPromptControls.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { bindAIGenImageModelSelector } from "../../components/aigenImage/modelSelector.js";
import { bindAIGenVideoModelSelector } from "../../components/aigenVideo/modelSelector.js";
import { createAudioPlaybackSurfaceController } from "../../components/audio-node/audioPlaybackSurface.js";
import { createModelProviderProfileControl } from "../../components/shared/modelProviderProfileControl.js";
import VideoClipControllerDefault from "../VideoClipController.js";
import { MEDIA_CLIP_REVERSE_ICON_PATHS } from "../../components/media-clip/mediaClipReverseControl.js";
import { resolveModelProvider } from "../../manifests/index.js";
import { normalizeCharacterAssetImageGenerationParams } from "../characterAssets/characterAssetImageGeneration.js";
import { normalizePersonReplacementAssetPromptPresetId, resolvePersonReplacementImageGenerationUiRefreshScope, resolvePersonReplacementImageGenerationState, updatePersonReplacementImageGenerationState } from "./personReplacementImageGeneration.js";
import { createPersonReplacementImagePresentation, syncPersonReplacementImageStageFrame, syncPersonReplacementImagePromptGate } from "./personReplacementImagePresentation.js";
import { applyPersonReplacementVideoCrop, resolvePersonReplacementVideoSlotState } from "./personReplacementVideoInputs.js";
import { isPersonReplacementAudioFile, isPersonReplacementImageFile, isPersonReplacementVideoFile, readPersonReplacementVideoPromptEditor } from "./personReplacementWorkspaceInput.js";
import { createPersonReplacementVideoCropOptions, isPersonReplacementVideoCropReverseRunning } from "./personReplacementVideoCrop.js";
import { isPersonReplacementVideoGenerationActive, resolvePersonReplacementVideoGenerationState, resolvePersonReplacementVideoGenerationUiRefreshScope, updatePersonReplacementVideoGenerationState } from "./personReplacementVideoGeneration.js";
import { createPersonReplacementVideoPresentation, syncPersonReplacementVideoStageFrame } from "./personReplacementVideoPresentation.js";
import { createPersonReplacementShotTimelinePresentation } from "./personReplacementShotTimelinePresentation.js";
import { createPersonReplacementIdentityPresentation } from "./personReplacementIdentityPresentation.js";
import { syncPersonReplacementAssetSelection } from "./personReplacementAssetSelectionRendering.js";
import { createPersonReplacementCompositePreviewPresentation } from "./personReplacementCompositePreviewPresentation.js";
import { buildPersonReplacementCompositePreviewSnapshot } from "./personReplacementCompositePreviewProjection.js";
import { createPersonReplacementShellPresentation } from "./personReplacementShellPresentation.js";
import { openImagePreview, openVideoPreview } from "../imagePreview.js";
import { addPersonReplacementAppearanceToLibraryWithFly, requestPersonReplacementLibraryAssignment } from "./personReplacementAssetLibraryInteraction.js";
import { applyWorkspaceAssetSplitRatioToLayout } from "../workspaceAssetSettingsShell.js";
import { normalizeWorkspaceProjectSortOrder, refreshWorkspaceProjectResultsInPlace } from "../workspaceProjectHome.js";
import { resolveWorkspaceCardMultiSelection } from "../workspaceAssetSelection.js";
import { createWorkspaceAssetLibraryDisclosure, handleWorkspaceAssetLibraryImageError } from "../workspaceAssetLibrary.js";
import { runWorkspaceVideoDownloadAction } from "../workspaceVideoDownload.js";
import { createPersonReplacementResultMediaActions } from "./personReplacementResultMediaActions.js";
import { consumeWorkspaceWheelDirection, renderWorkspaceAssetLoadingOverlay, resolveWorkspaceTabTransitionDirection } from "../workspaceAssetPresentation.js";
import { readPersonReplacementAssetPromptText } from "./personReplacementAssetPresentation.js";
import { getPersonReplacementSelectableAssets, renderPersonReplacementAssetSettingsPage } from "./personReplacementAssetSettingsPresentation.js";
import { applyPersonReplacementVoiceLayoutToElement, getPersonReplacementVoiceCloneCharacters, renderPersonReplacementVoiceClonePage } from "./personReplacementVoiceClonePresentation.js";
import { createPersonReplacementVoiceCloneInteractionController } from "./personReplacementVoiceCloneInteractionController.js";
import { getPersonReplacementProjectAudioAssets, getPersonReplacementLibraryAudioRef, getPersonReplacementVoiceLibraryBoundCharacters } from "./personReplacementVoiceLibrary.js";
import { beginWorkspaceHorizontalResizeSession } from "../workspaceResizeSession.js";
import { captureWorkspaceNestedScrollPositions, restoreWorkspaceNestedScrollPositions, shouldPreserveWorkspaceNestedWheel } from "../workspaceWheelNavigation.js";
import { getWorkspaceAssetAppearances, getWorkspaceAssetBaseAppearance } from "../workspaceAssetAppearance.js";
import { createPersonReplacementAssetHoverPreviewController } from "./personReplacementAssetHoverPreviewController.js";
import { createPersonReplacementResultHistoryController } from "./personReplacementResultHistoryController.js";
import { createWorkspaceVideoPlayback } from "../workspaceVideoPlayback.js";
import { createWorkspaceMarqueeSelectionController } from "../workspaceMarqueeSelection.js";
import { applyWorkspaceAssetNativeDragPreview, WORKSPACE_ASSET_DRAG_PREVIEW_POINTER_GAP } from "../workspaceAssetDragPreview.js";
import { bindWorkspaceEntityContextMenu } from "../workspaceEntityContextMenu.js";
import { resolvePersonReplacementContextMenuItems } from "./personReplacementContextMenu.js";
import { scrollClosestElementHorizontallyWithWheel } from "../workspaceHorizontalWheel.js";
import { createWorkspaceMenuController, syncWorkspaceInlineMenuExpandedWidth } from "../workspaceMenuController.js";
import { createPersonReplacementExportSubmenuController } from "./personReplacementExportSubmenuController.js";
import { handleWorkspaceStepShortcut } from "../workspaceStepShortcut.js";
import { bindPromptMentionHost, insertPresetPromptIntoEditor, sanitizePromptHtmlForCommit } from "../nodePromptShared.js";
import { shouldSkipPromptTriggerForBulkInput } from "../promptTriggerComposition.js";
import { checkSlashTrigger, handleSlashKeyboardNavigation } from "../slashMenu.js";
import { REPLACEMENT_STUDIO_NAME } from "./replacementStudioTerminology.js";
import { PERSON_REPLACEMENT_CANVAS_SCOPES } from "./personReplacementOutputCanvas.js";
import { resolvePersonReplacementSourceImageSize } from "./personReplacementManualBox.js";
import { createPersonReplacementPersonBoxInteractionController } from "./personReplacementPersonBoxInteractionController.js";
import { PERSON_REPLACEMENT_CUT_DEFAULT_FPS, getPersonReplacementShotCutFrameSec, getPersonReplacementShotCutTimelineSec, getPersonReplacementShotCutTotalDuration } from "./personReplacementShotCutModel.js";
import { createPersonReplacementShotCutSession } from "./personReplacementShotCutSession.js";
import { reconcilePersonReplacementImageShotSelection, reconcilePersonReplacementShotCardList, reconcileElementTree, reconcilePersonReplacementShotTimelineCard, reconcilePersonReplacementReferenceInputs, reconcilePersonReplacementVideoShotSelection } from "./personReplacementShotSelectionRendering.js";
import { cancelPersonReplacementSlideTransition, startPersonReplacementSlideTransition } from "./personReplacementSlideTransition.js";
import { shouldReusePersonReplacementVideoPlaybackStage } from "./personReplacementVideoSyncPlayback.js";
import { createPersonReplacementVideoPlaybackController } from "./personReplacementVideoPlaybackController.js";
import { createPersonReplacementCompositePreviewController } from "./personReplacementCompositePreviewController.js";
import { createPersonReplacementShotCutPreviewMediaController } from "./personReplacementShotCutPreviewMediaController.js";
import { createPersonReplacementShotCutPreviewController } from "./personReplacementShotCutPreviewController.js";
import { createPersonReplacementShotCutEditorController } from "./personReplacementShotCutEditorController.js";
import { createPersonReplacementShotCutInteractionController } from "./personReplacementShotCutInteractionController.js";
import { createPersonReplacementShotCutViewportController } from "./personReplacementShotCutViewportController.js";
import { createPersonReplacementResultSelectionController } from "./personReplacementResultSelectionController.js";
import { createPersonReplacementBatchGenerationController } from "./personReplacementBatchGenerationController.js";
import { createPersonReplacementPageTransitionController } from "./personReplacementPageTransitionController.js";
import { applyPersonReplacementCompositeSidebarWidthToLayout, createPersonReplacementLayoutResizeController, renderPersonReplacementLayoutSplitter } from "./personReplacementLayoutResizeController.js";
import { createPersonReplacementSmartDetectPresentation } from "./personReplacementSmartDetectPresentation.js";
import { PERSON_REPLACEMENT_OUTPUT_TRANSITIONS, transitionPersonReplacementOutput } from "./personReplacementOutputLineage.js";
import { PERSON_REPLACEMENT_WORKSPACE_INTENTS, createPersonReplacementWorkspaceIntentPort } from "./personReplacementWorkspaceIntentPort.js";
import { isPersonReplacementSourceProcessing, normalizePersonReplacementCompositeSidebarWidth, normalizePersonReplacementPersistenceState, normalizePersonReplacementVoiceLayout, normalizePersonReplacementWorkspaceProject } from "./personReplacementProjectSession.js";
import { PERSON_REPLACEMENT_STEPS, getPersonReplacementStepGate } from "./personReplacementWorkflow.js";
import { PERSON_REPLACEMENT_CUSTOM_LABEL_VALUE, getPersonReplacementBoxedPeople, getPersonReplacementDuplicateRoleLabels, getPersonReplacementIdentityCorrectionDraftKey, getPersonReplacementLabelOptions, getPersonReplacementReusableLabels } from "./personReplacementSourceIdentity.js";
const PERSON_REPLACEMENT_VOICE_ASSET_DRAG_TYPE = "application/x-person-replacement-voice-asset";
const PERSON_REPLACEMENT_SCENE_ASSET_DRAG_TYPE = "application/x-person-replacement-scene-asset";
const PERSON_REPLACEMENT_PERSISTENT_NESTED_SCROLL_SELECTORS = Object.freeze([".story-assets-list, [data-person-replacement-video-reference-list]", ".person-replacement-shot-timeline-scroll", ".person-replacement-shot-cut-scroll", ".person-replacement-shot-cut-smart-detect-panel"]);
const PERSON_REPLACEMENT_MULTI_SELECTION_INTERACTIVE_SELECTOR = ["[data-story-marquee-item]", "button", "a[href]", "input", "textarea", "select", "label", "img", "video", "audio", "canvas", "[contenteditable='true']", "[role='button']", "[role='option']", "[role='menuitem']", "[role='slider']", "[tabindex]"].join(",");
function escapeHtml(_0x2e11a9) {
  return String(_0x2e11a9 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#039;");
}
function normalizeText(_0x4a433f, _0x3272bc = "") {
  const _0x525624 = String(_0x4a433f ?? "").trim();
  return _0x525624 || _0x3272bc;
}
function cloneJson(_0x179708) {
  if (_0x179708 && typeof _0x179708 === "object") {
    return JSON.parse(JSON.stringify(_0x179708));
  } else {
    return _0x179708;
  }
}
function clamp(_0x3c1f94, _0x5de23a, _0x4aefaf, _0x434611 = _0x5de23a) {
  const _0x5ce5aa = Number(_0x3c1f94);
  if (Number.isFinite(_0x5ce5aa)) {
    return Math.min(_0x4aefaf, Math.max(_0x5de23a, _0x5ce5aa));
  } else {
    return _0x434611;
  }
}
const PERSON_REPLACEMENT_ORIENTATION_LABELS = Object.freeze({
  front: "正面",
  back: "背面",
  side: "侧面",
  left_profile: "左侧面",
  right_profile: "右侧面",
  three_quarter_left: "左前侧",
  three_quarter_right: "右前侧",
  over_shoulder_left: "左过肩",
  over_shoulder_right: "右过肩",
  unknown: "待确认"
});
function formatPersonOrientation(_0xdf90e0) {
  return PERSON_REPLACEMENT_ORIENTATION_LABELS[normalizeText(_0xdf90e0)] || PERSON_REPLACEMENT_ORIENTATION_LABELS.unknown;
}
function getPersonOrientationOptions() {
  const _0x16a717 = PERSON_REPLACEMENT_ORIENTATIONS.filter(_0x5c98e5 => _0x5c98e5 !== "unknown");
  return _0x16a717.map(_0x49638a => ({
    value: _0x49638a,
    label: formatPersonOrientation(_0x49638a)
  }));
}
function getPersonReplacementScopeOptions() {
  return PERSON_REPLACEMENT_SCOPES.map(_0x1f28e4 => ({
    value: _0x1f28e4,
    label: formatPersonReplacementScopeLabel(_0x1f28e4)
  }));
}
function normalizeMediaUrl(_0x2f7a81) {
  const text = normalizeText(_0x2f7a81);
  if (!text) {
    return "";
  }
  return localPathToUrl(text) || text;
}
function getCharacterAppearance(_0x401696, _0x42a7ff = "") {
  const workspaceAssetAppearances = getWorkspaceAssetAppearances(_0x401696);
  return workspaceAssetAppearances.find(_0x3e2f75 => _0x3e2f75.id === _0x42a7ff) || getWorkspaceAssetBaseAppearance(_0x401696) || workspaceAssetAppearances[0] || null;
}
function getCharacterVoiceUrl(_0x451e13 = {}) {
  return normalizeMediaUrl(_0x451e13.voiceReference?.audioUrl || _0x451e13.voiceReference?.localPath || _0x451e13.voiceRef);
}
function formatClock(_0xe972d1) {
  const _0x8e8fb2 = Math.max(0, Number(_0xe972d1) || 0);
  const _0x2d0cd1 = Math.floor(_0x8e8fb2 / 60);
  const _0x2b5536 = Math.floor(_0x8e8fb2 % 60);
  return String(_0x2d0cd1).padStart(2, "0") + ":" + String(_0x2b5536).padStart(2, "0");
}
function renderIcon(_0x1f4802) {
  const _0x488584 = {
    upload: "<path d=\"M12 16V4m0 0L7.5 8.5M12 4l4.5 4.5\"/><path d=\"M5 13v5a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-5\"/>",
    video: "<rect x=\"3\" y=\"5\" width=\"14\" height=\"14\" rx=\"3\"/><path d=\"m17 10 4-2v8l-4-2\"/>",
    close: "<path d=\"m6 6 12 12M18 6 6 18\"/>",
    person: "<circle cx=\"12\" cy=\"8\" r=\"4\"/><path d=\"M4 21a8 8 0 0 1 16 0\"/>",
    undo: "<path d=\"M9 14l-4-4 4-4\"/><path d=\"M5 10h9a6 6 0 1 1 0 12h-3\"/>",
    reset: "<path d=\"M3 12a9 9 0 1 0 3-6.7\"/><path d=\"M3 4v5h5\"/>",
    soundOff: "<path d=\"M11 5 6 9H3v6h3l5 4z\"/><path d=\"m16 9 5 5m0-5-5 5\"/>",
    soundOn: "<path d=\"M11 5 6 9H3v6h3l5 4z\"/><path d=\"M15.5 9.5a3.5 3.5 0 0 1 0 5\"/><path d=\"M18 7a7 7 0 0 1 0 10\"/>",
    smartDetect: "<path d=\"m12 3 1.2 3.3L16.5 7.5l-3.3 1.2L12 12l-1.2-3.3-3.3-1.2 3.3-1.2z\"/><path d=\"m18 13 .8 2.2L21 16l-2.2.8L18 19l-.8-2.2L15 16l2.2-.8z\"/><path d=\"M5 14v5h5\"/>",
    reverse: MEDIA_CLIP_REVERSE_ICON_PATHS,
    merge: "<path d=\"M4 6h6v5H4zM14 13h6v5h-6z\"/><path d=\"M10 8.5h2a2 2 0 0 1 2 2v5\"/><path d=\"m11.5 13 2.5 2.5 2.5-2.5\"/>"
  };
  return "<svg class=\"person-replacement-icon\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.7\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\">" + (_0x488584[_0x1f4802] || "") + "</svg>";
}
const personReplacementSmartDetectPresentation = createPersonReplacementSmartDetectPresentation({
  renderIcon: renderIcon
});
const personReplacementShotTimelinePresentation = createPersonReplacementShotTimelinePresentation({
  renderIcon: renderIcon
});
const personReplacementIdentityPresentation = createPersonReplacementIdentityPresentation();
const personReplacementCompositePreviewPresentation = createPersonReplacementCompositePreviewPresentation();
const personReplacementShellPresentation = createPersonReplacementShellPresentation({
  resolveVoiceReferenceCount: _0x1426d2 => getPersonReplacementVoiceCloneCharacters(_0x1426d2).filter(_0x2c662d => getCharacterVoiceUrl(_0x2c662d)).length
});
const personReplacementImagePresentation = createPersonReplacementImagePresentation({
  buildIdentityView: (_0x22b9a1, _0x3145c6, _0x215da1) => personReplacementIdentityPresentation.buildImage(_0x22b9a1, _0x3145c6, _0x215da1),
  renderShotTimeline: (_0x598301, _0x1529df) => personReplacementShotTimelinePresentation.renderStage(_0x598301, _0x1529df),
  renderLayoutSplitter: renderPersonReplacementLayoutSplitter,
  renderFooter: (_0x374d39, _0x32a94e) => personReplacementShellPresentation.renderStepFooter(_0x374d39, _0x32a94e),
  renderSmartDetectTrigger: personReplacementSmartDetectPresentation.renderTrigger
});
const personReplacementVideoPresentation = createPersonReplacementVideoPresentation({
  buildIdentityView: (_0x1c2ed0, _0x380cfa) => personReplacementIdentityPresentation.buildVideo(_0x1c2ed0, _0x380cfa),
  renderShotTimeline: (_0x280342, _0x3f3370) => personReplacementShotTimelinePresentation.renderStage(_0x280342, _0x3f3370),
  renderLayoutSplitter: renderPersonReplacementLayoutSplitter,
  renderFooter: (_0x43c53e, _0x450236) => personReplacementShellPresentation.renderStepFooter(_0x43c53e, _0x450236)
});
function renderCompositeComposeAction(_0x11df84, _0x3bd1a3 = {}) {
  const _0x54bcd1 = _0x11df84.shots.some(_0x3c9d4a => normalizeText(_0x3c9d4a.resultVideoRef));
  const _0x578ab5 = _0x3bd1a3.composeOutputPending === true;
  const fullAvailable = buildPersonReplacementCompositePreviewSnapshot(_0x11df84).fullAvailable;
  const _0x1a382b = _0x578ab5 ? "合成中…" : fullAvailable ? "重新合成全部视频" : "合成全部视频";
  return "<button type=\"button\" class=\"story-workbench-action-button story-main-action-button person-replacement-compose-output" + (_0x578ab5 ? " is-loading" : "") + "\" data-person-replacement-action=\"compose-output\" aria-busy=\"" + _0x578ab5 + "\"" + (_0x578ab5 || !_0x54bcd1 ? " disabled" : "") + ">" + (_0x578ab5 ? "<span class=\"storyboard-script-loading-spinner person-replacement-compose-spinner\" aria-hidden=\"true\"></span>" : "") + "<span>" + _0x1a382b + "</span></button>";
}
function renderAssetSettings(_0x3e7749, _0x1b3161 = {}) {
  return renderPersonReplacementAssetSettingsPage(_0x3e7749, {
    ..._0x1b3161,
    renderDetailSplitter: _0x55afc7 => renderPersonReplacementLayoutSplitter("asset-detail", {
      assetDetailSplitRatio: _0x55afc7
    }),
    footerHtml: personReplacementShellPresentation.renderStepFooter(_0x3e7749, {
      nextLabel: "进入图像替换",
      hidePrevious: true
    })
  });
}
function renderVoiceClone(_0x50d5e2) {
  return renderPersonReplacementVoiceClonePage(_0x50d5e2, {
    footerHtml: personReplacementShellPresentation.renderStepFooter(_0x50d5e2, {
      nextLabel: "进入合成视频"
    })
  });
}
function renderCompositePreview(_0x5ad578, _0x5813dd = {}) {
  const personReplacementCompositePreviewSnapshot = buildPersonReplacementCompositePreviewSnapshot(_0x5ad578);
  return personReplacementCompositePreviewPresentation.render(personReplacementCompositePreviewSnapshot, {
    composeActionHtml: renderCompositeComposeAction(_0x5ad578, _0x5813dd),
    playbackControlsHtml: personReplacementVideoPresentation.renderPlaybackControls(personReplacementCompositePreviewSnapshot.selectedShot, {
      context: "comparison",
      disabled: !personReplacementCompositePreviewSnapshot.canCompare
    }),
    composeOutputPending: _0x5813dd.composeOutputPending === true
  });
}
function renderProject(_0x4f91a2, _0x23636e = {}) {
  const _0x4fc8fa = {
    1: renderAssetSettings,
    2: (_0x2a2ca5, _0x165af2) => personReplacementImagePresentation.render(_0x2a2ca5, _0x165af2),
    3: (_0x4b0051, _0x5c8fbc) => personReplacementVideoPresentation.render(_0x4b0051, _0x5c8fbc),
    4: renderVoiceClone,
    5: renderCompositePreview
  };
  const _0x397211 = _0x23636e.cutEditorSmartDetectOpen ? personReplacementSmartDetectPresentation.renderPanel(_0x4f91a2, {
    smartDetecting: _0x23636e.cutEditorSmartDetecting
  }) : "";
  const _0x364a1c = _0x23636e.canvasSyncOverlayInline === false ? "" : personReplacementShellPresentation.renderCanvasSyncLoadingOverlay(_0x23636e);
  return personReplacementShellPresentation.renderHeader(_0x4f91a2, _0x23636e) + "<main class=\"person-replacement-project-body\"" + (_0x23636e.canvasSyncPending === true ? " aria-hidden=\"true\" inert" : "") + ">" + _0x4fc8fa[_0x4f91a2.workspace.step](_0x4f91a2, _0x23636e) + "</main>" + _0x397211 + _0x364a1c;
}
function renderHiddenInputs() {
  return "<div class=\"story-asset-hover-preview\" data-story-asset-hover-preview role=\"tooltip\" aria-hidden=\"true\"></div><input type=\"file\" accept=\"video/*\" multiple hidden data-person-replacement-input=\"source-videos\"><input type=\"file\" accept=\"image/*\" multiple hidden data-person-replacement-input=\"new-character-images\"><input type=\"file\" accept=\"image/*\" multiple hidden data-person-replacement-input=\"new-scene-images\"><input type=\"file\" accept=\"audio/*\" multiple hidden data-person-replacement-input=\"new-audio-files\"><input type=\"file\" accept=\"image/*\" hidden data-person-replacement-input=\"appearance-image\"><input type=\"file\" accept=\"image/*\" hidden data-person-replacement-input=\"replacement-image\"><input type=\"file\" accept=\"video/*\" hidden data-person-replacement-input=\"replacement-video-result\"><input type=\"file\" accept=\"image/*,video/*\" hidden data-person-replacement-input=\"replacement-video-slot\"><input type=\"file\" accept=\"audio/*\" hidden data-person-replacement-input=\"character-voice\">";
}
export function renderPersonReplacementWorkspace(_0x318fad = {}, _0x3a62b3 = {}) {
  const personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject(_0x318fad);
  const _0x39c213 = personReplacementWorkspaceProject.workspace.view === "home" ? personReplacementShellPresentation.renderHome(personReplacementWorkspaceProject) : renderProject(personReplacementWorkspaceProject, _0x3a62b3);
  return "<section class=\"person-replacement-workspace\" data-person-replacement-workspace data-person-replacement-view=\"" + personReplacementWorkspaceProject.workspace.view + "\" data-person-replacement-step=\"" + personReplacementWorkspaceProject.workspace.step + "\">" + _0x39c213 + renderHiddenInputs() + "</section>";
}
function resolveMountTarget(_0x2c36e8, _0x46cfb5) {
  if (_0x46cfb5?.nodeType === 1) {
    return _0x46cfb5;
  }
  return _0x2c36e8?.querySelector?.(_0x46cfb5) || _0x2c36e8?.body || null;
}
export function createReplacementStudioWorkspace({
  documentObject = globalThis.document,
  windowObject = globalThis.window || globalThis,
  videoClipController = VideoClipControllerDefault,
  createVideoPlayback = createWorkspaceVideoPlayback,
  mountTarget = "#v2-wrap",
  initialProject = {},
  projectSession = null,
  workspaceIntentPort = createPersonReplacementWorkspaceIntentPort()
} = {}) {
  const _0x4b5931 = PERSON_REPLACEMENT_WORKSPACE_INTENTS;
  const _0x5ad063 = _0x47bc15 => workspaceIntentPort.supports(_0x47bc15);
  const _0x15c74b = (_0x35e4cd, ..._0x110d07) => workspaceIntentPort.request(_0x35e4cd, ..._0x110d07);
  const _0x1b77c5 = _0x5a217e => (..._0x2588de) => _0x15c74b(_0x5a217e, ..._0x2588de);
  let personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject(initialProject);
  const workspaceAssetLibraryDisclosure = createWorkspaceAssetLibraryDisclosure();
  let element_313f9e = null;
  let _0x340f82 = null;
  let _0x4d9c06 = false;
  const workspacePresentationLifecycle = createWorkspacePresentationLifecycle({
    getRoot: () => element_313f9e
  });
  const workspacePersistencePresentation = createWorkspacePersistencePresentation({
    getRoot: () => element_313f9e
  });
  let _0x5a79ec = mountTarget;
  let _0x282314 = null;
  let _0x5e3e1e = null;
  const set = new Set();
  let _0x2281fc = "";
  let _0x3c5dc1 = [];
  let _0x555279 = null;
  let _0x474de2 = null;
  let element_5e94a3 = null;
  let _0x4c2c62 = null;
  let _0x200819 = false;
  let _0xfdff29 = "";
  let _0x28c81f = false;
  let _0x480d58 = false;
  let _0x5667ff = null;
  let element_1a0af6 = null;
  const map = new Map();
  let _0x38f85d = false;
  let _0x15e684 = null;
  let _0x432607 = null;
  let _0x491710 = null;
  let _0x2e818c = null;
  const personReplacementVideoPlaybackController = createPersonReplacementVideoPlaybackController({
    getRoot: () => element_313f9e,
    getProject: () => personReplacementWorkspaceProject,
    getSelectedShot: _0x1ff5dd => personReplacementVideoPresentation.build(_0x1ff5dd).shot,
    createVideoPlayback: createVideoPlayback,
    videoClipController: videoClipController
  });
  const _0x247681 = _0x519668 => personReplacementVideoPlaybackController.bind(_0x519668);
  const _0x4996f5 = () => personReplacementVideoPlaybackController.bindCenterIndicators();
  const _0x1682cd = _0x552914 => personReplacementVideoPlaybackController.stop(_0x552914);
  const personReplacementCompositePreviewController = createPersonReplacementCompositePreviewController({
    getRoot: () => element_313f9e,
    getProject: () => personReplacementWorkspaceProject,
    documentObject: documentObject,
    windowObject: windowObject,
    createVideoPlayback: createVideoPlayback
  });
  const _0x30afb2 = () => personReplacementCompositePreviewController.stop();
  const _0x351fd2 = _0x1bd079 => personReplacementCompositePreviewController.releaseOriginalWarmup(_0x1bd079);
  const _0x583852 = _0x3620e6 => personReplacementCompositePreviewController.startOriginalWarmup(_0x3620e6);
  const _0x50e3a9 = () => personReplacementCompositePreviewController.prepareOriginalHandoff();
  const _0x55111a = () => personReplacementCompositePreviewController.retainFullVideosForPageRefresh();
  const _0x4a5835 = () => personReplacementCompositePreviewController.bind();
  let _0x5c08a3 = null;
  const personReplacementShotCutSession = createPersonReplacementShotCutSession({
    initialProject: personReplacementWorkspaceProject,
    windowObject: windowObject,
    onBoundaryDragStopped: () => {
      documentObject?.body?.classList?.remove?.("person-replacement-cut-resizing");
    },
    onDetectionRequested: async _0x55aef8 => {
      const _0x59f6c1 = await _0x15c74b(_0x4b5931.DETECT_SHOT_CUT_RANGES, _0x55aef8, {
        project: cloneJson(personReplacementWorkspaceProject)
      });
      const _0x42bb43 = Array.isArray(_0x59f6c1?.ranges) ? _0x59f6c1.ranges : [];
      if (!_0x42bb43.length) {
        throw new Error("智能检测未返回可用切口");
      }
      return _0x42bb43;
    },
    playbackControllerOptions: {
      windowObject: windowObject,
      isEditorOpen: () => workspaceState.isOpen,
      getDraft: () => workspaceState.draft,
      getProject: () => personReplacementWorkspaceProject,
      syncNativePlayback: _0x181d2c => _0x5c08a3?.syncPlaybackFromVideo(_0x181d2c),
      syncTimelinePosition: _0x1c53dc => _0x5c08a3?.syncTimelinePosition(_0x1c53dc),
      previewShotCut: (..._0x13ffa3) => _0x5c08a3?.preview(..._0x13ffa3)
    }
  });
  const workspaceState = personReplacementShotCutSession.workspaceState;
  const personReplacementShotCutPreviewMediaController = createPersonReplacementShotCutPreviewMediaController({
    session: personReplacementShotCutSession,
    getRoot: () => element_313f9e,
    getProject: () => personReplacementWorkspaceProject,
    getSelectedShot: _0x21f39b => personReplacementImagePresentation.build(_0x21f39b).selectedShot,
    createVideoPlayback: createVideoPlayback,
    documentObject: documentObject,
    isDestroyed: () => _0x4d9c06
  });
  const {
    preparePreviewVideo: preparePreviewVideo,
    preserveBufferedVideo: preserveBufferedVideo,
    releaseBufferedVideo: releaseBufferedVideo,
    restoreBufferedVideo: restoreBufferedVideo
  } = personReplacementShotCutPreviewMediaController;
  const personReplacementShotCutViewportController = createPersonReplacementShotCutViewportController({
    session: personReplacementShotCutSession,
    getRoot: () => element_313f9e,
    renderIcon: renderIcon
  });
  const {
    applyTimelineZoom: applyTimelineZoom,
    isBusy: isBusy,
    isDraftMutationBusy: isDraftMutationBusy
  } = personReplacementShotCutViewportController;
  _0x5c08a3 = createPersonReplacementShotCutPreviewController({
    session: personReplacementShotCutSession,
    mediaController: personReplacementShotCutPreviewMediaController,
    viewportController: personReplacementShotCutViewportController,
    getRoot: () => element_313f9e,
    getProject: () => personReplacementWorkspaceProject
  });
  const {
    armFrameWait: armFrameWait,
    cancelFrameWait: cancelFrameWait,
    cancelHoverPreview: cancelHoverPreview,
    clearPreviewMetadata: clearPreviewMetadata,
    markFrameReady: markFrameReady,
    preview: preview,
    seekTimeline: seekTimeline,
    stepTimeline: stepTimeline,
    stopPlayback: stopPlayback,
    syncPlaybackFromVideo: syncPlaybackFromVideo,
    togglePlayback: togglePlayback
  } = _0x5c08a3;
  const personReplacementShotCutEditorController = createPersonReplacementShotCutEditorController({
    session: personReplacementShotCutSession,
    previewController: _0x5c08a3,
    mediaController: personReplacementShotCutPreviewMediaController,
    viewportController: personReplacementShotCutViewportController,
    getRoot: () => element_313f9e,
    getProject: () => personReplacementWorkspaceProject,
    documentObject: documentObject,
    windowObject: windowObject,
    isDestroyed: () => _0x4d9c06,
    requestRender: () => _0x3567fe(),
    onShotKeyframeSelected: _0x1b77c5(_0x4b5931.SELECT_SHOT_KEYFRAME),
    onShotReverseRequested: _0x1b77c5(_0x4b5931.UPDATE_SHOT_REVERSE),
    hideResultHistoryMenu: () => _0x37c1e6(),
    scrollShotCardIntoView: _0x17c1c9 => _0x2a23cd(_0x17c1c9)
  });
  const {
    close: close,
    requestReverseChange: requestReverseChange,
    reset: reset,
    splitAtPlayhead: splitAtPlayhead,
    watchOpeningVideo: watchOpeningVideo
  } = personReplacementShotCutEditorController;
  const personReplacementShotCutInteractionController = createPersonReplacementShotCutInteractionController({
    session: personReplacementShotCutSession,
    previewController: _0x5c08a3,
    viewportController: personReplacementShotCutViewportController,
    editorController: personReplacementShotCutEditorController,
    getRoot: () => element_313f9e,
    getProject: () => personReplacementWorkspaceProject,
    documentObject: documentObject,
    windowObject: windowObject,
    isDestroyed: () => _0x4d9c06,
    requestRender: () => _0x3567fe(),
    onShotCutDetectionRequested: _0x1b77c5(_0x4b5931.DETECT_SHOT_CUT_RANGES),
    onShotCutRangesRequested: _0x1b77c5(_0x4b5931.UPDATE_SHOT_CUT_RANGES),
    runRequest: (_0x388148, _0x447972) => _0x28d621(_0x388148, _0x447972),
    updateSmartClipSettings: (..._0x44d5b0) => _0x1e6410(..._0x44d5b0)
  });
  const {
    applyBoundaryTime: applyBoundaryTime,
    beginBoundaryDrag: beginBoundaryDrag,
    getTimelineSecFromPointer: getTimelineSecFromPointer,
    hideHoverPlayhead: hideHoverPlayhead,
    syncHoverPlayhead: syncHoverPlayhead,
    undoDraft: undoDraft
  } = personReplacementShotCutInteractionController;
  const personReplacementAssetHoverPreviewController = createPersonReplacementAssetHoverPreviewController({
    getRoot: () => element_313f9e,
    getProject: () => personReplacementWorkspaceProject,
    getSelectedAppearance: _0x2ab5db => _0xee8fcb(_0x2ab5db),
    isTargetAssetDragActive: () => _0x38f85d,
    documentObject: documentObject,
    windowObject: windowObject
  });
  const {
    blockDropTarget: blockDropTarget,
    handlePointerMove: handlePointerMove,
    handlePointerOut: handlePointerOut,
    handlePointerOver: handlePointerOver,
    hide: hide
  } = personReplacementAssetHoverPreviewController;
  let _0x4c89d6 = false;
  let _0x5b532b = null;
  let _0x400219 = null;
  let _0x55da73 = "none";
  let _0x33a455 = "page";
  let _0x58cabf = "";
  let _0x53d4d4 = () => false;
  const _0x352bf7 = {
    accumulator: 0,
    lockedUntil: 0
  };
  const _0x38f785 = {
    accumulator: 0,
    lockedUntil: 0
  };
  const _0x581403 = {
    accumulator: 0,
    lockedUntil: 0
  };
  const _0x10bb84 = {
    accumulator: 0,
    lockedUntil: 0
  };
  const _0x4a5b2e = {
    accumulator: 0,
    lockedUntil: 0
  };
  const map2 = new Map();
  const map3 = new Map();
  const workspaceMenuController = createWorkspaceMenuController({
    root: () => element_313f9e,
    wrapperSelector: "[data-person-replacement-output-menu]",
    triggerSelector: "[data-person-replacement-output-menu-trigger]",
    menuSelector: ".story-canvas-sync-menu",
    optionSelector: "[data-person-replacement-output-menu-item]"
  });
  const personReplacementExportSubmenuController = createPersonReplacementExportSubmenuController({
    root: () => element_313f9e
  });
  const _0x49c6e0 = (_0x515f50 = null) => {
    personReplacementExportSubmenuController.close();
    return workspaceMenuController.close(_0x515f50);
  };
  const _0x5d03e7 = _0x47d6c9 => workspaceMenuController.toggle(_0x47d6c9);
  const _0x4dcfca = _0x5869a4 => {
    if (_0x5ad063(_0x4b5931.SELECT_SOURCE_VIDEOS)) {
      return _0x1aea64(_0x4b5931.SELECT_SOURCE_VIDEOS, _0x5869a4);
    }
    if (_0x5ad063(_0x4b5931.SELECT_SOURCE_VIDEO)) {
      return Promise.all(_0x5869a4.map(_0x1cb127 => _0x15c74b(_0x4b5931.SELECT_SOURCE_VIDEO, _0x1cb127)));
    }
    return null;
  };
  const _0x10ec58 = _0x99cf11 => {
    if (_0x5ad063(_0x4b5931.SELECT_NEW_CHARACTER_IMAGES)) {
      return _0x1aea64(_0x4b5931.SELECT_NEW_CHARACTER_IMAGES, _0x99cf11);
    }
    if (_0x5ad063(_0x4b5931.SELECT_NEW_CHARACTER_IMAGE)) {
      return Promise.all(_0x99cf11.map(_0x444846 => _0x15c74b(_0x4b5931.SELECT_NEW_CHARACTER_IMAGE, _0x444846, {
        project: cloneJson(personReplacementWorkspaceProject)
      })));
    }
    return null;
  };
  const _0x4cd68f = (_0x5254f3 = personReplacementWorkspaceProject) => refreshPersonReplacementWorkspaceAssets(_0x5254f3, () => _0x5ad063(_0x4b5931.LIST_LIBRARY_ASSETS) ? _0x15c74b(_0x4b5931.LIST_LIBRARY_ASSETS) : null);
  const _0x13f4f3 = (_0x184141, _0x51e3aa) => {
    const personReplacementWorkspaceProject2 = normalizePersonReplacementWorkspaceProject(_0x184141);
    if (typeof projectSession?.commitWorkspaceProject !== "function") {
      return personReplacementWorkspaceProject2;
    }
    const _0x51be86 = projectSession.commitWorkspaceProject(cloneJson(personReplacementWorkspaceProject2), {
      reason: _0x51e3aa
    });
    return normalizePersonReplacementWorkspaceProject({
      ..._0x51be86,
      libraryProjects: personReplacementWorkspaceProject2.libraryProjects,
      libraryAssets: personReplacementWorkspaceProject2.libraryAssets,
      sourcePreviewRefs: personReplacementWorkspaceProject2.sourcePreviewRefs,
      persistenceState: personReplacementWorkspaceProject2.persistenceState
    });
  };
  const _0x25dce3 = _0x253445 => {
    personReplacementWorkspaceProject = _0x13f4f3(personReplacementWorkspaceProject, _0x253445);
    if (_0x253445 === "image-prompt") {
      syncPersonReplacementImagePromptGate(element_313f9e, personReplacementWorkspaceProject, _0x2106d9());
    }
    return cloneJson(personReplacementWorkspaceProject);
  };
  const _0x538898 = () => isPersonReplacementSourceProcessing(personReplacementWorkspaceProject);
  const _0x12c268 = (_0x46c6f7, _0x40a311 = 0) => {
    _0x15c74b(_0x4b5931.REPORT_STEP_NAVIGATION_BLOCKED, {
      reason: _0x46c6f7,
      currentStep: personReplacementWorkspaceProject.workspace.step,
      requestedStep: _0x40a311,
      project: cloneJson(personReplacementWorkspaceProject)
    });
  };
  const _0x261635 = (_0x5e5580 = personReplacementWorkspaceProject) => {
    const workspace = _0x5e5580?.workspace || {};
    if (workspace.view !== "project") {
      return normalizeText(workspace.view) || "home";
    }
    const _0x45a8f1 = Math.trunc(Number(workspace.step) || 1);
    if (_0x45a8f1 === 1) {
      return "project:" + _0x45a8f1 + ":asset:" + (["character", "scene", "audio", "library"].includes(workspace.characterAssetTab) ? workspace.characterAssetTab : "character");
    } else {
      return "project:" + _0x45a8f1;
    }
  };
  const _0x254bf7 = (_0x2647cd = personReplacementWorkspaceProject) => (normalizeText(_0x2647cd?.id) || "draft") + "" + _0x261635(_0x2647cd);
  const _0x283c55 = (_0x469018, _0x219f65, {
    assetScope = "asset-content"
  } = {}) => {
    const workspace = _0x469018?.workspace || {};
    const workspace2 = _0x219f65?.workspace || {};
    if (workspace.view !== "project" || workspace2.view !== "project") {
      return;
    }
    const _0xecc7b = Math.trunc(Number(workspace.step) || 1);
    const _0x2ab6bb = Math.trunc(Number(workspace2.step) || 1);
    if (_0xecc7b !== _0x2ab6bb) {
      _0x55da73 = _0x2ab6bb > _0xecc7b ? "forward" : "backward";
      _0x33a455 = "page";
      return;
    }
    if (_0x2ab6bb !== 1) {
      return;
    }
    const workspaceTabTransitionDirection = resolveWorkspaceTabTransitionDirection(workspace.characterAssetTab, workspace2.characterAssetTab, ["character", "scene", "audio", "library"]);
    if (workspaceTabTransitionDirection === "none") {
      return;
    }
    _0x55da73 = workspaceTabTransitionDirection;
    _0x33a455 = assetScope === "asset-list" ? "asset-list" : "asset-content";
  };
  const _0x22e315 = (_0x4d8925, _0x5cc28d = null, {
    inPlace = false
  } = {}) => {
    const project = _0x4d8925?.project || _0x4d8925;
    if (project && typeof project === "object") {
      const _0x5d30e2 = _0x5cc28d ? {
        ...project,
        workspace: {
          ...(project.workspace || {}),
          ..._0x5cc28d
        }
      } : project;
      if (inPlace) {
        _0x55f975.syncProjectState(_0x5d30e2, {
          returnSnapshot: false
        });
      } else {
        _0x55f975.setProject(_0x5d30e2);
      }
    }
  };
  const _0x28d621 = (_0x5542f1, _0x5c587e, _0x321a34 = {}, {
    applyCallbackResult = true,
    applyCallbackResultInPlace = false
  } = {}) => {
    const _0x2b3428 = personReplacementWorkspaceProject.workspace.view === "home" ? {
      projectSearchQuery: personReplacementWorkspaceProject.workspace.projectSearchQuery,
      projectSortOrder: personReplacementWorkspaceProject.workspace.projectSortOrder,
      showArchivedProjects: personReplacementWorkspaceProject.workspace.showArchivedProjects,
      openProjectMenuId: "",
      pendingDeleteProjectId: ""
    } : null;
    try {
      const _0x527942 = _0x5542f1(_0x5c587e, {
        project: cloneJson(personReplacementWorkspaceProject),
        ..._0x321a34
      });
      if (_0x527942?.then) {
        _0x527942.then(_0x5a6454 => {
          if (applyCallbackResult) {
            _0x22e315(_0x5a6454, _0x2b3428, {
              inPlace: applyCallbackResultInPlace
            });
          }
        }, () => {});
      } else if (applyCallbackResult) {
        _0x22e315(_0x527942, _0x2b3428, {
          inPlace: applyCallbackResultInPlace
        });
      }
      return _0x527942;
    } catch (error_250557) {
      globalThis.queueMicrotask?.(() => {
        throw error_250557;
      });
      return null;
    }
  };
  const _0x1aea64 = (_0xb7bd1e, _0x15037b, _0xe7362b = {}, _0x1dadbd = {}) => _0x28d621(_0x1b77c5(_0xb7bd1e), _0x15037b, _0xe7362b, _0x1dadbd);
  const _0x4c8f88 = (_0x141aa6, _0x5a1433 = "") => {
    const text = normalizeText(_0x141aa6?.dataset?.shotId);
    if (!text) {
      return "";
    }
    const personReplacementVideoPromptEditor = readPersonReplacementVideoPromptEditor(_0x141aa6);
    personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
      ...personReplacementWorkspaceProject,
      shots: personReplacementWorkspaceProject.shots.map(_0x581af4 => _0x581af4.id === text ? {
        ..._0x581af4,
        videoPrompt: personReplacementVideoPromptEditor
      } : _0x581af4)
    });
    if (_0x5a1433) {
      _0x25dce3(_0x5a1433);
    }
    return personReplacementVideoPromptEditor;
  };
  const _0x3291e5 = (_0x304f14, _0x3bda03, _0x2c04b3 = {}) => {
    if (!_0x304f14) {
      return;
    }
    insertPresetPromptIntoEditor({
      storeApi: null,
      promptEl: _0x304f14,
      template: _0x3bda03,
      allowedAssetTypes: ["text", "image", "video", "audio"]
    });
    _0x4c8f88(_0x304f14, "video-prompt-preset");
    if (_0x2c04b3?.insertPrompt === true) {
      return;
    }
    _0x1aea64(_0x4b5931.GENERATE_REPLACEMENT_VIDEO, {
      projectId: personReplacementWorkspaceProject.id,
      shotId: normalizeText(_0x304f14.dataset?.shotId)
    }, {}, {
      applyCallbackResult: false
    });
  };
  const _0x1877c1 = (_0x45bdd4, _0x4e7661 = personReplacementWorkspaceProject.id) => normalizeText(_0x4e7661) + "" + normalizeText(_0x45bdd4);
  const _0x8391a3 = (_0x1ef538, _0x373744) => {
    const _0x4ee9a0 = _0x1877c1(_0x1ef538);
    if (set.has(_0x4ee9a0)) {
      return null;
    }
    set.add(_0x4ee9a0);
    _0x3567fe();
    let _0x16edf0 = null;
    try {
      _0x16edf0 = _0x373744();
    } catch (error_26ba04) {
      set.delete(_0x4ee9a0);
      _0x3567fe();
      windowObject?.showToast?.(error_26ba04?.message || "素材上传失败，请稍后重试。", "error");
      return null;
    }
    const _0x15c294 = () => {
      if (!set.delete(_0x4ee9a0)) {
        return;
      }
      _0x3567fe();
    };
    if (!_0x16edf0?.then) {
      _0x15c294();
      return _0x16edf0;
    }
    Promise.resolve(_0x16edf0).catch(_0x19a937 => {
      windowObject?.showToast?.(_0x19a937?.message || "素材上传失败，请稍后重试。", "error");
    }).finally(_0x15c294);
    return _0x16edf0;
  };
  const _0x39fd0d = (element_41cb4b, _0x10486f) => {
    const element_101eec = element_41cb4b?.querySelector?.("[data-person-replacement-action=\"toggle-library-add-targets\"]");
    const element_45e81f = element_41cb4b?.querySelector?.(".story-asset-batch-menu");
    if (!element_41cb4b || !element_101eec || !element_45e81f) {
      return false;
    }
    if (_0x10486f) {
      syncWorkspaceInlineMenuExpandedWidth(element_45e81f);
    }
    element_41cb4b.classList?.toggle?.("is-open", _0x10486f);
    element_101eec.setAttribute?.("aria-expanded", String(_0x10486f));
    element_45e81f.setAttribute?.("aria-hidden", String(!_0x10486f));
    return true;
  };
  const _0x34e3ac = (_0x4b35fe = null) => {
    element_313f9e?.querySelectorAll?.(".person-replacement-library-add-menu-wrap.is-open")?.forEach?.(_0x245b6b => {
      if (_0x245b6b !== _0x4b35fe) {
        _0x39fd0d(_0x245b6b, false);
      }
    });
  };
  const _0x1f39e3 = (element_11feaf, _0x2b3a04) => {
    const element_269af7 = element_11feaf?.querySelector?.("[data-story-action=\"toggle-character-voice-menu\"]");
    const element_42369c = element_11feaf?.querySelector?.(".person-replacement-add-voice-menu");
    if (!element_11feaf || !element_269af7 || !element_42369c) {
      return false;
    }
    element_11feaf.classList?.toggle?.("is-open", _0x2b3a04);
    element_269af7.setAttribute?.("aria-expanded", String(_0x2b3a04));
    element_42369c.setAttribute?.("aria-hidden", String(!_0x2b3a04));
    return true;
  };
  const _0x2b3919 = (_0xcfc911 = null) => {
    element_313f9e?.querySelectorAll?.(".person-replacement-add-voice-menu-wrap.is-open")?.forEach?.(_0x554bec => {
      if (_0x554bec !== _0xcfc911) {
        _0x1f39e3(_0x554bec, false);
      }
    });
  };
  const _0x5ad5fa = (_0x5a553c, _0x505fe0, _0x8ec289 = {}) => {
    const _0x4fc47a = personReplacementWorkspaceProject;
    personReplacementWorkspaceProject = _0x13f4f3(_0x5a553c, _0x505fe0);
    const text = normalizeText(_0x505fe0);
    const _0x4b554e = ["character-voice-library-open", "character-voice-library-cancel", "character-voice-library-confirm"].includes(text) ? "asset-list" : "asset-content";
    _0x283c55(_0x4fc47a, personReplacementWorkspaceProject, {
      assetScope: _0x4b554e
    });
    if (!_0x53d4d4(_0x505fe0, _0x8ec289)) {
      _0x3567fe();
    }
    _0x491710?.refresh();
    return cloneJson(personReplacementWorkspaceProject);
  };
  const _0x171208 = ({
    detectionBox: _0xd253e8,
    label: _0x5e923f,
    sourceCharacterId: _0x1db893,
    orientation: _0x4d8535
  } = {}) => {
    const text = normalizeText(_0xd253e8?.dataset?.shotId);
    const text2 = normalizeText(_0xd253e8?.dataset?.personId);
    const _0x45d69c = personReplacementWorkspaceProject.shots.find(_0x460f69 => _0x460f69.id === text);
    const _0x33b3e8 = _0x45d69c?.people?.find(_0x2274f1 => _0x2274f1.id === text2);
    if (!_0x33b3e8) {
      return false;
    }
    const text4 = _0x5e923f === undefined ? normalizeText(_0x33b3e8.label) : normalizeText(_0x5e923f);
    if (!text4) {
      return false;
    }
    const text3 = normalizeText(_0x1db893, normalizeText(_0x33b3e8.sourceCharacterId));
    const text5 = _0x4d8535 === undefined ? normalizeText(_0x33b3e8.orientation) : normalizeText(_0x4d8535);
    const personReplacementIdentityCorrectionDraftKey = getPersonReplacementIdentityCorrectionDraftKey(text, text2);
    const _0x438fa4 = {
      ...personReplacementWorkspaceProject.workspace.identityCorrectionDrafts
    };
    delete _0x438fa4[personReplacementIdentityCorrectionDraftKey];
    const _0x43b278 = personReplacementWorkspaceProject.workspace.removedCustomPersonLabels.filter(_0x212a11 => _0x212a11 !== text4);
    personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
      ...personReplacementWorkspaceProject,
      workspace: {
        ...personReplacementWorkspaceProject.workspace,
        identityCorrectionDrafts: _0x438fa4,
        removedCustomPersonLabels: _0x43b278
      }
    });
    _0x1aea64(_0x4b5931.CONFIRM_SOURCE_IDENTITY, {
      sourceCharacterId: _0x33b3e8.sourceCharacterId,
      targetSourceCharacterId: text3,
      shotId: text,
      personId: text2,
      label: text4,
      orientation: text5,
      silent: true
    });
    return true;
  };
  const _0x50e570 = _0xef46d0 => {
    const _0x522265 = _0xef46d0 === "original" ? "original" : "replacement";
    if (_0x522265 === "replacement") {
      const media = buildPersonReplacementCompositePreviewSnapshot(personReplacementWorkspaceProject).media;
      if (!media.replacementAudioRef) {
        windowObject?.showToast?.("请返回「声音克隆」，先生成语音并点击「合成」，完成后再选择替换音轨。", "warn");
        return cloneJson(personReplacementWorkspaceProject);
      }
    }
    if (_0x522265 === personReplacementWorkspaceProject.audio.previewTrack && _0x522265 === personReplacementWorkspaceProject.audio.exportTrack) {
      personReplacementCompositePreviewController.setTrack(_0x522265);
      return cloneJson(personReplacementWorkspaceProject);
    }
    personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject(transitionPersonReplacementOutput({
      ...personReplacementWorkspaceProject,
      audio: {
        ...personReplacementWorkspaceProject.audio,
        previewTrack: _0x522265,
        exportTrack: _0x522265
      }
    }, {
      type: PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.FINAL_MUX_INVALIDATE
    }));
    element_313f9e?.querySelectorAll?.("[data-person-replacement-action=\"set-preview-track\"]")?.forEach?.(element_c2f1bd => {
      const _0x3b5458 = element_c2f1bd.dataset?.previewTrack === _0x522265;
      element_c2f1bd.classList?.toggle?.("is-selected", _0x3b5458);
      element_c2f1bd.setAttribute?.("aria-pressed", String(_0x3b5458));
    });
    personReplacementCompositePreviewController.setTrack(_0x522265);
    _0x25dce3("preview-track");
    return cloneJson(personReplacementWorkspaceProject);
  };
  const _0x37793c = (_0x47585f = "") => {
    const _0x1d4f54 = personReplacementWorkspaceProject.shots.find(_0x10de52 => _0x10de52.id === normalizeText(_0x47585f || personReplacementWorkspaceProject.workspace.selectedShotId));
    const _0x13dadc = element_313f9e?.querySelector?.("[data-person-replacement-video-stage]");
    const _0x32af63 = _0x13dadc?.querySelector?.("[data-person-replacement-video-player]");
    const url = resolvePersonReplacementVideoSlotState(personReplacementWorkspaceProject, _0x1d4f54).slotEntries.sourceVideo?.url;
    const mediaUrl = normalizeMediaUrl(url);
    if (!_0x1d4f54 || !_0x13dadc || !_0x32af63 || !mediaUrl) {
      windowObject?.showToast?.("当前视频片段尚未准备完成。", "warn");
      return false;
    }
    if (isPersonReplacementVideoCropReverseRunning(_0x1d4f54)) {
      windowObject?.showToast?.("当前视频片段正在处理倒放，请稍后再裁剪。", "info");
      return false;
    }
    _0x32af63.pause?.();
    const _0x207141 = Number(_0x32af63.duration) > 0 ? Number(_0x32af63.duration) : Math.max(0, Number(_0x1d4f54.durationSec) || 0);
    const _0x3bd489 = videoClipController?.initForSource?.(createPersonReplacementVideoCropOptions({
      projectId: personReplacementWorkspaceProject.id,
      selectedShot: _0x1d4f54,
      stage: _0x13dadc,
      videoEl: _0x32af63,
      durationSec: _0x207141,
      getProject: () => personReplacementWorkspaceProject,
      acceptProject: _0x1a2ed1 => {
        const personReplacementWorkspaceProject2 = normalizePersonReplacementWorkspaceProject(_0x1a2ed1);
        if (normalizeText(personReplacementWorkspaceProject2.id) === normalizeText(personReplacementWorkspaceProject.id)) {
          personReplacementWorkspaceProject = personReplacementWorkspaceProject2;
        }
        return personReplacementWorkspaceProject;
      },
      requestReverseChange: requestReverseChange,
      onConfirm: _0x5f599c => {
        personReplacementVideoPlaybackController.setClipActive(false);
        _0x5ad5fa(applyPersonReplacementVideoCrop(personReplacementWorkspaceProject, {
          ..._0x5f599c,
          shotId: _0x1d4f54.id
        }), "video-crop");
      },
      onExit: ({
        reason: _0x52e928
      } = {}) => {
        personReplacementVideoPlaybackController.setClipActive(false);
        if (["confirm", "silent"].includes(_0x52e928) || _0x4d9c06) {
          return;
        }
        if (!_0xdba29c()) {
          _0x3567fe();
        }
      }
    }));
    return personReplacementVideoPlaybackController.setClipActive(_0x3bd489 === true);
  };
  const personReplacementLayoutResizeController = createPersonReplacementLayoutResizeController({
    documentObject: documentObject,
    windowObject: windowObject,
    getProject: () => personReplacementWorkspaceProject,
    commitLayoutChange: _0x4bca88 => {
      personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject(personReplacementWorkspaceProject);
      _0x25dce3(_0x4bca88 === "asset-detail" ? "asset-detail-split-ratio" : "replacement-layout");
    }
  });
  const {
    begin: begin,
    stop: stop
  } = personReplacementLayoutResizeController;
  const _0x40f2a3 = () => {
    if (_0x4d9c06 || !workspacePresentationLifecycle.isActive()) {
      return;
    }
    if (personReplacementWorkspaceProject.workspace.step !== 2 || !_0x131c7a()) {
      _0x3567fe();
    }
  };
  const _0x3e96f5 = (_0x4bbd31, _0x1f2006) => {
    const _0x525a7d = _0x1aea64(_0x4bbd31, _0x1f2006, {
      renderWorkspace: false
    }, {
      applyCallbackResultInPlace: true
    });
    if (_0x525a7d?.then) {
      _0x525a7d.then(_0x40f2a3, () => {});
    } else {
      _0x40f2a3();
    }
  };
  const personReplacementPersonBoxInteractionController = createPersonReplacementPersonBoxInteractionController({
    getRoot: () => element_313f9e,
    getProject: () => personReplacementWorkspaceProject,
    requestRender: _0x40f2a3,
    runRequest: (..._0x194540) => _0x28d621(..._0x194540),
    updateStageA11y: (..._0x359bad) => _0x3901a0(..._0x359bad),
    onDeletePeopleRequested: _0x4d3682 => _0x3e96f5(_0x4b5931.DELETE_PEOPLE, _0x4d3682),
    onManualPersonSelected: _0x293a77 => _0x3e96f5(_0x4b5931.SELECT_MANUAL_PERSON, _0x293a77),
    onUpdatePeopleRequested: _0x194e06 => _0x1aea64(_0x4b5931.UPDATE_PEOPLE, _0x194e06, {
      renderWorkspace: false
    }, {
      applyCallbackResultInPlace: true
    }),
    documentObject: documentObject,
    windowObject: windowObject
  });
  const {
    beginBoxEdit: beginBoxEdit,
    beginManualSelection: beginManualSelection,
    bringBoxToFront: bringBoxToFront,
    cancelManualSelection: cancelManualSelection,
    clearBatchSelection: clearBatchSelection,
    clearKeyboardSelection: clearKeyboardSelection,
    destroy: destroy,
    focusBatchSelectionStage: focusBatchSelectionStage,
    handleEscape: handleEscape,
    handleSelectionKeyDown: handleSelectionKeyDown,
    isManualSelectionActive: isManualSelectionActive,
    restoreLayerState: restoreLayerState,
    selectBatch: selectBatch,
    selectBox: selectBox,
    setManualSelectionActive: setManualSelectionActive,
    syncAfterRender: syncAfterRender
  } = personReplacementPersonBoxInteractionController;
  const _0x4fa679 = () => personReplacementWorkspaceProject.characters.find(_0x1ea038 => _0x1ea038.id === personReplacementWorkspaceProject.workspace.selectedCharacterId) || null;
  const _0xee8fcb = (_0x3d5851 = _0x4fa679()) => {
    const _0x11ac6c = Math.trunc(Number(personReplacementWorkspaceProject.workspace.assetAppearanceIndexes?.[_0x3d5851?.id]) || 0);
    return getWorkspaceAssetAppearances(_0x3d5851)[_0x11ac6c] || getWorkspaceAssetAppearances(_0x3d5851)[0] || null;
  };
  const _0x40f6c8 = () => {
    const characterAssetTab = personReplacementWorkspaceProject.workspace.characterAssetTab;
    const _0x5b5a46 = characterAssetTab === "scene" ? personReplacementWorkspaceProject.scenes.find(_0x17db2a => _0x17db2a.id === personReplacementWorkspaceProject.workspace.selectedSceneId) : characterAssetTab === "library" ? personReplacementWorkspaceProject.libraryAssets.find(_0x5e7332 => _0x5e7332.id === personReplacementWorkspaceProject.workspace.selectedLibraryAssetId) : _0x4fa679();
    const _0x4a1e25 = characterAssetTab === "library" ? _0x5b5a46 : _0xee8fcb(_0x5b5a46);
    const text = normalizeText(_0x4a1e25?.sourceUrl || _0x4a1e25?.imageUrl || _0x4a1e25?.thumbnailUrl);
    if (!_0x5b5a46 || !text) {
      return null;
    }
    const text3 = normalizeText(_0x5b5a46.name) || "生成图片";
    const text2 = normalizeText(_0x4a1e25?.name);
    return {
      imageRef: text,
      filenameBase: text2 && text2 !== text3 && text2 !== "基础形象" ? [text3, text2].join("-") : text3,
      title: "下载图片"
    };
  };
  const {
    getSelectedReplacementImageDownloadRequest: getSelectedReplacementImageDownloadRequest,
    getSelectedReplacementVideoDownloadRequest: getSelectedReplacementVideoDownloadRequest,
    requestImageDownload: requestImageDownload,
    requestVideoDownload: requestVideoDownload
  } = createPersonReplacementResultMediaActions({
    getProject: () => personReplacementWorkspaceProject,
    runIntent: _0x1aea64,
    downloadImageIntent: _0x4b5931.DOWNLOAD_IMAGE,
    downloadVideoIntent: _0x4b5931.DOWNLOAD_VIDEO
  });
  const _0x5b73d1 = (_0x34035e, _0x2ae9c8 = "未命名人物") => String(_0x34035e ?? "").replace(/\s+/gu, " ").trim() || _0x2ae9c8;
  const _0x29099d = element_395ef8 => {
    const text = normalizeText(element_395ef8?.dataset?.storyAssetNameId);
    const _0xfbd661 = personReplacementWorkspaceProject.characters.find(_0x55486f => _0x55486f.id === text);
    if (!element_395ef8 || !_0xfbd661 || element_395ef8.getAttribute?.("contenteditable") === "true") {
      return false;
    }
    element_395ef8.dataset.storyAssetOriginalName = _0xfbd661.name;
    element_395ef8.setAttribute?.("contenteditable", "true");
    element_395ef8.setAttribute?.("role", "textbox");
    element_395ef8.setAttribute?.("aria-label", "修改" + _0xfbd661.name + "的名称");
    element_395ef8.classList?.add?.("is-editing");
    element_395ef8.focus?.();
    const _0x2cf2dc = windowObject?.getSelection?.();
    const _0x56a0e6 = documentObject?.createRange?.();
    if (_0x2cf2dc && _0x56a0e6) {
      _0x56a0e6.selectNodeContents?.(element_395ef8);
      _0x2cf2dc.removeAllRanges?.();
      _0x2cf2dc.addRange?.(_0x56a0e6);
    }
    return true;
  };
  const _0x19608f = (_0x152ec3, {
    cancel = false
  } = {}) => {
    const text = normalizeText(_0x152ec3?.dataset?.storyAssetNameId);
    const _0x4eca7d = personReplacementWorkspaceProject.characters.find(_0x3d30f8 => _0x3d30f8.id === text);
    if (!_0x152ec3 || !_0x4eca7d || _0x152ec3.getAttribute?.("contenteditable") !== "true") {
      return false;
    }
    const _0x7fd5a7 = _0x5b73d1(_0x152ec3.dataset.storyAssetOriginalName, _0x4eca7d.name);
    const _0x70c158 = cancel ? _0x7fd5a7 : _0x5b73d1(_0x152ec3.textContent, _0x7fd5a7);
    personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
      ...personReplacementWorkspaceProject,
      characters: personReplacementWorkspaceProject.characters.map(_0x5b3ef5 => _0x5b3ef5.id === text ? {
        ..._0x5b3ef5,
        name: _0x70c158
      } : _0x5b3ef5)
    });
    element_313f9e?.querySelectorAll?.("[data-story-asset-name-id]")?.forEach?.(element_5f0da1 => {
      if (normalizeText(element_5f0da1.dataset.storyAssetNameId) !== text) {
        return;
      }
      element_5f0da1.textContent = _0x70c158;
      element_5f0da1.removeAttribute?.("contenteditable");
      element_5f0da1.removeAttribute?.("role");
      element_5f0da1.setAttribute?.("aria-label", "重命名" + _0x70c158);
      element_5f0da1.classList?.remove?.("is-editing");
      delete element_5f0da1.dataset.storyAssetOriginalName;
    });
    if (!cancel && _0x70c158 !== _0x4eca7d.name) {
      _0x25dce3("character-name");
    }
    return true;
  };
  const _0x4ba83b = () => {
    _0x491710 ??= createPersonReplacementResultHistoryController({
      getRoot: () => element_313f9e,
      getProject: () => personReplacementWorkspaceProject,
      renderHistoryMenu: _0x1b90ee => personReplacementShotTimelinePresentation.renderHistoryMenu(_0x1b90ee),
      selectShot: (..._0x14ef30) => _0x8d81b4(..._0x14ef30),
      isCutEditorOpen: () => workspaceState.isOpen
    });
    _0x491710.refresh();
  };
  const _0x37c1e6 = () => _0x491710?.hide();
  const _0x216ac0 = () => _0x491710?.capture();
  const _0x2492ef = _0x3609a4 => _0x491710?.restore(_0x3609a4);
  const personReplacementVoiceCloneInteractionController = createPersonReplacementVoiceCloneInteractionController({
    getRoot: () => element_313f9e,
    getProject: () => personReplacementWorkspaceProject,
    isDestroyed: () => _0x4d9c06,
    commitProject: (_0x1ca0e9, {
      reason = "voice-clone",
      render: _0x2de735 = false
    } = {}) => {
      if (_0x2de735) {
        return _0x5ad5fa(_0x1ca0e9, reason);
      }
      personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject(_0x1ca0e9);
      _0x25dce3(reason);
      return cloneJson(personReplacementWorkspaceProject);
    },
    mountStudio: (..._0x2333e1) => _0x15c74b(_0x4b5931.MOUNT_VOICE_STUDIO, ..._0x2333e1),
    resumeVoiceSeparation: _0x585fc4 => _0x1aea64(_0x4b5931.RESUME_VOICE_EXTRACTION, _0x585fc4, {}, {
      applyCallbackResult: false
    }),
    resolveCharacterVoiceUrl: getCharacterVoiceUrl,
    documentObject: documentObject,
    windowObject: windowObject
  });
  const {
    bindSourcePlayback: bindSourcePlayback,
    canDropOnAudioParam: canDropOnAudioParam,
    clearDropTarget: clearDropTarget,
    destroy: destroy2,
    destroySourcePlaybackBindings: destroySourcePlaybackBindings,
    mount: mount,
    playPreview: playPreview,
    refreshSourceCards: refreshSourceCards,
    resetDropEligibility: resetDropEligibility,
    selectSource: selectSource,
    selectVoiceAsset: selectVoiceAsset,
    setDropTarget: setDropTarget,
    stopPreview: stopPreview,
    syncPreviewUi: syncPreviewUi,
    unmount: unmount
  } = personReplacementVoiceCloneInteractionController;
  const _0x2a3e0c = () => {
    _0x3c5dc1.forEach(_0x2f5220 => _0x2f5220?.destroy?.());
    _0x3c5dc1 = [];
    const audioPlaybackSurfaceController = createAudioPlaybackSurfaceController(element_313f9e?.querySelector?.(".person-replacement-audio-playback[data-audio-playback-surface], .person-replacement-voice-library-playback[data-audio-playback-surface]"), {
      onBeforePlay: stopPreview,
      onError: () => windowObject?.showToast?.("声音素材播放失败。", "warn")
    });
    if (audioPlaybackSurfaceController) {
      _0x3c5dc1.push(audioPlaybackSurfaceController);
    }
    bindSourcePlayback();
    let _0x243da1 = null;
    _0x555279 = null;
    const _0x5b13d5 = element_313f9e?.querySelector?.("[data-aigen-image-model-selector]");
    if (_0x5b13d5) {
      const _0x559f79 = personReplacementWorkspaceProject.workspace.step === 1;
      const _0x28e9c4 = _0x559f79 ? personReplacementWorkspaceProject.settings.characterImageModelId : personReplacementWorkspaceProject.settings.replacementImageModelId;
      const _0x12b1c0 = _0x559f79 ? personReplacementWorkspaceProject.settings.characterImageGenerationParams : personReplacementWorkspaceProject.settings.replacementImageGenerationParams;
      const _0x1e05ee = _0x559f79 ? personReplacementWorkspaceProject.settings.characterImageProvider : personReplacementWorkspaceProject.settings.replacementImageProvider;
      const _0x304d3f = _0x559f79 ? personReplacementWorkspaceProject.settings.characterImageProviderProfileId : personReplacementWorkspaceProject.settings.replacementImageProviderProfileId;
      const _0x3c529e = _0x559f79 ? personReplacementWorkspaceProject.settings.characterImageProviderProfileIdByModel : personReplacementWorkspaceProject.settings.replacementImageProviderProfileIdByModel;
      _0x3c5dc1.push(bindAIGenImageModelSelector(_0x5b13d5, {
        modelId: _0x28e9c4,
        provider: resolveModelProvider(_0x28e9c4, _0x1e05ee),
        generationParams: _0x12b1c0,
        generationParamsByModel: _0x559f79 ? personReplacementWorkspaceProject.settings.characterImageGenerationParamsByModel : personReplacementWorkspaceProject.settings.replacementImageGenerationParamsByModel,
        providerProfileId: _0x304d3f,
        providerProfileIdByModel: _0x3c529e,
        showSchemaControls: true,
        documentObject: documentObject,
        windowObject: windowObject,
        floatingMenuHost: element_313f9e,
        schemaPopupPlacement: "portal-auto-up",
        onChange: ({
          modelId: _0x47a5b6,
          provider: _0x19f7d3,
          generationParams: _0x3c1acf,
          generationParamsByModel: _0x2c78e9,
          providerProfileId: _0x321811,
          providerProfileIdByModel: _0x1cc961
        }) => {
          const _0x4169ed = {
            ...personReplacementWorkspaceProject.settings
          };
          if (_0x559f79) {
            _0x4169ed.characterImageModelId = _0x47a5b6;
            _0x4169ed.characterImageProvider = resolveModelProvider(_0x47a5b6, _0x19f7d3);
            _0x4169ed.characterImageGenerationParams = normalizeCharacterAssetImageGenerationParams(_0x47a5b6, _0x3c1acf);
            _0x4169ed.characterImageGenerationParamsByModel = _0x2c78e9;
            _0x4169ed.characterImageProviderProfileId = _0x321811;
            _0x4169ed.characterImageProviderProfileIdByModel = _0x1cc961;
          } else {
            _0x4169ed.replacementImageModelId = _0x47a5b6;
            _0x4169ed.replacementImageProvider = resolveModelProvider(_0x47a5b6, _0x19f7d3);
            _0x4169ed.replacementImageGenerationParams = _0x3c1acf;
            _0x4169ed.replacementImageGenerationParamsByModel = _0x2c78e9;
            _0x4169ed.replacementImageProviderProfileId = _0x321811;
            _0x4169ed.replacementImageProviderProfileIdByModel = _0x1cc961;
          }
          personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
            ...personReplacementWorkspaceProject,
            settings: _0x4169ed
          });
          _0x25dce3("image-model");
          if (!_0x559f79) {
            _0xe6442a();
          }
          _0x243da1?.sync();
        }
      }));
    }
    const _0x3db31b = element_313f9e?.querySelector?.("[data-aigen-video-model-selector]");
    if (_0x3db31b) {
      const _0x345be5 = personReplacementVideoPresentation.build(personReplacementWorkspaceProject);
      const personReplacementVideoParameterPolicy = resolvePersonReplacementVideoParameterPolicy({
        modelId: personReplacementWorkspaceProject.settings.replacementModelId,
        inputMode: personReplacementWorkspaceProject.settings.replacementVideoInputMode,
        generationParams: personReplacementWorkspaceProject.settings.replacementVideoGenerationParams
      });
      _0x555279 = bindAIGenVideoModelSelector(_0x3db31b, {
        modelId: personReplacementWorkspaceProject.settings.replacementModelId,
        provider: resolveModelProvider(personReplacementWorkspaceProject.settings.replacementModelId),
        generationParams: personReplacementVideoParameterPolicy.generationParams,
        uiSchemaFieldState: personReplacementVideoParameterPolicy.uiSchemaFieldState,
        providerProfileId: personReplacementWorkspaceProject.settings.replacementVideoProviderProfileId,
        providerProfileIdByModel: personReplacementWorkspaceProject.settings.replacementVideoProviderProfileIdByModel,
        referenceCounts: _0x345be5.slotState.referenceCounts,
        showSchemaControls: true,
        allowedModelIds: PERSON_REPLACEMENT_VIDEO_MODEL_IDS,
        documentObject: documentObject,
        windowObject: windowObject,
        floatingMenuHost: element_313f9e,
        modelSubmenuPlacement: "viewport-auto-up",
        schemaPopupPlacement: "viewport-auto-up",
        onChange: ({
          modelId: _0x1614ec,
          generationParams: _0x2e4703,
          providerProfileId: _0x32a236,
          providerProfileIdByModel: _0x53f021
        }) => {
          const personReplacementVideoParameterPolicy2 = resolvePersonReplacementVideoParameterPolicy({
            modelId: _0x1614ec,
            inputMode: personReplacementWorkspaceProject.settings.replacementVideoInputMode,
            generationParams: _0x2e4703,
            resetModeDefaults: _0x1614ec !== personReplacementWorkspaceProject.settings.replacementModelId
          });
          personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
            ...personReplacementWorkspaceProject,
            settings: {
              ...personReplacementWorkspaceProject.settings,
              replacementModelId: _0x1614ec,
              replacementVideoGenerationParams: personReplacementVideoParameterPolicy2.generationParams,
              replacementVideoProviderProfileId: _0x32a236,
              replacementVideoProviderProfileIdByModel: _0x53f021
            }
          });
          const _0x362573 = element_313f9e?.querySelector?.("[data-person-replacement-video-reference-inputs]");
          if (_0x362573) {
            const referenceInputsHtml = personReplacementIdentityPresentation.buildVideo(personReplacementWorkspaceProject, personReplacementVideoPresentation.build(personReplacementWorkspaceProject)).referenceInputsHtml;
            const _0x2e8454 = typeof _0x362573.cloneNode === "function" ? _0x362573.cloneNode(false) : null;
            if (_0x2e8454) {
              _0x2e8454.innerHTML = referenceInputsHtml;
            }
            if (!_0x2e8454 || !reconcilePersonReplacementReferenceInputs({
              currentInputs: _0x362573,
              nextInputs: _0x2e8454
            })) {
              _0x362573.innerHTML = referenceInputsHtml;
            }
          }
          _0x25dce3("video-model");
          _0x243da1?.sync();
        }
      });
      _0x3c5dc1.push(_0x555279);
    }
    const _0x4992f4 = personReplacementWorkspaceProject.workspace.step === 1 ? {
      panel: element_313f9e?.querySelector?.(".story-asset-detail-panel .story-asset-prompt-field"),
      modelSetting: "characterImageModelId",
      providerSetting: "characterImageProvider",
      profileSetting: "characterImageProviderProfileId",
      memorySetting: "characterImageProviderProfileIdByModel"
    } : personReplacementWorkspaceProject.workspace.step === 2 ? {
      panel: element_313f9e?.querySelector?.(".person-replacement-image-generation-panel .person-replacement-prompt-input-wrapper"),
      modelSetting: "replacementImageModelId",
      providerSetting: "replacementImageProvider",
      profileSetting: "replacementImageProviderProfileId",
      memorySetting: "replacementImageProviderProfileIdByModel"
    } : personReplacementWorkspaceProject.workspace.step === 3 ? {
      panel: element_313f9e?.querySelector?.(".person-replacement-video-generation-panel .person-replacement-prompt-input-wrapper"),
      modelSetting: "replacementModelId",
      providerSetting: "",
      profileSetting: "replacementVideoProviderProfileId",
      memorySetting: "replacementVideoProviderProfileIdByModel"
    } : null;
    if (_0x4992f4?.panel) {
      _0x243da1 = createModelProviderProfileControl({
        panel: _0x4992f4.panel,
        getNodeData: () => ({
          model: personReplacementWorkspaceProject.settings[_0x4992f4.modelSetting],
          provider: _0x4992f4.providerSetting ? personReplacementWorkspaceProject.settings[_0x4992f4.providerSetting] : resolveModelProvider(personReplacementWorkspaceProject.settings[_0x4992f4.modelSetting]),
          providerProfileId: personReplacementWorkspaceProject.settings[_0x4992f4.profileSetting],
          providerProfileIdByModel: personReplacementWorkspaceProject.settings[_0x4992f4.memorySetting]
        }),
        onChange: _0x42b10a => {
          if (_0x4992f4.profileSetting === "replacementVideoProviderProfileId" && _0x555279?.applyProviderProfilePatch?.(_0x42b10a)) {
            return;
          }
          personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
            ...personReplacementWorkspaceProject,
            settings: {
              ...personReplacementWorkspaceProject.settings,
              [_0x4992f4.profileSetting]: _0x42b10a.providerProfileId,
              [_0x4992f4.memorySetting]: _0x42b10a.providerProfileIdByModel
            }
          });
          _0x25dce3("provider-profile");
          _0x243da1?.sync();
        }
      });
      _0x3c5dc1.push({
        destroy: () => _0x243da1?.remove()
      });
    }
  };
  const _0x56195f = _0x38da33 => {
    const selectedShot = personReplacementImagePresentation.build(personReplacementWorkspaceProject).selectedShot;
    if (!_0x38da33 || !selectedShot) {
      return null;
    }
    const text = normalizeText(personReplacementWorkspaceProject.id);
    const text2 = normalizeText(selectedShot.id);
    const _0x2c2af0 = () => normalizeText(personReplacementWorkspaceProject.id) === text ? personReplacementWorkspaceProject.shots.find(_0x10b2a3 => normalizeText(_0x10b2a3.id) === text2) : null;
    return {
      nodeId: "person-replacement-image:" + text2,
      promptEl: _0x38da33,
      keepAssetMentionPills: true,
      _data: {
        type: "ai-image",
        model: personReplacementWorkspaceProject.settings.replacementImageModelId,
        provider: resolveModelProvider(personReplacementWorkspaceProject.settings.replacementImageModelId, personReplacementWorkspaceProject.settings.replacementImageProvider)
      },
      getMentionMenuPages: () => [{
        id: "assets",
        label: "素材",
        icon: "assets"
      }],
      getMentionMenuDefaultPage: () => "assets",
      getMentionCandidates: ({
        query = ""
      } = {}) => buildPersonReplacementPromptMentionCandidates(personReplacementWorkspaceProject, {
        query: query,
        shot: _0x2c2af0()
      }),
      getMentionVisual: ({
        mention: _0x850a75,
        pill: _0xfb239e
      } = {}) => {
        const _0x305508 = _0x850a75?.thumbUrl ? _0x850a75 : resolvePersonReplacementPromptMentionRef(_0xfb239e, {
          project: personReplacementWorkspaceProject,
          shot: _0x2c2af0()
        });
        return {
          thumbUrl: normalizeMediaUrl(_0x305508?.thumbUrl || _0x305508?.url),
          iconType: "image"
        };
      },
      commitPromptHtml: _0x141492 => {
        if (!_0x2c2af0()) {
          return;
        }
        personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
          ...personReplacementWorkspaceProject,
          shots: personReplacementWorkspaceProject.shots.map(_0x23c4ac => normalizeText(_0x23c4ac.id) === text2 ? {
            ..._0x23c4ac,
            imagePrompt: sanitizePromptHtmlForCommit(_0x141492)
          } : _0x23c4ac)
        });
        _0x25dce3("image-prompt");
      },
      getPromptHtml: () => normalizeText(_0x2c2af0()?.imagePrompt)
    };
  };
  const _0x31240a = () => {
    _0x474de2?.();
    _0x474de2 = null;
    if (personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 2) {
      return;
    }
    const _0x20e1b1 = element_313f9e?.querySelector?.("[data-person-replacement-field=\"image-prompt\"][contenteditable=\"true\"]");
    const _0x511fbe = _0x56195f(_0x20e1b1);
    if (!_0x511fbe) {
      return;
    }
    const _0x5ec6e8 = bindPromptMentionHost(_0x511fbe);
    _0x474de2 = () => _0x5ec6e8?.destroy?.();
  };
  const _0x86c4ac = () => {
    _0x2e818c?.();
    _0x2e818c = null;
    if (personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 2) {
      return;
    }
    const element_6ccbb4 = element_313f9e?.querySelector?.(".person-replacement-middle-preview-slide:not(.person-replacement-middle-preview-slide--outgoing) [data-person-replacement-keyframe-stage] > img") || element_313f9e?.querySelector?.("[data-person-replacement-keyframe-stage] > img");
    if (!element_6ccbb4) {
      return;
    }
    const _0x5bfdaf = () => syncPersonReplacementImageStageFrame(element_6ccbb4);
    if (element_6ccbb4.complete && Number(element_6ccbb4.naturalWidth) > 0) {
      _0x5bfdaf();
    } else {
      element_6ccbb4.addEventListener?.("load", _0x5bfdaf, {
        once: true
      });
    }
    const parentElement = element_6ccbb4.closest?.("[data-person-replacement-keyframe-stage]")?.parentElement;
    const ResizeObserver = windowObject?.ResizeObserver;
    const _0x43a921 = typeof ResizeObserver === "function" ? new ResizeObserver(_0x5bfdaf) : null;
    _0x43a921?.observe?.(parentElement);
    windowObject?.addEventListener?.("resize", _0x5bfdaf);
    _0x2e818c = () => {
      element_6ccbb4.removeEventListener?.("load", _0x5bfdaf);
      _0x43a921?.disconnect?.();
      windowObject?.removeEventListener?.("resize", _0x5bfdaf);
    };
  };
  const personReplacementBatchGenerationController = createPersonReplacementBatchGenerationController({
    getProject: () => personReplacementWorkspaceProject,
    buildImagePresentation: _0x1473dc => personReplacementImagePresentation.build(_0x1473dc),
    getCharacterAppearance: getCharacterAppearance,
    runRequest: (..._0xb367ae) => _0x28d621(..._0xb367ae),
    requestRender: () => _0x3567fe(),
    refreshShotSelectionControls: () => _0xe6442a(),
    resolveCharacterImageBatchConcurrency: _0x1b77c5(_0x4b5931.RESOLVE_CHARACTER_IMAGE_BATCH_CONCURRENCY),
    onGenerateReplacementImageRequested: _0x1b77c5(_0x4b5931.GENERATE_REPLACEMENT_IMAGE),
    onCancelReplacementImageRequested: _0x1b77c5(_0x4b5931.CANCEL_REPLACEMENT_IMAGE),
    onGenerateReplacementVideoRequested: _0x1b77c5(_0x4b5931.GENERATE_REPLACEMENT_VIDEO),
    onCancelReplacementVideoRequested: _0x1b77c5(_0x4b5931.CANCEL_REPLACEMENT_VIDEO),
    onGenerateCharacterImageRequested: _0x1b77c5(_0x4b5931.GENERATE_CHARACTER_IMAGE),
    onGenerationBatchCompleted: _0x1b77c5(_0x4b5931.COMPLETE_GENERATION_BATCH),
    windowObject: windowObject
  });
  const {
    cancelAssetBatch: cancelAssetBatch,
    cancelShotBatch: cancelShotBatch,
    destroy: destroy3,
    getAssetRenderState: getAssetRenderState,
    getShotRenderState: getShotRenderState,
    isShotBatchForCurrentProject: isShotBatchForCurrentProject,
    runAssetBatch: runAssetBatch,
    runShotBatch: runShotBatch
  } = personReplacementBatchGenerationController;
  const _0x2106d9 = () => {
    const shotRenderState = getShotRenderState();
    const assetRenderState = getAssetRenderState();
    return personReplacementShotCutSession.getWorkspacePresentation({
      shotBatchGenerationActive: shotRenderState.active,
      shotBatchGenerationLabel: shotRenderState.label,
      shotBatchGeneratingShotIds: shotRenderState.generatingShotIds,
      shotBatchCancelRequested: shotRenderState.cancelRequested,
      assetBatchGenerationActive: assetRenderState.active,
      assetBatchGenerationLabel: assetRenderState.label,
      assetBatchGeneratingCharacterIds: assetRenderState.generatingCharacterIds,
      assetBatchCancelRequested: assetRenderState.cancelRequested,
      canvasSyncPending: _0x200819,
      canvasSyncScope: _0xfdff29,
      composeOutputPending: _0x28c81f,
      exportOutputPending: _0x480d58,
      canvasSyncOverlayInline: false,
      assetLibraryDisclosure: workspaceAssetLibraryDisclosure,
      assetUploadPendingKinds: ["character", "scene", "audio"].filter(_0x378c12 => set.has(_0x1877c1(_0x378c12))),
      voiceLibraryTargetCharacterId: _0x2281fc,
      promptEnhancementModel: _0x15c74b(_0x4b5931.GET_PROMPT_ENHANCEMENT_MODEL) || {}
    });
  };
  const _0x469440 = () => {
    const element_450a1f = element_313f9e?.querySelector?.("#person-replacement-shot-cut-smart-detect-panel");
    if (!element_450a1f?.style) {
      return false;
    }
    const _0x6b656 = Number(windowObject?.innerWidth || documentObject?.documentElement?.clientWidth) || 0;
    if (_0x6b656 <= 720) {
      ["top", "right", "bottom", "left"].forEach(_0x3588ce => {
        element_450a1f.style.removeProperty?.(_0x3588ce);
      });
      return true;
    }
    const _0x33ad22 = element_313f9e?.querySelector?.("[data-person-replacement-action=\"toggle-shot-cut-smart-detect\"]");
    const _0x530239 = _0x33ad22?.getBoundingClientRect?.();
    const _0x795860 = element_450a1f.getBoundingClientRect?.();
    if (!_0x530239 || !_0x795860) {
      return false;
    }
    const _0x2c0a41 = Number(windowObject?.innerHeight || documentObject?.documentElement?.clientHeight) || 0;
    const _0x5b4142 = 16;
    const _0x30a283 = 8;
    const _0x4f8c88 = Math.max(_0x5b4142, Math.min(_0x6b656 - _0x795860.width - _0x5b4142, _0x530239.right - _0x795860.width));
    const _0x1842de = _0x530239.bottom + _0x30a283;
    const _0x42987f = _0x1842de + _0x795860.height <= _0x2c0a41 - _0x5b4142 ? _0x1842de : Math.max(_0x5b4142, _0x530239.top - _0x795860.height - _0x30a283);
    element_450a1f.style.setProperty?.("top", _0x42987f + "px");
    element_450a1f.style.setProperty?.("right", "auto");
    element_450a1f.style.setProperty?.("bottom", "auto");
    element_450a1f.style.setProperty?.("left", _0x4f8c88 + "px");
    return true;
  };
  const _0x21abb0 = () => {
    if (workspaceState.isSmartDetectOpen) {
      _0x469440();
    }
  };
  const _0x4f4afb = _0x353885 => {
    const _0x13b72c = documentObject?.createElement?.("div");
    if (!_0x13b72c) {
      return null;
    }
    _0x13b72c.innerHTML = String(_0x353885 || "").trim();
    return _0x13b72c.firstElementChild;
  };
  const _0x439074 = () => {
    const element_440e3d = element_313f9e?.querySelector?.("[data-person-replacement-compare-card=\"replacement\"] .person-replacement-compare-media-frame");
    if (!element_440e3d) {
      return false;
    }
    element_440e3d.classList?.toggle?.("img-preview-loading", _0x28c81f);
    element_440e3d.setAttribute?.("aria-busy", String(_0x28c81f));
    if (_0x28c81f) {
      element_440e3d.setAttribute?.("inert", "");
    } else {
      element_440e3d.removeAttribute?.("inert");
    }
    const _0x50d2a9 = element_440e3d.querySelector?.(".story-asset-loading-overlay");
    if (_0x28c81f && !_0x50d2a9) {
      const _0x34ef77 = _0x4f4afb(renderWorkspaceAssetLoadingOverlay({
        title: "视频合成中",
        description: "正在合成替换片段，完成后会自动显示完整视频。"
      }));
      if (_0x34ef77) {
        element_440e3d.appendChild?.(_0x34ef77);
      }
    } else if (!_0x28c81f) {
      _0x50d2a9?.remove?.();
    }
    return true;
  };
  const _0x3c39c1 = (element_71e028, _0x28c1bb) => {
    if (!element_71e028) {
      return;
    }
    try {
      element_71e028.inert = _0x28c1bb;
    } catch {
      if (_0x28c1bb) {
        element_71e028.setAttribute?.("inert", "");
      } else {
        element_71e028.removeAttribute?.("inert");
      }
    }
    if (_0x28c1bb) {
      element_71e028.setAttribute?.("inert", "");
    } else {
      element_71e028.removeAttribute?.("inert");
    }
  };
  const _0x19ba31 = ({
    restoreFocus = true
  } = {}) => {
    map.forEach((_0x15224a, _0x2d7bcc) => {
      _0x3c39c1(_0x2d7bcc, _0x15224a);
    });
    map.clear();
    _0x5667ff?.remove?.();
    _0x5667ff = null;
    documentObject?.body?.classList?.remove?.("person-replacement-canvas-sync-active");
    element_313f9e?.classList?.remove?.("is-canvas-sync-pending");
    element_313f9e?.setAttribute?.("aria-busy", "false");
    if (restoreFocus && element_313f9e?.hidden === false && element_1a0af6 && element_1a0af6.isConnected !== false && typeof element_1a0af6.focus === "function") {
      try {
        element_1a0af6.focus({
          preventScroll: true
        });
      } catch {
        element_1a0af6.focus();
      }
    }
    element_1a0af6 = null;
  };
  const _0x2b4d89 = ({
    captureFocus = false
  } = {}) => {
    if (!_0x200819) {
      _0x19ba31();
      return;
    }
    const body = documentObject?.body;
    if (!body) {
      return;
    }
    if (captureFocus) {
      const activeElement = documentObject?.activeElement;
      element_1a0af6 = element_313f9e?.contains?.(activeElement) ? activeElement : null;
    }
    if (!_0x5667ff) {
      _0x5667ff = _0x4f4afb(personReplacementShellPresentation.renderCanvasSyncLoadingOverlay({
        canvasSyncPending: true
      }));
      if (_0x5667ff) {
        body.appendChild?.(_0x5667ff);
      }
    }
    Array.from(body.children || []).forEach(_0x29cd3f => {
      if (_0x29cd3f === _0x5667ff) {
        return;
      }
      if (!map.has(_0x29cd3f)) {
        map.set(_0x29cd3f, Boolean(_0x29cd3f?.inert || _0x29cd3f?.hasAttribute?.("inert")));
      }
      _0x3c39c1(_0x29cd3f, true);
    });
    documentObject.body?.classList?.add?.("person-replacement-canvas-sync-active");
    element_313f9e?.classList?.add?.("is-canvas-sync-pending");
    element_313f9e?.setAttribute?.("aria-busy", "true");
    try {
      _0x5667ff?.focus?.({
        preventScroll: true
      });
    } catch {
      _0x5667ff?.focus?.();
    }
  };
  const _0x103db8 = () => "[data-person-replacement-shot-timeline-scroll]";
  const _0x539d94 = (_0x3f67f2, _0x1872a9) => {
    const map4 = new Map(Array.from(_0x1872a9?.querySelectorAll?.("[data-person-replacement-shot-card=\"true\"]") || []).map(_0x1d8fcd => [normalizeText(_0x1d8fcd.dataset?.shotId), _0x1d8fcd]));
    Array.from(_0x3f67f2?.querySelectorAll?.("[data-person-replacement-shot-card=\"true\"]") || []).forEach(element_3b5fdf => {
      const _0x1c1568 = map4.get(normalizeText(element_3b5fdf.dataset?.shotId));
      if (!_0x1c1568) {
        return;
      }
      element_3b5fdf.className = _0x1c1568.className;
      ["aria-current", "aria-pressed"].forEach(_0x2535f2 => {
        const _0x49f297 = _0x1c1568.getAttribute?.(_0x2535f2);
        if (_0x49f297 == null) {
          element_3b5fdf.removeAttribute?.(_0x2535f2);
        } else {
          element_3b5fdf.setAttribute?.(_0x2535f2, _0x49f297);
        }
      });
    });
  };
  const _0x2d2a81 = _0x215ca6 => {
    const text = normalizeText(personReplacementWorkspaceProject.workspace.selectedShotId);
    Array.from(_0x215ca6?.querySelectorAll?.("[data-person-replacement-shot-card=\"true\"]") || []).forEach(element_1cbb90 => {
      const _0x17c52e = normalizeText(element_1cbb90.dataset?.shotId) === text;
      element_1cbb90.classList?.toggle?.("is-selected", _0x17c52e);
      element_1cbb90.setAttribute?.("aria-current", String(_0x17c52e));
    });
  };
  const _0x4c4c18 = () => {
    hide();
    _0x1682cd();
    _0x3c5dc1.forEach(_0x10c1f0 => _0x10c1f0?.destroy?.());
    _0x3c5dc1 = [];
    destroySourcePlaybackBindings();
    _0x474de2?.();
    _0x474de2 = null;
    _0x2e818c?.();
    _0x2e818c = null;
  };
  const _0x1f31f8 = () => {
    const _0x2c309a = personReplacementWorkspaceProject.workspace.step === 2 && !workspaceState.isOpen;
    syncAfterRender({
      manualSelectionSurfaceActive: _0x2c309a
    });
  };
  const _0x3fa3b8 = _0x2af816 => {
    const _0x201047 = Number(_0x2af816?.scrollLeft) || 0;
    const _0x33a54a = Number(_0x2af816?.scrollTop) || 0;
    const overflowAnchor = _0x2af816?.style?.overflowAnchor || "";
    _0x2af816?.style?.setProperty?.("overflow-anchor", "none");
    const _0x3f574b = () => {
      if (!_0x2af816) {
        return;
      }
      _0x2af816.scrollLeft = _0x201047;
      _0x2af816.scrollTop = _0x33a54a;
    };
    return () => {
      _0x3f574b();
      const _0x36d70c = () => {
        _0x3f574b();
        if (overflowAnchor) {
          _0x2af816?.style?.setProperty?.("overflow-anchor", overflowAnchor);
        } else {
          _0x2af816?.style?.removeProperty?.("overflow-anchor");
        }
      };
      if (typeof windowObject?.requestAnimationFrame === "function") {
        windowObject.requestAnimationFrame(_0x36d70c);
      } else {
        _0x36d70c();
      }
    };
  };
  const _0x1b5dae = (_0x414253, _0x2e676c = personReplacementWorkspaceProject.workspace.selectedShotId) => {
    const shotRenderState = getShotRenderState();
    const _0x3f8608 = _0x4f4afb(personReplacementShotTimelinePresentation.renderTimeline(personReplacementWorkspaceProject, {
      allowCutEditing: true,
      mode: "image",
      isBatchGenerating: shotRenderState.active,
      batchGenerationLabel: shotRenderState.label,
      batchGeneratingShotIds: shotRenderState.generatingShotIds,
      batchCancelRequested: shotRenderState.cancelRequested
    }));
    const _0x4c2076 = _0x3f8608?.querySelector?.("[data-person-replacement-shot-timeline-scroll]");
    if (!_0x414253 || !_0x4c2076) {
      return false;
    }
    const _0x5f088a = _0x3fa3b8(_0x414253);
    const _0x2df3ba = reconcilePersonReplacementShotTimelineCard({
      currentScroller: _0x414253,
      nextScroller: _0x4c2076,
      shotId: _0x2e676c
    });
    if (!_0x2df3ba) {
      _0x5f088a();
      return false;
    }
    _0x2d2a81(_0x414253);
    _0x5f088a();
    return true;
  };
  const _0xe6442a = () => {
    if (personReplacementWorkspaceProject.workspace.view !== "project" || ![2, 3].includes(personReplacementWorkspaceProject.workspace.step) || workspaceState.isOpen) {
      return false;
    }
    const _0x36538b = personReplacementWorkspaceProject.workspace.step === 3;
    const shotRenderState = getShotRenderState();
    syncPersonReplacementPromptModeControl(element_313f9e, personReplacementWorkspaceProject, shotRenderState.generatingShotIds);
    const _0x3113ec = element_313f9e?.querySelector?.(".person-replacement-shot-timeline");
    const _0x2d9c18 = _0x4f4afb(personReplacementShotTimelinePresentation.renderTimeline(personReplacementWorkspaceProject, {
      allowCutEditing: !_0x36538b,
      mode: _0x36538b ? "video" : "image",
      isBatchGenerating: shotRenderState.active,
      batchGenerationLabel: shotRenderState.label,
      batchGeneratingShotIds: shotRenderState.generatingShotIds,
      batchCancelRequested: shotRenderState.cancelRequested
    }));
    const _0x36a440 = _0x3113ec?.querySelector?.("[data-person-replacement-shot-timeline-scroll]");
    const _0x1ba278 = _0x2d9c18?.querySelector?.("[data-person-replacement-shot-timeline-scroll]");
    const _0x3d87af = element_313f9e?.querySelector?.(_0x36538b ? "[data-person-replacement-action=\"generate-replacement-video\"]" : "[data-person-replacement-action=\"generate-replacement-image\"]");
    const _0x5268b9 = _0x2106d9();
    const _0x146c71 = _0x36538b ? personReplacementVideoPresentation.build(personReplacementWorkspaceProject) : personReplacementImagePresentation.build(personReplacementWorkspaceProject, _0x5268b9.shotBatchGeneratingShotIds);
    const _0x27e5ab = _0x4f4afb(_0x36538b ? personReplacementVideoPresentation.renderGenerateButton(personReplacementWorkspaceProject, {
      presentation: _0x146c71,
      ..._0x5268b9
    }) : personReplacementImagePresentation.renderGenerateButton(personReplacementWorkspaceProject, {
      presentation: _0x146c71,
      ..._0x5268b9
    }));
    if (!_0x3113ec || !_0x2d9c18 || !_0x36a440 || !_0x1ba278 || !_0x3d87af || !_0x27e5ab || typeof _0x3113ec.replaceWith !== "function" || typeof _0x3d87af.replaceWith !== "function") {
      return false;
    }
    const _0xc640e0 = _0x3fa3b8(_0x36a440);
    if (!reconcilePersonReplacementShotCardList({
      currentList: _0x36a440,
      nextList: _0x1ba278
    })) {
      _0xc640e0();
      return false;
    }
    reconcileElementTree(_0x3113ec, _0x2d9c18, {
      preserveChildNodes: true,
      preserveSelector: "[data-person-replacement-shot-timeline-scroll]"
    });
    reconcileElementTree(_0x3d87af, _0x27e5ab, {
      preserveChildNodes: true
    });
    _0xc640e0();
    _0x491710?.refresh();
    return true;
  };
  const _0x41e6ad = () => {
    if (personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 5 || workspaceState.isOpen) {
      return false;
    }
    const _0x15ff28 = element_313f9e?.querySelector?.(".person-replacement-preview-shot-rail");
    const _0x2fb356 = _0x4f4afb(personReplacementCompositePreviewPresentation.renderRail(buildPersonReplacementCompositePreviewSnapshot(personReplacementWorkspaceProject)));
    const _0xd062a9 = element_313f9e?.querySelector?.(".person-replacement-preview-actions--toolbar");
    const _0x111750 = _0x4f4afb(personReplacementShellPresentation.renderToolbarActions(personReplacementWorkspaceProject, _0x2106d9()));
    const _0x3290a9 = _0x15ff28?.querySelector?.(".person-replacement-preview-shot-list");
    const _0x2dc15d = _0x2fb356?.querySelector?.(".person-replacement-preview-shot-list");
    if (!_0x15ff28 || !_0x2fb356 || !_0xd062a9 || !_0x111750 || typeof _0x15ff28.replaceWith !== "function" || typeof _0xd062a9.replaceWith !== "function") {
      return false;
    }
    const _0x1dd5de = _0x3290a9 && _0x2dc15d ? _0x3fa3b8(_0x3290a9) : null;
    if (_0x3290a9 && _0x2dc15d) {
      if (!reconcilePersonReplacementShotCardList({
        currentList: _0x3290a9,
        nextList: _0x2dc15d
      })) {
        _0x1dd5de?.();
        return false;
      }
      _0x2dc15d.replaceWith(_0x3290a9);
    }
    _0x15ff28.replaceWith(_0x2fb356);
    _0xd062a9.replaceWith(_0x111750);
    _0x1dd5de?.();
    return true;
  };
  const _0x3175d8 = () => {
    if (personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 5 || workspaceState.isOpen) {
      return false;
    }
    const _0x5008c2 = element_313f9e?.querySelector?.("[data-person-replacement-composite-preview]");
    const _0x4772ce = _0x4f4afb(renderCompositePreview(personReplacementWorkspaceProject, _0x2106d9()));
    const _0x528d4f = _0x5008c2?.querySelector?.(".person-replacement-preview-shot-list");
    const _0x20ef81 = _0x4772ce?.querySelector?.(".person-replacement-preview-shot-list");
    if (!_0x5008c2 || !_0x4772ce || !_0x528d4f || !_0x20ef81 || typeof _0x5008c2.replaceWith !== "function" || typeof _0x20ef81.replaceWith !== "function") {
      return false;
    }
    const _0x545094 = _0x3fa3b8(_0x528d4f);
    if (!reconcilePersonReplacementShotCardList({
      currentList: _0x528d4f,
      nextList: _0x20ef81
    })) {
      _0x545094();
      return false;
    }
    _0x20ef81.replaceWith(_0x528d4f);
    hide();
    _0x55111a();
    _0x30afb2();
    _0x5008c2.replaceWith(_0x4772ce);
    _0x545094();
    _0x4a5835();
    return true;
  };
  const _0x131c7a = ({
    refreshTimelineCard = false,
    timelineShotId = personReplacementWorkspaceProject.workspace.selectedShotId
  } = {}) => {
    if (personReplacementWorkspaceProject.workspace.view !== "project" || ![2, 3].includes(personReplacementWorkspaceProject.workspace.step) || workspaceState.isOpen) {
      return false;
    }
    const _0x4bde01 = element_313f9e?.querySelector?.(".person-replacement-production-page");
    const _0x2e5bdd = personReplacementWorkspaceProject.workspace.step === 3;
    const _0xcfd71b = _0x2106d9();
    const _0x252b6d = _0x4f4afb(_0x2e5bdd ? personReplacementVideoPresentation.render(personReplacementWorkspaceProject, _0xcfd71b) : personReplacementImagePresentation.render(personReplacementWorkspaceProject, {
      ..._0xcfd71b,
      omitShotTimeline: true
    }));
    const _0x101eee = _0x103db8();
    const _0x48d030 = _0x4bde01?.querySelector?.(_0x101eee);
    const _0x486b0d = _0x252b6d?.querySelector?.(_0x101eee);
    const _0x14566f = _0x4bde01?.querySelector?.(".person-replacement-middle-layout");
    const _0x1c9181 = _0x252b6d?.querySelector?.(".person-replacement-middle-layout");
    const _0x5b2b1f = _0x14566f?.querySelector?.("[data-person-replacement-shot-timeline-stage]");
    if (_0x2e5bdd) {
      if (!_0x4bde01 || !_0x252b6d || !_0x48d030 || !_0x486b0d) {
        return false;
      }
      const _0x121c8c = _0x3fa3b8(_0x48d030);
      if (!reconcilePersonReplacementVideoShotSelection({
        currentPage: _0x4bde01,
        nextPage: _0x252b6d
      })) {
        return false;
      }
      _0x4c4c18();
      _0x121c8c();
      _0x1f31f8();
      _0x31240a();
      _0x2a3e0c();
      _0x247681();
      return true;
    }
    if (!_0x48d030 || !_0x14566f || !_0x1c9181 || !_0x5b2b1f) {
      return false;
    }
    if (refreshTimelineCard && !_0x1b5dae(_0x48d030, timelineShotId)) {
      return false;
    }
    if (!refreshTimelineCard) {
      _0x2d2a81(_0x48d030);
    }
    hide();
    _0x474de2?.();
    _0x474de2 = null;
    if (!reconcilePersonReplacementImageShotSelection({
      currentPage: _0x4bde01,
      nextPage: _0x252b6d
    })) {
      return false;
    }
    _0x1f31f8();
    _0x31240a();
    _0x86c4ac();
    return true;
  };
  const _0xdba29c = () => {
    if (personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 3 || workspaceState.isOpen || personReplacementVideoPlaybackController.isClipActive()) {
      return false;
    }
    const _0x154959 = element_313f9e?.querySelector?.(".person-replacement-production-page");
    const _0x9e0e41 = _0x4f4afb(personReplacementVideoPresentation.render(personReplacementWorkspaceProject, _0x2106d9()));
    const _0x455e74 = _0x154959?.querySelector?.("[data-person-replacement-video-playback-stage=\"source\"]");
    const _0x416896 = _0x9e0e41?.querySelector?.("[data-person-replacement-video-playback-stage=\"source\"]");
    const shouldReusePersonReplacementVideoPlaybackStage2 = shouldReusePersonReplacementVideoPlaybackStage(_0x455e74, _0x416896);
    const _0x520e18 = _0x154959?.querySelector?.(".person-replacement-video-reference-assets");
    const _0x522b38 = _0x9e0e41?.querySelector?.(".person-replacement-video-reference-assets");
    const _0x2a2e60 = _0x154959?.querySelector?.("[data-person-replacement-shot-timeline-stage]");
    const _0x1d6a8a = _0x9e0e41?.querySelector?.("[data-person-replacement-shot-timeline-stage]");
    const _0x4d94a6 = _0x2a2e60?.querySelector?.(".person-replacement-shot-timeline-scroll");
    const _0x2cb5bc = _0x1d6a8a?.querySelector?.(".person-replacement-shot-timeline-scroll");
    const _0xba0c67 = _0x154959?.querySelector?.(".person-replacement-video-generation-panel");
    const _0x219974 = _0x9e0e41?.querySelector?.(".person-replacement-video-generation-panel");
    const _0x341e44 = _0xba0c67?.querySelector?.("[data-person-replacement-video-reference-inputs]");
    const _0x452e04 = _0x219974?.querySelector?.("[data-person-replacement-video-reference-inputs]");
    const _0x461091 = _0xba0c67?.querySelector?.("[data-person-replacement-field=\"video-prompt\"][contenteditable=\"true\"]");
    const _0x3b7189 = _0x219974?.querySelector?.("[data-person-replacement-field=\"video-prompt\"][contenteditable=\"true\"]");
    const _0xbdf989 = _0xba0c67?.querySelector?.("[data-person-replacement-video-playback-stage=\"result\"]");
    const _0x2e1f0e = _0x219974?.querySelector?.("[data-person-replacement-video-playback-stage=\"result\"]");
    const shouldReusePersonReplacementVideoPlaybackStage3 = shouldReusePersonReplacementVideoPlaybackStage(_0xbdf989, _0x2e1f0e) && typeof _0x2e1f0e?.replaceWith === "function";
    const _0x5e89be = _0x154959?.querySelector?.(".person-replacement-step-footer");
    const _0x446cd0 = _0x9e0e41?.querySelector?.(".person-replacement-step-footer");
    const _0x27b4a4 = [...(!shouldReusePersonReplacementVideoPlaybackStage2 ? [[_0x154959?.querySelector?.(".person-replacement-middle-preview-slide"), _0x9e0e41?.querySelector?.(".person-replacement-middle-preview-slide")]] : []), [_0x2a2e60, _0x1d6a8a], [_0xba0c67, _0x219974], [_0x5e89be, _0x446cd0]];
    if (!_0x154959 || !_0x9e0e41 || !_0x4d94a6 || !_0x2cb5bc || !_0x520e18 || !_0x522b38 || !_0x341e44 || !_0x452e04 || !_0x461091 || !_0x3b7189 || _0x27b4a4.some(([_0x58ab28, _0x52bb30]) => !_0x58ab28 || !_0x52bb30 || typeof _0x58ab28.replaceWith !== "function")) {
      return false;
    }
    const _0x57cd45 = _0x3fa3b8(_0x4d94a6);
    if (!reconcilePersonReplacementShotCardList({
      currentList: _0x4d94a6,
      nextList: _0x2cb5bc
    })) {
      _0x57cd45();
      return false;
    }
    hide();
    reconcileElementTree(_0x520e18, _0x522b38, {
      preserveChildNodes: true
    });
    if (!shouldReusePersonReplacementVideoPlaybackStage3) {
      personReplacementVideoPlaybackController.destroyRole("result");
    }
    if (!shouldReusePersonReplacementVideoPlaybackStage2) {
      personReplacementVideoPlaybackController.destroyRole("source");
    }
    _0x27b4a4.forEach(([_0x2578da, _0x4208f6]) => {
      reconcileElementTree(_0x2578da, _0x4208f6, {
        preserveChildNodes: true,
        preserveSelector: "[data-person-replacement-result-history-menu], .person-replacement-shot-timeline-scroll, [data-aigen-video-model-selector], .person-replacement-prompt-input-wrapper" + (shouldReusePersonReplacementVideoPlaybackStage3 ? ", [data-person-replacement-video-playback-stage=\"result\"]" : "")
      });
    });
    _0x57cd45();
    _0x555279?.syncContext?.({
      ...resolvePersonReplacementVideoParameterPolicy({
        modelId: personReplacementWorkspaceProject.settings.replacementModelId,
        inputMode: personReplacementWorkspaceProject.settings.replacementVideoInputMode,
        generationParams: personReplacementWorkspaceProject.settings.replacementVideoGenerationParams
      }),
      referenceCounts: personReplacementVideoPresentation.build(personReplacementWorkspaceProject).slotState.referenceCounts
    });
    if (shouldReusePersonReplacementVideoPlaybackStage3) {
      _0x4996f5();
    } else {
      _0x247681({
        roles: ["result"],
        reset: false
      });
    }
    if (!shouldReusePersonReplacementVideoPlaybackStage2) {
      _0x247681({
        roles: ["source"],
        reset: false
      });
    }
    return true;
  };
  _0x53d4d4 = (_0x2c6a32, {
    timelineShotId = personReplacementWorkspaceProject.workspace.selectedShotId
  } = {}) => {
    const text = normalizeText(_0x2c6a32);
    if (personReplacementWorkspaceProject.workspace.step === 1 && ["asset-selection-mode", "asset-selection-cancel", "asset-selection-all", "asset-selection", "scene-asset-selection"].includes(text)) {
      return syncPersonReplacementAssetSelection(element_313f9e, renderAssetSettings(personReplacementWorkspaceProject, _0x2106d9()));
    }
    if (personReplacementWorkspaceProject.workspace.step === 2 && ["replacement-target-asset-select", "replacement-scene-asset-select", "target-appearance-preview-change"].includes(text)) {
      return syncPersonReplacementAssetSelection(element_313f9e, personReplacementImagePresentation.render(personReplacementWorkspaceProject, {
        ..._0x2106d9(),
        omitShotTimeline: true
      }), {
        targetRail: true
      });
    }
    if (personReplacementWorkspaceProject.workspace.step === 2 && ["person-mapping", "person-mapping-current-shot", "person-mapping-clear", "person-mapping-clear-reference"].includes(text)) {
      return _0x131c7a();
    }
    if (text === "shot-marquee" || text.startsWith("shot-selection")) {
      if (personReplacementWorkspaceProject.workspace.step === 5) {
        return _0x41e6ad();
      } else {
        return _0xe6442a();
      }
    }
    if (text === "video-input-mode" || text === "video-reference-change" || text === "replacement-video-result" || text === "replacement-video-reference" || text === "delete-replacement-video-result" || (text === "replacement-image-result" || text === "delete-replacement-image-result") && personReplacementWorkspaceProject.workspace.step === 3) {
      return _0xdba29c();
    }
    if ((text === "replacement-image-result" || text === "delete-replacement-image-result") && personReplacementWorkspaceProject.workspace.step === 2) {
      return _0x131c7a({
        refreshTimelineCard: true,
        timelineShotId: timelineShotId
      });
    }
    if (text === "shot-select") {
      if (personReplacementWorkspaceProject.workspace.step === 5) {
        return _0x3175d8();
      } else {
        return _0x131c7a();
      }
    }
    if (text === "replacement-image-reference" && personReplacementWorkspaceProject.workspace.step === 2) {
      return _0x131c7a({
        refreshTimelineCard: true
      });
    }
    if (text === "composite-full-video-select") {
      return _0x3175d8();
    }
    return false;
  };
  let _0x3567fe = () => {
    if (!element_313f9e || _0x4d9c06) {
      return;
    }
    _0x400219 = null;
    _0x50e3a9();
    _0x55111a();
    _0x1682cd();
    _0x30afb2();
    stopPlayback();
    clearPreviewMetadata();
    cancelFrameWait();
    workspaceState.pendingPreviewSeek = null;
    workspaceState.hoverPreviewActive = false;
    workspaceState.hoverPreviewTimeSec = null;
    cancelHoverPreview();
    _0x3c5dc1.forEach(_0xc0b71e => _0xc0b71e?.destroy?.());
    _0x3c5dc1 = [];
    destroySourcePlaybackBindings();
    _0x474de2?.();
    _0x474de2 = null;
    unmount();
    workspaceState.playheadElement = null;
    workspaceState.clockElement = null;
    element_313f9e.dataset.personReplacementView = personReplacementWorkspaceProject.workspace.view;
    element_313f9e.dataset.personReplacementStep = String(personReplacementWorkspaceProject.workspace.step);
    element_313f9e.innerHTML = personReplacementWorkspaceProject.workspace.view === "home" ? personReplacementShellPresentation.renderHome(personReplacementWorkspaceProject) : renderProject(personReplacementWorkspaceProject, _0x2106d9());
    restoreLayerState();
    _0x31240a();
    _0x86c4ac();
    _0x2a3e0c();
    _0x247681();
    _0x4a5835();
    mount();
    syncPreviewUi();
  };
  const _0x7544b9 = _0x4d238e => {
    const _0x1e8061 = Math.trunc(clamp(_0x4d238e, 1, 5, personReplacementWorkspaceProject.workspace.step));
    if (_0x1e8061 > personReplacementWorkspaceProject.workspace.step && _0x538898()) {
      _0x12c268("step-change", _0x1e8061);
      return cloneJson(personReplacementWorkspaceProject);
    }
    const personReplacementStepGate = getPersonReplacementStepGate(personReplacementWorkspaceProject, _0x1e8061);
    if (_0x1e8061 !== personReplacementWorkspaceProject.workspace.step && !personReplacementStepGate.allowed) {
      _0x12c268(personReplacementStepGate.reason, _0x1e8061);
      return cloneJson(personReplacementWorkspaceProject);
    }
    close({
      animate: false,
      renderWorkspace: false
    });
    return _0x5ad5fa({
      ...personReplacementWorkspaceProject,
      workspace: {
        ...personReplacementWorkspaceProject.workspace,
        step: _0x1e8061
      }
    }, "step-change");
  };
  const _0x3fcfe3 = _0x4813b6 => handleWorkspaceStepShortcut(_0x4813b6, {
    enabled: Boolean(element_313f9e && !element_313f9e.hidden && !_0x200819 && personReplacementWorkspaceProject.workspace.view === "project"),
    stepCount: PERSON_REPLACEMENT_STEPS.length,
    navigate: _0x7544b9
  });
  const _0x512fe6 = (_0x72a51b, _0x6ea04d = "") => {
    const _0x3e4b5e = _0x6ea04d ? [...personReplacementWorkspaceProject.characters, ...personReplacementWorkspaceProject.scenes].find(_0x2abd5e => _0x2abd5e.id === _0x6ea04d) : personReplacementWorkspaceProject.workspace.characterAssetTab === "scene" ? personReplacementWorkspaceProject.scenes.find(_0x1a9c99 => _0x1a9c99.id === personReplacementWorkspaceProject.workspace.selectedSceneId) : _0x4fa679();
    const workspaceAssetAppearances = getWorkspaceAssetAppearances(_0x3e4b5e);
    if (workspaceAssetAppearances.length < 2) {
      return;
    }
    const _0x5a5320 = Math.trunc(Number(personReplacementWorkspaceProject.workspace.assetAppearanceIndexes?.[_0x3e4b5e.id]) || 0);
    const _0x483d42 = (_0x5a5320 + _0x72a51b + workspaceAssetAppearances.length) % workspaceAssetAppearances.length;
    const _0x5310b4 = _0x72a51b > 0 ? "next" : "previous";
    const _0x15112d = _0x3e4b5e.id === (personReplacementWorkspaceProject.workspace.characterAssetTab === "scene" ? personReplacementWorkspaceProject.workspace.selectedSceneId : personReplacementWorkspaceProject.workspace.selectedCharacterId);
    const element_5b29a8 = element_313f9e?.querySelector?.(".story-asset-detail .story-asset-preview-slide")?.cloneNode?.(true);
    _0x5ad5fa({
      ...personReplacementWorkspaceProject,
      workspace: {
        ...personReplacementWorkspaceProject.workspace,
        assetAppearanceIndexes: {
          ...personReplacementWorkspaceProject.workspace.assetAppearanceIndexes,
          [_0x3e4b5e.id]: _0x483d42
        }
      }
    }, "appearance-change");
    if (!_0x15112d) {
      return;
    }
    const element_1c2dfd = element_313f9e?.querySelector?.(".story-asset-detail");
    const _0x5db5ae = element_1c2dfd?.querySelector?.(".story-asset-preview-slide");
    if (!element_1c2dfd || !_0x5db5ae) {
      return;
    }
    element_1c2dfd.classList.remove("is-sliding-next", "is-sliding-previous");
    if (element_5b29a8) {
      element_5b29a8.classList.remove("img-preview-loading");
      element_5b29a8.classList.add("story-asset-preview-slide--outgoing", "is-sliding-" + _0x5310b4);
      element_5b29a8.removeAttribute?.("aria-busy");
      element_5b29a8.setAttribute?.("aria-hidden", "true");
      element_5b29a8.querySelector?.(".img-loading-overlay")?.remove?.();
      _0x5db5ae.after?.(element_5b29a8);
      const _0x37b37d = () => element_5b29a8.remove?.();
      element_5b29a8.addEventListener?.("animationend", _0x37b37d, {
        once: true
      });
      windowObject?.setTimeout?.(_0x37b37d, 460);
    }
    element_1c2dfd.offsetWidth;
    element_1c2dfd.classList.add("is-sliding-" + _0x5310b4);
  };
  const _0x5b6c37 = _0x4e1996 => {
    const _0x24c063 = getPersonReplacementProjectAudioAssets(personReplacementWorkspaceProject).find(_0x425d7d => _0x425d7d.id === personReplacementWorkspaceProject.workspace.selectedAudioAssetId);
    const personReplacementVoiceLibraryBoundCharacters = getPersonReplacementVoiceLibraryBoundCharacters(personReplacementWorkspaceProject, _0x24c063);
    if (personReplacementVoiceLibraryBoundCharacters.length < 2) {
      return;
    }
    const _0x4386de = Math.max(0, personReplacementVoiceLibraryBoundCharacters.findIndex(_0x4991b9 => _0x4991b9.id === personReplacementWorkspaceProject.workspace.selectedCharacterId));
    const _0x529af7 = (_0x4386de + _0x4e1996 + personReplacementVoiceLibraryBoundCharacters.length) % personReplacementVoiceLibraryBoundCharacters.length;
    _0x5ad5fa({
      ...personReplacementWorkspaceProject,
      workspace: {
        ...personReplacementWorkspaceProject.workspace,
        selectedCharacterId: personReplacementVoiceLibraryBoundCharacters[_0x529af7].id
      }
    }, "audio-bound-character-change");
  };
  const _0x2a23cd = _0x585982 => {
    const _0x27be06 = () => {
      Array.from(element_313f9e?.querySelectorAll?.("[data-person-replacement-shot-card=\"true\"]") || []).find(_0x4fccb8 => _0x4fccb8.dataset?.shotId === normalizeText(_0x585982))?.scrollIntoView?.({
        block: "nearest",
        inline: "nearest"
      });
    };
    if (typeof windowObject?.requestAnimationFrame === "function") {
      windowObject.requestAnimationFrame(_0x27be06);
    } else {
      _0x27be06();
    }
  };
  const _0x12014c = _0x51a9ab => {
    const index = personReplacementWorkspaceProject.shots.findIndex(_0x52b021 => _0x52b021.id === normalizeText(personReplacementWorkspaceProject.workspace.selectedShotId));
    const index2 = personReplacementWorkspaceProject.shots.findIndex(_0x1e0370 => _0x1e0370.id === normalizeText(_0x51a9ab));
    if (index < 0 || index2 < 0 || index === index2) {
      return "";
    }
    if (index2 > index) {
      return "next";
    } else {
      return "previous";
    }
  };
  const _0x157eff = () => element_313f9e?.querySelector?.(".person-replacement-image-generation-panel .person-replacement-image-preview-slide:not(.person-replacement-image-preview-slide--outgoing)")?.cloneNode?.(true) || null;
  const _0x3481ad = () => element_313f9e?.querySelector?.(".person-replacement-middle-layout > .person-replacement-middle-preview-slide:not(.person-replacement-middle-preview-slide--outgoing)")?.cloneNode?.(true) || null;
  const _0x2775da = _0x5a8f25 => {
    _0x5a8f25?.querySelectorAll?.(".person-replacement-detection-empty, .person-replacement-keyframe-tools, .person-replacement-shot-navigation-arrow")?.forEach?.(_0x59a63b => _0x59a63b.remove?.());
    _0x5a8f25?.querySelectorAll?.(".person-replacement-detection-box")?.forEach?.(element_59d155 => element_59d155.replaceChildren?.());
    return _0x5a8f25;
  };
  const _0x3b7219 = () => element_313f9e?.querySelector?.(".person-replacement-video-generation-panel .person-replacement-video-result-slide:not(.person-replacement-video-result-slide--outgoing)") || null;
  const _0x4d9e4c = (_0x4a0c03, element_105849) => {
    const _0x30c5f2 = _0x4a0c03 === "previous" ? "previous" : "next";
    const element_22be9c = element_313f9e?.querySelector?.(".person-replacement-middle-layout");
    const _0x243e27 = element_22be9c?.querySelector?.(".person-replacement-middle-preview-slide:not(.person-replacement-middle-preview-slide--outgoing)");
    if (!element_22be9c || !_0x243e27 || _0x243e27 === element_105849) {
      return false;
    }
    element_22be9c.querySelectorAll?.(".person-replacement-middle-preview-slide--outgoing")?.forEach?.(_0x198cd9 => _0x198cd9.remove?.());
    element_22be9c.classList?.remove?.("is-sliding-next", "is-sliding-previous");
    if (element_105849) {
      _0x2775da(element_105849);
      element_105849.classList?.remove?.("img-preview-loading", "is-sliding-next", "is-sliding-previous");
      element_105849.classList?.add?.("person-replacement-middle-preview-slide--outgoing");
      element_105849.removeAttribute?.("aria-busy");
      element_105849.setAttribute?.("aria-hidden", "true");
      try {
        element_105849.inert = true;
      } catch {}
      element_105849.querySelector?.(".story-asset-loading-overlay, .img-loading-overlay")?.remove?.();
      element_22be9c.append?.(element_105849);
    }
    const _0x123c76 = startPersonReplacementSlideTransition({
      windowObject: windowObject,
      incomingSlide: _0x243e27,
      outgoingSlide: element_105849,
      direction: _0x30c5f2
    });
    let _0x49b143 = false;
    const _0x4861cb = () => {
      if (_0x49b143) {
        return;
      }
      _0x49b143 = true;
      cancelPersonReplacementSlideTransition(_0x123c76);
      element_105849?.remove?.();
    };
    _0x123c76.finished.then(_0x4861cb);
    windowObject?.setTimeout?.(_0x4861cb, _0x123c76.duration + 80);
    return true;
  };
  const _0x787998 = (_0x4a6ccf, element_4783c9) => {
    const _0xb41df4 = _0x4a6ccf === "previous" ? "previous" : "next";
    const element_3ef754 = element_313f9e?.querySelector?.(".person-replacement-image-generation-panel .person-replacement-generation-preview");
    const _0x470b37 = element_3ef754?.querySelector?.(".person-replacement-image-preview-slide:not(.person-replacement-image-preview-slide--outgoing)");
    if (!element_3ef754 || !_0x470b37) {
      return false;
    }
    element_3ef754.querySelectorAll?.(".person-replacement-image-preview-slide--outgoing")?.forEach?.(_0x1ce7d9 => _0x1ce7d9.remove?.());
    element_3ef754.classList?.remove?.("is-sliding-next", "is-sliding-previous");
    if (element_4783c9) {
      element_4783c9.classList?.remove?.("img-preview-loading");
      element_4783c9.classList?.add?.("person-replacement-image-preview-slide--outgoing");
      element_4783c9.removeAttribute?.("aria-busy");
      element_4783c9.setAttribute?.("aria-hidden", "true");
      element_4783c9.querySelector?.(".story-asset-loading-overlay, .img-loading-overlay")?.remove?.();
      element_3ef754.append?.(element_4783c9);
    }
    const _0x30df03 = startPersonReplacementSlideTransition({
      windowObject: windowObject,
      incomingSlide: _0x470b37,
      outgoingSlide: element_4783c9,
      direction: _0xb41df4
    });
    let _0x1b1529 = false;
    const _0x1272c3 = () => {
      if (_0x1b1529) {
        return;
      }
      _0x1b1529 = true;
      cancelPersonReplacementSlideTransition(_0x30df03);
      element_4783c9?.remove?.();
    };
    _0x30df03.finished.then(_0x1272c3);
    windowObject?.setTimeout?.(_0x1272c3, _0x30df03.duration + 80);
    return true;
  };
  const _0x54076d = (_0x30f599, element_157f92) => {
    const _0x1ad91f = _0x30f599 === "previous" ? "previous" : "next";
    const element_50c8d4 = element_313f9e?.querySelector?.(".person-replacement-video-generation-panel .person-replacement-video-result");
    const _0x349e7e = element_50c8d4?.querySelector?.(".person-replacement-video-result-slide:not(.person-replacement-video-result-slide--outgoing)");
    if (!element_50c8d4 || !_0x349e7e || _0x349e7e === element_157f92) {
      return false;
    }
    element_50c8d4.querySelectorAll?.(".person-replacement-video-result-slide--outgoing")?.forEach?.(_0x43979d => _0x43979d.remove?.());
    element_50c8d4.classList?.remove?.("is-sliding-next", "is-sliding-previous");
    if (element_157f92) {
      element_157f92.classList?.remove?.("img-preview-loading", "is-sliding-next", "is-sliding-previous");
      element_157f92.classList?.add?.("person-replacement-video-result-slide--outgoing");
      element_157f92.removeAttribute?.("aria-busy");
      element_157f92.setAttribute?.("aria-hidden", "true");
      try {
        element_157f92.inert = true;
      } catch {}
      element_157f92.querySelector?.(".story-asset-loading-overlay, .img-loading-overlay")?.remove?.();
      element_50c8d4.append?.(element_157f92);
    }
    const _0x2380df = startPersonReplacementSlideTransition({
      windowObject: windowObject,
      incomingSlide: _0x349e7e,
      outgoingSlide: element_157f92,
      direction: _0x1ad91f
    });
    let _0xeedde9 = false;
    const _0x262591 = () => {
      if (_0xeedde9) {
        return;
      }
      _0xeedde9 = true;
      cancelPersonReplacementSlideTransition(_0x2380df);
      element_157f92?.remove?.();
    };
    _0x2380df.finished.then(_0x262591);
    windowObject?.setTimeout?.(_0x262591, _0x2380df.duration + 80);
    return true;
  };
  const _0x4a18e8 = _0x2779a4 => {
    if (personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 5) {
      return false;
    }
    const element_45cc9e = element_313f9e?.querySelector?.(".person-replacement-compare-grid");
    if (!element_45cc9e) {
      return false;
    }
    const _0x401f17 = _0x2779a4 === "previous" ? "previous" : "next";
    element_45cc9e.classList?.remove?.("is-sliding-next");
    element_45cc9e.classList?.remove?.("is-sliding-previous");
    element_45cc9e.offsetWidth;
    element_45cc9e.classList?.add?.("is-sliding-" + _0x401f17);
    return true;
  };
  const _0x8d81b4 = (_0x5e7764, {
    direction = "",
    ensureVisible = false
  } = {}) => {
    const text = normalizeText(_0x5e7764);
    const _0x3cbbdc = personReplacementWorkspaceProject.shots.find(_0x38122d => _0x38122d.id === text);
    const _0x4d652d = personReplacementWorkspaceProject.workspace.step === 5 && buildPersonReplacementCompositePreviewSnapshot(personReplacementWorkspaceProject).previewMode === "full";
    if (!_0x3cbbdc || text === personReplacementWorkspaceProject.workspace.selectedShotId && !_0x4d652d) {
      return false;
    }
    const _0x3b6b81 = direction || _0x12014c(text);
    const _0x3ba2b1 = _0x157eff();
    const _0x37b89f = _0x3481ad();
    const _0x38bddd = _0x3b7219();
    _0x5ad5fa({
      ...personReplacementWorkspaceProject,
      workspace: {
        ...personReplacementWorkspaceProject.workspace,
        selectedShotId: text,
        ...(personReplacementWorkspaceProject.workspace.step === 5 ? {
          compositePreviewMode: "shot"
        } : {})
      }
    }, "shot-select");
    _0x787998(_0x3b6b81 || "next", _0x3ba2b1);
    _0x4d9e4c(_0x3b6b81 || "next", _0x37b89f);
    _0x54076d(_0x3b6b81 || "next", _0x38bddd);
    _0x4a18e8(_0x3b6b81 || "next");
    if (ensureVisible) {
      _0x2a23cd(text);
    }
    return true;
  };
  const _0x3901a0 = _0x476a4b => {
    _0x476a4b?.setAttribute?.("aria-label", _0x476a4b?.dataset?.personReplacementShotWheel === "true" ? "拖拽新增可替换主体；按住 Ctrl 拖拽可多选人物框；按 D 或 Delete 删除选中框；滚轮或左右方向键切换片段" : "拖拽新增可替换主体；按住 Ctrl 拖拽可多选人物框，按 D 或 Delete 批量删除");
  };
  const _0x3a3c43 = _0x567906 => {
    const _0x52ff4e = Array.isArray(personReplacementWorkspaceProject.shots) ? personReplacementWorkspaceProject.shots : [];
    if (_0x52ff4e.length < 2) {
      return false;
    }
    const _0x11595a = Math.max(0, _0x52ff4e.findIndex(_0x4e3b34 => _0x4e3b34.id === personReplacementWorkspaceProject.workspace.selectedShotId));
    const _0x266083 = (_0x11595a + Math.sign(Number(_0x567906) || 0) + _0x52ff4e.length) % _0x52ff4e.length;
    const _0x20fd81 = _0x52ff4e[_0x266083];
    if (!_0x20fd81 || _0x20fd81.id === personReplacementWorkspaceProject.workspace.selectedShotId) {
      return false;
    }
    return _0x8d81b4(_0x20fd81.id, {
      direction: Math.sign(Number(_0x567906) || 0) < 0 ? "previous" : "next",
      ensureVisible: true
    });
  };
  const personReplacementResultSelectionController = createPersonReplacementResultSelectionController({
    getProject: () => personReplacementWorkspaceProject,
    updateProject: _0x5ad5fa,
    getShotSwitchDirection: _0x12014c,
    captureImagePreviewSlide: _0x157eff,
    captureMiddlePreviewSlide: _0x3481ad,
    captureVideoResultSlide: _0x3b7219,
    playImagePreviewTransition: _0x787998,
    playMiddlePreviewTransition: _0x4d9e4c,
    playVideoResultTransition: _0x54076d,
    scrollShotCardIntoView: _0x2a23cd,
    captureResultHistoryMenu: _0x216ac0,
    restoreResultHistoryMenu: _0x2492ef,
    windowObject: windowObject
  });
  const {
    deleteImageResult: deleteImageResult,
    deleteVideoResult: deleteVideoResult,
    selectImageResult: selectImageResult,
    selectVideoReference: selectVideoReference,
    selectVideoResult: selectVideoResult,
    setImageReference: setImageReference,
    setVideoReference: setVideoReference,
    switchImageResult: switchImageResult,
    switchVideoReferenceResult: switchVideoReferenceResult,
    switchVideoResult: switchVideoResult
  } = personReplacementResultSelectionController;
  const _0x2ea7fb = event => {
    const _0x2ea7f7 = event.target?.closest?.("[data-person-replacement-video-reference-wheel=\"true\"]");
    if (!_0x2ea7f7 || personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 3) {
      return false;
    }
    event.preventDefault();
    const text = normalizeText(_0x2ea7f7.dataset.personReplacementVideoReferenceSourceShotId);
    const _0x590a7c = map3.get(text) || {
      accumulator: 0,
      lockedUntil: 0
    };
    map3.set(text, _0x590a7c);
    const _0x5b7d42 = consumeWorkspaceWheelDirection(event, _0x590a7c, {
      threshold: 4,
      lockDuration: 160
    });
    if (_0x5b7d42) {
      switchVideoReferenceResult({
        sourceShotId: text,
        currentResultIndex: _0x2ea7f7.dataset.personReplacementVideoReferenceResultIndex,
        delta: _0x5b7d42
      });
    }
    return true;
  };
  const _0x5bbf2e = (_0xadf481, _0x2b6157) => {
    const _0x293447 = personReplacementWorkspaceProject.characters.find(_0x186cf1 => _0x186cf1.id === normalizeText(_0xadf481));
    const workspaceAssetAppearances = getWorkspaceAssetAppearances(_0x293447);
    const _0x5e015a = workspaceAssetAppearances.filter(_0xb7c3fd => _0xb7c3fd.imageUrl);
    if (!_0x293447 || _0x5e015a.length < 2) {
      return false;
    }
    const _0xe041f9 = Math.max(0, Math.min(workspaceAssetAppearances.length - 1, Math.trunc(Number(personReplacementWorkspaceProject.workspace.assetAppearanceIndexes?.[_0x293447.id]) || 0)));
    const id = workspaceAssetAppearances[_0xe041f9]?.id;
    const _0x424b3b = Math.max(0, _0x5e015a.findIndex(_0x504eac => _0x504eac.id === id));
    const _0x2c51d7 = (_0x424b3b + Math.sign(Number(_0x2b6157) || 0) + _0x5e015a.length) % _0x5e015a.length;
    if (_0x2c51d7 === _0x424b3b) {
      return false;
    }
    const id2 = _0x5e015a[_0x2c51d7]?.id;
    const index = workspaceAssetAppearances.findIndex(_0x4ec1c7 => _0x4ec1c7.id === id2);
    const _0x445270 = {
      ...personReplacementWorkspaceProject,
      workspace: {
        ...personReplacementWorkspaceProject.workspace,
        assetAppearanceIndexes: {
          ...personReplacementWorkspaceProject.workspace.assetAppearanceIndexes,
          [_0x293447.id]: Math.max(0, index)
        }
      }
    };
    _0x5ad5fa(_0x445270, "target-appearance-preview-change");
    return true;
  };
  const _0x33afdc = event => {
    const _0x319c74 = event.target?.closest?.("[data-person-replacement-target-appearance-wheel=\"true\"]");
    if (!_0x319c74 || personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 2) {
      return false;
    }
    event.preventDefault();
    const text = normalizeText(_0x319c74.dataset.personReplacementTargetCharacterId);
    const _0x3b5ef5 = map2.get(text) || {
      accumulator: 0,
      lockedUntil: 0
    };
    map2.set(text, _0x3b5ef5);
    const _0x16440e = consumeWorkspaceWheelDirection(event, _0x3b5ef5, {
      threshold: 4,
      lockDuration: 160
    });
    if (_0x16440e) {
      _0x5bbf2e(text, _0x16440e);
    }
    return true;
  };
  const _0xe5bd02 = event => {
    const _0x5e7467 = event.target?.closest?.("[data-story-appearance-wheel=\"true\"]");
    if (!_0x5e7467 || personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 1 || personReplacementWorkspaceProject.workspace.characterAssetTab === "library") {
      return false;
    }
    event.preventDefault();
    const _0x4599b4 = consumeWorkspaceWheelDirection(event, _0x352bf7);
    if (_0x4599b4) {
      _0x512fe6(_0x4599b4);
    }
    return true;
  };
  const _0x1c5236 = event => {
    const _0x4da1f5 = event.target?.closest?.("[data-person-replacement-audio-bound-wheel=\"true\"]");
    if (!_0x4da1f5 || personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 1 || personReplacementWorkspaceProject.workspace.characterAssetTab !== "audio") {
      return false;
    }
    event.preventDefault();
    const _0x3a101c = consumeWorkspaceWheelDirection(event, _0x38f785);
    if (_0x3a101c) {
      _0x5b6c37(_0x3a101c);
    }
    return true;
  };
  const _0x1e9b35 = event => {
    const _0x3461a5 = event.target?.closest?.("[data-person-replacement-shot-wheel=\"true\"]");
    if (!_0x3461a5 || personReplacementWorkspaceProject.workspace.view !== "project" || ![2, 3, 5].includes(personReplacementWorkspaceProject.workspace.step) || personReplacementWorkspaceProject.workspace.step === 2 && workspaceState.isOpen) {
      return false;
    }
    event.preventDefault();
    const _0x22cf09 = consumeWorkspaceWheelDirection(event, _0x581403);
    if (_0x22cf09) {
      _0x3a3c43(_0x22cf09);
    }
    return true;
  };
  const _0x188711 = event => {
    const _0x1692b1 = event.target?.closest?.("[data-person-replacement-video-result-wheel=\"true\"]");
    if (_0x1692b1 && personReplacementWorkspaceProject.workspace.view === "project" && personReplacementWorkspaceProject.workspace.step === 3) {
      event.preventDefault();
      const _0xd752fd = consumeWorkspaceWheelDirection(event, _0x4a5b2e);
      if (_0xd752fd) {
        switchVideoResult(_0xd752fd);
      }
      return true;
    }
    const _0x63a038 = event.target?.closest?.("[data-person-replacement-image-result-wheel=\"true\"]");
    if (!_0x63a038 || personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 2) {
      return false;
    }
    event.preventDefault();
    const _0x1d4437 = consumeWorkspaceWheelDirection(event, _0x10bb84);
    if (_0x1d4437) {
      switchImageResult(_0x1d4437);
    }
    return true;
  };
  const _0x448438 = event => {
    const _0x144db0 = event.target?.closest?.("[data-person-replacement-shot-timeline-scroll]");
    const _0xa825aa = event.target?.closest?.("[data-person-replacement-shot-cut-timeline]");
    if (!workspaceState.isOpen || !_0x144db0 || !_0xa825aa || !element_313f9e?.contains?.(_0x144db0)) {
      return false;
    }
    const _0x5baca6 = Number(event.deltaX) || 0;
    const _0x1754e4 = Number(event.deltaY) || 0;
    const _0x20c83d = Math.abs(_0x5baca6) > Math.abs(_0x1754e4) ? _0x5baca6 : _0x1754e4;
    if (!_0x20c83d) {
      return false;
    }
    if (event.ctrlKey || event.metaKey) {
      event.preventDefault?.();
      event.stopPropagation?.();
      applyTimelineZoom(_0x20c83d > 0 ? "out" : "in", {
        clientX: event.clientX
      });
      return true;
    }
    const _0x2097d6 = Math.max(0, Number(_0x144db0.scrollWidth) - Number(_0x144db0.clientWidth));
    if (!(_0x2097d6 > 0)) {
      return false;
    }
    const _0x2f5930 = clamp(Number(_0x144db0.scrollLeft) + _0x20c83d, 0, _0x2097d6, Number(_0x144db0.scrollLeft) || 0);
    if (_0x2f5930 === Number(_0x144db0.scrollLeft)) {
      return false;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x144db0.scrollLeft = _0x2f5930;
    return true;
  };
  const _0x3d7a2d = _0x457217 => {
    return scrollClosestElementHorizontallyWithWheel(_0x457217, "[data-person-replacement-shot-timeline-scroll]", {
      boundaryRoot: element_313f9e,
      preserveNestedScrollable: true
    });
  };
  const _0x736bed = _0x125b14 => {
    return scrollClosestElementHorizontallyWithWheel(_0x125b14, ".person-replacement-video-model-selector", {
      boundaryRoot: element_313f9e,
      preserveNestedScrollable: true,
      stopPropagation: true
    });
  };
  const _0x3b341e = event => {
    if (_0x491710?.handleKeyDown(event)) {
      return;
    }
    const element_41a6cd = event.target?.closest?.("[data-person-replacement-composite-project-title]");
    if (element_41a6cd && ["Enter", "Escape"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      if (event.key === "Escape") {
        element_41a6cd.value = personReplacementWorkspaceProject.title;
      }
      element_41a6cd.blur?.();
      return;
    }
    if (event.target?.dataset?.personReplacementField === "video-prompt" && handleSlashKeyboardNavigation(event)) {
      return;
    }
    if (personReplacementExportSubmenuController.handleKeyDown(event)) {
      return;
    }
    if (workspaceMenuController.handleKeyDown(event)) {
      return;
    }
    const element_158643 = event.target?.closest?.("[data-person-replacement-composite-sidebar-splitter]");
    if (element_158643 && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      const _0x4dc65f = element_158643.closest?.(".person-replacement-preview-workbench");
      const _0x4a929d = event.key === "ArrowLeft" ? -16 : 16;
      personReplacementWorkspaceProject.workspace.compositeSidebarWidth = applyPersonReplacementCompositeSidebarWidthToLayout(_0x4dc65f, element_158643, personReplacementWorkspaceProject.workspace.compositeSidebarWidth + _0x4a929d);
      _0x25dce3("composite-sidebar-width");
      return;
    }
    const element_491941 = event.target?.closest?.("[data-person-replacement-voice-layout-splitter]");
    if (element_491941 && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      const text = normalizeText(element_491941.dataset?.personReplacementVoiceLayoutSplitter);
      if (["assets", "sources"].includes(text)) {
        const _0x47caa6 = element_491941.closest?.("[data-person-replacement-voice-layout]");
        const personReplacementVoiceLayout = normalizePersonReplacementVoiceLayout(personReplacementWorkspaceProject.workspace.voiceLayout);
        const _0x56a471 = event.key === "ArrowLeft" ? -2 : 2;
        personReplacementWorkspaceProject.workspace.voiceLayout = applyPersonReplacementVoiceLayoutToElement(_0x47caa6, {
          ...personReplacementVoiceLayout,
          ...(text === "assets" ? {
            assetsEnd: personReplacementVoiceLayout.assetsEnd + _0x56a471
          } : {
            sourcesEnd: personReplacementVoiceLayout.sourcesEnd + _0x56a471
          })
        });
        _0x25dce3("voice-layout");
      }
      return;
    }
    if (event.key === "Escape") {
      const element_4986b6 = element_313f9e?.querySelector?.(".person-replacement-add-voice-menu-wrap.is-open");
      if (element_4986b6) {
        event.preventDefault();
        event.stopPropagation();
        const _0x3381f6 = element_4986b6.querySelector?.("[data-story-action=\"toggle-character-voice-menu\"]");
        _0x1f39e3(element_4986b6, false);
        _0x3381f6?.focus?.();
        return;
      }
      const element_2347de = element_313f9e?.querySelector?.(".person-replacement-library-add-menu-wrap.is-open");
      if (element_2347de) {
        event.preventDefault();
        event.stopPropagation();
        const _0x1b2581 = element_2347de.querySelector?.("[data-person-replacement-action=\"toggle-library-add-targets\"]");
        _0x39fd0d(element_2347de, false);
        _0x1b2581?.focus?.();
        return;
      }
    }
    if (event.key === "Escape" && _0x400219) {
      event.preventDefault();
      event.stopPropagation();
      _0x3cc019({
        restoreFocus: true
      });
      return;
    }
    const element_240c5d = event.target?.closest?.("[data-person-replacement-person-custom-label]");
    if (element_240c5d && ["Enter", "Escape"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      const _0x580f26 = element_240c5d.closest?.("[data-person-replacement-detection-picker]");
      _0x318c43(element_240c5d, {
        cancelled: event.key === "Escape"
      });
      _0x580f26?.querySelector?.("[data-person-replacement-detection-picker-trigger]")?.focus?.();
      return;
    }
    const _0x493a42 = event.target?.closest?.("[data-person-replacement-cut-boundary-index]");
    if (_0x493a42 && workspaceState.isOpen && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      const _0xa0c53a = event.shiftKey ? 5 : event.ctrlKey ? 1 : 0;
      if (!_0xa0c53a) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const _0x543145 = Math.trunc(Number(_0x493a42.dataset.personReplacementCutBoundaryIndex));
      const _0x288b84 = workspaceState.draft[_0x543145 - 1];
      const _0x517282 = workspaceState.draft[_0x543145];
      const _0x3d63b5 = event.key === "ArrowRight" ? 1 : -1;
      const _0x35aee1 = getPersonReplacementShotCutFrameSec(_0x288b84, _0x517282) * _0xa0c53a;
      applyBoundaryTime(_0x543145, Number(_0x517282?.startSec) + _0x3d63b5 * _0x35aee1, {
        active: _0x543145
      });
      return;
    }
    const _0x537068 = event.target?.closest?.("[data-person-replacement-cut-shot-index]");
    const _0x4c58fd = Boolean(event.target?.closest?.("input, textarea, select, [contenteditable=\"true\"], [role=\"textbox\"]"));
    if (_0x3fcfe3(event)) {
      return;
    }
    if (handleSelectionKeyDown(event, {
      deletionEnabled: personReplacementWorkspaceProject.workspace.view === "project" && personReplacementWorkspaceProject.workspace.step === 2 && !workspaceState.isOpen,
      isEditableTarget: _0x4c58fd
    })) {
      return;
    }
    const _0x2f52a2 = Boolean(event.target?.closest?.(".person-replacement-shot-cut-action"));
    if (workspaceState.isOpen && !isBusy() && !_0x4c58fd && (event.key === " " || event.code === "Space")) {
      event.preventDefault();
      event.stopPropagation();
      const element_131efd = element_313f9e?.querySelector?.("[data-person-replacement-shot-cut-editor]");
      if (element_131efd && event.target !== element_131efd) {
        try {
          element_131efd.focus?.({
            preventScroll: true
          });
        } catch {
          element_131efd.focus?.();
        }
      }
      if (!event.repeat) {
        togglePlayback();
      }
      return;
    }
    if (workspaceState.isOpen && !isBusy() && !_0x4c58fd && !_0x2f52a2) {
      if (!event.repeat && (event.ctrlKey || event.metaKey) && !event.shiftKey && String(event.key || "").toLowerCase() === "z") {
        event.preventDefault();
        event.stopPropagation();
        undoDraft();
        return;
      }
      if (!event.repeat && (event.ctrlKey || event.metaKey) && (String(event.key || "") === "+" || String(event.key || "") === "=" || event.code === "Equal")) {
        event.preventDefault();
        event.stopPropagation();
        applyTimelineZoom("in");
        return;
      }
      if (!event.repeat && (event.ctrlKey || event.metaKey) && (String(event.key || "") === "-" || event.code === "Minus")) {
        event.preventDefault();
        event.stopPropagation();
        applyTimelineZoom("out");
        return;
      }
      if (!event.repeat && (event.ctrlKey || event.metaKey) && (String(event.key || "") === "0" || event.code === "Digit0")) {
        event.preventDefault();
        event.stopPropagation();
        applyTimelineZoom("reset");
        return;
      }
      if (!event.repeat && !event.ctrlKey && !event.metaKey && !event.altKey && (String(event.key || "").toLowerCase() === "c" || event.code === "KeyC")) {
        event.preventDefault();
        event.stopPropagation();
        splitAtPlayhead();
        return;
      }
      if (["ArrowLeft", "ArrowRight"].includes(event.key)) {
        event.preventDefault();
        event.stopPropagation();
        stepTimeline(event.key === "ArrowLeft" ? -1 : 1, event.shiftKey ? 5 : 1);
        return;
      }
      if (["Home", "End"].includes(event.key)) {
        event.preventDefault();
        event.stopPropagation();
        seekTimeline(event.key === "Home" ? 0 : getPersonReplacementShotCutTotalDuration(workspaceState.draft));
        return;
      }
    }
    if (_0x537068 && workspaceState.isOpen && event.key === "Enter") {
      event.preventDefault();
      event.stopPropagation();
      const _0x2c9547 = workspaceState.draft[Math.trunc(Number(_0x537068.dataset.personReplacementCutShotIndex))];
      if (_0x2c9547) {
        preview(_0x2c9547.shotId, _0x2c9547.startSec);
      }
      return;
    }
    const element_3e7415 = event.target?.closest?.("[data-story-asset-name-id][contenteditable=\"true\"]");
    if (element_3e7415 && ["Enter", "Escape"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      _0x19608f(element_3e7415, {
        cancel: event.key === "Escape"
      });
      element_3e7415.blur?.();
      return;
    }
    if (event.key === "Escape") {
      if (_0x2e5978()) {
        event.preventDefault();
        event.stopPropagation();
        return;
      }
      if (handleEscape(event)) {
        return;
      }
      if (workspaceState.isSmartDetectOpen && !workspaceState.isSmartDetecting) {
        event.preventDefault();
        event.stopPropagation();
        workspaceState.isSmartDetectOpen = false;
        _0x3567fe();
        return;
      }
      if (workspaceState.isOpen && !isDraftMutationBusy()) {
        event.preventDefault();
        close({
          animate: true,
          renderWorkspace: true
        });
        return;
      }
      _0x49bdfd?.cancel?.();
      _0x50d3b1();
    }
    const _0x5482ff = event.target?.closest?.("[data-person-replacement-target-appearance-wheel=\"true\"]");
    if (_0x5482ff && personReplacementWorkspaceProject.workspace.step === 2 && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      _0x5bbf2e(_0x5482ff.dataset.personReplacementTargetCharacterId, event.key === "ArrowRight" ? 1 : -1);
      return;
    }
    const _0x5caea3 = event.target?.closest?.("[data-person-replacement-shot-wheel=\"true\"]");
    if (_0x5caea3 && personReplacementWorkspaceProject.workspace.step === 2 && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      _0x3a3c43(event.key === "ArrowRight" ? 1 : -1);
      return;
    }
    const _0x384b34 = event.target?.closest?.("[data-person-replacement-audio-bound-wheel=\"true\"]");
    if (_0x384b34 && personReplacementWorkspaceProject.workspace.step === 1 && personReplacementWorkspaceProject.workspace.characterAssetTab === "audio" && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopPropagation();
      _0x5b6c37(event.key === "ArrowRight" ? 1 : -1);
      return;
    }
    const _0x1649bc = event.target?.closest?.("[data-story-appearance-wheel=\"true\"]");
    if (!_0x1649bc || !["ArrowLeft", "ArrowRight"].includes(event.key)) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0x512fe6(event.key === "ArrowRight" ? 1 : -1);
  };
  const _0x197b85 = event => {
    event.stopPropagation();
    const _0x59ca3c = event.target?.closest?.(".person-replacement-image-preview-slide:not(.person-replacement-image-preview-slide--outgoing) > img");
    if (_0x59ca3c && element_313f9e?.contains?.(_0x59ca3c)) {
      const mediaUrl = normalizeMediaUrl(_0x59ca3c.currentSrc || _0x59ca3c.getAttribute?.("src"));
      if (!mediaUrl) {
        return;
      }
      event.preventDefault();
      openImagePreview(mediaUrl, {
        alt: _0x59ca3c.alt || "替换图片生成结果预览"
      });
      return;
    }
    const _0x14b3f0 = event.target?.closest?.("video[data-person-replacement-video-player=\"result\"]");
    if (_0x14b3f0 && element_313f9e?.contains?.(_0x14b3f0)) {
      const mediaUrl = normalizeMediaUrl(_0x14b3f0.dataset?.personReplacementVideoUrl || _0x14b3f0.getAttribute?.("src") || _0x14b3f0.currentSrc);
      if (!mediaUrl) {
        return;
      }
      const mediaUrl2 = normalizeMediaUrl(_0x14b3f0.currentSrc || _0x14b3f0.getAttribute?.("src"));
      event.preventDefault();
      openVideoPreview(mediaUrl, {
        playbackUrl: mediaUrl2
      });
      return;
    }
    const _0x248805 = event.target?.closest?.("img.story-asset-preview");
    if (!_0x248805 || !element_313f9e?.contains?.(_0x248805)) {
      return;
    }
    const mediaUrl = normalizeMediaUrl(_0x248805.currentSrc || _0x248805.getAttribute?.("src"));
    if (!mediaUrl) {
      return;
    }
    event.preventDefault();
    openImagePreview(mediaUrl, {
      alt: _0x248805.alt || "人物形象图片预览"
    });
  };
  const _0x180e24 = (_0x4347b3 = {}) => {
    personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
      ...personReplacementWorkspaceProject,
      workspace: {
        ...personReplacementWorkspaceProject.workspace,
        ..._0x4347b3
      }
    });
    _0x3567fe();
    return cloneJson(personReplacementWorkspaceProject);
  };
  const _0x1f9bb0 = () => {
    if (personReplacementWorkspaceProject.workspace.view !== "home") {
      return false;
    }
    const element_27b21d = element_313f9e?.querySelector?.("[data-person-replacement-smart-clip-settings]");
    const element_2fed65 = element_27b21d?.querySelector?.("[data-person-replacement-action=\"toggle-smart-clip-settings\"]");
    if (!element_27b21d || !element_2fed65) {
      return false;
    }
    const _0x2f3ac0 = personReplacementWorkspaceProject.workspace.smartClipSettingsOpen === true;
    const _0x1bd539 = element_27b21d.querySelector?.(".person-replacement-smart-clip-settings-panel");
    if (_0x2f3ac0 && !_0x1bd539 && typeof element_27b21d.insertAdjacentHTML !== "function") {
      return false;
    }
    element_2fed65.classList?.toggle?.("is-active", _0x2f3ac0);
    element_2fed65.setAttribute?.("aria-expanded", String(_0x2f3ac0));
    if (_0x2f3ac0 && !_0x1bd539) {
      element_27b21d.insertAdjacentHTML("beforeend", personReplacementShellPresentation.renderSmartClipSettingsPanel(personReplacementWorkspaceProject));
    } else if (!_0x2f3ac0) {
      _0x1bd539?.remove?.();
    }
    element_27b21d.querySelectorAll?.("[data-smart-clip-mode]")?.forEach?.(element_43d4ea => {
      const _0x550471 = element_43d4ea.dataset?.smartClipMode === personReplacementWorkspaceProject.settings.smartClipMode;
      element_43d4ea.classList?.toggle?.("is-active", _0x550471);
      element_43d4ea.setAttribute?.("aria-pressed", String(_0x550471));
    });
    element_27b21d.querySelectorAll?.("[data-smart-clip-fps]")?.forEach?.(element_244423 => {
      const _0x323d5b = Number(element_244423.dataset?.smartClipFps) === personReplacementWorkspaceProject.settings.smartClipFps;
      element_244423.classList?.toggle?.("is-active", _0x323d5b);
      element_244423.setAttribute?.("aria-pressed", String(_0x323d5b));
    });
    return true;
  };
  const _0x1e6410 = ({
    workspace = {},
    settings = {}
  } = {}, {
    notify = false
  } = {}) => {
    personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
      ...personReplacementWorkspaceProject,
      settings: {
        ...personReplacementWorkspaceProject.settings,
        ...settings
      },
      workspace: {
        ...personReplacementWorkspaceProject.workspace,
        ...workspace
      }
    });
    if (!_0x1f9bb0()) {
      _0x3567fe();
    }
    if (notify) {
      _0x25dce3("smart-clip-settings");
    }
    return cloneJson(personReplacementWorkspaceProject);
  };
  const _0xf15a3d = _0x3f4562 => {
    const _0x1bd8b3 = element_313f9e?.querySelector?.("[data-story-project-sort-wrap]");
    const _0x126eca = _0x1bd8b3?.querySelector?.("[data-story-action='toggle-project-sort-menu']");
    const _0x474c1c = _0x1bd8b3?.querySelector?.("[data-story-project-sort-menu]");
    _0x1bd8b3?.classList?.toggle?.("is-open", _0x3f4562);
    _0x126eca?.setAttribute?.("aria-expanded", String(_0x3f4562));
    _0x474c1c?.setAttribute?.("aria-hidden", String(!_0x3f4562));
  };
  const _0x50d3b1 = (_0xbf7fb0 = null) => {
    element_313f9e?.querySelectorAll?.(".story-home-param-picker.is-open")?.forEach?.(element_30f092 => {
      if (element_30f092 === _0xbf7fb0) {
        return;
      }
      element_30f092.classList?.remove?.("is-open");
      element_30f092.querySelector?.("[data-story-home-param-trigger]")?.setAttribute?.("aria-expanded", "false");
    });
  };
  const _0x900722 = element_28b080 => {
    const _0x26a275 = element_28b080?.querySelector?.("[data-person-replacement-detection-picker-menu]");
    const element_1e459f = element_28b080?.querySelector?.("[data-person-replacement-detection-picker-trigger]");
    if (!_0x26a275 || !element_1e459f) {
      return false;
    }
    if (_0x26a275.dataset?.personReplacementPickerOptionsReady === "true") {
      return true;
    }
    const text = normalizeText(element_28b080.dataset?.personReplacementDetectionPicker);
    let _0x232165 = [];
    if (text === "orientation") {
      _0x232165 = getPersonOrientationOptions();
    } else if (text === "scope") {
      _0x232165 = getPersonReplacementScopeOptions();
    } else if (text === "label") {
      const _0x49331f = element_28b080.closest?.(".person-replacement-detection-box");
      const text2 = normalizeText(_0x49331f?.dataset?.shotId || personReplacementWorkspaceProject.workspace.selectedShotId);
      const _0x23c426 = personReplacementWorkspaceProject.shots.find(_0x308578 => _0x308578.id === text2);
      const personReplacementBoxedPeople = getPersonReplacementBoxedPeople(_0x23c426);
      const text3 = normalizeText(element_1e459f.querySelector?.("[data-person-replacement-detection-picker-value]")?.textContent, element_1e459f.value);
      _0x232165 = getPersonReplacementLabelOptions({
        labels: [...personReplacementBoxedPeople.map((_0x289b84, _0x112cb8) => formatPersonReplacementPersonLabel(_0x112cb8)), ...getPersonReplacementReusableLabels(personReplacementWorkspaceProject)],
        selectedLabel: text3,
        removedLabels: personReplacementWorkspaceProject.workspace.removedCustomPersonLabels,
        project: personReplacementWorkspaceProject
      });
    }
    _0x26a275.innerHTML = personReplacementIdentityPresentation.renderOverlay("picker-options", {
      options: _0x232165,
      selectedValue: element_1e459f.value
    });
    if (_0x26a275.dataset) {
      _0x26a275.dataset.personReplacementPickerOptionsReady = "true";
    }
    return true;
  };
  const _0x6e2fc3 = (_0x4ea155, _0x16b57e) => {
    const _0x3c3e79 = _0x4ea155?.querySelector?.("[data-person-replacement-detection-picker-trigger]");
    const _0x3f4a47 = _0x4ea155?.querySelector?.("[data-person-replacement-detection-picker-menu]");
    if (_0x16b57e && !_0x900722(_0x4ea155)) {
      return false;
    }
    _0x4ea155?.classList?.toggle?.("is-open", _0x16b57e);
    _0x4ea155?.closest?.(".person-replacement-detection-box")?.classList?.toggle?.("is-picker-open", _0x16b57e);
    _0x3c3e79?.setAttribute?.("aria-expanded", String(_0x16b57e));
    _0x3f4a47?.setAttribute?.("aria-hidden", String(!_0x16b57e));
    if (!_0x16b57e && _0x3f4a47?.dataset?.personReplacementPickerOptionsLazy === "true") {
      _0x3f4a47.innerHTML = "";
      if (_0x3f4a47.dataset) {
        delete _0x3f4a47.dataset.personReplacementPickerOptionsReady;
      }
    }
    return true;
  };
  const _0x2e5978 = (_0xed5c3b = null) => {
    let _0x4236f7 = false;
    element_313f9e?.querySelectorAll?.("[data-person-replacement-detection-picker].is-open")?.forEach?.(_0x42c419 => {
      if (_0x42c419 === _0xed5c3b) {
        return;
      }
      _0x6e2fc3(_0x42c419, false);
      _0x4236f7 = true;
    });
    return _0x4236f7;
  };
  const _0x318c43 = (element_3f8b10, {
    cancelled = false
  } = {}) => {
    if (!element_3f8b10 || element_3f8b10.hidden) {
      return false;
    }
    const element_534479 = element_3f8b10.closest?.("[data-person-replacement-detection-picker]");
    const _0x3f5336 = element_3f8b10.closest?.(".person-replacement-detection-box");
    const element_c27fb4 = element_534479?.querySelector?.("[data-person-replacement-detection-picker-trigger]");
    const _0x1fcdf2 = element_c27fb4?.querySelector?.("[data-person-replacement-detection-picker-value]");
    if (!element_534479 || !element_c27fb4 || !_0x1fcdf2) {
      return false;
    }
    const text = normalizeText(element_534479.dataset.personReplacementPreviousValue);
    const text2 = normalizeText(element_534479.dataset.personReplacementPreviousLabel, text);
    const text3 = normalizeText(element_534479.dataset.personReplacementPreviousSourceCharacterId);
    const text4 = normalizeText(element_3f8b10.value);
    const _0x233d42 = cancelled || !text4;
    const _0x583bc5 = _0x233d42 ? text : PERSON_REPLACEMENT_CUSTOM_LABEL_VALUE;
    const _0x52e6df = _0x233d42 ? text2 : text4;
    element_c27fb4.value = _0x583bc5;
    element_c27fb4.dataset.personReplacementSelectedSourceCharacterId = _0x233d42 ? text3 : normalizeText(personReplacementWorkspaceProject.shots.find(_0x985002 => _0x985002.id === normalizeText(_0x3f5336?.dataset?.shotId))?.people?.find(_0x1ae59d => _0x1ae59d.id === normalizeText(_0x3f5336?.dataset?.personId))?.sourceCharacterId);
    element_c27fb4.hidden = false;
    element_c27fb4.setAttribute("aria-label", "人物名称：" + _0x52e6df);
    _0x1fcdf2.textContent = _0x52e6df;
    element_3f8b10.value = _0x52e6df;
    element_3f8b10.hidden = true;
    element_534479.querySelectorAll?.("[data-person-replacement-detection-picker-option]")?.forEach?.(element_3c8de3 => {
      const _0x40a7f9 = normalizeText(element_3c8de3.dataset.personReplacementDetectionPickerOption) === _0x583bc5;
      element_3c8de3.classList?.toggle?.("is-selected", _0x40a7f9);
      element_3c8de3.setAttribute?.("aria-selected", String(_0x40a7f9));
    });
    delete element_534479.dataset.personReplacementPreviousValue;
    delete element_534479.dataset.personReplacementPreviousLabel;
    delete element_534479.dataset.personReplacementPreviousSourceCharacterId;
    if (!_0x233d42) {
      _0x171208({
        detectionBox: _0x3f5336,
        label: _0x52e6df,
        sourceCharacterId: element_c27fb4.dataset.personReplacementSelectedSourceCharacterId
      });
    }
    return !_0x233d42;
  };
  const _0x14651f = _0x58a5a5 => {
    const target = _0x58a5a5?.target;
    const _0x25c446 = target?.closest?.("[data-story-marquee-surface=\"shots\"]");
    const assetSelectionMode = personReplacementWorkspaceProject.workspace.step === 1 && personReplacementWorkspaceProject.workspace.assetSelectionMode && target?.closest?.(".person-replacement-assets-page");
    const shotSelectionMode = [2, 3, 5].includes(personReplacementWorkspaceProject.workspace.step) && personReplacementWorkspaceProject.workspace.shotSelectionMode && _0x25c446;
    const _0x32369b = target?.closest?.(PERSON_REPLACEMENT_MULTI_SELECTION_INTERACTIVE_SELECTOR);
    const _0x9f6cc3 = shotSelectionMode && _0x32369b === _0x25c446;
    if (personReplacementWorkspaceProject.workspace.view !== "project" || !assetSelectionMode && !shotSelectionMode || _0x32369b && !_0x9f6cc3) {
      return false;
    }
    _0x49bdfd?.cancel?.();
    _0x5ad5fa({
      ...personReplacementWorkspaceProject,
      workspace: {
        ...personReplacementWorkspaceProject.workspace,
        ...(shotSelectionMode ? {
          shotSelectionMode: false,
          selectedShotIds: []
        } : {
          assetSelectionMode: false,
          selectedAssetIds: []
        })
      }
    }, shotSelectionMode ? "shot-selection-cancel" : "asset-selection-cancel");
    return true;
  };
  const _0x5bed2d = _0x573f44 => {
    const _0x47ddcd = () => {
      const _0x4aacf0 = Array.from(element_313f9e?.querySelectorAll?.("[data-story-project-title]") || []).find(_0x270067 => normalizeText(_0x270067.dataset.storyProjectTitle) === normalizeText(_0x573f44));
      _0x4aacf0?.focus?.();
      _0x4aacf0?.select?.();
    };
    if (typeof windowObject?.requestAnimationFrame === "function") {
      windowObject.requestAnimationFrame(_0x47ddcd);
    } else {
      globalThis.queueMicrotask?.(_0x47ddcd);
    }
  };
  const _0x1fc5b8 = (element_8528f9, _0x4c50a1) => {
    if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "toggle-project-sort-menu") {
      const _0x253516 = element_8528f9.closest?.("[data-story-project-sort-wrap]");
      _0xf15a3d(!_0x253516?.classList?.contains?.("is-open"));
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "select-project-sort") {
      _0x180e24({
        projectSortOrder: normalizeWorkspaceProjectSortOrder(element_8528f9.dataset.storyProjectSortOption)
      });
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "toggle-archived-projects") {
      _0x180e24({
        showArchivedProjects: !personReplacementWorkspaceProject.workspace.showArchivedProjects,
        openProjectMenuId: "",
        pendingDeleteProjectId: ""
      });
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "toggle-project-menu") {
      const text = normalizeText(element_8528f9.dataset.storyProjectId);
      _0x180e24({
        openProjectMenuId: personReplacementWorkspaceProject.workspace.openProjectMenuId === text ? "" : text,
        pendingDeleteProjectId: ""
      });
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "rename-project") {
      const text = normalizeText(element_8528f9.dataset.storyProjectId);
      _0x180e24({
        openProjectMenuId: "",
        pendingDeleteProjectId: ""
      });
      _0x5bed2d(text);
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "duplicate-project") {
      _0x1aea64(_0x4b5931.DUPLICATE_PROJECT, {
        projectId: element_8528f9.dataset.storyProjectId
      });
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "collect-project") {
      _0x1aea64(_0x4b5931.COLLECT_PROJECT, {
        projectId: element_8528f9.dataset.storyProjectId
      });
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "import-project") {
      _0x1aea64(_0x4b5931.IMPORT_PROJECT);
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && (_0x4c50a1 === "archive-project" || _0x4c50a1 === "unarchive-project")) {
      _0x1aea64(_0x4b5931.ARCHIVE_PROJECT, {
        projectId: element_8528f9.dataset.storyProjectId,
        archived: _0x4c50a1 === "archive-project"
      });
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "request-delete-project") {
      _0x180e24({
        openProjectMenuId: "",
        pendingDeleteProjectId: normalizeText(element_8528f9.dataset.storyProjectId)
      });
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "cancel-delete-project") {
      _0x180e24({
        pendingDeleteProjectId: ""
      });
    } else if (personReplacementWorkspaceProject.workspace.view === "home" && _0x4c50a1 === "confirm-delete-project") {
      _0x1aea64(_0x4b5931.DELETE_PROJECT, {
        projectId: element_8528f9.dataset.storyProjectId
      });
    } else if (_0x4c50a1 === "target-previous-appearance" || _0x4c50a1 === "target-next-appearance") {
      const _0x181dec = element_8528f9.closest?.("[data-person-replacement-target-controls]");
      _0x5bbf2e(_0x181dec?.dataset?.personReplacementTargetControls, _0x4c50a1 === "target-next-appearance" ? 1 : -1);
    } else if (_0x4c50a1 === "video-reference-previous-result" || _0x4c50a1 === "video-reference-next-result") {
      const _0x176ffa = element_8528f9.closest?.("[data-person-replacement-video-reference-controls]");
      switchVideoReferenceResult({
        sourceShotId: _0x176ffa?.dataset?.personReplacementVideoReferenceControls,
        currentResultIndex: _0x176ffa?.dataset?.personReplacementVideoReferenceResultIndex,
        delta: _0x4c50a1 === "video-reference-next-result" ? 1 : -1
      });
    } else if (_0x4c50a1 === "toggle-asset-selection") {
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          assetSelectionMode: true
        }
      }, "asset-selection-mode");
    } else if (_0x4c50a1 === "toggle-shot-selection") {
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          shotSelectionMode: true
        }
      }, "shot-selection-mode");
    } else if (_0x4c50a1 === "cancel-asset-selection") {
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          assetSelectionMode: false,
          selectedAssetIds: []
        }
      }, "asset-selection-cancel");
    } else if (_0x4c50a1 === "cancel-shot-selection") {
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          shotSelectionMode: false,
          selectedShotIds: []
        }
      }, "shot-selection-cancel");
    } else if (_0x4c50a1 === "cancel-shot-batch-generation") {
      cancelShotBatch();
    } else if (_0x4c50a1 === "cancel-asset-batch-generation") {
      cancelAssetBatch();
    } else if (_0x4c50a1 === "toggle-all-assets") {
      const personReplacementSelectableAssets = getPersonReplacementSelectableAssets(personReplacementWorkspaceProject, personReplacementWorkspaceProject.workspace.characterAssetTab);
      const _0x2a3368 = personReplacementSelectableAssets.length > 0 && personReplacementSelectableAssets.every(_0x3aa46a => personReplacementWorkspaceProject.workspace.selectedAssetIds.includes(_0x3aa46a.id));
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          selectedAssetIds: _0x2a3368 ? [] : personReplacementSelectableAssets.map(_0x142108 => _0x142108.id),
          assetSelectionMode: !_0x2a3368 && personReplacementSelectableAssets.length > 0
        }
      }, "asset-selection-all");
    } else if (_0x4c50a1 === "toggle-all-shots") {
      const _0x122ab2 = personReplacementWorkspaceProject.shots.every(_0x4b2948 => personReplacementWorkspaceProject.workspace.selectedShotIds.includes(_0x4b2948.id));
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          selectedShotIds: _0x122ab2 ? [] : personReplacementWorkspaceProject.shots.map(_0x674261 => _0x674261.id)
        }
      }, "shot-selection-all");
    } else if (_0x4c50a1 === "previous-appearance") {
      _0x512fe6(-1, element_8528f9.dataset.storyCardAppearanceId);
    } else if (_0x4c50a1 === "next-appearance") {
      _0x512fe6(1, element_8528f9.dataset.storyCardAppearanceId);
    } else if (_0x4c50a1 === "previous-audio-bound-character") {
      _0x5b6c37(-1);
    } else if (_0x4c50a1 === "next-audio-bound-character") {
      _0x5b6c37(1);
    } else if (_0x4c50a1 === "previous-shot") {
      _0x3a3c43(-1);
    } else if (_0x4c50a1 === "next-shot") {
      _0x3a3c43(1);
    } else if (_0x4c50a1 === "previous-replacement-image-result") {
      switchImageResult(-1);
    } else if (_0x4c50a1 === "next-replacement-image-result") {
      switchImageResult(1);
    } else if (_0x4c50a1 === "previous-replacement-video-result") {
      switchVideoResult(-1);
    } else if (_0x4c50a1 === "next-replacement-video-result") {
      switchVideoResult(1);
    } else if (_0x4c50a1 === "select-video-shot-reference") {
      selectVideoReference(element_8528f9.dataset.shotId || personReplacementWorkspaceProject.workspace.selectedShotId, element_8528f9.dataset.personReplacementVideoReferenceIndex, {
        sourceShotId: element_8528f9.dataset.personReplacementVideoReferenceSourceShotId,
        resultIndex: element_8528f9.dataset.personReplacementVideoReferenceResultIndex,
        referencePersonId: element_8528f9.dataset.personReplacementVideoCharacterReference,
        referenceKind: element_8528f9.dataset.personReplacementVideoReferenceKind
      });
    } else if (_0x4c50a1 === "select-replacement-image-result") {
      selectImageResult(element_8528f9.dataset.shotId, element_8528f9.dataset.replacementImageResultIndex);
      _0x491710?.refresh();
    } else if (_0x4c50a1 === "set-replacement-image-reference") {
      setImageReference(element_8528f9.dataset.shotId, element_8528f9.dataset.replacementImageResultIndex);
    } else if (_0x4c50a1 === "delete-replacement-image-result") {
      deleteImageResult(element_8528f9.dataset.shotId, element_8528f9.dataset.replacementImageResultIndex);
    } else if (_0x4c50a1 === "select-replacement-video-result") {
      selectVideoResult(element_8528f9.dataset.shotId, element_8528f9.dataset.replacementVideoResultIndex);
      _0x491710?.refresh();
    } else if (_0x4c50a1 === "set-replacement-video-reference") {
      setVideoReference(element_8528f9.dataset.shotId, element_8528f9.dataset.replacementVideoResultIndex);
    } else if (_0x4c50a1 === "delete-replacement-video-result") {
      deleteVideoResult(element_8528f9.dataset.shotId, element_8528f9.dataset.replacementVideoResultIndex);
    } else if (_0x4c50a1 === "download-asset-image") {
      requestImageDownload(element_8528f9, _0x40f6c8());
    } else if (_0x4c50a1 === "add-asset-appearance-to-library") {
      addPersonReplacementAppearanceToLibraryWithFly(element_313f9e, _0x4fa679(), _0xee8fcb(), _0x1b77c5(_0x4b5931.ADD_ASSET_APPEARANCE_TO_LIBRARY), _0x28d621, documentObject, windowObject);
    } else if (_0x4c50a1 === "download-replacement-image") {
      requestImageDownload(element_8528f9, getSelectedReplacementImageDownloadRequest());
    } else if (_0x4c50a1 === "upload-replacement-image") {
      _0x282314 = {
        kind: "replacement-image",
        shotId: personReplacementWorkspaceProject.workspace.selectedShotId
      };
      element_313f9e.querySelector("[data-person-replacement-input='replacement-image']")?.click?.();
    } else if (_0x4c50a1 === "download-replacement-video") {
      requestVideoDownload(element_8528f9, getSelectedReplacementVideoDownloadRequest());
    } else if (_0x4c50a1 === "upload-replacement-video") {
      _0x5e3e1e = element_8528f9;
      _0x282314 = {
        kind: "replacement-video",
        shotId: personReplacementWorkspaceProject.workspace.selectedShotId
      };
      element_313f9e.querySelector("[data-person-replacement-input='replacement-video-result']")?.click?.();
    } else if (_0x4c50a1 === "upload-asset") {
      const _0x5ece93 = _0x4fa679();
      const _0x3e4c0c = _0xee8fcb(_0x5ece93);
      _0x282314 = {
        kind: "appearance",
        characterId: _0x5ece93?.id,
        appearanceId: _0x3e4c0c?.id
      };
      element_313f9e.querySelector("[data-person-replacement-input='appearance-image']")?.click?.();
    } else if (_0x4c50a1 === "toggle-character-voice-menu") {
      const _0x384fc4 = element_8528f9.closest?.(".person-replacement-add-voice-menu-wrap");
      const _0x4b529b = !_0x384fc4?.classList?.contains?.("is-open");
      _0x2b3919(_0x384fc4);
      _0x1f39e3(_0x384fc4, _0x4b529b);
    } else if (_0x4c50a1 === "upload-character-voice") {
      _0x2b3919();
      _0x282314 = {
        kind: "voice",
        characterId: _0x4fa679()?.id
      };
      element_313f9e.querySelector("[data-person-replacement-input='character-voice']")?.click?.();
    } else if (_0x4c50a1 === "choose-character-voice-from-library") {
      _0x2b3919();
      const _0x2b1185 = _0x4fa679();
      if (!_0x2b1185) {
        windowObject?.showToast?.("请先选择要添加声音的人设。", "warn");
        return;
      }
      const _0x349b8c = personReplacementWorkspaceProject;
      const personReplacementProjectAudioAssets = getPersonReplacementProjectAudioAssets(_0x349b8c);
      const _0x580332 = personReplacementProjectAudioAssets.find(_0x449077 => getPersonReplacementVoiceLibraryBoundCharacters(_0x349b8c, _0x449077).some(_0x5772fa => _0x5772fa.id === _0x2b1185.id));
      _0x2281fc = _0x2b1185.id;
      _0x5ad5fa({
        ..._0x349b8c,
        workspace: {
          ..._0x349b8c.workspace,
          characterAssetTab: "audio",
          selectedAudioAssetId: _0x580332?.id || personReplacementProjectAudioAssets[0]?.id || "",
          assetSelectionMode: false,
          selectedAssetIds: []
        }
      }, "character-voice-library-open");
    } else if (_0x4c50a1 === "set-base-appearance") {
      const _0x5c2349 = _0x4fa679();
      const _0x401eaa = _0xee8fcb(_0x5c2349);
      const _0x597a50 = personReplacementWorkspaceProject.characters.map(_0x3fd4a0 => _0x3fd4a0.id === _0x5c2349?.id ? {
        ..._0x3fd4a0,
        baseAppearanceId: _0x401eaa?.id
      } : _0x3fd4a0);
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        characters: _0x597a50
      }, "set-base-appearance");
    } else if (_0x4c50a1 === "delete-appearance") {
      const _0x4cc329 = _0x4fa679();
      const _0x41b8fc = _0xee8fcb(_0x4cc329);
      if (!_0x4cc329 || !_0x41b8fc || _0x41b8fc.id === _0x4cc329.baseAppearanceId) {
        return;
      }
      const _0x42ce2d = personReplacementWorkspaceProject.characters.map(_0x466545 => _0x466545.id === _0x4cc329.id ? {
        ..._0x466545,
        appearances: _0x466545.appearances.filter(_0x38f521 => _0x38f521.id !== _0x41b8fc.id)
      } : _0x466545);
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        characters: _0x42ce2d,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          assetAppearanceIndexes: {
            ...personReplacementWorkspaceProject.workspace.assetAppearanceIndexes,
            [_0x4cc329.id]: 0
          }
        }
      }, "delete-appearance");
    } else if (_0x4c50a1 === "delete-asset-card") {
      hide();
      const text = normalizeText(element_8528f9.dataset.storyAssetDeleteId);
      if (personReplacementWorkspaceProject.workspace.characterAssetTab === "scene" && personReplacementWorkspaceProject.scenes.some(_0x2a81a4 => _0x2a81a4.id === text)) {
        _0x1aea64(_0x4b5931.DELETE_SCENE, {
          sceneId: text
        });
      } else if (personReplacementWorkspaceProject.workspace.characterAssetTab === "audio" && personReplacementWorkspaceProject.audioAssets.some(_0x4c68a6 => _0x4c68a6.id === text)) {
        _0x1aea64(_0x4b5931.DELETE_AUDIO_ASSET, {
          audioAssetId: text
        });
      } else {
        _0x1aea64(_0x4b5931.DELETE_CHARACTER, {
          characterId: text
        });
      }
    } else if (_0x4c50a1.startsWith("debug-generation-")) {
      if (windowObject?.DEV_MODE !== true) {
        return;
      }
      const _0x3e20df = _0x4c50a1.slice("debug-generation-".length);
      const _0x10796b = _0x4fa679();
      const _0x142f4c = _0xee8fcb(_0x10796b);
      openDebugRequestWindow({
        documentObject: documentObject,
        windowObject: windowObject,
        title: "替换工作室请求调试",
        prepare: async () => buildGenerationDebugPreview({
          ...(await _0x1aea64(_0x4b5931.PREVIEW_GENERATION, {
            kind: _0x3e20df,
            projectId: personReplacementWorkspaceProject.id,
            shotId: personReplacementWorkspaceProject.workspace.selectedShotId,
            sourceImageSize: resolvePersonReplacementSourceImageSize(element_313f9e?.querySelector("[data-person-replacement-keyframe-stage] > img"), personReplacementWorkspaceProject.shots.find(_0x251d0f => _0x251d0f.id === personReplacementWorkspaceProject.workspace.selectedShotId)),
            characterId: _0x10796b?.id,
            appearanceId: _0x142f4c?.id,
            prompt: _0x142f4c?.prompt || _0x10796b?.description,
            promptPresetId: personReplacementWorkspaceProject.workspace.assetPromptPresetId
          }, {}, {
            applyCallbackResult: false
          })),
          notes: personReplacementWorkspaceProject.settings?.replacementPromptEnhancementEnabled ? "已开启 AI 提示词增强；此处显示增强前输入。增强结果需要调用模型后才能确定，调试不会发起该调用。" : ""
        })
      });
      return;
    } else if (_0x4c50a1 === "generate-asset") {
      const _0x404268 = _0x4fa679();
      const _0x5f4aba = _0xee8fcb(_0x404268);
      _0x1aea64(_0x4b5931.GENERATE_CHARACTER_IMAGE, {
        characterId: _0x404268?.id,
        appearanceId: _0x5f4aba?.id,
        prompt: _0x5f4aba?.prompt || _0x404268?.description,
        promptPresetId: personReplacementWorkspaceProject.workspace.assetPromptPresetId,
        modelId: personReplacementWorkspaceProject.settings.characterImageModelId,
        provider: personReplacementWorkspaceProject.settings.characterImageProvider,
        providerProfileId: personReplacementWorkspaceProject.settings.characterImageProviderProfileId,
        generationParams: personReplacementWorkspaceProject.settings.characterImageGenerationParams
      });
    } else if (_0x4c50a1 === "batch-generate-assets" && [2, 3].includes(personReplacementWorkspaceProject.workspace.step)) {
      runShotBatch(personReplacementWorkspaceProject.workspace.step === 3 ? "video" : "image");
    } else if (_0x4c50a1 === "batch-generate-assets") {
      runAssetBatch();
    } else if (_0x4c50a1 === "play-character-voice") {
      playPreview(element_8528f9.dataset.storyVoiceAssetId);
    }
  };
  const _0x222a31 = _0x53aa83 => {
    if (!_0x53aa83?.project) {
      return false;
    }
    hide();
    _0x5ad5fa(_0x53aa83.project, _0x53aa83.reason);
    return true;
  };
  const _0x4a9557 = (_0x2df04a, _0x36815d = "scene-reference-change") => _0x222a31(applyPersonReplacementShotSceneReference(personReplacementWorkspaceProject, _0x2df04a, {
    reason: _0x36815d
  }));
  const _0x177a0e = (_0x4c7a04, _0x5d2273 = "person-mapping-clear") => _0x222a31(clearPersonReplacementShotPersonMappings(personReplacementWorkspaceProject, _0x4c7a04, {
    reason: _0x5d2273
  }));
  const _0x4fbb9c = _0x27a8fc => _0x222a31(assignPersonReplacementShotPersonMapping(personReplacementWorkspaceProject, _0x27a8fc));
  const _0x3cc019 = ({
    restoreFocus = false
  } = {}) => {
    const focusTarget = _0x400219?.focusTarget;
    _0x400219 = null;
    element_313f9e?.querySelector?.("[data-person-replacement-mapping-scope-menu]")?.remove?.();
    if (restoreFocus) {
      focusTarget?.focus?.();
    }
  };
  const _0x24001d = ({
    personBox: element_5b5727,
    mapping: _0x548500,
    personLabel = "",
    targetName = "",
    appearanceName = "",
    clientX: _0x452d10,
    clientY: _0x227f68
  } = {}) => {
    if (!element_313f9e || !element_5b5727 || !_0x548500) {
      return false;
    }
    _0x3cc019();
    _0x400219 = {
      mapping: _0x548500,
      focusTarget: element_5b5727
    };
    element_313f9e.insertAdjacentHTML?.("beforeend", personReplacementIdentityPresentation.renderOverlay("mapping-scope", {
      personLabel: personLabel,
      targetName: targetName,
      appearanceName: appearanceName
    }));
    const element_69d61b = element_313f9e.querySelector?.("[data-person-replacement-mapping-scope-menu]");
    if (!element_69d61b) {
      _0x400219 = null;
      return false;
    }
    const _0x44b2c1 = element_313f9e.getBoundingClientRect?.();
    const _0x5b7a35 = element_5b5727.getBoundingClientRect?.();
    const _0x5079fd = element_69d61b.getBoundingClientRect?.();
    if (_0x44b2c1 && _0x5b7a35 && _0x5079fd) {
      const width = _0x5079fd.width || 260;
      const height = _0x5079fd.height || 170;
      const _0x49109f = Number.isFinite(Number(_0x452d10)) ? Number(_0x452d10) : _0x5b7a35.right;
      const _0x56559f = Number.isFinite(Number(_0x227f68)) ? Number(_0x227f68) : _0x5b7a35.top;
      const _0x48636d = clamp(_0x49109f - _0x44b2c1.left - width / 2, 12, _0x44b2c1.width - width - 12, 12);
      const _0x2e1468 = _0x56559f - _0x44b2c1.top + 10;
      const _0x5c800f = _0x2e1468 + height <= _0x44b2c1.height - 12 ? _0x2e1468 : clamp(_0x56559f - _0x44b2c1.top - height - 10, 12, _0x44b2c1.height - height - 12, 12);
      element_69d61b.style?.setProperty?.("--person-replacement-mapping-scope-left", _0x48636d + "px");
      element_69d61b.style?.setProperty?.("--person-replacement-mapping-scope-top", _0x5c800f + "px");
    }
    element_69d61b.querySelector?.("[data-person-replacement-mapping-scope='current']")?.focus?.();
    return true;
  };
  const _0x5e3e48 = (_0x1bc3bc, _0x1b0ee8) => requestPersonReplacementLibraryAssignment({
    project: personReplacementWorkspaceProject,
    selectedAssetIds: _0x1bc3bc,
    targetKind: _0x1b0ee8,
    root: element_313f9e,
    documentObject: documentObject,
    windowObject: windowObject,
    hasWorkspaceIntent: _0x5ad063,
    runIntent: _0x1aea64
  });
  const _0x216894 = event => {
    if (_0x491710?.handleClick(event)) {
      return;
    }
    const _0x30ae8c = _0x432607;
    _0x432607 = null;
    if (_0x30ae8c && (event.target === _0x30ae8c || _0x30ae8c.contains?.(event.target))) {
      event.preventDefault?.();
      event.stopPropagation?.();
      return;
    }
    if (personReplacementExportSubmenuController.handleClick(event)) {
      return;
    }
    if (!event.target?.closest?.("[data-person-replacement-output-menu]")) {
      _0x49c6e0();
    }
    if (!event.target?.closest?.(".person-replacement-library-add-menu-wrap")) {
      _0x34e3ac();
    }
    if (!event.target?.closest?.(".person-replacement-add-voice-menu-wrap")) {
      _0x2b3919();
    }
    if (workspaceAssetLibraryDisclosure.toggleFromTarget(event.target)) {
      return;
    }
    if (_0x49bdfd?.consumeClick?.(event)) {
      return;
    }
    if (!event.target?.closest?.(".story-home-param-picker")) {
      _0x50d3b1();
    }
    if (!event.target?.closest?.("[data-person-replacement-detection-picker]")) {
      _0x2e5978();
    }
    if (_0x14651f(event)) {
      return;
    }
    const _0x2de663 = event.target?.closest?.("[data-person-replacement-shot-cut-timeline]");
    if (workspaceState.isOpen && _0x2de663 && Number(event.detail) > 0 && !event.target?.closest?.("[data-person-replacement-cut-boundary-index]")) {
      event.preventDefault?.();
      seekTimeline(getTimelineSecFromPointer(event, _0x2de663));
      return;
    }
    const _0x1f325d = event.target?.closest?.("[data-story-asset-name-id]");
    if (_0x1f325d && element_313f9e.contains(_0x1f325d)) {
      event.preventDefault?.();
      event.stopPropagation?.();
      hide();
      _0x29099d(_0x1f325d);
      return;
    }
    const element_196267 = event.target?.closest?.("[data-story-home-param-trigger=\"asset-preset\"]");
    if (element_196267 && element_313f9e.contains(element_196267)) {
      const _0x4ba099 = element_196267.closest?.(".story-home-param-picker");
      const _0x2fcf4f = !_0x4ba099?.classList?.contains?.("is-open");
      _0x50d3b1(_0x4ba099);
      _0x4ba099?.classList?.toggle?.("is-open", _0x2fcf4f);
      element_196267.setAttribute?.("aria-expanded", String(_0x2fcf4f));
      return;
    }
    const _0x159b25 = event.target?.closest?.("[data-story-asset-preset-option]");
    if (_0x159b25 && element_313f9e.contains(_0x159b25)) {
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          assetPromptPresetId: normalizePersonReplacementAssetPromptPresetId(_0x159b25.dataset.storyAssetPresetOption)
        }
      }, "asset-prompt-preset");
      return;
    }
    const _0xccd4a2 = event.target?.closest?.("[data-ref-remove-action]");
    if (_0xccd4a2 && element_313f9e.contains(_0xccd4a2)) {
      const text = normalizeText(_0xccd4a2.dataset.refRemoveAction);
      if (["clear-person-replacement-target", "clear-person-replacement-scene-reference"].includes(text)) {
        event.preventDefault?.();
        let _0x4694b3 = null;
        try {
          _0x4694b3 = JSON.parse(_0xccd4a2.dataset.refRemoveValue || "{}");
        } catch {
          _0x4694b3 = null;
        }
        if (_0x4694b3 && text === "clear-person-replacement-target") {
          _0x177a0e(_0x4694b3, "person-mapping-clear-reference");
        } else if (_0x4694b3 && text === "clear-person-replacement-scene-reference") {
          _0x4a9557({
            shotId: _0x4694b3.shotId
          }, "scene-reference-clear");
        }
        return;
      }
    }
    const element_4158e6 = event.target?.closest?.("[data-person-replacement-video-reference-inputs] .ref-thumb-delete");
    if (element_4158e6 && element_313f9e.contains(element_4158e6)) {
      const _0x4d6a17 = element_4158e6.closest?.("[data-slot]");
      if (_0x4d6a17) {
        event.preventDefault?.();
        _0x1aea64(_0x4b5931.REMOVE_REPLACEMENT_VIDEO_INPUT, {
          shotId: personReplacementWorkspaceProject.workspace.selectedShotId,
          slotId: _0x4d6a17.dataset.slot,
          kind: _0x4d6a17.dataset.kind,
          modelId: personReplacementWorkspaceProject.settings.replacementModelId
        }, {}, {
          applyCallbackResult: false
        });
      }
      return;
    }
    const _0x59e9ff = event.target?.closest?.("[data-person-replacement-video-reference-inputs] .ref-upload-slot[data-slot]");
    if (_0x59e9ff && element_313f9e.contains(_0x59e9ff)) {
      const text = normalizeText(_0x59e9ff.dataset.kind);
      _0x282314 = {
        kind: text,
        shotId: personReplacementWorkspaceProject.workspace.selectedShotId,
        slotId: _0x59e9ff.dataset.slot,
        modelId: personReplacementWorkspaceProject.settings.replacementModelId
      };
      const _0x45e061 = element_313f9e.querySelector?.("[data-person-replacement-input='replacement-video-slot']");
      if (_0x45e061) {
        _0x45e061.accept = text === "image" ? "image/*" : "video/*";
        _0x45e061.click?.();
      }
      return;
    }
    const _0xc8af22 = event.target?.closest?.("[data-story-asset-id]");
    if (_0xc8af22 && element_313f9e.contains(_0xc8af22)) {
      const text = normalizeText(_0xc8af22.dataset.storyAssetId);
      if (_0xc8af22.dataset.personReplacementShotCard === "true") {
        const workspaceCardMultiSelection = resolveWorkspaceCardMultiSelection({
          selectedIds: personReplacementWorkspaceProject.workspace.selectedShotIds,
          itemId: text,
          activeItemId: personReplacementWorkspaceProject.workspace.selectedShotId,
          selectionMode: personReplacementWorkspaceProject.workspace.shotSelectionMode,
          shiftKey: event.shiftKey === true
        });
        if (workspaceCardMultiSelection.handled) {
          _0x5ad5fa({
            ...personReplacementWorkspaceProject,
            workspace: {
              ...personReplacementWorkspaceProject.workspace,
              shotSelectionMode: true,
              selectedShotIds: workspaceCardMultiSelection.selectedIds
            }
          }, "shot-selection");
        } else {
          _0x8d81b4(text);
        }
      } else if (personReplacementWorkspaceProject.workspace.step === 2 && _0xc8af22.dataset.personReplacementReplacementAssetKind === "scene") {
        if (personReplacementWorkspaceProject.workspace.selectedSceneId === text) {
          return;
        }
        _0x5ad5fa({
          ...personReplacementWorkspaceProject,
          workspace: {
            ...personReplacementWorkspaceProject.workspace,
            selectedSceneId: text
          }
        }, "replacement-scene-asset-select");
      } else if (personReplacementWorkspaceProject.workspace.step === 2 && _0xc8af22.dataset.personReplacementTargetCharacterId) {
        if (personReplacementWorkspaceProject.workspace.selectedCharacterId === text) {
          return;
        }
        _0x5ad5fa({
          ...personReplacementWorkspaceProject,
          workspace: {
            ...personReplacementWorkspaceProject.workspace,
            selectedCharacterId: text
          }
        }, "replacement-target-asset-select");
      } else if (personReplacementWorkspaceProject.workspace.characterAssetTab === "audio") {
        _0x5ad5fa({
          ...personReplacementWorkspaceProject,
          workspace: {
            ...personReplacementWorkspaceProject.workspace,
            selectedAudioAssetId: text,
            assetSelectionMode: false,
            selectedAssetIds: []
          }
        }, "audio-library-asset-select");
      } else if (personReplacementWorkspaceProject.workspace.characterAssetTab === "scene") {
        const workspaceCardMultiSelection = resolveWorkspaceCardMultiSelection({
          selectedIds: personReplacementWorkspaceProject.workspace.selectedAssetIds,
          itemId: text,
          activeItemId: personReplacementWorkspaceProject.workspace.selectedSceneId,
          selectionMode: personReplacementWorkspaceProject.workspace.assetSelectionMode,
          shiftKey: event.shiftKey === true
        });
        _0x5ad5fa({
          ...personReplacementWorkspaceProject,
          workspace: {
            ...personReplacementWorkspaceProject.workspace,
            ...(workspaceCardMultiSelection.handled ? {
              assetSelectionMode: workspaceCardMultiSelection.selectionMode,
              selectedAssetIds: workspaceCardMultiSelection.selectedIds
            } : {
              selectedSceneId: text
            })
          }
        }, workspaceCardMultiSelection.handled ? "scene-asset-selection" : "scene-asset-select");
      } else if (personReplacementWorkspaceProject.workspace.characterAssetTab === "library") {
        const _0x518472 = personReplacementWorkspaceProject.libraryAssets.find(_0x5c2510 => _0x5c2510.id === text);
        const workspaceCardMultiSelection = resolveWorkspaceCardMultiSelection({
          selectedIds: personReplacementWorkspaceProject.workspace.selectedAssetIds,
          itemId: text,
          activeItemId: personReplacementWorkspaceProject.workspace.selectedLibraryAssetId,
          selectionMode: personReplacementWorkspaceProject.workspace.assetSelectionMode,
          shiftKey: event.shiftKey === true,
          enabled: Boolean(normalizeText(_0x518472?.mediaKind).toLowerCase() === "image" && normalizeText(_0x518472?.sourceUrl || _0x518472?.imageUrl) || normalizeText(_0x518472?.mediaKind).toLowerCase() === "audio" && getPersonReplacementLibraryAudioRef(_0x518472))
        });
        _0x5ad5fa({
          ...personReplacementWorkspaceProject,
          workspace: {
            ...personReplacementWorkspaceProject.workspace,
            selectedLibraryAssetId: text,
            ...(workspaceCardMultiSelection.handled ? {
              assetSelectionMode: true,
              selectedAssetIds: workspaceCardMultiSelection.selectedIds
            } : {})
          }
        }, "library-asset-select");
      } else {
        const workspaceCardMultiSelection = resolveWorkspaceCardMultiSelection({
          selectedIds: personReplacementWorkspaceProject.workspace.selectedAssetIds,
          itemId: text,
          activeItemId: personReplacementWorkspaceProject.workspace.selectedCharacterId,
          selectionMode: personReplacementWorkspaceProject.workspace.assetSelectionMode,
          shiftKey: event.shiftKey === true
        });
        _0x5ad5fa({
          ...personReplacementWorkspaceProject,
          workspace: {
            ...personReplacementWorkspaceProject.workspace,
            ...(workspaceCardMultiSelection.handled ? {
              assetSelectionMode: workspaceCardMultiSelection.selectionMode,
              selectedAssetIds: workspaceCardMultiSelection.selectedIds
            } : {
              selectedCharacterId: text
            })
          }
        }, workspaceCardMultiSelection.handled ? "asset-selection" : "asset-select");
      }
      return;
    }
    const _0x2eecc5 = event.target?.closest?.("[data-story-action]");
    if (_0x2eecc5 && element_313f9e.contains(_0x2eecc5)) {
      _0x1fc5b8(_0x2eecc5, normalizeText(_0x2eecc5.dataset.storyAction));
      return;
    }
    const _0x33276f = event.target?.closest?.("[data-story-open-project]");
    if (_0x33276f && element_313f9e.contains(_0x33276f) && !event.target?.closest?.("[data-story-project-title]")) {
      _0x1aea64(_0x4b5931.OPEN_PROJECT, _0x33276f.dataset.storyOpenProject);
      return;
    }
    if (personReplacementWorkspaceProject.workspace.view === "home" && !event.target?.closest?.("[data-story-project-sort-wrap]")) {
      _0xf15a3d(false);
    }
    if (personReplacementWorkspaceProject.workspace.view === "home" && personReplacementWorkspaceProject.workspace.openProjectMenuId && !event.target?.closest?.("[data-story-project-menu-wrap]")) {
      personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          openProjectMenuId: ""
        }
      });
      element_313f9e?.querySelectorAll?.(".story-project-card.is-menu-open")?.forEach?.(element_5957ae => {
        element_5957ae.classList?.remove?.("is-menu-open");
        const _0x395337 = element_5957ae.querySelector?.("[data-story-action='toggle-project-menu']");
        const _0x429886 = element_5957ae.querySelector?.("[data-story-project-menu]");
        _0x395337?.setAttribute?.("aria-expanded", "false");
        _0x429886?.setAttribute?.("aria-hidden", "true");
        if (_0x429886) {
          _0x429886.hidden = true;
        }
      });
    }
    if (event.target?.closest?.("[data-person-replacement-cut-boundary-index]")) {
      return;
    }
    const element_2479e0 = event.target?.closest?.("[data-person-replacement-action]");
    if (!element_2479e0 || !element_313f9e.contains(element_2479e0)) {
      return;
    }
    const personReplacementAction = element_2479e0.dataset.personReplacementAction;
    if (personReplacementAction === "confirm-person-mapping-scope") {
      const mapping = _0x400219?.mapping;
      const _0xc6ea8a = normalizeText(element_2479e0.dataset.personReplacementMappingScope).toLowerCase() === "current" ? "current" : "all";
      _0x3cc019();
      if (mapping) {
        _0x4fbb9c({
          ...mapping,
          scope: _0xc6ea8a
        });
      }
    } else if (personReplacementAction === "close") {
      _0x55f975.close();
    } else if (personReplacementAction === "back-home") {
      _0x1aea64(_0x4b5931.BACK_HOME, cloneJson(personReplacementWorkspaceProject));
    } else if (personReplacementAction === "open-project") {
      _0x1aea64(_0x4b5931.OPEN_PROJECT, element_2479e0.dataset.projectId);
    } else if (personReplacementAction === "select-step") {
      _0x7544b9(element_2479e0.dataset.personReplacementStep);
    } else if (personReplacementAction === "previous-step") {
      _0x7544b9(personReplacementWorkspaceProject.workspace.step - 1);
    } else if (personReplacementAction === "next-step") {
      _0x7544b9(personReplacementWorkspaceProject.workspace.step + 1);
    } else if (personReplacementAction === "set-video-input-mode") {
      const _0x1b6d88 = element_2479e0.dataset.personReplacementVideoInputMode === PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE ? PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE : PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME;
      if (_0x1b6d88 === personReplacementWorkspaceProject.settings.replacementVideoInputMode) {
        return;
      }
      const _0x174503 = documentObject?.activeElement === element_2479e0;
      const personReplacementVideoParameterPolicy = resolvePersonReplacementVideoParameterPolicy({
        modelId: personReplacementWorkspaceProject.settings.replacementModelId,
        inputMode: _0x1b6d88,
        generationParams: personReplacementWorkspaceProject.settings.replacementVideoGenerationParams,
        resetModeDefaults: true
      });
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        settings: {
          ...personReplacementWorkspaceProject.settings,
          replacementVideoInputMode: _0x1b6d88,
          replacementVideoGenerationParams: personReplacementVideoParameterPolicy.generationParams
        }
      }, "video-input-mode");
      if (_0x174503) {
        element_313f9e.querySelector("[data-person-replacement-action=\"set-video-input-mode\"]")?.focus?.({
          preventScroll: true
        });
      }
    } else if (personReplacementAction === "select-voice-source") {
      selectSource(element_2479e0.dataset.sourceId);
    } else if (personReplacementAction === "extract-clean-voice") {
      _0x1aea64(_0x4b5931.EXTRACT_VOICE, element_2479e0.dataset.sourceId, {}, {
        applyCallbackResult: false
      });
    } else if (personReplacementAction === "cancel-voice-separation") {
      _0x1aea64(_0x4b5931.CANCEL_VOICE_EXTRACTION, element_2479e0.dataset.sourceId, {}, {
        applyCallbackResult: false
      });
    } else if (personReplacementAction === "select-voice-asset") {
      selectVoiceAsset(element_2479e0.dataset.characterId);
    } else if (personReplacementAction === "choose-source-videos") {
      element_313f9e.querySelector("[data-person-replacement-input='source-videos']")?.click?.();
    } else if (personReplacementAction === "remove-source") {
      _0x1aea64(_0x4b5931.REMOVE_SOURCE, {
        sourceId: element_2479e0.dataset.sourceId
      });
    } else if (personReplacementAction === "choose-new-character-images") {
      element_313f9e.querySelector("[data-person-replacement-input='new-character-images']")?.click?.();
    } else if (personReplacementAction === "choose-new-scene-images") {
      element_313f9e.querySelector("[data-person-replacement-input='new-scene-images']")?.click?.();
    } else if (personReplacementAction === "choose-new-audio-files") {
      element_313f9e.querySelector("[data-person-replacement-input='new-audio-files']")?.click?.();
    } else if (personReplacementAction === "cancel-character-voice-library") {
      const _0x24f98a = _0x2281fc;
      _0x2281fc = "";
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          characterAssetTab: "character",
          selectedCharacterId: _0x24f98a || personReplacementWorkspaceProject.workspace.selectedCharacterId,
          assetSelectionMode: false,
          selectedAssetIds: []
        }
      }, "character-voice-library-cancel");
    } else if (personReplacementAction === "confirm-character-voice-library") {
      const _0x3187b7 = _0x2281fc;
      const text = normalizeText(element_2479e0.dataset.personReplacementAudioAssetId);
      const _0x27dbc6 = personReplacementWorkspaceProject.audioAssets.find(_0x249a5a => _0x249a5a.id === (text || personReplacementWorkspaceProject.workspace.selectedAudioAssetId) && normalizeText(_0x249a5a?.mediaKind).toLowerCase() === "audio");
      if (!_0x3187b7 || !getPersonReplacementLibraryAudioRef(_0x27dbc6)) {
        windowObject?.showToast?.("请选择要添加的人设声音。", "warn");
        return;
      }
      const _0x56e83c = _0x1502ee => {
        if (!_0x1502ee) {
          return;
        }
        _0x2281fc = "";
        _0x5ad5fa({
          ...personReplacementWorkspaceProject,
          workspace: {
            ...personReplacementWorkspaceProject.workspace,
            characterAssetTab: "character",
            selectedCharacterId: _0x3187b7,
            assetSelectionMode: false,
            selectedAssetIds: []
          }
        }, "character-voice-library-confirm");
      };
      const _0x5c2120 = _0x1aea64(_0x4b5931.SELECT_CHARACTER_VOICE_LIBRARY, {
        characterId: _0x3187b7,
        asset: cloneJson(_0x27dbc6)
      });
      if (_0x5c2120?.then) {
        _0x5c2120.then(_0x56e83c);
      } else {
        _0x56e83c(_0x5c2120);
      }
    } else if (personReplacementAction === "toggle-library-add-targets") {
      const _0x202950 = element_2479e0.closest?.(".person-replacement-library-add-menu-wrap");
      const _0x300933 = !_0x202950?.classList?.contains?.("is-open");
      _0x34e3ac(_0x202950);
      _0x39fd0d(_0x202950, _0x300933);
    } else if (personReplacementAction === "add-library-assets-to-project" || personReplacementAction === "add-library-assets-to-characters") {
      const text = normalizeText(element_2479e0.dataset.personReplacementLibraryTargetKind);
      const _0x2cad5c = personReplacementAction === "add-library-assets-to-characters" ? "character" : ["character", "scene", "audio"].includes(text) ? text : "character";
      _0x39fd0d(element_2479e0.closest?.(".person-replacement-library-add-menu-wrap"), false);
      const _0x4b534c = personReplacementWorkspaceProject.workspace.assetSelectionMode ? personReplacementWorkspaceProject.workspace.selectedAssetIds : [personReplacementWorkspaceProject.workspace.selectedLibraryAssetId];
      _0x5e3e48(_0x4b534c, _0x2cad5c);
    } else if (personReplacementAction === "select-character-asset-tab") {
      const text = normalizeText(element_2479e0.dataset.assetTab);
      const _0xe8cf = ["character", "scene", "audio", "library"].includes(text) ? text : "character";
      const _0x5c043e = _0xe8cf === "library" ? _0x4cd68f(personReplacementWorkspaceProject) : personReplacementWorkspaceProject;
      const _0x449980 = _0xe8cf === "audio" ? getPersonReplacementProjectAudioAssets(_0x5c043e) : [];
      const _0x1d8189 = _0xe8cf === "audio" ? _0x449980.some(_0xe22e4e => _0xe22e4e.id === _0x5c043e.workspace.selectedAudioAssetId) ? _0x5c043e.workspace.selectedAudioAssetId : _0x449980[0]?.id || "" : _0x5c043e.workspace.selectedAudioAssetId;
      if (_0xe8cf !== "audio") {
        _0x2281fc = "";
      }
      _0x5ad5fa({
        ..._0x5c043e,
        workspace: {
          ..._0x5c043e.workspace,
          characterAssetTab: _0xe8cf,
          selectedAudioAssetId: _0x1d8189,
          assetSelectionMode: false,
          selectedAssetIds: []
        }
      }, "character-asset-tab");
    } else if (personReplacementAction === "toggle-smart-clip-settings") {
      _0x1e6410({
        workspace: {
          smartClipSettingsOpen: !personReplacementWorkspaceProject.workspace.smartClipSettingsOpen
        }
      });
    } else if (personReplacementAction === "set-smart-clip-mode") {
      _0x1e6410({
        settings: {
          smartClipMode: element_2479e0.dataset.smartClipMode
        }
      }, {
        notify: true
      });
    } else if (personReplacementAction === "set-smart-clip-fps") {
      _0x1e6410({
        settings: {
          smartClipFps: Number(element_2479e0.dataset.smartClipFps)
        }
      }, {
        notify: true
      });
    } else if (personReplacementAction === "process-sources") {
      _0x1aea64(_0x4b5931.PROCESS_SOURCES, {
        mode: element_2479e0.dataset.processingMode
      });
    } else if (personReplacementShotCutSession.handleAction(personReplacementAction, {
      target: element_2479e0,
      event: event
    })) {} else if (personReplacementAction === "select-shot") {
      close({
        animate: false,
        renderWorkspace: false
      });
      _0x8d81b4(element_2479e0.dataset.shotId);
    } else if (personReplacementAction === "select-composite-full-video") {
      if (buildPersonReplacementCompositePreviewSnapshot(personReplacementWorkspaceProject).fullAvailable) {
        _0x5ad5fa({
          ...personReplacementWorkspaceProject,
          workspace: {
            ...personReplacementWorkspaceProject.workspace,
            compositePreviewMode: "full"
          }
        }, "composite-full-video-select");
      }
    } else if (personReplacementAction === "toggle-source-identity-selection") {
      const text = normalizeText(element_2479e0.dataset.sourceCharacterId);
      const set2 = new Set(personReplacementWorkspaceProject.workspace.selectedIdentityIds);
      if (set2.has(text)) {
        set2.delete(text);
      } else {
        set2.add(text);
      }
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          selectedIdentityIds: [...set2]
        }
      }, "identity-selection");
    } else if (personReplacementAction === "merge-source-identities") {
      _0x1aea64(_0x4b5931.MERGE_SOURCE_IDENTITIES, {
        sourceCharacterIds: personReplacementWorkspaceProject.workspace.selectedIdentityIds
      });
    } else if (personReplacementAction === "toggle-detection-picker") {
      const _0x264b42 = element_2479e0.closest?.("[data-person-replacement-detection-picker]");
      const _0x42b903 = !_0x264b42?.classList?.contains?.("is-open");
      _0x2e5978(_0x264b42);
      _0x6e2fc3(_0x264b42, _0x42b903);
    } else if (personReplacementAction === "select-detection-picker-option") {
      const _0x4fa890 = element_2479e0.closest?.("[data-person-replacement-detection-picker]");
      const text = normalizeText(_0x4fa890?.dataset?.personReplacementDetectionPicker);
      const text2 = normalizeText(element_2479e0.dataset.personReplacementDetectionPickerOption);
      const text3 = normalizeText(element_2479e0.querySelector?.("span")?.textContent, text2);
      const text4 = normalizeText(element_2479e0.dataset.personReplacementSourceCharacterId);
      const element_689f9d = _0x4fa890?.querySelector?.("[data-person-replacement-detection-picker-trigger]");
      const _0x5965d2 = element_689f9d?.querySelector?.("[data-person-replacement-detection-picker-value]");
      const _0x10dfbd = text === "label" && text2 === PERSON_REPLACEMENT_CUSTOM_LABEL_VALUE;
      if (_0x10dfbd && element_689f9d) {
        _0x4fa890.dataset.personReplacementPreviousValue = normalizeText(element_689f9d.value);
        _0x4fa890.dataset.personReplacementPreviousLabel = normalizeText(_0x5965d2?.textContent);
        _0x4fa890.dataset.personReplacementPreviousSourceCharacterId = normalizeText(element_689f9d.dataset?.personReplacementSelectedSourceCharacterId);
      }
      if (element_689f9d) {
        element_689f9d.value = text2;
        if (text === "label" && !_0x10dfbd) {
          element_689f9d.dataset.personReplacementSelectedSourceCharacterId = text4;
        }
        element_689f9d.setAttribute("aria-label", (text === "label" ? "人物名称" : text === "scope" ? "替换范围" : "人物朝向") + "：" + text3);
      }
      if (_0x5965d2) {
        _0x5965d2.textContent = text3;
      }
      _0x4fa890?.querySelectorAll?.("[data-person-replacement-detection-picker-option]")?.forEach?.(element_5d82ac => {
        const _0x14622e = element_5d82ac === element_2479e0;
        element_5d82ac.classList?.toggle?.("is-selected", _0x14622e);
        element_5d82ac.setAttribute?.("aria-selected", String(_0x14622e));
      });
      if (text === "label") {
        const element_57be05 = _0x4fa890?.querySelector?.("[data-person-replacement-person-custom-label]");
        const _0xb652a4 = text2 === PERSON_REPLACEMENT_CUSTOM_LABEL_VALUE;
        if (element_689f9d) {
          element_689f9d.hidden = _0xb652a4;
        }
        if (element_57be05) {
          element_57be05.hidden = !_0xb652a4;
          if (_0xb652a4) {
            element_57be05.value = "";
            element_57be05.focus?.();
          }
        }
      }
      _0x6e2fc3(_0x4fa890, false);
      const _0x52f0dc = _0x4fa890?.closest?.(".person-replacement-detection-box");
      if (text === "orientation") {
        const _0xa1c6ea = _0x52f0dc?.querySelector?.("[data-person-replacement-person-label]");
        _0x171208({
          detectionBox: _0x52f0dc,
          label: _0xa1c6ea?.querySelector?.("[data-person-replacement-detection-picker-value]")?.textContent,
          sourceCharacterId: _0xa1c6ea?.dataset?.personReplacementSelectedSourceCharacterId,
          orientation: text2
        });
      } else if (text === "scope") {
        _0x1aea64(_0x4b5931.UPDATE_PEOPLE, {
          shotId: normalizeText(_0x52f0dc?.dataset?.shotId || personReplacementWorkspaceProject.workspace.selectedShotId),
          updates: [{
            personId: normalizeText(_0x52f0dc?.dataset?.personId),
            replacementScope: text2
          }]
        });
      } else if (text2 !== PERSON_REPLACEMENT_CUSTOM_LABEL_VALUE) {
        _0x171208({
          detectionBox: _0x52f0dc,
          label: text3,
          sourceCharacterId: text4
        });
      }
    } else if (personReplacementAction === "delete-detection-custom-label") {
      const text = normalizeText(element_2479e0.dataset.personReplacementCustomLabel);
      if (!text || isGeneratedPersonReplacementLabel(text)) {
        return;
      }
      const set2 = new Set(personReplacementWorkspaceProject.workspace.removedCustomPersonLabels);
      set2.add(text);
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          removedCustomPersonLabels: [...set2]
        }
      }, "person-custom-label-delete");
    } else if (personReplacementAction === "clear-person-mapping") {
      _0x177a0e({
        shotId: element_2479e0.dataset.shotId,
        personId: element_2479e0.dataset.personId
      });
    } else if (personReplacementAction === "delete-person") {
      clearKeyboardSelection();
      _0x3e96f5(_0x4b5931.DELETE_PEOPLE, {
        shotId: element_2479e0.dataset.shotId,
        personIds: [element_2479e0.dataset.personId]
      });
    } else if (personReplacementAction === "clear-shot-people") {
      const text = normalizeText(element_2479e0.dataset.shotId || personReplacementWorkspaceProject.workspace.selectedShotId);
      const _0x3cb434 = personReplacementWorkspaceProject.shots.find(_0x21e88f => _0x21e88f.id === text);
      const _0x2b5a9e = getPersonReplacementBoxedPeople(_0x3cb434).map(_0xce9f1d => normalizeText(_0xce9f1d.id)).filter(Boolean);
      if (!_0x2b5a9e.length) {
        return;
      }
      clearKeyboardSelection();
      clearBatchSelection();
      _0x3e96f5(_0x4b5931.DELETE_PEOPLE, {
        shotId: text,
        personIds: _0x2b5a9e
      });
    } else if (personReplacementAction === "toggle-prompt-enhancement" || personReplacementAction === "toggle-prompt-mode") {
      const personReplacementPromptControlAction = applyPersonReplacementPromptControlAction(personReplacementWorkspaceProject, personReplacementAction, element_2479e0, getShotRenderState().generatingShotIds);
      if (!personReplacementPromptControlAction) {
        return;
      }
      personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
        ...personReplacementWorkspaceProject,
        ...personReplacementPromptControlAction.patch
      });
      syncPersonReplacementPromptModeControl(element_313f9e, personReplacementWorkspaceProject, getShotRenderState().generatingShotIds);
      _0x25dce3(personReplacementPromptControlAction.reason);
      if (personReplacementAction === "toggle-prompt-mode") {
        syncPersonReplacementImagePromptGate(element_313f9e, personReplacementWorkspaceProject, _0x2106d9());
      }
    } else if (personReplacementAction === "generate-replacement-image") {
      if (personReplacementWorkspaceProject.workspace.shotSelectionMode) {
        if (isShotBatchForCurrentProject()) {
          cancelShotBatch();
          return;
        }
        runShotBatch("image");
        return;
      }
      const _0x1327d8 = personReplacementImagePresentation.build(personReplacementWorkspaceProject);
      const selectedShot = _0x1327d8.selectedShot;
      const duplicateRoleLabels = _0x1327d8.gate.duplicateRoleLabels;
      if (!_0x1327d8.gate.sceneOnly && duplicateRoleLabels.length) {
        windowObject?.showToast?.("同一镜头内角色不能重复：" + duplicateRoleLabels.join("、") + "。请修改红色框中的角色名。", "warn");
        return;
      }
      if (!_0x1327d8.gate.sceneOnly && _0x1327d8.gate.unresolvedOrientationPersonIds.length) {
        windowObject?.showToast?.("还有 " + _0x1327d8.gate.unresolvedOrientationPersonIds.length + " 个人物未确认朝向，请先选择朝向。", "warn");
        return;
      }
      const _0x4ffb2c = element_313f9e?.querySelector?.("[data-person-replacement-keyframe-stage] > img");
      _0x1aea64(_0x4b5931.GENERATE_REPLACEMENT_IMAGE, {
        projectId: personReplacementWorkspaceProject.id,
        shotId: personReplacementWorkspaceProject.workspace.selectedShotId,
        sourceImageSize: resolvePersonReplacementSourceImageSize(_0x4ffb2c, selectedShot)
      }, {}, {
        applyCallbackResult: false
      });
    } else if (personReplacementAction === "generate-replacement-video") {
      if (personReplacementWorkspaceProject.workspace.shotSelectionMode) {
        if (isShotBatchForCurrentProject()) {
          cancelShotBatch();
          return;
        }
        runShotBatch("video");
        return;
      }
      const selectedShotId = personReplacementWorkspaceProject.workspace.selectedShotId;
      const personReplacementVideoGenerationState = resolvePersonReplacementVideoGenerationState(personReplacementWorkspaceProject.workspace, selectedShotId);
      if (isPersonReplacementVideoGenerationActive(personReplacementVideoGenerationState)) {
        _0x1aea64(_0x4b5931.CANCEL_REPLACEMENT_VIDEO, {
          projectId: personReplacementWorkspaceProject.id,
          shotId: selectedShotId
        }, {}, {
          applyCallbackResult: false
        });
        return;
      }
      _0x1aea64(_0x4b5931.GENERATE_REPLACEMENT_VIDEO, {
        projectId: personReplacementWorkspaceProject.id,
        shotId: selectedShotId
      }, {}, {
        applyCallbackResult: false
      });
    } else if (personReplacementAction === "trim-current-video") {
      _0x37793c(element_2479e0.dataset.shotId);
    } else if (personReplacementAction === "toggle-video-replacement-sync-playback") {
      personReplacementVideoPlaybackController.toggleSyncEnabled();
    } else if (personReplacementAction === "toggle-comparison-playback") {
      personReplacementCompositePreviewController.togglePlayback();
    } else if (personReplacementAction === "set-preview-track") {
      _0x50e570(element_2479e0.dataset.previewTrack);
    } else if (personReplacementAction === "compose-output") {
      _0x1aea64(_0x4b5931.COMPOSE_OUTPUT, cloneJson(personReplacementWorkspaceProject), {}, {
        applyCallbackResult: false
      });
    } else if (personReplacementAction === "toggle-output-menu") {
      _0x5d03e7(element_2479e0);
    } else if (personReplacementAction === "sync-all-clips-to-canvas") {
      _0x49c6e0();
      _0x1aea64(_0x4b5931.ADD_OUTPUT_TO_CANVAS, {
        scope: PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS,
        project: cloneJson(personReplacementWorkspaceProject)
      }, {}, {
        applyCallbackResult: false
      });
    } else if (personReplacementAction === "sync-project-to-canvas") {
      _0x49c6e0();
      _0x1aea64(_0x4b5931.ADD_OUTPUT_TO_CANVAS, {
        scope: PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT,
        project: cloneJson(personReplacementWorkspaceProject)
      }, {}, {
        applyCallbackResult: false
      });
    } else if (Object.hasOwn({
      "export-final-video": 1,
      "export-all-clips-and-images": 1,
      "export-premiere-xml": 1,
      "export-jianying-draft": 1
    }, personReplacementAction)) {
      _0x49c6e0();
      _0x1aea64(_0x4b5931.EXPORT_OUTPUT, {
        mode: personReplacementAction.slice("export-".length),
        project: cloneJson(personReplacementWorkspaceProject)
      }, {}, {
        applyCallbackResult: false
      });
    }
  };
  const _0x237087 = _0x559258 => {
    if (_0x559258.target?.matches?.("[data-story-project-search]")) {
      const _0x2e6c39 = Number(_0x559258.target.selectionStart);
      personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          projectSearchQuery: _0x559258.target.value,
          openProjectMenuId: "",
          pendingDeleteProjectId: ""
        }
      });
      _0x559258.target.value = personReplacementWorkspaceProject.workspace.projectSearchQuery;
      const _0x69831d = refreshWorkspaceProjectResultsInPlace({
        root: _0x559258.target.closest?.(".story-home-page") || element_313f9e,
        documentObject: documentObject,
        renderResults: () => personReplacementShellPresentation.renderHomeProjectResults(personReplacementWorkspaceProject)
      });
      if (!_0x69831d) {
        _0x3567fe();
      }
      const _0x5455e0 = _0x69831d ? _0x559258.target : element_313f9e?.querySelector?.("[data-story-project-search]");
      _0x5455e0?.focus?.();
      if (Number.isFinite(_0x2e6c39)) {
        _0x5455e0?.setSelectionRange?.(_0x2e6c39, _0x2e6c39);
      }
      return;
    }
    if (_0x559258.target?.matches?.("[data-story-project-title]")) {
      const text = normalizeText(_0x559258.target.dataset.storyProjectTitle);
      personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
        ...personReplacementWorkspaceProject,
        libraryProjects: personReplacementWorkspaceProject.libraryProjects.map(_0x2e8264 => normalizeText(_0x2e8264?.id) === text ? {
          ..._0x2e8264,
          title: _0x559258.target.value
        } : _0x2e8264)
      });
      return;
    }
    if (_0x559258.target?.matches?.("[data-story-asset-prompt]")) {
      const _0x442e13 = _0x4fa679();
      const _0x462eaf = _0xee8fcb(_0x442e13);
      if (!_0x442e13 || !_0x462eaf) {
        return;
      }
      personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
        ...personReplacementWorkspaceProject,
        characters: personReplacementWorkspaceProject.characters.map(_0x371849 => _0x371849.id === _0x442e13.id ? {
          ..._0x371849,
          appearances: _0x371849.appearances.map(_0x5a157a => _0x5a157a.id === _0x462eaf.id ? {
            ..._0x5a157a,
            prompt: readPersonReplacementAssetPromptText(_0x559258.target)
          } : _0x5a157a)
        } : _0x371849)
      });
      _0x25dce3("appearance-prompt");
      return;
    }
    if (_0x559258.target?.dataset?.personReplacementField === "image-prompt") {
      if (shouldSkipPromptTriggerForBulkInput(_0x559258)) {
        return;
      }
      const shotId = _0x559258.target.dataset.shotId;
      const _0xc96707 = _0x559258.target.matches?.("[contenteditable=\"true\"]") ? sanitizePromptHtmlForCommit(_0x559258.target.innerHTML) : _0x559258.target.value;
      personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
        ...personReplacementWorkspaceProject,
        shots: personReplacementWorkspaceProject.shots.map(_0x2b2b1f => _0x2b2b1f.id === shotId ? {
          ..._0x2b2b1f,
          imagePrompt: _0xc96707
        } : _0x2b2b1f)
      });
      _0x25dce3("image-prompt");
      return;
    }
    if (_0x559258.target?.dataset?.personReplacementField === "video-prompt") {
      if (_0x559258.type === "input") {
        checkSlashTrigger(_0x559258, {
          promptEl: _0x559258.target,
          nodeType: "ai-video",
          nodeId: "",
          onPromptCommit: () => _0x4c8f88(_0x559258.target, "video-prompt"),
          onGenerate: (_0x47afe7, _0x951b79) => _0x3291e5(_0x559258.target, _0x47afe7, _0x951b79)
        });
      }
      _0x4c8f88(_0x559258.target);
    }
  };
  const _0x55384e = _0x5d22bf => {
    const personReplacementInput = _0x5d22bf.target?.dataset?.personReplacementInput;
    if (personReplacementInput) {
      const _0x501ef6 = Array.from(_0x5d22bf.target.files || []);
      if (personReplacementInput === "source-videos") {
        _0x4dcfca(_0x501ef6.filter(isPersonReplacementVideoFile));
      } else if (personReplacementInput === "new-character-images") {
        const _0x229068 = _0x501ef6.filter(isPersonReplacementImageFile);
        if (_0x229068.length) {
          _0x8391a3("character", () => _0x10ec58(_0x229068));
        }
      } else if (personReplacementInput === "new-scene-images") {
        const _0x25912a = _0x501ef6.filter(isPersonReplacementImageFile);
        if (_0x25912a.length) {
          _0x8391a3("scene", () => _0x1aea64(_0x4b5931.SELECT_NEW_SCENE_IMAGES, _0x25912a));
        }
      } else if (personReplacementInput === "new-audio-files") {
        const _0x8fa224 = _0x501ef6.filter(isPersonReplacementAudioFile);
        if (_0x8fa224.length) {
          _0x8391a3("audio", () => _0x1aea64(_0x4b5931.SELECT_NEW_AUDIO_FILES, _0x8fa224));
        }
      } else if (personReplacementInput === "appearance-image" && _0x501ef6[0]) {
        _0x1aea64(_0x4b5931.SELECT_CHARACTER_REFERENCE, _0x501ef6[0], _0x282314 || {});
      } else if (personReplacementInput === "replacement-image" && _0x501ef6[0]) {
        _0x1aea64(_0x4b5931.SELECT_REPLACEMENT_IMAGE, _0x501ef6[0], _0x282314 || {}, {
          applyCallbackResult: false
        });
      } else if (personReplacementInput === "replacement-video-result" && _0x501ef6[0]) {
        const _0x7c7bf3 = _0x5e3e1e;
        const _0x5b8a75 = _0x282314 || {};
        runWorkspaceVideoDownloadAction(_0x7c7bf3, () => Promise.resolve(_0x1aea64(_0x4b5931.SELECT_REPLACEMENT_VIDEO_RESULT, _0x501ef6[0], _0x5b8a75, {
          applyCallbackResult: false
        }))).catch(() => {});
      } else if (personReplacementInput === "replacement-video-slot" && _0x501ef6[0]) {
        _0x1aea64(_0x4b5931.SELECT_REPLACEMENT_VIDEO_INPUT, _0x501ef6[0], _0x282314 || {}, {
          applyCallbackResult: false
        });
      } else if (personReplacementInput === "character-voice" && _0x501ef6[0]) {
        _0x1aea64(_0x4b5931.SELECT_CHARACTER_VOICE, _0x501ef6[0], _0x282314 || {});
      }
      _0x5d22bf.target.value = "";
      _0x282314 = null;
      _0x5e3e1e = null;
      return;
    }
    if (_0x5d22bf.target?.matches?.("[data-story-project-title]")) {
      const text = normalizeText(_0x5d22bf.target.dataset.storyProjectTitle);
      const text2 = normalizeText(_0x5d22bf.target.value, "未命名人物替换项目");
      _0x5d22bf.target.value = text2;
      _0x1aea64(_0x4b5931.RENAME_PROJECT, {
        projectId: text,
        title: text2
      });
    } else if (_0x5d22bf.target?.matches?.("[data-person-replacement-composite-project-title]")) {
      const text = normalizeText(_0x5d22bf.target.value) || "未命名人物替换项目";
      _0x5d22bf.target.value = text;
      if (text !== personReplacementWorkspaceProject.title) {
        _0x1aea64(_0x4b5931.RENAME_PROJECT, {
          projectId: personReplacementWorkspaceProject.id,
          title: text
        });
      }
    } else if (_0x5d22bf.target?.matches?.("[data-story-asset-prompt]")) {
      _0x237087(_0x5d22bf);
    } else if (_0x5d22bf.target?.dataset?.personReplacementField === "image-prompt" || _0x5d22bf.target?.dataset?.personReplacementField === "video-prompt") {
      _0x237087(_0x5d22bf);
      if (_0x5d22bf.target.dataset.personReplacementField === "video-prompt") {
        _0x25dce3("video-prompt");
      }
    } else if (_0x5d22bf.target?.dataset?.personReplacementField === "voice-source") {
      _0x5ad5fa({
        ...personReplacementWorkspaceProject,
        workspace: {
          ...personReplacementWorkspaceProject.workspace,
          selectedVoiceSourceId: _0x5d22bf.target.value
        }
      }, "voice-source");
    }
  };
  const _0x1bce06 = _0x499da6 => {
    personReplacementExportSubmenuController.handleFocusOut(_0x499da6);
    const _0x10513c = _0x499da6.target?.closest?.("[data-person-replacement-person-custom-label]");
    if (_0x10513c) {
      _0x318c43(_0x10513c);
    }
    const _0x36f893 = _0x499da6.target?.closest?.("[data-person-replacement-detection-picker]");
    if (_0x36f893 && !_0x36f893.contains?.(_0x499da6.relatedTarget)) {
      _0x6e2fc3(_0x36f893, false);
    }
    const _0x4420b9 = _0x499da6.target?.closest?.("[data-story-asset-name-id][contenteditable=\"true\"]");
    if (_0x4420b9) {
      _0x19608f(_0x4420b9);
    }
  };
  const _0x4d08ed = event => {
    hide();
    const element_49e574 = event.target?.closest?.("[data-person-replacement-voice-asset-id]");
    if (element_49e574) {
      const text = normalizeText(element_49e574.dataset?.personReplacementVoiceAssetId);
      if (!event.dataTransfer || !text || element_49e574.disabled) {
        event.preventDefault?.();
        return;
      }
      event.dataTransfer.effectAllowed = "copy";
      event.dataTransfer.setData(PERSON_REPLACEMENT_VOICE_ASSET_DRAG_TYPE, JSON.stringify({
        characterId: text
      }));
      applyWorkspaceAssetNativeDragPreview(event.dataTransfer, element_49e574.querySelector?.(".person-replacement-voice-asset-image img") || element_49e574);
      element_49e574.classList?.add?.("is-voice-asset-dragging");
      element_313f9e?.classList?.add?.("is-voice-asset-dragging");
      return;
    }
    const element_518fb7 = event.target?.closest?.("[data-person-replacement-target-character-id], [data-person-replacement-target-scene-id]");
    if (!element_518fb7 || !event.dataTransfer) {
      event.preventDefault?.();
      return;
    }
    if (event.target?.closest?.(".at-mention-variant-arrow")) {
      event.preventDefault?.();
      return;
    }
    const text = normalizeText(element_518fb7.dataset.personReplacementTargetSceneId);
    const text2 = normalizeText(element_518fb7.dataset.personReplacementTargetCharacterId);
    const text3 = normalizeText(text ? element_518fb7.dataset.personReplacementTargetSceneAppearanceId : element_518fb7.dataset.personReplacementTargetAppearanceId);
    if (!text && !text2 || !text3) {
      event.preventDefault?.();
      return;
    }
    _0x38f85d = true;
    event.dataTransfer.effectAllowed = "copy";
    if (text) {
      event.dataTransfer.setData(PERSON_REPLACEMENT_SCENE_ASSET_DRAG_TYPE, JSON.stringify({
        sceneId: text,
        appearanceId: text3
      }));
    } else {
      event.dataTransfer.setData("application/x-person-replacement-target", JSON.stringify({
        characterId: text2,
        appearanceId: text3
      }));
    }
    applyWorkspaceAssetNativeDragPreview(event.dataTransfer, element_518fb7.querySelector?.(".story-asset-card-image") || element_518fb7);
    element_518fb7.classList?.add?.("is-story-asset-dragging");
  };
  const _0x1182fe = element_14e127 => {
    const element_5a1a2d = element_14e127?.querySelector?.(".story-asset-card-image");
    const text = normalizeText(element_5a1a2d?.currentSrc || element_5a1a2d?.src || element_5a1a2d?.getAttribute?.("src"));
    if (!element_5a1a2d || !text || !documentObject?.createElement) {
      return null;
    }
    const _0x71b75f = element_5a1a2d.getBoundingClientRect?.() || element_14e127.getBoundingClientRect?.() || {};
    const _0x494406 = Math.max(1, Number(_0x71b75f.width) || 128);
    const _0x271049 = Math.max(1, Number(_0x71b75f.height) || _0x494406);
    const _0x2865eb = Math.min(160, Math.max(96, _0x494406));
    const _0x50fef3 = Math.max(54, Math.round(_0x2865eb * _0x271049 / _0x494406));
    const element = documentObject.createElement("div");
    const element2 = documentObject.createElement("img");
    element.className = "story-asset-drag-preview person-replacement-target-asset-drag-preview";
    element.setAttribute("aria-hidden", "true");
    element.style.width = Math.round(_0x2865eb) + "px";
    element.style.height = Math.round(_0x50fef3) + "px";
    element2.src = text;
    element2.alt = "";
    element2.draggable = false;
    element.appendChild(element2);
    documentObject.body?.appendChild?.(element);
    return element;
  };
  const _0x3ab610 = (element_4c68a3, event) => {
    if (!element_4c68a3) {
      return;
    }
    const _0x48bc9f = Number(event?.clientX) || 0;
    const _0xc0fd87 = Number(event?.clientY) || 0;
    const _0x4e9251 = element_4c68a3.getBoundingClientRect?.() || {};
    const _0x503f8a = Math.max(1, Number(_0x4e9251.width) || Number.parseFloat(element_4c68a3.style.width) || 1);
    const _0x395271 = Math.max(1, Number(_0x4e9251.height) || Number.parseFloat(element_4c68a3.style.height) || 1);
    const POSITIVE_INFINITY = Number(windowObject?.innerWidth) || Number.POSITIVE_INFINITY;
    const POSITIVE_INFINITY2 = Number(windowObject?.innerHeight) || Number.POSITIVE_INFINITY;
    const _0x315abf = 8;
    let _0x19a780 = _0x48bc9f + WORKSPACE_ASSET_DRAG_PREVIEW_POINTER_GAP;
    let _0x70ee18 = _0xc0fd87 + WORKSPACE_ASSET_DRAG_PREVIEW_POINTER_GAP;
    if (_0x19a780 + _0x503f8a > POSITIVE_INFINITY - _0x315abf) {
      _0x19a780 = _0x48bc9f - _0x503f8a - WORKSPACE_ASSET_DRAG_PREVIEW_POINTER_GAP;
    }
    if (_0x70ee18 + _0x395271 > POSITIVE_INFINITY2 - _0x315abf) {
      _0x70ee18 = _0xc0fd87 - _0x395271 - WORKSPACE_ASSET_DRAG_PREVIEW_POINTER_GAP;
    }
    element_4c68a3.style.transform = "translate3d(" + Math.max(_0x315abf, _0x19a780) + "px, " + Math.max(_0x315abf, _0x70ee18) + "px, 0)";
  };
  const _0x1321ea = event => {
    const _0x5148df = documentObject?.elementFromPoint?.(Number(event?.clientX) || 0, Number(event?.clientY) || 0);
    const _0x5ae274 = _0x5148df?.closest?.("[data-person-replacement-person-drop]");
    if (_0x5ae274 && element_313f9e?.contains?.(_0x5ae274)) {
      return _0x5ae274;
    } else {
      return null;
    }
  };
  const _0x2c9cf5 = event => {
    const _0x5e7d09 = documentObject?.elementFromPoint?.(Number(event?.clientX) || 0, Number(event?.clientY) || 0);
    const _0x2fca50 = _0x5e7d09?.closest?.("[data-person-replacement-keyframe-stage]");
    if (_0x2fca50 && element_313f9e?.contains?.(_0x2fca50)) {
      return _0x2fca50;
    } else {
      return null;
    }
  };
  const _0x2ca763 = _0x62dc9d => {
    if (_0x4c2c62 === _0x62dc9d) {
      return;
    }
    _0x4c2c62?.classList?.remove?.("is-scene-reference-drop-target");
    _0x4c2c62 = _0x62dc9d || null;
    _0x4c2c62?.classList?.add?.("is-scene-reference-drop-target");
  };
  const _0x323e64 = ({
    personBox: _0x1ef3b5,
    target: _0x54be0a,
    clientX = 0,
    clientY = 0
  } = {}) => {
    if (!_0x1ef3b5 || !normalizeText(_0x54be0a?.characterId) || !normalizeText(_0x54be0a?.appearanceId)) {
      return false;
    }
    const _0x41ccd7 = {
      shotId: _0x1ef3b5.dataset.shotId,
      personId: _0x1ef3b5.dataset.personId,
      targetCharacterId: _0x54be0a.characterId,
      targetAppearanceId: _0x54be0a.appearanceId
    };
    const _0x4ad52d = personReplacementWorkspaceProject.shots.find(_0x21edc1 => _0x21edc1.id === normalizeText(_0x41ccd7.shotId));
    const _0x4b7079 = _0x4ad52d?.people?.find(_0x1e4962 => _0x1e4962.id === normalizeText(_0x41ccd7.personId));
    if (!_0x4b7079) {
      return false;
    }
    const text = normalizeText(_0x4b7079.sourceCharacterId);
    const targetCharacterId = personReplacementWorkspaceProject.mappings.find(_0x9095f9 => normalizeText(_0x9095f9.sourceCharacterId) === text)?.targetCharacterId;
    const _0x1cd26b = Boolean(normalizeText(_0x4b7079.targetCharacterId) || normalizeText(targetCharacterId));
    if (_0x1cd26b) {
      const _0x48d3af = personReplacementWorkspaceProject.characters.find(_0x1b4138 => _0x1b4138.id === normalizeText(_0x54be0a.characterId));
      const characterAppearance = getCharacterAppearance(_0x48d3af, normalizeText(_0x54be0a.appearanceId));
      _0x24001d({
        personBox: _0x1ef3b5,
        mapping: _0x41ccd7,
        personLabel: normalizeText(_0x4b7079.label, text || "当前人物"),
        targetName: normalizeText(_0x48d3af?.name, "目标人物"),
        appearanceName: normalizeText(characterAppearance?.name, "当前形象"),
        clientX: clientX,
        clientY: clientY
      });
    } else {
      _0x4fbb9c(_0x41ccd7);
    }
    blockDropTarget({
      assetId: normalizeText(_0x54be0a.characterId),
      shotId: normalizeText(_0x41ccd7.shotId),
      personId: normalizeText(_0x41ccd7.personId)
    });
    hide();
    return true;
  };
  const _0x591353 = () => {
    const event_24db1e = _0x15e684;
    _0x15e684 = null;
    event_24db1e?.preview?.remove?.();
    documentObject.body?.classList?.remove?.("person-replacement-target-asset-dragging");
    if (!event_24db1e?.element) {
      return;
    }
    if (event_24db1e.originalDraggable == null) {
      event_24db1e.element.removeAttribute?.("draggable");
    } else {
      event_24db1e.element.setAttribute?.("draggable", event_24db1e.originalDraggable);
    }
    if (event_24db1e.element.hasPointerCapture?.(event_24db1e.pointerId)) {
      event_24db1e.element.releasePointerCapture?.(event_24db1e.pointerId);
    }
  };
  const _0x418595 = event => {
    const element_143bb1 = event.target?.closest?.("[data-person-replacement-target-character-id], [data-person-replacement-target-scene-id]");
    if (!element_143bb1 || !element_313f9e?.contains?.(element_143bb1) || event.button !== 0 || event.target?.closest?.(".story-appearance-arrow, .at-mention-variant-arrow")) {
      return false;
    }
    const text = normalizeText(element_143bb1.dataset?.personReplacementTargetSceneId);
    const text2 = normalizeText(element_143bb1.dataset?.personReplacementTargetCharacterId);
    const text3 = normalizeText(text ? element_143bb1.dataset?.personReplacementTargetSceneAppearanceId : element_143bb1.dataset?.personReplacementTargetAppearanceId);
    if (!text && !text2 || !text3) {
      return false;
    }
    _0x15e684 = {
      kind: text ? "scene" : "character",
      sceneId: text,
      characterId: text2,
      appearanceId: text3,
      element: element_143bb1,
      pointerId: event.pointerId,
      startX: Number(event.clientX) || 0,
      startY: Number(event.clientY) || 0,
      originalDraggable: element_143bb1.getAttribute?.("draggable"),
      active: false,
      preview: null
    };
    element_143bb1.setAttribute?.("draggable", "false");
    element_143bb1.setPointerCapture?.(event.pointerId);
    return true;
  };
  const _0x2f2e39 = event => {
    const event_3f264b = _0x15e684;
    if (!event_3f264b || event_3f264b.pointerId !== event.pointerId) {
      return false;
    }
    if (!event_3f264b.active) {
      const _0x1c7a2e = (Number(event.clientX) || 0) - event_3f264b.startX;
      const _0x5b4397 = (Number(event.clientY) || 0) - event_3f264b.startY;
      if (Math.hypot(_0x1c7a2e, _0x5b4397) < 8) {
        return false;
      }
      event_3f264b.active = true;
      _0x38f85d = true;
      event_3f264b.element.classList?.add?.("is-story-asset-dragging");
      documentObject.body?.classList?.add?.("person-replacement-target-asset-dragging");
      hide();
      event_3f264b.preview = _0x1182fe(event_3f264b.element);
    }
    _0x3ab610(event_3f264b.preview, event);
    if (event_3f264b.kind === "scene") {
      _0x2ca763(_0x2c9cf5(event));
    }
    event.preventDefault?.();
    return true;
  };
  const _0x5202c9 = (event, {
    cancelled = false
  } = {}) => {
    const event_1dd6e1 = _0x15e684;
    if (!event_1dd6e1 || event_1dd6e1.pointerId !== event.pointerId) {
      return false;
    }
    const _0x29a4c3 = event_1dd6e1.kind === "scene" && !cancelled && event_1dd6e1.active ? _0x2c9cf5(event) : null;
    const _0x147473 = event_1dd6e1.kind === "character" && !cancelled && event_1dd6e1.active ? _0x1321ea(event) : null;
    const active = event_1dd6e1.active;
    const _0x5c8867 = {
      characterId: event_1dd6e1.characterId,
      appearanceId: event_1dd6e1.appearanceId
    };
    _0x591353();
    _0x2ca763(null);
    _0x38f85d = false;
    event_1dd6e1.element.classList?.remove?.("is-story-asset-dragging");
    if (!active) {
      return false;
    }
    _0x432607 = event_1dd6e1.element;
    event.preventDefault?.();
    event.stopPropagation?.();
    if (_0x29a4c3) {
      _0x4a9557({
        shotId: _0x29a4c3.dataset.shotId,
        sceneId: event_1dd6e1.sceneId,
        appearanceId: event_1dd6e1.appearanceId
      });
    } else if (_0x147473) {
      _0x323e64({
        personBox: _0x147473,
        target: _0x5c8867,
        clientX: event.clientX,
        clientY: event.clientY
      });
    }
    return true;
  };
  const _0x496968 = () => {
    element_5e94a3?.classList?.remove?.("is-dragover");
    element_5e94a3 = null;
    element_313f9e?.classList?.remove?.("is-dragging-file");
  };
  const _0x548401 = event => {
    if (_0x15c74b(_0x4b5931.HAS_PROJECT_PACKAGE_DRAG, event.dataTransfer) === true) {
      event.preventDefault?.();
      event.stopPropagation?.();
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "copy";
      }
      return;
    }
    const _0x108a86 = event.target?.closest?.("[data-audio-voice-action=\"audio-param\"]");
    const _0x2832ad = Array.from(event.dataTransfer?.types || []);
    const _0x32cda4 = element_313f9e?.classList?.contains?.("is-voice-asset-dragging") || _0x2832ad.includes(PERSON_REPLACEMENT_VOICE_ASSET_DRAG_TYPE);
    if (_0x108a86 && _0x32cda4) {
      if (!canDropOnAudioParam(_0x108a86)) {
        clearDropTarget();
        if (event.dataTransfer) {
          event.dataTransfer.dropEffect = "none";
        }
        return;
      }
      event.preventDefault?.();
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "copy";
      }
      setDropTarget(_0x108a86);
      return;
    }
    if (_0x32cda4) {
      clearDropTarget();
      resetDropEligibility();
    }
    const _0x34ae86 = event.target?.closest?.("[data-person-replacement-keyframe-stage]");
    const _0x47e783 = _0x2832ad.includes(PERSON_REPLACEMENT_SCENE_ASSET_DRAG_TYPE);
    if (_0x34ae86 && _0x47e783) {
      event.preventDefault?.();
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "copy";
      }
      _0x2ca763(_0x34ae86);
      _0x496968();
      return;
    }
    if (_0x47e783) {
      _0x2ca763(null);
    }
    const _0x542030 = event.target?.closest?.("[data-person-replacement-video-drop]");
    const _0x20751f = Boolean(event.target?.closest?.("[data-person-replacement-person-drop]"));
    const _0x593552 = _0x2832ad.includes("Files");
    if (!_0x20751f && !_0x593552) {
      return;
    }
    event.preventDefault();
    element_313f9e.classList.add("is-dragging-file");
    if (_0x542030 && _0x593552 && personReplacementWorkspaceProject.workspace.view === "home") {
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "copy";
      }
      if (element_5e94a3 !== _0x542030) {
        _0x496968();
        element_5e94a3 = _0x542030;
        element_5e94a3.classList?.add?.("is-dragover");
        element_313f9e.classList.add("is-dragging-file");
      }
    } else {
      _0x496968();
      if (_0x593552) {
        element_313f9e.classList.add("is-dragging-file");
      }
    }
  };
  const _0x373b19 = () => {
    _0x38f85d = false;
    _0x591353();
    _0x2ca763(null);
    element_313f9e?.querySelectorAll?.(".person-replacement-target-asset.is-story-asset-dragging")?.forEach?.(element_25827c => element_25827c.classList?.remove?.("is-story-asset-dragging"));
  };
  const _0x26ca02 = () => {
    element_313f9e?.classList?.remove?.("is-voice-asset-dragging");
    element_313f9e?.querySelectorAll?.(".person-replacement-voice-asset-card.is-voice-asset-dragging")?.forEach?.(element_52a405 => element_52a405.classList?.remove?.("is-voice-asset-dragging"));
    clearDropTarget();
    resetDropEligibility();
  };
  const _0x4c117e = () => {
    hide();
    _0x373b19();
    _0x26ca02();
    _0x496968();
  };
  const _0x2f07f4 = _0x46d9bb => {
    const _0x1cda65 = _0x46d9bb.target?.closest?.("[data-person-replacement-video-drop]");
    if (_0x1cda65 && !_0x1cda65.contains?.(_0x46d9bb.relatedTarget)) {
      _0x496968();
    }
    const relatedTarget = _0x46d9bb.relatedTarget;
    if (relatedTarget && element_313f9e?.contains?.(relatedTarget)) {
      return;
    }
    clearDropTarget();
    resetDropEligibility();
    _0x496968();
    _0x2ca763(null);
  };
  const _0x30af45 = event => {
    if (_0x15c74b(_0x4b5931.DROP_PROJECT_PACKAGE, event) === true) {
      return;
    }
    const _0x1a6458 = event.target?.closest?.("[data-audio-voice-action=\"audio-param\"]");
    const _0x5e6223 = event.dataTransfer?.getData?.(PERSON_REPLACEMENT_VOICE_ASSET_DRAG_TYPE);
    const _0x106e33 = event.dataTransfer?.getData?.(PERSON_REPLACEMENT_SCENE_ASSET_DRAG_TYPE);
    const _0x33c36b = event.target?.closest?.("[data-person-replacement-keyframe-stage]");
    _0x4c117e();
    if (_0x1a6458 && _0x5e6223) {
      event.stopPropagation?.();
      if (!canDropOnAudioParam(_0x1a6458)) {
        return;
      }
      event.preventDefault?.();
      let _0x4ad1b3;
      try {
        _0x4ad1b3 = JSON.parse(_0x5e6223);
      } catch {
        return;
      }
      const text = normalizeText(_0x4ad1b3?.characterId);
      const text2 = normalizeText(_0x1a6458.dataset?.segmentId);
      if (!text || !text2) {
        return;
      }
      selectVoiceAsset(text, {
        segmentId: text2
      });
      return;
    }
    if (_0x33c36b && _0x106e33) {
      event.stopPropagation?.();
      event.preventDefault?.();
      let _0x3f743f;
      try {
        _0x3f743f = JSON.parse(_0x106e33);
      } catch {
        return;
      }
      _0x4a9557({
        shotId: _0x33c36b.dataset.shotId,
        sceneId: _0x3f743f?.sceneId,
        appearanceId: _0x3f743f?.appearanceId
      });
      return;
    }
    const _0x13f690 = event.target?.closest?.("[data-person-replacement-person-drop]");
    if (_0x13f690) {
      const _0x57a65e = event.dataTransfer?.getData?.("application/x-person-replacement-target");
      if (!_0x57a65e) {
        return;
      }
      event.stopPropagation?.();
      event.preventDefault();
      let _0x20e995;
      try {
        _0x20e995 = JSON.parse(_0x57a65e);
      } catch {
        return;
      }
      _0x323e64({
        personBox: _0x13f690,
        target: _0x20e995,
        clientX: event.clientX,
        clientY: event.clientY
      });
      return;
    }
    const _0x526dc5 = Array.from(event.dataTransfer?.files || []);
    if (!_0x526dc5.length) {
      return;
    }
    event.stopPropagation?.();
    event.preventDefault();
    if (personReplacementWorkspaceProject.workspace.view === "home") {
      _0x4dcfca(_0x526dc5.filter(isPersonReplacementVideoFile));
    } else if (personReplacementWorkspaceProject.workspace.step === 1) {
      _0x10ec58(_0x526dc5.filter(isPersonReplacementImageFile));
    }
  };
  let _0x49bdfd = null;
  const _0x10ab1b = _0x5c575b => _0x5c575b?.ctrlKey === true || _0x5c575b?.getModifierState?.("Control") === true || _0x4c89d6;
  const _0x4f5aaa = event_287dc8 => {
    _0x432607 = null;
    event_287dc8.stopPropagation();
    hide();
    if (!event_287dc8.target?.closest?.("[data-person-replacement-mapping-scope-menu]")) {
      _0x3cc019();
    }
    const _0x2c3ae6 = event_287dc8.target?.closest?.("[data-person-replacement-person-drop]");
    if (_0x2c3ae6 && element_313f9e.contains(_0x2c3ae6)) {
      bringBoxToFront(_0x2c3ae6);
    }
    if (event_287dc8.target?.closest?.("[data-person-replacement-result-history-toggle], [data-person-replacement-result-history-close]")) {
      return;
    }
    if (_0x418595(event_287dc8)) {
      return;
    }
    const _0x4cd6ec = event_287dc8.target?.closest?.("[data-story-marquee-surface=\"people\"]");
    const _0x5b81ff = event_287dc8.target?.closest?.(".person-replacement-detection-label, .person-replacement-mapping-badge, [data-person-replacement-action], [data-person-replacement-manual-resize]");
    if (_0x10ab1b(event_287dc8) && _0x4cd6ec && element_313f9e.contains(_0x4cd6ec) && !_0x5b81ff && _0x49bdfd?.begin?.(event_287dc8)) {
      return;
    }
    const _0x58d0f1 = Boolean(_0x2c3ae6?.classList?.contains?.("is-batch-selected"));
    if (_0x58d0f1 && !_0x5b81ff && beginBoxEdit(event_287dc8, _0x2c3ae6, {
      batch: true
    })) {
      return;
    }
    if (!_0x10ab1b(event_287dc8) && (!_0x2c3ae6 || !_0x58d0f1)) {
      clearBatchSelection();
    }
    const _0x1dfa39 = _0x2c3ae6?.matches?.(".person-replacement-detection-box[data-person-id]") ? _0x2c3ae6 : null;
    if (_0x1dfa39 && element_313f9e.contains(_0x1dfa39)) {
      selectBox(_0x1dfa39, {
        focus: !event_287dc8.target?.closest?.(".person-replacement-detection-label, .person-replacement-mapping-badge, [data-person-replacement-action]")
      });
    } else {
      clearKeyboardSelection();
    }
    if (_0x1dfa39 && element_313f9e.contains(_0x1dfa39) && !event_287dc8.target?.closest?.(".person-replacement-detection-label, .person-replacement-mapping-badge, [data-person-replacement-action]") && beginBoxEdit(event_287dc8, _0x1dfa39)) {
      return;
    }
    if (isManualSelectionActive()) {
      const _0x2b3be8 = event_287dc8.target?.closest?.("[data-person-replacement-keyframe-stage]");
      if (_0x2b3be8 && element_313f9e.contains(_0x2b3be8) && !_0x10ab1b(event_287dc8) && !event_287dc8.target?.closest?.("[data-person-replacement-person-drop]") && !event_287dc8.target?.closest?.("[data-person-replacement-action], [data-story-action]")) {
        if (beginManualSelection(event_287dc8, _0x2b3be8)) {
          return;
        }
      }
    }
    const _0x4e8023 = event_287dc8.target?.closest?.("[data-person-replacement-layout-splitter]");
    if (_0x4e8023 && begin(event_287dc8, _0x4e8023)) {
      return;
    }
    const element_45f141 = event_287dc8.target?.closest?.("[data-person-replacement-composite-sidebar-splitter]");
    if (element_45f141) {
      const _0x21594c = element_45f141.closest?.(".person-replacement-preview-workbench");
      element_45f141.classList?.add?.("is-active");
      const _0x28c942 = beginWorkspaceHorizontalResizeSession({
        event: event_287dc8,
        splitter: element_45f141,
        layout: _0x21594c,
        windowObject: windowObject,
        body: documentObject.body,
        resizingClass: "person-replacement-composite-sidebar-resizing",
        onRatio: _0x12b9c6 => {
          const _0x4cf2e3 = Number(_0x21594c?.getBoundingClientRect?.()?.width);
          const _0x5726fb = Number.isFinite(_0x4cf2e3) ? _0x4cf2e3 * _0x12b9c6 / 100 : personReplacementWorkspaceProject.workspace.compositeSidebarWidth;
          personReplacementWorkspaceProject.workspace.compositeSidebarWidth = applyPersonReplacementCompositeSidebarWidthToLayout(_0x21594c, element_45f141, _0x5726fb);
        },
        onFinish: () => {
          element_45f141.classList?.remove?.("is-active");
          _0x25dce3("composite-sidebar-width");
        }
      });
      if (!_0x28c942) {
        element_45f141.classList?.remove?.("is-active");
      }
      if (_0x28c942) {
        return;
      }
    }
    const element_39bc2b = event_287dc8.target?.closest?.("[data-person-replacement-voice-layout-splitter]");
    if (element_39bc2b) {
      const _0x11645c = element_39bc2b.closest?.("[data-person-replacement-voice-layout]");
      const text = normalizeText(element_39bc2b.dataset?.personReplacementVoiceLayoutSplitter);
      const _0x4cf886 = ["assets", "sources"].includes(text);
      if (_0x4cf886) {
        element_39bc2b.classList?.add?.("is-active");
      }
      const _0xe36a15 = _0x4cf886 && beginWorkspaceHorizontalResizeSession({
        event: event_287dc8,
        splitter: element_39bc2b,
        layout: _0x11645c,
        windowObject: windowObject,
        body: documentObject.body,
        resizingClass: "person-replacement-voice-layout-resizing",
        onRatio: _0x5000e4 => {
          const personReplacementVoiceLayout = normalizePersonReplacementVoiceLayout(personReplacementWorkspaceProject.workspace.voiceLayout);
          const personReplacementVoiceLayout2 = normalizePersonReplacementVoiceLayout({
            ...personReplacementVoiceLayout,
            ...(text === "assets" ? {
              assetsEnd: clamp(_0x5000e4, 16, personReplacementVoiceLayout.sourcesEnd - 16, personReplacementVoiceLayout.assetsEnd)
            } : {
              sourcesEnd: clamp(_0x5000e4, personReplacementVoiceLayout.assetsEnd + 16, 60, personReplacementVoiceLayout.sourcesEnd)
            })
          });
          personReplacementWorkspaceProject.workspace.voiceLayout = applyPersonReplacementVoiceLayoutToElement(_0x11645c, personReplacementVoiceLayout2);
        },
        onFinish: () => {
          element_39bc2b.classList?.remove?.("is-active");
          _0x25dce3("voice-layout");
        }
      });
      if (!_0xe36a15) {
        element_39bc2b.classList?.remove?.("is-active");
      }
      if (_0xe36a15) {
        return;
      }
    }
    const _0x114c1c = event_287dc8.target?.closest?.("[data-person-replacement-cut-boundary-index]");
    if (_0x114c1c && beginBoundaryDrag(event_287dc8, _0x114c1c)) {
      return;
    }
    const element_1834f3 = event_287dc8.target?.closest?.("[data-story-assets-splitter]");
    if (element_1834f3) {
      const _0x128bf4 = element_1834f3.closest?.(".story-assets-layout");
      beginWorkspaceHorizontalResizeSession({
        event: event_287dc8,
        splitter: element_1834f3,
        layout: _0x128bf4,
        windowObject: windowObject,
        body: documentObject.body,
        resizingClass: "story-assets-resizing",
        onRatio: _0x119615 => {
          personReplacementWorkspaceProject.workspace.assetSplitRatio = applyWorkspaceAssetSplitRatioToLayout(_0x128bf4, element_1834f3, _0x119615);
        },
        onFinish: () => _0x25dce3("asset-split-ratio")
      });
      return;
    }
    if (event_287dc8.target) {
      _0x49bdfd?.begin?.(event_287dc8);
    }
  };
  const _0x4fb61f = _0x387245 => {
    if (_0x2f2e39(_0x387245)) {
      return;
    }
    syncHoverPlayhead(_0x387245);
    handlePointerMove(_0x387245);
  };
  const _0x3c6458 = _0x1d93c3 => {
    personReplacementExportSubmenuController.handlePointerOver(_0x1d93c3);
    handlePointerOver(_0x1d93c3);
  };
  const _0xa7c10b = _0x30e009 => {
    _0x5202c9(_0x30e009);
  };
  const _0x1d4c6d = _0x343267 => {
    _0x5202c9(_0x343267, {
      cancelled: true
    });
  };
  const _0x180652 = _0x43fd8c => {
    personReplacementExportSubmenuController.handlePointerOut(_0x43fd8c);
    hideHoverPlayhead(_0x43fd8c);
    handlePointerOut(_0x43fd8c);
  };
  const _0x426b08 = () => {
    restoreBufferedVideo();
    const element_2c576c = element_313f9e?.querySelector?.("[data-person-replacement-shot-cut-video]");
    if (!element_2c576c || !workspaceState.isOpen) {
      return;
    }
    element_2c576c.preload = "auto";
    element_2c576c.muted = !workspaceState.soundEnabled;
    if (workspaceState.boundPreviewVideos.has(element_2c576c)) {
      if (element_2c576c.paused === false) {
        cutEditorPlaybackController.startNative(element_2c576c);
      }
      return;
    }
    workspaceState.boundPreviewVideos.add(element_2c576c);
    element_2c576c.addEventListener?.("playing", () => cutEditorPlaybackController.startNative(element_2c576c));
    element_2c576c.addEventListener?.("pause", () => {
      stopPlayback();
      syncPlaybackFromVideo(element_2c576c);
    });
    element_2c576c.addEventListener?.("seeked", () => {
      const pendingPreviewSeek = workspaceState.pendingPreviewSeek;
      if (!pendingPreviewSeek) {
        syncPlaybackFromVideo(element_2c576c);
        return;
      }
      const _0x4d6acb = Number(pendingPreviewSeek.token);
      pendingPreviewSeek.seeked = true;
      if (typeof element_2c576c.requestVideoFrameCallback !== "function") {
        pendingPreviewSeek.presentedSourceSec = Number(element_2c576c.currentTime);
      } else if (!Number.isFinite(Number(pendingPreviewSeek.presentedSourceSec)) && workspaceState.previewFrameCallbackId == null) {
        armFrameWait(element_2c576c, pendingPreviewSeek, _0x4d6acb);
      }
      markFrameReady(element_2c576c, pendingPreviewSeek, _0x4d6acb);
      syncPlaybackFromVideo(element_2c576c);
    });
    element_2c576c.addEventListener?.("timeupdate", () => {
      if (!element_2c576c.paused) {
        cutEditorPlaybackController.startNative(element_2c576c);
      } else {
        syncPlaybackFromVideo(element_2c576c);
      }
    });
    element_2c576c.addEventListener?.("ended", () => {
      stopPlayback();
      syncPlaybackFromVideo(element_2c576c);
    });
    element_2c576c.addEventListener?.("error", () => {
      cancelFrameWait();
      workspaceState.pendingPreviewSeek = null;
      windowObject?.showToast?.("裁剪预览视频加载失败，请稍后重试。", "warn");
    });
    if (element_2c576c.paused === false) {
      cutEditorPlaybackController.startNative(element_2c576c);
    }
  };
  const _0x9e176b = _0x546e24 => {
    const id = personReplacementWorkspaceProject.id;
    const _0x3a1f33 = (_0x11be52, _0x123ecb) => _0x1fc5b8({
      dataset: {
        storyProjectId: _0x11be52
      }
    }, _0x123ecb);
    return resolvePersonReplacementContextMenuItems({
      event: _0x546e24,
      root: element_313f9e,
      projects: personReplacementWorkspaceProject.libraryProjects,
      project: personReplacementWorkspaceProject,
      commands: {
        addLibraryAssets: (_0xb309ea, _0x35c552) => {
          if (personReplacementWorkspaceProject.id !== id || personReplacementWorkspaceProject.workspace.characterAssetTab !== "library") {
            return;
          }
          _0x5e3e48(_0xb309ea, _0x35c552);
        },
        openProject: _0x43a6d4 => _0x1aea64(_0x4b5931.OPEN_PROJECT, _0x43a6d4),
        renameProject: _0x46ae81 => _0x3a1f33(_0x46ae81, "rename-project"),
        duplicateProject: _0x176a35 => _0x3a1f33(_0x176a35, "duplicate-project"),
        collectProject: _0x37f598 => _0x3a1f33(_0x37f598, "collect-project"),
        setProjectArchived: (_0x35b4a4, _0x3a3b9c) => _0x3a1f33(_0x35b4a4, _0x3a3b9c ? "archive-project" : "unarchive-project"),
        requestDeleteProject: _0x26bfd7 => _0x3a1f33(_0x26bfd7, "request-delete-project")
      }
    });
  };
  const _0x4be87b = element_4aff69 => {
    element_313f9e = documentObject.createElement("section");
    element_313f9e.className = "person-replacement-workspace replacement-studio-workspace";
    element_313f9e.dataset.personReplacementWorkspace = "";
    element_313f9e.dataset.replacementStudioWorkspace = "";
    element_313f9e.dataset.uiStop = "1";
    element_313f9e.setAttribute("aria-label", REPLACEMENT_STUDIO_NAME);
    element_313f9e.innerHTML = renderHiddenInputs();
    element_4aff69.appendChild(element_313f9e);
    element_313f9e.addEventListener("click", _0x216894);
    element_313f9e.addEventListener("input", _0x237087);
    element_313f9e.addEventListener("change", _0x55384e);
    element_313f9e.addEventListener("focusin", personReplacementExportSubmenuController.handleFocusIn);
    element_313f9e.addEventListener("focusout", _0x1bce06);
    element_313f9e.addEventListener("dragstart", _0x4d08ed);
    element_313f9e.addEventListener("dragend", _0x4c117e);
    element_313f9e.addEventListener("dragover", _0x548401);
    element_313f9e.addEventListener("dragleave", _0x2f07f4);
    element_313f9e.addEventListener("drop", _0x30af45);
    _0x340f82?.();
    _0x340f82 = bindWorkspaceEntityContextMenu(element_313f9e, {
      resolveItems: _0x9e176b,
      beforeOpen() {
        if (!personReplacementWorkspaceProject.workspace.openProjectMenuId) {
          return;
        }
        _0x180e24({
          openProjectMenuId: ""
        });
      }
    });
    element_313f9e.addEventListener("error", handleWorkspaceAssetLibraryImageError, true);
    element_313f9e.addEventListener("pointerdown", _0x4f5aaa);
    element_313f9e.addEventListener("pointerup", _0xa7c10b);
    element_313f9e.addEventListener("pointercancel", _0x1d4c6d);
    element_313f9e.addEventListener("pointerover", _0x3c6458);
    element_313f9e.addEventListener("pointermove", _0x4fb61f);
    element_313f9e.addEventListener("pointerout", _0x180652);
    element_313f9e.addEventListener("dblclick", _0x197b85);
    const _0x38c9fb = event_3d8d0c => {
      const _0x4358de = event_3d8d0c.target?.closest?.(".person-replacement-production-page");
      if (!_0x4358de || !element_313f9e.contains(_0x4358de)) {
        return false;
      }
      const overflowY = _0x4358de.ownerDocument?.defaultView?.getComputedStyle?.(_0x4358de)?.overflowY;
      if (!["auto", "scroll", "overlay"].includes(overflowY)) {
        return false;
      }
      const _0x4b74b9 = Number(event_3d8d0c.deltaY) || 0;
      const _0x12afa7 = Math.max(0, _0x4358de.scrollHeight - _0x4358de.clientHeight);
      if (_0x4b74b9 < 0) {
        return _0x4358de.scrollTop > 0;
      }
      if (_0x4b74b9 > 0) {
        return _0x4358de.scrollTop < _0x12afa7;
      }
      return false;
    };
    element_313f9e.addEventListener("wheel", event_1695ce => {
      if (_0x38c9fb(event_1695ce)) {
        event_1695ce.stopPropagation();
        return;
      }
      if (_0x448438(event_1695ce)) {
        event_1695ce.stopPropagation();
        return;
      }
      if (_0x188711(event_1695ce)) {
        event_1695ce.stopPropagation();
        return;
      }
      if (_0x736bed(event_1695ce)) {
        return;
      }
      if (_0x3d7a2d(event_1695ce)) {
        event_1695ce.stopPropagation();
        return;
      }
      if (_0x2ea7fb(event_1695ce)) {
        event_1695ce.stopPropagation();
        return;
      }
      if (shouldPreserveWorkspaceNestedWheel(event_1695ce.target, {
        nestedSelector: "textarea, [contenteditable=\"true\"], .node-model-submenu, .story-style-grid, .story-assets-list, .story-episode-assets, .story-clip-strip",
        boundaryRoot: element_313f9e
      })) {
        event_1695ce.stopPropagation();
        return;
      }
      event_1695ce.stopPropagation();
      if (!_0x1e9b35(event_1695ce) && !_0x33afdc(event_1695ce) && !_0x1c5236(event_1695ce)) {
        _0xe5bd02(event_1695ce);
      }
    }, {
      passive: false
    });
    element_313f9e.addEventListener("keydown", _0x3b341e, true);
    windowObject?.addEventListener?.("keydown", _0x3fcfe3, true);
    windowObject?.addEventListener?.("resize", _0x21abb0);
    const _0x3406a6 = _0x3d3ace => {
      if (_0x3d3ace?.key === "Control" || _0x3d3ace?.code === "ControlLeft" || _0x3d3ace?.code === "ControlRight") {
        _0x4c89d6 = _0x3d3ace.type === "keydown";
      }
    };
    const _0x177b3e = () => {
      _0x4c89d6 = false;
      _0x373b19();
    };
    windowObject?.addEventListener?.("keydown", _0x3406a6, true);
    windowObject?.addEventListener?.("keyup", _0x3406a6, true);
    windowObject?.addEventListener?.("blur", _0x177b3e, true);
    _0x5b532b = () => {
      windowObject?.removeEventListener?.("keydown", _0x3406a6, true);
      windowObject?.removeEventListener?.("keyup", _0x3406a6, true);
      windowObject?.removeEventListener?.("blur", _0x177b3e, true);
      _0x177b3e();
    };
    _0x49bdfd = createWorkspaceMarqueeSelectionController({
      root: element_313f9e,
      documentObject: documentObject,
      windowObject: windowObject,
      surfaceSelector: "[data-story-marquee-surface]",
      blockedControlSelector: "[data-story-action], [data-person-replacement-action], input, textarea, select, a, [contenteditable='true']",
      overlayClassName: "story-marquee-selection",
      itemSelector: "[data-story-marquee-item]",
      getItemId: _0x413cde => _0x413cde.dataset?.storyMarqueeId,
      getConfig: _0x5adc32 => {
        if (_0x5adc32?.dataset?.storyMarqueeSurface === "shot-cuts" && personReplacementWorkspaceProject.workspace.view === "project" && personReplacementWorkspaceProject.workspace.step === 2 && workspaceState.isOpen) {
          return {
            enabled: !isDraftMutationBusy(),
            selectedIds: workspaceState.selectedShotIds,
            itemSelector: "[data-person-replacement-shot-cut-selectable]",
            getItemId: _0xc03757 => _0xc03757.dataset?.shotId,
            hitClassName: "is-marquee-hit",
            rootClassName: "is-shot-cut-marquee-selecting",
            commit: _0x3a4d4e => {
              personReplacementShotCutSession.setSelectedShotIds(_0x3a4d4e);
              _0x3567fe();
            }
          };
        }
        if (_0x5adc32?.dataset?.storyMarqueeSurface === "people" && personReplacementWorkspaceProject.workspace.view === "project" && personReplacementWorkspaceProject.workspace.step === 2 && !workspaceState.isOpen) {
          return {
            enabled: true,
            canBegin: _0x1183c4 => _0x10ab1b(_0x1183c4),
            additive: false,
            selectedIds: [],
            itemSelector: "[data-person-replacement-person-drop]",
            hitClassName: "is-batch-selection-hit",
            overlayClassName: "is-person-box-selection",
            rootClassName: "is-person-box-marquee-selecting",
            getItemId: _0x518485 => _0x518485.dataset?.personId,
            commit: _0xcce1bc => {
              selectBatch(_0x5adc32.dataset?.shotId, _0xcce1bc);
              focusBatchSelectionStage();
            }
          };
        }
        if (_0x5adc32?.dataset?.storyMarqueeSurface === "shots" && personReplacementWorkspaceProject.workspace.view === "project" && [2, 3, 5].includes(personReplacementWorkspaceProject.workspace.step) && !workspaceState.isOpen) {
          return {
            enabled: true,
            selectedIds: personReplacementWorkspaceProject.workspace.selectedShotIds,
            commit: _0x53a344 => {
              _0x5ad5fa({
                ...personReplacementWorkspaceProject,
                workspace: {
                  ...personReplacementWorkspaceProject.workspace,
                  shotSelectionMode: true,
                  selectedShotIds: _0x53a344
                }
              }, "shot-marquee");
            }
          };
        }
        return {
          enabled: _0x5adc32?.dataset?.storyMarqueeSurface === "assets" && personReplacementWorkspaceProject.workspace.view === "project" && personReplacementWorkspaceProject.workspace.step === 1 && ["character", "scene", "library"].includes(personReplacementWorkspaceProject.workspace.characterAssetTab),
          selectedIds: personReplacementWorkspaceProject.workspace.selectedAssetIds,
          commit: _0x3edf69 => {
            const set2 = new Set(getPersonReplacementSelectableAssets(personReplacementWorkspaceProject, personReplacementWorkspaceProject.workspace.characterAssetTab).map(_0x52ddf0 => _0x52ddf0.id));
            const _0x18149f = _0x3edf69.filter(_0xa468ad => set2.has(_0xa468ad));
            _0x5ad5fa({
              ...personReplacementWorkspaceProject,
              workspace: {
                ...personReplacementWorkspaceProject.workspace,
                assetSelectionMode: _0x18149f.length > 0,
                selectedAssetIds: _0x18149f
              }
            }, "asset-marquee");
          }
        };
      }
    });
    return element_313f9e;
  };
  const personReplacementPageTransitionController = createPersonReplacementPageTransitionController({
    getRoot: () => element_313f9e,
    getTransitionKey: () => _0x261635(personReplacementWorkspaceProject),
    isCutEditorOpen: () => workspaceState.isOpen,
    isDestroyed: () => _0x4d9c06,
    requestRender: () => _0x3567fe(),
    documentObject: documentObject,
    windowObject: windowObject
  });
  const {
    captureFocus: captureFocus,
    deferRenderIfSettling: deferRenderIfSettling,
    destroy: destroy4,
    restoreFocus: restoreFocus,
    start: start,
    stop: stop2,
    syncProjectToolbarInPlace: syncProjectToolbarInPlace
  } = personReplacementPageTransitionController;
  const _0x1801b3 = _0x3567fe;
  _0x3567fe = () => {
    if (!element_313f9e || _0x4d9c06 || !workspacePresentationLifecycle.isActive()) {
      return;
    }
    const _0x3aec79 = _0x55da73;
    const _0xf48664 = _0x33a455;
    const _0x201c0e = _0x254bf7(personReplacementWorkspaceProject);
    const _0x303b5c = _0x3aec79 === "none" && _0x58cabf === _0x201c0e ? captureWorkspaceNestedScrollPositions(element_313f9e, PERSON_REPLACEMENT_PERSISTENT_NESTED_SCROLL_SELECTORS) : null;
    _0x55da73 = "none";
    _0x33a455 = "page";
    if (deferRenderIfSettling(_0x3aec79)) {
      return;
    }
    const _0x5dbbe6 = captureFocus();
    preserveBufferedVideo();
    stop2({
      renderPending: false
    });
    const _0xb791de = element_313f9e.querySelector?.(".person-replacement-project-body");
    const _0x474847 = ["forward", "backward"].includes(_0x3aec79) ? _0xb791de?.firstElementChild || null : null;
    const _0x6cb1cc = _0x474847 ? element_313f9e.querySelector?.(".story-workspace-toolbar") : null;
    _0x474847?.remove?.();
    _0x6cb1cc?.remove?.();
    const _0x319dab = personReplacementWorkspaceProject.workspace.view === "project" && personReplacementWorkspaceProject.workspace.step === 2 && !workspaceState.isOpen;
    setManualSelectionActive(_0x319dab);
    _0x1801b3();
    workspacePersistencePresentation.update(personReplacementWorkspaceProject.persistenceState);
    restoreWorkspaceNestedScrollPositions(element_313f9e, _0x303b5c);
    _0x58cabf = _0x201c0e;
    _0x469440();
    const _0x5afbcd = element_313f9e.querySelector?.(".person-replacement-project-body");
    const firstElementChild = _0x5afbcd?.firstElementChild || null;
    const _0x30218d = _0x6cb1cc ? element_313f9e.querySelector?.(".story-workspace-toolbar") : null;
    if (_0x6cb1cc && _0x30218d) {
      _0x30218d.replaceWith?.(_0x6cb1cc);
    }
    const _0x2e77a1 = start(_0x474847, firstElementChild, _0x3aec79, _0xf48664, {
      currentToolbar: _0x6cb1cc,
      nextToolbar: _0x30218d,
      focusKey: _0x5dbbe6
    });
    if (!_0x2e77a1) {
      syncProjectToolbarInPlace(_0x6cb1cc, _0x30218d);
    }
    restoreFocus(_0x5dbbe6, {
      currentToolbar: _0x6cb1cc,
      incomingPage: firstElementChild
    });
    syncAfterRender();
    if (typeof element_313f9e.insertAdjacentHTML === "function") {
      element_313f9e.insertAdjacentHTML("beforeend", renderHiddenInputs());
    } else {
      element_313f9e.innerHTML += renderHiddenInputs();
    }
    _0x4ba83b();
    _0x426b08();
    preparePreviewVideo();
    watchOpeningVideo();
  };
  const _0x55f975 = Object.freeze({
    open(_0x465a7a = {}) {
      if (_0x4d9c06) {
        return null;
      }
      if (_0x465a7a.project) {
        reset();
        personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject(_0x465a7a.project);
        personReplacementShotCutSession.syncProject(personReplacementWorkspaceProject);
        personReplacementCompositePreviewController.switchProject(personReplacementWorkspaceProject.id);
      }
      personReplacementWorkspaceProject = _0x4cd68f(personReplacementWorkspaceProject);
      _0x5a79ec = _0x465a7a.mountTarget || _0x5a79ec;
      const mountTarget2 = resolveMountTarget(documentObject, _0x5a79ec);
      if (!mountTarget2) {
        return null;
      }
      if (!element_313f9e) {
        _0x4be87b(mountTarget2);
      } else if (element_313f9e.parentElement !== mountTarget2) {
        mountTarget2.appendChild(element_313f9e);
      }
      workspacePresentationLifecycle.activate();
      _0x3567fe();
      return element_313f9e;
    },
    close() {
      if (!element_313f9e || _0x4d9c06) {
        return false;
      }
      stop();
      cancelManualSelection();
      _0x49bdfd?.cancel?.();
      clearBatchSelection();
      let _0x2c6010 = true;
      try {
        _0x2c6010 = _0x15c74b(_0x4b5931.CAN_CLOSE, cloneJson(personReplacementWorkspaceProject)) !== false;
      } catch {
        _0x2c6010 = true;
      }
      if (!_0x2c6010) {
        _0x12c268("close");
        return false;
      }
      closeDebugRequestWindow(documentObject);
      reset();
      releaseBufferedVideo();
      _0x1682cd();
      _0x50e3a9();
      _0x55111a();
      _0x30afb2();
      _0x37c1e6();
      workspacePresentationLifecycle.deactivate();
      stopPreview();
      _0x2281fc = "";
      unmount();
      _0x15c74b(_0x4b5931.CLOSE, {
        project: cloneJson(personReplacementWorkspaceProject)
      });
      return true;
    },
    setProject(_0x44fa23) {
      if (_0x4d9c06) {
        return null;
      }
      const _0xff8bb0 = personReplacementWorkspaceProject;
      const _0x29faa6 = _0x4cd68f(normalizePersonReplacementWorkspaceProject(_0x44fa23));
      const text = normalizeText(_0x29faa6.id);
      if (text !== normalizeText(_0xff8bb0.id)) {
        closeDebugRequestWindow(documentObject);
        _0x30afb2();
        personReplacementCompositePreviewController.switchProject(text);
      }
      personReplacementWorkspaceProject = _0x29faa6;
      if (_0x2281fc && !personReplacementWorkspaceProject.characters.some(_0x4146a7 => _0x4146a7.id === _0x2281fc)) {
        _0x2281fc = "";
      }
      const _0x5152d2 = personReplacementShotCutSession.syncProject(personReplacementWorkspaceProject);
      _0x283c55(_0xff8bb0, personReplacementWorkspaceProject);
      const set2 = new Set(personReplacementWorkspaceProject.shots.map(_0x2ba1f3 => _0x2ba1f3.id));
      if (_0x5152d2 || (workspaceState.isOpen || workspaceState.isOpening) && (personReplacementWorkspaceProject.workspace.view !== "project" || personReplacementWorkspaceProject.workspace.step !== 2 || workspaceState.draft.some(_0x570222 => !set2.has(_0x570222.shotId)))) {
        reset();
      }
      _0x3567fe();
      return cloneJson(personReplacementWorkspaceProject);
    },
    syncProjectState(_0x509de9, {
      returnSnapshot = true
    } = {}) {
      if (_0x4d9c06) {
        return null;
      }
      const _0x1f24f8 = personReplacementWorkspaceProject;
      const personReplacementWorkspaceProject2 = normalizePersonReplacementWorkspaceProject(_0x509de9);
      if (!Object.hasOwn(_0x509de9, "libraryProjects") && personReplacementWorkspaceProject2.id === _0x1f24f8.id) {
        personReplacementWorkspaceProject2.libraryProjects = _0x1f24f8.libraryProjects;
      }
      const _0x24ee71 = Boolean(element_313f9e && normalizeText(personReplacementWorkspaceProject2.id) === normalizeText(personReplacementWorkspaceProject.id) && personReplacementWorkspaceProject2.workspace?.view === "project" && personReplacementWorkspaceProject2.workspace?.step === 3 && personReplacementWorkspaceProject.workspace?.view === "project" && personReplacementWorkspaceProject.workspace?.step === 3);
      const _0xd12d83 = _0x24ee71 ? resolvePersonReplacementVideoGenerationUiRefreshScope(_0x1f24f8, personReplacementWorkspaceProject2) : "";
      const _0x29402f = Boolean(element_313f9e && normalizeText(personReplacementWorkspaceProject2.id) === normalizeText(personReplacementWorkspaceProject.id) && personReplacementWorkspaceProject2.workspace?.view === "project" && personReplacementWorkspaceProject2.workspace?.step === 2 && personReplacementWorkspaceProject.workspace?.view === "project" && personReplacementWorkspaceProject.workspace?.step === 2);
      const _0x1c3473 = _0x29402f ? resolvePersonReplacementImageGenerationUiRefreshScope(_0x1f24f8, personReplacementWorkspaceProject2) : "";
      if (normalizeText(personReplacementWorkspaceProject2.id) !== normalizeText(personReplacementWorkspaceProject.id)) {
        _0x30afb2();
        personReplacementCompositePreviewController.switchProject(personReplacementWorkspaceProject2.id);
      }
      personReplacementWorkspaceProject = personReplacementWorkspaceProject2;
      if (personReplacementShotCutSession.syncProject(personReplacementWorkspaceProject)) {
        reset();
      }
      if (!workspacePresentationLifecycle.isActive()) {
        if (returnSnapshot) {
          return cloneJson(personReplacementWorkspaceProject);
        } else {
          return null;
        }
      }
      if (_0x1c3473 === "selected-shot") {
        _0x131c7a({
          refreshTimelineCard: true
        });
      } else if (_0x1c3473 === "timeline") {
        _0xe6442a();
      } else if (_0xd12d83 === "selected-shot") {
        if (!_0xdba29c() && !personReplacementVideoPlaybackController.isClipActive()) {
          _0x3567fe();
        }
      } else if (_0xd12d83 === "timeline") {
        _0xe6442a();
      }
      syncPersonReplacementPromptModeControl(element_313f9e, personReplacementWorkspaceProject, getShotRenderState().generatingShotIds);
      personReplacementShellPresentation.syncStatus(element_313f9e, personReplacementWorkspaceProject);
      preparePreviewVideo();
      watchOpeningVideo();
      _0x491710?.refresh();
      if (returnSnapshot) {
        return cloneJson(personReplacementWorkspaceProject);
      } else {
        return null;
      }
    },
    setPersistenceState(_0x1465dd) {
      if (_0x4d9c06) {
        return null;
      }
      personReplacementWorkspaceProject = {
        ...personReplacementWorkspaceProject,
        persistenceState: normalizePersonReplacementPersistenceState(_0x1465dd)
      };
      workspacePersistencePresentation.update(personReplacementWorkspaceProject.persistenceState);
      return cloneJson(personReplacementWorkspaceProject.persistenceState);
    },
    setOutputCanvasSyncState(_0xc878c0 = {}) {
      if (_0x4d9c06) {
        return null;
      }
      const _0x3a3313 = _0x200819;
      _0x200819 = _0xc878c0?.pending === true;
      _0xfdff29 = _0x200819 ? normalizeText(_0xc878c0?.scope) : "";
      _0x49c6e0();
      const _0x12ffa3 = element_313f9e?.querySelector?.(".person-replacement-toolbar-actions");
      const _0x35ff92 = _0x4f4afb(personReplacementShellPresentation.renderToolbarActions(personReplacementWorkspaceProject, _0x2106d9()));
      if (_0x12ffa3 && _0x35ff92 && typeof _0x12ffa3.replaceWith === "function") {
        _0x12ffa3.replaceWith(_0x35ff92);
      }
      _0x2b4d89({
        captureFocus: _0x200819 && !_0x3a3313
      });
      return {
        pending: _0x200819,
        scope: _0xfdff29
      };
    },
    setComposeOutputState(_0x292fbc = {}) {
      if (_0x4d9c06) {
        return null;
      }
      const _0x393c62 = _0x28c81f;
      _0x28c81f = _0x292fbc?.pending === true;
      const _0x38cc7e = element_313f9e?.querySelector?.("[data-person-replacement-action=\"compose-output\"]");
      const _0x2e89c3 = _0x4f4afb(renderCompositeComposeAction(personReplacementWorkspaceProject, _0x2106d9()));
      if (_0x38cc7e && _0x2e89c3 && typeof _0x38cc7e.replaceWith === "function") {
        _0x38cc7e.replaceWith(_0x2e89c3);
      }
      _0x439074();
      if (_0x393c62 && !_0x28c81f) {
        _0x351fd2({
          composeOnly: true
        });
      }
      return {
        pending: _0x28c81f
      };
    },
    setExportOutputState(_0x56d142 = {}) {
      if (_0x4d9c06) {
        return null;
      }
      _0x480d58 = _0x56d142?.pending === true;
      _0x49c6e0();
      const _0x39a4fd = element_313f9e?.querySelector?.(".person-replacement-toolbar-actions");
      const _0x6b598e = _0x4f4afb(personReplacementShellPresentation.renderToolbarActions(personReplacementWorkspaceProject, _0x2106d9()));
      if (_0x39a4fd && _0x6b598e && typeof _0x39a4fd.replaceWith === "function") {
        _0x39a4fd.replaceWith(_0x6b598e);
      }
      return {
        pending: _0x480d58
      };
    },
    prewarmCompositeOriginalVideo(_0xb6909a = "") {
      if (_0x4d9c06) {
        return false;
      }
      return _0x583852(_0xb6909a);
    },
    getProject() {
      return cloneJson(personReplacementWorkspaceProject);
    },
    refreshVoiceSources(_0x39d0ae = {}) {
      return refreshSourceCards(_0x39d0ae);
    },
    destroy() {
      if (_0x4d9c06) {
        return;
      }
      destroy3();
      stop();
      destroy();
      reset();
      personReplacementShotCutSession.dispose();
      releaseBufferedVideo();
      _0x1682cd();
      _0x30afb2();
      personReplacementCompositePreviewController.dispose();
      destroy4();
      _0x3cc019();
      _0x4c117e();
      destroy2();
      _0x19ba31({
        restoreFocus: false
      });
      workspacePresentationLifecycle.dispose();
      workspacePersistencePresentation.destroy();
      _0x4d9c06 = true;
      _0x3c5dc1.forEach(_0x46721f => _0x46721f?.destroy?.());
      _0x491710?.destroy?.();
      _0x491710 = null;
      _0x474de2?.();
      _0x474de2 = null;
      _0x2e818c?.();
      _0x2e818c = null;
      if (typeof element_313f9e?.removeEventListener === "function") {
        element_313f9e.removeEventListener("error", handleWorkspaceAssetLibraryImageError, true);
      }
      _0x340f82?.();
      _0x340f82 = null;
      _0x5b532b?.();
      _0x5b532b = null;
      windowObject?.removeEventListener?.("keydown", _0x3fcfe3, true);
      windowObject?.removeEventListener?.("resize", _0x21abb0);
      _0x49bdfd?.destroy?.();
      personReplacementAssetHoverPreviewController.destroy();
      element_313f9e?.remove?.();
      element_313f9e = null;
    }
  });
  return _0x55f975;
}
