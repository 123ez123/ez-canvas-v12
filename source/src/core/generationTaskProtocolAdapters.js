const PROTOCOL_ALIASES = Object.freeze({
  workflow: "workflow",
  runninghub: "workflow",
  runninghubworkflow: "workflow",
  rh: "workflow",
  asyncmodelapi: "asyncModelApi",
  async_model_api: "asyncModelApi",
  "async-model-api": "asyncModelApi",
  modelapi: "asyncModelApi",
  model_api: "asyncModelApi",
  "model-api": "asyncModelApi",
  dreamina: "dreamina"
});
function normalizeText(_0x90a079) {
  return String(_0x90a079 || "").trim();
}
function normalizeAdapterType(_0x5085d7) {
  return normalizeText(_0x5085d7).toLowerCase().replaceAll(/[_-]/gu, "");
}
function firstText(..._0x3878df) {
  for (const _0x4e0399 of _0x3878df) {
    const text = normalizeText(_0x4e0399);
    if (text) {
      return text;
    }
  }
  return "";
}
function positiveTime(..._0x249849) {
  for (const _0x37a675 of _0x249849) {
    const _0x191b1c = Number(_0x37a675);
    if (Number.isFinite(_0x191b1c) && _0x191b1c > 0) {
      return _0x191b1c;
    }
  }
  return 0;
}
function normalizeStatus(_0x18986f, _0x321229 = "pending") {
  return normalizeText(_0x18986f || _0x321229) || _0x321229;
}
function normalizeNumber(_0x3ea5dc, _0x33e097 = 0) {
  const _0x397b3c = Number(_0x3ea5dc);
  if (Number.isFinite(_0x397b3c)) {
    return _0x397b3c;
  } else {
    return _0x33e097;
  }
}
function normalizeRecord(_0xab86a5) {
  if (_0xab86a5 && typeof _0xab86a5 === "object" && !Array.isArray(_0xab86a5)) {
    return _0xab86a5;
  } else {
    return {};
  }
}
const PROTOCOL_ADAPTERS = Object.freeze({
  workflow: Object.freeze({
    id: "workflow",
    adapterType: "workflow",
    async: false,
    taskIdField: "rhTaskId",
    statusField: "rhTaskStatus",
    startedAtField: "rhTaskStartedAt",
    recoveringField: "rhTaskRecovering",
    readTaskId: (_0x13c27c = {}, _0x2a15f3 = "") => firstText(_0x2a15f3, _0x13c27c.rhTaskId),
    readStartedAt: (_0x7d3117 = {}, _0x44eff0 = 0) => positiveTime(_0x44eff0, _0x7d3117.rhTaskStartedAt, _0x7d3117.generationStartTime),
    buildPatch: ({
      taskId = "",
      status = "pending",
      startedAt = 0,
      recovering = false,
      useOpenapiQuery = false
    } = {}) => ({
      rhTaskId: normalizeText(taskId),
      rhTaskStatus: normalizeStatus(status),
      rhTaskStartedAt: normalizeNumber(startedAt),
      rhTaskRecovering: recovering === true,
      rhTaskUseOpenapiQuery: useOpenapiQuery === true
    })
  }),
  dreamina: Object.freeze({
    id: "dreamina",
    adapterType: "localRuntime",
    async: false,
    taskIdField: "dreaminaSubmitId",
    statusField: "dreaminaTaskStatus",
    startedAtField: "dreaminaTaskStartedAt",
    recoveringField: "dreaminaTaskRecovering",
    readTaskId: (_0x4a2db5 = {}, _0xabe9b6 = "") => firstText(_0xabe9b6, _0x4a2db5.dreaminaSubmitId),
    readStartedAt: (_0x1b89a2 = {}, _0x34aba1 = 0) => positiveTime(_0x34aba1, _0x1b89a2.dreaminaTaskStartedAt, _0x1b89a2.generationStartTime),
    buildPatch: ({
      taskId = "",
      submitId = taskId,
      status = "pending",
      phase = "generating",
      label = "",
      startedAt = 0,
      lastCheckedAt = Date.now(),
      recovering = false,
      raw = {},
      defaultLabel = ""
    } = {}) => {
      const text = normalizeText(defaultLabel);
      return {
        dreaminaSubmitId: normalizeText(submitId),
        dreaminaTaskStatus: normalizeStatus(status),
        dreaminaTaskPhase: normalizeStatus(phase, "generating"),
        dreaminaTaskLabel: normalizeText(label || text),
        dreaminaTaskStartedAt: normalizeNumber(startedAt),
        dreaminaTaskLastCheckedAt: normalizeNumber(lastCheckedAt, Date.now()),
        dreaminaTaskRecovering: recovering === true,
        dreaminaTaskLastRaw: normalizeRecord(raw)
      };
    }
  }),
  asyncModelApi: Object.freeze({
    id: "asyncModelApi",
    adapterType: "modelApi",
    async: true,
    taskIdField: "asyncTaskId",
    statusField: "asyncTaskStatus",
    startedAtField: "asyncTaskStartedAt",
    recoveringField: "asyncTaskRecovering",
    readTaskId: (_0x20581e = {}, _0x214475 = "") => firstText(_0x214475, _0x20581e.asyncTaskId),
    readStartedAt: (_0x4e2c62 = {}, _0x8ca1c2 = 0) => positiveTime(_0x8ca1c2, _0x4e2c62.asyncTaskStartedAt, _0x4e2c62.generationStartTime),
    buildPatch: ({
      provider = "",
      kind = "generation",
      taskId = "",
      status = "pending",
      startedAt = 0,
      recovering = false
    } = {}) => ({
      asyncTaskProvider: normalizeText(provider),
      asyncTaskKind: normalizeText(kind) || "generation",
      asyncTaskId: normalizeText(taskId),
      asyncTaskStatus: normalizeStatus(status),
      asyncTaskStartedAt: normalizeNumber(startedAt),
      asyncTaskRecovering: recovering === true
    })
  })
});
export const GENERATION_TASK_PROTOCOLS = Object.freeze({
  WORKFLOW: "workflow",
  DREAMINA: "dreamina",
  ASYNC_MODEL_API: "asyncModelApi"
});
export function normalizeGenerationTaskProtocol(_0x39ca1c) {
  const _0x349a9f = normalizeText(_0x39ca1c).toLowerCase();
  return PROTOCOL_ALIASES[_0x349a9f] || "";
}
export function getGenerationTaskProtocolAdapter(_0x571929) {
  const generationTaskProtocol = normalizeGenerationTaskProtocol(_0x571929);
  return PROTOCOL_ADAPTERS[generationTaskProtocol] || null;
}
export function inferGenerationTaskProtocol({
  taskProtocol = "",
  adapterType = "",
  provider = "",
  async: _0x3f37c3 = false,
  node = {}
} = {}) {
  const text = normalizeText(taskProtocol);
  const _0x403216 = text === "modelApi" && _0x3f37c3 !== true ? "" : normalizeGenerationTaskProtocol(text);
  if (_0x403216) {
    return _0x403216;
  }
  const adapterType2 = normalizeAdapterType(adapterType || node.taskAdapterType || node.adapterType);
  if (adapterType2 === "workflow") {
    return GENERATION_TASK_PROTOCOLS.WORKFLOW;
  }
  if (firstText(node.asyncTaskId)) {
    return GENERATION_TASK_PROTOCOLS.ASYNC_MODEL_API;
  }
  if (firstText(node.dreaminaSubmitId)) {
    return GENERATION_TASK_PROTOCOLS.DREAMINA;
  }
  if (adapterType2 === "modelapi" && _0x3f37c3 === true) {
    return GENERATION_TASK_PROTOCOLS.ASYNC_MODEL_API;
  }
  if (adapterType2 === "localruntime" && normalizeText(provider || node.provider).toLowerCase() === "dreamina") {
    return GENERATION_TASK_PROTOCOLS.DREAMINA;
  }
  return "";
}
export function resolveGenerationTaskProtocolAdapter(_0x53a977 = {}) {
  return getGenerationTaskProtocolAdapter(inferGenerationTaskProtocol(_0x53a977));
}
export function listGenerationTaskProtocolAdapters() {
  return Object.values(PROTOCOL_ADAPTERS);
}
export function buildGenerationTaskProtocolPatch(_0x45b9aa, _0xa33b87 = {}) {
  const generationTaskProtocolAdapter = getGenerationTaskProtocolAdapter(_0x45b9aa);
  if (!generationTaskProtocolAdapter) {
    throw new Error("Unknown generation task protocol: " + normalizeText(_0x45b9aa));
  }
  return generationTaskProtocolAdapter.buildPatch(_0xa33b87);
}
