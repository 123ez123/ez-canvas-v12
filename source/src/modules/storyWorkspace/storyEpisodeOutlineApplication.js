const STORY_EPISODE_OUTLINE_RUN_KIND = "story-episode-outline-run";
const STORY_EPISODE_OUTLINE_RUN_VERSION = 1;
const STORY_EPISODE_OUTLINE_STAGE_VERSION = "2";
const STORY_EPISODE_OUTLINE_SCHEMA_VERSION = "story-episode-outline/v2";
const STORY_EPISODE_OUTLINE_PROMPT_VERSION = "episode-outline-planning/v3";
const MAX_INVOCATIONS = 24;
const MAX_RAW_RESPONSE_CHARACTERS = 80000;
let runSequence = 0;
function normalizeText(_0x32d783) {
  return String(_0x32d783 || "").trim();
}
function cloneJson(_0x4e3842) {
  if (_0x4e3842 == null) {
    return _0x4e3842;
  }
  return JSON.parse(JSON.stringify(_0x4e3842));
}
function stableSerialize(_0x18532d) {
  if (Array.isArray(_0x18532d)) {
    return "[" + _0x18532d.map(stableSerialize).join(",") + "]";
  }
  if (_0x18532d && typeof _0x18532d === "object") {
    return "{" + Object.keys(_0x18532d).sort().map(_0x4ca6e9 => JSON.stringify(_0x4ca6e9) + ":" + stableSerialize(_0x18532d[_0x4ca6e9])).join(",") + "}";
  }
  return JSON.stringify(_0x18532d ?? null);
}
function fingerprintValue(_0x358310) {
  const _0x5dcf92 = stableSerialize(_0x358310);
  let _0x34d3f0 = 2166136261;
  for (let _0x4454a3 = 0; _0x4454a3 < _0x5dcf92.length; _0x4454a3 += 1) {
    _0x34d3f0 ^= _0x5dcf92.charCodeAt(_0x4454a3);
    _0x34d3f0 = Math.imul(_0x34d3f0, 16777619);
  }
  return "fnv1a-" + (_0x34d3f0 >>> 0).toString(16).padStart(8, "0");
}
function createRunId(_0x3e9337) {
  runSequence += 1;
  return "episode-planning:" + (normalizeText(_0x3e9337) || "project") + ":" + Date.now() + ":" + runSequence;
}
function getRunInput({
  project = {},
  constraints = {},
  execution = {}
} = {}) {
  return {
    projectId: normalizeText(project.id),
    summaryRevision: Math.max(0, Math.trunc(Number(project.summaryRevision) || 0)),
    summaryFingerprint: fingerprintValue({
      summary: normalizeText(project.summary),
      storyContract: project.storyContract || null,
      plotBeats: Array.isArray(project.plotBeats) ? project.plotBeats : [],
      continuityFacts: Array.isArray(project.continuityFacts) ? project.continuityFacts : []
    }),
    scriptMode: normalizeText(project.scriptMode) || "plot",
    constraints: cloneJson(constraints || {}),
    execution: {
      modelId: normalizeText(execution.modelId),
      provider: normalizeText(execution.provider),
      providerProfileId: normalizeText(execution.providerProfileId)
    },
    stageVersion: STORY_EPISODE_OUTLINE_STAGE_VERSION,
    promptVersion: STORY_EPISODE_OUTLINE_PROMPT_VERSION,
    schemaVersion: STORY_EPISODE_OUTLINE_SCHEMA_VERSION
  };
}
function normalizeInvocation(_0x32f181 = {}) {
  return {
    id: normalizeText(_0x32f181.id),
    stepId: normalizeText(_0x32f181.stepId),
    attempt: Math.max(1, Math.trunc(Number(_0x32f181.attempt) || 1)),
    state: normalizeText(_0x32f181.state),
    requestFingerprint: normalizeText(_0x32f181.requestFingerprint),
    rawResponse: String(_0x32f181.rawResponse || "").slice(0, MAX_RAW_RESPONSE_CHARACTERS),
    error: normalizeText(_0x32f181.error),
    preparedAt: Math.max(0, Number(_0x32f181.preparedAt || 0)),
    completedAt: Math.max(0, Number(_0x32f181.completedAt || 0)),
    retryAuthorizedAt: Math.max(0, Number(_0x32f181.retryAuthorizedAt || 0))
  };
}
export function normalizeStoryEpisodeOutlineRun(response_220e74) {
  if (!response_220e74 || typeof response_220e74 !== "object" || Array.isArray(response_220e74) || response_220e74.kind !== STORY_EPISODE_OUTLINE_RUN_KIND || Number(response_220e74.version) !== STORY_EPISODE_OUTLINE_RUN_VERSION) {
    return null;
  }
  return {
    kind: STORY_EPISODE_OUTLINE_RUN_KIND,
    version: STORY_EPISODE_OUTLINE_RUN_VERSION,
    id: normalizeText(response_220e74.id),
    status: normalizeText(response_220e74.status) || "running",
    inputFingerprint: normalizeText(response_220e74.inputFingerprint),
    input: cloneJson(response_220e74.input || {}),
    regenerationMode: response_220e74.regenerationMode === "rebuild" ? "rebuild" : "preserve",
    checkpoint: cloneJson(response_220e74.checkpoint || null),
    invocations: (Array.isArray(response_220e74.invocations) ? response_220e74.invocations : []).map(normalizeInvocation).filter(_0x5b60a3 => _0x5b60a3.id && _0x5b60a3.stepId).slice(-MAX_INVOCATIONS),
    candidateArtifact: cloneJson(response_220e74.candidateArtifact || null),
    errorCode: normalizeText(response_220e74.errorCode),
    error: normalizeText(response_220e74.error),
    createdAt: Math.max(0, Number(response_220e74.createdAt || 0)) || Date.now(),
    updatedAt: Math.max(0, Number(response_220e74.updatedAt || 0)) || Date.now()
  };
}
export function getStoryEpisodeOutlineRunFromTask(_0x2e4ef2 = {}) {
  const resumePayload = _0x2e4ef2?.resumePayload;
  if (resumePayload?.kind !== STORY_EPISODE_OUTLINE_RUN_KIND) {
    return null;
  }
  return normalizeStoryEpisodeOutlineRun(resumePayload.run);
}
export function createStoryEpisodeOutlineRun({
  project = {},
  constraints = {},
  execution = {},
  regenerationMode = "preserve"
} = {}) {
  const runInput = getRunInput({
    project: project,
    constraints: constraints,
    execution: execution
  });
  const _0x450dba = Date.now();
  return {
    kind: STORY_EPISODE_OUTLINE_RUN_KIND,
    version: STORY_EPISODE_OUTLINE_RUN_VERSION,
    id: createRunId(project.id),
    status: "running",
    inputFingerprint: fingerprintValue(runInput),
    input: runInput,
    regenerationMode: regenerationMode === "rebuild" ? "rebuild" : "preserve",
    checkpoint: null,
    invocations: [],
    candidateArtifact: null,
    errorCode: "",
    error: "",
    createdAt: _0x450dba,
    updatedAt: _0x450dba
  };
}
export function canResumeStoryEpisodeOutlineRun(_0x21b7fb, _0x201a4b = {}) {
  const storyEpisodeOutlineRun = normalizeStoryEpisodeOutlineRun(_0x21b7fb);
  if (!storyEpisodeOutlineRun || !["running", "failed_retryable", "ready_to_commit"].includes(storyEpisodeOutlineRun.status)) {
    return false;
  }
  const runInput = getRunInput(_0x201a4b);
  return storyEpisodeOutlineRun.inputFingerprint === fingerprintValue(runInput);
}
export function storyEpisodeOutlineRunRequiresPaidRetry(_0x535b27) {
  const storyEpisodeOutlineRun = normalizeStoryEpisodeOutlineRun(_0x535b27);
  return storyEpisodeOutlineRun?.invocations.some(_0x5ecc10 => ["prepared", "outcome-unknown"].includes(_0x5ecc10.state) && !_0x5ecc10.retryAuthorizedAt) === true;
}
export function authorizeStoryEpisodeOutlinePaidRetry(_0x48bab1) {
  const storyEpisodeOutlineRun = normalizeStoryEpisodeOutlineRun(_0x48bab1);
  if (!storyEpisodeOutlineRun) {
    return null;
  }
  const _0xf4340c = Date.now();
  storyEpisodeOutlineRun.invocations = storyEpisodeOutlineRun.invocations.map(_0x105c8c => ["prepared", "outcome-unknown"].includes(_0x105c8c.state) && !_0x105c8c.retryAuthorizedAt ? {
    ..._0x105c8c,
    retryAuthorizedAt: _0xf4340c
  } : _0x105c8c);
  storyEpisodeOutlineRun.updatedAt = _0xf4340c;
  return storyEpisodeOutlineRun;
}
export function createStoryEpisodeOutlineRunPayload(_0x251c09) {
  return {
    kind: STORY_EPISODE_OUTLINE_RUN_KIND,
    run: cloneJson(normalizeStoryEpisodeOutlineRun(_0x251c09))
  };
}
export function completeStoryEpisodeOutlineRun(_0x341cee) {
  const storyEpisodeOutlineRun = normalizeStoryEpisodeOutlineRun(_0x341cee);
  if (!storyEpisodeOutlineRun) {
    return null;
  }
  return {
    ...storyEpisodeOutlineRun,
    status: "succeeded",
    candidateArtifact: null,
    errorCode: "",
    error: "",
    updatedAt: Date.now()
  };
}
function createInvocationId(_0x326298, _0xa386b3) {
  return _0x326298.id + ":" + _0xa386b3.stepId + ":" + _0xa386b3.attempt + ":" + (_0x326298.invocations.length + 1);
}
function getPersistedResumeResponses(response_16ce49) {
  if (response_16ce49.status !== "running") {
    return {};
  }
  return response_16ce49.invocations.reduce((_0x43f0c5, _0x4d06cd) => {
    if (_0x4d06cd.state === "completed" && _0x4d06cd.rawResponse) {
      _0x43f0c5[_0x4d06cd.stepId] = {
        attempt: _0x4d06cd.attempt,
        response: _0x4d06cd.rawResponse
      };
    }
    return _0x43f0c5;
  }, {});
}
function getErrorCode(_0x5c2414) {
  return normalizeText(_0x5c2414?.code) || (/应返回.*实际返回|校验|缺少|引用/.test(normalizeText(_0x5c2414?.message)) ? "MODEL_OUTPUT_VALIDATION_FAILED" : "STORY_EPISODE_PLANNING_FAILED");
}
export function createStoryEpisodeOutlineApplication({
  planEpisodes: _0x24c766
} = {}) {
  if (typeof _0x24c766 !== "function") {
    throw new TypeError("planEpisodes must be a function");
  }
  async function _0x4b57dd({
    project = {},
    constraints = {},
    execution = {},
    regenerationMode = "preserve",
    resumeRun = null,
    onRunChange = null,
    onProgress = null
  } = {}) {
    const storyEpisodeOutlineRun = normalizeStoryEpisodeOutlineRun(resumeRun);
    const execution2 = storyEpisodeOutlineRun?.input?.execution || execution;
    const canResumeStoryEpisodeOutlineRun2 = canResumeStoryEpisodeOutlineRun(storyEpisodeOutlineRun, {
      project: project,
      constraints: constraints,
      execution: execution2
    });
    if (canResumeStoryEpisodeOutlineRun2 && storyEpisodeOutlineRun.status === "ready_to_commit" && storyEpisodeOutlineRun.candidateArtifact) {
      return {
        result: cloneJson(storyEpisodeOutlineRun.candidateArtifact),
        run: cloneJson(storyEpisodeOutlineRun),
        resumed: true
      };
    }
    let response_23fca4 = canResumeStoryEpisodeOutlineRun2 ? storyEpisodeOutlineRun : createStoryEpisodeOutlineRun({
      project: project,
      constraints: constraints,
      execution: execution,
      regenerationMode: regenerationMode
    });
    const _0x5e3fc0 = response_23fca4.status === "running";
    response_23fca4.status = "running";
    response_23fca4.errorCode = "";
    response_23fca4.error = "";
    response_23fca4.updatedAt = Date.now();
    await onRunChange?.(cloneJson(response_23fca4));
    try {
      const _0x5e77fc = await _0x24c766({
        project: project,
        constraints: constraints,
        model: response_23fca4.input.execution.modelId,
        provider: response_23fca4.input.execution.provider,
        providerProfileId: response_23fca4.input.execution.providerProfileId,
        resumeCheckpoint: cloneJson(response_23fca4.checkpoint),
        resumeResponses: _0x5e3fc0 ? getPersistedResumeResponses(response_23fca4) : {},
        onProgress: onProgress,
        onCheckpoint: async _0x315231 => {
          response_23fca4.checkpoint = cloneJson(_0x315231);
          response_23fca4.updatedAt = Date.now();
          await onRunChange?.(cloneJson(response_23fca4));
        },
        onInvocation: async (_0x51a3b2 = {}) => {
          const _0x46d009 = Date.now();
          if (_0x51a3b2.state === "prepared") {
            response_23fca4.invocations.push(normalizeInvocation({
              id: createInvocationId(response_23fca4, _0x51a3b2),
              stepId: _0x51a3b2.stepId,
              attempt: _0x51a3b2.attempt,
              state: "prepared",
              requestFingerprint: fingerprintValue({
                model: _0x51a3b2.requestPayload?.model,
                provider: _0x51a3b2.requestPayload?.provider,
                prompt: _0x51a3b2.requestPayload?.prompt,
                structuredOutput: _0x51a3b2.requestPayload?.structuredOutput
              }),
              preparedAt: _0x46d009
            }));
          } else {
            const _0x98aabf = [...response_23fca4.invocations].reverse().find(_0x1edea1 => _0x1edea1.stepId === normalizeText(_0x51a3b2.stepId) && _0x1edea1.attempt === Math.max(1, Math.trunc(Number(_0x51a3b2.attempt) || 1)) && _0x1edea1.state === "prepared");
            if (_0x98aabf) {
              _0x98aabf.state = normalizeText(_0x51a3b2.state);
              _0x98aabf.rawResponse = String(_0x51a3b2.rawResponse || "").slice(0, MAX_RAW_RESPONSE_CHARACTERS);
              _0x98aabf.error = normalizeText(_0x51a3b2.error);
              _0x98aabf.completedAt = _0x46d009;
            }
          }
          response_23fca4.invocations = response_23fca4.invocations.slice(-MAX_INVOCATIONS);
          response_23fca4.updatedAt = _0x46d009;
          await onRunChange?.(cloneJson(response_23fca4));
        }
      });
      response_23fca4.status = "ready_to_commit";
      response_23fca4.candidateArtifact = cloneJson(_0x5e77fc);
      response_23fca4.updatedAt = Date.now();
      await onRunChange?.(cloneJson(response_23fca4));
      return {
        result: _0x5e77fc,
        run: cloneJson(response_23fca4),
        resumed: canResumeStoryEpisodeOutlineRun2
      };
    } catch (error_43bb7b) {
      response_23fca4.status = "failed_retryable";
      response_23fca4.errorCode = getErrorCode(error_43bb7b);
      response_23fca4.error = normalizeText(error_43bb7b?.message || error_43bb7b);
      response_23fca4.updatedAt = Date.now();
      await onRunChange?.(cloneJson(response_23fca4));
      error_43bb7b.storyEpisodeOutlineRun = cloneJson(response_23fca4);
      throw error_43bb7b;
    }
  }
  return Object.freeze({
    execute: _0x4b57dd
  });
}
export function createStoryEpisodeOutlineWorkspaceController({
  state: _0x18db86,
  planEpisodes: _0x55c769,
  host = {}
} = {}) {
  const _0xf2ae97 = typeof _0x55c769 === "function" ? createStoryEpisodeOutlineApplication({
    planEpisodes: _0x55c769
  }) : null;
  async function _0x29a58f({
    confirmRegeneration = true
  } = {}) {
    if (_0x18db86.storyPlanningOperation) {
      return false;
    }
    if (!_0xf2ae97) {
      host.showToast?.("分集规划 Agent 尚未初始化。", "error");
      return false;
    }
    if (!normalizeText(_0x18db86.data.project?.summary)) {
      host.showToast?.("请先生成剧本摘要。", "warn");
      return false;
    }
    const projectTaskToken = host.createProjectTaskToken();
    const data = projectTaskToken.data;
    const planningContext = host.getPlanningContext(data, projectTaskToken);
    const _0x2ad76f = {
      modelId: planningContext.model,
      provider: planningContext.provider,
      providerProfileId: planningContext.providerProfileId
    };
    const _0x4db387 = "episode-planning";
    const _0x3a6435 = getStoryBackgroundTasks(data).find(_0x529af3 => _0x529af3.id === _0x4db387);
    let storyEpisodeOutlineRunFromTask = getStoryEpisodeOutlineRunFromTask(_0x3a6435);
    const canResumeStoryEpisodeOutlineRun2 = canResumeStoryEpisodeOutlineRun(storyEpisodeOutlineRunFromTask, {
      project: planningContext.project,
      constraints: planningContext.project.planning,
      execution: storyEpisodeOutlineRunFromTask?.input?.execution || _0x2ad76f
    });
    let _0x40f605 = canResumeStoryEpisodeOutlineRun2 ? storyEpisodeOutlineRunFromTask.regenerationMode : "preserve";
    if (!canResumeStoryEpisodeOutlineRun2 && confirmRegeneration && _0x18db86.data.episodes.length) {
      _0x40f605 = await host.requestRegenerationMode?.({
        title: "重新规划分集",
        message: "重新生成分集大纲会清空受影响的完整分集剧本，请确认是否继续。"
      });
      if (!_0x40f605) {
        return false;
      }
    }
    if (canResumeStoryEpisodeOutlineRun2 && storyEpisodeOutlineRunRequiresPaidRetry(storyEpisodeOutlineRunFromTask)) {
      const _0x4a93b8 = await host.requestChoice?.({
        overlayId: "story-episode-planning-paid-retry-overlay",
        title: "上次模型请求结果未知",
        message: "上次请求可能已经提交并计费，但没有收到确定结果。只有你确认后才会重新请求当前批次。",
        fallbackValue: null,
        choices: [{
          label: "暂不重试",
          value: null,
          autofocus: true
        }, {
          label: "确认重新请求",
          value: "retry",
          primary: true
        }]
      });
      if (_0x4a93b8 !== "retry") {
        return false;
      }
      storyEpisodeOutlineRunFromTask = authorizeStoryEpisodeOutlinePaidRetry(storyEpisodeOutlineRunFromTask);
    }
    const _0x16763b = _0x18db86.data.episodes.length;
    host.setPlanningOperation("planning-episode-outlines", "正在生成所有分集大纲");
    const _0x3eeed5 = async response_5e2571 => {
      const _0x4b1541 = {
        type: "episode-planning",
        label: "生成分集大纲",
        status: response_5e2571.status === "failed_retryable" ? "failed" : "running",
        resumable: true,
        modelId: response_5e2571.input.execution.modelId,
        provider: response_5e2571.input.execution.provider,
        message: response_5e2571.error || _0x18db86.storyPlanningStatus,
        error: response_5e2571.error,
        resumePayload: createStoryEpisodeOutlineRunPayload(response_5e2571)
      };
      const _0x1ea24b = getStoryBackgroundTasks(data).find(_0x837631 => _0x837631.id === _0x4db387);
      if (_0x1ea24b) {
        host.updateBackgroundTask(projectTaskToken, _0x4db387, _0x4b1541);
      } else {
        host.startBackgroundTask(projectTaskToken, {
          id: _0x4db387,
          ..._0x4b1541
        });
      }
      const _0x51f2ca = await host.persistNow();
      if (host.persistenceRequired?.() && !_0x51f2ca) {
        throw new Error("分集大纲运行记录保存失败，已停止模型请求。");
      }
    };
    try {
      const _0xcdbe8b = await _0xf2ae97.execute({
        project: planningContext.project,
        constraints: planningContext.project.planning,
        execution: _0x2ad76f,
        regenerationMode: _0x40f605,
        resumeRun: canResumeStoryEpisodeOutlineRun2 ? storyEpisodeOutlineRunFromTask : null,
        onRunChange: _0x3eeed5,
        onProgress: ({
          message: _0xc2ef87
        } = {}) => {
          if (!host.isProjectTaskLive(projectTaskToken)) {
            return;
          }
          const text = normalizeText(_0xc2ef87) || "正在生成所有分集大纲";
          host.updateBackgroundTask(projectTaskToken, _0x4db387, {
            status: "running",
            message: text
          });
          if (host.isProjectTaskCurrent(projectTaskToken)) {
            _0x18db86.storyPlanningStatus = text;
            host.syncPlanningLoading();
          }
        }
      });
      if (!host.isProjectTaskLive(projectTaskToken)) {
        return false;
      }
      const _0x595104 = invalidateStoryPlanningDownstream(data, {
        clearEpisodeOutlines: true
      });
      _0x595104.project.storyFacts = [...new Set([...normalizeGeneratedStoryContinuityFacts(_0x595104.project.continuityFacts), ...normalizeGeneratedStoryContinuityFacts(_0xcdbe8b.result?.storyFacts)])];
      _0x595104.episodes = mergeStoryEpisodePlans(_0x595104.episodes, _0xcdbe8b.result?.episodes, {
        assets: _0x595104.assets,
        preserveMedia: false
      });
      projectTaskToken.data = _0x595104;
      host.registerProjectData(projectTaskToken);
      projectTaskToken.data.project.outlineStatus = "completed";
      projectTaskToken.data.project.outlineSourceSummaryRevision = Math.max(0, Math.trunc(Number(projectTaskToken.data.project.summaryRevision) || 0));
      if (host.isProjectTaskCurrent(projectTaskToken)) {
        _0x18db86.data = projectTaskToken.data;
        host.resetDownstreamUi({
          selectedEpisodeId: projectTaskToken.data.episodes[0]?.id || ""
        });
      }
      host.schedulePersistence({
        immediate: true
      });
      const _0x42ef8b = Math.max(0, projectTaskToken.data.episodes.length - _0x16763b);
      host.notifyComplete(_0x42ef8b ? "分集规划完成，新增 " + _0x42ef8b + " 集。" : "已规划 " + projectTaskToken.data.episodes.length + " 集。", projectTaskToken, {
        step: 1,
        outlineSectionId: "episodes"
      }, {
        notificationMessage: "分集大纲生成完成。"
      });
      host.finishBackgroundTask(projectTaskToken, _0x4db387, {
        status: "succeeded",
        message: "已规划 " + projectTaskToken.data.episodes.length + " 集",
        resumable: false,
        resumePayload: createStoryEpisodeOutlineRunPayload(completeStoryEpisodeOutlineRun(_0xcdbe8b.run))
      });
      await host.persistNow();
      if (host.isProjectTaskCurrent(projectTaskToken)) {
        _0x18db86.storyPlanningOperation = "";
        _0x18db86.storyPlanningStatus = "";
        host.render();
      }
      return true;
    } catch (error_293090) {
      if (!host.isProjectTaskLive(projectTaskToken)) {
        return false;
      }
      host.finishBackgroundTask(projectTaskToken, _0x4db387, {
        status: "failed",
        message: "分集规划失败",
        error: error_293090?.message || "分集规划失败。",
        resumable: true,
        ...(error_293090?.storyEpisodeOutlineRun ? {
          resumePayload: createStoryEpisodeOutlineRunPayload(error_293090.storyEpisodeOutlineRun)
        } : {})
      });
      const text = normalizeText(error_293090?.message);
      host.showTaskResultToast(text ? text + " 已有大纲和下游内容均已保留。" : "分集规划失败，已有大纲和下游内容均已保留。", "error", error_293090);
      return false;
    } finally {
      if (host.isProjectTaskCurrent(projectTaskToken) && _0x18db86.storyPlanningOperation === "planning-episode-outlines") {
        _0x18db86.storyPlanningOperation = "";
        _0x18db86.storyPlanningStatus = "";
        host.render();
      }
    }
  }
  return Object.freeze({
    execute: _0x29a58f
  });
}
import { getStoryBackgroundTasks } from "./storyBackgroundTasks.js";
import { mergeStoryEpisodePlans } from "./storyPlanningData.js";
import { invalidateStoryPlanningDownstream, normalizeGeneratedStoryContinuityFacts } from "./storyProjectPlanning.js";
