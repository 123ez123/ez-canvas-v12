import { inferProviderIdFromApiKeyMessage, isApiKeyConfigurationMessage, openProviderApiKeySettings } from "../modules/providerApiKeyMissingToast.js";
import { isSubscriptionAccessConfigurationMessage, openSubscriptionAccessSettings } from "../modules/subscriptionAccessMissingToast.js";
import { logDiagnosticEvent } from "./diagnosticsService.js";
const DEFAULT_DURATION = 2900;
const ALERT_DURATION = 5000;
const SETTINGS_ACTION_LABEL = "去设置";
const ICONS = {
  ok: "",
  warn: "⚠️",
  error: "✕",
  success: "✓"
};
function resolveToastActionOptions(_0x4bb462, _0x1c4269 = {}) {
  if (_0x1c4269?.actionLabel || typeof _0x1c4269?.onAction === "function") {
    return _0x1c4269 || {};
  }
  if (isApiKeyConfigurationMessage(_0x4bb462)) {
    const _0x349c21 = inferProviderIdFromApiKeyMessage(_0x4bb462);
    return {
      ...(_0x1c4269 || {}),
      actionLabel: SETTINGS_ACTION_LABEL,
      onAction: () => {
        openProviderApiKeySettings({
          providerId: _0x349c21,
          message: _0x4bb462
        });
      }
    };
  }
  if (isSubscriptionAccessConfigurationMessage(_0x4bb462)) {
    return {
      ...(_0x1c4269 || {}),
      actionLabel: SETTINGS_ACTION_LABEL,
      onAction: () => {
        openSubscriptionAccessSettings();
      }
    };
  }
  return _0x1c4269 || {};
}
export function showToast(_0x6d7fb9, _0x4969af = "ok", _0x16f4e6, _0x2fec00 = {}) {
  const _0x59192e = _0x4969af === "warning" ? "warn" : _0x4969af;
  if (_0x59192e === "error" || _0x59192e === "warn") {
    logDiagnosticEvent({
      type: "ui.alert_presented",
      level: _0x59192e,
      source: "renderer",
      message: String(_0x6d7fb9 || "User-visible alert"),
      context: {
        toastType: _0x59192e
      }
    });
  }
  const elementById = document.getElementById("v2-toast-wrap");
  if (!elementById) {
    console.warn("[Toast]", _0x6d7fb9);
    return;
  }
  const _0x190394 = _0x59192e === "error" || _0x59192e === "warn";
  const _0x3a3b63 = _0x190394 ? ALERT_DURATION : DEFAULT_DURATION;
  const _0x9bad02 = Number.isFinite(Number(_0x16f4e6)) ? Math.max(0, Number(_0x16f4e6)) : _0x3a3b63;
  const _0x6b813 = _0x190394 ? Math.max(ALERT_DURATION, _0x9bad02) : _0x9bad02;
  const _0x3e576c = ICONS[_0x59192e] ?? "";
  const element = document.createElement("div");
  const _0x213232 = () => {
    element.remove();
    if (elementById.childElementCount === 0 && elementById.matches?.(":popover-open")) {
      elementById.hidePopover();
    }
  };
  element.style?.setProperty("--toast-exit-delay", Math.max(0, _0x6b813 - 300) + "ms");
  element.className = "v2-toast" + (_0x59192e !== "ok" ? " " + _0x59192e : "");
  if (_0x6b813 > DEFAULT_DURATION && !_0x190394) {
    element.classList.add("is-long");
  }
  if (_0x3e576c) {
    const element2 = document.createElement("span");
    element2.className = "v2-toast-icon";
    element2.textContent = _0x3e576c;
    element.appendChild(element2);
  }
  const element2 = document.createElement("span");
  element2.textContent = _0x6d7fb9;
  element.appendChild(element2);
  const toastActionOptions = resolveToastActionOptions(_0x6d7fb9, _0x2fec00);
  if (typeof toastActionOptions?.onClick === "function") {
    const _0x41d0c1 = event => {
      if (event?.type === "keydown" && !["Enter", " "].includes(event.key)) {
        return;
      }
      event?.preventDefault?.();
      try {
        toastActionOptions.onClick();
      } finally {
        _0x213232();
      }
    };
    element.classList.add("is-clickable");
    element.setAttribute("role", "button");
    element.setAttribute("tabindex", "0");
    element.setAttribute("aria-label", String(toastActionOptions.ariaLabel || _0x6d7fb9 + "，点击查看").trim());
    element.addEventListener("click", _0x41d0c1);
    element.addEventListener("keydown", _0x41d0c1);
  }
  const _0x56df92 = String(toastActionOptions?.actionLabel || "").trim();
  if (_0x56df92 && typeof toastActionOptions?.onAction === "function") {
    const element3 = document.createElement("button");
    element3.type = "button";
    element3.className = "v2-toast-action";
    element3.textContent = _0x56df92;
    element3.addEventListener("click", event_221646 => {
      event_221646.preventDefault();
      event_221646.stopPropagation();
      try {
        toastActionOptions.onAction();
      } finally {
        _0x213232();
      }
    });
    element.appendChild(element3);
  }
  elementById.appendChild(element);
  if (typeof elementById.showPopover === "function") {
    elementById.setAttribute("popover", "manual");
    if (elementById.matches(":popover-open")) {
      elementById.hidePopover();
    }
    elementById.showPopover();
  }
  setTimeout(_0x213232, _0x6b813);
}
export function showSuccess(_0x57288c, _0x2c2750) {
  showToast(_0x57288c, "success", _0x2c2750);
}
export function showError(_0x2bb3ef, _0x302a62) {
  showToast(_0x2bb3ef, "error", _0x302a62);
}
export function showWarning(_0x2f7e46, _0x489e66) {
  showToast(_0x2f7e46, "warn", _0x489e66);
}
export function initToastService() {
  window.showToast = showToast;
  window.showSuccess = showSuccess;
  window.showError = showError;
  window.showWarning = showWarning;
}
