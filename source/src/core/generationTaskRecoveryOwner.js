import { GENERATION_TASK_PROTOCOLS, getGenerationTaskProtocolAdapter } from "./generationTaskProtocolAdapters.js";
import { resolveGenerationUiState, shouldShowGenerationBusyUi } from "./generationTaskUiState.js";
const LEGACY_RECOVERY_FIELDS = Object.freeze({
  [GENERATION_TASK_PROTOCOLS.WORKFLOW]: Object.freeze({
    abortController: "_rhResumeAbortController",
    taskId: "_rhResumeTaskId",
    promise: "_rhResumePromise"
  }),
  [GENERATION_TASK_PROTOCOLS.DREAMINA]: Object.freeze({
    abortController: "_dreaminaResumeAbortController",
    taskId: "_dreaminaResumeSubmitId",
    promise: "_dreaminaResumePromise"
  }),
  [GENERATION_TASK_PROTOCOLS.ASYNC_MODEL_API]: Object.freeze({
    abortController: "_asyncResumeAbortController",
    taskId: "_asyncResumeTaskId",
    promise: "_asyncResumePromise"
  })
});
function createLane() {
  return {
    abortController: null,
    taskId: "",
    promise: null
  };
}
function normalizeTaskId(_0x45ae49) {
  return String(_0x45ae49 || "").trim();
}
export function createGenerationTaskRecoveryOwner({
  readTaskNode = () => ({}),
  updateTaskNode = () => {},
  persist = () => {},
  onUiStateChange = () => {},
  createAbortController = () => new AbortController()
} = {}) {
  const map = new Map(Object.values(GENERATION_TASK_PROTOCOLS).map(_0x58738f => [_0x58738f, createLane()]));
  const _0x316268 = _0x3b03d6 => {
    const generationTaskProtocolAdapter = getGenerationTaskProtocolAdapter(_0x3b03d6);
    if (!generationTaskProtocolAdapter) {
      throw new Error("Unknown generation task recovery protocol: " + _0x3b03d6);
    }
    return {
      adapter: generationTaskProtocolAdapter,
      lane: map.get(generationTaskProtocolAdapter.id)
    };
  };
  const _0x58fcac = () => {
    const taskNode = readTaskNode() || {};
    const generationUiState = resolveGenerationUiState(taskNode);
    onUiStateChange({
      state: generationUiState,
      busy: shouldShowGenerationBusyUi(taskNode),
      node: taskNode
    });
    return generationUiState;
  };
  const _0x58e1e8 = (_0x262db3, _0x1f2a22 = {}) => {
    try {
      const _0x1d3cad = persist(_0x262db3, _0x1f2a22);
      _0x1d3cad?.catch?.(() => {});
    } catch {}
  };
  const _0x429a7a = (_0x22dc88, {
    resetRecovering = false
  } = {}) => {
    const {
      adapter: adapter,
      lane: lane
    } = _0x316268(_0x22dc88);
    if (lane.abortController?.signal?.aborted !== true) {
      lane.abortController?.abort?.();
    }
    lane.abortController = null;
    lane.taskId = "";
    lane.promise = null;
    if (resetRecovering && readTaskNode()?.[adapter.recoveringField] === true) {
      const _0x140b82 = {
        [adapter.recoveringField]: false
      };
      updateTaskNode(_0x140b82);
      _0x58e1e8(adapter.id, {
        type: "recovering-reset",
        patch: _0x140b82
      });
    }
    _0x58fcac();
  };
  const _0x898f24 = (_0xb3a5d3, _0x27beda, {
    abortPrevious = true
  } = {}) => {
    const {
      adapter: adapter,
      lane: lane
    } = _0x316268(_0xb3a5d3);
    const taskId = normalizeTaskId(_0x27beda);
    if (taskId && lane.taskId === taskId && lane.promise) {
      return {
        claimed: false,
        controller: lane.abortController,
        promise: lane.promise
      };
    }
    if (abortPrevious) {
      _0x429a7a(adapter.id);
    }
    lane.taskId = taskId;
    lane.abortController = createAbortController();
    _0x58fcac();
    return {
      claimed: true,
      controller: lane.abortController,
      promise: null
    };
  };
  const _0x5803b7 = (_0x39459a, _0x4811f6) => {
    const {
      adapter: adapter,
      lane: lane
    } = _0x316268(_0x39459a);
    lane.promise = _0x4811f6 || null;
    _0x58e1e8(adapter.id, {
      type: "recovery-start",
      taskId: lane.taskId
    });
    _0x58fcac();
    return lane.promise;
  };
  const _0x59d767 = (_0x498bd2, {
    taskId = "",
    controller = null
  } = {}) => {
    const {
      adapter: adapter,
      lane: lane
    } = _0x316268(_0x498bd2);
    const taskId2 = normalizeTaskId(taskId);
    if (controller && lane.abortController && lane.abortController !== controller) {
      return false;
    }
    if (taskId2 && lane.taskId && lane.taskId !== taskId2) {
      return false;
    }
    lane.abortController = null;
    lane.taskId = "";
    lane.promise = null;
    _0x58e1e8(adapter.id, {
      type: "recovery-finish",
      taskId: taskId2
    });
    _0x58fcac();
    return true;
  };
  const _0x5450df = (_0x4050b6, _0x3bcaf2 = LEGACY_RECOVERY_FIELDS) => {
    if (!_0x4050b6 || typeof _0x4050b6 !== "object") {
      return _0x4050b6;
    }
    Object.entries(_0x3bcaf2).forEach(([_0x82abcf, _0x1bd421]) => {
      const {
        lane: lane
      } = _0x316268(_0x82abcf);
      Object.entries(_0x1bd421).forEach(([_0x59488d, _0xbb90f2]) => {
        const ownPropertyDescriptor = Object.getOwnPropertyDescriptor(_0x4050b6, _0xbb90f2);
        if (ownPropertyDescriptor && ownPropertyDescriptor.configurable === false) {
          return;
        }
        if (ownPropertyDescriptor && "value" in ownPropertyDescriptor) {
          lane[_0x59488d] = ownPropertyDescriptor.value;
        }
        Object.defineProperty(_0x4050b6, _0xbb90f2, {
          configurable: true,
          enumerable: false,
          get: () => lane[_0x59488d],
          set: _0x2c898b => {
            lane[_0x59488d] = _0x59488d === "taskId" ? normalizeTaskId(_0x2c898b) : _0x2c898b;
          }
        });
      });
    });
    return _0x4050b6;
  };
  return Object.freeze({
    bindLegacyState: _0x5450df,
    claim: _0x898f24,
    finish: _0x59d767,
    getLane: _0x18e2f8 => _0x316268(_0x18e2f8).lane,
    getUiState: () => resolveGenerationUiState(readTaskNode() || {}),
    isBusy: (_0x1d6f1b = readTaskNode() || {}) => shouldShowGenerationBusyUi(_0x1d6f1b),
    publishUiState: _0x58fcac,
    setPromise: _0x5803b7,
    stop: _0x429a7a
  });
}
