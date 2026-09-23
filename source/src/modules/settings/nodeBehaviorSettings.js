import AppStoreDefault from "../../core/stores/appStore.js";
import { closeSlashMenu } from "../slashMenu.js";
const COMMENT_NOTE_JUMP_FOCUS_X_STORAGE_KEY = "v2-comment-note-jump-focus-x";
const COMMENT_NOTE_JUMP_FOCUS_Y_STORAGE_KEY = "v2-comment-note-jump-focus-y";
const DEFAULT_COMMENT_NOTE_JUMP_FOCUS_X_PERCENT = 50;
const DEFAULT_COMMENT_NOTE_JUMP_FOCUS_Y_PERCENT = 20;
function getRuntimeRoot() {
  if (typeof window !== "undefined") {
    return window;
  }
  return globalThis;
}
function getRuntimeStorage() {
  const runtimeRoot = getRuntimeRoot();
  try {
    if (runtimeRoot?.localStorage) {
      return runtimeRoot.localStorage;
    }
  } catch {}
  try {
    if (typeof localStorage !== "undefined" && localStorage) {
      return localStorage;
    }
  } catch {}
  return null;
}
function normalizePercent(_0x1fe6f9, _0x583538) {
  if (_0x1fe6f9 === null || _0x1fe6f9 === undefined || _0x1fe6f9 === "") {
    return _0x583538;
  }
  const _0xe1c1d1 = Number(_0x1fe6f9);
  if (!Number.isFinite(_0xe1c1d1)) {
    return _0x583538;
  }
  return Math.max(0, Math.min(100, Math.round(_0xe1c1d1)));
}
function readPercentPref(_0x4603ba, _0x2fff54) {
  let _0x14312a = null;
  try {
    _0x14312a = getRuntimeStorage()?.getItem(_0x4603ba) ?? null;
  } catch {}
  return normalizePercent(_0x14312a, _0x2fff54);
}
function writePercentPref(_0x1b339e, _0x35b44d, _0x32e239) {
  const percent = normalizePercent(_0x35b44d, _0x32e239);
  try {
    getRuntimeStorage()?.setItem(_0x1b339e, String(percent));
  } catch {}
  return percent;
}
export function readCommentNoteJumpFocusPref() {
  return {
    viewportAlignX: readPercentPref(COMMENT_NOTE_JUMP_FOCUS_X_STORAGE_KEY, DEFAULT_COMMENT_NOTE_JUMP_FOCUS_X_PERCENT) / 100,
    viewportAlignY: readPercentPref(COMMENT_NOTE_JUMP_FOCUS_Y_STORAGE_KEY, DEFAULT_COMMENT_NOTE_JUMP_FOCUS_Y_PERCENT) / 100
  };
}
export function applyImageVideoNodeResizePref(_0x11966f) {
  if (typeof document === "undefined") {
    return;
  }
  const elementById = document.getElementById("v2-wrap");
  if (!elementById) {
    return;
  }
  elementById.classList.toggle("v2-media-node-resize-enabled", _0x11966f === true);
}
function syncButtonPair(_0x10bc8f, _0x4751a0, _0x52860) {
  if (typeof document === "undefined") {
    return;
  }
  const _0x17e260 = _0x52860 === true;
  document.getElementById(_0x10bc8f)?.classList.toggle("active", _0x17e260);
  document.getElementById(_0x4751a0)?.classList.toggle("active", !_0x17e260);
  document.getElementById(_0x10bc8f)?.setAttribute?.("aria-pressed", String(_0x17e260));
  document.getElementById(_0x4751a0)?.setAttribute?.("aria-pressed", String(!_0x17e260));
}
function normalizePromptEnterBehavior(_0x447551) {
  if (_0x447551 === "newline") {
    return "newline";
  } else {
    return "submit";
  }
}
function syncPromptEnterBehaviorButtons(_0x5373bb) {
  if (typeof document === "undefined") {
    return;
  }
  const promptEnterBehavior = normalizePromptEnterBehavior(_0x5373bb);
  document.querySelectorAll("#promptEnterBehaviorGroup .cursor-size-btn").forEach(element_482fb7 => {
    element_482fb7.classList.toggle("active", element_482fb7.dataset.promptEnterBehavior === promptEnterBehavior);
    element_482fb7.setAttribute?.("aria-pressed", String(element_482fb7.dataset.promptEnterBehavior === promptEnterBehavior));
  });
}
function syncNodeAvoidOverlapButtons(_0x4cd6e9) {
  if (typeof document === "undefined") {
    return;
  }
  const _0x2e65a3 = _0x4cd6e9 !== false;
  document.querySelectorAll("#nodeAvoidOverlapGroup .cursor-size-btn").forEach(element_2f4c0f => {
    const _0x144cd7 = element_2f4c0f.dataset.avoid === "on";
    element_2f4c0f.classList.toggle("active", _0x144cd7 === _0x2e65a3);
    element_2f4c0f.setAttribute?.("aria-pressed", String(_0x144cd7 === _0x2e65a3));
  });
}
export function setSelectionMediaPropertiesPref(_0x19c1dd, _0x4b81b2 = AppStoreDefault) {
  const _0x2b429d = _0x19c1dd !== false;
  _0x4b81b2.setShowSelectionMediaProperties(_0x2b429d);
  syncButtonPair("btnSelectionMediaPropertiesOn", "btnSelectionMediaPropertiesOff", _0x2b429d);
  return _0x2b429d;
}
export function setImageVideoNodeResizePref(_0x1bdbd2, _0x44fc74 = AppStoreDefault) {
  const _0x3646af = _0x1bdbd2 === true;
  _0x44fc74.setImageVideoNodeResizeEnabled(_0x3646af);
  applyImageVideoNodeResizePref(_0x3646af);
  syncButtonPair("btnMediaNodeResizeOn", "btnMediaNodeResizeOff", _0x3646af);
  return _0x3646af;
}
export function setTitleFollowsCanvasZoomPref(_0x1a2ad3, _0x21f80e = AppStoreDefault) {
  const _0xffa076 = _0x1a2ad3 === true;
  _0x21f80e.setTitleFollowsCanvasZoom(_0xffa076);
  syncButtonPair("btnTitleFollowsZoomOn", "btnTitleFollowsZoomOff", _0xffa076);
  return _0xffa076;
}
export function setPromptBoxResizePref(_0x258b2d, _0x3795dd = AppStoreDefault) {
  const _0xb5bc9e = _0x258b2d !== false;
  _0x3795dd.setPromptBoxResizeEnabled(_0xb5bc9e);
  syncButtonPair("btnPromptBoxResizeOn", "btnPromptBoxResizeOff", _0xb5bc9e);
  return _0xb5bc9e;
}
export function setPromptEnterBehaviorPref(_0x5ba016, _0x1c5255 = AppStoreDefault) {
  const promptEnterBehavior = normalizePromptEnterBehavior(_0x5ba016);
  _0x1c5255.setPromptEnterBehavior(promptEnterBehavior);
  syncPromptEnterBehaviorButtons(promptEnterBehavior);
  return promptEnterBehavior;
}
export function applyPromptAttachmentButtonHiddenPref(_0x3deea1) {
  if (typeof document === "undefined") {
    return;
  }
  const elementById = document.getElementById("v2-wrap");
  if (!elementById) {
    return;
  }
  elementById.classList.toggle("prompt-attachment-button-hidden", _0x3deea1 === true);
}
export function setPromptAttachmentButtonHiddenPref(_0x1dc771, _0x44e61e = AppStoreDefault) {
  const _0x47d771 = _0x1dc771 === true;
  _0x44e61e.setPromptAttachmentButtonHidden(_0x47d771);
  applyPromptAttachmentButtonHiddenPref(_0x47d771);
  syncButtonPair("btnPromptAttachmentButtonHiddenYes", "btnPromptAttachmentButtonHiddenNo", _0x47d771);
  if (_0x47d771 && _0x44e61e.getState?.()?.pickConnectMode?.active) {
    _0x44e61e.setPickConnectMode?.({
      active: false
    });
  }
  return _0x47d771;
}
export function applyPromptPresetButtonHiddenPref(_0x349484) {
  if (typeof document === "undefined") {
    return;
  }
  const elementById = document.getElementById("v2-wrap");
  if (!elementById) {
    return;
  }
  elementById.classList.toggle("prompt-preset-button-hidden", _0x349484 === true);
}
export function setPromptPresetButtonHiddenPref(_0x43e854, _0x249f50 = AppStoreDefault) {
  const _0x119588 = _0x43e854 === true;
  _0x249f50.setPromptPresetButtonHidden(_0x119588);
  applyPromptPresetButtonHiddenPref(_0x119588);
  syncButtonPair("btnPromptPresetButtonHiddenYes", "btnPromptPresetButtonHiddenNo", _0x119588);
  if (_0x119588 && document.getElementById("v2-slash-menu")?.classList.contains("open")) {
    closeSlashMenu();
  }
  return _0x119588;
}
export function setVideoAudioDefaultEnabledPref(_0x513b1b, _0x4716ba = AppStoreDefault) {
  const _0x580cde = _0x513b1b === true;
  _0x4716ba.setVideoAudioDefaultEnabled(_0x580cde);
  syncButtonPair("btnVideoAudioDefaultEnabledOn", "btnVideoAudioDefaultEnabledOff", _0x580cde);
  return _0x580cde;
}
export function setNodeAvoidOverlapPref(_0x1222f4) {
  const _0x358780 = _0x1222f4 !== false;
  const _0x4bec7f = typeof window !== "undefined" ? window : globalThis;
  _0x4bec7f.v2NodeAvoidOverlap = _0x358780;
  try {
    _0x4bec7f?.localStorage?.setItem("v2-node-avoid-overlap", _0x358780 ? "1" : "0");
  } catch {}
  syncNodeAvoidOverlapButtons(_0x358780);
  return _0x358780;
}
function initSelectionMediaProperties() {
  const elementById = document.getElementById("btnSelectionMediaPropertiesOn");
  const elementById2 = document.getElementById("btnSelectionMediaPropertiesOff");
  if (!elementById || !elementById2) {
    return;
  }
  const state = AppStoreDefault.getState();
  const _0x531c1b = state?.ui?.showSelectionMediaProperties !== false;
  setSelectionMediaPropertiesPref(_0x531c1b);
  elementById.addEventListener("click", () => setSelectionMediaPropertiesPref(true));
  elementById2.addEventListener("click", () => setSelectionMediaPropertiesPref(false));
}
function initImageVideoNodeResize() {
  const elementById = document.getElementById("btnMediaNodeResizeOn");
  const elementById2 = document.getElementById("btnMediaNodeResizeOff");
  if (!elementById || !elementById2) {
    return;
  }
  const state = AppStoreDefault.getState();
  const _0x126702 = state?.ui?.imageVideoNodeResizeEnabled === true;
  setImageVideoNodeResizePref(_0x126702);
  elementById.addEventListener("click", () => setImageVideoNodeResizePref(true));
  elementById2.addEventListener("click", () => setImageVideoNodeResizePref(false));
}
function initTitleFollowsCanvasZoom() {
  const elementById = document.getElementById("btnTitleFollowsZoomOn");
  const elementById2 = document.getElementById("btnTitleFollowsZoomOff");
  if (!elementById || !elementById2) {
    return;
  }
  const state = AppStoreDefault.getState();
  const _0x32a2b9 = state?.ui?.titleFollowsCanvasZoom === true;
  setTitleFollowsCanvasZoomPref(_0x32a2b9);
  elementById.addEventListener("click", () => setTitleFollowsCanvasZoomPref(true));
  elementById2.addEventListener("click", () => setTitleFollowsCanvasZoomPref(false));
}
function initPromptBoxResize() {
  const elementById = document.getElementById("btnPromptBoxResizeOn");
  const elementById2 = document.getElementById("btnPromptBoxResizeOff");
  if (!elementById || !elementById2) {
    return;
  }
  const state = AppStoreDefault.getState();
  const _0x489031 = state?.ui?.promptBoxResizeEnabled !== false;
  setPromptBoxResizePref(_0x489031);
  elementById.addEventListener("click", () => setPromptBoxResizePref(true));
  elementById2.addEventListener("click", () => setPromptBoxResizePref(false));
}
function initPromptEnterBehavior() {
  const elementById = document.getElementById("promptEnterBehaviorGroup");
  if (!elementById) {
    return;
  }
  const state = AppStoreDefault.getState();
  const promptEnterBehavior = normalizePromptEnterBehavior(state?.ui?.promptEnterBehavior);
  setPromptEnterBehaviorPref(promptEnterBehavior);
  document.querySelectorAll("#promptEnterBehaviorGroup .cursor-size-btn").forEach(element_28c071 => {
    element_28c071.addEventListener("click", () => setPromptEnterBehaviorPref(element_28c071.dataset.promptEnterBehavior));
  });
}
function initPromptAttachmentButtonHidden() {
  const elementById = document.getElementById("btnPromptAttachmentButtonHiddenNo");
  const elementById2 = document.getElementById("btnPromptAttachmentButtonHiddenYes");
  if (!elementById || !elementById2) {
    return;
  }
  const state = AppStoreDefault.getState();
  const _0x1acb95 = state?.ui?.promptAttachmentButtonHidden === true;
  setPromptAttachmentButtonHiddenPref(_0x1acb95);
  elementById.addEventListener("click", () => setPromptAttachmentButtonHiddenPref(false));
  elementById2.addEventListener("click", () => setPromptAttachmentButtonHiddenPref(true));
}
function initPromptPresetButtonHidden() {
  const elementById = document.getElementById("btnPromptPresetButtonHiddenNo");
  const elementById2 = document.getElementById("btnPromptPresetButtonHiddenYes");
  if (!elementById || !elementById2) {
    return;
  }
  const _0x5b8342 = AppStoreDefault.getState()?.ui?.promptPresetButtonHidden === true;
  setPromptPresetButtonHiddenPref(_0x5b8342);
  elementById.addEventListener("click", () => setPromptPresetButtonHiddenPref(false));
  elementById2.addEventListener("click", () => setPromptPresetButtonHiddenPref(true));
}
function initVideoAudioDefaultEnabled() {
  const elementById = document.getElementById("btnVideoAudioDefaultEnabledOn");
  const elementById2 = document.getElementById("btnVideoAudioDefaultEnabledOff");
  if (!elementById || !elementById2) {
    return;
  }
  const state = AppStoreDefault.getState();
  const _0xbdf100 = state?.ui?.videoAudioDefaultEnabled === true;
  setVideoAudioDefaultEnabledPref(_0xbdf100);
  elementById.addEventListener("click", () => setVideoAudioDefaultEnabledPref(true));
  elementById2.addEventListener("click", () => setVideoAudioDefaultEnabledPref(false));
}
function initCommentNoteJumpFocus() {
  const _0x4a6909 = ({
    sliderId: _0xd27c0,
    valueId: _0x3d467d,
    storageKey: _0x1f6ee4,
    fallback: _0x2b4eb8
  }) => {
    const elementById = document.getElementById(_0xd27c0);
    const elementById2 = document.getElementById(_0x3d467d);
    if (!elementById) {
      return;
    }
    const _0x4e14a6 = _0x576ce1 => {
      const percent = normalizePercent(_0x576ce1, _0x2b4eb8);
      elementById.value = String(percent);
      if (elementById2) {
        elementById2.textContent = percent + "%";
      }
      return percent;
    };
    _0x4e14a6(readPercentPref(_0x1f6ee4, _0x2b4eb8));
    elementById.addEventListener("input", _0x2145a5 => {
      _0x4e14a6(_0x2145a5.target?.value);
    });
    elementById.addEventListener("change", _0x131227 => {
      _0x4e14a6(writePercentPref(_0x1f6ee4, _0x131227.target?.value, _0x2b4eb8));
    });
  };
  _0x4a6909({
    sliderId: "commentNoteJumpFocusXSlider",
    valueId: "commentNoteJumpFocusXValue",
    storageKey: COMMENT_NOTE_JUMP_FOCUS_X_STORAGE_KEY,
    fallback: DEFAULT_COMMENT_NOTE_JUMP_FOCUS_X_PERCENT
  });
  _0x4a6909({
    sliderId: "commentNoteJumpFocusYSlider",
    valueId: "commentNoteJumpFocusYValue",
    storageKey: COMMENT_NOTE_JUMP_FOCUS_Y_STORAGE_KEY,
    fallback: DEFAULT_COMMENT_NOTE_JUMP_FOCUS_Y_PERCENT
  });
}
function initNodeSpacing() {
  const elementById = document.getElementById("nodeSpacingSlider");
  const elementById2 = document.getElementById("nodeSpacingValue");
  let int = parseInt(localStorage.getItem("v2-node-spacing"), 10);
  if (isNaN(int)) {
    int = 120;
  }
  window.v2NodeSpacing = int;
  if (elementById) {
    elementById.value = int;
    if (elementById2) {
      elementById2.textContent = int;
    }
  }
  elementById?.addEventListener("input", _0x598256 => {
    const int2 = parseInt(_0x598256.target.value, 10);
    if (elementById2) {
      elementById2.textContent = int2;
    }
  });
  elementById?.addEventListener("change", _0x1d844d => {
    const int2 = parseInt(_0x1d844d.target.value, 10);
    window.v2NodeSpacing = int2;
    localStorage.setItem("v2-node-spacing", int2);
  });
}
function initNodeDirection() {
  const item = localStorage.getItem("v2-node-direction") || "right";
  window.v2NodeDirection = item;
  const _0x2b6a68 = document.querySelectorAll("#nodeDirectionGroup .cursor-size-btn");
  _0x2b6a68.forEach(element_44c1c7 => {
    element_44c1c7.classList.toggle("active", element_44c1c7.dataset.dir === item);
    element_44c1c7.addEventListener("click", () => {
      _0x2b6a68.forEach(element_4798ef => element_4798ef.classList.remove("active"));
      element_44c1c7.classList.add("active");
      window.v2NodeDirection = element_44c1c7.dataset.dir;
      localStorage.setItem("v2-node-direction", element_44c1c7.dataset.dir);
    });
  });
}
function initNodeAvoidOverlap() {
  const item = localStorage.getItem("v2-node-avoid-overlap");
  let _0x47610f = true;
  if (item == null) {
    localStorage.setItem("v2-node-avoid-overlap", "1");
  } else {
    _0x47610f = item === "1" || item === "true";
  }
  setNodeAvoidOverlapPref(_0x47610f);
  const _0x326cf4 = document.querySelectorAll("#nodeAvoidOverlapGroup .cursor-size-btn");
  _0x326cf4.forEach(element_41a5e4 => {
    element_41a5e4.addEventListener("click", () => {
      setNodeAvoidOverlapPref(element_41a5e4.dataset.avoid === "on");
    });
  });
}
export function initNodeBehaviorSettings() {
  initSelectionMediaProperties();
  initImageVideoNodeResize();
  initTitleFollowsCanvasZoom();
  initPromptBoxResize();
  initPromptEnterBehavior();
  initPromptAttachmentButtonHidden();
  initPromptPresetButtonHidden();
  initVideoAudioDefaultEnabled();
  initCommentNoteJumpFocus();
  initNodeSpacing();
  initNodeDirection();
  initNodeAvoidOverlap();
}
