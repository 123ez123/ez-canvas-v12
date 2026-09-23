import { onLocaleChange, t } from "../i18n/index.js";
import { isPreviewModeEnabled, setPreviewMode } from "./previewMode.js";
import { bindPreviewUploadEntry } from "./previewUploadEntry.js";
import { canManageCanvasShortcuts } from "./canvasShortcuts/shortcutCatalog.js";
const DEV_ENTRY_WRAP_ID = "devEntryWrap";
const LEGACY_DEV_HELPER_ID = "dev-shortcut-btn";
let syncBound = false;
let localeUnsubscribe = null;
function devEntryText(_0x2f190a, _0x48c012 = {}) {
  return t("devEntry." + _0x2f190a, _0x48c012);
}
function setToggleButtonState(element_104c0e, _0x4e3895, _0x476b89) {
  if (!element_104c0e) {
    return;
  }
  element_104c0e.classList.toggle("is-active", _0x4e3895 === true);
  element_104c0e.setAttribute("aria-pressed", _0x4e3895 === true ? "true" : "false");
  element_104c0e.title = _0x4e3895 === true ? _0x476b89.on : _0x476b89.off;
}
function setDevButtonState(_0x24ac67, _0x1bb487) {
  setToggleButtonState(_0x24ac67, _0x1bb487, {
    on: devEntryText("titles.devOn"),
    off: devEntryText("titles.devOff")
  });
}
function setPreviewButtonState(_0x542970, _0x39dfdd) {
  setToggleButtonState(_0x542970, _0x39dfdd, {
    on: devEntryText("titles.previewOn"),
    off: devEntryText("titles.previewOff")
  });
}
function broadcastDevMode(_0x23af52) {
  try {
    window.dispatchEvent(new CustomEvent("dev-mode-changed", {
      detail: {
        enabled: _0x23af52 === true
      }
    }));
  } catch {}
}
function setDevMode(_0x1fa6d2, _0x543879) {
  const _0x2ad12c = _0x1fa6d2 === true;
  window.DEV_MODE = _0x2ad12c;
  document.body?.classList?.toggle("dev-mode", _0x2ad12c);
  setDevButtonState(_0x543879, _0x2ad12c);
  broadcastDevMode(_0x2ad12c);
}
export function toggleDevMode() {
  if (window.LOCAL_DEV_BUILD !== true) {
    return null;
  }
  const _0xfbba1a = !Boolean(window.DEV_MODE);
  setDevMode(_0xfbba1a, document.getElementById("devEntryModeBtn"));
  window.showToast?.(_0xfbba1a ? devEntryText("toasts.devOn") : devEntryText("toasts.devOff"));
  return _0xfbba1a;
}
function createEntryButton({
  id: _0x5d58d1,
  label: _0x36a92d,
  title: _0x15c312,
  className = ""
}) {
  const element = document.createElement("button");
  element.type = "button";
  element.id = _0x5d58d1;
  element.className = ("dev-entry-btn " + className).trim();
  element.title = _0x15c312;
  element.setAttribute("aria-label", _0x15c312);
  element.textContent = _0x36a92d;
  return element;
}
function setButtonTextAndTitle(element_17b7d7, _0x4bab8e, _0x4b6d88) {
  if (!element_17b7d7) {
    return;
  }
  element_17b7d7.textContent = _0x4bab8e;
  element_17b7d7.title = _0x4b6d88;
  element_17b7d7.setAttribute("aria-label", _0x4b6d88);
}
function syncDevEntryTexts() {
  const elementById = document.getElementById("devEntryModeBtn");
  setButtonTextAndTitle(elementById, devEntryText("buttons.dev"), devEntryText("titles.devOff"));
  setDevButtonState(elementById, Boolean(window.DEV_MODE));
  const elementById2 = document.getElementById("devEntryPreviewModeBtn");
  setButtonTextAndTitle(elementById2, devEntryText("buttons.preview"), devEntryText("titles.previewOff"));
  setPreviewButtonState(elementById2, isPreviewModeEnabled());
  setButtonTextAndTitle(document.getElementById("devEntryPreviewUploadBtn"), devEntryText("buttons.upload"), devEntryText("titles.upload"));
}
function bindLocaleSync() {
  if (localeUnsubscribe) {
    return;
  }
  localeUnsubscribe = onLocaleChange(syncDevEntryTexts);
}
function bindExternalModeSync() {
  if (syncBound) {
    return;
  }
  syncBound = true;
  window.addEventListener("dev-mode-changed", _0x5007da => {
    const _0x4b70fc = Boolean(_0x5007da?.detail?.enabled ?? window.DEV_MODE);
    setDevButtonState(document.getElementById("devEntryModeBtn"), _0x4b70fc);
    const elementById = document.getElementById("devEntryShortcutsBtn");
    if (elementById) {
      elementById.hidden = !canManageCanvasShortcuts();
    }
  });
  window.addEventListener("preview-mode-changed", _0x38c0de => {
    const _0x2e2a6a = Boolean(_0x38c0de?.detail?.enabled ?? globalThis.window?.PREVIEW_MODE);
    setPreviewButtonState(document.getElementById("devEntryPreviewModeBtn"), _0x2e2a6a);
  });
}
function removeDevEntries() {
  localeUnsubscribe?.();
  localeUnsubscribe = null;
  document.getElementById(DEV_ENTRY_WRAP_ID)?.remove();
  document.getElementById(LEGACY_DEV_HELPER_ID)?.remove();
}
export function initDevEntries({
  isDevBuild: _0x4c1c0e
} = {}) {
  document.getElementById(LEGACY_DEV_HELPER_ID)?.remove();
  const _0x1436aa = Boolean(_0x4c1c0e);
  window.LOCAL_DEV_BUILD = _0x1436aa;
  document.body?.classList?.toggle("dev-build", _0x1436aa);
  if (!_0x1436aa) {
    setPreviewMode(false);
    removeDevEntries();
    return;
  }
  bindExternalModeSync();
  if (document.getElementById(DEV_ENTRY_WRAP_ID)) {
    return;
  }
  const element = document.createElement("div");
  element.id = DEV_ENTRY_WRAP_ID;
  element.className = "dev-entry-wrap";
  const entryButton = createEntryButton({
    id: "devEntryModeBtn",
    label: devEntryText("buttons.dev"),
    title: devEntryText("titles.devOff"),
    className: "dev-entry-btn-mode"
  });
  setDevButtonState(entryButton, Boolean(window.DEV_MODE));
  entryButton.addEventListener("click", () => {
    toggleDevMode();
  });
  const entryButton2 = createEntryButton({
    id: "devEntryPreviewModeBtn",
    label: devEntryText("buttons.preview"),
    title: devEntryText("titles.previewOff"),
    className: "dev-entry-btn-preview-mode"
  });
  setPreviewButtonState(entryButton2, isPreviewModeEnabled());
  entryButton2.addEventListener("click", () => {
    const _0x403a8f = !isPreviewModeEnabled();
    setPreviewMode(_0x403a8f);
    window.showToast?.(_0x403a8f ? devEntryText("toasts.previewOn") : devEntryText("toasts.previewOff"));
  });
  const entryButton3 = createEntryButton({
    id: "devEntryPreviewUploadBtn",
    label: devEntryText("buttons.upload"),
    title: devEntryText("titles.upload"),
    className: "dev-entry-btn-preview-upload"
  });
  const element2 = document.createElement("input");
  element2.type = "file";
  element2.id = "devEntryPreviewUploadInput";
  element2.hidden = true;
  bindPreviewUploadEntry({
    button: entryButton3,
    input: element2
  });
  element.appendChild(entryButton);
  element.appendChild(entryButton2);
  element.appendChild(entryButton3);
  element.appendChild(element2);
  const entryButton4 = createEntryButton({
    id: "devEntryShortcutsBtn",
    label: "快捷模板",
    title: "管理空白画布快捷方式"
  });
  entryButton4.hidden = !canManageCanvasShortcuts();
  entryButton4.addEventListener("click", () => {
    if (canManageCanvasShortcuts()) {
      window.dispatchEvent(new CustomEvent("canvas-shortcuts:manage"));
    }
  });
  element.appendChild(entryButton4);
  const element_1876ca = document.querySelector(".header-right");
  if (element_1876ca) {
    element_1876ca.prepend(element);
  } else {
    document.body.appendChild(element);
  }
  bindLocaleSync();
}
