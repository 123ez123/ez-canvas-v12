const DEFAULT_IDLE_TIMEOUT_MS = 240;
const DEFAULT_FALLBACK_DELAY_MS = 32;
const DEFAULT_BUSY_RETRY_MS = 120;
const DEFAULT_MIN_IDLE_BUDGET_MS = 12;
const DEFAULT_MAX_QUEUED = 24;
const DEFAULT_MAX_PREPARED = 4;
const PREBUILD_MEDIA_TYPES = new Set(["source-image", "source-video"]);
function getWindowLike() {
  if (typeof window !== "undefined") {
    return window;
  } else {
    return globalThis;
  }
}
function defaultNow() {
  return Number(globalThis.performance?.now?.() || Date.now());
}
function defaultSchedule(_0x32279d, {
  timeoutMs: _0x4e4c6a,
  delayMs: _0x537033
} = {}) {
  const windowLike = getWindowLike();
  if (typeof windowLike.requestIdleCallback === "function") {
    return {
      handle: windowLike.requestIdleCallback(_0x32279d, {
        timeout: _0x4e4c6a
      }),
      type: "idle"
    };
  }
  return {
    handle: setTimeout(() => _0x32279d(null), Math.max(0, _0x537033 || 0)),
    type: "timeout"
  };
}
function defaultCancel(_0x48c28f, _0x967497) {
  const windowLike = getWindowLike();
  if (_0x967497 === "idle" && typeof windowLike.cancelIdleCallback === "function") {
    windowLike.cancelIdleCallback(_0x48c28f);
    return;
  }
  clearTimeout(_0x48c28f);
}
function normalizeTask(_0x466f75 = {}) {
  const _0x975df6 = String(_0x466f75.nodeId || "").trim();
  if (!_0x975df6 || typeof _0x466f75.prepare !== "function") {
    return null;
  }
  return {
    nodeId: _0x975df6,
    version: _0x466f75.version,
    variant: String(_0x466f75.variant || ""),
    prepare: _0x466f75.prepare,
    dispose: typeof _0x466f75.dispose === "function" ? _0x466f75.dispose : null,
    isValid: typeof _0x466f75.isValid === "function" ? _0x466f75.isValid : null
  };
}
function isSameTaskVersion(_0x6688aa, _0x34b76f, _0xb82000) {
  return _0x6688aa?.version === _0x34b76f && _0x6688aa?.variant === String(_0xb82000 || "");
}
export function shouldPrebuildRendererMediaRuntime({
  node: _0x298158,
  nodeCount = 0,
  veryDenseNodeCount = 120,
  hasExactVisiblePreview = false,
  interactionBusy = false,
  interactionPriority = false,
  deferMediaOnMount = false,
  viewportPriorityMediaOnly = false,
  idlePreparationSupported = true
} = {}) {
  const _0x28988a = String(_0x298158?.type || "").trim().toLowerCase();
  return !!PREBUILD_MEDIA_TYPES.has(_0x28988a) && !!(Number(nodeCount || 0) >= Math.max(1, Number(veryDenseNodeCount) || 1)) && !!hasExactVisiblePreview && !interactionBusy && !interactionPriority && !!deferMediaOnMount && !viewportPriorityMediaOnly && !!idlePreparationSupported;
}
export function createRendererMediaRuntimePreparer({
  isInteractionBusy: _0x4390e0,
  onPrepared: _0x87556f,
  onPrepareError: _0x2080d1,
  now = defaultNow,
  scheduleTask = defaultSchedule,
  cancelTask = defaultCancel,
  idleTimeoutMs = DEFAULT_IDLE_TIMEOUT_MS,
  fallbackDelayMs = DEFAULT_FALLBACK_DELAY_MS,
  busyRetryMs = DEFAULT_BUSY_RETRY_MS,
  minIdleBudgetMs = DEFAULT_MIN_IDLE_BUDGET_MS,
  maxQueued = DEFAULT_MAX_QUEUED,
  maxPrepared = DEFAULT_MAX_PREPARED
} = {}) {
  const map = new Map();
  const map2 = new Map();
  let _0x44fbc4 = null;
  let _0x253289 = "";
  let _0x49665b = false;
  const _0x2b4a13 = Math.max(1, Math.trunc(Number(maxQueued) || 1));
  const _0xad87eb = Math.max(1, Math.trunc(Number(maxPrepared) || 1));
  function _0x1707da(_0x1ead33) {
    if (!_0x1ead33) {
      return;
    }
    try {
      _0x1ead33.dispose?.(_0x1ead33.runtime);
    } catch {}
  }
  function _0x2b3451() {
    if (_0x44fbc4 === null) {
      return;
    }
    cancelTask(_0x44fbc4, _0x253289);
    _0x44fbc4 = null;
    _0x253289 = "";
  }
  function _0x340988(_0x431caa = fallbackDelayMs) {
    if (_0x49665b || _0x44fbc4 !== null || map.size === 0) {
      return;
    }
    const _0x5c4530 = scheduleTask(_0x520b34, {
      timeoutMs: idleTimeoutMs,
      delayMs: _0x431caa
    });
    _0x44fbc4 = _0x5c4530?.handle ?? _0x5c4530;
    _0x253289 = _0x5c4530?.type || "timeout";
  }
  function _0x3282dc(_0x4adf59) {
    const _0x2b5384 = map2.get(_0x4adf59);
    if (!_0x2b5384) {
      return;
    }
    map2.delete(_0x4adf59);
    _0x1707da(_0x2b5384);
  }
  function _0xd6fa7a(_0x4f22f7) {
    const _0x67d4ff = String(_0x4f22f7 || "").trim();
    if (!_0x67d4ff) {
      return;
    }
    map.delete(_0x67d4ff);
    _0x3282dc(_0x67d4ff);
    if (map.size === 0) {
      _0x2b3451();
    }
  }
  function _0x4fc76f() {
    while (map2.size >= _0xad87eb) {
      const value = map2.keys().next().value;
      if (!value) {
        return;
      }
      _0x3282dc(value);
    }
  }
  function _0x520b34(_0x1d594a = null) {
    _0x44fbc4 = null;
    _0x253289 = "";
    if (_0x49665b) {
      return;
    }
    if (_0x4390e0?.() === true) {
      _0x340988(busyRetryMs);
      return;
    }
    if (_0x1d594a && _0x1d594a.didTimeout !== true && typeof _0x1d594a.timeRemaining === "function" && _0x1d594a.timeRemaining() < Math.max(0, Number(minIdleBudgetMs) || 0)) {
      _0x340988(fallbackDelayMs);
      return;
    }
    let _0xc2326c = null;
    while (map.size > 0 && !_0xc2326c) {
      const value = map.entries().next().value;
      if (!value) {
        break;
      }
      const [_0x1af75e, _0x3717bc] = value;
      map.delete(_0x1af75e);
      if (_0x3717bc.isValid?.() === false) {
        continue;
      }
      _0xc2326c = _0x3717bc;
    }
    if (!_0xc2326c) {
      if (map.size > 0) {
        _0x340988();
      }
      return;
    }
    let _0x1604d1 = null;
    const _0x55b467 = Number(now()) || 0;
    try {
      _0x1604d1 = _0xc2326c.prepare();
    } catch (error_4f387e) {
      _0x2080d1?.({
        nodeId: _0xc2326c.nodeId,
        error: error_4f387e
      });
    }
    if (_0x1604d1) {
      const _0x5a8c6b = {
        ..._0xc2326c,
        runtime: _0x1604d1
      };
      if (_0xc2326c.isValid?.() === false) {
        _0x1707da(_0x5a8c6b);
      } else {
        _0x4fc76f();
        map2.set(_0xc2326c.nodeId, _0x5a8c6b);
        _0x87556f?.({
          nodeId: _0xc2326c.nodeId,
          durationMs: Math.max(0, (Number(now()) || 0) - _0x55b467)
        });
      }
    }
    if (map.size > 0) {
      _0x340988();
    }
  }
  function _0x68809a(_0x173e7b) {
    const task = normalizeTask(_0x173e7b);
    if (!task || task.isValid?.() === false) {
      return false;
    }
    const _0x16a65e = map2.get(task.nodeId);
    if (_0x16a65e && isSameTaskVersion(_0x16a65e, task.version, task.variant) && _0x16a65e.isValid?.() !== false) {
      return true;
    }
    if (_0x16a65e) {
      _0x3282dc(task.nodeId);
    }
    const _0x4d254f = map.get(task.nodeId);
    if (_0x4d254f && isSameTaskVersion(_0x4d254f, task.version, task.variant) && _0x4d254f.isValid?.() !== false) {
      return true;
    }
    if (!_0x4d254f && map.size >= _0x2b4a13) {
      return false;
    }
    map.set(task.nodeId, task);
    _0x340988();
    return true;
  }
  function _0x205c2a(_0x102cfb, _0x4ce5ca, _0x521ee3 = "") {
    const _0x5e38ed = String(_0x102cfb || "").trim();
    const _0x1e5a69 = map2.get(_0x5e38ed);
    if (!_0x1e5a69) {
      return false;
    }
    if (!isSameTaskVersion(_0x1e5a69, _0x4ce5ca, _0x521ee3) || _0x1e5a69.isValid?.() === false) {
      _0x3282dc(_0x5e38ed);
      return false;
    }
    return true;
  }
  function _0xf11a1f(_0x2d69f6, _0x3095d3, _0x55609a = "") {
    const _0x58d787 = String(_0x2d69f6 || "").trim();
    if (!_0x205c2a(_0x58d787, _0x3095d3, _0x55609a)) {
      return null;
    }
    const _0x5df8b2 = map2.get(_0x58d787);
    map2.delete(_0x58d787);
    return _0x5df8b2?.runtime || null;
  }
  function _0x3d0e5a(_0x3edc02) {
    const _0x13b98f = _0x3edc02 instanceof Set ? _0x3edc02 : new Set(_0x3edc02 || []);
    for (const _0x3ffe55 of map.keys()) {
      if (!_0x13b98f.has(_0x3ffe55)) {
        map.delete(_0x3ffe55);
      }
    }
    for (const _0x3445ef of map2.keys()) {
      if (!_0x13b98f.has(_0x3445ef)) {
        _0x3282dc(_0x3445ef);
      }
    }
    if (map.size === 0) {
      _0x2b3451();
    }
  }
  function _0x11cb4f() {
    _0x49665b = true;
    _0x2b3451();
  }
  function _0x44fc11() {
    _0x49665b = false;
    _0x340988();
  }
  function _0x71a23c() {
    _0x2b3451();
    map.clear();
    for (const _0x4dff5d of map2.values()) {
      _0x1707da(_0x4dff5d);
    }
    map2.clear();
    _0x49665b = false;
  }
  return {
    clear: _0x71a23c,
    enqueue: _0x68809a,
    flush: _0x520b34,
    forget: _0xd6fa7a,
    hasPrepared: _0x205c2a,
    pause: _0x11cb4f,
    prune: _0x3d0e5a,
    resume: _0x44fc11,
    take: _0xf11a1f,
    getStats: () => ({
      queued: map.size,
      physicalQueued: map.size,
      prepared: map2.size,
      paused: _0x49665b
    })
  };
}
