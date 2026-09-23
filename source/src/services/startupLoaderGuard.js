import { rendererStartupState } from "./rendererStartupState.js";
export const STARTUP_LOADER_HARD_DEADLINE_MS = 10000;
const STARTUP_LOADER_GUARD_CANCEL_KEY = "__aicCancelStartupLoaderGuard";
function revealAppShell(element_3ea0a0) {
  const _0x248a39 = element_3ea0a0?.getElementById?.("v2-initial-loader");
  if (!_0x248a39) {
    return false;
  }
  const element_7df849 = element_3ea0a0.getElementById?.("v2-wrap");
  const _0x3d7684 = element_3ea0a0.getElementById?.("v2-canvas") || element_3ea0a0.querySelector?.(".v2-canvas");
  if (_0x3d7684) {
    _0x3d7684.style.transition = "";
  }
  if (element_7df849) {
    element_7df849.style.transition = "";
    element_7df849.style.opacity = "1";
    element_7df849.classList?.remove?.("is-initial-header-locked");
  }
  _0x248a39.dataset.failOpen = "true";
  _0x248a39.style.opacity = "0";
  _0x248a39.style.visibility = "hidden";
  _0x248a39.remove?.();
  return true;
}
export function cancelStartupLoaderGuard(_0x40cc78 = globalThis.window) {
  const _0x449ab4 = _0x40cc78?.[STARTUP_LOADER_GUARD_CANCEL_KEY];
  if (typeof _0x449ab4 === "function") {
    _0x449ab4();
  }
}
export function installStartupLoaderGuard({
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  timeoutMs = STARTUP_LOADER_HARD_DEADLINE_MS,
  scheduleTimeout = globalThis.setTimeout,
  cancelTimeout = globalThis.clearTimeout,
  warn = console.warn,
  startup = rendererStartupState
} = {}) {
  cancelStartupLoaderGuard(windowObject);
  if (!windowObject || typeof scheduleTimeout !== "function") {
    return () => {};
  }
  let _0x36444c = true;
  let _0x2b5d28 = false;
  let _0x51faff = () => {};
  const _0x2e8915 = _0x5ba050 => {
    const element_4f1be4 = documentObject?.getElementById?.("v2-initial-loader");
    if (!element_4f1be4 || _0x5ba050.ready) {
      return;
    }
    element_4f1be4.dataset.startupState = _0x5ba050.failure ? "failed" : _0x5ba050.phase;
    if (_0x5ba050.failure) {
      windowObject.hideGlobalLoading?.();
    }
    element_4f1be4.setAttribute?.("aria-busy", String(!_0x5ba050.failure));
    const element_51d04f = element_4f1be4.querySelector?.(".brand-loader-tagline");
    if (element_51d04f) {
      element_51d04f.removeAttribute?.("data-i18n");
      element_51d04f.textContent = _0x5ba050.failure ? "画布未能完成加载，请关闭后重新打开；若仍失败，请导出诊断包。" : _0x5ba050.phase === "storage-migration" ? "正在恢复升级前的数据，请稍候…" : "正在加载画布，请稍候…";
      element_4f1be4.removeAttribute?.("data-i18n-aria-label");
      element_4f1be4.setAttribute?.("aria-label", element_51d04f.textContent);
    }
  };
  const _0xfb7085 = scheduleTimeout(() => {
    if (!_0x36444c) {
      return;
    }
    if (!startup.snapshot().ready) {
      _0x2b5d28 = true;
      _0x2e8915(startup.snapshot());
      warn?.("[startup] Still waiting for " + startup.snapshot().phase + "; app remains locked.");
      return;
    }
    if (!revealAppShell(documentObject)) {
      return;
    }
    _0x1fd4d6();
    windowObject.hideGlobalLoading?.();
    warn?.("[startup] Initial loader exceeded " + timeoutMs + "ms before startup completed and was dismissed.");
  }, Math.max(0, Number(timeoutMs) || STARTUP_LOADER_HARD_DEADLINE_MS));
  const _0x1fd4d6 = () => {
    if (!_0x36444c) {
      return;
    }
    _0x36444c = false;
    if (typeof cancelTimeout === "function") {
      cancelTimeout(_0xfb7085);
    }
    _0x51faff();
    windowObject.removeEventListener?.("pagehide", _0x1fd4d6);
    if (windowObject[STARTUP_LOADER_GUARD_CANCEL_KEY] === _0x1fd4d6) {
      delete windowObject[STARTUP_LOADER_GUARD_CANCEL_KEY];
    }
  };
  windowObject[STARTUP_LOADER_GUARD_CANCEL_KEY] = _0x1fd4d6;
  _0x51faff = startup.subscribe(_0x4d27ba => {
    if (_0x4d27ba.failure || _0x2b5d28) {
      _0x2e8915(_0x4d27ba);
    }
  });
  windowObject.addEventListener?.("pagehide", _0x1fd4d6, {
    once: true
  });
  return _0x1fd4d6;
}