export function createGlobalCaptureDelivery({
  capacity = 12,
  timeoutMs = 15000,
  setTimeoutFn = setTimeout,
  clearTimeoutFn = clearTimeout
} = {}) {
  const map = new Map();
  let _0x3a9159 = false;
  function _0x5acc10(_0x10b96b, _0x2f200a) {
    if (map.get(_0x10b96b.event.eventId) !== _0x10b96b) {
      return false;
    }
    map.delete(_0x10b96b.event.eventId);
    clearTimeoutFn(_0x10b96b.timer);
    _0x10b96b.signal?.removeEventListener("abort", _0x10b96b.abort);
    _0x10b96b.resolve(_0x2f200a);
    return true;
  }
  function _0x4566ae(_0x57945d, {
    signal: _0x56d9a7
  } = {}) {
    if (_0x3a9159 || _0x56d9a7?.aborted) {
      return {
        ok: false,
        reason: "capture-cancelled",
        retryable: false
      };
    }
    if (map.size >= capacity) {
      return {
        ok: false,
        reason: "capture-queue-full",
        retryable: true
      };
    }
    if (!_0x57945d?.eventId || map.has(_0x57945d.eventId)) {
      return {
        ok: false,
        reason: "duplicate-event",
        retryable: false
      };
    }
    _0x57945d.expiresAt = Date.now() + timeoutMs;
    const _0x56a286 = {
      event: _0x57945d,
      signal: _0x56d9a7,
      receiverId: "",
      timer: null
    };
    const promise = new Promise(_0x5e5f95 => {
      _0x56a286.resolve = _0x5e5f95;
    });
    map.set(_0x57945d.eventId, _0x56a286);
    _0x56a286.abort = () => _0x5acc10(_0x56a286, {
      ok: false,
      reason: "capture-cancelled",
      retryable: false
    });
    _0x56d9a7?.addEventListener("abort", _0x56a286.abort, {
      once: true
    });
    _0x56a286.timer = setTimeoutFn(() => _0x5acc10(_0x56a286, {
      ok: false,
      reason: "delivery-timeout",
      retryable: !_0x56a286.receiverId
    }), timeoutMs);
    return {
      ok: true,
      completion: promise
    };
  }
  function _0x8c26b6(_0x3d8d72 = {}) {
    const _0xfdccd6 = map.get(String(_0x3d8d72.eventId || ""));
    const _0x26b124 = String(_0x3d8d72.receiverId || "").trim();
    if (!_0xfdccd6 || !_0x26b124 || _0xfdccd6.receiverId && _0xfdccd6.receiverId !== _0x26b124) {
      return {
        ok: false,
        reason: "capture-unavailable"
      };
    }
    _0xfdccd6.receiverId = _0x26b124;
    return {
      ok: true
    };
  }
  function _0x47c712(response_4f6ab0 = {}) {
    const _0x4b8cc4 = map.get(String(response_4f6ab0.eventId || ""));
    if (!_0x4b8cc4 || !_0x4b8cc4.receiverId || _0x4b8cc4.receiverId !== response_4f6ab0.receiverId) {
      return {
        ok: false,
        reason: "capture-unavailable"
      };
    }
    const _0x499ad5 = response_4f6ab0.ok === true;
    _0x5acc10(_0x4b8cc4, {
      ok: _0x499ad5,
      ...(_0x499ad5 ? {} : {
        reason: String(response_4f6ab0.reason || "node-create-failed"),
        retryable: response_4f6ab0.retryable === true
      })
    });
    return {
      ok: true
    };
  }
  return {
    enqueue: _0x4566ae,
    claim: _0x8c26b6,
    acknowledge: _0x47c712,
    consumeEvents: () => Array.from(map.values(), _0x17045a => ({
      ..._0x17045a.event
    })),
    destroy() {
      _0x3a9159 = true;
      for (const _0x308da6 of map.values()) {
        _0x5acc10(_0x308da6, {
          ok: false,
          reason: "capture-controller-destroyed",
          retryable: false
        });
      }
    }
  };
}
