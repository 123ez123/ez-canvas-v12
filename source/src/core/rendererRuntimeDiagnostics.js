function getWindowLike() {
  if (typeof window !== "undefined") {
    return window;
  } else {
    return globalThis;
  }
}
export function isRendererRuntimeDiagnosticsEnabled() {
  const windowLike = getWindowLike();
  return windowLike?.__runtimeCompareRendererDiagnosticsEnabled === true && typeof windowLike?.__runtimeCompareRecordRendererDiagnostic === "function";
}
export function recordRendererRuntimeDiagnostic(_0x552965 = {}) {
  const windowLike = getWindowLike();
  if (windowLike?.__runtimeCompareRendererDiagnosticsEnabled !== true || typeof windowLike?.__runtimeCompareRecordRendererDiagnostic !== "function") {
    return null;
  }
  return windowLike.__runtimeCompareRecordRendererDiagnostic(_0x552965);
}
export function installRendererRuntimeDiagnosticAccess(_0x39a353) {
  const windowLike = getWindowLike();
  if (windowLike?.__runtimeCompareRendererDiagnosticsEnabled !== true || typeof _0x39a353 !== "function") {
    return false;
  }
  windowLike.__runtimeCompareGetRendererNodeDiagnosticState = _0x3814c9 => {
    const _0x533248 = _0x39a353(String(_0x3814c9 || ""));
    if (_0x533248 && typeof _0x533248 === "object") {
      return {
        ..._0x533248
      };
    } else {
      return null;
    }
  };
  return true;
}
