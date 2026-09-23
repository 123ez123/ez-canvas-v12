import { buildStoryBackgroundTaskId, getStoryBackgroundTasks } from "./storyBackgroundTasks.js";
import { canGenerateStoryEpisodeScript, getNextStoryEpisodeScriptIndex, mergeStoryEpisodeScript, saveStoryEpisodeScriptDraft } from "./storyPlanningData.js";
import { invalidateStoryPlanningDownstream } from "./storyProjectPlanning.js";
const RUN_KIND = "story-episode-script-run";
const RUN_VERSION = 1;
const STAGE_VERSION = "1";
const PROMPT_VERSION = "episode-script/v2";
const SCHEMA_VERSION = "story-episode-script/v2";
const MAX_INVOCATIONS = 8;
const MAX_RAW_RESPONSE_CHARACTERS = 120000;
const SCRIPT_RESPONSE_STEPS = new Set(["generation", "repair", "content-revision"]);
const OPTIONAL_POST_GENERATION_STEPS = new Set(["timing-review", "timing-recheck", "content-revision"]);
let runSequence = 0;
function normalizeText(_0x8e872d) {
  return String(_0x8e872d || "").trim();
}
function cloneJson(_0x5817b7) {
  if (_0x5817b7 == null) {
    return _0x5817b7;
  }
  return JSON.parse(JSON.stringify(_0x5817b7));
}
function stableSerialize(_0x5cf023) {
  if (Array.isArray(_0x5cf023)) {
    return "[" + _0x5cf023.map(stableSerialize).join(",") + "]";
  }
  if (_0x5cf023 && typeof _0x5cf023 === "object") {
    return "{" + Object.keys(_0x5cf023).sort().map(_0x195fd7 => JSON.stringify(_0x195fd7) + ":" + stableSerialize(_0x5cf023[_0x195fd7])).join(",") + "}";
  }
  return JSON.stringify(_0x5cf023 ?? null);
}
function fingerprintValue(_0x4415e2) {
  const _0x44795f = stableSerialize(_0x4415e2);
  let _0x2bfff5 = 2166136261;
  for (let _0x19179f = 0; _0x19179f < _0x44795f.length; _0x19179f += 1) {
    _0x2bfff5 ^= _0x44795f.charCodeAt(_0x19179f);
    _0x2bfff5 = Math.imul(_0x2bfff5, 16777619);
  }
  return "fnv1a-" + (_0x2bfff5 >>> 0).toString(16).padStart(8, "0");
}
function getEpisodeRef(_0xfa2b64 = {}, _0x599d38 = 0) {
  return normalizeText(_0xfa2b64.ref || _0xfa2b64.planningRef || _0xfa2b64.id) || "episode-" + (_0x599d38 + 1);
}
function getRunInput({
  project = {},
  episode = {},
  episodeIndex = 0,
  previousEpisode = null,
  nextEpisode = null,
  execution = {},
  regeneration = false
} = {}) {
  return {
    projectId: normalizeText(project.id),
    summaryRevision: Math.max(0, Math.trunc(Number(project.summaryRevision) || 0)),
    outlineRevision: Math.max(0, Math.trunc(Number(project.outlineSourceSummaryRevision) || 0)),
    scriptMode: normalizeText(project.scriptMode) || "plot",
    episodeIndex: Math.max(0, Math.trunc(Number(episodeIndex) || 0)),
    episodeRef: getEpisodeRef(episode, episodeIndex),
    episodeFingerprint: fingerprintValue({
      title: episode.title,
      synopsis: episode.synopsis,
      hook: episode.hook,
      continuityFacts: episode.continuityFacts,
      endingState: episode.endingState,
      existingScript: regeneration ? episode.script?.fullText : ""
    }),
    previousEpisodeFingerprint: fingerprintValue({
      ref: getEpisodeRef(previousEpisode || {}, Math.max(0, episodeIndex - 1)),
      script: previousEpisode?.script?.fullText,
      endingState: previousEpisode?.endingState
    }),
    nextEpisodeFingerprint: fingerprintValue({
      ref: getEpisodeRef(nextEpisode || {}, episodeIndex + 1),
      synopsis: nextEpisode?.synopsis,
      hook: nextEpisode?.hook
    }),
    regeneration: regeneration === true,
    execution: {
      modelId: normalizeText(execution.modelId),
      provider: normalizeText(execution.provider),
      providerProfileId: normalizeText(execution.providerProfileId)
    },
    stageVersion: STAGE_VERSION,
    promptVersion: PROMPT_VERSION,
    schemaVersion: SCHEMA_VERSION
  };
}
function normalizeInvocation(_0x5c1055 = {}) {
  return {
    id: normalizeText(_0x5c1055.id),
    stepId: normalizeText(_0x5c1055.stepId),
    attempt: Math.max(1, Math.trunc(Number(_0x5c1055.attempt) || 1)),
    state: normalizeText(_0x5c1055.state),
    requestFingerprint: normalizeText(_0x5c1055.requestFingerprint),
    rawResponse: String(_0x5c1055.rawResponse || "").slice(0, MAX_RAW_RESPONSE_CHARACTERS),
    error: normalizeText(_0x5c1055.error),
    preparedAt: Math.max(0, Number(_0x5c1055.preparedAt || 0)),
    completedAt: Math.max(0, Number(_0x5c1055.completedAt || 0)),
    retryAuthorizedAt: Math.max(0, Number(_0x5c1055.retryAuthorizedAt || 0))
  };
}
export function normalizeStoryEpisodeScriptRun(response_55324f) {
  if (!response_55324f || typeof response_55324f !== "object" || Array.isArray(response_55324f) || response_55324f.kind !== RUN_KIND || Number(response_55324f.version) !== RUN_VERSION) {
    return null;
  }
  return {
    kind: RUN_KIND,
    version: RUN_VERSION,
    id: normalizeText(response_55324f.id),
    status: normalizeText(response_55324f.status) || "running",
    inputFingerprint: normalizeText(response_55324f.inputFingerprint),
    input: cloneJson(response_55324f.input || {}),
    checkpoint: cloneJson(response_55324f.checkpoint || null),
    invocations: (Array.isArray(response_55324f.invocations) ? response_55324f.invocations : []).map(normalizeInvocation).filter(_0x133465 => _0x133465.id && _0x133465.stepId).slice(-MAX_INVOCATIONS),
    candidateArtifact: cloneJson(response_55324f.candidateArtifact || null),
    errorCode: normalizeText(response_55324f.errorCode),
    error: normalizeText(response_55324f.error),
    createdAt: Math.max(0, Number(response_55324f.createdAt || 0)) || Date.now(),
    updatedAt: Math.max(0, Number(response_55324f.updatedAt || 0)) || Date.now()
  };
}
function createRun(_0x527eed = {}) {
  const runInput = getRunInput(_0x527eed);
  const _0x54180e = Date.now();
  runSequence += 1;
  return {
    kind: RUN_KIND,
    version: RUN_VERSION,
    id: "episode-script:" + (runInput.projectId || "project") + ":" + runInput.episodeRef + ":" + _0x54180e + ":" + runSequence,
    status: "running",
    inputFingerprint: fingerprintValue(runInput),
    input: runInput,
    checkpoint: null,
    invocations: [],
    candidateArtifact: null,
    errorCode: "",
    error: "",
    createdAt: _0x54180e,
    updatedAt: _0x54180e
  };
}
function canResumeRun(_0x984c04, _0x519118 = {}) {
  const storyEpisodeScriptRun = normalizeStoryEpisodeScriptRun(_0x984c04);
  if (!storyEpisodeScriptRun || !["running", "failed_retryable", "ready_to_commit"].includes(storyEpisodeScriptRun.status)) {
    return false;
  }
  const _0xde4330 = storyEpisodeScriptRun.status === "failed_retryable" && storyEpisodeScriptRun.errorCode === "MODEL_CREDENTIAL_MISSING" && storyEpisodeScriptRun.invocations.length === 0 && !storyEpisodeScriptRun.checkpoint && !storyEpisodeScriptRun.candidateArtifact;
  if (_0xde4330) {
    return false;
  }
  const _0x510750 = fingerprintValue(getRunInput(_0x519118).execution) !== fingerprintValue(storyEpisodeScriptRun.input.execution);
  const candidateArtifact = storyEpisodeScriptRun.candidateArtifact || storyEpisodeScriptRun.checkpoint?.repairDraft?.rawResponses?.some(_0x535099 => normalizeText(_0x535099?.text)) || storyEpisodeScriptRun.invocations.some(_0x1701d5 => _0x1701d5.state === "completed" && _0x1701d5.rawResponse);
  if (storyEpisodeScriptRun.status === "failed_retryable" && _0x510750 && !candidateArtifact && !runRequiresPaidRetry(storyEpisodeScriptRun)) {
    return false;
  }
  return storyEpisodeScriptRun.inputFingerprint === fingerprintValue(getRunInput({
    ..._0x519118,
    execution: storyEpisodeScriptRun.input.execution
  }));
}
function runRequiresPaidRetry(_0x334b6d) {
  const storyEpisodeScriptRun = normalizeStoryEpisodeScriptRun(_0x334b6d);
  if (!storyEpisodeScriptRun) {
    return false;
  }
  const _0x36f49c = storyEpisodeScriptRun.invocations.filter(_0x569206 => ["prepared", "outcome-unknown"].includes(_0x569206.state) && !_0x569206.retryAuthorizedAt);
  if (!_0x36f49c.length) {
    return false;
  }
  const _0x762306 = storyEpisodeScriptRun.invocations.some(_0x3c77a0 => SCRIPT_RESPONSE_STEPS.has(_0x3c77a0.stepId) && _0x3c77a0.state === "completed" && _0x3c77a0.rawResponse);
  return !_0x762306 || _0x36f49c.some(_0xebad4 => !OPTIONAL_POST_GENERATION_STEPS.has(_0xebad4.stepId));
}
function authorizePaidRetry(_0x1fcd78) {
  const storyEpisodeScriptRun = normalizeStoryEpisodeScriptRun(_0x1fcd78);
  if (!storyEpisodeScriptRun) {
    return null;
  }
  const _0x4c736d = Date.now();
  storyEpisodeScriptRun.invocations = storyEpisodeScriptRun.invocations.map(_0x471821 => ["prepared", "outcome-unknown"].includes(_0x471821.state) && !_0x471821.retryAuthorizedAt ? {
    ..._0x471821,
    retryAuthorizedAt: _0x4c736d
  } : _0x471821);
  storyEpisodeScriptRun.updatedAt = _0x4c736d;
  return storyEpisodeScriptRun;
}
function createRunPayload(_0x39069b) {
  return {
    kind: RUN_KIND,
    run: cloneJson(normalizeStoryEpisodeScriptRun(_0x39069b))
  };
}
function getRunFromTask(_0x4ca3d9 = {}) {
  if (_0x4ca3d9?.resumePayload?.kind === RUN_KIND) {
    return normalizeStoryEpisodeScriptRun(_0x4ca3d9.resumePayload.run);
  } else {
    return null;
  }
}
function completeRun(_0x5b9fd1) {
  const storyEpisodeScriptRun = normalizeStoryEpisodeScriptRun(_0x5b9fd1);
  if (storyEpisodeScriptRun) {
    return {
      ...storyEpisodeScriptRun,
      status: "succeeded",
      candidateArtifact: null,
      checkpoint: null,
      errorCode: "",
      error: "",
      updatedAt: Date.now()
    };
  } else {
    return null;
  }
}
function mergeRepairDrafts(_0x2cbe57, _0x319ced) {
  const _0x59a600 = _0x319ced?.scriptDraft && typeof _0x319ced.scriptDraft === "object" ? cloneJson(_0x319ced.scriptDraft) : null;
  const _0x629430 = _0x2cbe57.checkpoint?.repairDraft && typeof _0x2cbe57.checkpoint.repairDraft === "object" ? cloneJson(_0x2cbe57.checkpoint.repairDraft) : null;
  const _0x3b2e5e = [...(Array.isArray(_0x59a600?.rawResponses) ? _0x59a600.rawResponses : []), ...(Array.isArray(_0x629430?.rawResponses) ? _0x629430.rawResponses : []), ..._0x2cbe57.invocations.filter(_0x3168f5 => _0x3168f5.state === "completed" && _0x3168f5.rawResponse).map(_0x51e3de => ({
    attempt: _0x51e3de.attempt,
    phase: _0x51e3de.stepId,
    text: _0x51e3de.rawResponse
  }))];
  const _0x5dc41d = [...new Map(_0x3b2e5e.map(_0x726416 => [Math.max(1, Math.trunc(Number(_0x726416?.attempt) || 1)) + ":" + String(_0x726416?.text || ""), _0x726416])).values()];
  const _0x57ab64 = _0x2cbe57.invocations.some(_0x45894c => SCRIPT_RESPONSE_STEPS.has(_0x45894c.stepId) && _0x45894c.state === "completed" && _0x45894c.rawResponse);
  const _0x2b4b02 = _0x2cbe57.invocations.some(_0x4f360f => OPTIONAL_POST_GENERATION_STEPS.has(_0x4f360f.stepId) && ["prepared", "outcome-unknown"].includes(_0x4f360f.state) && !_0x4f360f.retryAuthorizedAt);
  const _0x592228 = _0x57ab64 && _0x2b4b02;
  if (!_0x5dc41d.length) {
    return _0x629430 || _0x59a600;
  }
  return {
    ...(_0x59a600 || {}),
    ...(_0x629430 || {}),
    status: "failed",
    episodeRef: _0x2cbe57.input.episodeRef,
    attempts: Math.max(1, ..._0x5dc41d.map(_0x809aa5 => Math.trunc(Number(_0x809aa5?.attempt) || 0))),
    rawResponses: _0x5dc41d,
    ...(_0x592228 ? {
      skipPostGenerationReview: true
    } : {})
  };
}
function getErrorCode(_0x18c72a) {
  return normalizeText(_0x18c72a?.code) || "STORY_EPISODE_SCRIPT_FAILED";
}
export function createStoryEpisodeScriptApplication({
  generateEpisodeScript: _0x5ed54b
} = {}) {
  if (typeof _0x5ed54b !== "function") {
    throw new TypeError("generateEpisodeScript must be a function");
  }
  async function _0x1f2326(_0x3a4f56 = {}) {
    const storyEpisodeScriptRun = normalizeStoryEpisodeScriptRun(_0x3a4f56.resumeRun);
    const canResumeRun2 = canResumeRun(storyEpisodeScriptRun, _0x3a4f56);
    if (canResumeRun2 && storyEpisodeScriptRun.status === "ready_to_commit" && storyEpisodeScriptRun.candidateArtifact) {
      return {
        result: cloneJson(storyEpisodeScriptRun.candidateArtifact),
        run: cloneJson(storyEpisodeScriptRun),
        resumed: true
      };
    }
    let response_14ca45 = canResumeRun2 ? storyEpisodeScriptRun : createRun(_0x3a4f56);
    response_14ca45.status = "running";
    response_14ca45.errorCode = "";
    response_14ca45.error = "";
    response_14ca45.updatedAt = Date.now();
    await _0x3a4f56.onRunChange?.(cloneJson(response_14ca45));
    try {
      const _0xc4acc0 = await _0x5ed54b({
        project: _0x3a4f56.project,
        episode: _0x3a4f56.episode,
        previousEpisode: _0x3a4f56.previousEpisode,
        nextEpisode: _0x3a4f56.nextEpisode,
        model: response_14ca45.input.execution.modelId,
        provider: response_14ca45.input.execution.provider,
        providerProfileId: response_14ca45.input.execution.providerProfileId,
        repairDraft: mergeRepairDrafts(response_14ca45, _0x3a4f56.episode),
        onProgress: _0x3a4f56.onProgress,
        onInvocation: async (_0x2ea68f = {}) => {
          const _0x916a67 = Date.now();
          if (_0x2ea68f.state === "prepared") {
            response_14ca45.invocations.push(normalizeInvocation({
              id: response_14ca45.id + ":" + _0x2ea68f.stepId + ":" + _0x2ea68f.attempt + ":" + (response_14ca45.invocations.length + 1),
              stepId: _0x2ea68f.stepId,
              attempt: _0x2ea68f.attempt,
              state: "prepared",
              requestFingerprint: fingerprintValue({
                model: _0x2ea68f.requestPayload?.model,
                provider: _0x2ea68f.requestPayload?.provider,
                prompt: _0x2ea68f.requestPayload?.prompt
              }),
              preparedAt: _0x916a67
            }));
          } else {
            const _0x442ac8 = [...response_14ca45.invocations].reverse().find(_0x15decf => _0x15decf.stepId === normalizeText(_0x2ea68f.stepId) && _0x15decf.attempt === Math.max(1, Math.trunc(Number(_0x2ea68f.attempt) || 1)) && _0x15decf.state === "prepared");
            if (_0x442ac8) {
              _0x442ac8.state = normalizeText(_0x2ea68f.state);
              _0x442ac8.rawResponse = String(_0x2ea68f.rawResponse || "").slice(0, MAX_RAW_RESPONSE_CHARACTERS);
              _0x442ac8.error = normalizeText(_0x2ea68f.error);
              _0x442ac8.completedAt = _0x916a67;
            }
          }
          response_14ca45.invocations = response_14ca45.invocations.slice(-MAX_INVOCATIONS);
          response_14ca45.updatedAt = _0x916a67;
          await _0x3a4f56.onRunChange?.(cloneJson(response_14ca45));
        }
      });
      response_14ca45.status = "ready_to_commit";
      response_14ca45.candidateArtifact = cloneJson(_0xc4acc0);
      response_14ca45.checkpoint = null;
      response_14ca45.updatedAt = Date.now();
      await _0x3a4f56.onRunChange?.(cloneJson(response_14ca45));
      return {
        result: _0xc4acc0,
        run: cloneJson(response_14ca45),
        resumed: canResumeRun2
      };
    } catch (error_1b618b) {
      const _0x316c7c = error_1b618b?.partialResult && typeof error_1b618b.partialResult === "object" && !Array.isArray(error_1b618b.partialResult) ? cloneJson(error_1b618b.partialResult) : null;
      response_14ca45.status = "failed_retryable";
      response_14ca45.checkpoint = _0x316c7c ? {
        repairDraft: _0x316c7c
      } : response_14ca45.checkpoint;
      response_14ca45.errorCode = getErrorCode(error_1b618b);
      response_14ca45.error = normalizeText(error_1b618b?.message || error_1b618b);
      response_14ca45.updatedAt = Date.now();
      await _0x3a4f56.onRunChange?.(cloneJson(response_14ca45));
      error_1b618b.storyEpisodeScriptRun = cloneJson(response_14ca45);
      throw error_1b618b;
    }
  }
  return Object.freeze({
    execute: _0x1f2326
  });
}
export function createStoryEpisodeScriptWorkspaceController({
  state: _0x2e701c,
  generateEpisodeScript: _0x4a95ad,
  host = {}
} = {}) {
  const _0x39bb9e = typeof _0x4a95ad === "function" ? createStoryEpisodeScriptApplication({
    generateEpisodeScript: _0x4a95ad
  }) : null;
  async function _0x302a91(_0x207fd3, _0x1b615f = host.createProjectTaskToken(), {
    batch = null,
    regeneration = false
  } = {}) {
    const data = _0x1b615f.data;
    if (!host.isProjectTaskLive(_0x1b615f)) {
      return null;
    }
    if (data?.project?.sourceMode === "upload-original") {
      throw new Error("上传剧本保持原稿，不支持 AI 扩写分集正文。");
    }
    if (!_0x39bb9e) {
      throw new Error("完整分集剧本 Agent 尚未初始化。");
    }
    const index = data.episodes.findIndex(_0x449124 => _0x449124.id === _0x207fd3.id);
    if (index < 0 || !regeneration && !canGenerateStoryEpisodeScript(data.episodes, index)) {
      throw new Error("必须按顺序生成剧本；当前应先生成第 " + (getNextStoryEpisodeScriptIndex(data.episodes) + 1) + " 集。");
    }
    const planningContext = host.getPlanningContext(data, _0x1b615f);
    const _0x1a1814 = index > 0 ? data.episodes[index - 1] : null;
    const _0xd1315b = data.episodes[index + 1] || null;
    const _0x426a20 = {
      modelId: planningContext.model,
      provider: planningContext.provider,
      providerProfileId: planningContext.providerProfileId
    };
    const storyBackgroundTaskId = buildStoryBackgroundTaskId("episode-script", {
      episodeId: _0x207fd3.id
    });
    const _0x52072f = getStoryBackgroundTasks(data).find(_0x3c314f => _0x3c314f.id === storyBackgroundTaskId);
    let runFromTask = getRunFromTask(_0x52072f);
    const _0x1db087 = {
      project: planningContext.project,
      episode: _0x207fd3,
      episodeIndex: index,
      previousEpisode: _0x1a1814,
      nextEpisode: _0xd1315b,
      execution: _0x426a20,
      regeneration: regeneration
    };
    const canResumeRun2 = canResumeRun(runFromTask, _0x1db087);
    if (canResumeRun2 && runRequiresPaidRetry(runFromTask)) {
      const _0x561217 = await host.requestChoice({
        overlayId: "story-episode-script-paid-retry-" + _0x207fd3.id,
        title: "第 " + (index + 1) + " 集正文生成结果未知",
        message: "上次正文生成或正文修复请求可能已经提交并计费，但没有收到确定结果。只有你确认后才会再次请求正文。",
        fallbackValue: null,
        choices: [{
          label: "暂不重试",
          value: null,
          autofocus: true
        }, {
          label: "确认重新请求正文",
          value: "retry",
          primary: true
        }]
      });
      if (_0x561217 !== "retry") {
        throw new Error("已停止重复请求本集剧本。");
      }
      runFromTask = authorizePaidRetry(runFromTask);
    }
    const _0x5bb536 = async response_143b31 => {
      const _0xc0e62f = {
        type: "episode-script",
        scope: {
          episodeId: _0x207fd3.id
        },
        label: "生成第 " + (index + 1) + " 集完整剧本",
        status: response_143b31.status === "failed_retryable" ? "failed" : "running",
        resumable: true,
        modelId: response_143b31.input.execution.modelId,
        provider: response_143b31.input.execution.provider,
        message: response_143b31.error || _0x2e701c.episodeScriptGenerationStatus,
        error: response_143b31.error,
        resumePayload: createRunPayload(response_143b31),
        batch: batch
      };
      const _0x4da50f = getStoryBackgroundTasks(data).find(_0x53f732 => _0x53f732.id === storyBackgroundTaskId);
      if (_0x4da50f) {
        host.updateBackgroundTask(_0x1b615f, storyBackgroundTaskId, _0xc0e62f);
      } else {
        host.startBackgroundTask(_0x1b615f, {
          id: storyBackgroundTaskId,
          ..._0xc0e62f
        });
      }
      const _0x924fd0 = await host.persistNow();
      if (host.persistenceRequired() && !_0x924fd0) {
        throw new Error("分集剧本运行记录保存失败，已停止模型请求。");
      }
    };
    try {
      const _0x2c39de = await _0x39bb9e.execute({
        ..._0x1db087,
        resumeRun: canResumeRun2 ? runFromTask : null,
        onRunChange: _0x5bb536,
        onProgress: ({
          message: _0x34f8e2
        } = {}) => {
          if (!host.isProjectTaskLive(_0x1b615f)) {
            return;
          }
          const text = normalizeText(_0x34f8e2) || "正在生成第 " + (index + 1) + " 集完整剧本";
          host.updateBackgroundTask(_0x1b615f, storyBackgroundTaskId, {
            status: "running",
            message: text
          });
          if (host.isProjectTaskCurrent(_0x1b615f)) {
            _0x2e701c.episodeScriptGenerationStatus = text;
            host.renderPlanningProgress();
          }
        }
      });
      if (!host.isProjectTaskLive(_0x1b615f)) {
        return null;
      }
      let _0x56a9e0 = data;
      if (regeneration) {
        _0x56a9e0 = invalidateStoryPlanningDownstream(data, {
          episodeScriptStartIndex: index
        });
        _0x56a9e0.episodes[index] = mergeStoryEpisodeScript(_0x56a9e0.episodes[index], _0x2c39de.result);
        _0x1b615f.data = _0x56a9e0;
        host.registerProjectData(_0x1b615f);
        if (host.isProjectTaskCurrent(_0x1b615f)) {
          _0x2e701c.data = _0x56a9e0;
          host.resetDownstreamUi({
            selectedEpisodeId: _0x207fd3.id
          });
        }
      } else {
        _0x56a9e0.episodes[index] = mergeStoryEpisodeScript(_0x207fd3, _0x2c39de.result);
      }
      const _0x15e59f = host.syncCompiledScripts(_0x56a9e0);
      host.finishBackgroundTask(_0x1b615f, storyBackgroundTaskId, {
        status: "succeeded",
        message: "第 " + (index + 1) + " 集完整剧本已生成",
        resumable: false,
        resumePayload: createRunPayload(completeRun(_0x2c39de.run))
      });
      host.schedulePersistence({
        immediate: true
      });
      await host.persistNow();
      return {
        episode: _0x56a9e0.episodes[index],
        compiled: _0x15e59f
      };
    } catch (error_17fdcf) {
      if (host.isProjectTaskLive(_0x1b615f)) {
        const _0x4c2910 = error_17fdcf?.partialResult && typeof error_17fdcf.partialResult === "object" && !Array.isArray(error_17fdcf.partialResult) ? cloneJson(error_17fdcf.partialResult) : null;
        if (_0x4c2910) {
          data.episodes[index] = saveStoryEpisodeScriptDraft(data.episodes[index], _0x4c2910);
          host.schedulePersistence({
            immediate: true
          });
        }
        host.finishBackgroundTask(_0x1b615f, storyBackgroundTaskId, {
          status: "failed",
          message: _0x4c2910 ? "第 " + (index + 1) + " 集返回已保存，可继续修复" : "第 " + (index + 1) + " 集剧本生成失败",
          error: error_17fdcf?.message || "完整分集剧本生成失败。",
          resumable: true,
          ...(error_17fdcf?.storyEpisodeScriptRun ? {
            resumePayload: createRunPayload(error_17fdcf.storyEpisodeScriptRun)
          } : {})
        });
      }
      throw error_17fdcf;
    }
  }
  return Object.freeze({
    request: _0x302a91
  });
}
