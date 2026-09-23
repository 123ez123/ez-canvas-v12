export const GENERATION_TASK_CENTER_EVENT = "aicanvas:generation-task-center:update";
import { ACTIVE_TASK_STATUSES, pruneTaskCenterRecords } from "./taskCenterModel.js";
const snapshots = new WeakMap();
export function listGenerationTaskCenterUpdates(_0x4c4715 = globalThis.window) {
  if (_0x4c4715) {
    return [...(snapshots.get(_0x4c4715)?.values() || [])];
  } else {
    return [];
  }
}
export function publishTaskCenterSnapshot(_0x3340c7, _0x3c4873, _0x187ed5 = globalThis.window) {
  const set = new Set(_0x3c4873.map(_0x2835e0 => _0x2835e0.taskId));
  for (const response_c165c6 of listGenerationTaskCenterUpdates(_0x187ed5)) {
    if (response_c165c6.source !== _0x3340c7.source || response_c165c6.projectId !== _0x3340c7.projectId) {
      continue;
    }
    if (set.has(response_c165c6.taskId) || !ACTIVE_TASK_STATUSES.has(response_c165c6.status)) {
      continue;
    }
    emitGenerationTaskCenterUpdate({
      ...response_c165c6,
      status: "untracked",
      cancellable: false,
      message: "",
      finishedAt: Date.now()
    }, _0x187ed5);
  }
  _0x3c4873.forEach(_0x4fdd85 => emitGenerationTaskCenterUpdate(_0x4fdd85, _0x187ed5));
}
export function emitGenerationTaskCenterUpdate(_0x202ec1 = {}, _0x2e5ecc = globalThis.window) {
  if (!_0x202ec1 || typeof _0x202ec1 !== "object" || !_0x2e5ecc) {
    return false;
  }
  if (typeof _0x2e5ecc.dispatchEvent !== "function") {
    return false;
  }
  const _0xe88b36 = String(_0x202ec1.taskId || "");
  if (!_0xe88b36) {
    return false;
  }
  const map = snapshots.get(_0x2e5ecc) || new Map();
  const _0x5a1908 = map.get(_0xe88b36);
  if (_0x5a1908 && JSON.stringify(_0x5a1908) === JSON.stringify(_0x202ec1)) {
    return false;
  }
  map.set(_0xe88b36, _0x202ec1);
  snapshots.set(_0x2e5ecc, new Map(pruneTaskCenterRecords([...map.values()]).map(_0x2c202b => [_0x2c202b.taskId, _0x2c202b])));
  const _0x44cb58 = typeof globalThis.CustomEvent === "function" ? globalThis.CustomEvent : typeof _0x2e5ecc.CustomEvent === "function" ? _0x2e5ecc.CustomEvent : null;
  const _0x54c21f = _0x44cb58 ? new _0x44cb58(GENERATION_TASK_CENTER_EVENT, {
    detail: _0x202ec1
  }) : {
    type: GENERATION_TASK_CENTER_EVENT,
    detail: _0x202ec1
  };
  _0x2e5ecc.dispatchEvent(_0x54c21f);
  return true;
}
