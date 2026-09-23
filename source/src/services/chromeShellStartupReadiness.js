export const CHROME_SHELL_STARTUP_READY_EVENT = "renderer.chrome_shell_startup_ready";
export const CHROME_SHELL_STARTUP_FAILED_EVENT = "renderer.chrome_shell_startup_failed";
export const DEFAULT_CHROME_SHELL_STARTUP_READY_DELAY_MS = 1500;
export const CHROME_SHELL_STARTUP_ATTEMPT_ID_PARAM = "aicStartupAttemptId";
export const CHROME_SHELL_STARTUP_READY_TIMEOUT_MS_PARAM = "aicStartupReadyTimeoutMs";
const MIN_STARTUP_ATTEMPT_ID_LENGTH = 16;
const MAX_STARTUP_ATTEMPT_ID_LENGTH = 128;
const MIN_STARTUP_READY_TIMEOUT_MS = 1000;
const MAX_STARTUP_READY_TIMEOUT_MS = 120000;
const MAX_PENDING_READY_REPORTS = 2;
const LOOPBACK_HOSTS = new Set(["127.0.0.1", "localhost", "::1"]);
export function isChromeShellRuntimeHref(_0x1cd9c1) {
  try {
    const uRL = new URL(String(_0x1cd9c1 || ""));
    return LOOPBACK_HOSTS.has(uRL.hostname) && uRL.searchParams.get("aicRuntime") === "chrome-shell";
  } catch {
    return false;
  }
}
export function isChromeShellStartupAttemptId(_0x38d74a) {
  if (typeof _0x38d74a !== "string") {
    return false;
  }
  const _0x11f949 = _0x38d74a;
  return _0x11f949.length >= MIN_STARTUP_ATTEMPT_ID_LENGTH && _0x11f949.length <= MAX_STARTUP_ATTEMPT_ID_LENGTH && /^[A-Za-z0-9_-]+$/.test(_0x11f949);
}
function normalizeStartupReadyTimeoutMs(_0x18cde8) {
  const _0x15109c = Number(_0x18cde8);
  if (!Number.isInteger(_0x15109c) || _0x15109c < MIN_STARTUP_READY_TIMEOUT_MS || _0x15109c > MAX_STARTUP_READY_TIMEOUT_MS) {
    return null;
  }
  return _0x15109c;
}
function readNavigationElapsedMs(_0x47db1d) {
  try {
    const _0x142a3b = Number(_0x47db1d?.performance?.now?.());
    if (Number.isFinite(_0x142a3b) && _0x142a3b >= 0) {
      return _0x142a3b;
    } else {
      return null;
    }
  } catch {
    return null;
  }
}
export function buildChromeShellStartupMetadataUrl(_0x37daf3, {
  startupAttemptId: _0x39d257,
  readyTimeoutMs: _0x210bc8
} = {}) {
  if (!isChromeShellStartupAttemptId(_0x39d257)) {
    throw new TypeError("Invalid Chrome shell startup attempt id");
  }
  const startupReadyTimeoutMs = normalizeStartupReadyTimeoutMs(_0x210bc8);
  if (startupReadyTimeoutMs == null) {
    throw new RangeError("Invalid Chrome shell startup ready timeout");
  }
  const uRL = new URL(String(_0x37daf3 || ""));
  uRL.searchParams.set(CHROME_SHELL_STARTUP_ATTEMPT_ID_PARAM, _0x39d257);
  uRL.searchParams.set(CHROME_SHELL_STARTUP_READY_TIMEOUT_MS_PARAM, String(startupReadyTimeoutMs));
  return uRL.href;
}
export function readChromeShellStartupMetadata(_0x400dde) {
  if (!isChromeShellRuntimeHref(_0x400dde)) {
    return null;
  }
  try {
    const uRL = new URL(String(_0x400dde || ""));
    const _0x248501 = String(uRL.searchParams.get(CHROME_SHELL_STARTUP_ATTEMPT_ID_PARAM) || "");
    const _0x1aeb0c = String(uRL.searchParams.get(CHROME_SHELL_STARTUP_READY_TIMEOUT_MS_PARAM) || "");
    const _0x3c571a = /^(?:[1-9]\d*)$/.test(_0x1aeb0c) ? normalizeStartupReadyTimeoutMs(_0x1aeb0c) : null;
    if (!isChromeShellStartupAttemptId(_0x248501) || _0x3c571a == null) {
      return null;
    }
    return {
      startupAttemptId: _0x248501,
      readyTimeoutMs: _0x3c571a
    };
  } catch {
    return null;
  }
}
export function scheduleChromeShellStartupReady({
  windowObject = globalThis.window,
  diagnostics: _0x5de5bd,
  delayMs = DEFAULT_CHROME_SHELL_STARTUP_READY_DELAY_MS,
  retryDelayMs = 750,
  maxAttempts: _0x15e55d,
  setTimeoutFn = setTimeout
} = {}) {
  const _0x39bad3 = String(windowObject?.location?.href || "");
  const chromeShellStartupMetadata = readChromeShellStartupMetadata(_0x39bad3);
  if (!chromeShellStartupMetadata) {
    return null;
  }
  if (typeof _0x5de5bd?.logEvent !== "function") {
    return null;
  }
  const _0x3f8850 = Math.max(100, Math.min(5000, Number(retryDelayMs) || 0));
  const _0x14ac7a = Math.max(0, Math.min(10000, Number(delayMs) || 0));
  const _0x4d06f6 = Math.min(chromeShellStartupMetadata.readyTimeoutMs - 1, Math.max(0, readNavigationElapsedMs(windowObject) || 0));
  const _0x5402d4 = Math.max(1, chromeShellStartupMetadata.readyTimeoutMs - _0x4d06f6);
  const _0x1c983d = Math.min(_0x14ac7a, Math.max(0, _0x5402d4 - _0x3f8850));
  const _0x156c86 = Math.max(1, Math.ceil((_0x5402d4 - _0x1c983d) / _0x3f8850));
  const _0x61c14 = _0x15e55d == null ? _0x156c86 : Math.min(_0x156c86, Math.max(1, Math.round(Number(_0x15e55d) || 0)));
  let _0x444c78 = false;
  let _0xf9b275 = 0;
  let _0x4d2c4a = 0;
  let _0x17021f = false;
  windowObject?.addEventListener?.("pagehide", () => {
    _0x17021f = true;
  }, {
    once: true
  });
  function _0x44b0f2(_0x4ca42d) {
    if (_0x4ca42d >= _0x156c86 || _0x4d2c4a >= _0x61c14) {
      return;
    }
    Promise.resolve().then(() => {
      if (_0x444c78 || _0x17021f || _0x4d2c4a >= _0x61c14) {
        return;
      }
      setTimeoutFn(() => _0x4161ea(_0x4ca42d + 1), _0x3f8850);
    });
  }
  function _0x4161ea(_0x1de197) {
    if (_0x444c78 || _0x17021f || _0x1de197 > _0x156c86) {
      return;
    }
    const navigationElapsedMs = readNavigationElapsedMs(windowObject);
    if (navigationElapsedMs != null && navigationElapsedMs >= chromeShellStartupMetadata.readyTimeoutMs) {
      return;
    }
    if (_0xf9b275 >= MAX_PENDING_READY_REPORTS || _0x4d2c4a >= _0x61c14) {
      _0x44b0f2(_0x1de197);
      return;
    }
    const _0x41b1fb = _0x4d2c4a + 1;
    _0x4d2c4a = _0x41b1fb;
    let _0x2a026b;
    try {
      _0x2a026b = _0x5de5bd.logEvent({
        type: CHROME_SHELL_STARTUP_READY_EVENT,
        level: "info",
        source: "renderer",
        message: "Chrome shell renderer completed startup",
        context: {
          attempt: _0x41b1fb,
          href: _0x39bad3,
          navigationElapsedMs: _0x4d06f6,
          readyTimeoutMs: chromeShellStartupMetadata.readyTimeoutMs,
          remainingTimeoutMs: _0x5402d4,
          startupAttemptId: chromeShellStartupMetadata.startupAttemptId,
          userAgent: String(windowObject?.navigator?.userAgent || "")
        }
      });
    } catch {
      _0x2a026b = null;
    }
    if (_0x2a026b?.startupReadyAccepted === true) {
      _0x444c78 = true;
      return;
    }
    _0xf9b275 += 1;
    Promise.resolve(_0x2a026b).then(_0x21f3c7 => {
      if (_0x21f3c7?.startupReadyAccepted === true) {
        _0x444c78 = true;
      }
    }).catch(() => {}).finally(() => {
      _0xf9b275 = Math.max(0, _0xf9b275 - 1);
    });
    _0x44b0f2(_0x1de197);
  }
  return setTimeoutFn(() => _0x4161ea(1), _0x1c983d);
}
