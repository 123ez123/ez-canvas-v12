import { assertStartupPortCanBeReclaimed } from "./startupPortPolicy.js";
function normalizeListenerPids(_0x540968 = []) {
  return [...new Set((Array.isArray(_0x540968) ? _0x540968 : []).map(_0x4497bf => Number(_0x4497bf)).filter(_0x2132d9 => Number.isInteger(_0x2132d9) && _0x2132d9 > 0))];
}
function samePidSet(_0x19d8ad, _0xb16a05) {
  return _0x19d8ad.length === _0xb16a05.length && _0x19d8ad.every(_0x3f1ef4 => _0xb16a05.includes(_0x3f1ef4));
}
function createPortRecoveryError(_0x2bf5b8, _0x2e8eae, _0x286514) {
  const error = new Error(_0x2bf5b8);
  error.code = _0x2e8eae;
  error.details = _0x286514;
  return error;
}
export async function reclaimStartupPort({
  port: _0x3f30b9,
  env = process.env,
  collectListeningPortPids: _0x465312,
  probePortAvailable: _0x5078af,
  confirmRuntimeIdentity: _0x3adf4a,
  terminateProcess: _0x43ca07,
  delayFn: _0x4cba29,
  settleDelayMs = 800,
  onReclaim = null,
  onEnumerationUnavailable = null
} = {}) {
  if (typeof _0x465312 !== "function") {
    throw new TypeError("Startup port listener collector is required");
  }
  if (typeof _0x43ca07 !== "function") {
    throw new TypeError("Startup port process terminator is required");
  }
  let _0x530ef7;
  try {
    _0x530ef7 = normalizeListenerPids(await _0x465312(_0x3f30b9));
  } catch (error_4e5a0f) {
    if (error_4e5a0f?.code !== "AIC_STARTUP_PORT_ENUMERATION_FAILED") {
      throw error_4e5a0f;
    }
    if (typeof _0x5078af !== "function") {
      throw error_4e5a0f;
    }
    let _0x4efa76;
    try {
      _0x4efa76 = await _0x5078af({
        port: _0x3f30b9
      });
    } catch (error_1b6b18) {
      error_4e5a0f.details = {
        ...(error_4e5a0f?.details && typeof error_4e5a0f.details === "object" ? error_4e5a0f.details : {}),
        portAvailability: "probe-failed",
        portProbeFailure: {
          code: String(error_1b6b18?.code || ""),
          message: String(error_1b6b18?.message || error_1b6b18 || "")
        }
      };
      throw error_4e5a0f;
    }
    error_4e5a0f.details = {
      ...(error_4e5a0f?.details && typeof error_4e5a0f.details === "object" ? error_4e5a0f.details : {}),
      portAvailability: _0x4efa76 === true ? "free" : "busy-or-unavailable"
    };
    if (_0x4efa76 !== true) {
      throw error_4e5a0f;
    }
    onEnumerationUnavailable?.({
      port: _0x3f30b9,
      error: error_4e5a0f
    });
    return {
      reclaimed: false,
      pids: [],
      skippedReason: "enumeration-unavailable-port-free"
    };
  }
  if (_0x530ef7.length === 0) {
    return {
      reclaimed: false,
      pids: []
    };
  }
  const _0x515c0e = async _0x13979a => normalizeListenerPids(typeof _0x3adf4a === "function" ? await _0x3adf4a({
    port: _0x3f30b9,
    pids: _0x13979a
  }) : []);
  const _0x11262d = await _0x515c0e(_0x530ef7);
  try {
    assertStartupPortCanBeReclaimed({
      port: _0x3f30b9,
      pids: _0x530ef7,
      verifiedPids: _0x11262d,
      env: env
    });
  } catch (error_49102c) {
    if (error_49102c?.code !== "AIC_STARTUP_PORT_OWNERSHIP_UNVERIFIED" || typeof _0x4cba29 !== "function") {
      throw error_49102c;
    }
    const _0x4fad24 = Date.now() + 2000;
    for (let _0x5aac90 = 0; _0x5aac90 < 10 && Date.now() < _0x4fad24; _0x5aac90 += 1) {
      await _0x4cba29(200);
      const listenerPids = normalizeListenerPids(await _0x465312(_0x3f30b9));
      if (listenerPids.length === 0) {
        return {
          reclaimed: false,
          pids: [],
          skippedReason: "listener-exited"
        };
      }
      if (!samePidSet(_0x530ef7, listenerPids)) {
        break;
      }
    }
    throw error_49102c;
  }
  const listenerPids = normalizeListenerPids(await _0x465312(_0x3f30b9));
  if (listenerPids.length === 0) {
    return {
      reclaimed: true,
      pids: []
    };
  }
  if (!samePidSet(_0x530ef7, listenerPids)) {
    throw createPortRecoveryError("Port " + _0x3f30b9 + " listener ownership changed before termination", "AIC_STARTUP_PORT_OWNERSHIP_CHANGED", {
      port: _0x3f30b9,
      expectedPids: _0x530ef7,
      currentPids: listenerPids
    });
  }
  assertStartupPortCanBeReclaimed({
    port: _0x3f30b9,
    pids: listenerPids,
    verifiedPids: await _0x515c0e(listenerPids),
    env: env
  });
  onReclaim?.({
    port: _0x3f30b9,
    pids: _0x530ef7
  });
  const _0x5396ed = [];
  for (const _0x5f553b of _0x530ef7) {
    try {
      await _0x43ca07(_0x5f553b);
    } catch (error_4e092c) {
      _0x5396ed.push({
        pid: _0x5f553b,
        error: String(error_4e092c?.message || error_4e092c)
      });
    }
  }
  if (_0x5396ed.length > 0) {
    throw createPortRecoveryError("Failed to stop the verified stale runtime on port " + _0x3f30b9, "AIC_STARTUP_PORT_RECLAIM_FAILED", {
      port: _0x3f30b9,
      pids: _0x5396ed.map(_0x39d213 => _0x39d213.pid),
      failures: _0x5396ed
    });
  }
  await _0x4cba29?.(Math.max(0, Number(settleDelayMs) || 0));
  const listenerPids2 = normalizeListenerPids(await _0x465312(_0x3f30b9));
  if (listenerPids2.length > 0) {
    throw createPortRecoveryError("Port " + _0x3f30b9 + " is still busy after stopping the verified stale runtime", "AIC_STARTUP_PORT_STILL_BUSY", {
      port: _0x3f30b9,
      pids: listenerPids2
    });
  }
  return {
    reclaimed: true,
    pids: _0x530ef7
  };
}
