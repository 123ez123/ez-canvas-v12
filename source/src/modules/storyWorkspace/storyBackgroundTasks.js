import { getWorkspaceProjectTaskPresentation } from "../workspaceProjectHome.js";
const ACTIVE_STATUSES = new Set(["queued", "submitting", "pending", "running", "recovering"]);
const TERMINAL_STATUSES = new Set(["succeeded", "failed", "cancelled", "interrupted"]);
const MAX_PERSISTED_TASKS = 60;
function normalizeText(_0x5bc0f5) {
  return String(_0x5bc0f5 || "").trim();
}
function normalizeStatus(_0x1c2459, _0x47a518 = "running") {
  const _0x351346 = normalizeText(_0x1c2459).toLowerCase();
  if (ACTIVE_STATUSES.has(_0x351346) || TERMINAL_STATUSES.has(_0x351346)) {
    return _0x351346;
  }
  return _0x47a518;
}
function normalizeScope(_0x2bd597 = {}) {
  const _0x43fba9 = _0x2bd597 && typeof _0x2bd597 === "object" && !Array.isArray(_0x2bd597) ? _0x2bd597 : {};
  return Object.fromEntries(Object.entries(_0x43fba9).map(([_0x429a9a, _0x5c7b37]) => [normalizeText(_0x429a9a), normalizeText(_0x5c7b37)]).filter(([_0x5cbe3f, _0x4f3de8]) => _0x5cbe3f && _0x4f3de8));
}
function getProject(_0x2a61fa = {}) {
  if (_0x2a61fa?.project && typeof _0x2a61fa.project === "object" && !Array.isArray(_0x2a61fa.project)) {
    return _0x2a61fa.project;
  } else {
    return null;
  }
}
function cloneSerializable(_0x164077) {
  if (!_0x164077 || typeof _0x164077 !== "object") {
    return null;
  }
  try {
    return JSON.parse(JSON.stringify(_0x164077));
  } catch {
    return null;
  }
}
function normalizeBatch(_0x37250a) {
  const _0x47deff = cloneSerializable(_0x37250a);
  if (!_0x47deff || Array.isArray(_0x47deff)) {
    return null;
  }
  const text = normalizeText(_0x47deff.id);
  const text2 = normalizeText(_0x47deff.type);
  if (!text || !text2) {
    return null;
  }
  const _0x30fb42 = Math.max(0, Math.trunc(Number(_0x47deff.total) || 0));
  const _0x5d1c4a = Math.max(0, Math.min(_0x30fb42 || Number.MAX_SAFE_INTEGER, Math.trunc(Number(_0x47deff.completed) || 0)));
  return {
    ..._0x47deff,
    id: text,
    type: text2,
    total: _0x30fb42,
    completed: _0x5d1c4a,
    label: normalizeText(_0x47deff.label)
  };
}
function countLogicalTasks(_0x421682 = []) {
  return new Set(_0x421682.map(_0x10ee77 => _0x10ee77.batch?.id ? "batch:" + _0x10ee77.batch.id : "task:" + _0x10ee77.id)).size;
}
function pruneTasks(_0x83221a = []) {
  const _0x171c9a = _0x83221a.filter(response_4d6d7f => ACTIVE_STATUSES.has(response_4d6d7f.status));
  const _0x1085fe = _0x83221a.filter(response_481f9c => !ACTIVE_STATUSES.has(response_481f9c.status)).sort((_0x5a2fed, _0x18bb21) => Number(_0x18bb21.updatedAt || 0) - Number(_0x5a2fed.updatedAt || 0));
  return [..._0x171c9a, ..._0x1085fe.slice(0, MAX_PERSISTED_TASKS)];
}
export function buildStoryBackgroundTaskId(_0x588e58, _0x27b0bc = {}) {
  const text = normalizeText(_0x588e58) || "task";
  const scope = normalizeScope(_0x27b0bc);
  const _0x7e456e = Object.keys(scope).sort().map(_0x61fcf4 => _0x61fcf4 + ":" + scope[_0x61fcf4]).join(":");
  if (_0x7e456e) {
    return text + ":" + _0x7e456e;
  } else {
    return text;
  }
}
export function normalizeStoryBackgroundTask(_0x345b88 = {}) {
  const response_23f769 = _0x345b88 && typeof _0x345b88 === "object" && !Array.isArray(_0x345b88) ? _0x345b88 : {};
  const text = normalizeText(response_23f769.type) || "task";
  const scope = normalizeScope(response_23f769.scope);
  const text2 = normalizeText(response_23f769.id) || buildStoryBackgroundTaskId(text, scope);
  const status = normalizeStatus(response_23f769.status);
  const _0x3adb1d = Math.max(0, Number(response_23f769.startedAt || 0)) || Date.now();
  const _0x4c3665 = Math.max(_0x3adb1d, Number(response_23f769.updatedAt || 0) || _0x3adb1d);
  const _0x346021 = TERMINAL_STATUSES.has(status) ? Math.max(_0x4c3665, Number(response_23f769.finishedAt || 0) || _0x4c3665) : 0;
  return {
    id: text2,
    type: text,
    scope: scope,
    label: normalizeText(response_23f769.label) || "生成任务",
    message: normalizeText(response_23f769.message),
    status: status,
    resumable: response_23f769.resumable === true,
    remoteTaskId: normalizeText(response_23f769.remoteTaskId || response_23f769.taskId),
    modelId: normalizeText(response_23f769.modelId),
    provider: normalizeText(response_23f769.provider),
    providerProfileId: normalizeText(response_23f769.providerProfileId),
    executionId: normalizeText(response_23f769.executionId),
    resumePayload: cloneSerializable(response_23f769.resumePayload),
    batch: normalizeBatch(response_23f769.batch),
    error: normalizeText(response_23f769.error),
    startedAt: _0x3adb1d,
    updatedAt: _0x4c3665,
    finishedAt: _0x346021
  };
}
export function getStoryBackgroundTasks(_0x567c54 = {}) {
  const project = getProject(_0x567c54);
  if (!project || !Array.isArray(project.backgroundTasks)) {
    return [];
  }
  return project.backgroundTasks.map(_0x10453d => normalizeStoryBackgroundTask(_0x10453d)).filter(_0x2b871c => _0x2b871c.id);
}
export function setStoryBackgroundTasks(_0x16d8de = {}, _0x493dec = []) {
  const project = getProject(_0x16d8de);
  if (!project) {
    return [];
  }
  const _0x416c55 = pruneTasks((Array.isArray(_0x493dec) ? _0x493dec : []).map(_0x24b144 => normalizeStoryBackgroundTask(_0x24b144)).filter(_0x2daed8 => _0x2daed8.id));
  project.backgroundTasks = _0x416c55;
  return _0x416c55;
}
export function startStoryBackgroundTask(_0xe67dc2 = {}, response_59c7e6 = {}) {
  const _0x1046ef = Date.now();
  const storyBackgroundTask = normalizeStoryBackgroundTask({
    ...response_59c7e6,
    status: normalizeStatus(response_59c7e6.status, "running"),
    startedAt: Number(response_59c7e6.startedAt || 0) || _0x1046ef,
    updatedAt: _0x1046ef,
    finishedAt: 0,
    error: ""
  });
  const _0x28d75d = getStoryBackgroundTasks(_0xe67dc2).filter(_0x2dd821 => _0x2dd821.id !== storyBackgroundTask.id);
  setStoryBackgroundTasks(_0xe67dc2, [storyBackgroundTask, ..._0x28d75d]);
  return storyBackgroundTask;
}
export function updateStoryBackgroundTask(_0x49ac62 = {}, _0x206702 = "", response_55a8f9 = {}) {
  const text = normalizeText(_0x206702);
  if (!text) {
    return null;
  }
  const storyBackgroundTasks = getStoryBackgroundTasks(_0x49ac62);
  const index = storyBackgroundTasks.findIndex(_0x3716b8 => _0x3716b8.id === text);
  if (index < 0) {
    return null;
  }
  const response_199dd1 = storyBackgroundTasks[index];
  const status = response_55a8f9.status ? normalizeStatus(response_55a8f9.status, response_199dd1.status) : response_199dd1.status;
  const _0x407767 = Date.now();
  const _0x22058c = TERMINAL_STATUSES.has(response_199dd1.status) && ACTIVE_STATUSES.has(status);
  const storyBackgroundTask = normalizeStoryBackgroundTask({
    ...response_199dd1,
    ...(_0x22058c ? {
      batch: null,
      error: "",
      startedAt: _0x407767,
      finishedAt: 0
    } : {}),
    ...response_55a8f9,
    id: text,
    status: status,
    startedAt: _0x22058c ? Number(response_55a8f9.startedAt || 0) || _0x407767 : response_199dd1.startedAt,
    updatedAt: _0x407767,
    finishedAt: TERMINAL_STATUSES.has(status) ? Number(response_55a8f9.finishedAt || 0) || _0x407767 : 0
  });
  storyBackgroundTasks[index] = storyBackgroundTask;
  setStoryBackgroundTasks(_0x49ac62, storyBackgroundTasks);
  return storyBackgroundTask;
}
export function updateStoryBackgroundTaskBatch(_0xc5e9c4 = {}, _0x578177 = "", _0x1a8da6 = {}) {
  const text = normalizeText(_0x578177);
  const _0x93c61f = cloneSerializable(_0x1a8da6);
  if (!text || !_0x93c61f || Array.isArray(_0x93c61f)) {
    return 0;
  }
  const storyBackgroundTasks = getStoryBackgroundTasks(_0xc5e9c4);
  let _0x52d26a = 0;
  const _0x40c825 = Date.now();
  const _0xc9dc22 = storyBackgroundTasks.map(response_420606 => {
    if (!ACTIVE_STATUSES.has(response_420606.status) || response_420606.batch?.id !== text) {
      return response_420606;
    }
    _0x52d26a += 1;
    return normalizeStoryBackgroundTask({
      ...response_420606,
      batch: {
        ...response_420606.batch,
        ..._0x93c61f,
        id: text
      },
      updatedAt: _0x40c825
    });
  });
  if (_0x52d26a) {
    setStoryBackgroundTasks(_0xc5e9c4, _0xc9dc22);
  }
  return _0x52d26a;
}
export function finishStoryBackgroundTask(_0x25d437 = {}, _0x26f98e = "", {
  status = "succeeded",
  message = "",
  error = "",
  ..._0x37aed9
} = {}) {
  const _0x5c8ccc = TERMINAL_STATUSES.has(normalizeText(status).toLowerCase()) ? normalizeText(status).toLowerCase() : "succeeded";
  return updateStoryBackgroundTask(_0x25d437, _0x26f98e, {
    ..._0x37aed9,
    status: _0x5c8ccc,
    message: message,
    error: error,
    finishedAt: Date.now()
  });
}
export function interruptStoryBackgroundTasks(_0x48ccec = {}, {
  includeResumable = false,
  message = "应用已关闭或项目上下文已切换，请重新发起任务。"
} = {}) {
  const storyBackgroundTasks = getStoryBackgroundTasks(_0x48ccec);
  let _0x59a8c5 = 0;
  const _0x17cade = storyBackgroundTasks.map(response_3bb777 => {
    if (!ACTIVE_STATUSES.has(response_3bb777.status)) {
      return response_3bb777;
    }
    if (!includeResumable && response_3bb777.resumable && response_3bb777.remoteTaskId) {
      return response_3bb777;
    }
    _0x59a8c5 += 1;
    return normalizeStoryBackgroundTask({
      ...response_3bb777,
      status: "interrupted",
      message: message,
      error: message,
      updatedAt: Date.now(),
      finishedAt: Date.now()
    });
  });
  if (_0x59a8c5) {
    setStoryBackgroundTasks(_0x48ccec, _0x17cade);
  }
  return _0x59a8c5;
}
export function getStoryBackgroundTaskSummary(_0x31594b = {}) {
  const storyBackgroundTasks = getStoryBackgroundTasks(_0x31594b);
  const _0x388652 = storyBackgroundTasks.filter(response_48d903 => ACTIVE_STATUSES.has(response_48d903.status));
  const _0x50fece = storyBackgroundTasks.filter(response_5688ae => response_5688ae.status === "failed" || response_5688ae.status === "interrupted");
  const _0xd5fcdf = countLogicalTasks(_0x388652);
  const _0x36a497 = countLogicalTasks(_0x50fece);
  return {
    ...getWorkspaceProjectTaskPresentation({
      activeCount: _0xd5fcdf,
      failedCount: _0x36a497
    }),
    activeTasks: _0x388652,
    failedTasks: _0x50fece
  };
}
export function isStoryBackgroundTaskActive(response_781e6c = {}) {
  return ACTIVE_STATUSES.has(normalizeStatus(response_781e6c.status));
}
