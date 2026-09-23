import { renderRequestDebugButton } from "../debugRequestWindow.js";
import { resolveAssetMentionRef } from "../assetMentionRegistry.js";
import { renderAIGenVideoModelSelectorMarkup } from "../../components/aigenVideo/modelSelector.js";
import { renderVideoPromptEditorMarkup, renderVideoReferenceBarMarkup } from "../../components/video-node/promptInputSurface.js";
import { resolveModelExecution } from "../../manifests/index.js";
import { buildFixedInputAssetSlotMapFromRefs, getFixedInputSlotConfigFromManifest, shouldHideFixedInputSlots } from "../fixedInputAssetRefs.js";
import { sanitizePromptHtmlForCommit } from "../nodePromptShared.js";
import { STORY_PROMPT_LANGUAGES } from "../../domain/storyGeneration/promptLanguage.js";
import { canGenerateStoryClipAdjustment } from "./storyClipAdjustmentMenu.js";
import { t } from "../../i18n/index.js";
import { buildStoryClipInputSlotViewModel } from "./storyClipInputSlots.js";
import { getRecoverableStoryClipVideoTask, buildStoryClipVideoPayload } from "./storyClipGeneration.js";
import { renderStoryGenerationSpinner } from "./storyAsyncButtonPresentation.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { renderWorkspaceVideoPlaybackControls } from "../workspaceVideoPlaybackControls.js";
import { renderStoryClipPromptMentions, resolveStoryClipPromptAssetRefs } from "./storyClipMentions.js";
import { normalizeDurationSeconds } from "./storyPlanningData.js";
import { resolveStoryVideoReplicationClipVoiceAssetIds } from "./storyVideoReplication.js";
import { renderStoryKeyframeIcon } from "./storyWorkspaceIcons.js";
import { renderStoryMediaHistoryMenu } from "./storyMediaHistory.js";
import { VIDEO_CLIP_ICON_SVG } from "../../components/nodeToolbar/videoToolbarHtml.js";
import { renderWorkspaceCardDeleteControl } from "../workspaceAssetPresentation.js";
import { formatStoryClipVideoGenerationDuration, resolveStoryClipVideoGenerationParams } from "./storyVideoGenerationSettings.js";
import { STORY_WORKSPACE_RUNNINGHUB_WORKFLOW_MODEL_IDS } from "./storyWorkspaceModelCatalog.js";
import { isStoryClipAdjustmentGenerating, normalizeStoryClipPromptHistory } from "./storyClipAdjustment.js";
import { STORY_PROMPT_MODE_OPTIONS, isStoryMinimaxH3PromptMode, getStoryPromptModeLabel, normalizeStoryMinimaxH3OfficialTags, normalizeStoryPromptMode } from "./storyPromptModes.js";
function escapeHtml(_0x16899c) {
  return String(_0x16899c ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
function normalizeText(_0x405280) {
  return String(_0x405280 || "").trim();
}
function formatPromptHistorySavedAt(_0x5f1276) {
  const date = new Date(Number(_0x5f1276));
  if (!Number.isFinite(date.getTime()) || Number(_0x5f1276) <= 0) {
    return "时间未记录";
  }
  const _0x5de838 = _0x189bdb => String(_0x189bdb).padStart(2, "0");
  return date.getFullYear() + "-" + _0x5de838(date.getMonth() + 1) + "-" + _0x5de838(date.getDate()) + " " + _0x5de838(date.getHours()) + ":" + _0x5de838(date.getMinutes());
}
function getPromptHistoryPreview(_0x48ad01) {
  return normalizeText(String(_0x48ad01 || "").replace(/<br\s*\/?\s*>/gi, " ").replace(/<[^>]+>/g, " ").replace(/&nbsp;/gi, " ").replace(/&lt;/gi, "<").replace(/&gt;/gi, ">").replace(/&quot;/gi, "\"").replace(/&#39;|&apos;/gi, "'").replace(/&amp;/gi, "&").replace(/\s+/g, " ")).slice(0, 96);
}
function getVideoResults(_0x2f657d = {}) {
  if (Array.isArray(_0x2f657d?.video?.results)) {
    return _0x2f657d.video.results.filter(_0xd2ea1a => _0xd2ea1a && typeof _0xd2ea1a === "object");
  } else {
    return [];
  }
}
function getActiveVideoResultIndex(_0x460d62 = {}, _0x22cef3 = getVideoResults(_0x460d62)) {
  if (!_0x22cef3.length) {
    return 0;
  }
  const _0x33315b = Math.trunc(Number(_0x460d62?.video?.activeIndex) || 0);
  return Math.max(0, Math.min(_0x22cef3.length - 1, _0x33315b));
}
function removeVideoResult(_0x47461a = {}, _0x10f46f) {
  const videoResults = getVideoResults(_0x47461a);
  const _0x9398f6 = Number(_0x10f46f);
  const activeVideoResultIndex = getActiveVideoResultIndex(_0x47461a, videoResults);
  if (videoResults.length < 2 || !Number.isInteger(_0x9398f6) || _0x9398f6 < 0 || _0x9398f6 >= videoResults.length) {
    return {
      changed: false,
      clip: _0x47461a,
      results: videoResults,
      activeIndex: activeVideoResultIndex,
      activeResultChanged: false,
      direction: ""
    };
  }
  const _0x562884 = videoResults[activeVideoResultIndex];
  const _0x4d9ac4 = videoResults.filter((_0x502294, _0x3e9ffa) => _0x3e9ffa !== _0x9398f6);
  const _0x9d057d = _0x9398f6 < activeVideoResultIndex ? activeVideoResultIndex - 1 : _0x9398f6 === activeVideoResultIndex ? Math.min(_0x9398f6, _0x4d9ac4.length - 1) : activeVideoResultIndex;
  const _0x3f421e = _0x4d9ac4[_0x9d057d] !== _0x562884;
  return {
    changed: true,
    clip: {
      ..._0x47461a,
      video: {
        ...(_0x47461a?.video || {}),
        results: _0x4d9ac4,
        activeIndex: _0x9d057d
      }
    },
    results: _0x4d9ac4,
    activeIndex: _0x9d057d,
    activeResultChanged: _0x3f421e,
    direction: _0x3f421e && _0x9398f6 >= _0x4d9ac4.length ? "previous" : _0x3f421e ? "next" : ""
  };
}
function resolveVideoResultUrl(_0x32b4ea = {}) {
  return [localPathToUrl(_0x32b4ea.displayLocalPath), localPathToUrl(_0x32b4ea.localPath), _0x32b4ea.videoUrl, _0x32b4ea.url, _0x32b4ea.displayUrl].map(_0x2f1971 => normalizeText(_0x2f1971)).find(Boolean) || "";
}
function resolveVideoResultPosterUrl(_0x192754 = {}) {
  return [_0x192754.posterUrl, _0x192754.thumbUrl, _0x192754.thumbnailUrl, _0x192754.coverUrl, localPathToUrl(_0x192754.posterLocalPath), localPathToUrl(_0x192754.thumbLocalPath), localPathToUrl(_0x192754.thumbnailLocalPath)].map(_0x151478 => normalizeText(_0x151478)).find(Boolean) || "";
}
function renderVideoThumbnail(_0x175838, {
  className = "",
  label = "视频缩略图"
} = {}) {
  const videoResultPosterUrl = resolveVideoResultPosterUrl(_0x175838);
  if (videoResultPosterUrl) {
    return "<img class=\"" + escapeHtml(className) + "\" src=\"" + escapeHtml(videoResultPosterUrl) + "\" alt=\"" + escapeHtml(label) + "\" loading=\"lazy\" draggable=\"false\">";
  }
  const videoResultUrl = resolveVideoResultUrl(_0x175838);
  if (videoResultUrl) {
    return "<video class=\"" + escapeHtml(className) + "\" src=\"" + escapeHtml(videoResultUrl) + "\" aria-label=\"" + escapeHtml(label) + "\" muted playsinline preload=\"metadata\"></video>";
  }
  return "";
}
function getAdjacentVideoResultIndex(_0x313e86 = {}, _0x218455 = 1) {
  const videoResults = getVideoResults(_0x313e86);
  if (videoResults.length < 2) {
    return getActiveVideoResultIndex(_0x313e86, videoResults);
  }
  const activeVideoResultIndex = getActiveVideoResultIndex(_0x313e86, videoResults);
  const _0x1b7fbc = Number(_0x218455) < 0 ? -1 : 1;
  return (activeVideoResultIndex + _0x1b7fbc + videoResults.length) % videoResults.length;
}
function renderVideoHistoryMenu(_0x442001 = {}) {
  const videoResults = getVideoResults(_0x442001);
  const activeVideoResultIndex = getActiveVideoResultIndex(_0x442001, videoResults);
  return renderStoryMediaHistoryMenu({
    title: _0x442001?.title || "片段视频",
    results: videoResults,
    activeIndex: activeVideoResultIndex,
    menuLabel: (_0x442001?.title || "片段") + "历史视频",
    getItemStatus: (_0x45308b, _0x371981) => _0x371981 === activeVideoResultIndex ? "当前播放" : "点击切换",
    renderMedia: (_0x1f54a7, _0x13aa52) => renderVideoThumbnail(_0x1f54a7, {
      className: "story-media-history-thumbnail story-clip-video-history-thumbnail",
      label: (_0x442001?.title || "片段") + " · 版本 " + (_0x13aa52 + 1)
    }),
    getItemAttributes: (_0x2f8f9f, _0x4cdfb1) => "data-story-action=\"select-video-result\" data-story-clip-id=\"" + escapeHtml(_0x442001?.id) + "\" data-story-video-result-index=\"" + _0x4cdfb1 + "\"",
    renderItemAction: (_0x1283f3, _0x3c087b) => renderWorkspaceCardDeleteControl({
      className: "story-media-history-delete",
      ariaLabel: "删除版本 " + (_0x3c087b + 1),
      actionAttributes: {
        "data-story-action": "delete-video-result",
        "data-story-clip-id": _0x442001?.id,
        "data-story-video-result-index": _0x3c087b
      }
    })
  });
}
function renderGenerationSpinner() {
  return renderStoryGenerationSpinner();
}
function renderTimelineVideoThumbnail(_0x35f58b = {}) {
  const videoResults = getVideoResults(_0x35f58b);
  const _0xb82874 = videoResults[getActiveVideoResultIndex(_0x35f58b, videoResults)] || null;
  if (_0xb82874) {
    return renderVideoThumbnail(_0xb82874, {
      className: "story-clip-card-thumbnail",
      label: "片段 " + _0x35f58b.number + " 视频缩略图"
    });
  } else {
    return "";
  }
}
function getSelectedEpisode(_0xde8e3b) {
  const _0x103ef3 = Array.isArray(_0xde8e3b?.data?.episodes) ? _0xde8e3b.data.episodes : [];
  return _0x103ef3.find(_0x4d2799 => _0x4d2799.id === _0xde8e3b?.selectedEpisodeId) || _0x103ef3[0] || null;
}
function getSelectedClip(_0x51430a, _0x462fe4) {
  const _0x3c1782 = Array.isArray(_0x462fe4?.clips) ? _0x462fe4.clips : [];
  return _0x3c1782.find(_0x9a8cce => _0x9a8cce.id === _0x51430a?.selectedClipId) || _0x3c1782[0] || null;
}
function getAdjacentClipId(_0x1abde7 = [], _0x1ea89f = "", _0x4b41dc = 1) {
  const _0x26af5f = (Array.isArray(_0x1abde7) ? _0x1abde7 : []).filter(_0x34dc04 => normalizeText(_0x34dc04?.id));
  if (!_0x26af5f.length) {
    return "";
  }
  const index = _0x26af5f.findIndex(_0x1f5ebe => _0x1f5ebe.id === _0x1ea89f);
  const _0x2954a6 = index >= 0 ? index : 0;
  const _0xd85ab0 = Number(_0x4b41dc) < 0 ? -1 : 1;
  const _0x5a1f08 = (_0x2954a6 + _0xd85ab0 + _0x26af5f.length) % _0x26af5f.length;
  return _0x26af5f[_0x5a1f08].id;
}
function selectBatchTargets(_0x6c948b = [], _0x1e9952 = []) {
  const set = new Set((Array.isArray(_0x1e9952) ? _0x1e9952 : []).map(_0x505dfd => normalizeText(_0x505dfd)).filter(Boolean));
  return (Array.isArray(_0x6c948b) ? _0x6c948b : []).filter(_0x187235 => set.has(normalizeText(_0x187235?.id)));
}
async function runBatch(_0x3dcaf8 = [], _0x1a3d29 = null, {
  onProgress = null
} = {}) {
  if (typeof _0x1a3d29 !== "function") {
    return [];
  }
  const _0x1b875b = Array.isArray(_0x3dcaf8) ? _0x3dcaf8 : [];
  let _0x5684c1 = 0;
  return Promise.all(_0x1b875b.map(async (_0x3dc918, _0x2b38bb) => {
    let _0x272156;
    try {
      _0x272156 = await _0x1a3d29(_0x3dc918, {
        index: _0x2b38bb,
        total: _0x1b875b.length
      });
    } catch (error_57817d) {
      _0x272156 = {
        ok: false,
        error: error_57817d
      };
    }
    _0x5684c1 += 1;
    onProgress?.({
      completed: _0x5684c1,
      total: _0x1b875b.length,
      index: _0x2b38bb,
      target: _0x3dc918,
      result: _0x272156
    });
    return _0x272156;
  }));
}
function getGeneratingClipIds(_0xdaaf8 = {}, _0x5554ce = null) {
  const set = new Set((Array.isArray(_0xdaaf8?.generatingClipIds) ? _0xdaaf8.generatingClipIds : []).map(_0x4fb91d => normalizeText(_0x4fb91d)).filter(Boolean));
  const text = normalizeText(_0xdaaf8?.generatingClipId);
  if (text) {
    set.add(text);
  }
  const _0x28ef23 = [...set];
  if (!_0x5554ce) {
    return _0x28ef23;
  }
  const set2 = new Set((Array.isArray(_0x5554ce?.clips) ? _0x5554ce.clips : []).map(_0x550067 => normalizeText(_0x550067?.id)).filter(Boolean));
  return _0x28ef23.filter(_0x997665 => set2.has(_0x997665));
}
function setClipGenerationRunning(_0x14d9fd, _0x531d15, _0x41c0e0 = true) {
  if (!_0x14d9fd || typeof _0x14d9fd !== "object") {
    return [];
  }
  const text = normalizeText(_0x531d15);
  const set = new Set(getGeneratingClipIds(_0x14d9fd));
  if (text) {
    if (_0x41c0e0) {
      set.add(text);
    } else {
      set.delete(text);
    }
  }
  _0x14d9fd.generatingClipIds = [...set];
  _0x14d9fd.generatingClipId = _0x14d9fd.generatingClipIds[0] || "";
  return [..._0x14d9fd.generatingClipIds];
}
function getGenerationState(_0x251b60 = {}, _0x2dae89 = null) {
  const text = normalizeText(_0x2dae89?.id);
  const clipBatchGenerationByEpisode = _0x251b60?.clipBatchGenerationByEpisode;
  const _0x1d1a93 = Boolean(text && clipBatchGenerationByEpisode && typeof clipBatchGenerationByEpisode === "object" && !Array.isArray(clipBatchGenerationByEpisode) && Object.hasOwn(clipBatchGenerationByEpisode, text));
  const _0x17a1c7 = _0x1d1a93 ? clipBatchGenerationByEpisode[text] : null;
  const generatingClipIds = getGeneratingClipIds(_0x251b60, _0x2dae89);
  return {
    generatingClipIds: generatingClipIds,
    isBatchGenerating: _0x1d1a93,
    batchLabel: normalizeText(_0x17a1c7?.label),
    batchCancelRequested: _0x17a1c7?.cancelRequested === true,
    busy: _0x1d1a93 || generatingClipIds.length > 0
  };
}
function setEpisodeBatchRunning(_0x353e09, _0x47a9a8, _0x468d0c = true, _0x759dd7 = "", _0xe56a8 = {}) {
  if (!_0x353e09 || typeof _0x353e09 !== "object") {
    return null;
  }
  const text = normalizeText(_0x47a9a8);
  if (!text) {
    return null;
  }
  const clipBatchGenerationByEpisode = _0x353e09.clipBatchGenerationByEpisode;
  const _0x1c486e = {
    ...(clipBatchGenerationByEpisode && typeof clipBatchGenerationByEpisode === "object" && !Array.isArray(clipBatchGenerationByEpisode) ? clipBatchGenerationByEpisode : {})
  };
  if (_0x468d0c) {
    _0x1c486e[text] = {
      ...(_0x1c486e[text] || {}),
      ...(_0xe56a8 && typeof _0xe56a8 === "object" ? _0xe56a8 : {}),
      label: normalizeText(_0x759dd7)
    };
  } else {
    delete _0x1c486e[text];
  }
  _0x353e09.clipBatchGenerationByEpisode = _0x1c486e;
  return _0x1c486e[text] || null;
}
function getClipInputSurface(_0x217bcc, _0x367d32, payload) {
  if (!payload) {
    return "";
  }
  const modelExecution = resolveModelExecution(_0x217bcc.models.video, {
    providerHint: _0x217bcc.videoProvider
  });
  const storyClipInputSlotViewModel = buildStoryClipInputSlotViewModel({
    modelId: _0x217bcc.models.video,
    provider: _0x217bcc.videoProvider,
    inputs: payload.inputs
  });
  const _0x429781 = {
    model: _0x217bcc.models.video,
    provider: _0x217bcc.videoProvider,
    generationParams: _0x217bcc.videoGenerationParams
  };
  const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(_0x429781, {
    manifest: modelExecution?.modelManifest || null
  });
  const _0x39ce83 = shouldHideFixedInputSlots(fixedInputSlotConfigFromManifest) ? null : fixedInputSlotConfigFromManifest;
  const _0x2665a1 = storyClipInputSlotViewModel.slots.filter(_0x131673 => _0x131673.input?.url);
  const _0x5e097a = Object.fromEntries(_0x2665a1.map(_0x46ce79 => [_0x46ce79.id, {
    ..._0x46ce79.input,
    kind: _0x46ce79.kind
  }]));
  const set = new Set(_0x2665a1.map(_0x34b47e => normalizeText(_0x34b47e.kind) + ":" + normalizeText(_0x34b47e.input?.url)).filter(Boolean));
  const storyVideoReplicationClipVoiceAssetIds = resolveStoryVideoReplicationClipVoiceAssetIds(_0x217bcc?.data, payload);
  const _0x38b91a = resolveStoryClipPromptAssetRefs(payload?.prompt || "", {
    assets: Array.isArray(_0x217bcc?.data?.assets) ? _0x217bcc.data.assets : [],
    episode: _0x367d32,
    clipFrames: Array.isArray(_0x217bcc?.data?.clipFrames) ? _0x217bcc.data.clipFrames : [],
    resolveExternalAssetRef: resolveAssetMentionRef,
    voiceAssetIds: storyVideoReplicationClipVoiceAssetIds
  }).map((_0x3fcdf7, _0x1757f3) => ({
    ..._0x3fcdf7,
    type: normalizeText(_0x3fcdf7?.type || _0x3fcdf7?.kind),
    kind: normalizeText(_0x3fcdf7?.type || _0x3fcdf7?.kind),
    url: normalizeText(_0x3fcdf7?.url),
    thumbUrl: normalizeText(_0x3fcdf7?.thumbUrl || _0x3fcdf7?.url),
    name: normalizeText(_0x3fcdf7?.name || _0x3fcdf7?.label) || "素材 " + (_0x1757f3 + 1),
    refSlot: normalizeText(_0x3fcdf7?.refSlot || _0x3fcdf7?.slotId)
  })).filter(_0x360ec8 => _0x360ec8.kind && _0x360ec8.url && !set.has(_0x360ec8.kind + ":" + _0x360ec8.url));
  let _0x49191a = _0x38b91a.filter(_0x4b1b63 => _0x4b1b63.kind === "image");
  const _0x45c7e7 = [];
  if (modelExecution?.modelManifest?.extensions?.rhAiApp && _0x39ce83) {
    const fixedInputAssetSlotMapFromRefs = buildFixedInputAssetSlotMapFromRefs(_0x38b91a, {
      slotOrderByType: _0x39ce83.slotOrderByType,
      visibleSlots: _0x39ce83.visibleSlots,
      occupiedSlots: _0x2665a1.map(_0x516ace => _0x516ace.id),
      exclusiveGroups: _0x39ce83.exclusiveGroups,
      slotById: _0x39ce83.slotById
    });
    const set2 = new Set();
    Object.entries(fixedInputAssetSlotMapFromRefs).forEach(([_0x3e5e3d, _0x5c6346]) => {
      if (!_0x5c6346?.url) {
        return;
      }
      const text = normalizeText(_0x5c6346.type || _0x5c6346.kind);
      _0x5e097a[_0x3e5e3d] = {
        ..._0x5c6346,
        kind: text,
        slotId: _0x3e5e3d
      };
      _0x45c7e7.push(_0x3e5e3d);
      set2.add(text + ":" + normalizeText(_0x5c6346.url));
    });
    _0x49191a = _0x49191a.filter(_0x21a7f0 => !set2.has(_0x21a7f0.kind + ":" + _0x21a7f0.url));
  }
  return {
    fixedInputConfig: _0x39ce83,
    inputsBySlot: _0x5e097a,
    inputs: _0x2665a1.map(_0x48bf88 => ({
      ..._0x48bf88.input,
      kind: _0x48bf88.kind,
      slotId: _0x48bf88.id
    })),
    readOnlyInputs: _0x49191a,
    readOnlyFixedInputSlots: _0x45c7e7
  };
}
function getInputReferenceCounts(_0x4d1ae0) {
  const _0x5b4ac5 = _0x4d1ae0?.inputs && typeof _0x4d1ae0.inputs === "object" ? _0x4d1ae0.inputs : {};
  const _0xd4f1c5 = _0x366282 => (Array.isArray(_0x5b4ac5[_0x366282]) ? _0x5b4ac5[_0x366282] : []).filter(_0x364f63 => normalizeText(_0x364f63?.url)).length;
  return {
    imageCount: _0xd4f1c5("image"),
    videoCount: _0xd4f1c5("video"),
    audioCount: _0xd4f1c5("audio")
  };
}
function getUsedReferenceCounts(payload, {
  assets = [],
  episode = null,
  clipFrames = [],
  voiceAssetIds = null
} = {}) {
  const _0x47f2bc = {
    imageCount: 0,
    audioCount: 0,
    videoCount: 0
  };
  const set = new Set();
  const _0x387251 = (_0x50e0e1, _0x2810ae = "") => {
    const text = normalizeText(_0x50e0e1?.type || _0x50e0e1?.kind || _0x2810ae);
    const text2 = normalizeText(_0x50e0e1?.url);
    if (!Object.hasOwn(_0x47f2bc, text + "Count") || !text2) {
      return;
    }
    const _0x567e07 = text + ":" + text2;
    if (set.has(_0x567e07)) {
      return;
    }
    set.add(_0x567e07);
    _0x47f2bc[text + "Count"] += 1;
  };
  const _0x4f4839 = payload?.inputs && typeof payload.inputs === "object" ? payload.inputs : {};
  ["image", "audio", "video"].forEach(_0x660094 => {
    (Array.isArray(_0x4f4839[_0x660094]) ? _0x4f4839[_0x660094] : []).forEach(_0x107d91 => _0x387251(_0x107d91, _0x660094));
  });
  resolveStoryClipPromptAssetRefs(payload?.prompt || "", {
    assets: assets,
    episode: episode,
    clipFrames: clipFrames,
    resolveExternalAssetRef: resolveAssetMentionRef,
    voiceAssetIds: voiceAssetIds
  }).forEach(_0x4c5085 => _0x387251(_0x4c5085));
  return _0x47f2bc;
}
function renderReferenceSummary(_0x444a1a, {
  assets = [],
  episode = null,
  clipFrames = [],
  voiceAssetIds = null
} = {}) {
  const usedReferenceCounts = getUsedReferenceCounts(_0x444a1a, {
    assets: assets,
    episode: episode,
    clipFrames: clipFrames,
    voiceAssetIds: voiceAssetIds
  });
  const _0x3b74f7 = "参考素材，图片 " + usedReferenceCounts.imageCount + "，音频 " + usedReferenceCounts.audioCount + "，视频 " + usedReferenceCounts.videoCount;
  return "<div class=\"story-clip-reference-summary\" data-story-clip-reference-summary role=\"status\" aria-live=\"polite\" aria-label=\"" + _0x3b74f7 + "\">\n    <span>图片：<strong data-story-reference-count=\"image\">" + usedReferenceCounts.imageCount + "</strong></span>\n    <span>音频：<strong data-story-reference-count=\"audio\">" + usedReferenceCounts.audioCount + "</strong></span>\n    <span>视频：<strong data-story-reference-count=\"video\">" + usedReferenceCounts.videoCount + "</strong></span>\n  </div>";
}
function renderSelectionControls(_0x1a5dfb, _0x1d6a69, _0x58e2f6 = null) {
  const _0x1c9a45 = Array.isArray(_0x1d6a69?.clips) ? _0x1d6a69.clips : [];
  const _0x39a316 = Array.isArray(_0x1a5dfb?.selectedClipGenerationIds) ? _0x1a5dfb.selectedClipGenerationIds : [];
  const batchTargets = selectBatchTargets(_0x1c9a45, _0x39a316);
  const _0x2e2188 = batchTargets.length;
  const generationState = getGenerationState(_0x1a5dfb, _0x1d6a69);
  const {
    generatingClipIds: generatingClipIds
  } = generationState;
  const selectedClip = _0x58e2f6 || getSelectedClip(_0x1a5dfb, _0x1d6a69);
  const _0x4ad912 = _0x1a5dfb?.clipSelectionMode ? batchTargets[0] : selectedClip;
  const clipSelectionMode = _0x1a5dfb?.clipSelectionMode && _0x2e2188 > 1;
  const _0x34b94d = !_0x1a5dfb?.clipSelectionMode || _0x2e2188 === 1;
  const _0x1bc49d = _0x34b94d && Boolean(_0x4ad912 && (generatingClipIds.includes(normalizeText(_0x4ad912.id)) || getRecoverableStoryClipVideoTask(_0x4ad912)));
  const isBatchGenerating = generationState.isBatchGenerating;
  const isBatchGenerating2 = _0x1a5dfb?.clipSelectionMode ? _0x2e2188 === 0 || generationState.isBatchGenerating || (clipSelectionMode ? generatingClipIds.length > 0 : _0x1bc49d) : !selectedClip || generationState.isBatchGenerating || _0x1bc49d;
  const _0x436327 = normalizeText(_0x4ad912?.generation?.status).toLowerCase() === "queued";
  const _0x5f1eb0 = "批量生成视频" + (_0x2e2188 ? " (" + _0x2e2188 + ")" : "");
  const _0x4e9a4f = generationState.isBatchGenerating ? _0x5f1eb0 : _0x1bc49d ? _0x436327 ? "排队中" : "生成中" : _0x1a5dfb?.clipSelectionMode && _0x2e2188 > 1 ? _0x5f1eb0 : "生成本片段";
  const _0x1f5b89 = Boolean(generationState.isBatchGenerating || _0x1bc49d);
  const _0x68546d = renderRequestDebugButton("data-story-action=\"debug-clip-video\"") + "<button type=\"button\" class=\"story-workbench-action-button story-main-action-button\" data-story-action=\"generate-clip-video\" aria-busy=\"" + _0x1f5b89 + "\" " + (isBatchGenerating2 ? "disabled" : "") + ">" + (_0x1f5b89 ? renderStoryGenerationSpinner({
    button: true
  }) : "") + _0x4e9a4f + "</button>";
  const _0x46f023 = generationState.isBatchGenerating ? "<button type=\"button\" class=\"story-secondary-button\" data-story-action=\"cancel-clip-batch-generation\" " + (generationState.batchCancelRequested ? "disabled" : "") + ">" + (generationState.batchCancelRequested ? "正在停止" : "停止批量生成") + "</button>" : "";
  const _0x4788e2 = _0x1a5dfb?.clipSelectionMode ? "<div class=\"story-clip-selection-actions\">\n        <button type=\"button\" class=\"story-secondary-button\" data-story-action=\"select-all-clips\" " + (isBatchGenerating || !_0x1c9a45.length || _0x2e2188 === _0x1c9a45.length ? "disabled" : "") + ">全选</button>\n        <button type=\"button\" class=\"story-secondary-button\" data-story-action=\"cancel-clip-selection\">" + (isBatchGenerating ? "退出多选" : "取消") + "</button>\n        " + _0x46f023 + "\n        " + _0x68546d + "\n      </div>" : "<div class=\"story-clip-selection-actions\">\n        <button type=\"button\" class=\"story-secondary-button story-clip-selection-trigger workspace-selection-trigger\" data-story-action=\"toggle-clip-selection\" " + (isBatchGenerating || !_0x1c9a45.length ? "disabled" : "") + ">多选</button>\n        " + _0x46f023 + "\n        " + _0x68546d + "\n      </div>";
  return "<div class=\"story-clip-selection-controls\">" + _0x4788e2 + "</div>";
}
function renderAdjustmentBar(_0x313cc5, _0x2bb453, _0x3096f2 = null) {
  if (_0x313cc5?.clipAdjustmentOpen !== true) {
    return "";
  }
  const isStoryClipAdjustmentGenerating2 = isStoryClipAdjustmentGenerating(_0x313cc5, _0x3096f2, _0x2bb453);
  const storyPromptMode = normalizeStoryPromptMode(_0x2bb453?.promptMode || _0x3096f2?.promptMode || _0x313cc5?.data?.project?.planning?.promptMode, {
    allowDeveloperModes: true
  });
  const storyPromptMode2 = normalizeStoryPromptMode(_0x313cc5?.clipAdjustmentPromptMode || storyPromptMode, {
    allowDeveloperModes: true
  });
  const canGenerateStoryClipAdjustment2 = canGenerateStoryClipAdjustment(_0x313cc5, _0x3096f2, _0x2bb453);
  return "<div class=\"story-clip-adjustment-bar\" data-story-clip-adjustment-bar>\n    <div class=\"story-clip-adjustment-selectors\">\n    <div class=\"story-clip-adjustment-mode\" data-story-clip-adjustment-mode data-story-adjustment-kind=\"mode\">\n      <button type=\"button\" class=\"story-clip-adjustment-mode-trigger\" data-story-action=\"toggle-clip-adjustment-mode\" aria-haspopup=\"listbox\" aria-expanded=\"" + (_0x313cc5?.clipAdjustmentPromptModeOpen === true) + "\" " + (isStoryClipAdjustmentGenerating2 ? "disabled" : "") + ">\n        <strong data-story-clip-adjustment-mode-label>" + escapeHtml(getStoryPromptModeLabel(storyPromptMode2)) + "</strong>\n        <span aria-hidden=\"true\">⌄</span>\n      </button>\n      <div class=\"story-clip-adjustment-mode-menu\" role=\"listbox\" aria-label=\"提示词模式\" " + (_0x313cc5?.clipAdjustmentPromptModeOpen === true ? "" : "hidden") + ">\n        " + STORY_PROMPT_MODE_OPTIONS.map(_0x155573 => "<button type=\"button\" class=\"" + (_0x155573.value === storyPromptMode2 ? "is-selected" : "") + "\" data-story-action=\"select-clip-adjustment-mode\" data-story-clip-adjustment-mode-option=\"" + escapeHtml(_0x155573.value) + "\" role=\"option\" aria-selected=\"" + (_0x155573.value === storyPromptMode2) + "\">" + escapeHtml(_0x155573.label) + "</button>").join("") + "\n      </div>\n    </div>\n    <div class=\"story-clip-adjustment-mode\" data-story-clip-adjustment-mode data-story-adjustment-kind=\"language\">\n      <button type=\"button\" class=\"story-clip-adjustment-mode-trigger\" data-story-action=\"toggle-clip-adjustment-mode\" aria-label=\"语言转换\" aria-haspopup=\"listbox\" aria-expanded=\"" + (_0x313cc5?.clipAdjustmentLanguageOpen === true) + "\" " + (isStoryClipAdjustmentGenerating2 ? "disabled" : "") + ">\n        <strong data-story-clip-adjustment-mode-label>" + escapeHtml(STORY_PROMPT_LANGUAGES.find(_0x51b541 => _0x51b541.value === _0x313cc5?.clipAdjustmentLanguage)?.label || "语言转换") + "</strong><span aria-hidden=\"true\">⌄</span>\n      </button>\n      <div class=\"story-clip-adjustment-mode-menu\" role=\"listbox\" aria-label=\"语言转换\" " + (_0x313cc5?.clipAdjustmentLanguageOpen ? "" : "hidden") + ">\n        " + [{
    value: "",
    label: "保持当前语言"
  }, ...STORY_PROMPT_LANGUAGES].map(_0x5bb582 => "<button type=\"button\" class=\"" + (_0x5bb582.value === (_0x313cc5?.clipAdjustmentLanguage || "") ? "is-selected" : "") + "\" data-story-action=\"select-clip-adjustment-mode\" data-story-clip-adjustment-mode-option=\"" + _0x5bb582.value + "\" role=\"option\" aria-selected=\"" + (_0x5bb582.value === (_0x313cc5?.clipAdjustmentLanguage || "")) + "\">" + _0x5bb582.label + "</button>").join("") + "\n      </div>\n    </div></div>\n    <div class=\"story-clip-adjustment-compose\">\n      <input type=\"text\" data-story-clip-adjustment-instruction maxlength=\"600\" value=\"" + escapeHtml(_0x313cc5?.clipAdjustmentInstruction || "") + "\" placeholder=\"可选：补充这一段还要怎么调整\" aria-label=\"AI 调整说明\" " + (isStoryClipAdjustmentGenerating2 ? "disabled" : "") + ">\n      <button type=\"button\" class=\"story-workbench-action-button\" data-story-action=\"generate-clip-adjustment\" " + (isStoryClipAdjustmentGenerating2 || !canGenerateStoryClipAdjustment2 ? "disabled" : "") + " aria-busy=\"" + isStoryClipAdjustmentGenerating2 + "\">" + (isStoryClipAdjustmentGenerating2 ? renderStoryGenerationSpinner({
    button: true
  }) : "") + (isStoryClipAdjustmentGenerating2 ? "生成中" : "生成") + "</button>\n    </div>\n  </div>";
}
function shouldCloseAdjustmentOnOutsideClick(_0x2625f0, _0x2bb9b9) {
  return _0x2625f0?.clipAdjustmentOpen === true && !_0x2bb9b9?.closest?.(".story-clip-adjustment-control");
}
function shouldClosePromptHistoryOnOutsideClick(_0x5a52e8, _0x3290aa) {
  return _0x5a52e8?.clipPromptHistoryOpen === true && !_0x3290aa?.closest?.("[data-story-clip-prompt-history]");
}
function renderPromptHistoryControl(_0x412d46, _0x38569a) {
  const storyClipPromptHistory = normalizeStoryClipPromptHistory(_0x38569a?.promptHistory);
  if (!storyClipPromptHistory.length) {
    return "";
  }
  const _0x195273 = _0x412d46?.clipPromptHistoryOpen === true;
  return "<div class=\"story-clip-prompt-history\" data-story-clip-prompt-history>\n    <button type=\"button\" class=\"story-clip-prompt-history-trigger\" data-story-action=\"toggle-clip-prompt-history\" aria-label=\"提示词历史\" aria-haspopup=\"dialog\" aria-expanded=\"" + _0x195273 + "\">\n      <svg viewBox=\"0 0 24 24\" fill=\"none\" aria-hidden=\"true\"><path d=\"M3.8 12a8.2 8.2 0 1 0 2.4-5.8L4 8.4M4 4.8v3.6h3.6M12 7.8v4.7l3.1 1.8\"/></svg>\n    </button>\n    <section class=\"story-clip-prompt-history-panel\" data-story-clip-prompt-history-panel role=\"dialog\" aria-label=\"提示词历史\" " + (_0x195273 ? "" : "hidden") + ">\n      <header><strong>提示词历史</strong><span>最近 " + storyClipPromptHistory.length + " 个已确认版本</span></header>\n      <div class=\"story-clip-prompt-history-list\">\n        " + storyClipPromptHistory.map(_0x2f623b => {
    const _0x3d8357 = _0x2f623b.durationSec > 0 ? _0x2f623b.durationSec.toFixed(1) + "s" : "时长未记录";
    const promptHistoryPreview = getPromptHistoryPreview(_0x2f623b.promptHtml) || "空提示词";
    return "<button type=\"button\" class=\"story-clip-prompt-history-item\" data-story-action=\"restore-clip-prompt-history\" data-story-clip-prompt-history-id=\"" + escapeHtml(_0x2f623b.id) + "\" aria-label=\"恢复 " + escapeHtml(getStoryPromptModeLabel(_0x2f623b.promptMode)) + " 历史提示词\">\n            <span class=\"story-clip-prompt-history-item-meta\"><strong>" + escapeHtml(getStoryPromptModeLabel(_0x2f623b.promptMode)) + " · " + _0x3d8357 + "</strong><small>" + escapeHtml(formatPromptHistorySavedAt(_0x2f623b.savedAt)) + "</small></span>\n            <span class=\"story-clip-prompt-history-item-preview\">" + escapeHtml(promptHistoryPreview) + "</span>\n            <span class=\"story-clip-prompt-history-item-action\">恢复</span>\n          </button>";
  }).join("") + "\n      </div>\n    </section>\n  </div>";
}
function renderAdjustmentControl(_0x41f8c8, _0x22395a, _0x387a = null) {
  if (_0x22395a?.promptAdjustment?.candidate) {
    return "";
  }
  const isStoryClipAdjustmentGenerating2 = isStoryClipAdjustmentGenerating(_0x41f8c8, _0x387a, _0x22395a);
  const _0x4ae96a = "<div class=\"story-clip-adjustment-header\">\n    " + renderPromptHistoryControl(_0x41f8c8, _0x22395a) + "\n    <button type=\"button\" class=\"story-clip-adjustment-trigger\" data-story-action=\"toggle-clip-adjustment\" aria-expanded=\"" + (_0x41f8c8?.clipAdjustmentOpen === true) + "\" " + (isStoryClipAdjustmentGenerating2 ? "disabled" : "") + "><span aria-hidden=\"true\">✦</span>AI 调整</button>\n  </div>";
  return "<div class=\"story-clip-adjustment-control\">\n    " + _0x4ae96a + "\n    " + renderAdjustmentBar(_0x41f8c8, _0x22395a, _0x387a) + "\n  </div>";
}
function renderPromptComparison(_0x5e2232) {
  const candidate = _0x5e2232?.promptAdjustment?.candidate;
  if (!candidate) {
    return "";
  }
  const durationSeconds = normalizeDurationSeconds(candidate.sourceDurationSeconds || _0x5e2232?.durationSec || _0x5e2232?.duration);
  const durationSeconds2 = normalizeDurationSeconds(candidate.candidateDurationSeconds || durationSeconds);
  const storyPromptMode = normalizeStoryPromptMode(candidate.sourcePromptMode || _0x5e2232?.promptMode, {
    allowDeveloperModes: true
  });
  const storyPromptMode2 = normalizeStoryPromptMode(candidate.targetPromptMode || storyPromptMode, {
    allowDeveloperModes: true
  });
  const _0x439a6e = _0x1d3212 => _0x1d3212 > 0 ? _0x1d3212.toFixed(1) + "s" : "--";
  return "<div class=\"story-clip-prompt-comparison\" data-story-clip-prompt-comparison>\n    <header>\n      <span>AI 调整完成</span>\n      <strong>选择这个片段要使用的提示词版本</strong>\n    </header>\n    <div class=\"story-clip-prompt-comparison-grid\">\n      <article>\n        <div class=\"story-clip-prompt-version-title\"><strong>原版本 · " + escapeHtml(getStoryPromptModeLabel(storyPromptMode)) + "</strong><span>总时长 " + _0x439a6e(durationSeconds) + "</span></div>\n        <div class=\"story-clip-prompt-version-content\">" + sanitizePromptHtmlForCommit(candidate.sourcePromptHtml) + "</div>\n        <button type=\"button\" data-story-action=\"keep-current-clip-prompt\">保留原版本</button>\n      </article>\n      <article class=\"is-ai-version\">\n        <div class=\"story-clip-prompt-version-title\"><strong>AI 调整后 · " + escapeHtml(getStoryPromptModeLabel(storyPromptMode2)) + "</strong><span>总时长 " + _0x439a6e(durationSeconds2) + "</span></div>\n        <div class=\"story-clip-prompt-version-content\">" + sanitizePromptHtmlForCommit(candidate.promptHtml) + "</div>\n        <div class=\"story-clip-prompt-version-actions\">\n          <button type=\"button\" class=\"story-regenerate-button\" data-story-action=\"regenerate-clip-adjustment\">重新生成</button>\n          <button type=\"button\" class=\"story-workbench-action-button\" data-story-action=\"use-ai-clip-prompt\">使用 AI 版本</button>\n        </div>\n      </article>\n    </div>\n  </div>";
}
function renderPromptSurface(_0x243b4e, _0x1acbee, payload) {
  try {
    const clipInputSurface = getClipInputSurface(_0x243b4e, _0x1acbee, payload);
    const storyClipVideoGenerationParams = resolveStoryClipVideoGenerationParams(payload, _0x243b4e.models.video, _0x243b4e.videoGenerationParams);
    const _0x1fb4a5 = {
      ...(_0x243b4e.videoGenerationParamsByModel || {}),
      [_0x243b4e.models.video]: {
        ...storyClipVideoGenerationParams
      }
    };
    const storyPromptMode = normalizeStoryPromptMode(payload?.promptMode || _0x1acbee?.promptMode || _0x243b4e?.data?.project?.planning?.promptMode, {
      allowDeveloperModes: true
    });
    const _0x4e3193 = isStoryMinimaxH3PromptMode(storyPromptMode) ? normalizeStoryMinimaxH3OfficialTags(payload?.prompt || "") : payload?.prompt || "";
    const _0x59856e = renderStoryClipPromptMentions(_0x4e3193, {
      assets: Array.isArray(_0x243b4e?.data?.assets) ? _0x243b4e.data.assets : [],
      episode: _0x1acbee,
      clipFrames: Array.isArray(_0x243b4e?.data?.clipFrames) ? _0x243b4e.data.clipFrames : []
    });
    const isStoryClipAdjustmentGenerating2 = isStoryClipAdjustmentGenerating(_0x243b4e, _0x1acbee, payload);
    const _0x55cf87 = Boolean(payload?.promptAdjustment?.candidate);
    return "<div class=\"story-video-node-prompt text-prompt-panel\" data-story-clip-prompt-surface>\n      <div class=\"story-clip-prompt-toolbar\">\n        " + renderVideoReferenceBarMarkup({
      ...clipInputSurface,
      attachmentButtonHtml: ""
    }) + "\n        " + renderAdjustmentControl(_0x243b4e, payload, _0x1acbee) + "\n      </div>\n      " + (isStoryClipAdjustmentGenerating2 ? "<div class=\"story-clip-prompt-adjustment-loading\" role=\"status\" aria-live=\"polite\" aria-busy=\"true\">\n            " + renderGenerationSpinner() + "\n            <strong>正在调整当前片段提示词</strong>\n            <span>其他片段不受影响</span>\n          </div>" : _0x55cf87 ? renderPromptComparison(payload) : renderVideoPromptEditorMarkup({
      promptHtml: _0x59856e,
      placeholder: t("aigenVideoNode.prompt.placeholder"),
      attributes: "data-story-clip-prompt"
    })) + "\n      <div class=\"story-clip-model-bar prompt-panel-footer\">\n        " + renderAIGenVideoModelSelectorMarkup({
      modelId: _0x243b4e.models.video,
      provider: _0x243b4e.videoProvider,
      generationParams: storyClipVideoGenerationParams,
      generationParamsByModel: _0x1fb4a5,
      providerProfileId: _0x243b4e.videoProviderProfileId,
      providerProfileIdByModel: _0x243b4e.videoProviderProfileIdByModel,
      referenceCounts: getInputReferenceCounts(payload),
      showSchemaControls: true,
      className: "story-clip-video-model-selector",
      runningHubWorkflowAllowedModelIds: STORY_WORKSPACE_RUNNINGHUB_WORKFLOW_MODEL_IDS
    }) + "\n        <span class=\"story-clip-provider-profile-control\" data-story-video-provider-profile></span>\n        <div class=\"story-clip-generation-actions\">\n          " + renderSelectionControls(_0x243b4e, _0x1acbee, payload) + "\n        </div>\n      </div>\n    </div>";
  } catch (error_27a657) {
    return "<div class=\"story-inline-error\">" + escapeHtml(error_27a657?.message || "当前模型输入槽不可用") + "</div>";
  }
}
function renderVideoResultSwitchButton(_0x48d650, _0x18f306) {
  const _0x557006 = _0x48d650 === "previous";
  const _0x2b745f = _0x557006 ? "previous-video-result" : "next-video-result";
  const _0x2aef4c = _0x557006 ? "切换到上一个历史视频" : "切换到下一个历史视频";
  const _0x41db9c = _0x557006 ? "story-video-result-switch--previous" : "story-video-result-switch--next";
  const _0x1c30af = _0x557006 ? "m6.5 14.5 5.5-5.5 5.5 5.5" : "m6.5 9.5 5.5 5.5 5.5-5.5";
  return "<button type=\"button\" class=\"story-appearance-arrow story-video-result-switch " + _0x41db9c + "\" data-story-action=\"" + _0x2b745f + "\" data-story-clip-id=\"" + escapeHtml(_0x18f306?.id) + "\" aria-label=\"" + _0x2aef4c + "\"><svg class=\"story-appearance-arrow-icon\" viewBox=\"0 0 24 24\" fill=\"none\" aria-hidden=\"true\"><path d=\"" + _0x1c30af + "\"/></svg></button>";
}
function renderVideoPlaybackControls(_0x172800, _0x2b52e0) {
  const _0x448946 = escapeHtml(_0x172800?.id);
  return renderWorkspaceVideoPlaybackControls({
    label: "视频",
    playLabel: "播放视频",
    playTitle: "播放视频",
    controlsAttributes: {
      "data-story-video-controls": true
    },
    playAttributes: {
      "data-story-video-play": true
    },
    currentTimeAttributes: {
      "data-story-video-time-current": true
    },
    progressAttributes: {
      "data-story-video-progress": true
    },
    progressFillAttributes: {
      "data-story-video-progress-fill": true
    },
    totalTimeAttributes: {
      "data-story-video-time-total": true
    },
    volumeAttributes: {
      "data-story-video-volume": true
    },
    volumeToggleAttributes: {
      "data-story-video-volume-toggle": true
    },
    slots: {
      beforeVolume: "<button type=\"button\" class=\"video-snap-btn story-video-snap-btn\" data-story-action=\"capture-video-frame\" data-story-clip-id=\"" + _0x448946 + "\" data-story-video-result-index=\"" + _0x2b52e0 + "\" aria-label=\"获取当前帧\" title=\"获取当前帧\">\n        " + renderStoryKeyframeIcon() + "\n      </button>\n      <button type=\"button\" class=\"video-snap-btn story-video-snap-btn story-video-clip-btn\" data-story-action=\"trim-video\" data-story-clip-id=\"" + _0x448946 + "\" data-story-video-result-index=\"" + _0x2b52e0 + "\" aria-label=\"裁剪视频\" title=\"裁剪视频\">\n        " + VIDEO_CLIP_ICON_SVG + "\n      </button>"
    }
  });
}
function renderVideoPreview(_0x2ca97e, {
  isGenerating = false
} = {}) {
  const videoResults = getVideoResults(_0x2ca97e);
  const activeVideoResultIndex = getActiveVideoResultIndex(_0x2ca97e, videoResults);
  const _0x3bc221 = videoResults[activeVideoResultIndex] || {};
  const videoResultUrl = resolveVideoResultUrl(_0x3bc221);
  const _0x218ab8 = normalizeText(_0x2ca97e?.generation?.status).toLowerCase();
  const _0xf584bd = isGenerating || ["pending", "queued", "recovering", "running", "submitting"].includes(_0x218ab8);
  if (_0xf584bd) {
    return "<div class=\"story-video-empty story-video-loading\" role=\"status\" aria-live=\"polite\" aria-busy=\"true\">\n      " + renderGenerationSpinner() + "\n      <strong>视频生成中</strong>\n      <p>正在等待生成结果，完成后会自动显示。</p>\n    </div>";
  }
  if (videoResultUrl) {
    const _0x33645a = videoResults.length > 1;
    return "<div class=\"story-video-result\" data-story-video-result-index=\"" + activeVideoResultIndex + "\">\n      <div class=\"story-video-stage\">\n        " + (_0x33645a ? renderVideoResultSwitchButton("previous", _0x2ca97e) : "") + "\n        <video data-story-video-player data-story-video-url=\"" + escapeHtml(videoResultUrl) + "\" playsinline preload=\"auto\"></video>\n        " + (_0x33645a ? renderVideoResultSwitchButton("next", _0x2ca97e) : "") + "\n        " + renderVideoPlaybackControls(_0x2ca97e, activeVideoResultIndex) + "\n      </div>\n      <div class=\"story-video-result-meta\"><strong>视频结果</strong><span>" + (activeVideoResultIndex + 1) + "/" + videoResults.length + "</span></div>\n    </div>";
  }
  const error = _0x2ca97e?.generation?.error || "";
  const _0x20369c = error ? "story-video-empty story-video-error" : "story-video-empty";
  return "<div class=\"" + _0x20369c + "\">\n    <strong>视频结果</strong>\n    <p>" + escapeHtml(error || "生成完成后将在这里预览本片段视频。") + "</p>\n  </div>";
}
function renderTimeline(_0x5c7d8c, _0x233a59, {
  selectionMode = false,
  selectedClipIds = [],
  pendingDeleteClipId = "",
  generatingClipIds = [],
  adjustingClipIds = [],
  modelId = "",
  generationParams = {}
} = {}) {
  const _0x3f8775 = Array.isArray(_0x5c7d8c?.clips) ? _0x5c7d8c.clips : [];
  const set = new Set((Array.isArray(selectedClipIds) ? selectedClipIds : []).map(_0x43bf9d => normalizeText(_0x43bf9d)));
  const set2 = new Set((Array.isArray(generatingClipIds) ? generatingClipIds : []).map(_0x144b39 => normalizeText(_0x144b39)).filter(Boolean));
  return "<div class=\"story-clip-timeline " + (selectionMode ? "is-selection-mode" : "") + "\">\n    <div class=\"story-clip-timeline-header\">\n      <span>" + escapeHtml(_0x5c7d8c?.duration || "--:--") + "</span>\n      <small>" + (selectionMode ? "点击片段选择需要生成的视频" : "点击片段切换提示词和视频结果") + "</small>\n    </div>\n    <div class=\"story-clip-strip\" data-story-marquee-surface=\"clips\">\n      " + _0x3f8775.map((_0x1e466e, _0x17c341) => {
    const text = normalizeText(_0x1e466e.id);
    const _0x4bbe39 = adjustingClipIds.includes(text);
    const videoResults = getVideoResults(_0x1e466e);
    const _0x3e7cc7 = renderTimelineVideoThumbnail(_0x1e466e);
    const _0x5f12da = normalizeText(_0x1e466e?.generation?.status).toLowerCase();
    const _0x57c0de = set2.has(text) || ["pending", "queued", "recovering", "running", "submitting"].includes(_0x5f12da);
    const _0x1edf99 = set.has(text);
    const _0x40aae9 = !_0x57c0de && normalizeText(pendingDeleteClipId) === text;
    const _0x3a553d = "<div class=\"story-clip-card-shell" + (_0x57c0de ? " is-generating" : "") + (_0x40aae9 ? " is-delete-confirming" : "") + "\" data-story-video-history=\"" + (videoResults.length > 1) + "\" data-story-clip-id=\"" + escapeHtml(_0x1e466e.id) + "\">\n          <button type=\"button\" class=\"story-clip-card " + (_0x1e466e.id === _0x233a59 ? "is-selected" : "") + " " + (selectionMode ? "is-selection-mode" : "") + " " + (_0x1edf99 ? "is-checked" : "") + (_0x3e7cc7 ? " has-video-thumbnail" : "") + "\" data-story-clip-id=\"" + escapeHtml(_0x1e466e.id) + "\" data-story-marquee-item data-story-marquee-id=\"" + escapeHtml(_0x1e466e.id) + "\" aria-pressed=\"" + (selectionMode ? String(_0x1edf99) : "false") + "\" aria-busy=\"" + _0x57c0de + "\">\n            " + (selectionMode && !_0x57c0de ? "<span class=\"story-asset-select-indicator story-clip-select-indicator\" aria-hidden=\"true\">" + (_0x1edf99 ? "✓" : "") + "</span>" : "") + "\n            " + (_0x3e7cc7 ? "<span class=\"story-clip-card-media\" aria-hidden=\"true\">" + _0x3e7cc7 + "</span>" : "") + "\n            <span class=\"story-clip-card-copy\"><strong>片段" + escapeHtml(String(_0x1e466e.number || _0x17c341 + 1).padStart(2, "0")) + "</strong><small data-story-clip-duration=\"" + escapeHtml(_0x1e466e.id) + "\">" + escapeHtml(formatStoryClipVideoGenerationDuration(_0x1e466e, modelId, generationParams)) + "</small></span>\n          </button>\n          " + (_0x4bbe39 && !_0x57c0de ? "<span class=\"story-clip-card-adjusting generation-loading-surface\" role=\"status\" aria-busy=\"true\" aria-label=\"正在调整提示词\"><span class=\"generation-loading-shimmer\" aria-hidden=\"true\"></span><span class=\"generation-loading-label\">正在调整提示词</span></span>" : "") + "\n          " + (_0x57c0de ? "<span class=\"story-clip-card-loading generation-loading-surface\" role=\"status\" aria-busy=\"true\" aria-label=\"片段 " + escapeHtml(_0x1e466e.number) + " 视频生成中\"><span class=\"generation-loading-shimmer\" aria-hidden=\"true\"></span><span class=\"generation-loading-label\">视频生成中</span></span>" : selectionMode || _0x4bbe39 ? "" : renderWorkspaceCardDeleteControl({
      className: "story-clip-delete-trigger",
      ariaLabel: "删除片段 " + _0x1e466e.number + "：" + (_0x1e466e.title || "未命名片段"),
      actionAttributes: {
        "data-story-action": "request-delete-clip",
        "data-story-clip-delete-id": _0x1e466e.id,
        hidden: _0x40aae9
      }
    }) + "\n          <div class=\"story-project-delete-confirm story-clip-delete-confirm\" " + (_0x40aae9 ? "" : "hidden") + " aria-label=\"确认删除片段 " + escapeHtml(_0x1e466e.number) + "\">\n            <button type=\"button\" class=\"confirm-btn confirm-cancel\" data-story-action=\"cancel-delete-clip\" data-story-clip-delete-id=\"" + escapeHtml(_0x1e466e.id) + "\">取消</button>\n            <button type=\"button\" class=\"confirm-btn confirm-ok\" data-story-action=\"confirm-delete-clip\" data-story-clip-delete-id=\"" + escapeHtml(_0x1e466e.id) + "\">删除</button>\n          </div>") + "\n        </div>";
    if (_0x17c341 >= _0x3f8775.length - 1) {
      return _0x3a553d;
    }
    const _0x243033 = _0x3f8775[_0x17c341 + 1];
    return _0x3a553d + "<button type=\"button\" class=\"story-clip-insert-button\" data-story-insert-after-clip-id=\"" + escapeHtml(_0x1e466e.id) + "\" aria-label=\"在片段 " + escapeHtml(_0x1e466e.number) + " 和片段 " + escapeHtml(_0x243033?.number) + " 之间新增片段\"><span aria-hidden=\"true\">+</span></button>";
  }).join("") + "\n    </div>\n  </div>";
}
function renderEpisode(_0x278a74 = {}, _0x26df66 = null, _0x12168c = null) {
  const selectedEpisode = _0x26df66 || getSelectedEpisode(_0x278a74);
  const selectedClip = _0x12168c || getSelectedClip(_0x278a74, selectedEpisode);
  const _0x4e223c = Array.isArray(_0x278a74?.data?.assets) ? _0x278a74.data.assets : [];
  const _0x24cc9d = Array.isArray(_0x278a74?.data?.clipFrames) ? _0x278a74.data.clipFrames : [];
  const storyVideoReplicationClipVoiceAssetIds = resolveStoryVideoReplicationClipVoiceAssetIds(_0x278a74?.data, selectedClip);
  return {
    get referenceCounts() {
      return getUsedReferenceCounts(selectedClip, {
        assets: _0x4e223c,
        episode: selectedEpisode,
        clipFrames: _0x24cc9d,
        voiceAssetIds: storyVideoReplicationClipVoiceAssetIds
      });
    },
    get referenceSummary() {
      return renderReferenceSummary(selectedClip, {
        assets: _0x4e223c,
        episode: selectedEpisode,
        clipFrames: _0x24cc9d,
        voiceAssetIds: storyVideoReplicationClipVoiceAssetIds
      });
    },
    get referenceBar() {
      return renderVideoReferenceBarMarkup({
        ...getClipInputSurface(_0x278a74, selectedEpisode, selectedClip),
        attachmentButtonHtml: ""
      });
    },
    get selectionControls() {
      return renderSelectionControls(_0x278a74, selectedEpisode, selectedClip);
    },
    get adjustmentBar() {
      return renderAdjustmentBar(_0x278a74, selectedClip, selectedEpisode);
    },
    get adjustmentControl() {
      return renderAdjustmentControl(_0x278a74, selectedClip, selectedEpisode);
    },
    get promptSurface() {
      return renderPromptSurface(_0x278a74, selectedEpisode, selectedClip);
    },
    get videoPreview() {
      const generationState = getGenerationState(_0x278a74, selectedEpisode);
      return renderVideoPreview(selectedClip, {
        isGenerating: generationState.generatingClipIds.includes(normalizeText(selectedClip?.id))
      });
    },
    get videoResults() {
      return getVideoResults(selectedClip);
    },
    get activeVideoResultIndex() {
      return getActiveVideoResultIndex(selectedClip);
    },
    get videoHistoryMenu() {
      return renderVideoHistoryMenu(selectedClip);
    },
    getAdjacentVideoResultIndex(_0x1c1104) {
      return getAdjacentVideoResultIndex(selectedClip, _0x1c1104);
    },
    get timeline() {
      const generationState = getGenerationState(_0x278a74, selectedEpisode);
      return renderTimeline(selectedEpisode, selectedClip?.id, {
        selectionMode: _0x278a74?.clipSelectionMode,
        selectedClipIds: _0x278a74?.selectedClipGenerationIds,
        pendingDeleteClipId: _0x278a74?.pendingDeleteClipId,
        generatingClipIds: generationState.generatingClipIds,
        adjustingClipIds: (selectedEpisode?.clips || []).filter(_0x33d6aa => isStoryClipAdjustmentGenerating(_0x278a74, selectedEpisode, _0x33d6aa)).map(_0xba8b4d => _0xba8b4d.id),
        modelId: _0x278a74?.models?.video,
        generationParams: _0x278a74?.videoGenerationParams
      });
    }
  };
}
function createRuntime({
  state: _0x1d31a5,
  projectAdapter = {},
  generationAdapter = {},
  projectionAdapter = {}
} = {}) {
  if (!_0x1d31a5 || typeof _0x1d31a5 !== "object") {
    throw new Error("[storyClipProduction] state is required");
  }
  if (typeof projectAdapter.createToken !== "function") {
    throw new Error("[storyClipProduction] projectAdapter.createToken is required");
  }
  if (typeof generationAdapter.createController !== "function") {
    throw new Error("[storyClipProduction] generationAdapter.createController is required");
  }
  const _0x388f3a = generationAdapter.controllers instanceof Map ? generationAdapter.controllers : new Map();
  const map = new Map();
  const _0x4f4720 = _0x4c662e => projectAdapter.isLive?.(_0x4c662e) !== false;
  const _0x5ed8ab = _0xcf2492 => projectAdapter.isCurrent?.(_0xcf2492) !== false;
  const _0x5edcd9 = (_0x219c4e, _0x13ab9, _0x4d24f6) => [_0x219c4e?.projectId, _0x13ab9?.id, _0x4d24f6?.id].map(normalizeText).join(":");
  const _0x1aabc3 = (_0x56f8ae, _0x11f535) => [_0x56f8ae?.projectId, _0x11f535?.id].map(normalizeText).join(":");
  const _0x5e0a5b = () => {
    if (projectionAdapter.refreshGeneration?.() === true) {
      return true;
    }
    projectionAdapter.render?.();
    return false;
  };
  function _0x5b0951({
    episode: _0x3318e9,
    clip: _0x52ed5b,
    projectToken: _0x55a971
  }) {
    return {
      ok: false,
      cancelled: true,
      reason: "batch-cancelled",
      projectToken: _0x55a971,
      episodeId: _0x3318e9?.id || "",
      clipId: _0x52ed5b?.id || ""
    };
  }
  function _0x451f92({
    episode: _0x5d4cb7,
    clip: _0x4c16a1,
    displayedClip: _0x3b8e9a,
    projectToken: _0x4c4b9f
  }) {
    const _0x4453dc = generationAdapter.resolvePrompt?.({
      state: _0x1d31a5,
      episode: _0x5d4cb7,
      clip: _0x4c16a1,
      displayedClip: _0x3b8e9a,
      projectToken: _0x4c4b9f
    }) || {};
    const _0x551bcc = generationAdapter.resolveSettings?.({
      state: _0x1d31a5,
      episode: _0x5d4cb7,
      clip: _0x4c16a1,
      projectToken: _0x4c4b9f
    }) || {};
    return {
      projectId: _0x4c4b9f.projectId,
      episodeId: _0x5d4cb7.id,
      modelId: _0x551bcc.modelId,
      provider: _0x551bcc.provider,
      providerProfileId: _0x551bcc.providerProfileId,
      prompt: _0x4453dc.prompt,
      generationParams: _0x551bcc.generationParams,
      inputs: _0x4c16a1.inputs,
      assetInputRefs: _0x4453dc.assetInputRefs
    };
  }
  function _0x22cadd() {
    const selectedEpisode = getSelectedEpisode(_0x1d31a5);
    const selectedClip = getSelectedClip(_0x1d31a5, selectedEpisode);
    const _0x43acb4 = _0x1d31a5.clipSelectionMode ? selectBatchTargets(selectedEpisode?.clips, _0x1d31a5.selectedClipGenerationIds) : [selectedClip];
    if (!selectedEpisode || !_0x43acb4[0]) {
      throw new Error("请先选择片段");
    }
    const _0x34f629 = _0x451f92({
      episode: selectedEpisode,
      clip: _0x43acb4[0],
      displayedClip: selectedClip,
      projectToken: projectAdapter.createToken()
    });
    return buildStoryClipVideoPayload(_0x34f629);
  }
  async function _0x315d4a({
    episode: _0x3d014e,
    clip: _0x5295eb,
    displayedClip: _0x4d347a,
    projectToken: _0x49edb8,
    batch = null,
    batchRun = null
  }) {
    if (batchRun?.cancelRequested) {
      return _0x5b0951({
        episode: _0x3d014e,
        clip: _0x5295eb,
        projectToken: _0x49edb8
      });
    }
    const _0x11467e = _0x5edcd9(_0x49edb8, _0x3d014e, _0x5295eb);
    if (!_0x3d014e || !_0x5295eb || getGenerationState(_0x1d31a5, _0x3d014e).generatingClipIds.includes(normalizeText(_0x5295eb.id)) || getRecoverableStoryClipVideoTask(_0x5295eb) || _0x388f3a.has(_0x11467e)) {
      return {
        ok: false,
        reason: "unavailable"
      };
    }
    let _0x4868b7 = null;
    let _0x10d22b = "";
    let _0x30bbd7 = "";
    try {
      const _0x46edf3 = _0x451f92({
        episode: _0x3d014e,
        clip: _0x5295eb,
        displayedClip: _0x4d347a,
        projectToken: _0x49edb8
      });
      if (!normalizeText(_0x46edf3.prompt)) {
        return {
          ok: false,
          reason: "empty-prompt"
        };
      }
      const _0x31f546 = _0x46edf3;
      _0x10d22b = normalizeText(_0x31f546.modelId);
      _0x30bbd7 = normalizeText(_0x31f546.provider);
      const text = normalizeText(await generationAdapter.resolveInstallId?.({
        state: _0x1d31a5,
        episode: _0x3d014e,
        clip: _0x5295eb,
        projectToken: _0x49edb8,
        modelId: _0x10d22b,
        provider: _0x30bbd7
      }));
      if (batchRun?.cancelRequested) {
        return _0x5b0951({
          episode: _0x3d014e,
          clip: _0x5295eb,
          projectToken: _0x49edb8
        });
      }
      _0x4868b7 = generationAdapter.createController({
        state: _0x1d31a5,
        episode: _0x3d014e,
        clip: _0x5295eb,
        projectToken: _0x49edb8,
        batch: batch
      });
      if (!_0x4868b7 || typeof _0x4868b7.generate !== "function") {
        throw new Error("story clip generation controller is unavailable");
      }
      _0x388f3a.set(_0x11467e, _0x4868b7);
      batchRun?.controllers.add(_0x4868b7);
      if (batchRun?.cancelRequested) {
        return _0x5b0951({
          episode: _0x3d014e,
          clip: _0x5295eb,
          projectToken: _0x49edb8
        });
      }
      projectAdapter.register?.(_0x49edb8);
      if (_0x5ed8ab(_0x49edb8)) {
        setClipGenerationRunning(_0x1d31a5, _0x5295eb.id, true);
        _0x5e0a5b();
      }
      const _0x5166dd = await _0x4868b7.generate({
        ..._0x46edf3,
        installId: text
      });
      if (!_0x4f4720(_0x49edb8)) {
        return {
          ok: false,
          reason: "stale-project",
          modelId: _0x10d22b,
          provider: _0x30bbd7
        };
      }
      const _0x4543b2 = normalizeText(_0x5166dd?.status).toLowerCase();
      if (batchRun?.cancelRequested && (_0x5166dd?.ok === false || ["cancelled", "canceled", "paused"].includes(_0x4543b2))) {
        return _0x5b0951({
          episode: _0x3d014e,
          clip: _0x5295eb,
          projectToken: _0x49edb8
        });
      }
      if (_0x5166dd?.ok === false || ["cancelled", "canceled", "error", "failed"].includes(_0x4543b2)) {
        const error = _0x5166dd?.error;
        const _0x26c385 = error instanceof Error ? error : new Error(normalizeText(error?.message || error) || "片段视频生成失败");
        return {
          ok: false,
          type: "single-failed",
          error: _0x26c385,
          projectToken: _0x49edb8,
          episodeId: _0x3d014e.id,
          clipId: _0x5295eb.id,
          modelId: _0x10d22b,
          provider: _0x30bbd7
        };
      }
      await projectionAdapter.persist?.({
        immediate: true
      });
      return {
        ok: true,
        type: "single-complete",
        result: _0x5166dd,
        projectToken: _0x49edb8,
        episodeId: _0x3d014e.id,
        clipId: _0x5295eb.id,
        modelId: _0x10d22b,
        provider: _0x30bbd7
      };
    } catch (error_3deb37) {
      if (!_0x4f4720(_0x49edb8)) {
        return {
          ok: false,
          reason: "stale-project",
          modelId: _0x10d22b,
          provider: _0x30bbd7
        };
      }
      if (batchRun?.cancelRequested) {
        return _0x5b0951({
          episode: _0x3d014e,
          clip: _0x5295eb,
          projectToken: _0x49edb8
        });
      }
      return {
        ok: false,
        type: "single-failed",
        error: error_3deb37,
        projectToken: _0x49edb8,
        episodeId: _0x3d014e?.id || "",
        clipId: _0x5295eb?.id || "",
        modelId: _0x10d22b,
        provider: _0x30bbd7
      };
    } finally {
      if (_0x4868b7 && _0x388f3a.get(_0x11467e) === _0x4868b7) {
        _0x388f3a.delete(_0x11467e);
      }
      if (_0x4868b7) {
        batchRun?.controllers.delete(_0x4868b7);
      }
      if (_0x4868b7 && _0x5ed8ab(_0x49edb8)) {
        setClipGenerationRunning(_0x1d31a5, _0x5295eb?.id, false);
        _0x5e0a5b();
      }
    }
  }
  async function _0x425529({
    episode: _0xb11c78,
    targets: _0x5752d6,
    projectToken: _0x225b95
  }) {
    const set = new Set(_0x5752d6.map(_0x298313 => normalizeText(_0x298313?.id)).filter(Boolean));
    const _0x464dd2 = projectAdapter.createBatch?.("clip-videos", {
      episodeId: _0xb11c78.id,
      total: _0x5752d6.length,
      completed: 0,
      targetClipIds: [...set],
      pendingClipIds: [...set],
      label: "批量生成 0/" + _0x5752d6.length
    }) || {
      id: "clip-videos:" + normalizeText(_0x225b95?.projectId) + ":" + Date.now(),
      type: "clip-videos",
      episodeId: _0xb11c78.id,
      total: _0x5752d6.length,
      completed: 0
    };
    const _0x583bd2 = {
      batch: _0x464dd2,
      projectToken: _0x225b95,
      episodeId: normalizeText(_0xb11c78.id),
      controllers: new Set(),
      cancelRequested: false
    };
    const _0x38c325 = _0x1aabc3(_0x225b95, _0xb11c78);
    map.set(_0x38c325, _0x583bd2);
    setEpisodeBatchRunning(_0x1d31a5, _0xb11c78.id, true, "批量生成 0/" + _0x5752d6.length, {
      batchId: _0x464dd2.id,
      cancelRequested: false
    });
    let _0x5bf158 = 0;
    let _0x2fd937 = 0;
    let _0x390d70 = 0;
    let _0x7e953d = null;
    let _0x3e321a = false;
    _0x5e0a5b();
    try {
      await runBatch(_0x5752d6, _0x2507e7 => _0x315d4a({
        episode: _0xb11c78,
        clip: _0x2507e7,
        displayedClip: null,
        projectToken: _0x225b95,
        batch: _0x464dd2,
        batchRun: _0x583bd2
      }), {
        onProgress: ({
          completed: _0x12c29e,
          total: _0x57d8ce,
          target: _0x548e21,
          result: _0x50a5c8
        }) => {
          if (!_0x4f4720(_0x225b95)) {
            return;
          }
          set.delete(normalizeText(_0x548e21?.id));
          const _0x1bd646 = _0x583bd2.cancelRequested ? "正在停止批量生成 · 已结束 " + _0x12c29e + "/" + _0x57d8ce : "批量生成 " + _0x12c29e + "/" + _0x57d8ce;
          projectAdapter.syncBatch?.(_0x225b95, _0x464dd2, {
            completed: _0x12c29e,
            pendingClipIds: [...set],
            cancelRequested: _0x583bd2.cancelRequested,
            label: _0x1bd646
          });
          if (_0x50a5c8?.ok) {
            _0x5bf158 += 1;
          } else if (_0x50a5c8?.cancelled || _0x50a5c8?.reason === "batch-cancelled") {
            _0x390d70 += 1;
          } else {
            _0x2fd937 += 1;
            _0x7e953d ||= _0x50a5c8;
            if (!_0x3e321a && _0x50a5c8?.error) {
              _0x3e321a = projectionAdapter.present?.({
                type: "provider-error",
                error: _0x50a5c8.error,
                modelId: _0x50a5c8.modelId,
                provider: _0x50a5c8.provider
              }) === true;
            }
          }
          if (_0x5ed8ab(_0x225b95)) {
            setEpisodeBatchRunning(_0x1d31a5, _0xb11c78.id, true, _0x1bd646, {
              batchId: _0x464dd2.id,
              cancelRequested: _0x583bd2.cancelRequested
            });
            _0x5e0a5b();
          }
        }
      });
    } finally {
      if (map.get(_0x38c325) === _0x583bd2) {
        map.delete(_0x38c325);
      }
      if (_0x5ed8ab(_0x225b95)) {
        setEpisodeBatchRunning(_0x1d31a5, _0xb11c78.id, false);
        await projectionAdapter.persist?.({
          immediate: true
        });
        _0x5e0a5b();
      }
    }
    if (!_0x4f4720(_0x225b95)) {
      return false;
    }
    projectionAdapter.present?.({
      type: "batch-complete",
      projectToken: _0x225b95,
      episodeId: _0xb11c78.id,
      clipId: _0x5752d6[0]?.id || "",
      succeeded: _0x5bf158,
      failed: _0x2fd937,
      cancelled: _0x390d70,
      cancelRequested: _0x583bd2.cancelRequested,
      firstFailure: _0x7e953d,
      suppressToast: _0x3e321a
    });
    return _0x5bf158 > 0;
  }
  async function _0x59f830() {
    const selectedEpisode = getSelectedEpisode(_0x1d31a5);
    const text = normalizeText(selectedEpisode?.id);
    const token = projectAdapter.createToken();
    const _0x22720d = _0x1aabc3(token, selectedEpisode);
    let _0x2c13ae = map.get(_0x22720d);
    if (!_0x2c13ae) {
      const _0x38bc34 = _0x1d31a5.clipBatchGenerationByEpisode?.[text];
      const _0x3bc853 = _0x22720d + ":";
      const set = new Set([..._0x388f3a.entries()].filter(([_0x1d0e5e]) => normalizeText(_0x1d0e5e).startsWith(_0x3bc853)).map(([, _0x4e4358]) => _0x4e4358));
      if (!_0x38bc34?.batchId || !set.size) {
        return false;
      }
      _0x2c13ae = {
        batch: {
          id: _0x38bc34.batchId,
          type: "clip-videos",
          episodeId: text
        },
        projectToken: token,
        episodeId: text,
        controllers: set,
        cancelRequested: _0x38bc34.cancelRequested === true
      };
    }
    if (!_0x2c13ae || _0x2c13ae.cancelRequested) {
      return false;
    }
    _0x2c13ae.cancelRequested = true;
    const _0x20482c = "正在停止批量生成";
    projectAdapter.syncBatch?.(_0x2c13ae.projectToken, _0x2c13ae.batch, {
      type: "clip-videos-stopped",
      cancelRequested: true,
      pendingClipIds: [],
      label: _0x20482c
    });
    if (_0x5ed8ab(_0x2c13ae.projectToken)) {
      setEpisodeBatchRunning(_0x1d31a5, text, true, _0x20482c, {
        batchId: _0x2c13ae.batch.id,
        cancelRequested: true
      });
      _0x5e0a5b();
    }
    await Promise.allSettled([..._0x2c13ae.controllers].map(_0x1d0002 => {
      if (typeof _0x1d0002?.cancel === "function") {
        return _0x1d0002.cancel();
      }
      return _0x1d0002?.pause?.();
    }));
    return true;
  }
  async function _0x5d66ac() {
    const selectedEpisode = getSelectedEpisode(_0x1d31a5);
    const generationState = getGenerationState(_0x1d31a5, selectedEpisode);
    if (generationState.isBatchGenerating) {
      return false;
    }
    const selectedClip = getSelectedClip(_0x1d31a5, selectedEpisode);
    const _0x36b8c8 = _0x1d31a5.clipSelectionMode ? selectBatchTargets(selectedEpisode?.clips, _0x1d31a5.selectedClipGenerationIds) : [];
    if (_0x1d31a5.clipSelectionMode && _0x36b8c8.length > 1) {
      if (generationState.busy) {
        return false;
      }
      return _0x425529({
        episode: selectedEpisode,
        targets: _0x36b8c8,
        projectToken: projectAdapter.createToken()
      });
    }
    const _0x28f986 = _0x1d31a5.clipSelectionMode ? _0x36b8c8[0] : selectedClip;
    if (!_0x28f986) {
      projectionAdapter.present?.({
        type: "selection-missing"
      });
      return false;
    }
    const token = projectAdapter.createToken();
    const response_1d82b8 = await _0x315d4a({
      episode: selectedEpisode,
      clip: _0x28f986,
      displayedClip: selectedClip,
      projectToken: token
    });
    if (response_1d82b8.reason === "empty-prompt") {
      projectionAdapter.present?.({
        ...response_1d82b8,
        type: "empty-prompt"
      });
      return false;
    }
    if (response_1d82b8.type) {
      projectionAdapter.present?.(response_1d82b8);
    }
    return response_1d82b8.ok === true;
  }
  return Object.freeze({
    generateSelection: _0x5d66ac,
    previewSelection: _0x22cadd,
    cancelBatch: _0x59f830
  });
}
export const storyClipProduction = Object.freeze({
  createRuntime: createRuntime,
  getAdjacentClipId: getAdjacentClipId,
  getInputReferenceCounts: getInputReferenceCounts,
  removeVideoResult: removeVideoResult,
  renderTimelineVideoThumbnail: renderTimelineVideoThumbnail,
  selectBatchTargets: selectBatchTargets,
  runBatch: runBatch,
  getGenerationState: getGenerationState,
  setClipGenerationRunning: setClipGenerationRunning,
  setEpisodeBatchRunning: setEpisodeBatchRunning,
  shouldCloseAdjustmentOnOutsideClick: shouldCloseAdjustmentOnOutsideClick,
  shouldClosePromptHistoryOnOutsideClick: shouldClosePromptHistoryOnOutsideClick,
  renderEpisode: renderEpisode
});
