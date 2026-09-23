import { CHROME_SHELL_STARTUP_READY_EVENT, CHROME_SHELL_STARTUP_FAILED_EVENT, isChromeShellStartupAttemptId, readChromeShellStartupMetadata } from "../src/services/chromeShellStartupReadiness.js";
const DEFAULT_READY_TIMEOUT_MS = 30000;
const MIN_READY_TIMEOUT_MS = 1000;
const MAX_READY_TIMEOUT_MS = 120000;
function createStartupHealthError(_0x32b506, _0x56b5bd) {
  const error = new Error(_0x32b506);
  error.code = _0x56b5bd;
  return error;
}
export function resolveChromeShellStartupReadyTimeoutMs(_0x4fbc37 = process.env) {
  const _0x25f7ed = Number(_0x4fbc37?.AIC_CHROME_SHELL_READY_TIMEOUT_MS);
  if (!Number.isFinite(_0x25f7ed) || _0x25f7ed <= 0) {
    return DEFAULT_READY_TIMEOUT_MS;
  }
  return Math.max(MIN_READY_TIMEOUT_MS, Math.min(MAX_READY_TIMEOUT_MS, Math.round(_0x25f7ed)));
}
export function createChromeShellStartupHealthController({
  setTimeoutFn = setTimeout,
  clearTimeoutFn = clearTimeout,
  now = () => Date.now()
} = {}) {
  let _0x157976 = null;
  let _0x5a4d48 = null;
  function _0x3e6103(_0x3b8dd1) {
    if (!_0x5a4d48) {
      return false;
    }
    const _0x569a29 = _0x5a4d48;
    _0x5a4d48 = null;
    clearTimeoutFn(_0x569a29.timer);
    _0x569a29.reject(_0x3b8dd1);
    return true;
  }
  function _0x5ab538({
    timeoutMs = DEFAULT_READY_TIMEOUT_MS,
    startupAttemptId: _0x3c6807
  } = {}) {
    if (!isChromeShellStartupAttemptId(_0x3c6807)) {
      return Promise.reject(createStartupHealthError("Chrome shell startup attempt ID is invalid", "CHROME_SHELL_STARTUP_ATTEMPT_INVALID"));
    }
    _0x157976 = null;
    _0x3e6103(createStartupHealthError("Chrome shell renderer readiness wait was replaced", "CHROME_SHELL_RENDERER_READY_REPLACED"));
    const _0x2fa156 = now();
    const _0x9327b4 = Math.max(MIN_READY_TIMEOUT_MS, Math.min(MAX_READY_TIMEOUT_MS, Math.round(Number(timeoutMs) || 0)));
    return new Promise((_0x351b44, _0x5e8087) => {
      const _0x2bb6a9 = setTimeoutFn(() => {
        if (!_0x5a4d48 || _0x5a4d48.reject !== _0x5e8087) {
          return;
        }
        _0x5a4d48 = null;
        _0x5e8087(createStartupHealthError("Chrome shell renderer did not become ready within " + _0x9327b4 + "ms", "CHROME_SHELL_RENDERER_READY_TIMEOUT"));
      }, _0x9327b4);
      _0x5a4d48 = {
        reject: _0x5e8087,
        resolve: _0x351b44,
        readyTimeoutMs: _0x9327b4,
        startedAt: _0x2fa156,
        startupAttemptId: _0x3c6807,
        timer: _0x2bb6a9
      };
    });
  }
  function _0xed0215(_0x473438 = {}) {
    const _0x1a1fcf = _0x473438?.type === CHROME_SHELL_STARTUP_FAILED_EVENT;
    if (!_0x1a1fcf && _0x473438?.type !== CHROME_SHELL_STARTUP_READY_EVENT) {
      return false;
    }
    if (_0x473438?.source !== "renderer") {
      return false;
    }
    const chromeShellStartupMetadata = readChromeShellStartupMetadata(_0x473438?.context?.href);
    if (!chromeShellStartupMetadata) {
      return false;
    }
    if (_0x473438?.context?.startupAttemptId !== chromeShellStartupMetadata.startupAttemptId) {
      return false;
    }
    if (_0x473438?.context?.readyTimeoutMs !== chromeShellStartupMetadata.readyTimeoutMs) {
      return false;
    }
    if (!_0x5a4d48) {
      if (_0x1a1fcf) {
        return false;
      }
      return _0x157976?.startupAttemptId === chromeShellStartupMetadata.startupAttemptId && _0x157976?.readyTimeoutMs === chromeShellStartupMetadata.readyTimeoutMs;
    }
    if (chromeShellStartupMetadata.startupAttemptId !== _0x5a4d48.startupAttemptId) {
      return false;
    }
    if (chromeShellStartupMetadata.readyTimeoutMs !== _0x5a4d48.readyTimeoutMs) {
      return false;
    }
    if (_0x1a1fcf) {
      const startupHealthError = createStartupHealthError("Canvas renderer initialization failed", "CHROME_SHELL_RENDERER_STARTUP_FAILED");
      const _0x3c98ac = ["entry", "initialization", "storage-migration", "project-hydration"];
      startupHealthError.details = {
        stage: _0x3c98ac.includes(_0x473438.context.failure) ? _0x473438.context.failure : "initialization"
      };
      return _0x3e6103(startupHealthError);
    }
    const _0x15af1a = _0x5a4d48;
    _0x5a4d48 = null;
    _0x157976 = {
      readyTimeoutMs: _0x15af1a.readyTimeoutMs,
      startupAttemptId: _0x15af1a.startupAttemptId
    };
    clearTimeoutFn(_0x15af1a.timer);
    _0x15af1a.resolve({
      ready: true,
      elapsedMs: Math.max(0, now() - _0x15af1a.startedAt),
      href: String(_0x473438?.context?.href || ""),
      startupAttemptId: _0x15af1a.startupAttemptId
    });
    return true;
  }
  function _0x1ab755(_0x26dfa6 = "Chrome shell renderer readiness wait was cancelled", {
    startupAttemptId: _0x5c910c
  } = {}) {
    if (_0x5c910c !== undefined && _0x5a4d48?.startupAttemptId !== _0x5c910c) {
      return false;
    }
    return _0x3e6103(createStartupHealthError(_0x26dfa6, "CHROME_SHELL_RENDERER_READY_CANCELLED"));
  }
  return {
    cancel: _0x1ab755,
    observeDiagnosticEvent: _0xed0215,
    waitForReady: _0x5ab538
  };
}
export const __chromeShellStartupHealthForTest = {
  DEFAULT_READY_TIMEOUT_MS: DEFAULT_READY_TIMEOUT_MS,
  MAX_READY_TIMEOUT_MS: MAX_READY_TIMEOUT_MS,
  MIN_READY_TIMEOUT_MS: MIN_READY_TIMEOUT_MS
};
