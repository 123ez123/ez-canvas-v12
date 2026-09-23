import { resumeRunningHubAudioTask } from "../../api/aiAudioApi.js";
import { createGenerationResumePlanFromNode } from "../core/generationExecutionPlan.js";
import { isTaskRunning } from "../core/generationTaskUiState.js";
import { cancelTask, resumeTask } from "../core/generationTaskRuntime.js";
function normalizeText(_0x1adc95) {
  return String(_0x1adc95 || "").trim();
}
export function patchAudioVoicePersistedAnalysisSegment(_0xb56e8e = {}, _0x4d85cd = "", _0x4da328 = {}) {
  const text = normalizeText(_0x4d85cd);
  if (!text || !_0x4da328 || typeof _0x4da328 !== "object" || !Array.isArray(_0xb56e8e?.segments)) {
    return null;
  }
  const index = _0xb56e8e.segments.findIndex(_0xa32535 => normalizeText(_0xa32535?.id) === text);
  if (index < 0) {
    return null;
  }
  return {
    ..._0xb56e8e,
    segments: _0xb56e8e.segments.map((_0x3dd63f, _0x2a3262) => _0x2a3262 === index ? {
      ..._0x3dd63f,
      ..._0x4da328
    } : _0x3dd63f)
  };
}
function buildRecoveryNode(response_16e5ce = {}, _0x39b5ad = {}) {
  const _0x3653e2 = normalizeText(response_16e5ce.status).toLowerCase();
  const text = normalizeText(response_16e5ce.rhTaskId);
  return {
    ...response_16e5ce,
    provider: normalizeText(_0x39b5ad.provider) || "runninghubwf",
    adapterType: normalizeText(_0x39b5ad.adapterType) || "workflow",
    isGenerating: response_16e5ce.isGenerating === true || _0x3653e2 === "generating",
    jobStatus: normalizeText(response_16e5ce.jobStatus) || (_0x3653e2 === "generating" ? "running" : ""),
    rhTaskStatus: normalizeText(response_16e5ce.rhTaskStatus) || (_0x3653e2 === "generating" ? text ? "running" : "pending" : "")
  };
}
export function isAudioVoiceTaskRecoveryCandidate(response_47a8e9 = {}, _0x31f59a = {}) {
  return response_47a8e9.isGenerating === true || normalizeText(response_47a8e9.status).toLowerCase() === "generating" || isTaskRunning(buildRecoveryNode(response_47a8e9, _0x31f59a));
}
export function resolveAudioVoiceTaskModelId(_0x2800ed = {}, _0x996173 = {}) {
  return normalizeText(_0x2800ed?.taskModelId) || normalizeText(_0x2800ed?.voiceModelId) || normalizeText(_0x996173?.id) || "restored-audio-task";
}
export function createAudioVoiceTaskRecoveryManager({
  cancelTaskFn = cancelTask,
  resumeTaskFn = resumeTask,
  resumeAudioTaskFn = resumeRunningHubAudioTask
} = {}) {
  const map = new Map();
  async function _0x2165de({
    sourceNodeId: _0x277e86,
    segment: _0x952a3c,
    modelOption: _0x15ed4b,
    createTaskStore: _0x4515ec,
    buildResultPatch: _0x5253d0,
    getErrorMessage: _0x1b9c14,
    cancelledMessage: _0x5d3561
  }) {
    const text = normalizeText(_0x952a3c?.id);
    const text2 = normalizeText(_0x952a3c?.rhTaskId);
    const _0x23d41b = "audio-voice:" + (_0x277e86 || "source") + ":" + text;
    const _0x429f5f = _0x4515ec(text, _0x23d41b, _0x277e86);
    const text3 = normalizeText(_0x15ed4b?.provider) || "runninghubwf";
    const text4 = normalizeText(_0x15ed4b?.adapterType) || "workflow";
    const audioVoiceTaskModelId = resolveAudioVoiceTaskModelId(_0x952a3c, _0x15ed4b);
    const _0x1c80a5 = Number(_0x952a3c?.generationStartTime || _0x952a3c?.rhTaskStartedAt || 0) || Date.now();
    const _0x540d7d = () => ({
      status: "edited",
      error: "",
      rhStatusMessage: _0x5d3561
    });
    if (!text2) {
      return cancelTaskFn(_0x23d41b, {
        store: _0x429f5f,
        spec: {
          sourceNodeId: _0x277e86,
          provider: text3,
          adapterType: text4,
          cancelledBuilder: _0x540d7d
        },
        cancellable: true,
        abortLocal: true,
        cancelledBuilder: _0x540d7d
      });
    }
    const _0x3db0f0 = {
      provider: text3,
      adapterType: text4,
      audioWorkflowKey: audioVoiceTaskModelId
    };
    const abortController = new AbortController();
    const generationResumePlanFromNode = createGenerationResumePlanFromNode({
      kind: "audio",
      node: buildRecoveryNode(_0x952a3c, _0x15ed4b),
      payload: _0x3db0f0,
      sourceNodeId: _0x277e86,
      targetNodeId: _0x23d41b,
      trigger: "audio-voice-panel-recovery",
      taskType: "audio-generation",
      taskProtocol: "workflow",
      provider: text3,
      adapterType: text4,
      modelId: audioVoiceTaskModelId,
      executionId: normalizeText(_0x15ed4b?.executionId),
      taskId: text2,
      startedAt: _0x1c80a5,
      cancellable: _0x15ed4b?.cancellable === true,
      resumable: true,
      pauseOnAbort: false,
      completionFeedback: false,
      startBuilder: () => ({
        status: "generating",
        error: ""
      }),
      poll: ({
        taskId: _0x2509b3,
        signal: _0x4752be
      }) => resumeAudioTaskFn(_0x2509b3, _0x3db0f0, {
        signal: _0x4752be,
        useOpenapiQuery: true,
        pollImmediately: true
      }),
      resultBuilder: (_0x2045c9, _0x1a185e) => _0x5253d0(_0x2045c9, _0x1a185e, {
        segmentId: text,
        modelOption: _0x15ed4b,
        modelId: audioVoiceTaskModelId,
        startedAt: _0x1c80a5
      }),
      failureBuilder: _0x19daf9 => {
        const _0x5206db = _0x1b9c14(_0x19daf9);
        return {
          status: "edited",
          error: _0x5206db,
          rhStatusMessage: _0x5206db
        };
      },
      cancelledBuilder: _0x540d7d,
      parseError: _0x1b9c14
    });
    return resumeTaskFn(generationResumePlanFromNode, {
      store: _0x429f5f,
      startedAt: _0x1c80a5,
      abortController: abortController
    });
  }
  function _0x4168a2({
    sourceNodeId = "",
    segments = [],
    resolveModelOption: _0xb5feac,
    createTaskStore: _0x100af2,
    buildResultPatch: _0x589a25,
    getErrorMessage = _0x1d5230 => normalizeText(_0x1d5230?.message || _0x1d5230),
    cancelledMessage = ""
  } = {}) {
    if (!normalizeText(sourceNodeId) || typeof _0xb5feac !== "function" || typeof _0x100af2 !== "function" || typeof _0x589a25 !== "function") {
      return Promise.resolve([]);
    }
    const _0x466208 = (Array.isArray(segments) ? segments : []).filter(_0x4f243b => {
      const _0x347127 = _0xb5feac(_0x4f243b) || {};
      return isAudioVoiceTaskRecoveryCandidate(_0x4f243b, _0x347127);
    }).map(_0x3e0514 => {
      const _0x2fae0f = _0xb5feac(_0x3e0514) || {};
      const _0x357548 = [sourceNodeId, normalizeText(_0x3e0514.id), normalizeText(_0x3e0514.rhTaskId) || "orphaned"].join(":");
      const _0x24f8e0 = map.get(_0x357548);
      if (_0x24f8e0) {
        return _0x24f8e0;
      }
      const _0x82206 = _0x2165de({
        sourceNodeId: sourceNodeId,
        segment: _0x3e0514,
        modelOption: _0x2fae0f,
        createTaskStore: _0x100af2,
        buildResultPatch: _0x589a25,
        getErrorMessage: getErrorMessage,
        cancelledMessage: cancelledMessage
      }).finally(() => {
        if (map.get(_0x357548) === _0x82206) {
          map.delete(_0x357548);
        }
      });
      map.set(_0x357548, _0x82206);
      return _0x82206;
    });
    return Promise.allSettled(_0x466208);
  }
  return {
    recover: _0x4168a2,
    getActiveCount: () => map.size
  };
}
