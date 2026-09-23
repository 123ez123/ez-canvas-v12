import { revealModelServiceSettingsField } from "./modelServiceSettingsNavigator.js";
import { beginModalInteraction } from "../../services/modalInteractionScope.js";
import { initSettingsSearch } from "./settingsSearch.js";
import { createFocusNavigation } from "../../utils/focusNavigation.js";
let releaseSettingsInteraction = null;
let settingsSearch = null;
function getSettingsPanelElements() {
  return {
    settingsOverlay: document.getElementById("settingsOverlay"),
    avatarMenu: document.getElementById("avatarMenu")
  };
}
function isSettingsPanelOpen(_0x16ba4c) {
  return !!_0x16ba4c && _0x16ba4c.style.display === "block";
}
const SETTINGS_FIELD_HIGHLIGHT_CLASS = "is-settings-field-highlight";
const fieldHighlightTimers = new WeakMap();
function getTimerHost() {
  return globalThis.window || globalThis;
}
function scheduleTimer(_0x3a25b1, _0x1c8fb3 = 0) {
  const timerHost = getTimerHost();
  if (typeof timerHost?.setTimeout === "function") {
    return timerHost.setTimeout(_0x3a25b1, _0x1c8fb3);
  }
  _0x3a25b1();
  return null;
}
function clearScheduledTimer(_0x10128c) {
  if (_0x10128c == null) {
    return;
  }
  const timerHost = getTimerHost();
  if (typeof timerHost?.clearTimeout === "function") {
    timerHost.clearTimeout(_0x10128c);
  }
}
function dispatchWebPreviewSettingsSync(_0x5811b3) {
  const window = globalThis.window;
  if (!window || typeof window.dispatchEvent !== "function") {
    return;
  }
  const _0x460000 = {
    reason: _0x5811b3
  };
  const _0xa694fd = typeof globalThis.CustomEvent === "function" ? new globalThis.CustomEvent("web-preview:force-sync", {
    detail: _0x460000
  }) : {
    type: "web-preview:force-sync",
    detail: _0x460000
  };
  window.dispatchEvent(_0xa694fd);
}
export function activateSettingsPane(_0x28b82a = "api-input") {
  const _0x27fbac = String(_0x28b82a || "").trim();
  if (!_0x27fbac) {
    return false;
  }
  let _0x9f1f86 = false;
  document.querySelectorAll?.(".settings-nav-item")?.forEach(element_514589 => {
    const _0x3a28be = element_514589.dataset?.pane === _0x27fbac;
    element_514589.classList.toggle("active", _0x3a28be);
    if (_0x3a28be) {
      element_514589.setAttribute?.("aria-current", "page");
    } else {
      element_514589.removeAttribute?.("aria-current");
    }
    _0x9f1f86 = _0x9f1f86 || _0x3a28be;
  });
  document.querySelectorAll?.(".settings-pane")?.forEach(element_46a2df => {
    element_46a2df.classList.toggle("active", element_46a2df.id === "pane-" + _0x27fbac);
  });
  return _0x9f1f86;
}
export function highlightSettingsField(element_290f99, {
  duration = 4200
} = {}) {
  if (!element_290f99?.classList) {
    return false;
  }
  document.querySelectorAll?.("." + SETTINGS_FIELD_HIGHLIGHT_CLASS)?.forEach(element_1642c8 => {
    if (element_1642c8 !== element_290f99) {
      element_1642c8.classList.remove(SETTINGS_FIELD_HIGHLIGHT_CLASS);
    }
  });
  const _0x105395 = fieldHighlightTimers.get(element_290f99);
  clearScheduledTimer(_0x105395);
  element_290f99.classList.remove(SETTINGS_FIELD_HIGHLIGHT_CLASS);
  if (typeof element_290f99.getBoundingClientRect === "function") {
    element_290f99.getBoundingClientRect();
  }
  element_290f99.classList.add(SETTINGS_FIELD_HIGHLIGHT_CLASS);
  const _0x49d312 = scheduleTimer(() => {
    element_290f99.classList.remove(SETTINGS_FIELD_HIGHLIGHT_CLASS);
    fieldHighlightTimers.delete(element_290f99);
  }, duration);
  if (_0x49d312 != null) {
    fieldHighlightTimers.set(element_290f99, _0x49d312);
  }
  return true;
}
export function focusSettingsField(_0x18f087, _0x4dec5a = {}) {
  const _0x5a9940 = (Array.isArray(_0x18f087) ? _0x18f087 : [_0x18f087]).map(_0x4f045c => String(_0x4f045c || "").trim()).filter(Boolean);
  if (!_0x5a9940.length) {
    return false;
  }
  const element_151fa3 = _0x5a9940.map(_0x269882 => document.getElementById(_0x269882)).find(Boolean);
  if (!element_151fa3) {
    return false;
  }
  revealModelServiceSettingsField(element_151fa3);
  element_151fa3.scrollIntoView?.({
    block: "center",
    behavior: "smooth"
  });
  element_151fa3.focus?.();
  if (_0x4dec5a.select !== false) {
    element_151fa3.select?.();
  }
  if (_0x4dec5a.highlight !== false) {
    highlightSettingsField(element_151fa3, _0x4dec5a);
  }
  return true;
}
export function openSettingsPanelToField({
  paneName = "api-input",
  fieldIds = [],
  select = true,
  highlight = true
} = {}) {
  const _0x65de1c = openSettingsPanel();
  if (!_0x65de1c) {
    return false;
  }
  settingsSearch?.clear();
  activateSettingsPane(paneName);
  scheduleTimer(() => {
    focusSettingsField(fieldIds, {
      select: select,
      highlight: highlight
    });
  }, 0);
  return true;
}
export function openSettingsPanel() {
  const {
    settingsOverlay: settingsOverlay,
    avatarMenu: avatarMenu
  } = getSettingsPanelElements();
  if (!settingsOverlay) {
    return false;
  }
  settingsOverlay.style.display = "block";
  avatarMenu?.classList.remove("open");
  if (!releaseSettingsInteraction) {
    const _0x3970e1 = settingsOverlay.querySelector?.(".settings-modal") || settingsOverlay;
    const focusNavigation = createFocusNavigation();
    focusNavigation.addRoot(_0x3970e1);
    const _0x266ef9 = beginModalInteraction({
      root: _0x3970e1,
      onClose: closeSettingsPanel,
      returnFocus: document.getElementById("userAvatar"),
      preferredSelector: ".settings-nav-item.active"
    });
    releaseSettingsInteraction = () => {
      focusNavigation.destroy();
      _0x266ef9();
    };
  }
  dispatchWebPreviewSettingsSync("settings-open");
  return true;
}
export function closeSettingsPanel() {
  const {
    settingsOverlay: settingsOverlay
  } = getSettingsPanelElements();
  if (!settingsOverlay) {
    return false;
  }
  settingsSearch?.clear({
    restore: true
  });
  settingsOverlay.style.display = "none";
  releaseSettingsInteraction?.();
  releaseSettingsInteraction = null;
  const window = globalThis.window;
  if (window && typeof window.dispatchEvent === "function") {
    const _0x17d4e2 = typeof globalThis.CustomEvent === "function" ? new globalThis.CustomEvent("settings-panel-closed") : {
      type: "settings-panel-closed"
    };
    window.dispatchEvent(_0x17d4e2);
  }
  dispatchWebPreviewSettingsSync("settings-close");
  return true;
}
export function toggleSettingsPanel() {
  const {
    settingsOverlay: settingsOverlay
  } = getSettingsPanelElements();
  if (!settingsOverlay) {
    return false;
  }
  if (isSettingsPanelOpen(settingsOverlay)) {
    return closeSettingsPanel();
  } else {
    return openSettingsPanel();
  }
}
export function initSettingsPanelEvents() {
  const elementById = document.getElementById("btnOpenSettings");
  const elementById2 = document.getElementById("btnSettingsClose");
  const elementById3 = document.getElementById("settingsOverlay");
  if (!elementById || !elementById3) {
    return;
  }
  elementById.addEventListener("click", event_118374 => {
    event_118374.stopPropagation();
    openSettingsPanel();
  });
  elementById2?.addEventListener("click", () => {
    closeSettingsPanel();
  });
  let _0x982571 = false;
  let _0x2bc33e = false;
  const _0xbf3946 = () => {
    _0x982571 = false;
    _0x2bc33e = false;
  };
  elementById3.addEventListener("pointerdown", _0x56365f => {
    _0x982571 = _0x56365f.target === elementById3;
    _0x2bc33e = false;
  });
  elementById3.addEventListener("pointerup", _0x4bd5c0 => {
    _0x2bc33e = _0x982571 && _0x4bd5c0.target === elementById3;
  });
  elementById3.addEventListener("pointercancel", _0xbf3946);
  elementById3.addEventListener("click", _0x1adeb9 => {
    const _0x31291c = _0x1adeb9.target === elementById3 && _0x982571 && _0x2bc33e;
    _0xbf3946();
    if (_0x31291c) {
      closeSettingsPanel();
    }
  });
  const _0x18f523 = document.querySelectorAll(".settings-nav-item");
  settingsSearch?.destroy();
  settingsSearch = initSettingsSearch({
    root: elementById3,
    activatePane: activateSettingsPane
  });
  activateSettingsPane(document.querySelector?.(".settings-nav-item.active")?.dataset.pane || "general");
  _0x18f523.forEach(element_1e5e86 => {
    element_1e5e86.addEventListener("click", () => {
      settingsSearch?.clear();
      activateSettingsPane(element_1e5e86.dataset.pane);
    });
  });
}
