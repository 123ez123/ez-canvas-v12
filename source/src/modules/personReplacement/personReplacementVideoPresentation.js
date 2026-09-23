import { renderRequestDebugButton } from "../debugRequestWindow.js";
import { PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID, PERSON_REPLACEMENT_DEFAULT_VIDEO_PROMPT, PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE, PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME, PERSON_REPLACEMENT_VIDEO_MODEL_IDS, PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE, getPersonReplacementActiveVideoResultIndex, getPersonReplacementVideoResults, resolvePersonReplacementVideoGenerationFps, resolvePersonReplacementVideoImageInput, resolvePersonReplacementVideoParameterPolicy, resolvePersonReplacementVideoResultRef } from "./personReplacementProject.js";
import { isPersonReplacementVideoGenerationActive, resolvePersonReplacementVideoGenerationState } from "./personReplacementVideoGeneration.js";
import { resolvePersonReplacementVideoSlotState } from "./personReplacementVideoInputs.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { renderAIGenVideoModelSelectorMarkup } from "../../components/aigenVideo/modelSelector.js";
import { VIDEO_CLIP_ICON_SVG } from "../../components/nodeToolbar/videoToolbarHtml.js";
import { getModelManifest, resolveModelProvider } from "../../manifests/index.js";
import { renderWorkspaceAssetLoadingOverlay } from "../workspaceAssetPresentation.js";
import { renderPersonReplacementPreviewArrow } from "./personReplacementAssetPresentation.js";
import { renderWorkspaceVideoPlaybackControls } from "../workspaceVideoPlaybackControls.js";
import { renderWorkspaceVideoDownloadButton } from "../workspaceVideoDownload.js";
import { renderWorkspaceUploadIcon } from "../workspaceActionIcons.js";
import { normalizePersonReplacementLayout } from "./personReplacementProjectSession.js";
import { renderPersonReplacementPromptHtml } from "./personReplacementPromptMentions.js";
export const PERSON_REPLACEMENT_VIDEO_GENERATION_BLOCK_REASONS = Object.freeze({
  MISSING_SHOT: "missing-shot",
  GENERATION_RUNNING: "generation-running",
  SOURCE_PREPARING: "source-preparing",
  SOURCE_PREPARATION_FAILED: "source-preparation-failed",
  MISSING_SOURCE_VIDEO: "missing-source-video",
  MISSING_IMAGE_INPUT: "missing-image-input"
});
function normalizeText(_0x5338c7) {
  return String(_0x5338c7 ?? "").trim();
}
function resolveVideoResultPosterRef(_0xec1c47, _0x506669) {
  const text = normalizeText(_0xec1c47?.posterLocalPath || _0xec1c47?.thumbLocalPath || _0xec1c47?.posterUrl || _0xec1c47?.thumbUrl || _0xec1c47?.thumbnailLocalPath || _0xec1c47?.thumbnailUrl || _0xec1c47?.coverUrl);
  if (text) {
    return text;
  }
  if (normalizeText(_0xec1c47?.source).toLowerCase() === "upload") {
    return "";
  } else {
    return normalizeText(_0x506669?.replacementImageRef || _0x506669?.keyframeRef);
  }
}
function buildVideoStageFrameStyle(_0x1f8ea2 = {}) {
  const _0x5a144d = Math.max(1, Number(_0x1f8ea2?.frame?.width) || 16);
  const _0x5b8d5f = Math.max(1, Number(_0x1f8ea2?.frame?.height) || 9);
  return "--frame-aspect:" + _0x5a144d + " / " + _0x5b8d5f + ";" + ("--frame-width:" + _0x5a144d + ";--frame-height:" + _0x5b8d5f);
}
export function syncPersonReplacementVideoStageFrame(_0x504ab2) {
  const _0xdecc2e = Math.max(0, Number(_0x504ab2?.videoWidth) || 0);
  const _0x17c1f2 = Math.max(0, Number(_0x504ab2?.videoHeight) || 0);
  const _0x343b87 = _0x504ab2?.closest?.("[data-person-replacement-video-playback-stage]");
  if (!(_0xdecc2e > 0) || !(_0x17c1f2 > 0) || !_0x343b87?.style) {
    return false;
  }
  _0x343b87.style.setProperty("--frame-aspect", _0xdecc2e + " / " + _0x17c1f2);
  _0x343b87.style.setProperty("--frame-width", String(_0xdecc2e));
  _0x343b87.style.setProperty("--frame-height", String(_0x17c1f2));
  return true;
}
function normalizeProgress(_0xaf3cde) {
  const _0x438e95 = Number(_0xaf3cde);
  if (!Number.isFinite(_0x438e95)) {
    return 0;
  }
  return Math.max(0, Math.min(100, _0x438e95));
}
function resolveSelectedShot(_0x5c0158 = {}, _0x544ac3 = "") {
  const _0x40287f = Array.isArray(_0x5c0158?.shots) ? _0x5c0158.shots : [];
  const text = normalizeText(_0x544ac3 || _0x5c0158?.workspace?.selectedShotId);
  return _0x40287f.find(_0x24e9a => normalizeText(_0x24e9a?.id) === text) || _0x40287f[0] || null;
}
function buildPreparationPresentation(_0x578bde, _0x46f42e, _0x284c80, _0x429be5) {
  const videoPreparation = _0x578bde?.workspace?.videoPreparation;
  const response_5c53e9 = videoPreparation && typeof videoPreparation === "object" && !Array.isArray(videoPreparation) ? videoPreparation : {};
  const _0x5af7fa = normalizeText(response_5c53e9.status).toLowerCase() || "idle";
  const _0x3904d3 = normalizeText(_0x46f42e?.materializationStatus).toLowerCase() || "idle";
  const _0x5d76db = !_0x429be5 && Boolean(_0x284c80?.pending === true || _0x3904d3 === "running" || _0x5af7fa === "running");
  const _0x2404f6 = !_0x429be5 && Boolean(_0x3904d3 === "failed" || _0x5af7fa === "failed" && normalizeText(response_5c53e9.error));
  const progress = _0x3904d3 === "running" ? normalizeProgress(_0x46f42e?.materializationProgress) : normalizeProgress(response_5c53e9.progress);
  return {
    status: _0x5af7fa,
    progress: progress,
    error: normalizeText(_0x46f42e?.error || response_5c53e9.error),
    materializationStatus: _0x3904d3,
    isRunning: _0x5af7fa === "running" || _0x3904d3 === "running",
    sourcePending: _0x5d76db,
    sourceFailed: _0x2404f6
  };
}
function buildGenerationEligibility({
  shot: _0x4fbe99,
  generation: _0x227d02,
  preparation: _0x430b89,
  sourceReady: _0x1f501e,
  imageInput: response_f05f8d
}) {
  if (!_0x4fbe99) {
    return {
      canGenerate: false,
      reason: PERSON_REPLACEMENT_VIDEO_GENERATION_BLOCK_REASONS.MISSING_SHOT
    };
  }
  if (_0x227d02.isActive) {
    return {
      canGenerate: false,
      reason: PERSON_REPLACEMENT_VIDEO_GENERATION_BLOCK_REASONS.GENERATION_RUNNING
    };
  }
  if (_0x430b89.sourcePending) {
    return {
      canGenerate: false,
      reason: PERSON_REPLACEMENT_VIDEO_GENERATION_BLOCK_REASONS.SOURCE_PREPARING
    };
  }
  if (_0x430b89.sourceFailed) {
    return {
      canGenerate: false,
      reason: PERSON_REPLACEMENT_VIDEO_GENERATION_BLOCK_REASONS.SOURCE_PREPARATION_FAILED
    };
  }
  if (!_0x1f501e) {
    return {
      canGenerate: false,
      reason: PERSON_REPLACEMENT_VIDEO_GENERATION_BLOCK_REASONS.MISSING_SOURCE_VIDEO
    };
  }
  if (response_f05f8d.status !== "ready") {
    return {
      canGenerate: false,
      reason: PERSON_REPLACEMENT_VIDEO_GENERATION_BLOCK_REASONS.MISSING_IMAGE_INPUT
    };
  }
  return {
    canGenerate: true,
    reason: ""
  };
}
function buildOutputPresentation(_0x1c0cc7, _0x9ea610) {
  const _0x4a9d5a = _0x1c0cc7?.output && typeof _0x1c0cc7.output === "object" && !Array.isArray(_0x1c0cc7.output) ? _0x1c0cc7.output : {};
  const _0x3a24f3 = normalizeText(_0x4a9d5a.composeStatus).toLowerCase() || "idle";
  const text = normalizeText(_0x4a9d5a.originalMasterRef);
  const text2 = normalizeText(_0x4a9d5a.visualMasterRef);
  const text3 = normalizeText(_0x4a9d5a.finalVideoRef);
  const text4 = normalizeText(_0x4a9d5a.finalAudioTrack);
  const _0xa6d0a9 = Array.isArray(_0x4a9d5a.composedShotIds) ? _0x4a9d5a.composedShotIds.map(normalizeText).filter(Boolean) : [];
  const _0x3816aa = text3 || text2;
  return {
    composeStatus: _0x3a24f3,
    originalMasterRef: text,
    visualMasterRef: text2,
    finalVideoRef: text3,
    finalAudioTrack: text4,
    composedShotIds: _0xa6d0a9,
    previewVideoRef: _0x3816aa,
    compositionAvailable: Boolean(_0x3a24f3 === "succeeded" && text && _0x3816aa),
    finalVideoAvailable: Boolean(text3),
    selectedShotComposed: Boolean(_0x9ea610 && _0xa6d0a9.includes(_0x9ea610))
  };
}
export function buildPersonReplacementVideoPresentation(_0x358070 = {}, {
  shotId: _0x5dddeb = ""
} = {}) {
  const selectedShot = resolveSelectedShot(_0x358070, _0x5dddeb);
  const text = normalizeText(selectedShot?.id);
  const personReplacementVideoImageInput = resolvePersonReplacementVideoImageInput(_0x358070, selectedShot);
  const personReplacementVideoSlotState = resolvePersonReplacementVideoSlotState(_0x358070, selectedShot);
  const personReplacementVideoGenerationState = resolvePersonReplacementVideoGenerationState(_0x358070?.workspace, text);
  const _0x278bf4 = {
    ...personReplacementVideoGenerationState,
    isActive: isPersonReplacementVideoGenerationActive(personReplacementVideoGenerationState)
  };
  const personReplacementVideoResults = getPersonReplacementVideoResults(selectedShot);
  const personReplacementActiveVideoResultIndex = getPersonReplacementActiveVideoResultIndex(selectedShot, personReplacementVideoResults);
  const _0x9663d = personReplacementVideoResults[personReplacementActiveVideoResultIndex] || null;
  const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(_0x9663d);
  const sourceVideo = personReplacementVideoSlotState.inputsBySlot?.sourceVideo || null;
  const _0x3e9dd4 = Boolean(personReplacementVideoSlotState.slotEntries?.sourceVideo?.url);
  const preparationPresentation = buildPreparationPresentation(_0x358070, selectedShot, sourceVideo, _0x3e9dd4);
  const _0x2f70a6 = {
    sourceRef: normalizeText(_0x3e9dd4 ? sourceVideo?.url : ""),
    sourceInputRef: normalizeText(sourceVideo?.url),
    sourcePosterRef: normalizeText(sourceVideo?.thumbUrl),
    sourceReady: _0x3e9dd4,
    sourcePending: preparationPresentation.sourcePending,
    resultRef: personReplacementVideoResultRef || normalizeText(selectedShot?.resultVideoRef),
    resultPosterRef: resolveVideoResultPosterRef(_0x9663d, selectedShot)
  };
  return {
    shot: selectedShot,
    shotId: text,
    imageInput: personReplacementVideoImageInput,
    slotState: personReplacementVideoSlotState,
    generation: _0x278bf4,
    preparation: preparationPresentation,
    history: {
      results: personReplacementVideoResults,
      activeIndex: personReplacementActiveVideoResultIndex,
      activeResult: _0x9663d,
      activeResultRef: personReplacementVideoResultRef,
      count: personReplacementVideoResults.length,
      hasMultipleResults: personReplacementVideoResults.length > 1
    },
    media: _0x2f70a6,
    eligibility: buildGenerationEligibility({
      shot: selectedShot,
      generation: _0x278bf4,
      preparation: preparationPresentation,
      sourceReady: _0x3e9dd4,
      imageInput: personReplacementVideoImageInput
    }),
    output: buildOutputPresentation(_0x358070, text)
  };
}
function escapeHtml(_0x78d669) {
  return String(_0x78d669 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#39;");
}
function normalizeMediaUrl(_0x162521) {
  const text = normalizeText(_0x162521);
  if (text) {
    return localPathToUrl(text) || text;
  } else {
    return "";
  }
}
function renderVideoInputModeControl(_0x10bf09) {
  const _0x5d2448 = _0x10bf09.settings.replacementVideoInputMode !== PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE;
  const _0x3bc46f = _0x5d2448 ? PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE : PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME;
  const _0x283f73 = _0x5d2448 ? "替换首帧" : "人物参考图";
  const _0x13e08e = _0x5d2448 ? "替换首帧：从左侧选择图像替换结果，作为生成视频的参考首帧。点击切换为人物参考图。" : "人物参考图：可从左侧选择任一已绑定的人物形象或图像替换结果，作为生成视频的参考图。点击切换为替换首帧。";
  return "<div class=\"person-replacement-video-input-mode\" role=\"group\" aria-label=\"视频替换入参模式\">\n    <button type=\"button\" class=\"story-secondary-button person-replacement-toggle-button\" data-person-replacement-action=\"set-video-input-mode\" data-person-replacement-video-input-mode=\"" + _0x3bc46f + "\" aria-pressed=\"" + _0x5d2448 + "\" data-tooltip=\"" + _0x13e08e + "\">" + _0x283f73 + "</button>\n  </div>";
}
function renderVideoNodeCenterPlayIndicator() {
  return "<span class=\"video-center-indicator person-replacement-video-center-indicator\" data-person-replacement-video-center-play aria-hidden=\"true\"><span class=\"indicator-inner\"><svg width=\"28\" height=\"28\" viewBox=\"0 0 24 24\" fill=\"currentColor\" aria-hidden=\"true\"><polygon points=\"6 4 20 12 6 20 6 4\"></polygon></svg></span></span>";
}
function renderVideoReplacementPlaybackControls(_0x1e454c = {}, {
  role = "source",
  context = "video-replacement",
  disabled = false
} = {}) {
  const _0x55cf81 = context === "comparison";
  const _0x28c082 = role === "result" ? "result" : "source";
  const _0x222f50 = _0x55cf81 ? "原视频和替换视频" : _0x28c082 === "result" ? "替换结果" : "当前片段";
  return renderWorkspaceVideoPlaybackControls({
    label: _0x222f50,
    disabled: disabled,
    className: _0x55cf81 ? "person-replacement-video-playback-controls person-replacement-compare-playback-controls" : "person-replacement-video-playback-controls",
    controlsAttributes: _0x55cf81 ? {
      "data-person-replacement-compare-playback-controls": true
    } : {
      "data-person-replacement-video-controls": _0x28c082,
      "data-person-replacement-video-label": _0x222f50
    },
    playAttributes: _0x55cf81 ? {
      "data-person-replacement-compare-playback-control": true,
      "data-person-replacement-action": "toggle-comparison-playback",
      "aria-pressed": "false"
    } : {
      "data-person-replacement-video-play": true
    },
    currentTimeAttributes: {
      [_0x55cf81 ? "data-person-replacement-compare-current-time" : "data-person-replacement-video-time-current"]: true
    },
    progressAttributes: {
      [_0x55cf81 ? "data-person-replacement-compare-progress" : "data-person-replacement-video-progress"]: true
    },
    progressFillAttributes: {
      [_0x55cf81 ? "data-person-replacement-compare-progress-fill" : "data-person-replacement-video-progress-fill"]: true
    },
    totalTimeAttributes: {
      [_0x55cf81 ? "data-person-replacement-compare-total-time" : "data-person-replacement-video-time-total"]: true
    },
    volumeAttributes: {
      [_0x55cf81 ? "data-person-replacement-compare-volume" : "data-person-replacement-video-volume"]: true
    },
    volumeToggleAttributes: {
      [_0x55cf81 ? "data-person-replacement-compare-volume-toggle" : "data-person-replacement-video-volume-toggle"]: true
    },
    playLabel: "播放" + _0x222f50,
    progressLabel: _0x55cf81 ? "同步播放进度" : _0x222f50 + "播放进度",
    volumeLabel: _0x222f50 + "音量",
    volumeToggleLabel: "静音" + _0x222f50,
    slots: {
      afterPlay: !_0x55cf81 && _0x28c082 === "result" ? "<button type=\"button\" class=\"person-replacement-video-sync-toggle\" data-person-replacement-action=\"toggle-video-replacement-sync-playback\" data-person-replacement-video-sync-play data-tooltip=\"同步播放\" aria-label=\"开启同步播放\" aria-pressed=\"false\">\n      <svg class=\"person-replacement-video-sync-icon\" width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M10 13a5 5 0 0 0 7.54.54l2-2a5 5 0 0 0-7.07-7.07l-1.15 1.15\"></path><path d=\"M14 11a5 5 0 0 0-7.54-.54l-2 2a5 5 0 0 0 7.07 7.07l1.15-1.15\"></path></svg>\n    </button>" : "",
      beforeVolume: !_0x55cf81 && _0x28c082 === "source" ? "<button type=\"button\" class=\"video-snap-btn story-video-snap-btn story-video-clip-btn\" data-person-replacement-action=\"trim-current-video\" data-shot-id=\"" + escapeHtml(_0x1e454c.id) + "\" aria-label=\"裁剪当前片段\">\n        " + VIDEO_CLIP_ICON_SVG + "\n      </button>" : ""
    }
  });
}
function renderVideoReplacementPreview(_0x5bb5a2, _0x1b2dce, _0x2ac794) {
  const shot = _0x1b2dce?.shot || null;
  const media = _0x1b2dce?.media || {};
  const _0x3be62a = Math.max(0, _0x5bb5a2.shots.indexOf(shot));
  const title = shot?.title || "片段" + String(_0x3be62a + 1).padStart(2, "0");
  const _0x2b8923 = _0x5bb5a2.shots.length > 1;
  const _0x2d6104 = _0x2b8923 ? "" + renderPersonReplacementPreviewArrow("previous", {
    action: "previous-shot",
    label: "上一个片段",
    className: "person-replacement-shot-navigation-arrow person-replacement-video-shot-navigation-arrow"
  }) + renderPersonReplacementPreviewArrow("next", {
    action: "next-shot",
    label: "下一个片段",
    className: "person-replacement-shot-navigation-arrow person-replacement-video-shot-navigation-arrow"
  }) : "";
  const _0x554091 = _0x2b8923 ? " data-person-replacement-shot-wheel=\"true\" aria-label=\"滚动鼠标滚轮切换原视频片段\"" : "";
  if (!media.sourceReady) {
    return "<div class=\"person-replacement-video-preview-panel person-replacement-middle-preview-slide\" aria-label=\"" + escapeHtml(title + "原视频片段") + "\">\n      <div class=\"story-video-result person-replacement-video-preview\"" + _0x554091 + "><div class=\"person-replacement-inline-empty\">" + escapeHtml(_0x2ac794) + "</div>" + _0x2d6104 + "</div>\n    </div>";
  }
  const mediaUrl = normalizeMediaUrl(media.sourceRef);
  const mediaUrl2 = normalizeMediaUrl(media.sourcePosterRef);
  const videoStageFrameStyle = buildVideoStageFrameStyle(shot);
  return "<div class=\"person-replacement-video-preview-panel person-replacement-middle-preview-slide\" aria-label=\"" + escapeHtml(title + "原视频片段") + "\">\n    <div class=\"story-video-result person-replacement-video-preview\"" + _0x554091 + ">\n      <div class=\"story-video-stage person-replacement-video-stage\" data-person-replacement-video-stage data-person-replacement-video-playback-stage=\"source\" data-person-replacement-video-url=\"" + escapeHtml(mediaUrl) + "\" data-person-replacement-video-poster=\"" + escapeHtml(mediaUrl2) + "\" data-person-replacement-video-reversed=\"" + (shot.materializedIsReversed === true) + "\" data-person-replacement-video-center-stage data-shot-id=\"" + escapeHtml(shot.id) + "\" style=\"" + videoStageFrameStyle + "\">\n        <video data-person-replacement-video-player=\"source\" data-person-replacement-video-center-player data-person-replacement-video-url=\"" + escapeHtml(mediaUrl) + "\" playsinline preload=\"metadata\" " + (mediaUrl2 ? "poster=\"" + escapeHtml(mediaUrl2) + "\"" : "") + " aria-label=\"" + escapeHtml(title + "原视频片段") + "\"></video>\n        " + renderVideoNodeCenterPlayIndicator() + "\n        " + renderVideoReplacementPlaybackControls(shot, {
    role: "source"
  }) + "\n      </div>\n      " + _0x2d6104 + "\n    </div>\n  </div>";
}
function renderVideoReplacementResult(_0x30e2ae, {
  isGenerating = false
} = {}) {
  const shot = _0x30e2ae?.shot || null;
  const history = _0x30e2ae?.history || {};
  const media = _0x30e2ae?.media || {};
  const _0x18a36f = Number(history.activeIndex) || 0;
  const text = normalizeText(media.resultRef);
  const _0x525ffa = history.hasMultipleResults === true;
  const _0x5416bc = _0x525ffa ? "" + renderPersonReplacementPreviewArrow("previous", {
    action: "previous-replacement-video-result",
    label: "上一个生成版本",
    className: "person-replacement-video-result-arrow"
  }) + renderPersonReplacementPreviewArrow("next", {
    action: "next-replacement-video-result",
    label: "下一个生成版本",
    className: "person-replacement-video-result-arrow"
  }) : "";
  const _0x1ae025 = _0x525ffa ? " data-person-replacement-video-result-wheel=\"true\" aria-label=\"滚动鼠标滚轮切换生成版本\"" : "";
  const _0x36a480 = isGenerating ? renderWorkspaceAssetLoadingOverlay({
    title: _0x30e2ae?.generation?.status === "queued" ? "替换视频排队中" : "替换视频生成中",
    description: _0x30e2ae?.generation?.status === "queued" ? "RunningHub 并发已占满，释放名额后会自动开始。" : "正在等待生成结果，完成后会自动显示。"
  }) : "";
  const mediaUrl = normalizeMediaUrl(text);
  const mediaUrl2 = normalizeMediaUrl(media.resultPosterRef);
  const _0x7f632c = Math.max(Number(history.count) || 0, text ? 1 : 0);
  const videoStageFrameStyle = buildVideoStageFrameStyle(shot);
  const _0x5d82f0 = text ? "<div class=\"story-video-stage person-replacement-video-stage person-replacement-video-result-stage\" data-person-replacement-video-playback-stage=\"result\" data-person-replacement-video-url=\"" + escapeHtml(mediaUrl) + "\" data-person-replacement-video-poster=\"" + escapeHtml(mediaUrl2) + "\" data-person-replacement-video-center-stage data-shot-id=\"" + escapeHtml(shot?.id || "") + "\" style=\"" + videoStageFrameStyle + "\">\n        <video data-person-replacement-video-player=\"result\" data-person-replacement-video-center-player data-person-replacement-video-url=\"" + escapeHtml(mediaUrl) + "\" playsinline preload=\"metadata\"" + (mediaUrl2 ? " poster=\"" + escapeHtml(mediaUrl2) + "\"" : "") + " aria-label=\"替换视频生成版本 " + (_0x18a36f + 1) + "/" + _0x7f632c + "\"></video>\n        " + (isGenerating ? "" : renderVideoNodeCenterPlayIndicator()) + "\n        " + (isGenerating ? "" : renderVideoReplacementPlaybackControls(shot, {
    role: "result"
  })) + "\n      </div>" : "<span>生成视频显示在这里</span>";
  const _0x3aa06d = "<div class=\"story-asset-preview-actions person-replacement-result-actions\">\n    " + renderWorkspaceVideoDownloadButton({
    enabled: Boolean(text),
    className: "person-replacement-result-download"
  }) + "\n    <button type=\"button\" class=\"story-upload-replace story-character-voice-upload-button person-replacement-result-upload\" data-story-action=\"upload-replacement-video\" aria-label=\"上传替换视频\" title=\"上传替换视频\" " + (!shot || isGenerating ? "disabled" : "") + ">" + renderWorkspaceUploadIcon() + "</button>\n  </div>";
  return "<div class=\"person-replacement-generation-preview person-replacement-video-result" + (isGenerating ? " img-preview-loading" : "") + "\" aria-busy=\"" + isGenerating + "\"" + _0x1ae025 + "><div class=\"person-replacement-video-result-slide\">" + _0x5d82f0 + "</div>" + _0x3aa06d + _0x5416bc + _0x36a480 + "</div>";
}
function renderVideoReplacementGenerateButton(_0x223bf8, {
  presentation = {},
  shotBatchGenerationActive = false,
  shotBatchGeneratingShotIds = [],
  shotBatchCancelRequested = false
} = {}) {
  const shot = presentation.shot || null;
  const _0x19bd26 = _0x223bf8.workspace.shotSelectionMode === true;
  const _0x2be61e = Array.isArray(_0x223bf8.workspace.selectedShotIds) ? _0x223bf8.workspace.selectedShotIds.length : 0;
  const _0x4719ab = Boolean(shot?.id && (presentation.generation?.isActive && normalizeText(presentation.generation.shotId) === normalizeText(shot.id) || Array.isArray(shotBatchGeneratingShotIds) && shotBatchGeneratingShotIds.includes(shot.id)));
  const _0x1a454f = Boolean(!_0x19bd26 && presentation.generation?.isActive && normalizeText(presentation.generation.shotId) === normalizeText(shot?.id));
  const _0x42ecbf = _0x2be61e ? " (" + _0x2be61e + ")" : "";
  const _0x442274 = _0x19bd26 ? shotBatchGenerationActive ? shotBatchCancelRequested ? "正在停止" + _0x42ecbf : "取消运行" + _0x42ecbf : "批量生成视频" + _0x42ecbf : _0x1a454f ? "取消运行" : _0x4719ab ? "生成中" : "生成视频";
  const _0x399b94 = _0x19bd26 ? !_0x2be61e || shotBatchCancelRequested : !_0x1a454f && (!presentation.eligibility?.canGenerate || _0x4719ab);
  return "<button type=\"button\" class=\"story-asset-generate-button\" aria-busy=\"" + shotBatchGenerationActive + "\" data-person-replacement-action=\"generate-replacement-video\" " + (_0x399b94 ? "disabled" : "") + ">" + escapeHtml(_0x442274) + "</button>";
}
function renderVideoReplacementPage(_0x109aa8, _0x15ff66, {
  buildIdentityView: _0x38ec3b,
  renderShotTimeline: _0x52d6ac,
  renderLayoutSplitter: _0x79420b,
  renderFooter: _0x336ba4
}) {
  const personReplacementVideoPresentation = buildPersonReplacementVideoPresentation(_0x109aa8);
  const _0x34ff29 = _0x38ec3b(_0x109aa8, personReplacementVideoPresentation);
  const shot = personReplacementVideoPresentation.shot;
  const generation = personReplacementVideoPresentation.generation;
  const preparation = personReplacementVideoPresentation.preparation;
  const imageInput = personReplacementVideoPresentation.imageInput;
  const isActive = generation.isActive || Boolean(Array.isArray(_0x15ff66.shotBatchGeneratingShotIds) && _0x15ff66.shotBatchGeneratingShotIds.includes(shot?.id));
  const _0x1e4c0a = preparation.materializationStatus === "running" ? "正在切片并统一为 " + (shot.outputFps || 24) + " FPS…" : preparation.materializationStatus === "failed" ? preparation.error || "镜头切片失败" : preparation.status === "running" ? "正在准备视频片段 " + Math.round(preparation.progress) + "%" : "进入视频替换时生成固定帧率片段";
  const replacementModelId = _0x109aa8.settings.replacementModelId || PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID;
  const modelProvider = resolveModelProvider(replacementModelId);
  const prompt = getModelManifest(replacementModelId)?.prompt;
  const videoPrompt = shot?.videoPrompt || (prompt?.emptyPolicy === "allow" ? "" : PERSON_REPLACEMENT_DEFAULT_VIDEO_PROMPT);
  const text = normalizeText(prompt?.placeholder) || "描述视频人物替换效果";
  const _0x794e3e = text + "；输入 / 选择预设";
  const personReplacementVideoParameterPolicy = resolvePersonReplacementVideoParameterPolicy({
    modelId: replacementModelId,
    inputMode: _0x109aa8.settings.replacementVideoInputMode,
    generationParams: _0x109aa8.settings.replacementVideoGenerationParams
  });
  const _0xd28564 = {
    ...personReplacementVideoParameterPolicy.generationParams,
    rhVideoFps: resolvePersonReplacementVideoGenerationFps(_0x109aa8.settings)
  };
  const _0x349ab5 = imageInput.referenceKind === PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE ? "人物参考图" : "替换首帧";
  const personReplacementLayout = normalizePersonReplacementLayout(_0x109aa8.workspace.replacementLayout);
  const _0x4259a1 = "--person-replacement-left-width:" + personReplacementLayout.left + "%;" + ("--person-replacement-right-width:" + personReplacementLayout.right + "%;") + ("--person-replacement-center-top:" + personReplacementLayout.centerTop + "%;");
  return "<div class=\"person-replacement-production-page\">\n    <div class=\"person-replacement-four-panel-layout\" data-person-replacement-layout style=\"" + _0x4259a1 + "\">\n      " + _0x34ff29.referenceRailHtml + "\n      " + _0x79420b("left", personReplacementLayout) + "\n      <section class=\"person-replacement-keyframe-panel person-replacement-middle-layout person-replacement-video-middle-layout\">" + renderVideoReplacementPreview(_0x109aa8, personReplacementVideoPresentation, _0x1e4c0a) + _0x79420b("center", personReplacementLayout) + _0x52d6ac(_0x109aa8, {
    timelineMode: "video",
    shotBatchGenerationActive: _0x15ff66.shotBatchGenerationActive,
    shotBatchGenerationLabel: _0x15ff66.shotBatchGenerationLabel,
    shotBatchGeneratingShotIds: _0x15ff66.shotBatchGeneratingShotIds,
    shotBatchCancelRequested: _0x15ff66.shotBatchCancelRequested
  }) + "</section>\n      " + _0x79420b("right", personReplacementLayout) + "\n      <aside class=\"person-replacement-generation-panel person-replacement-video-generation-panel\">\n        " + renderVideoReplacementResult(personReplacementVideoPresentation, {
    isGenerating: isActive
  }) + "\n        " + _0x79420b("center", personReplacementLayout, {
    label: "调整结果预览与提示词区域高度"
  }) + "\n        <div class=\"story-asset-detail-copy person-replacement-generation-copy\">\n          <div class=\"story-asset-prompt-field person-replacement-prompt-field\">\n            <div class=\"person-replacement-prompt-field-heading\" role=\"group\" aria-label=\"模型入参\"><div class=\"person-replacement-video-prompt-heading-actions\"><div class=\"person-replacement-prompt-reference-inputs\" data-person-replacement-video-reference-inputs>" + _0x34ff29.referenceInputsHtml + "</div>" + renderVideoInputModeControl(_0x109aa8) + "</div></div>\n            <div class=\"prompt-input-wrapper is-resizable person-replacement-prompt-input-wrapper\"><div class=\"prompt-textarea custom-textarea story-asset-prompt-editor person-replacement-prompt-editor\" contenteditable=\"true\" role=\"textbox\" aria-multiline=\"true\" aria-label=\"视频替换提示词\" spellcheck=\"false\" data-placeholder=\"" + escapeHtml(_0x794e3e) + "\" data-person-replacement-field=\"video-prompt\" data-shot-id=\"" + escapeHtml(shot?.id || "") + "\">" + renderPersonReplacementPromptHtml(videoPrompt) + "</div></div>\n          </div>\n          " + (imageInput.status === "ready" ? "" : "<p class=\"person-replacement-reference-note\">" + escapeHtml(_0x349ab5 + "：" + imageInput.message) + "</p>") + "\n          <div class=\"story-asset-generation-bar prompt-panel-footer\">" + renderAIGenVideoModelSelectorMarkup({
    modelId: replacementModelId,
    provider: modelProvider,
    generationParams: _0xd28564,
    uiSchemaFieldState: personReplacementVideoParameterPolicy.uiSchemaFieldState,
    providerProfileId: _0x109aa8.settings.replacementVideoProviderProfileId,
    providerProfileIdByModel: _0x109aa8.settings.replacementVideoProviderProfileIdByModel,
    referenceCounts: personReplacementVideoPresentation.slotState.referenceCounts,
    showSchemaControls: true,
    allowedModelIds: PERSON_REPLACEMENT_VIDEO_MODEL_IDS,
    className: "person-replacement-video-model-selector"
  }) + renderRequestDebugButton("data-story-action=\"debug-generation-video\"") + renderVideoReplacementGenerateButton(_0x109aa8, {
    presentation: personReplacementVideoPresentation,
    ..._0x15ff66
  }) + "</div>\n          " + (generation.error ? "<p class=\"person-replacement-error\">" + escapeHtml(generation.error) + "</p>" : "") + "\n        </div>\n      </aside>\n    </div>" + _0x336ba4(_0x109aa8, {
    nextLabel: "进入声音克隆"
  }) + "\n  </div>";
}
function cloneFrozenPresentationValue(_0x5891d0) {
  if (Array.isArray(_0x5891d0)) {
    return Object.freeze(_0x5891d0.map(cloneFrozenPresentationValue));
  }
  if (!_0x5891d0 || typeof _0x5891d0 !== "object") {
    return _0x5891d0;
  }
  return Object.freeze(Object.fromEntries(Object.entries(_0x5891d0).map(([_0x5b99fc, _0x4dae80]) => [_0x5b99fc, cloneFrozenPresentationValue(_0x4dae80)])));
}
function buildReadonlyVideoPresentation(_0x45ce5b, _0x2dd448) {
  const personReplacementVideoPresentation = buildPersonReplacementVideoPresentation(_0x45ce5b, _0x2dd448);
  return Object.freeze({
    shot: personReplacementVideoPresentation.shot ? cloneFrozenPresentationValue(personReplacementVideoPresentation.shot) : null,
    shotId: personReplacementVideoPresentation.shotId,
    imageInput: cloneFrozenPresentationValue(personReplacementVideoPresentation.imageInput),
    slotState: cloneFrozenPresentationValue(personReplacementVideoPresentation.slotState),
    generation: cloneFrozenPresentationValue(personReplacementVideoPresentation.generation),
    preparation: cloneFrozenPresentationValue(personReplacementVideoPresentation.preparation),
    history: cloneFrozenPresentationValue(personReplacementVideoPresentation.history),
    media: cloneFrozenPresentationValue(personReplacementVideoPresentation.media),
    eligibility: cloneFrozenPresentationValue(personReplacementVideoPresentation.eligibility),
    output: cloneFrozenPresentationValue(personReplacementVideoPresentation.output)
  });
}
export function createPersonReplacementVideoPresentation({
  buildIdentityView = () => ({
    referenceInputsHtml: "",
    referenceRailHtml: ""
  }),
  renderShotTimeline = () => "",
  renderLayoutSplitter = () => "",
  renderFooter = () => ""
} = {}) {
  const _0x3339c3 = Object.freeze({
    buildIdentityView: buildIdentityView,
    renderShotTimeline: renderShotTimeline,
    renderLayoutSplitter: renderLayoutSplitter,
    renderFooter: renderFooter
  });
  return Object.freeze({
    build: buildReadonlyVideoPresentation,
    render: (_0x15044d, _0x46ef74 = {}) => renderVideoReplacementPage(_0x15044d, _0x46ef74, _0x3339c3),
    renderGenerateButton: renderVideoReplacementGenerateButton,
    renderPlaybackControls: renderVideoReplacementPlaybackControls
  });
}
