import { createStoryAssetPaidRerunChoiceGate, getStoryAssetExperimentalDraftDisplay, getStoryAssetModelChangeRerunKinds, getStoryAssetPaidRerunBlockedBatches, getStoryAssetPaidRerunBlockedLanes, isStoryAssetLocalQualityRevalidationDraft, isStoryAssetPlannedContinuationDraft } from "./storyAssetExtractionDraft.js";
import { runStoryAssetExtractionToCompletion } from "./storyAssetExtractionRunner.js";
import { attachUploadedStoryAssetsToEpisodes } from "./storyScriptImport.js";
import { resolveStoryStyleSelection } from "./storyStyleCatalog.js";
import { clearStoryPlanningForRebuild, compileStoryEpisodeScripts, mergeStoryPlanningAssets } from "./storyPlanningData.js";
import { normalizeStoryAspectRatio, normalizeStoryProjectPlanning, resolveStoryTextProviderProfileId } from "./storyProjectPlanning.js";
import { syncStoryPromptModeForVideoModel } from "./storyVideoGenerationSettings.js";
import { buildStoryBackgroundTaskId } from "./storyBackgroundTasks.js";
import { isStoryAssetExtractionOperation } from "./storyPlanningTaskState.js";
import { createStoryAssetExtractionDeveloperDiagnostics } from "./storyWorkspaceDeveloperDiagnostics.js";
import { STORY_VIDEO_REPLICATION_UNIFIED_ASSET_MAX_OUTPUT_TOKENS, buildStoryVideoReplicationAssetExtractionProject, markStoryVideoReplicationAssetLocalizationComplete, shouldUseStoryVideoReplicationUnifiedAssetLocalization } from "./storyVideoReplication.js";
import { captureStoryReplicationAssetSources, getStoryReplicationBindingError } from "./storyReplicationReplacement.js";
import { buildMissingStoryAssetImageWarning, getMissingStoryAssetImages } from "./storyAssetSettingsWorkspacePresentation.js";
import { isStoryReplicationPromptStale } from "./storyReplicationPromptFreshness.js";
function normalizeText(_0x3d4db9) {
  return String(_0x3d4db9 ?? "").trim();
}
function cloneData(_0x1dba89) {
  return JSON.parse(JSON.stringify(_0x1dba89));
}
export function getStoryAssetBreakdownEpisodes(_0x1201c4 = {}) {
  const _0x542198 = Array.isArray(_0x1201c4.assetBreakdownEpisodes) && _0x1201c4.assetBreakdownEpisodes.length ? _0x1201c4.assetBreakdownEpisodes : _0x1201c4.data?.episodes;
  return (Array.isArray(_0x542198) ? _0x542198 : []).map((_0x4f212f, _0x58c18e) => ({
    id: normalizeText(_0x4f212f?.id) || "episode-" + (_0x58c18e + 1),
    number: Math.max(1, Math.trunc(Number(_0x4f212f?.number) || _0x58c18e + 1)),
    synopsis: normalizeText(_0x4f212f?.synopsis || _0x4f212f?.script?.fullText)
  }));
}
export function isStoryAssetExperimentalExtractionAvailable(_0x35f899 = globalThis.window) {
  return _0x35f899?.DEV_MODE === true;
}
export function shouldUseStoryAssetBatchedExtraction(_0x392b1e = {}, {
  batchedAgentAvailable = false,
  forceSingleRequest = false,
  explicitExperimental = false
} = {}) {
  if (forceSingleRequest) {
    return false;
  }
  if (!explicitExperimental) {
    return false;
  }
  if (!batchedAgentAvailable) {
    return false;
  }
  return Array.isArray(_0x392b1e?.episodes);
}
export function shouldUseStoryAssetParallelExtraction({
  parallelAgentAvailable = false,
  forceSingleRequest = false,
  explicitExperimental = false
} = {}) {
  return parallelAgentAvailable && !forceSingleRequest && !explicitExperimental;
}
export function createStoryAssetExtractionWorkspaceController({
  state: _0x36a46c,
  windowObject = globalThis.window || globalThis,
  extractAssets = null,
  extractAssetsParallel = null,
  extractAssetsExperimental = null,
  host = {}
} = {}) {
  if (!_0x36a46c || typeof _0x36a46c !== "object") {
    throw new TypeError("Story asset extraction requires workspace state.");
  }
  const {
    createStoryProjectTaskToken: createStoryProjectTaskToken,
    finishStoryProjectBackgroundTask: finishStoryProjectBackgroundTask,
    goToStep: goToStep,
    isProjectTaskCurrent: isProjectTaskCurrent,
    isProjectTaskLive: isProjectTaskLive,
    notifyNavigableTextTaskComplete: notifyNavigableTextTaskComplete,
    persistWorkspaceNow: persistWorkspaceNow,
    refreshStoryAssetExtractionFooterInPlace: refreshStoryAssetExtractionFooterInPlace,
    refreshStoryReplicationFooterInPlace: refreshStoryReplicationFooterInPlace,
    registerStoryProjectData: registerStoryProjectData,
    render: render,
    reportStoryWorkspaceApiError: reportStoryWorkspaceApiError,
    requestStoryWorkspaceChoice: requestStoryWorkspaceChoice,
    resetStoryDownstreamUiState: resetStoryDownstreamUiState,
    scheduleWorkspacePersistence: scheduleWorkspacePersistence,
    showTaskResultToast: showTaskResultToast,
    showToast: showToast,
    startStoryProjectBackgroundTask: startStoryProjectBackgroundTask,
    syncCompiledEpisodeScripts: syncCompiledEpisodeScripts,
    syncStoryPlanningLoading: syncStoryPlanningLoading,
    syncStoryProjectTaskEntry: syncStoryProjectTaskEntry,
    updateStoryProjectBackgroundTask: updateStoryProjectBackgroundTask
  } = host;
  for (const [_0x59c8bd, _0x58caca] of Object.entries({
    createStoryProjectTaskToken: createStoryProjectTaskToken,
    finishStoryProjectBackgroundTask: finishStoryProjectBackgroundTask,
    goToStep: goToStep,
    isProjectTaskCurrent: isProjectTaskCurrent,
    isProjectTaskLive: isProjectTaskLive,
    notifyNavigableTextTaskComplete: notifyNavigableTextTaskComplete,
    persistWorkspaceNow: persistWorkspaceNow,
    registerStoryProjectData: registerStoryProjectData,
    render: render,
    reportStoryWorkspaceApiError: reportStoryWorkspaceApiError,
    requestStoryWorkspaceChoice: requestStoryWorkspaceChoice,
    resetStoryDownstreamUiState: resetStoryDownstreamUiState,
    scheduleWorkspacePersistence: scheduleWorkspacePersistence,
    showTaskResultToast: showTaskResultToast,
    showToast: showToast,
    startStoryProjectBackgroundTask: startStoryProjectBackgroundTask,
    syncCompiledEpisodeScripts: syncCompiledEpisodeScripts,
    syncStoryProjectTaskEntry: syncStoryProjectTaskEntry,
    updateStoryProjectBackgroundTask: updateStoryProjectBackgroundTask
  })) {
    if (typeof _0x58caca !== "function") {
      throw new TypeError("Story asset extraction requires " + _0x59c8bd + ".");
    }
  }
  let _0x5bc922 = null;
  const set = new Set();
  const storyAssetPaidRerunChoiceGate = createStoryAssetPaidRerunChoiceGate();
  function _0x1e17cb({
    title: _0x20043c,
    message: _0x5785d1
  } = {}) {
    return requestStoryWorkspaceChoice({
      title: _0x20043c,
      message: _0x5785d1,
      fallbackValue: "preserve",
      choices: [{
        label: "取消",
        value: null
      }, {
        label: "保留已有媒体",
        value: "preserve",
        autofocus: true
      }, {
        label: "全部重建",
        value: "rebuild",
        primary: true
      }]
    });
  }
  function _0x20baa0() {
    return requestStoryWorkspaceChoice({
      title: "仍有分集正文未完成",
      message: "当前仍有剧集正文未补充。继续素材拆解后，如果再次生成分集正文，将覆盖已生成的素材内容。是否继续进入人设？",
      choices: [{
        label: "取消",
        value: null
      }, {
        label: "继续拆解",
        value: "continue",
        primary: true,
        autofocus: true
      }]
    });
  }
  async function _0x4decb7({
    confirmMissingImages = false
  } = {}) {
    if (!confirmMissingImages) {
      return goToStep(3);
    }
    const storyReplicationBindingError = getStoryReplicationBindingError(_0x36a46c.data);
    if (storyReplicationBindingError) {
      showToast(storyReplicationBindingError, "warn");
      return false;
    }
    const _0x371a57 = _0x36a46c.data.episodes.filter(_0x1df440 => isStoryReplicationPromptStale(_0x36a46c.data, _0x1df440));
    if (_0x371a57.length) {
      const data = _0x36a46c.data;
      const _0x38aa31 = await requestStoryWorkspaceChoice({
        title: "替换设置已变更，分段提示词待更新",
        message: "有 " + _0x371a57.length + " 条视频仍使用修改前的分段提示词。已有视频结果保留，更新提示词将调用文本模型。",
        choices: [{
          label: "返回修改",
          value: null,
          autofocus: true
        }, {
          label: "前往更新分段提示词",
          value: "update",
          primary: true
        }]
      });
      if (_0x38aa31 !== "update" || _0x36a46c.data !== data) {
        return false;
      }
      return goToStep(3);
    }
    const _0xa83047 = confirmMissingImages ? getMissingStoryAssetImages(_0x36a46c.data.assets) : [];
    if (_0xa83047.length) {
      const _0x412e67 = await requestStoryWorkspaceChoice({
        title: "部分素材图片尚未生成",
        message: buildMissingStoryAssetImageWarning(_0xa83047),
        choices: [{
          label: "返回补图",
          value: null,
          autofocus: true
        }, {
          label: "跳过并继续",
          value: "skip",
          primary: true
        }]
      });
      if (_0x412e67 !== "skip") {
        return false;
      }
    }
    return goToStep(3);
  }
  function _0x348335({
    clearState = false
  } = {}) {
    if (_0x5bc922) {
      windowObject.clearTimeout(_0x5bc922);
      _0x5bc922 = null;
    }
    if (clearState) {
      _0x36a46c.assetBreakdownEpisodes = [];
      _0x36a46c.assetBreakdownVisibleCount = 0;
    }
  }
  function _0x1d5596() {
    _0x348335();
    if (_0x36a46c.data?.project?.sourceMode === "video-replication") {
      return;
    }
    const _0x528cf0 = getStoryAssetBreakdownEpisodes(_0x36a46c).length;
    if (!isStoryAssetExtractionOperation(_0x36a46c.storyPlanningOperation) || _0x36a46c.assetBreakdownVisibleCount >= _0x528cf0) {
      return;
    }
    _0x5bc922 = windowObject.setTimeout(() => {
      _0x5bc922 = null;
      if (!isStoryAssetExtractionOperation(_0x36a46c.storyPlanningOperation)) {
        return;
      }
      _0x36a46c.assetBreakdownVisibleCount = Math.min(_0x528cf0, Math.max(1, _0x36a46c.assetBreakdownVisibleCount + 1));
      if (_0x36a46c.view === "project" && _0x36a46c.step === 1) {
        render({
          updateToolbar: false
        });
      }
      _0x1d5596();
    }, 1600);
  }
  function _0x4ce2fd() {
    if (_0x36a46c.data?.project?.sourceMode === "video-replication") {
      return false;
    }
    if (!isStoryAssetExtractionOperation(_0x36a46c.storyPlanningOperation)) {
      return false;
    }
    _0x36a46c.assetBreakdownEpisodes = cloneData(_0x36a46c.data.episodes || []);
    const _0x1530fe = _0x36a46c.assetBreakdownEpisodes.length;
    _0x36a46c.assetBreakdownVisibleCount = _0x1530fe ? Math.min(_0x1530fe, Math.max(1, Number(_0x36a46c.assetBreakdownVisibleCount) || 1)) : 0;
    _0x1d5596();
    return true;
  }
  function _0x2b4af7(_0x1cc72c = "", _0x2fda7b = "") {
    _0x36a46c.storyPlanningOperation = _0x1cc72c;
    _0x36a46c.storyPlanningStatus = _0x2fda7b;
    if (_0x36a46c.data?.project?.sourceMode === "video-replication" && refreshStoryReplicationFooterInPlace()) {
      return;
    }
    render();
  }
  function _0x4d4275({
    projectData = _0x36a46c.data,
    singleRequest = false,
    experimental = false
  } = {}) {
    const shouldUseStoryVideoReplicationUnifiedAssetLocalization2 = shouldUseStoryVideoReplicationUnifiedAssetLocalization(projectData);
    const _0x1e2579 = singleRequest || shouldUseStoryVideoReplicationUnifiedAssetLocalization2;
    const shouldUseStoryAssetParallelExtraction2 = shouldUseStoryAssetParallelExtraction({
      parallelAgentAvailable: typeof extractAssetsParallel === "function",
      forceSingleRequest: _0x1e2579,
      explicitExperimental: experimental
    });
    const shouldUseStoryAssetBatchedExtraction2 = shouldUseStoryAssetBatchedExtraction(projectData, {
      batchedAgentAvailable: typeof extractAssetsExperimental === "function",
      forceSingleRequest: _0x1e2579,
      explicitExperimental: experimental
    });
    const _0x136de7 = !shouldUseStoryAssetParallelExtraction2 && !shouldUseStoryAssetBatchedExtraction2;
    const _0x1055f5 = shouldUseStoryAssetParallelExtraction2 ? extractAssetsParallel : shouldUseStoryAssetBatchedExtraction2 ? extractAssetsExperimental : extractAssets;
    return {
      useParallelExtraction: shouldUseStoryAssetParallelExtraction2,
      useBatchedExtraction: shouldUseStoryAssetBatchedExtraction2,
      useSingleRequest: _0x136de7,
      extractionAgent: _0x1055f5
    };
  }
  function _0x107857(_0xa1eb34 = _0x36a46c.data, _0x242f3d = null) {
    const project = _0xa1eb34?.project || {};
    const modelSettings = _0x242f3d?.modelSettings || {};
    const textProvider = modelSettings.textProvider || _0x36a46c.textProvider;
    syncStoryPromptModeForVideoModel({
      ..._0x36a46c,
      data: _0xa1eb34
    }, modelSettings.models?.video || _0x36a46c.models.video);
    project.planning = normalizeStoryProjectPlanning(project, {
      allowDeveloperPromptModes: _0x36a46c.developerModeAvailable
    });
    return {
      project: project,
      model: modelSettings.models?.text || _0x36a46c.models.text,
      provider: textProvider,
      providerProfileId: resolveStoryTextProviderProfileId(textProvider, modelSettings.textProviderProfileId || _0x36a46c.textProviderProfileId),
      aspectRatio: normalizeStoryAspectRatio(project.aspectRatio),
      visualStyle: resolveStoryStyleSelection({
        styleId: project.videoStyleId,
        stylePrompt: project.videoStylePrompt,
        videoStyle: project.videoStyle
      }).stylePrompt
    };
  }
  async function _0x39fadf({
    advance = true,
    allowIncompleteScripts = false,
    experimental = false,
    singleRequest = false
  } = {}) {
    const text = normalizeText(_0x36a46c.data?.project?.id) || "current-project";
    if (_0x36a46c.storyPlanningOperation || set.has(text)) {
      return false;
    }
    if (experimental && !isStoryAssetExperimentalExtractionAvailable(windowObject)) {
      return false;
    }
    const _0x1fd9a2 = _0x36a46c.data.project?.sourceMode === "video-replication";
    if (_0x36a46c.data.episodes.length) {
      const _0x54fe67 = syncCompiledEpisodeScripts();
      if (!_0x54fe67.complete && !allowIncompleteScripts && !_0x1fd9a2) {
        showToast("请先按顺序生成所有分集剧本。", "warn");
        return false;
      }
    }
    const {
      useParallelExtraction: useParallelExtraction,
      useBatchedExtraction: useBatchedExtraction,
      useSingleRequest: useSingleRequest,
      extractionAgent: extractionAgent
    } = _0x4d4275({
      singleRequest: singleRequest,
      experimental: experimental
    });
    const _0x286827 = useParallelExtraction ? "extracting-assets" : useSingleRequest ? "extracting-assets-single-request" : "extracting-assets-experimental";
    const _0x575be2 = useParallelExtraction ? _0x1fd9a2 ? "本地化角色、场景与道具" : "并行提取角色、场景与道具" : useSingleRequest ? _0x1fd9a2 ? "本地化角色、场景与道具" : "单次超长提取角色、场景与道具" : "正在按剧本长度选择三类专用 API 或 PP-UIE + API，并生成最终视觉素材";
    if (typeof extractionAgent !== "function") {
      showToast((experimental ? "混合开发测试" : "素材") + "提取尚未初始化。", "error");
      return false;
    }
    const _0x193172 = _0x36a46c.data.project?.sourceMode === "upload-original";
    const _0xdd136f = _0x193172 || _0x1fd9a2;
    const _0x54b074 = experimental ? "experimentalAssetExtractionDraft" : "assetExtractionDraft";
    const data = _0x36a46c.data;
    const _0x459fd2 = data[_0x54b074];
    const storyAssetPaidRerunBlockedLanes = getStoryAssetPaidRerunBlockedLanes(_0x459fd2);
    const storyAssetPaidRerunBlockedBatches = getStoryAssetPaidRerunBlockedBatches(_0x459fd2);
    const _0x283b29 = storyAssetPaidRerunBlockedLanes.length + storyAssetPaidRerunBlockedBatches.length;
    const storyAssetModelChangeRerunKinds = getStoryAssetModelChangeRerunKinds(_0x459fd2);
    let _0x34a3f1 = null;
    if (storyAssetModelChangeRerunKinds.length && !storyAssetPaidRerunBlockedBatches.length && storyAssetPaidRerunBlockedLanes.length === storyAssetModelChangeRerunKinds.length) {
      _0x34a3f1 = {
        confirmed: true,
        authorizedKinds: storyAssetModelChangeRerunKinds
      };
    } else if (_0x283b29) {
      const _0x23833b = await storyAssetPaidRerunChoiceGate({
        draft: _0x459fd2,
        requestChoice: requestStoryWorkspaceChoice,
        isCurrent: () => _0x36a46c.data === data
      });
      if (!["local-revalidate", "paid-rerun"].includes(_0x23833b.action) || _0x36a46c.storyPlanningOperation) {
        return false;
      }
      _0x34a3f1 = _0x23833b.paidRerunAuthorization;
    }
    const isStoryAssetLocalQualityRevalidationDraft2 = isStoryAssetLocalQualityRevalidationDraft(_0x459fd2);
    const isStoryAssetPlannedContinuationDraft2 = isStoryAssetPlannedContinuationDraft(_0x459fd2);
    let _0x1ad564 = "preserve";
    if (_0x36a46c.data.assets.length && !isStoryAssetLocalQualityRevalidationDraft2 && !isStoryAssetPlannedContinuationDraft2 && !_0x283b29) {
      set.add(text);
      try {
        _0x1ad564 = await _0x1e17cb({
          title: experimental ? "混合开发测试重新提取角色、场景与道具" : "重新提取角色、场景与道具",
          message: _0xdd136f ? "保留已有媒体会沿用匹配素材的图片；全部重建会清空素材媒体和下游分镜，不会改写或删除上传的原始剧本。" : "保留已有媒体会沿用匹配角色、场景和道具的图片；全部重建会清空素材媒体和下游分镜，保留已确认的分集正文。"
        });
      } finally {
        set.delete(text);
      }
      if (!_0x1ad564 || _0x36a46c.data !== data) {
        return false;
      }
    }
    _0x348335({
      clearState: true
    });
    if (!_0x1fd9a2) {
      _0x36a46c.assetBreakdownEpisodes = cloneData(_0x36a46c.data.episodes);
      _0x36a46c.assetBreakdownVisibleCount = _0x36a46c.assetBreakdownEpisodes.length ? 1 : 0;
    }
    _0x2b4af7(_0x286827, "正在" + _0x575be2);
    if (!_0x1fd9a2) {
      _0x1d5596();
    }
    const step = _0x36a46c.step;
    const storyProjectTaskToken = createStoryProjectTaskToken(_0x36a46c);
    const storyBackgroundTaskId = useSingleRequest ? buildStoryBackgroundTaskId("asset-extraction-single-request") : experimental ? buildStoryBackgroundTaskId("asset-extraction-experimental") : buildStoryBackgroundTaskId("asset-extraction");
    startStoryProjectBackgroundTask(storyProjectTaskToken, {
      id: storyBackgroundTaskId,
      type: useSingleRequest ? "asset-extraction-single-request" : experimental ? "asset-extraction-experimental" : "asset-extraction",
      label: _0x575be2,
      message: _0x36a46c.storyPlanningStatus,
      resumable: !useSingleRequest,
      ...(!useSingleRequest ? {
        resumePayload: {
          kind: "story-asset-extraction-run",
          draftKey: _0x54b074
        }
      } : {})
    });
    const data2 = storyProjectTaskToken.data;
    try {
      const _0x452567 = _0x107857(data2, storyProjectTaskToken);
      const _0x54e7ea = _0x1fd9a2 ? buildStoryVideoReplicationAssetExtractionProject(data2) : _0x452567.project;
      const _0x57cfe0 = async (_0x257ec5 = null) => extractionAgent({
        ..._0x452567,
        project: _0x54e7ea,
        episodes: _0x1fd9a2 ? data2.episodes.filter(_0x4828c2 => _0x4828c2.replication?.status === "ready") : data2.episodes,
        ...(useBatchedExtraction ? {
          diagnostics: createStoryAssetExtractionDeveloperDiagnostics(windowObject)
        } : {}),
        ...(useParallelExtraction || useBatchedExtraction ? {
          resumeDraft: _0x257ec5,
          ...(useParallelExtraction ? {
            automaticRecovery: !_0x1fd9a2,
            ...(_0x1fd9a2 ? {
              resumeSourceAliases: [{
                project: _0x452567.project
              }]
            } : {})
          } : {}),
          ...(_0x34a3f1 ? {
            paidRerunAuthorization: _0x34a3f1
          } : {}),
          onCheckpoint: async _0x4fe298 => {
            if (!isProjectTaskLive(storyProjectTaskToken)) {
              return;
            }
            data2[_0x54b074] = cloneData(_0x4fe298);
            updateStoryProjectBackgroundTask(storyProjectTaskToken, storyBackgroundTaskId, {
              resumable: true,
              modelId: _0x452567.model,
              provider: _0x452567.provider,
              resumePayload: {
                kind: "story-asset-extraction-run",
                draftKey: _0x54b074
              }
            });
            syncStoryProjectTaskEntry(storyProjectTaskToken);
            await persistWorkspaceNow();
          }
        } : useSingleRequest ? {
          allowOversizedPrompt: true,
          ...(_0x1fd9a2 ? {
            maxOutputTokens: STORY_VIDEO_REPLICATION_UNIFIED_ASSET_MAX_OUTPUT_TOKENS,
            structuredOutputFallback: "prompt"
          } : {})
        } : {}),
        onProgress: ({
          message: _0x413c3d
        } = {}) => {
          if (!isProjectTaskLive(storyProjectTaskToken)) {
            return;
          }
          const text2 = normalizeText(_0x413c3d) || "正在" + _0x575be2;
          updateStoryProjectBackgroundTask(storyProjectTaskToken, storyBackgroundTaskId, {
            status: "running",
            message: text2
          });
          if (isProjectTaskCurrent(storyProjectTaskToken)) {
            _0x36a46c.storyPlanningStatus = text2;
            syncStoryPlanningLoading();
            refreshStoryAssetExtractionFooterInPlace();
          }
        }
      });
      const _0x39b438 = useParallelExtraction || useBatchedExtraction ? await runStoryAssetExtractionToCompletion({
        initialResumeDraft: data2[_0x54b074],
        isActive: () => isProjectTaskLive(storyProjectTaskToken),
        execute: async _0x3e01aa => _0x57cfe0(_0x3e01aa),
        onContinuation: async (_0xc27bc4, _0x594f9f) => {
          if (!isProjectTaskLive(storyProjectTaskToken)) {
            return;
          }
          data2[_0x54b074] = cloneData(_0xc27bc4);
          const storyAssetExperimentalDraftDisplay = getStoryAssetExperimentalDraftDisplay(_0xc27bc4);
          const summary = storyAssetExperimentalDraftDisplay.summary || normalizeText(_0x594f9f?.message) || "本轮分批调用已完成，系统正在自动继续剩余内容";
          updateStoryProjectBackgroundTask(storyProjectTaskToken, storyBackgroundTaskId, {
            status: "running",
            message: summary + " · 正在自动继续"
          });
          syncStoryProjectTaskEntry(storyProjectTaskToken);
          await persistWorkspaceNow();
          if (isProjectTaskCurrent(storyProjectTaskToken)) {
            _0x36a46c.storyPlanningStatus = summary + " · 正在自动继续";
            syncStoryPlanningLoading();
          }
        }
      }) : await _0x57cfe0();
      if (!isProjectTaskLive(storyProjectTaskToken)) {
        return false;
      }
      const _0x425604 = Array.isArray(_0x39b438?.assets) ? _0x39b438.assets : [];
      const _0x2db18b = _0x425604.filter(_0x5a1596 => _0x5a1596?.designStatus === "baseline").length;
      const _0x18cf07 = !_0x1fd9a2 || _0x425604.some(_0x4de338 => _0x4de338?.kind === "scene");
      if (!_0x425604.length || _0x2db18b || !_0x18cf07) {
        const error = new Error(_0x2db18b ? "本轮有 " + _0x2db18b + " 个素材没有完成 API 视觉反推；旧素材已保留，未进入下一步。" : !_0x18cf07 ? "本轮没有获得可用场景素材；旧素材已保留，未进入下一步。" : "本轮没有获得可用素材；旧素材已保留，未进入下一步。");
        error.type = "ASSET_VISUAL_RESULT_INCOMPLETE";
        throw error;
      }
      let _0x5eaff1 = data2;
      if (_0x1ad564 === "rebuild") {
        _0x5eaff1 = clearStoryPlanningForRebuild(data2);
        storyProjectTaskToken.data = _0x5eaff1;
        registerStoryProjectData(storyProjectTaskToken);
        if (isProjectTaskCurrent(storyProjectTaskToken)) {
          _0x36a46c.data = _0x5eaff1;
          resetStoryDownstreamUiState();
        }
      }
      delete _0x5eaff1.assetExtractionDraft;
      delete _0x5eaff1.experimentalAssetExtractionDraft;
      const _0x449133 = useParallelExtraction ? "三路并行" : useSingleRequest ? _0x1fd9a2 ? "统一素材本地化" : "单次超长" : _0x39b438?.extractionMode === "parallel-api" ? "角色、场景、道具三类 API 开发测试" : _0x39b438?.extractionMode === "api-fallback" ? "API 分批降级开发测试" : "PP-UIE + API 混合开发测试";
      const _0x2c262f = _0x1ad564 !== "rebuild";
      _0x5eaff1.assets = mergeStoryPlanningAssets(_0x5eaff1.assets, _0x39b438?.assets, {
        preserveMedia: _0x2c262f,
        visualStyle: _0x452567.visualStyle
      });
      const _0x18bbb8 = _0x39b438?.candidateLedger?.summary?.quarantinedCount ? "，已隔离 " + Math.max(0, Math.trunc(Number(_0x39b438.candidateLedger.summary.quarantinedCount) || 0)) + " 个未通过证据裁决的候选" : "";
      if (_0xdd136f || _0x1fd9a2 || useParallelExtraction || useBatchedExtraction || useSingleRequest) {
        _0x5eaff1.episodes = attachUploadedStoryAssetsToEpisodes(_0x5eaff1.episodes, _0x5eaff1.assets);
      }
      if (_0x1fd9a2) {
        captureStoryReplicationAssetSources(_0x5eaff1);
        markStoryVideoReplicationAssetLocalizationComplete(_0x5eaff1);
      }
      finishStoryProjectBackgroundTask(storyProjectTaskToken, storyBackgroundTaskId, {
        status: "succeeded",
        message: _0x449133 + "已提取 " + _0x5eaff1.assets.length + " 个素材" + _0x18bbb8,
        resumable: false
      });
      scheduleWorkspacePersistence({
        immediate: true
      });
      notifyNavigableTextTaskComplete(_0x449133 + "已提取 " + _0x5eaff1.assets.length + " 个角色、场景与道具素材" + _0x18bbb8 + "。", storyProjectTaskToken, {
        step: 2,
        assetId: _0x5eaff1.assets[0]?.id
      }, {
        notificationMessage: _0x449133 + "角色、场景与道具素材提取完成。"
      });
      if (isProjectTaskCurrent(storyProjectTaskToken)) {
        _0x36a46c.selectedAssetId = _0x5eaff1.assets[0]?.id || "";
        _0x36a46c.assetFilter = _0x5eaff1.assets[0]?.kind || "character";
        _0x348335({
          clearState: true
        });
        _0x36a46c.storyPlanningOperation = "";
        _0x36a46c.storyPlanningStatus = "";
        if (advance && _0x36a46c.view === "project" && _0x36a46c.step === step) {
          goToStep(2);
        } else {
          render();
        }
      }
      return true;
    } catch (error_43c1d3) {
      if (!isProjectTaskLive(storyProjectTaskToken)) {
        return false;
      }
      reportStoryWorkspaceApiError(useSingleRequest ? _0x1fd9a2 ? "localize-replication-assets" : "extract-assets-single-request" : experimental ? "extract-assets-experimental" : "extract-assets", error_43c1d3, {
        model: _0x36a46c.models.text,
        provider: _0x36a46c.textProvider
      });
      finishStoryProjectBackgroundTask(storyProjectTaskToken, storyBackgroundTaskId, {
        status: "failed",
        message: (useSingleRequest ? _0x1fd9a2 ? "素材本地化" : "单次超长" : experimental ? "混合开发测试" : "素材") + "提取失败",
        error: error_43c1d3?.message || _0x575be2 + "失败。"
      });
      showTaskResultToast(error_43c1d3?.message || _0x575be2 + "失败。", "error", error_43c1d3);
      return false;
    } finally {
      if (isProjectTaskCurrent(storyProjectTaskToken)) {
        _0x348335({
          clearState: true
        });
        if (_0x36a46c.storyPlanningOperation === _0x286827) {
          _0x2b4af7();
        }
      }
    }
  }
  async function _0x5f5d59() {
    if (_0x36a46c.storyPlanningOperation) {
      return false;
    }
    const _0x59c101 = _0x36a46c.data.episodes.length > 0 && !compileStoryEpisodeScripts(_0x36a46c.data.episodes).complete;
    if (_0x59c101) {
      const _0x28eefc = await _0x20baa0();
      if (_0x28eefc !== "continue") {
        return false;
      }
    }
    return _0x39fadf({
      advance: true,
      allowIncompleteScripts: _0x59c101
    });
  }
  return Object.freeze({
    preview: async _0x4438e1 => {
      if (windowObject?.DEV_MODE !== true) {
        throw new Error("仅开发者模式可调试请求");
      }
      const _0xb67be6 = cloneData(_0x36a46c.data);
      const {
        useParallelExtraction: useParallelExtraction,
        useBatchedExtraction: useBatchedExtraction,
        useSingleRequest: useSingleRequest,
        extractionAgent: extractionAgent
      } = _0x4d4275({
        projectData: _0xb67be6
      });
      if (typeof extractionAgent !== "function") {
        throw new Error("素材提取 Agent 尚未初始化");
      }
      const _0x3e4948 = _0x107857(_0xb67be6);
      const _0x544ce8 = _0xb67be6.project?.sourceMode === "video-replication";
      return extractionAgent({
        ..._0x3e4948,
        project: _0x544ce8 ? buildStoryVideoReplicationAssetExtractionProject(_0xb67be6) : _0x3e4948.project,
        episodes: _0x544ce8 ? _0xb67be6.episodes.filter(_0x107aca => _0x107aca.replication?.status === "ready") : _0xb67be6.episodes,
        ...(useParallelExtraction || useBatchedExtraction ? {
          resumeDraft: _0xb67be6.assetExtractionDraft,
          automaticRecovery: !_0x544ce8
        } : {}),
        ...(useSingleRequest ? {
          allowOversizedPrompt: true,
          ...(_0x544ce8 ? {
            maxOutputTokens: STORY_VIDEO_REPLICATION_UNIFIED_ASSET_MAX_OUTPUT_TOKENS,
            structuredOutputFallback: "prompt"
          } : {})
        } : {}),
        request: _0x4438e1,
        preferLocal: false
      });
    },
    continueToProjectAssets: _0x5f5d59,
    extractProjectAssets: _0x39fadf,
    getStoryPlanningAgentContext: _0x107857,
    openEpisodeStage: _0x4decb7,
    requestPlanningRegenerationMode: _0x1e17cb,
    restoreStoryAssetBreakdownProgress: _0x4ce2fd,
    setStoryPlanningOperation: _0x2b4af7,
    stopStoryAssetBreakdownProgress: _0x348335
  });
}
