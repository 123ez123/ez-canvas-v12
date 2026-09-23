function normalizeDelay(_0x36b9a2, _0x364b71) {
  const _0x4b1f9c = Number(_0x36b9a2);
  if (Number.isFinite(_0x4b1f9c) && _0x4b1f9c >= 0) {
    return _0x4b1f9c;
  } else {
    return _0x364b71;
  }
}
function getErrorMessage(_0xf1dbea) {
  return String(_0xf1dbea?.message || _0xf1dbea || "自动保存失败").trim() || "自动保存失败";
}
export function createWorkspacePersistenceCoordinator({
  save: _0x567fcd,
  getSnapshot: _0x2c2982,
  ready = true,
  debounceMs = 500,
  maxWaitMs = 0,
  retryBaseMs = 1000,
  retryMaxMs = 10000,
  setTimeoutFn = globalThis.setTimeout?.bind(globalThis),
  clearTimeoutFn = globalThis.clearTimeout?.bind(globalThis),
  onStateChange = () => {},
  onError = () => {}
} = {}) {
  const _0x3f9103 = typeof _0x567fcd === "function" && typeof _0x2c2982 === "function";
  const delay = normalizeDelay(debounceMs, 500);
  const delay2 = normalizeDelay(maxWaitMs, 0);
  const delay3 = normalizeDelay(retryBaseMs, 1000);
  const _0x4445de = Math.max(delay3, normalizeDelay(retryMaxMs, 10000));
  let _0x892bf9 = ready === true;
  let _0x3c4211 = false;
  let _0x34bc85 = 0;
  let _0x1ed1e6 = 0;
  let _0x194260 = null;
  let _0x5263cb = 0;
  let _0x11cec1 = 0;
  let _0x2b871c = 0;
  let _0x17f4bd = 0;
  let _0x35f812 = null;
  let _0x52f8e0 = null;
  let response_1aa185 = {
    status: _0x3f9103 ? "saved" : "idle",
    error: "",
    retryAttempt: 0
  };
  const _0xb97a9 = (_0x5c1380, {
    error = "",
    attempt = _0x17f4bd
  } = {}) => {
    response_1aa185 = {
      status: _0x5c1380,
      error: String(error || "").trim(),
      retryAttempt: Math.max(0, Math.trunc(Number(attempt) || 0))
    };
    onStateChange({
      ...response_1aa185
    });
    return response_1aa185;
  };
  const _0x209705 = () => {
    if (_0x34bc85 && typeof clearTimeoutFn === "function") {
      clearTimeoutFn(_0x34bc85);
    }
    _0x34bc85 = 0;
  };
  const _0x11dfe4 = () => {
    if (_0x5263cb && typeof clearTimeoutFn === "function") {
      clearTimeoutFn(_0x5263cb);
    }
    _0x5263cb = 0;
  };
  const _0x1f3517 = () => {
    _0x209705();
    if (_0x1ed1e6) {
      clearTimeoutFn?.(_0x1ed1e6);
    }
    _0x1ed1e6 = 0;
    _0x194260 = null;
  };
  const _0xf2812e = _0x203014 => {
    _0x17f4bd += 1;
    _0xb97a9("error", {
      error: getErrorMessage(_0x203014),
      attempt: _0x17f4bd
    });
    if (_0x3c4211 || !_0x892bf9 || !_0x3f9103 || _0x5263cb || typeof setTimeoutFn !== "function") {
      return;
    }
    const _0x51e9b9 = Math.min(delay3 * 2 ** Math.max(0, _0x17f4bd - 1), _0x4445de);
    _0x5263cb = setTimeoutFn(() => {
      _0x5263cb = 0;
      _0x21b547().catch(onError);
    }, _0x51e9b9) || 0;
  };
  const _0x461907 = ({
    allowStopped = false
  } = {}) => {
    if (!_0x892bf9 || !_0x3f9103 || _0x3c4211 && !allowStopped) {
      return Promise.resolve(_0x52f8e0);
    }
    _0x1f3517();
    _0x11dfe4();
    if (_0x35f812) {
      return _0x35f812;
    }
    const _0x1e0a8d = async () => {
      while (_0x2b871c < _0x11cec1) {
        _0x1f3517();
        const _0x11f265 = _0x11cec1;
        let _0x545129 = false;
        try {
          const _0x300ad2 = _0x2c2982();
          _0x545129 = true;
          _0xb97a9("saving", {
            attempt: _0x17f4bd
          });
          _0x52f8e0 = await _0x567fcd(_0x300ad2);
        } catch (error_5b3aa5) {
          _0x1f3517();
          if (_0x545129) {
            _0xf2812e(error_5b3aa5);
          } else {
            _0x17f4bd = 0;
            _0xb97a9("error", {
              error: getErrorMessage(error_5b3aa5),
              attempt: 0
            });
          }
          throw error_5b3aa5;
        }
        _0x2b871c = _0x11f265;
        _0x17f4bd = 0;
        if (_0x2b871c >= _0x11cec1) {
          _0xb97a9("saved");
        }
      }
      return _0x52f8e0;
    };
    const _0x102bba = _0x1e0a8d().finally(() => {
      if (_0x35f812 === _0x102bba) {
        _0x35f812 = null;
      }
    });
    _0x35f812 = _0x102bba;
    return _0x102bba;
  };
  function _0x21b547({
    force = false
  } = {}) {
    if (force && _0x3f9103 && !_0x3c4211 && _0x11cec1 <= _0x2b871c) {
      _0x11cec1 = _0x2b871c + 1;
      _0xb97a9("pending");
    }
    return _0x461907();
  }
  const _0xf1d162 = (_0x2beeaf = delay) => {
    if (!_0x892bf9 || _0x3c4211 || !_0x3f9103 || _0x5263cb || typeof setTimeoutFn !== "function") {
      return;
    }
    if (_0x34bc85 && _0x194260 !== null && _0x2beeaf > _0x194260) {
      return;
    }
    _0x194260 = _0x194260 === null ? _0x2beeaf : Math.min(_0x194260, _0x2beeaf);
    _0x209705();
    _0x34bc85 = setTimeoutFn(() => {
      _0x34bc85 = 0;
      _0x21b547().catch(onError);
    }, _0x194260) || 0;
    if (!_0x1ed1e6 && delay2 > 0) {
      _0x1ed1e6 = setTimeoutFn(() => {
        _0x1ed1e6 = 0;
        _0x21b547().catch(onError);
      }, delay2) || 0;
    }
  };
  const _0xd4f663 = ({
    immediate = false,
    delayMs = delay
  } = {}) => {
    if (_0x3c4211) {
      return _0x11cec1;
    }
    _0x11cec1 += 1;
    if (_0x3f9103 && !["error", "saving"].includes(response_1aa185.status)) {
      _0xb97a9("pending");
    }
    if (!_0x892bf9 || !_0x3f9103) {
      return _0x11cec1;
    }
    if (immediate) {
      _0x209705();
      _0x21b547().catch(onError);
    } else {
      _0xf1d162(normalizeDelay(delayMs, delay));
    }
    return _0x11cec1;
  };
  const _0x4f7918 = (_0x2a637b = true, {
    immediate = false
  } = {}) => {
    _0x892bf9 = _0x2a637b === true;
    if (!_0x892bf9 || _0x3c4211 || _0x11cec1 <= _0x2b871c) {
      return;
    }
    if (immediate) {
      _0x21b547().catch(onError);
    } else {
      _0xf1d162();
    }
  };
  const _0x1a3d6b = _0x27aecf => {
    _0x892bf9 = false;
    _0x17f4bd = 0;
    _0x1f3517();
    _0x11dfe4();
    _0xb97a9("error", {
      error: getErrorMessage(_0x27aecf),
      attempt: 0
    });
  };
  const _0x5a1c3e = async ({
    flush: _0x33dd96 = true,
    force = false
  } = {}) => {
    if (_0x3c4211) {
      return _0x35f812 || _0x52f8e0;
    }
    _0x1f3517();
    _0x11dfe4();
    if (force && _0x3f9103 && _0x11cec1 <= _0x2b871c) {
      _0x11cec1 = _0x2b871c + 1;
      _0xb97a9("pending");
    }
    _0x3c4211 = true;
    if (!_0x33dd96 || !_0x892bf9 || !_0x3f9103) {
      return _0x35f812 || _0x52f8e0;
    }
    try {
      return await _0x461907({
        allowStopped: true
      });
    } finally {
      _0x209705();
      _0x11dfe4();
    }
  };
  return Object.freeze({
    schedule: _0xd4f663,
    flush: _0x21b547,
    setReady: _0x4f7918,
    setHydrationError: _0x1a3d6b,
    destroy: _0x5a1c3e,
    getRevision: () => _0x11cec1,
    getPersistedRevision: () => _0x2b871c,
    getState: () => ({
      ...response_1aa185
    }),
    isReady: () => _0x892bf9,
    isDirty: () => _0x11cec1 > _0x2b871c
  });
}
