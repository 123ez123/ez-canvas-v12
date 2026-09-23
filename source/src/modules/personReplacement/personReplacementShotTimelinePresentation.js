import { VIDEO_CLIP_ICON_SVG } from "../../components/nodeToolbar/videoToolbarHtml.js";
import { getMediaClipTimelineRangeRect, getMediaClipTimelineTrackWidthPx } from "../../components/media-clip/mediaClipTimelineModel.js";
import { formatDurationLabel } from "../../components/media-clip/mediaClipUtils.js";
import { resolveMediaClipReverseControlState } from "../../components/media-clip/mediaClipReverseControl.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { renderWorkspaceActionIcon, renderWorkspaceConfirmIcon, renderWorkspaceKeyframeIcon } from "../workspaceActionIcons.js";
import { renderWorkspaceAssetLoadingOverlay, renderWorkspaceCardDeleteControl } from "../workspaceAssetPresentation.js";
import { renderWorkspaceMediaHistoryMenu } from "../workspaceMediaHistory.js";
import { getPersonReplacementActiveImageResultIndex, getPersonReplacementActiveVideoResultIndex, getPersonReplacementImageResults, getPersonReplacementVideoResults, resolvePersonReplacementImageResultRef, resolvePersonReplacementVideoResultRef } from "./personReplacementProject.js";
import { resolvePersonReplacementImageGenerationState } from "./personReplacementImageGeneration.js";
import { isPersonReplacementVideoGenerationActive, resolvePersonReplacementVideoGenerationState } from "./personReplacementVideoGeneration.js";
import { renderPersonReplacementAssetCard, renderPersonReplacementBatchGenerationControl } from "./personReplacementAssetPresentation.js";
import { PERSON_REPLACEMENT_CUT_BASE_VIEWPORT_WIDTH_PX, PERSON_REPLACEMENT_CUT_MIN_SEC, canMergePersonReplacementShotCutRanges, canSplitPersonReplacementShotCutRange, countEditablePersonReplacementShotCuts, createPersonReplacementShotCutDraft, getPersonReplacementShotCutDisplayDuration, getPersonReplacementShotCutFrameSec, getPersonReplacementShotCutPositionAtTimelineSec, getPersonReplacementShotCutTimelineSec, getPersonReplacementShotCutTotalDuration, getPersonReplacementShotDurationSec, hasPersonReplacementShotCutUpdateChanges } from "./personReplacementShotCutModel.js";
import { getPersonReplacementShotCutRulerFrameRate, hasSplittablePersonReplacementShotCut, renderPersonReplacementShotCutFilmstrip, renderPersonReplacementShotCutRulerTicks } from "./personReplacementShotCutRendering.js";
import { resolveShotCutSubmissionUi } from "./personReplacementShotReverse.js";
function escapeHtml(_0xefd7bd) {
  return String(_0xefd7bd ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#39;");
}
function normalizeText(_0x3719a7, _0xab467d = "") {
  const _0x32398d = String(_0x3719a7 ?? "").trim();
  return _0x32398d || _0xab467d;
}
function normalizeMediaUrl(_0x2750ae) {
  const text = normalizeText(_0x2750ae);
  if (text) {
    return localPathToUrl(text) || text;
  } else {
    return "";
  }
}
function clamp(_0x420696, _0x55a462, _0x61551a, _0x180d71 = _0x55a462) {
  const _0x945b31 = Number(_0x420696);
  if (Number.isFinite(_0x945b31)) {
    return Math.min(_0x61551a, Math.max(_0x55a462, _0x945b31));
  } else {
    return _0x180d71;
  }
}
function formatClock(_0x3807b9) {
  const _0x3f7a1d = Math.max(0, Number(_0x3807b9) || 0);
  const _0x336cbe = Math.floor(_0x3f7a1d / 60);
  const _0x5eb331 = Math.floor(_0x3f7a1d % 60);
  return String(_0x336cbe).padStart(2, "0") + ":" + String(_0x5eb331).padStart(2, "0");
}
function formatPreciseClock(_0xe42a16) {
  const _0x1b1a22 = Math.max(0, Number(_0xe42a16) || 0);
  const _0x1a04ae = Math.floor(_0x1b1a22 / 60);
  const _0x1e371e = _0x1b1a22 - _0x1a04ae * 60;
  return String(_0x1a04ae).padStart(2, "0") + ":" + _0x1e371e.toFixed(2).padStart(5, "0");
}
function resolvePersonReplacementVideoResultPosterRef(_0x11f284 = {}) {
  if (!_0x11f284 || typeof _0x11f284 !== "object" || Array.isArray(_0x11f284)) {
    return "";
  }
  return [_0x11f284.posterUrl, _0x11f284.thumbUrl, _0x11f284.thumbnailUrl, _0x11f284.coverUrl, _0x11f284.posterLocalPath, _0x11f284.thumbLocalPath, _0x11f284.thumbnailLocalPath].map(_0x172b32 => normalizeText(_0x172b32)).find(Boolean) || "";
}
function renderShotTimelineVideoMedia({
  shot = {},
  title = "镜头片段",
  resultRef = "",
  resultPosterRef = ""
} = {}) {
  const text = normalizeText(resultRef);
  const text2 = text || normalizeText(shot.videoRef) || normalizeText(shot.sourceVideoRef);
  if (!text2) {
    return "";
  }
  const _0x29c386 = text ? "result" : "source";
  const text3 = text ? normalizeText(resultPosterRef) : normalizeText(shot.keyframeRef);
  const mediaUrl = normalizeMediaUrl(text2);
  const mediaUrl2 = normalizeMediaUrl(text3);
  const _0xac3ede = _0x29c386 === "result" ? title + "替换视频结果" : title + "原视频片段";
  return "<video class=\"story-asset-card-image person-replacement-shot-card-video\" data-person-replacement-shot-card-video=\"" + _0x29c386 + "\" src=\"" + escapeHtml(mediaUrl) + "\"" + (mediaUrl2 ? " poster=\"" + escapeHtml(mediaUrl2) + "\"" : "") + " muted playsinline preload=\"metadata\" aria-label=\"" + escapeHtml(_0xac3ede) + "\" draggable=\"false\"></video>";
}
function renderReplacementResultReferenceButton(_0x35c2f0 = {}, _0x5d4f8b = 0, _0x86a738 = "image") {
  const _0x30f0a9 = _0x86a738 === "video";
  const _0x50432e = _0x30f0a9 ? getPersonReplacementVideoResults(_0x35c2f0) : getPersonReplacementImageResults(_0x35c2f0);
  const _0x134bd1 = _0x50432e[_0x5d4f8b];
  const _0x56bc24 = _0x30f0a9 ? resolvePersonReplacementVideoResultRef(_0x134bd1) : resolvePersonReplacementImageResultRef(_0x134bd1);
  if (!_0x56bc24) {
    return "";
  }
  const _0x599904 = _0x56bc24 === normalizeText(_0x30f0a9 ? _0x35c2f0?.videoIterationReferenceRef : _0x35c2f0?.imageIterationReferenceRef);
  const _0x185d41 = _0x30f0a9 ? "视频" : "图片";
  const _0x26e6c1 = _0x599904 ? "取消" + _0x185d41 + " " + (_0x5d4f8b + 1) + " 的参考" : "将" + _0x185d41 + " " + (_0x5d4f8b + 1) + " 设为参考";
  const _0x1c3e36 = _0x599904 ? "再次点击取消下一轮参考" : _0x30f0a9 ? "设为下一轮视频替换的原视频" : "设为下一轮图像替换的参考";
  return "<button type=\"button\" class=\"story-base-appearance-button person-replacement-result-reference-button" + (_0x599904 ? " is-active" : "") + "\" data-story-action=\"set-replacement-" + _0x86a738 + "-reference\" data-shot-id=\"" + escapeHtml(_0x35c2f0?.id) + "\" data-replacement-" + _0x86a738 + "-result-index=\"" + _0x5d4f8b + "\" aria-pressed=\"" + _0x599904 + "\" aria-label=\"" + escapeHtml(_0x26e6c1) + "\" title=\"" + escapeHtml(_0x1c3e36) + "\">" + (_0x599904 ? "参考中" : "设为参考") + "</button>";
}
function renderReplacementImageHistoryMenu(_0x28bb89 = {}, _0x832f52 = "镜头片段", {
  allowSingleResult = false
} = {}) {
  const personReplacementImageResults = getPersonReplacementImageResults(_0x28bb89);
  const personReplacementActiveImageResultIndex = getPersonReplacementActiveImageResultIndex(_0x28bb89, personReplacementImageResults);
  return renderWorkspaceMediaHistoryMenu({
    title: _0x832f52,
    results: personReplacementImageResults,
    activeIndex: personReplacementActiveImageResultIndex,
    minimumItemCount: allowSingleResult ? 1 : 2,
    countLabel: personReplacementImageResults.length + " 张图片",
    menuLabel: _0x832f52 + "替换图片",
    getItemLabel: (_0x350bd0, _0x35d89f) => "图片 " + (_0x35d89f + 1),
    getItemStatus: (_0x2a9f70, _0x22a38a) => _0x22a38a === personReplacementActiveImageResultIndex ? "当前使用" : "点击切换",
    renderMedia: (_0x2ca622, _0x2f357c) => {
      const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(_0x2ca622);
      if (personReplacementImageResultRef) {
        return "<img class=\"story-media-history-thumbnail story-clip-video-history-thumbnail\" src=\"" + escapeHtml(normalizeMediaUrl(personReplacementImageResultRef)) + "\" alt=\"" + escapeHtml(_0x832f52 + " · 图片 " + (_0x2f357c + 1)) + "\" loading=\"lazy\" draggable=\"false\">";
      } else {
        return "";
      }
    },
    getItemAttributes: (_0x1d8e4f, _0x32f569) => "data-story-action=\"select-replacement-image-result\" data-shot-id=\"" + escapeHtml(_0x28bb89?.id) + "\" data-replacement-image-result-index=\"" + _0x32f569 + "\"",
    renderItemAction: (_0x3be70b, _0x37de56) => "" + renderReplacementResultReferenceButton(_0x28bb89, _0x37de56) + (personReplacementImageResults.length > 1 ? renderWorkspaceCardDeleteControl({
      className: "story-media-history-delete",
      ariaLabel: "删除图片 " + (_0x37de56 + 1),
      actionAttributes: {
        "data-story-action": "delete-replacement-image-result",
        "data-shot-id": _0x28bb89?.id,
        "data-replacement-image-result-index": _0x37de56
      }
    }) : "")
  });
}
function renderReplacementVideoHistoryMenu(_0x2e3b09 = {}, _0x5155af = "镜头片段", {
  allowSingleResult = false
} = {}) {
  const personReplacementVideoResults = getPersonReplacementVideoResults(_0x2e3b09);
  const personReplacementActiveVideoResultIndex = getPersonReplacementActiveVideoResultIndex(_0x2e3b09, personReplacementVideoResults);
  return renderWorkspaceMediaHistoryMenu({
    title: _0x5155af,
    results: personReplacementVideoResults,
    activeIndex: personReplacementActiveVideoResultIndex,
    minimumItemCount: allowSingleResult ? 1 : 2,
    countLabel: personReplacementVideoResults.length + " 个视频",
    menuLabel: _0x5155af + "替换结果视频",
    getItemLabel: (_0x58cd9f, _0x46100f) => "视频 " + (_0x46100f + 1),
    getItemStatus: (_0x229bc2, _0x365752) => _0x365752 === personReplacementActiveVideoResultIndex ? "当前播放" : "点击切换",
    renderMedia: (_0x43e46b, _0x478511) => {
      const personReplacementVideoResultPosterRef = resolvePersonReplacementVideoResultPosterRef(_0x43e46b);
      if (personReplacementVideoResultPosterRef) {
        return "<img class=\"story-media-history-thumbnail story-clip-video-history-thumbnail\" src=\"" + escapeHtml(normalizeMediaUrl(personReplacementVideoResultPosterRef)) + "\" alt=\"" + escapeHtml(_0x5155af + " · 视频 " + (_0x478511 + 1)) + "\" loading=\"lazy\" draggable=\"false\">";
      }
      const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(_0x43e46b);
      if (personReplacementVideoResultRef) {
        return "<video class=\"story-media-history-thumbnail story-clip-video-history-thumbnail\" src=\"" + escapeHtml(normalizeMediaUrl(personReplacementVideoResultRef)) + "\" aria-label=\"" + escapeHtml(_0x5155af + " · 视频 " + (_0x478511 + 1)) + "\" muted playsinline preload=\"metadata\"></video>";
      } else {
        return "";
      }
    },
    getItemAttributes: (_0x261a98, _0x4988a5) => "data-story-action=\"select-replacement-video-result\" data-shot-id=\"" + escapeHtml(_0x2e3b09?.id) + "\" data-replacement-video-result-index=\"" + _0x4988a5 + "\"",
    renderItemAction: (_0x340d51, _0x16cb75) => "" + renderReplacementResultReferenceButton(_0x2e3b09, _0x16cb75, "video") + (personReplacementVideoResults.length > 1 ? renderWorkspaceCardDeleteControl({
      className: "story-media-history-delete",
      ariaLabel: "删除视频 " + (_0x16cb75 + 1),
      actionAttributes: {
        "data-story-action": "delete-replacement-video-result",
        "data-shot-id": _0x2e3b09?.id,
        "data-replacement-video-result-index": _0x16cb75
      }
    }) : "")
  });
}
function renderShotTimeline(_0x397bfe, {
  allowCutEditing = false,
  mode = "image",
  isBatchGenerating = false,
  batchGeneratingShotIds = [],
  batchCancelRequested = false
} = {}) {
  const _0x3899e4 = mode === "video";
  const _0x21a937 = Array.isArray(_0x397bfe.shots) ? _0x397bfe.shots : [];
  const _0x4408cd = _0x21a937.reduce((_0x534418, _0x509b8c) => _0x534418 + getPersonReplacementShotDurationSec(_0x509b8c), 0);
  const personReplacementShotCutDraft = createPersonReplacementShotCutDraft(_0x397bfe);
  const _0x34fdd0 = countEditablePersonReplacementShotCuts(personReplacementShotCutDraft);
  const hasSplittablePersonReplacementShotCut2 = _0x34fdd0 > 0 || hasSplittablePersonReplacementShotCut(personReplacementShotCutDraft);
  const selectedShotIds = _0x397bfe.workspace.selectedShotIds;
  const _0x120180 = _0x21a937.length > 0 && _0x21a937.every(_0x1cd228 => selectedShotIds.includes(_0x1cd228.id));
  const _0x28a7e2 = _0x3899e4 ? _0x21a937.filter(_0x1241a1 => isPersonReplacementVideoGenerationActive(resolvePersonReplacementVideoGenerationState(_0x397bfe.workspace, _0x1241a1.id))).map(_0x2732c => normalizeText(_0x2732c.id)) : _0x21a937.filter(_0x3d759d => resolvePersonReplacementImageGenerationState(_0x397bfe.workspace, _0x3d759d.id).status === "running").map(_0x33f43b => normalizeText(_0x33f43b.id));
  const _0xa626f2 = [...new Set([...(Array.isArray(batchGeneratingShotIds) ? batchGeneratingShotIds : []), ..._0x28a7e2].map(normalizeText).filter(Boolean))];
  const _0x28f381 = {
    data: {
      assets: [],
      project: {}
    },
    assetFilter: "scene",
    selectedAssetId: _0x397bfe.workspace.selectedShotId,
    selectedAssetIds: selectedShotIds,
    assetSelectionMode: _0x397bfe.workspace.shotSelectionMode,
    assetAppearanceIndexes: {},
    generatingAppearanceKeys: _0xa626f2.map(_0x78b86e => _0x78b86e + ":keyframe"),
    isBatchGenerating: isBatchGenerating,
    batchGenerationActionLabel: _0x3899e4 ? "批量生成视频" : "批量生成替换图",
    batchCancelAction: "cancel-shot-batch-generation",
    batchCancelRequested: batchCancelRequested,
    batchGeneratingAssetIds: isBatchGenerating ? _0xa626f2 : [],
    allowDeleteAssetCard: false,
    allowAssetRename: false,
    hideAssetRoleTag: true,
    hideAssetNameTooltip: true
  };
  const _0x529b8b = _0x397bfe.workspace.shotSelectionMode ? "<button type=\"button\" class=\"story-secondary-button\" data-story-action=\"toggle-all-shots\" aria-pressed=\"" + _0x120180 + "\">" + (_0x120180 ? "取消全选" : "全选") + "</button><button type=\"button\" class=\"story-secondary-button\" data-story-action=\"cancel-shot-selection\">取消</button>" + renderPersonReplacementBatchGenerationControl(_0x28f381) : (allowCutEditing ? "<button type=\"button\" class=\"story-secondary-button person-replacement-shot-split-trigger is-icon-only\" data-person-replacement-action=\"edit-shot-cuts\" data-tooltip=\"剪辑全部切口\" aria-label=\"剪辑全部切口\" " + (hasSplittablePersonReplacementShotCut2 ? "" : "disabled") + ">" + VIDEO_CLIP_ICON_SVG + "</button>" : "") + "<button type=\"button\" class=\"story-secondary-button workspace-selection-trigger\" data-story-action=\"toggle-shot-selection\" " + (_0x21a937.length ? "" : "disabled") + ">多选</button>";
  const _0x37b699 = _0x21a937.map((_0x46107d, _0x503b2d) => {
    const _0x2d39ef = "片段" + String(_0x503b2d + 1).padStart(2, "0");
    const personReplacementImageResults = getPersonReplacementImageResults(_0x46107d);
    const personReplacementActiveImageResultIndex = getPersonReplacementActiveImageResultIndex(_0x46107d, personReplacementImageResults);
    const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(personReplacementImageResults[personReplacementActiveImageResultIndex]);
    const _0x5e10e1 = _0x3899e4 ? getPersonReplacementVideoResults(_0x46107d) : [];
    const _0x577afc = _0x3899e4 ? getPersonReplacementActiveVideoResultIndex(_0x46107d, _0x5e10e1) : 0;
    const _0x392da1 = _0x5e10e1[_0x577afc] || null;
    const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(_0x392da1) || normalizeText(_0x46107d.resultVideoRef);
    const personReplacementVideoResultPosterRef = resolvePersonReplacementVideoResultPosterRef(_0x392da1);
    const mediaUrl = normalizeMediaUrl(_0x3899e4 ? personReplacementVideoResultPosterRef || _0x46107d.keyframeRef : personReplacementImageResultRef || _0x46107d.keyframeRef);
    const _0x4bfcad = _0x3899e4 ? renderShotTimelineVideoMedia({
      shot: _0x46107d,
      title: _0x2d39ef,
      resultRef: personReplacementVideoResultRef,
      resultPosterRef: personReplacementVideoResultPosterRef
    }) : "";
    const _0x13b975 = formatClock(_0x46107d.startTimeSec) + "–" + formatClock(_0x46107d.endTimeSec);
    const _0x4ef988 = _0x3899e4 ? personReplacementVideoResultRef : _0x46107d.replacementImageRef;
    const _0x151315 = _0x4ef988 ? _0x13b975 + " · 已生成" : _0x13b975;
    const _0x390b59 = (_0x3899e4 ? _0x5e10e1 : personReplacementImageResults).length;
    const _0x3683f0 = _0x3899e4 ? "data-person-replacement-video-history=\"" + (_0x5e10e1.length > 1) + "\"" : "data-person-replacement-image-history=\"" + (personReplacementImageResults.length > 1) + "\"";
    const _0x1dcf30 = !_0x397bfe.workspace.shotSelectionMode && (_0x3899e4 ? _0x5e10e1 : personReplacementImageResults).length === 1 ? renderReplacementResultReferenceButton(_0x46107d, 0, _0x3899e4 ? "video" : "image") : "";
    const _0x24ed26 = _0x390b59 > 1 ? "<button type=\"button\" class=\"person-replacement-shot-result-count\" data-person-replacement-result-history-toggle data-shot-id=\"" + escapeHtml(_0x46107d.id) + "\" data-result-count=\"" + _0x390b59 + "\" aria-expanded=\"false\" aria-label=\"展开" + _0x390b59 + " 个结果\" title=\"查看 " + _0x390b59 + " 个生成结果\"" + (_0x397bfe.workspace.shotSelectionMode ? " disabled" : "") + ">" + renderWorkspaceActionIcon("results") + "<span>" + _0x390b59 + "</span></button>" : "";
    return renderPersonReplacementAssetCard(_0x28f381, {
      id: _0x46107d.id,
      kind: "scene",
      name: _0x2d39ef,
      description: "",
      imageUrl: mediaUrl,
      appearances: [{
        id: "keyframe",
        name: _0x3899e4 && personReplacementVideoResultRef ? "替换结果视频" : "检测帧",
        imageUrl: mediaUrl
      }]
    }, {
      statusText: _0x151315,
      cardMediaHtml: _0x4bfcad,
      cardClassName: "person-replacement-shot-card",
      cardAttributes: "data-person-replacement-shot-card=\"true\" data-shot-id=\"" + escapeHtml(_0x46107d.id) + "\" " + _0x3683f0 + " aria-current=\"" + (_0x46107d.id === _0x397bfe.workspace.selectedShotId ? "true" : "false") + "\" aria-label=\"" + escapeHtml(_0x2d39ef + "，" + formatClock(_0x46107d.startTimeSec) + " 到 " + formatClock(_0x46107d.endTimeSec) + (_0x4ef988 ? _0x3899e4 ? "，替换视频已生成" : "，替换图已生成" : "")) + "\"",
      shellClassName: [_0x1dcf30 || _0x24ed26 ? "person-replacement-shot-card-shell" : "", _0x1dcf30 ? "has-reference-control" : "", _0x24ed26 ? "has-result-count-control" : ""].filter(Boolean).join(" "),
      accessoryHtml: _0x1dcf30 + _0x24ed26,
      preserveShell: true
    });
  }).join("");
  const _0x417ab1 = _0x397bfe.workspace.shotSelectionMode ? "已选择 " + selectedShotIds.length + " 项" : "";
  const _0x12e11e = _0x417ab1 ? "<small>" + _0x417ab1 + "</small>" : "";
  const _0x3594e2 = "data-story-marquee-surface=\"shots\" tabindex=\"0\"";
  return "<section class=\"person-replacement-shot-timeline\" aria-label=\"镜头片段网格\">\n    <section class=\"person-replacement-result-history-panel\" data-person-replacement-result-history-menu aria-label=\"片段生成结果\" aria-hidden=\"true\" hidden></section>\n    <header class=\"person-replacement-shot-timeline-header\"><div><strong>镜头片段</strong><span>" + _0x21a937.length + " 个片段 · " + formatClock(_0x4408cd) + "</span></div><div class=\"person-replacement-shot-timeline-actions\">" + _0x12e11e + _0x529b8b + "</div></header>\n    <div class=\"person-replacement-shot-timeline-scroll\" data-person-replacement-shot-timeline-scroll " + _0x3594e2 + ">\n      <div class=\"person-replacement-shot-grid story-asset-grid\">" + (_0x37b699 || "<div class=\"person-replacement-shot-timeline-empty-state\">镜头切分完成后会显示在这里</div>") + "</div>\n    </div>\n  </section>";
}
function renderShotCutEditor(_0x39eab9, _0x416c38 = [], {
  submitting = false,
  keyframeCapturing = false,
  smartDetecting = false,
  playheadSec = 0,
  previewShotId = "",
  timelineZoom = 1,
  soundEnabled = false,
  canUndo = false,
  selectedShotIds = []
} = {}, _0x33b919 = () => "") {
  const map = new Map((_0x39eab9.shots || []).map(_0x4c24b9 => [_0x4c24b9.id, _0x4c24b9]));
  const personReplacementShotCutTotalDuration = getPersonReplacementShotCutTotalDuration(_0x416c38);
  const personReplacementShotCutDisplayDuration = getPersonReplacementShotCutDisplayDuration(_0x416c38);
  const _0x14c23c = countEditablePersonReplacementShotCuts(_0x416c38);
  const hasPersonReplacementShotCutUpdateChanges2 = hasPersonReplacementShotCutUpdateChanges(_0x39eab9.shots, _0x416c38);
  const shotCutSubmissionUi = resolveShotCutSubmissionUi(submitting, smartDetecting);
  const {
    reversePending: reversePending,
    cutSubmitting: cutSubmitting,
    editorBusy: editorBusy
  } = shotCutSubmissionUi;
  const _0x13925d = editorBusy || keyframeCapturing;
  const _0x40b89d = editorBusy ? renderWorkspaceAssetLoadingOverlay({
    title: shotCutSubmissionUi.loadingTitle,
    description: shotCutSubmissionUi.loadingDescription
  }) : "";
  const mediaClipTimelineTrackWidthPx = getMediaClipTimelineTrackWidthPx({
    durationSec: personReplacementShotCutTotalDuration,
    viewportWidthPx: PERSON_REPLACEMENT_CUT_BASE_VIEWPORT_WIDTH_PX,
    zoom: timelineZoom
  });
  const _0x5a5eca = clamp(playheadSec, 0, personReplacementShotCutTotalDuration, 0);
  const personReplacementShotCutPositionAtTimelineSec = getPersonReplacementShotCutPositionAtTimelineSec(_0x416c38, _0x5a5eca);
  const _0x530559 = _0x416c38[personReplacementShotCutPositionAtTimelineSec.shotIndex] || null;
  const set = new Set((Array.isArray(selectedShotIds) ? selectedShotIds : []).map(normalizeText).filter(Boolean));
  const _0x465de0 = set.size === 2;
  const canMergePersonReplacementShotCutRanges2 = _0x465de0 && canMergePersonReplacementShotCutRanges(_0x416c38, [...set]);
  const _0x26ba96 = Boolean(_0x530559 && canSplitPersonReplacementShotCutRange(_0x530559, personReplacementShotCutPositionAtTimelineSec.sourceTimeSec - (Number(_0x530559.startSec) || 0)));
  const _0x4d4448 = renderPersonReplacementShotCutRulerTicks(personReplacementShotCutTotalDuration, mediaClipTimelineTrackWidthPx, personReplacementShotCutDisplayDuration, getPersonReplacementShotCutRulerFrameRate(_0x416c38));
  let _0x35fa66 = 0;
  const _0x202e1c = [];
  const _0x265f9c = [];
  const _0x4cb654 = _0x416c38.map((_0x5921a8, _0x58a18d) => {
    const _0x2dba22 = map.get(_0x5921a8.shotId) || map.get(_0x5921a8.originShotId) || {};
    const _0x4f6634 = Math.max(PERSON_REPLACEMENT_CUT_MIN_SEC, _0x5921a8.durationSec);
    const _0x551f2d = _0x35fa66;
    _0x35fa66 += _0x4f6634;
    const mediaClipTimelineRangeRect = getMediaClipTimelineRangeRect({
      startSec: _0x551f2d,
      endSec: _0x35fa66,
      durationSec: personReplacementShotCutTotalDuration,
      trackWidthPx: mediaClipTimelineTrackWidthPx,
      minWidthPct: 0
    });
    const _0x3f2648 = "片段" + String(_0x58a18d + 1).padStart(2, "0");
    _0x202e1c.push("<span class=\"person-replacement-shot-cut-segment-label\" data-person-replacement-cut-segment-label=\"" + _0x58a18d + "\" style=\"left:" + mediaClipTimelineRangeRect.leftPct.toFixed(5) + "%;width:" + mediaClipTimelineRangeRect.widthPct.toFixed(5) + "%\" aria-hidden=\"true\">" + _0x3f2648 + "</span>");
    if (_0x5921a8.keyframeManuallySelected === true && normalizeText(_0x5921a8.keyframeRef)) {
      const personReplacementShotCutTimelineSec = getPersonReplacementShotCutTimelineSec(_0x416c38, _0x5921a8.shotId, _0x5921a8.keyframeTimeSec);
      const _0x2b3edc = clamp(personReplacementShotCutTimelineSec / personReplacementShotCutDisplayDuration * 100, 0, 100, 0);
      const _0x25dc68 = _0x2b3edc < 5 ? " is-start" : _0x2b3edc > 95 ? " is-end" : "";
      const _0x53342d = _0x3f2648 + " 关键帧";
      _0x265f9c.push("<div class=\"person-replacement-shot-cut-keyframe-marker" + _0x25dc68 + "\" data-person-replacement-keyframe-marker=\"" + _0x58a18d + "\" style=\"left:" + _0x2b3edc.toFixed(5) + "%\" role=\"note\" aria-label=\"" + _0x53342d + "\"><span aria-hidden=\"true\">" + _0x53342d + "</span></div>");
    }
    const _0x1ee9c7 = _0x58a18d > 0 && _0x416c38[_0x58a18d - 1]?.sourceId !== _0x5921a8.sourceId;
    const _0x407c76 = normalizeText(previewShotId) === normalizeText(_0x5921a8.shotId);
    const _0x110611 = set.has(normalizeText(_0x5921a8.shotId));
    const _0x1f95a5 = _0x416c38[_0x58a18d - 1];
    const _0x3a46c = _0x416c38[_0x58a18d + 1];
    const _0x33aa83 = Boolean(_0x1f95a5 && _0x1f95a5.sourceId && _0x1f95a5.sourceId === _0x5921a8.sourceId);
    const _0x11ba51 = Boolean(_0x3a46c && _0x3a46c.sourceId && _0x3a46c.sourceId === _0x5921a8.sourceId);
    const _0x4ed21a = _0x33aa83 ? "<button type=\"button\" class=\"person-replacement-shot-cut-boundary media-clip-trim media-clip-trim-left\" data-person-replacement-cut-boundary-index=\"" + _0x58a18d + "\" data-person-replacement-cut-boundary-side=\"left\" role=\"slider\" aria-label=\"调整片段 " + (_0x58a18d + 1) + " 的左切口\" aria-valuemin=\"" + (_0x1f95a5.startSec + getPersonReplacementShotCutFrameSec(_0x1f95a5, _0x5921a8)).toFixed(4) + "\" aria-valuemax=\"" + (_0x5921a8.endSec - getPersonReplacementShotCutFrameSec(_0x1f95a5, _0x5921a8)).toFixed(4) + "\" aria-valuenow=\"" + _0x5921a8.startSec.toFixed(4) + "\"><span class=\"media-clip-trim-visual\" aria-hidden=\"true\"></span></button>" : "";
    const _0x54df8e = _0x11ba51 ? "<button type=\"button\" class=\"person-replacement-shot-cut-boundary media-clip-trim media-clip-trim-right\" data-person-replacement-cut-boundary-index=\"" + (_0x58a18d + 1) + "\" data-person-replacement-cut-boundary-side=\"right\" role=\"slider\" aria-label=\"调整片段 " + (_0x58a18d + 1) + " 的右切口\" aria-valuemin=\"" + (_0x5921a8.startSec + getPersonReplacementShotCutFrameSec(_0x5921a8, _0x3a46c)).toFixed(4) + "\" aria-valuemax=\"" + (_0x3a46c.endSec - getPersonReplacementShotCutFrameSec(_0x5921a8, _0x3a46c)).toFixed(4) + "\" aria-valuenow=\"" + _0x5921a8.endSec.toFixed(4) + "\"><span class=\"media-clip-trim-visual\" aria-hidden=\"true\"></span></button>" : "";
    return "<div class=\"person-replacement-shot-cut-segment media-clip-segment media-clip-material-strip media-clip-segment-video " + (_0x407c76 ? "is-previewing" : "") + " " + (_0x110611 ? "is-merge-selected" : "") + " " + (_0x1ee9c7 ? "is-source-start" : "") + " " + (_0x5921a8.isReversed === true ? "is-reversed" : "") + "\" style=\"left:" + mediaClipTimelineRangeRect.leftPct.toFixed(5) + "%;width:" + mediaClipTimelineRangeRect.widthPct.toFixed(5) + "%\" data-person-replacement-action=\"preview-shot-cut\" data-person-replacement-shot-cut-selectable data-story-marquee-item data-story-marquee-id=\"" + escapeHtml(_0x5921a8.shotId) + "\" data-person-replacement-cut-shot-index=\"" + _0x58a18d + "\" data-clip-index=\"" + _0x58a18d + "\" data-media-kind=\"video\" data-shot-id=\"" + escapeHtml(_0x5921a8.shotId) + "\" " + (_0x407c76 ? "data-selected-clip=\"true\"" : "") + " " + (_0x110611 ? "data-person-replacement-cut-merge-selected=\"true\"" : "") + " " + (_0x5921a8.isReversed === true ? "data-person-replacement-cut-reversed=\"true\"" : "") + " role=\"button\" tabindex=\"0\" aria-pressed=\"" + _0x407c76 + "\" aria-label=\"" + escapeHtml((_0x2dba22.title || "片段 " + (_0x58a18d + 1)) + "，" + formatClock(_0x5921a8.startSec) + " 到 " + formatClock(_0x5921a8.endSec) + (_0x5921a8.isReversed === true ? "，已设为倒放" : "") + (_0x110611 ? "，已框选" : "")) + "\">\n      " + renderPersonReplacementShotCutFilmstrip(_0x2dba22, mediaClipTimelineTrackWidthPx, _0x5921a8.keyframeRef) + "\n      <div class=\"media-clip-material-selection v2-video-clipselection person-replacement-shot-cut-selection\" style=\"left:0%;width:100%\" aria-hidden=\"true\"><div class=\"media-clip-material-label v2-video-cliplabel\" data-person-replacement-cut-duration=\"" + _0x58a18d + "\">" + formatDurationLabel(_0x4f6634) + "</div></div>\n      " + (_0x5921a8.isReversed === true ? "<span class=\"person-replacement-shot-cut-reverse-badge\" aria-hidden=\"true\">倒放</span>" : "") + "\n      " + _0x4ed21a + _0x54df8e + "\n    </div>";
  }).join("");
  const mediaClipReverseControlState = resolveMediaClipReverseControlState({
    isReversed: _0x530559?.isReversed === true,
    pending: reversePending
  });
  const isReversed = mediaClipReverseControlState.isReversed;
  return "<section class=\"person-replacement-shot-cut-editor\" data-person-replacement-shot-cut-editor tabindex=\"-1\" aria-label=\"调整全部镜头切口\" aria-busy=\"" + editorBusy + "\">\n    <header class=\"person-replacement-shot-timeline-header\">\n      <div><strong>调整全部切口</strong><span>" + _0x416c38.length + " 个片段 · " + _0x14c23c + " 个可调切口</span><span class=\"person-replacement-shot-cut-clock\"><output data-person-replacement-shot-cut-current-time>" + formatPreciseClock(_0x5a5eca) + "</output> / " + formatPreciseClock(personReplacementShotCutTotalDuration) + "</span></div>\n      <div class=\"person-replacement-shot-cut-actions\">\n        <button type=\"button\" class=\"person-replacement-shot-cut-action person-replacement-shot-cut-sound is-icon-only " + (soundEnabled ? "is-sound-enabled" : "") + "\" data-person-replacement-action=\"toggle-shot-cut-sound\" data-tooltip=\"" + (soundEnabled ? "关闭声音" : "打开声音") + "\" aria-label=\"" + (soundEnabled ? "关闭声音" : "打开声音") + "\" aria-pressed=\"" + soundEnabled + "\" " + (editorBusy ? "disabled" : "") + ">" + _0x33b919(soundEnabled ? "soundOn" : "soundOff") + "</button>\n        <button type=\"button\" class=\"person-replacement-shot-cut-action is-icon-only\" data-person-replacement-action=\"undo-shot-cut\" aria-keyshortcuts=\"Control+Z Meta+Z\" data-tooltip=\"撤回\" aria-label=\"撤回\" " + (_0x13925d || !canUndo ? "disabled" : "") + ">" + _0x33b919("undo") + "</button>\n        <button type=\"button\" class=\"person-replacement-shot-cut-action is-icon-only\" data-person-replacement-action=\"reset-shot-cuts\" data-tooltip=\"重置\" aria-label=\"重置\" " + (_0x13925d ? "disabled" : "") + ">" + _0x33b919("reset") + "</button>\n        <button type=\"button\" class=\"person-replacement-shot-cut-action person-replacement-shot-cut-cancel is-icon-only\" data-person-replacement-action=\"cancel-shot-cuts\" data-tooltip=\"取消\" aria-label=\"取消\" " + (_0x13925d ? "disabled" : "") + ">" + _0x33b919("close") + "</button>\n        <button type=\"button\" class=\"person-replacement-shot-cut-action is-primary is-icon-only " + (cutSubmitting ? "is-loading" : "") + "\" data-person-replacement-action=\"confirm-shot-cuts\" data-tooltip=\"" + (cutSubmitting ? "正在应用切口" : "应用切口") + "\" aria-label=\"" + (cutSubmitting ? "正在应用切口" : "应用切口") + "\" aria-busy=\"" + cutSubmitting + "\" " + (_0x13925d || !hasPersonReplacementShotCutUpdateChanges2 ? "disabled" : "") + ">" + renderWorkspaceConfirmIcon() + "</button>\n      </div>\n    </header>\n    <div class=\"person-replacement-shot-cut-shell media-clip-compact is-editing" + (editorBusy ? " img-preview-loading" : "") + "\" aria-busy=\"" + editorBusy + "\">\n      <div class=\"media-clip-compact-body\">\n        <div class=\"person-replacement-shot-cut-scroll media-clip-timeline-scroll\" data-person-replacement-shot-timeline-scroll data-story-marquee-surface=\"shot-cuts\" tabindex=\"0\">\n          <div class=\"person-replacement-shot-cut-timeline media-clip-compact-timeline is-editing\" data-person-replacement-shot-cut-timeline style=\"--media-clip-track-content-width:" + mediaClipTimelineTrackWidthPx + "px;--media-clip-timeline-content-width:" + mediaClipTimelineTrackWidthPx + "px;--media-clip-track-axis-width:0px;--cut-total-duration:" + personReplacementShotCutTotalDuration.toFixed(5) + "\">\n            <div class=\"media-clip-ruler person-replacement-shot-cut-ruler\" aria-hidden=\"true\">" + _0x4d4448 + "</div>\n            <div class=\"media-clip-timeline-lane\">\n              <div class=\"media-clip-timeline-tracks\">\n                <div class=\"person-replacement-shot-cut-track media-clip-track media-clip-track-video is-active\" data-person-replacement-shot-cut-track>" + (_0x4cb654 || "<div class=\"person-replacement-shot-timeline-empty-state\">暂无可调整的镜头切口</div>") + "</div>\n              </div>\n            </div>\n            <div class=\"person-replacement-shot-cut-annotations\">" + _0x202e1c.join("") + _0x265f9c.join("") + "</div>\n            <div class=\"media-clip-timeline-cursors person-replacement-shot-cut-cursors\" aria-hidden=\"true\">\n              <div class=\"media-clip-playhead media-clip-timeline-cursor media-clip-timeline-cursor-fixed person-replacement-shot-cut-playhead\" data-person-replacement-shot-cut-playhead style=\"left:" + (_0x5a5eca / personReplacementShotCutDisplayDuration * 100).toFixed(4) + "%\"></div>\n              <div class=\"media-clip-hover-playhead media-clip-timeline-cursor media-clip-timeline-cursor-hover person-replacement-shot-cut-hover-playhead\" data-person-replacement-shot-cut-hover-playhead hidden></div>\n            </div>\n          </div>\n        </div>\n      </div>\n      " + _0x40b89d + "\n    </div>\n    <div class=\"person-replacement-shot-cut-primary-actions\" aria-label=\"片段编辑工具\">\n      <button type=\"button\" class=\"person-replacement-shot-cut-action is-icon-only " + (keyframeCapturing ? "is-loading" : "") + "\" data-person-replacement-action=\"capture-shot-keyframe\" data-tooltip=\"" + (keyframeCapturing ? "正在获取关键帧" : "获取关键帧") + "\" aria-label=\"" + (keyframeCapturing ? "正在获取关键帧" : "获取关键帧") + "\" aria-busy=\"" + keyframeCapturing + "\" " + (editorBusy || keyframeCapturing || personReplacementShotCutPositionAtTimelineSec.shotIndex < 0 ? "disabled" : "") + ">" + renderWorkspaceKeyframeIcon() + "</button>\n      <button type=\"button\" class=\"person-replacement-shot-cut-action person-replacement-shot-cut-split is-icon-only\" data-person-replacement-action=\"split-shot-cut\" aria-keyshortcuts=\"C\" data-tooltip=\"裁剪（C）\" aria-label=\"裁剪（C）\" " + (_0x13925d || !_0x26ba96 ? "disabled" : "") + ">" + VIDEO_CLIP_ICON_SVG + "</button>\n      <button type=\"button\" class=\"person-replacement-shot-cut-action person-replacement-shot-cut-reverse is-icon-only " + (reversePending ? "is-loading" : isReversed ? "is-active" : "") + "\" data-person-replacement-action=\"toggle-shot-cut-reverse\" data-tooltip=\"" + mediaClipReverseControlState.label + "\" aria-label=\"" + mediaClipReverseControlState.label + "\" aria-busy=\"" + mediaClipReverseControlState.ariaBusy + "\" aria-pressed=\"" + mediaClipReverseControlState.ariaPressed + "\" " + (_0x13925d || personReplacementShotCutPositionAtTimelineSec.shotIndex < 0 ? "disabled" : "") + ">" + _0x33b919("reverse") + "</button>\n      " + (_0x465de0 ? "<button type=\"button\" class=\"person-replacement-shot-cut-action person-replacement-shot-cut-merge is-icon-only\" data-person-replacement-action=\"merge-shot-cuts\" data-tooltip=\"合并片段\" aria-label=\"合并片段\" " + (_0x13925d || !canMergePersonReplacementShotCutRanges2 ? "disabled" : "") + ">" + _0x33b919("merge") + "</button>" : "") + "\n    </div>\n    <div class=\"person-replacement-shot-cut-helper-row\" aria-label=\"时间轴操作提示\">\n      <div class=\"person-replacement-shot-cut-helper-left\">\n        <span class=\"person-replacement-shot-cut-helper-msg\" style=\"--person-replacement-shot-cut-helper-index:0\"><kbd>Space</kbd><span>播放 / 暂停</span></span>\n        <span class=\"person-replacement-shot-cut-helper-msg\" style=\"--person-replacement-shot-cut-helper-index:1\"><kbd>← →</kbd><span>逐帧移动播放头</span></span>\n        <span class=\"person-replacement-shot-cut-helper-msg\" style=\"--person-replacement-shot-cut-helper-index:2\"><kbd>C</kbd><span>在播放头处增加切口</span></span>\n        <span class=\"person-replacement-shot-cut-helper-msg\" style=\"--person-replacement-shot-cut-helper-index:3\"><kbd>Ctrl / ⌘ Z</kbd><span>撤回上一步裁剪操作</span></span>\n        <span class=\"person-replacement-shot-cut-helper-msg\" style=\"--person-replacement-shot-cut-helper-index:4\"><kbd>Ctrl / ⌘ + −</kbd><span>缩放时间轴</span></span>\n        <span class=\"person-replacement-shot-cut-helper-msg\" style=\"--person-replacement-shot-cut-helper-index:5\"><kbd>拖动切口</kbd><span>左右片段同步伸缩</span></span>\n      </div>\n    </div>\n  </section>";
}
function renderShotTimelineStage(_0x35000a, {
  cutEditorOpen = false,
  cutEditorOpening = false,
  cutEditorMotion = "",
  cutEditorDraft = [],
  cutEditorSubmitting = false,
  cutEditorKeyframeCapturing = false,
  cutEditorSmartDetecting = false,
  cutEditorPlayheadSec = 0,
  cutEditorPreviewShotId = "",
  cutEditorTimelineZoom = 1,
  cutEditorSoundEnabled = false,
  cutEditorSelectedShotIds = [],
  cutEditorCanUndo = false,
  allowCutEditing = false,
  timelineMode = "image",
  shotBatchGenerationActive = false,
  shotBatchGeneratingShotIds = [],
  shotBatchCancelRequested = false
} = {}, _0x57f3c4 = () => "") {
  const _0x702482 = cutEditorOpen && cutEditorMotion !== "to-timeline";
  const _0x337617 = cutEditorMotion === "to-editor" ? "is-flipping-to-editor" : cutEditorMotion === "to-timeline" ? "is-flipping-to-timeline" : "";
  const _0x5ca3ae = Boolean(_0x337617);
  const _0x1fb54d = cutEditorOpening ? " is-cut-editor-loading img-preview-loading" : "";
  const _0x206708 = _0x702482 || cutEditorOpening;
  return "<div class=\"person-replacement-shot-timeline-stage " + (_0x702482 ? "is-editor" : "is-timeline") + " " + (_0x5ca3ae ? "is-animating" : "is-settled") + _0x1fb54d + "\" data-person-replacement-shot-timeline-stage aria-busy=\"" + cutEditorOpening + "\"" + (cutEditorOpening ? " aria-label=\"视频加载中，正在准备裁剪预览\"" : "") + ">\n    <div class=\"person-replacement-shot-timeline-cube " + _0x337617 + "\">\n      <div class=\"person-replacement-shot-timeline-face person-replacement-shot-timeline-face--timeline\" aria-hidden=\"" + _0x702482 + "\" " + (_0x206708 ? "inert" : "") + ">" + renderShotTimeline(_0x35000a, {
    allowCutEditing: allowCutEditing,
    mode: timelineMode,
    isBatchGenerating: shotBatchGenerationActive,
    batchGeneratingShotIds: shotBatchGeneratingShotIds,
    batchCancelRequested: shotBatchCancelRequested
  }) + "</div>\n      <div class=\"person-replacement-shot-timeline-face person-replacement-shot-timeline-face--editor\" aria-hidden=\"" + !_0x702482 + "\" " + (_0x702482 ? "" : "inert") + ">" + renderShotCutEditor(_0x35000a, cutEditorDraft, {
    submitting: cutEditorSubmitting,
    keyframeCapturing: cutEditorKeyframeCapturing,
    smartDetecting: cutEditorSmartDetecting,
    playheadSec: cutEditorPlayheadSec,
    previewShotId: cutEditorPreviewShotId,
    timelineZoom: cutEditorTimelineZoom,
    soundEnabled: cutEditorSoundEnabled,
    selectedShotIds: cutEditorSelectedShotIds,
    canUndo: cutEditorCanUndo
  }, _0x57f3c4) + "</div>\n    </div>\n    " + (cutEditorOpening ? renderWorkspaceAssetLoadingOverlay({
    title: "视频加载中",
    description: "正在准备裁剪预览，加载完成后会自动进入。"
  }) : "") + "\n  </div>";
}
export function createPersonReplacementShotTimelinePresentation({
  renderIcon = () => ""
} = {}) {
  const _0x353c80 = typeof renderIcon === "function" ? renderIcon : () => "";
  return Object.freeze({
    renderHistoryMenu({
      kind = "image",
      shot = {},
      title = "镜头片段",
      allowSingleResult = false
    } = {}) {
      const _0x1336bb = {
        allowSingleResult: allowSingleResult
      };
      if (kind === "video") {
        return renderReplacementVideoHistoryMenu(shot, title, _0x1336bb);
      } else {
        return renderReplacementImageHistoryMenu(shot, title, _0x1336bb);
      }
    },
    renderTimeline: renderShotTimeline,
    renderStage(_0x4a299b, _0x19aa70 = {}) {
      return renderShotTimelineStage(_0x4a299b, _0x19aa70, _0x353c80);
    }
  });
}
