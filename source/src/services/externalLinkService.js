import { logDiagnosticEvent } from "./diagnosticsService.js";
import { t } from "../i18n/index.js";
import { desktopBridge } from "./desktopBridge.js";
export function normalizeHttpExternalUrl(_0x4e9ea4) {
  const _0x2b54d4 = String(_0x4e9ea4 || "").trim();
  if (!_0x2b54d4) {
    return "";
  }
  try {
    const uRL = new URL(_0x2b54d4);
    if (uRL.protocol !== "http:" && uRL.protocol !== "https:") {
      return "";
    }
    uRL.username = "";
    uRL.password = "";
    return uRL.toString();
  } catch {
    return "";
  }
}
function openExternalInBrowser(_0x2efec9) {
  const element = document.createElement("a");
  element.href = _0x2efec9;
  element.target = "_blank";
  element.rel = "noopener noreferrer";
  element.click();
  return {
    ok: true,
    url: _0x2efec9
  };
}
export async function openExternalLink(_0x2bbf9c, _0x1f9929 = {}) {
  const httpExternalUrl = normalizeHttpExternalUrl(_0x2bbf9c);
  const _0x2c9d08 = String(_0x1f9929.label || t("coreServices.externalLink.externalLink"));
  if (!httpExternalUrl) {
    logDiagnosticEvent({
      type: "external_link.renderer_blocked",
      level: "warn",
      source: "renderer",
      message: "Renderer blocked invalid external link",
      context: {
        label: _0x2c9d08
      }
    });
    throw new Error(t("coreServices.externalLink.blocked"));
  }
  if (desktopBridge.shell.isAvailable()) {
    return await desktopBridge.shell.openExternal(httpExternalUrl);
  }
  return openExternalInBrowser(httpExternalUrl);
}
export async function openExternalLinkWithClipboardFallback(_0x578027, _0x325726 = t("coreServices.externalLink.link")) {
  const httpExternalUrl = normalizeHttpExternalUrl(_0x578027);
  if (!httpExternalUrl) {
    throw new Error(t("coreServices.externalLink.missing", {
      label: _0x325726
    }));
  }
  try {
    await openExternalLink(httpExternalUrl, {
      label: _0x325726
    });
    return true;
  } catch {
    try {
      await navigator.clipboard?.writeText?.(httpExternalUrl);
      return false;
    } catch {
      return false;
    }
  }
}
export function initExternalLinkHandlers(element_3156f8 = document) {
  if (globalThis.window?.__aiCanvasExternalLinksInstalled) {
    return;
  }
  globalThis.window.__aiCanvasExternalLinksInstalled = true;
  element_3156f8.addEventListener("click", event => {
    const _0x486a07 = event.target?.closest?.("[data-external-url],a[href^='http://'],a[href^='https://']");
    if (!_0x486a07) {
      return;
    }
    const externalUrl = _0x486a07.dataset?.externalUrl || _0x486a07.getAttribute?.("href") || "";
    if (!externalUrl) {
      return;
    }
    event.preventDefault();
    openExternalLink(externalUrl, {
      label: _0x486a07.getAttribute?.("aria-label") || _0x486a07.getAttribute?.("title") || t("coreServices.externalLink.externalLink")
    }).catch(_0x1ee6ba => {
      globalThis.window?.showToast?.(_0x1ee6ba?.message || t("coreServices.externalLink.openFailed"), "error");
    });
  });
}
