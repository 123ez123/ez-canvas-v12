import { assertCanvasProjectSaveAllowed } from "../services/canvasProjectAccess.js";
const latestSaves = new WeakMap();
export function captureCanvasProjectSaveTransaction({
  manager: _0x4a1282,
  exportSource: _0xda2c48,
  projectContext: _0x175a55,
  rename = false
} = {}) {
  assertCanvasProjectSaveAllowed(_0xda2c48.multiData, _0x4a1282);
  const activeCanvasId = _0xda2c48.multiData?.activeCanvasId;
  const _0x2e0277 = Object.freeze({
    manager: _0x4a1282,
    token: Symbol("canvas-save"),
    canvasId: activeCanvasId,
    exportSource: _0xda2c48,
    projectContext: {
      ...(_0x4a1282?.getCanvasProjectContext?.(activeCanvasId) || _0x175a55)
    },
    originalCanvasName: _0x4a1282?._canvases?.find(_0x520b10 => _0x520b10.id === activeCanvasId)?.name,
    checkpoint: _0x4a1282?.captureCanvasSaveCheckpoint?.(activeCanvasId, {
      ...(rename ? {
        name: _0xda2c48.projectName
      } : {})
    })
  });
  if (_0x4a1282) {
    if (!latestSaves.has(_0x4a1282)) {
      latestSaves.set(_0x4a1282, new Map());
    }
    latestSaves.get(_0x4a1282).set(activeCanvasId, _0x2e0277.token);
  }
  return _0x2e0277;
}
export function commitCanvasProjectSave(_0x13ad0a, _0x492b0a, {
  rename = false
} = {}) {
  const {
    manager: manager,
    canvasId: canvasId,
    checkpoint: checkpoint,
    exportSource: exportSource
  } = _0x13ad0a;
  const _0x1c0f79 = manager?._canvases?.find(_0x66cd1b => _0x66cd1b.id === canvasId);
  if (!_0x1c0f79 || latestSaves.get(manager)?.get(canvasId) !== _0x13ad0a.token) {
    return false;
  }
  releaseCanvasProjectSave(_0x13ad0a);
  manager.setCanvasProjectContext?.(canvasId, _0x492b0a);
  if (rename && _0x1c0f79.name === _0x13ad0a.originalCanvasName) {
    manager.renameCanvas?.(canvasId, exportSource.projectName);
  }
  manager.markCanvasClean?.(canvasId, {
    checkpoint: checkpoint
  });
  manager.renderTabs?.();
  return true;
}
export function releaseCanvasProjectSave(_0x376479) {
  if (!_0x376479) {
    return;
  }
  const _0x4093bd = latestSaves.get(_0x376479.manager);
  if (_0x4093bd?.get(_0x376479.canvasId) === _0x376479.token) {
    _0x4093bd.delete(_0x376479.canvasId);
  }
}
