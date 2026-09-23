import { renderRequestDebugButton } from "../debugRequestWindow.js";
import { PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID, getPersonReplacementActiveImageResultIndex, getPersonReplacementImageResults, getPersonReplacementVideoResults, resolvePersonReplacementImageResultRef, resolvePersonReplacementImageSourceRef, resolvePersonReplacementTargetCharacterId } from "./personReplacementProject.js";
import { resolvePersonReplacementImageGenerationState } from "./personReplacementImageGeneration.js";
import { buildPersonReplacementPromptPackage } from "./personReplacementPromptCompiler.js";
import { getPersonReplacementBoxedPeople, resolvePersonReplacementDetectionLabel } from "./personReplacementSourceIdentity.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { renderAIGenImageModelSelectorMarkup } from "../../components/aigenImage/modelSelector.js";
import { renderWorkspaceAssetLoadingOverlay } from "../workspaceAssetPresentation.js";
import { renderPersonReplacementPreviewArrow } from "./personReplacementAssetPresentation.js";
import { renderWorkspaceImageDownloadButton } from "../workspaceImageDownload.js";
import { renderWorkspaceUploadIcon } from "../workspaceActionIcons.js";
import { normalizePersonReplacementLayout } from "./personReplacementProjectSession.js";
import { renderPersonReplacementPromptHtml } from "./personReplacementPromptMentions.js";
import { resolvePersonReplacementSourcePlaybackRef } from "./personReplacementSourcePlayback.js";
import { renderPersonReplacementPromptModeControl, isPersonReplacementManualPromptMode, PERSON_REPLACEMENT_MANUAL_ENHANCEMENT_TOOLTIP } from "./personReplacementPromptControls.js";
import { buildPersonReplacementImageGate } from "./personReplacementImageGate.js";
function normalizeText(_0x186a10) {
  return String(_0x186a10 ?? "").trim();
}
export function syncPersonReplacementImageStageFrame(element_36b134) {
  const _0x20984f = Math.max(0, Number(element_36b134?.naturalWidth) || 0);
  const _0x2e760e = Math.max(0, Number(element_36b134?.naturalHeight) || 0);
  const _0x1e9aac = element_36b134?.closest?.("[data-person-replacement-keyframe-stage]");
  if (!(_0x20984f > 0) || !(_0x2e760e > 0) || !_0x1e9aac?.style) {
    return false;
  }
  _0x1e9aac.style.setProperty("--frame-aspect", _0x20984f + " / " + _0x2e760e);
  _0x1e9aac.style.setProperty("--frame-width", String(_0x20984f));
  _0x1e9aac.style.setProperty("--frame-height", String(_0x2e760e));
  element_36b134.setAttribute?.("width", String(_0x20984f));
  element_36b134.setAttribute?.("height", String(_0x2e760e));
  const parentElement = _0x1e9aac.parentElement;
  const _0x533ba9 = parentElement?.getBoundingClientRect?.();
  const _0x273176 = Math.max(0, Number(parentElement?.clientWidth) || Number(_0x533ba9?.width) || 0);
  const _0x49a094 = Math.max(0, Number(parentElement?.clientHeight) || Number(_0x533ba9?.height) || 0);
  if (_0x273176 > 0 && _0x49a094 > 0) {
    const _0x548ec9 = _0x20984f / _0x2e760e;
    const _0x1ea93f = _0x273176 / _0x49a094;
    const _0x1f6805 = _0x1ea93f > _0x548ec9 ? _0x49a094 * _0x548ec9 : _0x273176;
    const _0x2e1d3d = _0x1ea93f > _0x548ec9 ? _0x49a094 : _0x273176 / _0x548ec9;
    _0x1e9aac.style.setProperty("width", _0x1f6805 + "px");
    _0x1e9aac.style.setProperty("height", _0x2e1d3d + "px");
  }
  return true;
}
function resolveSelectedShot(_0x387d62 = {}) {
  const _0xf7354a = Array.isArray(_0x387d62?.shots) ? _0x387d62.shots : [];
  const text = normalizeText(_0x387d62?.workspace?.selectedShotId);
  return _0xf7354a.find(_0x3d4156 => normalizeText(_0x3d4156?.id) === text) || _0xf7354a[0] || null;
}
function buildIdentityPresentation({
  project = {},
  shot = {},
  boxedPeople = [],
  duplicateRoleLabels = [],
  mappedPersonIds = []
} = {}) {
  const set = new Set(duplicateRoleLabels);
  const set2 = new Set(mappedPersonIds);
  const text = normalizeText(shot?.id);
  return boxedPeople.map((_0x1e217e, _0x578aae) => {
    const personReplacementDetectionLabel = resolvePersonReplacementDetectionLabel(_0x1e217e, _0x578aae, project, text);
    const personReplacementTargetCharacterId = resolvePersonReplacementTargetCharacterId(project, _0x1e217e);
    const _0x594a71 = set2.has(normalizeText(_0x1e217e?.id));
    const _0x311cc4 = set.has(personReplacementDetectionLabel);
    return {
      person: _0x1e217e,
      personId: normalizeText(_0x1e217e?.id),
      sourceCharacterId: normalizeText(_0x1e217e?.sourceCharacterId),
      targetCharacterId: personReplacementTargetCharacterId,
      label: personReplacementDetectionLabel,
      mapped: _0x594a71,
      duplicateRole: _0x311cc4,
      eligible: _0x594a71 && !_0x311cc4
    };
  });
}
function hasProjectDerivedArtifacts(_0x4e3eca = {}) {
  const output = _0x4e3eca?.output || {};
  return Boolean(normalizeText(_0x4e3eca?.audio?.originalAudioRef) || normalizeText(output.originalMasterRef) || normalizeText(output.visualMasterRef) || normalizeText(output.finalVideoRef) || normalizeText(output.finalAudioTrack) || normalizeText(output.composeStatus).toLowerCase() === "succeeded" || Array.isArray(output.composedShotIds) && output.composedShotIds.some(_0x1ef8f1 => normalizeText(_0x1ef8f1)));
}
function buildResultPresentation(_0x1f1903 = {}, _0x5e0e1a = null) {
  const personReplacementImageResults = getPersonReplacementImageResults(_0x5e0e1a);
  const personReplacementActiveImageResultIndex = getPersonReplacementActiveImageResultIndex(_0x5e0e1a, personReplacementImageResults);
  const _0x47b543 = personReplacementImageResults[personReplacementActiveImageResultIndex] || null;
  const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(_0x47b543) || normalizeText(_0x5e0e1a?.replacementImageRef);
  const _0x5ead01 = Boolean(getPersonReplacementVideoResults(_0x5e0e1a).length || normalizeText(_0x5e0e1a?.resultVideoRef) || normalizeText(_0x5e0e1a?.generationStatus) && normalizeText(_0x5e0e1a?.generationStatus).toLowerCase() !== "pending" || normalizeText(_0x5e0e1a?.error));
  const hasProjectDerivedArtifacts2 = hasProjectDerivedArtifacts(_0x1f1903);
  return {
    results: personReplacementImageResults,
    active: _0x47b543,
    activeIndex: personReplacementActiveImageResultIndex,
    activeRef: personReplacementImageResultRef,
    activePrompt: normalizeText(_0x5e0e1a?.imagePrompt),
    resultPrompt: Object.prototype.hasOwnProperty.call(_0x47b543 || {}, "userPrompt") ? normalizeText(_0x47b543?.userPrompt) : "",
    hasHistory: personReplacementImageResults.length > 1,
    downstream: {
      shotHasDerivedArtifacts: _0x5ead01,
      projectHasDerivedArtifacts: hasProjectDerivedArtifacts2,
      invalidationRequired: _0x5ead01 || hasProjectDerivedArtifacts2
    }
  };
}
export function buildPersonReplacementImagePresentation(_0x5544ec = {}, _0x49ad3c = []) {
  const selectedShot = resolveSelectedShot(_0x5544ec);
  const text = normalizeText(selectedShot?.id);
  const _0x25dcc3 = selectedShot ? buildPersonReplacementPromptPackage({
    project: _0x5544ec,
    shot: selectedShot
  }) : null;
  const _0x29cc45 = selectedShot ? getPersonReplacementBoxedPeople(selectedShot) : [];
  const personReplacementImageGate = buildPersonReplacementImageGate({
    project: _0x5544ec,
    shot: selectedShot || {},
    promptPackage: _0x25dcc3
  });
  const duplicateRoleLabels = personReplacementImageGate.duplicateRoleLabels;
  const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(_0x5544ec?.workspace, text);
  const set = new Set((Array.isArray(_0x49ad3c) ? _0x49ad3c : []).map(normalizeText).filter(Boolean));
  const _0x4f5c31 = Boolean(text && (personReplacementImageGenerationState.status === "running" && normalizeText(personReplacementImageGenerationState.shotId) === text || set.has(text)));
  return {
    selectedShot: selectedShot,
    selectedShotId: text,
    sourceImageRef: resolvePersonReplacementImageSourceRef(selectedShot),
    promptPackage: _0x25dcc3,
    boxedPeople: _0x29cc45,
    identities: buildIdentityPresentation({
      project: _0x5544ec,
      shot: selectedShot,
      boxedPeople: _0x29cc45,
      duplicateRoleLabels: duplicateRoleLabels,
      mappedPersonIds: personReplacementImageGate.mappedPersonIds
    }),
    gate: personReplacementImageGate,
    generation: {
      state: personReplacementImageGenerationState,
      loading: _0x4f5c31
    },
    result: buildResultPresentation(_0x5544ec, selectedShot)
  };
}
function escapeHtml(_0x3f9029) {
  return String(_0x3f9029 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#39;");
}
function normalizeMediaUrl(_0x567cad) {
  const text = normalizeText(_0x567cad);
  if (text) {
    return localPathToUrl(text) || text;
  } else {
    return "";
  }
}
function renderPromptEnhancementControl(_0x23271d = {}, {
  disabled = false,
  pendingShotIds = [],
  model = {}
} = {}) {
  const isPersonReplacementManualPromptMode2 = isPersonReplacementManualPromptMode(_0x23271d);
  disabled = disabled || isPersonReplacementManualPromptMode2;
  const _0x1c9c92 = !isPersonReplacementManualPromptMode2 && _0x23271d.settings?.replacementPromptEnhancementEnabled === true;
  const text = normalizeText(model.displayName || model.modelId) || "未配置";
  const _0x37610b = model.supportsImage === false ? "当前画布 Agent 模型“" + text + "”不支持图片理解。开启增强前，请在画布 Agent 面板切换为支持视觉理解的模型。按钮高亮表示已开启，再次点击关闭。" : "开启后，使用画布 Agent 当前模型分析原图和人物参考图，补充姿态、视线、遮挡、光线、景深及画面质感，并加入移除原有影视字幕的要求。保留当前替换模式和人物绑定，会增加一次语言模型调用和等待时间。当前模型：" + text + "。可在画布 Agent 面板更换模型。按钮高亮表示已开启，再次点击关闭。";
  return "<div class=\"person-replacement-prompt-controls\">" + renderPersonReplacementPromptModeControl(_0x23271d, {
    pendingShotIds: pendingShotIds
  }) + "<button type=\"button\" class=\"story-secondary-button person-replacement-toggle-button person-replacement-prompt-enhancement-toggle\" data-person-replacement-action=\"toggle-prompt-enhancement\" aria-pressed=\"" + _0x1c9c92 + "\" data-auto-tooltip=\"" + escapeHtml(_0x37610b) + "\" data-tooltip=\"" + escapeHtml(isPersonReplacementManualPromptMode2 ? PERSON_REPLACEMENT_MANUAL_ENHANCEMENT_TOOLTIP : _0x37610b) + "\" " + (disabled ? "disabled" : "") + ">AI 提示词增强</button></div>";
}
function renderImageReplacementGenerateButton(_0x35a48f, {
  presentation = {},
  shotBatchGenerationActive = false,
  shotBatchCancelRequested = false
} = {}) {
  const selectedShot = presentation.selectedShot || null;
  const _0x38a21e = _0x35a48f.workspace.shotSelectionMode === true;
  const _0x498cad = Array.isArray(_0x35a48f.workspace.selectedShotIds) ? _0x35a48f.workspace.selectedShotIds.length : 0;
  const set = new Set(Array.isArray(_0x35a48f.workspace.selectedShotIds) ? _0x35a48f.workspace.selectedShotIds.map(normalizeText).filter(Boolean) : []);
  const _0x2ed79e = _0x35a48f.shots.some(_0x5d0f60 => {
    if (!set.has(normalizeText(_0x5d0f60.id))) {
      return false;
    }
    const personReplacementImagePresentation = buildPersonReplacementImagePresentation({
      ..._0x35a48f,
      workspace: {
        ..._0x35a48f.workspace,
        selectedShotId: normalizeText(_0x5d0f60.id)
      }
    });
    return !personReplacementImagePresentation.gate.sceneOnly && personReplacementImagePresentation.gate.duplicateRoleLabels.length > 0;
  });
  const _0x354d06 = Boolean(presentation.generation?.loading);
  const _0x505717 = _0x498cad ? " (" + _0x498cad + ")" : "";
  const _0x28dbd0 = _0x38a21e ? shotBatchGenerationActive ? shotBatchCancelRequested ? "正在停止" + _0x505717 : "取消运行" + _0x505717 : "批量生成替换图" + _0x505717 : _0x354d06 ? "生成中" : "生成替换图";
  const _0x4260cb = _0x38a21e ? !_0x498cad || _0x2ed79e || shotBatchCancelRequested : !selectedShot || !presentation.gate?.eligible || _0x354d06;
  return "<button type=\"button\" class=\"story-asset-generate-button\" aria-busy=\"" + shotBatchGenerationActive + "\" data-person-replacement-action=\"generate-replacement-image\" " + (_0x4260cb ? "disabled" : "") + ">" + _0x28dbd0 + "</button>";
}
function renderImageReplacementPage(_0x4ed7c4, _0x4c8f44 = {}, {
  buildIdentityView: _0x10fce5,
  renderShotTimeline: _0x5510e5,
  renderLayoutSplitter: _0x365873,
  renderFooter: _0x481e17,
  renderSmartDetectTrigger: _0x3ccc4f
}) {
  const personReplacementImagePresentation = buildPersonReplacementImagePresentation(_0x4ed7c4, _0x4c8f44.shotBatchGeneratingShotIds);
  const selectedShot = personReplacementImagePresentation.selectedShot;
  const sourceImageRef = personReplacementImagePresentation.sourceImageRef;
  const _0x4e6ca6 = _0x4c8f44.cutEditorOpen === true;
  const _0x1f58af = _0x4c8f44.omitShotTimeline === true;
  const _0x4bb806 = _0x4c8f44.cutEditorSoundEnabled === true;
  const _0x127345 = _0x4e6ca6 ? Array.isArray(_0x4c8f44.cutEditorDraft) ? _0x4c8f44.cutEditorDraft.find(_0xa739da => _0xa739da.shotId === normalizeText(_0x4c8f44.cutEditorPreviewShotId)) : null : null;
  const _0x15b142 = _0x4e6ca6 ? _0x4ed7c4.shots.find(_0x2cc47d => _0x2cc47d.id === normalizeText(_0x4c8f44.cutEditorPreviewShotId)) || _0x4ed7c4.shots.find(_0x597d2b => _0x597d2b.id === normalizeText(_0x127345?.originShotId)) || selectedShot : selectedShot;
  const _0x33a42b = _0x4e6ca6 ? _0x4ed7c4.sources.find(_0x4e0059 => _0x4e0059.id === _0x15b142?.sourceId) : null;
  const personReplacementSourcePlaybackRef = resolvePersonReplacementSourcePlaybackRef({
    runtimePreviewRef: _0x4ed7c4.sourcePreviewRefs?.[_0x15b142?.sourceId],
    source: _0x33a42b,
    sourceShot: _0x15b142
  });
  const mediaUrl = normalizeMediaUrl(personReplacementSourcePlaybackRef);
  const _0x1847af = /^aic-local-preview:/iu.test(mediaUrl) ? "crossorigin=\"anonymous\" " : "";
  const _0x1e3cfb = Boolean(_0x4e6ca6 && mediaUrl && normalizeText(_0x4c8f44.cutEditorBufferedMediaRef) === mediaUrl);
  const mediaUrl2 = normalizeMediaUrl(_0x15b142?.keyframeRef || selectedShot?.keyframeRef);
  const state = personReplacementImagePresentation.generation.state;
  const loading = personReplacementImagePresentation.generation.loading;
  const _0x4221b4 = Boolean(!isPersonReplacementManualPromptMode(_0x4ed7c4) && loading && _0x4ed7c4.settings?.replacementPromptEnhancementEnabled === true && !state.promptEnhancement);
  const text = normalizeText(_0x4c8f44.promptEnhancementModel?.displayName || _0x4c8f44.promptEnhancementModel?.modelId) || "画布 Agent 当前模型";
  const _0x124fe7 = _0x4221b4 ? {
    title: "AI 提示词增强中",
    description: "正在使用" + text + "分析原图与参考图，完成后将自动开始生成替换图。"
  } : !isPersonReplacementManualPromptMode(_0x4ed7c4) && state.promptEnhancement ? {
    title: "替换图生成中",
    description: "增强提示词已与默认提示词叠加，正在等待生成结果。"
  } : {
    title: "替换图生成中",
    description: "正在等待生成结果，完成后会自动显示。"
  };
  const results = personReplacementImagePresentation.result.results;
  const activeIndex = personReplacementImagePresentation.result.activeIndex;
  const hasHistory = personReplacementImagePresentation.result.hasHistory;
  const _0xcb2ebb = hasHistory ? "" + renderPersonReplacementPreviewArrow("previous", {
    action: "previous-replacement-image-result",
    label: "切换到上一个替换图结果",
    className: "person-replacement-image-result-arrow"
  }) + renderPersonReplacementPreviewArrow("next", {
    action: "next-replacement-image-result",
    label: "切换到下一个替换图结果",
    className: "person-replacement-image-result-arrow"
  }) : "";
  const frame = _0x4e6ca6 ? _0x15b142?.frame : selectedShot?.frame;
  const _0x26a0a6 = Math.max(1, Number(frame?.width) || 16);
  const _0x465868 = Math.max(1, Number(frame?.height) || 9);
  const _0x24951a = "--frame-aspect:" + _0x26a0a6 + " / " + _0x465868 + ";--frame-width:" + _0x26a0a6 + ";--frame-height:" + _0x465868;
  const boxedPeople = personReplacementImagePresentation.boxedPeople;
  const set = new Set(personReplacementImagePresentation.gate.duplicateRoleLabels);
  const _0x3f216e = _0x10fce5(_0x4ed7c4, personReplacementImagePresentation, {
    people: boxedPeople,
    duplicateRoleLabels: set
  });
  const _0x34a739 = (set.size ? "<p class=\"person-replacement-limit-warning person-replacement-role-conflict-warning\">同一镜头内角色不能重复：" + escapeHtml([...set].join("、")) + "。请修改红色框中的角色名。</p>" : "") + (personReplacementImagePresentation.gate.blockers.some(_0x333dbd => ["image-limit", "reference-review"].includes(_0x333dbd)) ? "<p class=\"person-replacement-limit-warning\" role=\"alert\"" + (personReplacementImagePresentation.gate.blockers.includes("reference-review") ? " data-person-replacement-reference-review-warning" : "") + ">" + escapeHtml(personReplacementImagePresentation.gate.message) + "</p>" : "");
  const _0x189687 = selectedShot?.analysisStatus === "failed" ? "人物检测失败" : selectedShot?.people?.length ? "检测结果缺少人物框" : "当前帧未检测到人物（可替换主体）";
  const _0x1019f7 = selectedShot?.analysisStatus === "failed" ? selectedShot.error || "错误详情未保留，请用原视频新建项目重试后生成诊断包。" : "怪物、兽人等人形角色可能被人体模型漏检，可直接框选主体。";
  const _0x672f5 = "<div class=\"person-replacement-detection-empty\"><strong>" + _0x189687 + "</strong><span>" + escapeHtml(_0x1019f7) + "</span></div>";
  const _0x277b90 = boxedPeople.length > 0;
  const _0x34b539 = _0x277b90 ? "<button type=\"button\" class=\"person-replacement-secondary-button person-replacement-clear-people-button\" data-person-replacement-action=\"clear-shot-people\" data-shot-id=\"" + escapeHtml(selectedShot?.id || "") + "\" aria-label=\"清空全部人物框\">清空</button>" : "<button type=\"button\" class=\"person-replacement-secondary-button person-replacement-clear-people-button\" aria-hidden=\"true\" tabindex=\"-1\" disabled>清空</button>";
  const _0x14be17 = "person-replacement-keyframe-display person-replacement-middle-preview-slide" + (_0x4e6ca6 ? " is-cut-editor-open" : "");
  const _0x3d3656 = !_0x4e6ca6 && !_0x277b90;
  const _0x46f197 = _0x4e6ca6 ? _0x3ccc4f({
    smartDetectOpen: _0x4c8f44.cutEditorSmartDetectOpen === true,
    smartDetecting: _0x4c8f44.cutEditorSmartDetecting === true,
    disabled: Boolean(_0x4c8f44.cutEditorSubmitting || _0x4c8f44.cutEditorSmartDetecting)
  }) : _0x34b539;
  const _0x12530f = "<div class=\"person-replacement-keyframe-tools" + (_0x3d3656 ? " is-layout-placeholder" : "") + "\"" + (_0x3d3656 ? " aria-hidden=\"true\" inert" : "") + ">" + _0x46f197 + "</div>";
  const _0x3f25c3 = _0x4ed7c4.shots.length > 1;
  const _0x1044ef = _0x3f25c3 ? "" + renderPersonReplacementPreviewArrow("previous", {
    action: "previous-shot",
    label: "上一个片段",
    className: "person-replacement-shot-navigation-arrow"
  }) + renderPersonReplacementPreviewArrow("next", {
    action: "next-shot",
    label: "下一个片段",
    className: "person-replacement-shot-navigation-arrow"
  }) : "";
  const _0x21109c = _0x3f25c3 ? " aria-label=\"滚动鼠标滚轮或按左右方向键切换片段\"" : "";
  const _0x3f1f79 = _0x4e6ca6 && personReplacementSourcePlaybackRef ? "<div class=\"" + _0x14be17 + "\">" + _0x12530f + "<div class=\"person-replacement-keyframe-stage-shell\"><div class=\"person-replacement-shot-clip-stage\" data-person-replacement-shot-cut-preview-stage data-person-replacement-video-playback-stage=\"cut-editor\" data-shot-id=\"" + escapeHtml(_0x15b142?.id || "") + "\" style=\"" + _0x24951a + "\"><video aria-label=\"镜头切口预览\" " + _0x1847af + "preload=\"" + (_0x1e3cfb ? "none" : "auto") + "\" playsinline " + (_0x4bb806 ? "" : "muted ") + (_0x1e3cfb ? "" : "src=\"" + escapeHtml(mediaUrl) + "\" ") + (mediaUrl2 ? "poster=\"" + escapeHtml(mediaUrl2) + "\"" : "") + " data-person-replacement-shot-cut-video data-source-id=\"" + escapeHtml(_0x15b142?.sourceId || "") + "\"></video></div></div></div>" : sourceImageRef ? "<div class=\"" + _0x14be17 + "\"" + (_0x3f25c3 ? " data-person-replacement-shot-wheel=\"true\"" : "") + ">" + _0x12530f + "<div class=\"person-replacement-keyframe-stage-shell\"><div class=\"person-replacement-keyframe-stage\" data-person-replacement-keyframe-stage data-story-marquee-surface=\"people\" data-shot-id=\"" + escapeHtml(selectedShot?.id || "") + "\" tabindex=\"0\" aria-keyshortcuts=\"Control D Delete\" style=\"" + _0x24951a + "\"" + _0x21109c + "><img src=\"" + escapeHtml(normalizeMediaUrl(sourceImageRef)) + "\" alt=\"" + (selectedShot?.imageIterationReferenceRef ? "图像1参考图" : "视频首帧") + "\" width=\"" + _0x26a0a6 + "\" height=\"" + _0x465868 + "\">" + (boxedPeople.length ? _0x3f216e.detectionBoxesHtml : _0x672f5) + "</div></div>" + _0x1044ef + "</div>" : "<div class=\"person-replacement-inline-empty\">视频仍在抽帧或没有可用首帧</div>";
  const personReplacementLayout = normalizePersonReplacementLayout(_0x4ed7c4.workspace.replacementLayout);
  const _0x57afa3 = "--person-replacement-left-width:" + personReplacementLayout.left + "%;--person-replacement-right-width:" + personReplacementLayout.right + "%;--person-replacement-center-top:" + personReplacementLayout.centerTop + "%;";
  const _0x12cc87 = renderPromptEnhancementControl(_0x4ed7c4, {
    pendingShotIds: _0x4c8f44.shotBatchGeneratingShotIds,
    disabled: Boolean(loading || _0x4c8f44.shotBatchGenerationActive),
    model: _0x4c8f44.promptEnhancementModel
  });
  return "<div class=\"person-replacement-production-page\">\n    <div class=\"person-replacement-four-panel-layout\" data-person-replacement-layout style=\"" + _0x57afa3 + "\">\n       " + _0x3f216e.targetAssetRailHtml + "\n       " + _0x365873("left", personReplacementLayout) + "\n       <section class=\"person-replacement-keyframe-panel person-replacement-middle-layout\">" + _0x3f1f79 + _0x365873("center", personReplacementLayout) + (_0x1f58af ? "" : _0x5510e5(_0x4ed7c4, {
    ..._0x4c8f44,
    allowCutEditing: true
  })) + "</section>\n      " + _0x365873("right", personReplacementLayout) + "\n      <aside class=\"person-replacement-generation-panel person-replacement-image-generation-panel\">\n        <div class=\"person-replacement-generation-preview " + (loading ? "img-preview-loading" : "") + "\" aria-busy=\"" + loading + "\"" + (hasHistory ? " data-person-replacement-image-result-wheel=\"true\" aria-label=\"滚动鼠标滚轮切换生成结果\"" : "") + ">\n          <div class=\"person-replacement-image-preview-slide\">\n            " + (personReplacementImagePresentation.result.activeRef ? "<img src=\"" + escapeHtml(normalizeMediaUrl(personReplacementImagePresentation.result.activeRef)) + "\" alt=\"替换结果 " + (activeIndex + 1) + "\" width=\"" + _0x26a0a6 + "\" height=\"" + _0x465868 + "\">" : "<span>生成结果显示在这里</span>") + "\n          </div>\n          " + (loading ? renderWorkspaceAssetLoadingOverlay(_0x124fe7) : "") + "\n          <div class=\"story-asset-preview-actions person-replacement-result-actions\">\n            " + renderWorkspaceImageDownloadButton({
    action: "download-replacement-image",
    enabled: Boolean(personReplacementImagePresentation.result.activeRef),
    className: "person-replacement-result-download"
  }) + "\n            <button type=\"button\" class=\"story-upload-replace story-character-voice-upload-button person-replacement-result-upload\" data-story-action=\"upload-replacement-image\" aria-label=\"上传替换图片\" " + (!selectedShot || loading ? "disabled" : "") + ">" + renderWorkspaceUploadIcon() + "</button>\n          </div>\n          " + _0xcb2ebb + "\n          " + (results.length ? "<div class=\"person-replacement-image-result-meta\" aria-label=\"生成结果 " + (activeIndex + 1) + "/" + results.length + "\"><span>" + (activeIndex + 1) + "/" + results.length + "</span></div>" : "") + "\n        </div>\n        " + _0x365873("center", personReplacementLayout, {
    label: "调整结果预览与提示词区域高度"
  }) + "\n        <div class=\"story-asset-detail-copy person-replacement-generation-copy\"><div class=\"story-asset-prompt-field person-replacement-prompt-field\"><div class=\"person-replacement-prompt-field-heading\">" + _0x3f216e.promptReferenceInputsHtml + _0x12cc87 + "</div><div class=\"prompt-input-wrapper is-resizable person-replacement-prompt-input-wrapper\"><div class=\"prompt-textarea custom-textarea story-asset-prompt-editor person-replacement-prompt-editor\" contenteditable=\"true\" role=\"textbox\" aria-label=\"图像替换提示词\" data-placeholder=\"描述替换效果，输入 @ 引用左侧素材图\" data-person-replacement-field=\"image-prompt\" data-shot-id=\"" + escapeHtml(selectedShot?.id || "") + "\">" + renderPersonReplacementPromptHtml(personReplacementImagePresentation.result.activePrompt) + "</div></div></div>" + (personReplacementImagePresentation.gate.overflowPersonIds.length ? "<p class=\"person-replacement-limit-warning\">单次最多 8 个目标人物</p>" : "") + (personReplacementImagePresentation.gate.unresolvedOrientationPersonIds.length ? "<p class=\"person-replacement-limit-warning person-replacement-orientation-warning\">还有 " + personReplacementImagePresentation.gate.unresolvedOrientationPersonIds.length + " 个人物未确认朝向，确认后才能生成。</p>" : "") + _0x34a739 + "<div class=\"story-asset-generation-bar prompt-panel-footer\">" + renderAIGenImageModelSelectorMarkup({
    modelId: _0x4ed7c4.settings.replacementImageModelId || PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID,
    provider: _0x4ed7c4.settings.replacementImageProvider,
    generationParams: _0x4ed7c4.settings.replacementImageGenerationParams || {},
    providerProfileId: _0x4ed7c4.settings.replacementImageProviderProfileId,
    providerProfileIdByModel: _0x4ed7c4.settings.replacementImageProviderProfileIdByModel,
    showSchemaControls: true,
    excludeRunningHubWorkflowModels: true,
    className: "story-asset-image-model-selector person-replacement-image-model-selector"
  }) + renderRequestDebugButton("data-story-action=\"debug-generation-image\"") + renderImageReplacementGenerateButton(_0x4ed7c4, {
    presentation: personReplacementImagePresentation,
    ..._0x4c8f44
  }) + "</div>" + (state.error ? "<p class=\"person-replacement-error\">" + escapeHtml(state.error) + "</p>" : "") + "</div>\n      </aside>\n   </div>" + _0x481e17(_0x4ed7c4, {
    nextLabel: "进入视频替换"
  }) + "\n  </div>";
}
function cloneFrozenPresentationValue(_0x305569) {
  if (Array.isArray(_0x305569)) {
    return Object.freeze(_0x305569.map(cloneFrozenPresentationValue));
  }
  if (!_0x305569 || typeof _0x305569 !== "object") {
    return _0x305569;
  }
  return Object.freeze(Object.fromEntries(Object.entries(_0x305569).map(([_0x291ed9, _0x231ad5]) => [_0x291ed9, cloneFrozenPresentationValue(_0x231ad5)])));
}
function buildReadonlyImagePresentation(_0x2b0308, _0x29a773) {
  const personReplacementImagePresentation = buildPersonReplacementImagePresentation(_0x2b0308, _0x29a773);
  return Object.freeze({
    selectedShot: personReplacementImagePresentation.selectedShot ? cloneFrozenPresentationValue(personReplacementImagePresentation.selectedShot) : null,
    selectedShotId: personReplacementImagePresentation.selectedShotId,
    sourceImageRef: personReplacementImagePresentation.sourceImageRef,
    promptPackage: personReplacementImagePresentation.promptPackage ? cloneFrozenPresentationValue(personReplacementImagePresentation.promptPackage) : null,
    boxedPeople: cloneFrozenPresentationValue(personReplacementImagePresentation.boxedPeople),
    identities: cloneFrozenPresentationValue(personReplacementImagePresentation.identities),
    gate: cloneFrozenPresentationValue(personReplacementImagePresentation.gate),
    generation: cloneFrozenPresentationValue(personReplacementImagePresentation.generation),
    result: cloneFrozenPresentationValue(personReplacementImagePresentation.result)
  });
}
export function syncPersonReplacementImagePromptGate(element_c5a440, _0x45694c, _0x190680 = {}) {
  const element_337607 = element_c5a440?.querySelector?.("[data-person-replacement-action=\"generate-replacement-image\"]");
  const ownerDocument = element_c5a440?.ownerDocument;
  if (!element_337607 || !ownerDocument?.createElement) {
    return;
  }
  const readonlyImagePresentation = buildReadonlyImagePresentation(_0x45694c, _0x190680.shotBatchGeneratingShotIds);
  const element = ownerDocument.createElement("template");
  element.innerHTML = renderImageReplacementGenerateButton(_0x45694c, {
    ..._0x190680,
    presentation: readonlyImagePresentation
  });
  element_337607.disabled = element.content.firstElementChild.disabled;
  let element_42a872 = element_c5a440.querySelector("[data-person-replacement-reference-review-warning]");
  if (!readonlyImagePresentation.gate.blockers.includes("reference-review")) {
    element_42a872?.remove();
    return;
  }
  if (!element_42a872) {
    element_42a872 = ownerDocument.createElement("p");
    element_42a872.className = "person-replacement-limit-warning";
    element_42a872.setAttribute("role", "alert");
    element_42a872.setAttribute("data-person-replacement-reference-review-warning", "");
    element_337607.closest(".prompt-panel-footer")?.before(element_42a872);
  }
  element_42a872.textContent = readonlyImagePresentation.gate.message;
}
export function createPersonReplacementImagePresentation({
  buildIdentityView = () => ({
    detectionBoxesHtml: "",
    promptReferenceInputsHtml: "",
    targetAssetRailHtml: ""
  }),
  renderShotTimeline = () => "",
  renderLayoutSplitter = () => "",
  renderFooter = () => "",
  renderSmartDetectTrigger = () => ""
} = {}) {
  const _0xf1f1fa = Object.freeze({
    buildIdentityView: buildIdentityView,
    renderShotTimeline: renderShotTimeline,
    renderLayoutSplitter: renderLayoutSplitter,
    renderFooter: renderFooter,
    renderSmartDetectTrigger: renderSmartDetectTrigger
  });
  return Object.freeze({
    build: buildReadonlyImagePresentation,
    render: (_0x376e48, _0x4764d1 = {}) => renderImageReplacementPage(_0x376e48, _0x4764d1, _0xf1f1fa),
    renderGenerateButton: renderImageReplacementGenerateButton
  });
}
