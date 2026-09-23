import { getShortcutLabelByAction } from "./settingsShared.js";
import { runCircularRevealTransition } from "../../utils/circularRevealTransition.js";
import { resolveRendererVirtualizationTier } from "../../core/rendererVirtualization.js";
import { t } from "../../i18n/index.js";
import { initViewportCursor } from "../viewportCursor.js";
import { CANVAS_TOOLBAR_PLACEMENT_EVENT, normalizeCanvasToolbarPlacement } from "../canvasToolbarPlacement.js";
const FONT_SIZE_MAP = {
  small: "16px",
  medium: "21px",
  large: "26px"
};
const BASE_APP_THEMES = new Set(["dark", "light"]);
const APP_THEME_PRESET_STORAGE_KEY = "v2-app-theme-preset";
const APP_THEME_PRESETS = new Set(["dusk", "dawn", "day"]);
const CURSOR_SIZE_STORAGE_KEY = "v2-cursor-style";
const CURSOR_SIZES = new Set(["small", "medium", "large"]);
const CURSOR_ASSET_PATH = "./images/cursors/windows11-concept-v2/";
const CURSOR_ASSET_FALLBACK_ROOT = "../images/cursors/windows11-concept-v2";
const PROMPT_ACTION_SURFACES = new Set(["transparent", "themed"]);
const LEFT_SIDEBAR_KEYBOARD_FOCUS_CLASS = "left-sidebar-keyboard-focus";
const LEFT_SIDEBAR_REVEAL_GUARD_CLASS = "left-sidebar-auto-hide-revealing";
const LEFT_SIDEBAR_REVEAL_GUARD_MS = 360;
let leftSidebarAutoHideFocusModeDocument = null;
let leftSidebarRevealGuardTimer = 0;
const CURSOR_ROLE_MAP = {
  "--pointer-cursor": {
    file: "pointer",
    fallback: "default"
  },
  "--link-cursor": {
    file: "link",
    fallback: "pointer"
  },
  "--grab-cursor": {
    file: "move",
    fallback: "grab"
  },
  "--grabbing-cursor": {
    file: "move",
    fallback: "grabbing"
  },
  "--text-cursor": {
    file: "beam",
    fallback: "text"
  },
  "--precision-cursor": {
    file: "precision",
    fallback: "crosshair"
  },
  "--move-cursor": {
    file: "move",
    fallback: "move"
  },
  "--help-cursor": {
    file: "help",
    fallback: "help"
  },
  "--unavailable-cursor": {
    file: "unavailable",
    fallback: "not-allowed"
  },
  "--resize-ns-cursor": {
    file: "vert",
    fallback: "ns-resize"
  },
  "--resize-ew-cursor": {
    file: "horz",
    fallback: "ew-resize"
  },
  "--resize-nwse-cursor": {
    file: "dgn1",
    fallback: "nwse-resize"
  },
  "--resize-nesw-cursor": {
    file: "dgn2",
    fallback: "nesw-resize"
  },
  "--alternate-cursor": {
    file: "alternate",
    fallback: "default"
  },
  "--handwriting-cursor": {
    file: "handwriting",
    fallback: "default"
  },
  "--pin-cursor": {
    file: "pin",
    fallback: "pointer"
  },
  "--person-cursor": {
    file: "person",
    fallback: "pointer"
  }
};
const CURSOR_ANIMATED_ROLE_MAP = {
  "--wait-cursor": {
    file: "busy.ani",
    fallback: "wait"
  },
  "--progress-cursor": {
    file: "working.ani",
    fallback: "progress"
  }
};
function shouldBypassThemeRevealTransition(_0x395773) {
  let _0x5c6bd9 = null;
  try {
    _0x5c6bd9 = _0x395773?.() || null;
  } catch {
    _0x5c6bd9 = null;
  }
  return resolveRendererVirtualizationTier({
    viewport: _0x5c6bd9?.viewport,
    nodeCount: _0x5c6bd9?.nodeCount
  }) === "very-dense-low-zoom";
}
function runThemeRevealTransition(_0x2a4b82, _0x18910a, {
  getCanvasPresentationContext = null
} = {}) {
  if (shouldBypassThemeRevealTransition(getCanvasPresentationContext)) {
    _0x18910a();
    return null;
  }
  return runCircularRevealTransition({
    event: _0x2a4b82,
    apply: _0x18910a,
    rootClassName: "theme-reveal-transitioning"
  });
}
function normalizeBaseAppTheme(_0x5e77a7) {
  if (BASE_APP_THEMES.has(_0x5e77a7)) {
    return _0x5e77a7;
  } else {
    return "dark";
  }
}
function normalizeAppThemePreset(_0x13d846) {
  if (APP_THEME_PRESETS.has(_0x13d846)) {
    return _0x13d846;
  } else {
    return "dusk";
  }
}
function normalizeCursorSize(_0x261ca6) {
  if (CURSOR_SIZES.has(_0x261ca6)) {
    return _0x261ca6;
  } else {
    return "small";
  }
}
function getBaseThemeForPreset(_0x116100) {
  if (normalizeAppThemePreset(_0x116100) === "day") {
    return "light";
  } else {
    return "dark";
  }
}
function isLightCanvasPreset(_0x4c96c1) {
  return normalizeAppThemePreset(_0x4c96c1) !== "dusk";
}
function getCursorThemeForPreset(_0x4fdaca) {
  if (normalizeAppThemePreset(_0x4fdaca) === "day") {
    return "dark";
  } else {
    return "light";
  }
}
function getCursorFallbackPreset() {
  return normalizeAppThemePreset(localStorage.getItem(APP_THEME_PRESET_STORAGE_KEY));
}
function resolveCursorAssetRoot() {
  const _0x409688 = String(globalThis.document?.baseURI || "").trim();
  if (!_0x409688) {
    return CURSOR_ASSET_FALLBACK_ROOT;
  }
  try {
    return new URL(CURSOR_ASSET_PATH, _0x409688).href.replace(/\/$/, "");
  } catch {
    return CURSOR_ASSET_FALLBACK_ROOT;
  }
}
function applyCursorStyle({
  size: _0x42361f,
  preset: _0x2e1522
} = {}) {
  const cursorSize = normalizeCursorSize(_0x42361f || localStorage.getItem(CURSOR_SIZE_STORAGE_KEY));
  const cursorThemeForPreset = getCursorThemeForPreset(_0x2e1522 || getCursorFallbackPreset());
  const cursorAssetRoot = resolveCursorAssetRoot();
  const documentElement = document.documentElement;
  Object.entries(CURSOR_ROLE_MAP).forEach(([_0x2c8875, _0x19e639]) => {
    const _0x2c7c2e = cursorSize === "small" ? [cursorSize] : [cursorSize, "small"];
    const _0x2d13db = _0x2c7c2e.map(_0xc10045 => "url('" + cursorAssetRoot + "/" + cursorThemeForPreset + "/" + _0x19e639.file + "-" + _0xc10045 + ".cur')");
    if (_0x2c8875 === "--pointer-cursor") {
      documentElement.style.setProperty("--pointer-cursor-image", _0x2d13db[0]);
    }
    documentElement.style.setProperty(_0x2c8875, [_0x2d13db[0], ...(_0x2d13db[1] ? ["var(--viewport-edge-cursor, " + _0x2d13db[1] + ")"] : []), _0x19e639.fallback].join(", "));
  });
  Object.entries(CURSOR_ANIMATED_ROLE_MAP).forEach(([_0x45758e, _0x323eb9]) => {
    documentElement.style.setProperty(_0x45758e, "url('" + cursorAssetRoot + "/" + cursorThemeForPreset + "/" + _0x323eb9.file + "'), " + _0x323eb9.fallback);
  });
  initViewportCursor()?.preload(cursorSize === "small" ? [] : Object.keys(CURSOR_ROLE_MAP).map(_0x1db4f8 => documentElement.style.getPropertyValue(_0x1db4f8)));
}
function getUiStoreTheme(_0x401462) {
  try {
    const _0x1a4061 = _0x401462?.getStateRaw?.() || _0x401462?.getState?.() || {};
    return normalizeBaseAppTheme(_0x1a4061.theme);
  } catch {
    return "dark";
  }
}
function getSavedAppThemePreset(_0x3d7157) {
  const appThemePreset = normalizeAppThemePreset(localStorage.getItem(APP_THEME_PRESET_STORAGE_KEY));
  const uiStoreTheme = getUiStoreTheme(_0x3d7157);
  if (getBaseThemeForPreset(appThemePreset) === uiStoreTheme) {
    return appThemePreset;
  }
  if (uiStoreTheme === "light") {
    return "day";
  } else {
    return "dusk";
  }
}
function syncAppThemeButtons(_0x538c9e) {
  const appThemePreset = normalizeAppThemePreset(_0x538c9e);
  document.querySelectorAll(".cursor-size-btn[data-app-theme]").forEach(element_4d06d7 => {
    const _0xcf207c = element_4d06d7.dataset.appTheme === appThemePreset;
    element_4d06d7.classList.toggle("active", _0xcf207c);
    element_4d06d7.setAttribute("aria-pressed", String(_0xcf207c));
    element_4d06d7.classList.remove("is-disabled");
    element_4d06d7.setAttribute("aria-disabled", "false");
    element_4d06d7.title = "";
  });
}
function syncCanvasTheme(_0x66657b) {
  const elementById = document.getElementById("v2-wrap");
  const appThemePreset = normalizeAppThemePreset(_0x66657b);
  const isLightCanvasPreset2 = isLightCanvasPreset(_0x66657b);
  document.documentElement?.classList?.toggle("is-canvas-theme-light", isLightCanvasPreset2);
  if (!elementById) {
    return;
  }
  elementById.classList.toggle("theme-light", isLightCanvasPreset2);
  APP_THEME_PRESETS.forEach(_0x165cce => {
    elementById.classList.toggle("canvas-theme-" + _0x165cce, _0x165cce === appThemePreset);
  });
}
function normalizePromptActionSurface(_0x20311d) {
  if (PROMPT_ACTION_SURFACES.has(_0x20311d)) {
    return _0x20311d;
  } else {
    return "themed";
  }
}
function applyPromptActionSurface(_0x37f96b) {
  const promptActionSurface = normalizePromptActionSurface(_0x37f96b);
  localStorage.setItem("v2-prompt-action-surface", promptActionSurface);
  document.querySelectorAll(".cursor-size-btn[data-prompt-action-surface]").forEach(element_5619c1 => {
    element_5619c1.classList.toggle("active", element_5619c1.dataset.promptActionSurface === promptActionSurface);
    element_5619c1.setAttribute("aria-pressed", String(element_5619c1.dataset.promptActionSurface === promptActionSurface));
  });
  document.body?.classList.toggle("prompt-action-surface-themed", promptActionSurface === "themed");
  const elementById = document.getElementById("v2-wrap");
  if (!elementById) {
    return;
  }
  elementById.classList.toggle("prompt-action-surface-themed", promptActionSurface === "themed");
}
function getUiPrefs(_0x5c478d) {
  try {
    const _0x46939c = _0x5c478d?.getStateRaw?.() || _0x5c478d?.getState?.() || {};
    if (_0x46939c?.ui && typeof _0x46939c.ui === "object") {
      return _0x46939c.ui;
    } else {
      return {};
    }
  } catch {
    return {};
  }
}
function syncButtonPair(_0x1e918b, _0x7ea167, _0x19f5cf) {
  const _0x1819c3 = _0x19f5cf === true;
  document.getElementById(_0x1e918b)?.classList.toggle("active", _0x1819c3);
  document.getElementById(_0x7ea167)?.classList.toggle("active", !_0x1819c3);
  document.getElementById(_0x1e918b)?.setAttribute?.("aria-pressed", String(_0x1819c3));
  document.getElementById(_0x7ea167)?.setAttribute?.("aria-pressed", String(!_0x1819c3));
}
function applyCanvasToolbarPlacement(_0x2d7392) {
  const canvasToolbarPlacement = normalizeCanvasToolbarPlacement(_0x2d7392);
  const elementById = document.getElementById("v2-wrap");
  const _0x5de319 = document.querySelector?.(".sidebar-floating");
  elementById?.classList.toggle("canvas-toolbar-left", canvasToolbarPlacement === "left");
  elementById?.classList.toggle("canvas-toolbar-right", canvasToolbarPlacement === "right");
  elementById?.classList.toggle("canvas-toolbar-bottom", canvasToolbarPlacement === "bottom");
  _0x5de319?.setAttribute("data-tooltip-placement", canvasToolbarPlacement === "bottom" ? "top" : "right");
  const elementById2 = document.getElementById("btnCanvasToolbarPlacementLeft");
  const elementById3 = document.getElementById("btnCanvasToolbarPlacementRight");
  const elementById4 = document.getElementById("btnCanvasToolbarPlacementBottom");
  elementById2?.classList.toggle("active", canvasToolbarPlacement === "left");
  elementById3?.classList.toggle("active", canvasToolbarPlacement === "right");
  elementById4?.classList.toggle("active", canvasToolbarPlacement === "bottom");
  elementById2?.setAttribute("aria-pressed", String(canvasToolbarPlacement === "left"));
  elementById3?.setAttribute("aria-pressed", String(canvasToolbarPlacement === "right"));
  elementById4?.setAttribute("aria-pressed", String(canvasToolbarPlacement === "bottom"));
  if (typeof window?.dispatchEvent === "function" && typeof globalThis.CustomEvent === "function") {
    window.dispatchEvent(new CustomEvent(CANVAS_TOOLBAR_PLACEMENT_EVENT, {
      detail: {
        placement: canvasToolbarPlacement
      }
    }));
  }
  return canvasToolbarPlacement;
}
function setCanvasToolbarPlacementPref(_0x20b5cb, _0x40d15c) {
  const canvasToolbarPlacement = normalizeCanvasToolbarPlacement(_0x20b5cb);
  _0x40d15c?.setCanvasToolbarPlacement?.(canvasToolbarPlacement);
  applyCanvasToolbarPlacement(canvasToolbarPlacement);
  return canvasToolbarPlacement;
}
function initCanvasToolbarPlacement({
  uiStore: _0xdd8918
} = {}) {
  const elementById = document.getElementById("btnCanvasToolbarPlacementLeft");
  const elementById2 = document.getElementById("btnCanvasToolbarPlacementRight");
  const elementById3 = document.getElementById("btnCanvasToolbarPlacementBottom");
  if (!elementById && !elementById2 && !elementById3) {
    return;
  }
  const _0x30c29c = _0x32d23e => applyCanvasToolbarPlacement(_0x32d23e);
  _0x30c29c(getUiPrefs(_0xdd8918).canvasToolbarPlacement);
  elementById?.addEventListener("click", () => setCanvasToolbarPlacementPref("left", _0xdd8918));
  elementById2?.addEventListener("click", () => setCanvasToolbarPlacementPref("right", _0xdd8918));
  elementById3?.addEventListener("click", () => setCanvasToolbarPlacementPref("bottom", _0xdd8918));
  _0xdd8918?.subscribeSelector?.(_0x3d57c3 => normalizeCanvasToolbarPlacement(_0x3d57c3.ui?.canvasToolbarPlacement), _0x30c29c);
}
function syncAutoHidePinButton({
  buttonId: _0x468827,
  autoHideEnabled: _0x2df29a,
  pinKey: _0xfdf2f0,
  autoHideKey: _0x1695f4,
  tooltipAttribute: _0x263742,
  i18nTooltipAttribute: _0x49591a
}) {
  const elementById = document.getElementById(_0x468827);
  if (!elementById) {
    return;
  }
  const _0x40ebd4 = _0x2df29a !== true;
  const _0x4b9816 = _0x40ebd4 ? _0x1695f4 : _0xfdf2f0;
  const _0x51640d = t(_0x4b9816);
  elementById.classList.toggle("is-pinned", _0x40ebd4);
  elementById.setAttribute("aria-pressed", String(_0x40ebd4));
  elementById.setAttribute("aria-label", _0x51640d);
  elementById.setAttribute("data-i18n-aria-label", _0x4b9816);
  elementById.setAttribute(_0x263742, _0x51640d);
  elementById.setAttribute(_0x49591a, _0x4b9816);
}
function applyLeftSidebarAutoHidePref(_0x32cd8a) {
  const _0x23a4e1 = _0x32cd8a === true;
  const elementById = document.getElementById("v2-wrap");
  elementById?.classList.toggle("left-sidebar-auto-hide", _0x23a4e1);
  if (!_0x23a4e1) {
    document.body?.classList.remove(LEFT_SIDEBAR_KEYBOARD_FOCUS_CLASS);
    clearLeftSidebarRevealGuard();
  }
  syncButtonPair("btnLeftSidebarAutoHideOn", "btnLeftSidebarAutoHideOff", _0x23a4e1);
  syncAutoHidePinButton({
    buttonId: "btnLeftSidebarPin",
    autoHideEnabled: _0x23a4e1,
    pinKey: "sidebar.pin",
    autoHideKey: "sidebar.autoHide",
    tooltipAttribute: "data-tooltip-right",
    i18nTooltipAttribute: "data-i18n-tooltip-right"
  });
  return _0x23a4e1;
}
function clearLeftSidebarRevealGuard() {
  document.getElementById("v2-wrap")?.classList.remove(LEFT_SIDEBAR_REVEAL_GUARD_CLASS);
  if (leftSidebarRevealGuardTimer && typeof window?.clearTimeout === "function") {
    window.clearTimeout(leftSidebarRevealGuardTimer);
  }
  leftSidebarRevealGuardTimer = 0;
}
function startLeftSidebarRevealGuard() {
  const elementById = document.getElementById("v2-wrap");
  if (!elementById?.classList.contains("left-sidebar-auto-hide")) {
    return;
  }
  elementById.classList.add(LEFT_SIDEBAR_REVEAL_GUARD_CLASS);
  if (leftSidebarRevealGuardTimer && typeof window?.clearTimeout === "function") {
    window.clearTimeout(leftSidebarRevealGuardTimer);
  }
  const _0x1bacf5 = window.setTimeout?.(() => {
    elementById.classList.remove(LEFT_SIDEBAR_REVEAL_GUARD_CLASS);
    if (leftSidebarRevealGuardTimer === _0x1bacf5) {
      leftSidebarRevealGuardTimer = 0;
    }
  }, LEFT_SIDEBAR_REVEAL_GUARD_MS);
  leftSidebarRevealGuardTimer = _0x1bacf5 || 0;
}
function initLeftSidebarAutoHideFocusMode() {
  if (leftSidebarAutoHideFocusModeDocument === document) {
    return;
  }
  leftSidebarAutoHideFocusModeDocument = document;
  const _0x3dc97e = () => {
    document.body?.classList.remove(LEFT_SIDEBAR_KEYBOARD_FOCUS_CLASS);
  };
  document.addEventListener?.("keydown", _0x3f7c74 => {
    if (_0x3f7c74?.key !== "Tab") {
      return;
    }
    if (!document.getElementById("v2-wrap")?.classList.contains("left-sidebar-auto-hide")) {
      return;
    }
    document.body?.classList.add(LEFT_SIDEBAR_KEYBOARD_FOCUS_CLASS);
  }, true);
  document.addEventListener?.("pointerdown", _0x3dc97e, true);
  document.querySelector?.(".sidebar-floating")?.addEventListener?.("focusout", () => {
    window.setTimeout?.(() => {
      if (!document.querySelector?.(".sidebar-floating")?.matches?.(":focus-within")) {
        _0x3dc97e();
      }
    }, 0);
  });
  const _0x533156 = document.querySelector?.(".left-sidebar-hover-zone");
  _0x533156?.addEventListener?.("pointerenter", startLeftSidebarRevealGuard);
  _0x533156?.addEventListener?.("pointerdown", startLeftSidebarRevealGuard);
}
function applyBottomLeftBarAutoHidePref(_0x3ac7b1) {
  const _0x1c1b56 = _0x3ac7b1 === true;
  const elementById = document.getElementById("v2-wrap");
  elementById?.classList.toggle("bottom-left-bar-auto-hide", _0x1c1b56);
  syncButtonPair("btnBottomLeftBarAutoHideOn", "btnBottomLeftBarAutoHideOff", _0x1c1b56);
  syncAutoHidePinButton({
    buttonId: "btnBottomLeftBarPin",
    autoHideEnabled: _0x1c1b56,
    pinKey: "canvasControls.pinBar",
    autoHideKey: "canvasControls.autoHideBar",
    tooltipAttribute: "data-tooltip",
    i18nTooltipAttribute: "data-i18n-tooltip"
  });
  return _0x1c1b56;
}
function setLeftSidebarAutoHidePref(_0x17710d, _0x325162) {
  const _0x25727d = _0x17710d === true;
  if (typeof _0x325162?.setLeftSidebarAutoHideEnabled === "function") {
    _0x325162.setLeftSidebarAutoHideEnabled(_0x25727d);
  }
  applyLeftSidebarAutoHidePref(_0x25727d);
  return _0x25727d;
}
function setBottomLeftBarAutoHidePref(_0x17bce8, _0x438eba) {
  const _0x2c7f44 = _0x17bce8 === true;
  if (typeof _0x438eba?.setBottomLeftBarAutoHideEnabled === "function") {
    _0x438eba.setBottomLeftBarAutoHideEnabled(_0x2c7f44);
  }
  applyBottomLeftBarAutoHidePref(_0x2c7f44);
  return _0x2c7f44;
}
export function initApplicationTheme({
  uiStore: _0xef1696,
  getCanvasPresentationContext = null
} = {}) {
  let savedAppThemePreset = getSavedAppThemePreset(_0xef1696);
  const _0x31d6a7 = (_0x2a62b1 = savedAppThemePreset) => syncAppThemeButtons(_0x2a62b1);
  const _0x509556 = (_0x57b230 = savedAppThemePreset) => {
    savedAppThemePreset = normalizeAppThemePreset(_0x57b230);
    localStorage.setItem(APP_THEME_PRESET_STORAGE_KEY, savedAppThemePreset);
    _0x31d6a7(savedAppThemePreset);
    syncCanvasTheme(savedAppThemePreset);
    applyCursorStyle({
      preset: savedAppThemePreset
    });
  };
  const _0xc103e = _0x5053da => {
    const appThemePreset = normalizeAppThemePreset(_0x5053da);
    _0x509556(appThemePreset);
    const baseThemeForPreset = getBaseThemeForPreset(appThemePreset);
    if (typeof _0xef1696?.setTheme === "function" && baseThemeForPreset !== getUiStoreTheme(_0xef1696)) {
      _0xef1696.setTheme(baseThemeForPreset);
    }
  };
  _0x509556();
  document.querySelectorAll(".cursor-size-btn[data-app-theme]").forEach(element_5eeb82 => {
    element_5eeb82.addEventListener("click", _0x5a1755 => {
      const appThemePreset = normalizeAppThemePreset(element_5eeb82.dataset.appTheme);
      if (appThemePreset === savedAppThemePreset) {
        _0xc103e(appThemePreset);
        return;
      }
      runThemeRevealTransition(_0x5a1755, () => _0xc103e(appThemePreset), {
        getCanvasPresentationContext: getCanvasPresentationContext
      });
    });
  });
  if (typeof _0xef1696?.subscribeSelector === "function") {
    _0xef1696.subscribeSelector(_0x3d5470 => _0x3d5470.theme, _0x7d4648 => {
      const baseAppTheme = normalizeBaseAppTheme(_0x7d4648);
      if (getBaseThemeForPreset(savedAppThemePreset) !== baseAppTheme) {
        _0x509556(baseAppTheme === "light" ? "day" : "dusk");
        return;
      }
      _0x509556(savedAppThemePreset);
    });
  }
  window.addEventListener?.("aicanvas:runtime-info", () => _0x31d6a7());
}
export function applyGridDotsPref(_0x8096cd) {
  const elementById = document.getElementById("v2-wrap");
  if (!elementById) {
    return;
  }
  elementById.classList.toggle("has-grid-dots", !!_0x8096cd);
}
export function readGridDotsPref() {
  const item = localStorage.getItem("v2-grid-dots");
  if (item != null) {
    return item === "true" || item === "1";
  }
  localStorage.setItem("v2-grid-dots", "true");
  return true;
}
export function setGridDotsPref(_0x5ef873) {
  const _0x461295 = _0x5ef873 !== false;
  localStorage.setItem("v2-grid-dots", _0x461295 ? "true" : "false");
  applyGridDotsPref(_0x461295);
  const elementById = document.getElementById("btnToggleDots");
  const elementById2 = document.getElementById("btnGridDotsOn");
  const elementById3 = document.getElementById("btnGridDotsOff");
  if (elementById) {
    elementById.classList.toggle("active", _0x461295);
    elementById.setAttribute("aria-pressed", _0x461295 ? "true" : "false");
  }
  if (elementById2) {
    elementById2.classList.toggle("active", _0x461295);
  }
  if (elementById3) {
    elementById3.classList.toggle("active", !_0x461295);
  }
  elementById2?.setAttribute?.("aria-pressed", String(_0x461295));
  elementById3?.setAttribute?.("aria-pressed", String(!_0x461295));
  return _0x461295;
}
export function applyGridDotsPrefFromStorage() {
  setGridDotsPref(readGridDotsPref());
}
function initCursorSettings() {
  const _0x320349 = _0x1accb6 => {
    const cursorSize = normalizeCursorSize(_0x1accb6);
    localStorage.setItem(CURSOR_SIZE_STORAGE_KEY, cursorSize);
    document.querySelectorAll(".cursor-size-btn[data-size]").forEach(element_db4e45 => {
      element_db4e45.classList.toggle("active", element_db4e45.dataset.size === cursorSize);
      element_db4e45.setAttribute("aria-pressed", String(element_db4e45.dataset.size === cursorSize));
    });
    applyCursorStyle({
      size: cursorSize
    });
  };
  const item = localStorage.getItem(CURSOR_SIZE_STORAGE_KEY) || "small";
  _0x320349(item);
  document.querySelectorAll(".cursor-size-btn[data-size]").forEach(element_5e5863 => {
    element_5e5863.addEventListener("click", () => _0x320349(element_5e5863.dataset.size));
  });
}
function initPromptActionSurface() {
  const promptActionSurface = normalizePromptActionSurface(localStorage.getItem("v2-prompt-action-surface"));
  applyPromptActionSurface(promptActionSurface);
  document.querySelectorAll(".cursor-size-btn[data-prompt-action-surface]").forEach(element_31c6aa => {
    element_31c6aa.addEventListener("click", () => applyPromptActionSurface(element_31c6aa.dataset.promptActionSurface));
  });
}
function initAutoHideChromeSettings({
  uiStore: _0x152db5
} = {}) {
  const elementById = document.getElementById("btnLeftSidebarAutoHideOn");
  const elementById2 = document.getElementById("btnLeftSidebarAutoHideOff");
  const elementById3 = document.getElementById("btnBottomLeftBarAutoHideOn");
  const elementById4 = document.getElementById("btnBottomLeftBarAutoHideOff");
  const elementById5 = document.getElementById("btnLeftSidebarPin");
  const elementById6 = document.getElementById("btnBottomLeftBarPin");
  if (!elementById && !elementById2 && !elementById3 && !elementById4 && !elementById5 && !elementById6) {
    return;
  }
  initLeftSidebarAutoHideFocusMode();
  const uiPrefs = getUiPrefs(_0x152db5);
  let _0x1ea559 = uiPrefs.leftSidebarAutoHideEnabled === true;
  let _0x3d65f8 = uiPrefs.bottomLeftBarAutoHideEnabled === true;
  const _0x370d70 = _0x1efd5d => {
    _0x1ea559 = applyLeftSidebarAutoHidePref(_0x1efd5d);
  };
  const _0x47a7c1 = _0x33721f => {
    _0x3d65f8 = applyBottomLeftBarAutoHidePref(_0x33721f);
  };
  const _0x2f5b8b = _0x38bf37 => {
    _0x1ea559 = _0x38bf37 === true;
    setLeftSidebarAutoHidePref(_0x1ea559, _0x152db5);
  };
  const _0x91d864 = _0x4044c7 => {
    _0x3d65f8 = _0x4044c7 === true;
    setBottomLeftBarAutoHidePref(_0x3d65f8, _0x152db5);
  };
  const _0x2c123b = event_aeecac => {
    if (Number(event_aeecac?.detail) > 0) {
      event_aeecac.currentTarget?.blur?.();
    }
  };
  _0x370d70(_0x1ea559);
  _0x47a7c1(_0x3d65f8);
  elementById?.addEventListener("click", () => _0x2f5b8b(true));
  elementById2?.addEventListener("click", () => _0x2f5b8b(false));
  elementById3?.addEventListener("click", () => _0x91d864(true));
  elementById4?.addEventListener("click", () => _0x91d864(false));
  elementById5?.addEventListener("click", _0x195283 => {
    _0x2f5b8b(!_0x1ea559);
    _0x2c123b(_0x195283);
  });
  elementById6?.addEventListener("click", _0x17fb5b => {
    _0x91d864(!_0x3d65f8);
    _0x2c123b(_0x17fb5b);
  });
  if (typeof _0x152db5?.subscribeSelector === "function") {
    _0x152db5.subscribeSelector(_0x44b3ef => _0x44b3ef.ui?.leftSidebarAutoHideEnabled === true, _0x370d70);
    _0x152db5.subscribeSelector(_0x223117 => _0x223117.ui?.bottomLeftBarAutoHideEnabled === true, _0x47a7c1);
  }
}
function initGridDots() {
  const elementById = document.getElementById("btnGridDotsOn");
  const elementById2 = document.getElementById("btnGridDotsOff");
  const elementById3 = document.getElementById("gridDotsShortcutLabel");
  if (!elementById || !elementById2) {
    return;
  }
  const _0x48b5b9 = () => {
    if (!elementById3) {
      return;
    }
    elementById3.textContent = getShortcutLabelByAction("grid-dots", ".");
  };
  setGridDotsPref(readGridDotsPref());
  _0x48b5b9();
  elementById.addEventListener("click", () => setGridDotsPref(true));
  elementById2.addEventListener("click", () => setGridDotsPref(false));
  window.addEventListener("shortcuts-updated", _0x48b5b9);
}
function initFontSize() {
  const _0x34a8d2 = _0x3b4cd9 => {
    if (!FONT_SIZE_MAP[_0x3b4cd9]) {
      _0x3b4cd9 = "small";
    }
    localStorage.setItem("v2-input-font-size", _0x3b4cd9);
    document.querySelectorAll(".cursor-size-btn[data-fontsize]").forEach(element_25e3e1 => {
      element_25e3e1.classList.toggle("active", element_25e3e1.dataset.fontsize === _0x3b4cd9);
      element_25e3e1.setAttribute("aria-pressed", String(element_25e3e1.dataset.fontsize === _0x3b4cd9));
    });
    document.documentElement.style.setProperty("--prompt-font-size", FONT_SIZE_MAP[_0x3b4cd9]);
  };
  const item = localStorage.getItem("v2-input-font-size") || "small";
  _0x34a8d2(item);
  document.querySelectorAll(".cursor-size-btn[data-fontsize]").forEach(element_3d810a => {
    element_3d810a.addEventListener("click", () => _0x34a8d2(element_3d810a.dataset.fontsize));
  });
}
export function initAppearanceSettings(_0x56f87e = {}) {
  initApplicationTheme({
    uiStore: _0x56f87e.uiStore,
    getCanvasPresentationContext: _0x56f87e.getCanvasPresentationContext
  });
  initCursorSettings();
  initPromptActionSurface();
  initCanvasToolbarPlacement({
    uiStore: _0x56f87e.uiStore
  });
  initAutoHideChromeSettings({
    uiStore: _0x56f87e.uiStore
  });
  initGridDots();
  initFontSize();
}
