import { getGenerationTaskProtocolAdapter, inferGenerationTaskProtocol } from "./generationTaskProtocolAdapters.js";
const ADAPTER_TYPE_ALIASES = Object.freeze({
  workflow: "workflow",
  modelapi: "modelApi",
  model_api: "modelApi",
  "model-api": "modelApi",
  localruntime: "localRuntime",
  local_runtime: "localRuntime",
  "local-runtime": "localRuntime"
});
function compactIdPart(_0x280638, _0x248e10 = "") {
  return String(_0x280638 || _0x248e10).trim().replace(/\s+/g, "-");
}
function firstTrimmed(..._0x4c4822) {
  for (const _0x4fdf76 of _0x4c4822) {
    const _0x253746 = String(_0x4fdf76 || "").trim();
    if (_0x253746) {
      return _0x253746;
    }
  }
  return "";
}
export function normalizeGenerationAdapterType(_0x2ee406, _0x138845 = "modelApi") {
  const _0x1af26d = String(_0x2ee406 || _0x138845).trim().toLowerCase();
  return ADAPTER_TYPE_ALIASES[_0x1af26d] || _0x138845;
}
export function resolveGenerationTaskIdentity(_0x44393b = {}) {
  const {
    kind = "generation",
    node = {},
    payload = {},
    taskProtocol = "",
    provider = "",
    adapterType = "",
    modelId = "",
    executionId = "",
    taskId = "",
    startedAt = 0
  } = _0x44393b || {};
  const _0x19fe12 = inferGenerationTaskProtocol({
    taskProtocol: taskProtocol,
    adapterType: adapterType,
    provider: provider,
    node: node,
    async: taskProtocol === "asyncModelApi"
  });
  const generationTaskProtocolAdapter = getGenerationTaskProtocolAdapter(_0x19fe12);
  const generationAdapterType = normalizeGenerationAdapterType(adapterType || node.taskAdapterType || node.adapterType || generationTaskProtocolAdapter?.adapterType);
  const _0x42b8a8 = firstTrimmed(provider, node.taskProvider, payload?.provider, _0x19fe12 === "asyncModelApi" ? node.asyncTaskProvider : "", node.provider, _0x19fe12 === "workflow" ? "runninghubwf" : "", _0x19fe12 === "dreamina" ? "dreamina" : "", generationAdapterType);
  const _0x323a5a = firstTrimmed(modelId, node.taskModelId, payload?.model, node.model);
  const _0x42555a = firstTrimmed(executionId, node.taskExecutionId, buildGenerationExecutionId({
    kind: kind,
    provider: _0x42b8a8,
    adapterType: generationAdapterType,
    modelId: _0x323a5a
  }));
  return {
    protocol: _0x19fe12,
    provider: _0x42b8a8,
    adapterType: generationAdapterType,
    modelId: _0x323a5a,
    executionId: _0x42555a,
    taskId: generationTaskProtocolAdapter?.readTaskId(node, taskId) || firstTrimmed(taskId, node.rhTaskId, node.asyncTaskId, node.dreaminaSubmitId, node.taskId),
    startedAt: generationTaskProtocolAdapter?.readStartedAt(node, startedAt) || Number(startedAt || node.generationStartTime || 0),
    async: generationTaskProtocolAdapter?.async === true
  };
}
export function buildGenerationExecutionId({
  kind: _0x2e205b,
  provider: _0x2ded01,
  adapterType: _0x1e3f9b,
  modelId: _0x3da94a,
  fallbackModel = "default"
} = {}) {
  const _0x174563 = compactIdPart(_0x2e205b, "generation");
  const _0x56636d = compactIdPart(_0x2ded01, normalizeGenerationAdapterType(_0x1e3f9b, "modelApi"));
  const _0xb963af = compactIdPart(_0x3da94a, fallbackModel);
  return _0x174563 + "." + _0x56636d + "." + _0xb963af;
}
export function createGenerationExecutionPlan(_0x512413 = {}) {
  const {
    kind = "generation",
    sourceNodeId = "",
    targetNodeId = "",
    trigger = "node",
    taskType = "",
    provider = "",
    adapterType = "modelApi",
    modelId = "",
    executionId = "",
    payload: payload,
    cancellable: cancellable,
    resumable: resumable,
    protocol: _0x12c288 = "",
    taskProtocol = "",
    async: async,
    ..._0x3dbb84
  } = _0x512413 || {};
  const generationAdapterType = normalizeGenerationAdapterType(adapterType);
  const _0x3fa9b7 = generationAdapterType === "workflow";
  const _0x5270c8 = async === true && generationAdapterType === "modelApi";
  const _0x5ba9c0 = compactIdPart(provider || payload?.provider, generationAdapterType);
  const _0x4a1667 = inferGenerationTaskProtocol({
    taskProtocol: taskProtocol || _0x12c288,
    adapterType: generationAdapterType,
    provider: _0x5ba9c0,
    async: _0x5270c8
  }) || generationAdapterType;
  const _0x1da55a = String(modelId || payload?.model || "").trim();
  return {
    ..._0x3dbb84,
    sourceNodeId: sourceNodeId,
    targetNodeId: targetNodeId,
    trigger: trigger,
    taskType: String(taskType || kind + "-generation").trim(),
    provider: _0x5ba9c0,
    adapterType: generationAdapterType,
    protocol: _0x4a1667,
    modelId: _0x1da55a,
    executionId: String(executionId || "").trim() || buildGenerationExecutionId({
      kind: kind,
      provider: _0x5ba9c0,
      adapterType: generationAdapterType,
      modelId: _0x1da55a
    }),
    payload: payload,
    cancellable: cancellable === undefined ? _0x3fa9b7 : cancellable === true,
    resumable: resumable === undefined ? _0x3fa9b7 || _0x5270c8 : resumable === true,
    async: _0x5270c8,
    capabilities: {
      async: _0x5270c8,
      cancellable: cancellable === undefined ? _0x3fa9b7 : cancellable === true,
      resumable: resumable === undefined ? _0x3fa9b7 || _0x5270c8 : resumable === true
    }
  };
}
function createGenerationLifecyclePlan(_0x4fd4bc, _0x3afbf9 = {}) {
  const generationExecutionPlan = createGenerationExecutionPlan(_0x3afbf9);
  return {
    ...generationExecutionPlan,
    lifecycle: String(_0x4fd4bc || "submit")
  };
}
export function createGenerationSubmitPlan(_0x4b51d4 = {}) {
  return createGenerationLifecyclePlan("submit", _0x4b51d4);
}
export function createGenerationResumePlan(_0xa11f91 = {}) {
  return createGenerationLifecyclePlan("resume", {
    resumable: true,
    ..._0xa11f91
  });
}
export function createGenerationCancelPlan(_0x3d8f0c = {}) {
  return createGenerationLifecyclePlan("cancel", {
    cancellable: true,
    ..._0x3d8f0c
  });
}
function createGenerationPlanFromNode(_0x553059, _0x1105fa = {}) {
  const {
    node = {},
    payload = {},
    taskProtocol = "",
    provider = "",
    adapterType = "",
    modelId = "",
    executionId = "",
    taskId = "",
    startedAt = 0,
    ..._0x114cb1
  } = _0x1105fa || {};
  const generationTaskIdentity = resolveGenerationTaskIdentity({
    kind: _0x114cb1.kind,
    node: node,
    payload: payload,
    taskProtocol: taskProtocol,
    provider: provider,
    adapterType: adapterType,
    modelId: modelId,
    executionId: executionId,
    taskId: taskId,
    startedAt: startedAt
  });
  const _0x1be8fa = {
    ..._0x114cb1,
    provider: generationTaskIdentity.provider,
    adapterType: generationTaskIdentity.adapterType,
    modelId: generationTaskIdentity.modelId,
    executionId: generationTaskIdentity.executionId,
    payload: payload,
    taskId: generationTaskIdentity.taskId,
    startedAt: generationTaskIdentity.startedAt,
    taskProtocol: generationTaskIdentity.protocol,
    async: generationTaskIdentity.async
  };
  if (_0x553059 === "resume") {
    return createGenerationResumePlan(_0x1be8fa);
  }
  if (_0x553059 === "cancel") {
    return createGenerationCancelPlan(_0x1be8fa);
  }
  return createGenerationSubmitPlan(_0x1be8fa);
}
export function createGenerationSubmitPlanFromNode(_0x48929d = {}) {
  return createGenerationPlanFromNode("submit", _0x48929d);
}
export function createGenerationResumePlanFromNode(_0x566390 = {}) {
  return createGenerationPlanFromNode("resume", _0x566390);
}
export function createGenerationCancelPlanFromNode(_0x3feebb = {}) {
  return createGenerationPlanFromNode("cancel", _0x3feebb);
}
