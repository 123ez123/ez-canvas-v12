import { getPerfProbeSnapshot, setPerfProbeEnabled } from "../modules/perf/perfProbe.js";
import { t } from "../i18n/index.js";
import { desktopBridge } from "./desktopBridge.js";
import { serializeDiagnosticError } from "../utils/diagnosticError.js";
const MAX_CONTEXT_STRING_LENGTH = 1200;
const MAX_CONTEXT_DEPTH = 5;
const RESOURCE_ERROR_DEDUP_MS = 30000;
const MAX_RESOURCE_ERROR_KEYS = 100;
function getDiagnosticsApi() {
  if (desktopBridge.diagnostics.isAvailable()) {
    return desktopBridge.diagnostics;
  } else {
    return null;
  }
}
function toMessage(_0x5ed3e1, _0x1ec2d3 = "Unknown error") {
  if (typeof _0x5ed3e1 === "string") {
    return _0x5ed3e1;
  }
  if (_0x5ed3e1?.message) {
    return String(_0x5ed3e1.message);
  }
  return String(_0x5ed3e1 || _0x1ec2d3);
}
function normalizeContextValue(_0x284358, _0x19a0aa = 0) {
  if (_0x284358 == null) {
    return _0x284358;
  }
  if (typeof _0x284358 === "string") {
    if (_0x284358.length <= MAX_CONTEXT_STRING_LENGTH) {
      return _0x284358;
    }
    return _0x284358.slice(0, MAX_CONTEXT_STRING_LENGTH) + "...";
  }
  if (typeof _0x284358 === "number" || typeof _0x284358 === "boolean") {
    return _0x284358;
  }
  if (typeof _0x284358 !== "object") {
    return String(_0x284358);
  }
  if (_0x19a0aa >= MAX_CONTEXT_DEPTH) {
    return "[Object]";
  }
  if (_0x284358 instanceof Error) {
    return serializeDiagnosticError(_0x284358);
  }
  if (Array.isArray(_0x284358)) {
    return _0x284358.slice(0, 20).map(_0x48e79e => normalizeContextValue(_0x48e79e, _0x19a0aa + 1));
  }
  const _0x29e8ec = {};
  Object.entries(_0x284358).slice(0, 50).forEach(([_0x4fe80a, _0x58f316]) => {
    _0x29e8ec[_0x4fe80a] = normalizeContextValue(_0x58f316, _0x19a0aa + 1);
  });
  return _0x29e8ec;
}
function summarizeResourceReference(_0xe9a3f2) {
  const _0x56ac81 = String(_0xe9a3f2 || "").trim();
  if (!_0x56ac81) {
    return {
      present: false
    };
  }
  const _0x18afab = _0x56ac81.split(/[?#]/, 1)[0] || "";
  const _0x1b29c5 = _0x18afab.match(/\.([a-z0-9]{1,8})$/i);
  const _0x13f893 = _0x56ac81.match(/^([a-z][a-z0-9+.-]*):/i);
  return {
    present: true,
    scheme: _0x13f893?.[1]?.toLowerCase() || "relative",
    extension: _0x1b29c5 ? "." + _0x1b29c5[1].toLowerCase() : "",
    length: _0x56ac81.length
  };
}
function getResourceElementReference(_0x5ddee6) {
  return _0x5ddee6?.currentSrc || _0x5ddee6?.src || _0x5ddee6?.href || _0x5ddee6?.getAttribute?.("src") || _0x5ddee6?.getAttribute?.("href") || _0x5ddee6?.getAttribute?.("poster") || "";
}
export function logDiagnosticEvent(_0x56aea9 = {}) {
  const diagnosticsApi = getDiagnosticsApi();
  if (typeof diagnosticsApi?.logEvent !== "function") {
    return Promise.resolve({
      ok: false
    });
  }
  const _0x2fdc02 = _0x56aea9.error instanceof Error ? serializeDiagnosticError(_0x56aea9.error) : null;
  const contextValue = normalizeContextValue(_0x56aea9.context || {});
  if (_0x2fdc02 && contextValue && typeof contextValue === "object" && !Array.isArray(contextValue)) {
    contextValue.error = _0x2fdc02;
  }
  const _0x212d1e = {
    type: String(_0x56aea9.type || "renderer.event"),
    level: String(_0x56aea9.level || "info"),
    source: String(_0x56aea9.source || "renderer"),
    message: String(_0x56aea9.message || toMessage(_0x2fdc02 || _0x56aea9.error, "Renderer event")),
    context: contextValue,
    stack: String(_0x56aea9.stack || _0x2fdc02?.stack || "")
  };
  try {
    return Promise.resolve(diagnosticsApi.logEvent(_0x212d1e)).catch(() => ({
      ok: false
    }));
  } catch {
    return Promise.resolve({
      ok: false
    });
  }
}
export function logDeveloperDiagnosticEvent(_0x4cc3fc = {}, {
  windowObject = globalThis.window,
  logEvent = logDiagnosticEvent
} = {}) {
  if (windowObject?.AI_CANVAS_IS_DEV_BUILD !== true) {
    return Promise.resolve({
      ok: false,
      skipped: true
    });
  }
  try {
    return Promise.resolve(logEvent(_0x4cc3fc)).catch(() => ({
      ok: false
    }));
  } catch {
    return Promise.resolve({
      ok: false
    });
  }
}
export function logPerformanceSnapshot(_0xf41d92 = "manual") {
  const _0x41c8e6 = String(_0xf41d92 || "manual").trim() || "manual";
  return logDiagnosticEvent({
    type: "performance.snapshot",
    level: "info",
    source: "renderer",
    message: "Canvas performance snapshot",
    context: {
      reason: _0x41c8e6,
      snapshot: getPerfProbeSnapshot()
    }
  });
}
export async function createDiagnosticsPackage(_0x259c16 = {}) {
  const diagnosticsApi = getDiagnosticsApi();
  if (typeof diagnosticsApi?.createPackage !== "function") {
    throw new Error(t("coreServices.diagnostics.packageUnsupported"));
  }
  return await diagnosticsApi.createPackage(_0x259c16 && typeof _0x259c16 === "object" ? _0x259c16 : {});
}
export async function openDiagnosticsLogsFolder() {
  const diagnosticsApi = getDiagnosticsApi();
  if (typeof diagnosticsApi?.openLogsFolder !== "function") {
    throw new Error(t("coreServices.diagnostics.logsUnsupported"));
  }
  return await diagnosticsApi.openLogsFolder();
}
export function canUseDiagnostics() {
  const diagnosticsApi = getDiagnosticsApi();
  return !!diagnosticsApi && typeof diagnosticsApi.logEvent === "function" && typeof diagnosticsApi.createPackage === "function" && typeof diagnosticsApi.openLogsFolder === "function";
}
export function initDiagnosticsService() {
  if (globalThis.window?.__aiCanvasDiagnosticsInstalled) {
    return;
  }
  if (!canUseDiagnostics()) {
    return;
  }
  const window = globalThis.window;
  window.__aiCanvasDiagnosticsInstalled = true;
  setPerfProbeEnabled(true);
  window.addEventListener("error", _0x67690b => {
    logDiagnosticEvent({
      type: "renderer.window_error",
      level: "error",
      source: "renderer",
      message: _0x67690b?.message || "Renderer window error",
      error: _0x67690b?.error,
      context: {
        filename: _0x67690b?.filename || "",
        lineno: _0x67690b?.lineno || 0,
        colno: _0x67690b?.colno || 0
      }
    });
  });
  window.addEventListener("unhandledrejection", _0x52a92a => {
    const reason = _0x52a92a?.reason;
    logDiagnosticEvent({
      type: "renderer.unhandled_rejection",
      level: "error",
      source: "renderer",
      message: toMessage(reason, "Renderer unhandled rejection"),
      error: reason instanceof Error ? reason : null,
      context: reason instanceof Error ? {} : {
        reason: toMessage(reason)
      }
    });
  });
  const map = new Map();
  window.addEventListener("error", _0x30826c => {
    const target = _0x30826c?.target;
    if (!target || target === window) {
      return;
    }
    const _0x571afd = String(target?.tagName || "resource").toLowerCase();
    const resourceElementReference = getResourceElementReference(target);
    const _0x27e5d5 = summarizeResourceReference(resourceElementReference);
    const _0x367c33 = target?.closest?.(".v2-node");
    const _0x35af54 = String(_0x367c33?.dataset?.nodeId || _0x367c33?.id || "");
    const _0x4cc5bf = _0x571afd + ":" + _0x35af54 + ":" + resourceElementReference;
    const _0x245adb = Date.now();
    const _0x58f7e1 = map.get(_0x4cc5bf) || 0;
    if (_0x245adb - _0x58f7e1 < RESOURCE_ERROR_DEDUP_MS) {
      return;
    }
    map.set(_0x4cc5bf, _0x245adb);
    if (map.size > MAX_RESOURCE_ERROR_KEYS) {
      map.delete(map.keys().next().value);
    }
    logDiagnosticEvent({
      type: "renderer.resource_load_failed",
      level: "warn",
      source: "renderer",
      message: _0x571afd + " resource failed to load",
      context: {
        tagName: _0x571afd,
        nodeId: _0x35af54,
        resource: _0x27e5d5
      }
    });
  }, true);
  window.addEventListener("securitypolicyviolation", _0x53c836 => {
    logDiagnosticEvent({
      type: "renderer.security_policy_violation",
      level: "warn",
      source: "renderer",
      message: "Renderer security policy violation",
      context: {
        effectiveDirective: _0x53c836?.effectiveDirective || "",
        violatedDirective: _0x53c836?.violatedDirective || "",
        blockedResource: summarizeResourceReference(_0x53c836?.blockedURI || ""),
        lineNumber: Number(_0x53c836?.lineNumber || 0) || 0,
        columnNumber: Number(_0x53c836?.columnNumber || 0) || 0
      }
    });
  });
  window.addEventListener("offline", () => {
    logDiagnosticEvent({
      type: "renderer.network_offline",
      level: "warn",
      source: "renderer",
      message: "Browser network state changed to offline"
    });
  });
  window.addEventListener("online", () => {
    logDiagnosticEvent({
      type: "renderer.network_online",
      level: "info",
      source: "renderer",
      message: "Browser network state changed to online"
    });
  });
  logDiagnosticEvent({
    type: "renderer.diagnostics_ready",
    level: "info",
    source: "renderer",
    message: "Renderer diagnostics service initialized",
    context: {
      href: window.location?.href || globalThis.location?.href || "",
      userAgent: window.navigator?.userAgent || globalThis.navigator?.userAgent || ""
    }
  });
}
