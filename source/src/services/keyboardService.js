import AppStoreDefault from "../core/stores/appStore.js";
import { hasActiveModalInteraction } from "./modalInteractionScope.js";
import { getShortcuts, handleShortcutKeydown, isRecording, resolveShortcutActionForEvent } from "../modules/shortcuts.js";
import { buildJumpShortcutBinding, normalizeCommentNoteJumpShortcut, parseJumpShortcutFromKeydown } from "../modules/commentNoteJumpShortcut.js";
import { hasActiveReadonlyTextSelection } from "../components/aigenText/readonlyTextSelection.js";
import { toggleDevMode } from "../modules/devEntry.js";
import { getSelectedSyncPlayableVideoCount } from "../modules/videoSyncPlayback.js";
import { isCanvasPanShortcutHeld, releaseCanvasPanShortcut, setCanvasPanShortcutHeld } from "./canvasPanShortcutState.js";
let _listeners = [];
let _settingsShortcutRoot = null;
const ALIGN_HOLD_TRIGGER_MS = 220;
let _alignHoldTimer = null;
let _alignHoldActive = false;
let _alignHoldKey = "";
const MODIFIER_ALIAS_MAP = Object.freeze({
  CTRL: "Ctrl",
  CONTROL: "Ctrl",
  CMD: "Ctrl",
  COMMAND: "Ctrl",
  META: "Ctrl",
  SHIFT: "Shift",
  ALT: "Alt",
  OPTION: "Alt"
});
const NAMED_KEY_ALIAS_MAP = Object.freeze({
  SPACE: "Space",
  ESC: "Escape",
  ESCAPE: "Escape",
  ENTER: "Enter",
  TAB: "Tab",
  DELETE: "Delete",
  BACKSPACE: "Backspace"
});
const INTERACTION_MODIFIER_SHORTCUTS = new Set(["cut-edge", "duplicate-with-edges", "multi-select"]);
const ACTIVE_WHITEBOARD_EDITOR_SELECTOR = ".whiteboard-node-component.is-whiteboard-editing";
function normalizeShortcutKeyPart(_0x26e566) {
  const _0xf658da = String(_0x26e566 ?? "").trim();
  if (!_0xf658da) {
    return "";
  }
  if (_0xf658da === " ") {
    return "Space";
  }
  const _0x43ea2d = _0xf658da.toUpperCase();
  if (MODIFIER_ALIAS_MAP[_0x43ea2d]) {
    return MODIFIER_ALIAS_MAP[_0x43ea2d];
  }
  if (NAMED_KEY_ALIAS_MAP[_0x43ea2d]) {
    return NAMED_KEY_ALIAS_MAP[_0x43ea2d];
  }
  if (_0xf658da.length === 1) {
    return _0xf658da.toUpperCase();
  }
  return _0xf658da[0].toUpperCase() + _0xf658da.slice(1).toLowerCase();
}
function getPanShortcutParts() {
  const _0x115ab2 = getShortcuts?.() || {};
  const _0x45b05c = _0x115ab2?.["pan-canvas"]?.keys;
  const _0xe567f7 = Array.isArray(_0x45b05c) && _0x45b05c.length > 0 ? _0x45b05c : ["Space"];
  return new Set(_0xe567f7.map(_0x65a5cc => normalizeShortcutKeyPart(_0x65a5cc)).filter(Boolean));
}
function shouldReleasePanShortcut(_0x506966) {
  if (!isCanvasPanShortcutHeld()) {
    return false;
  }
  const _0xa6a484 = _0x506966?.key === " " || _0x506966?.code === "Space" ? "Space" : _0x506966?.key;
  const shortcutKeyPart = normalizeShortcutKeyPart(_0xa6a484);
  if (!shortcutKeyPart) {
    return false;
  }
  return getPanShortcutParts().has(shortcutKeyPart);
}
function isAudioClipModeActive() {
  const elementById = document.getElementById("v2-wrap");
  return !!elementById?.classList.contains("is-audio-clip-mode");
}
function isEscFeatureModeActive(_0x1e099d) {
  return !!_0x1e099d?.matting?.active || !!_0x1e099d?.annotate?.active || isAudioClipModeActive();
}
function isCommentNoteShortcutRecording() {
  return window.__commentNoteShortcutRecording === true;
}
function dispatchShortcutAction(_0x48a644) {
  window.dispatchEvent(new CustomEvent("shortcut-action", {
    detail: _0x48a644
  }));
}
function isRepeatSuppressedShortcut(_0x29c630) {
  const _0x1cd0e4 = String(_0x29c630 || "");
  return _0x1cd0e4 === "upload-file" || _0x1cd0e4 === "open-settings" || _0x1cd0e4 === "panorama-scene-camera-create" || _0x1cd0e4.startsWith("panorama-scene-camera-");
}
function isInteractionModifierShortcut(_0x52d289) {
  return INTERACTION_MODIFIER_SHORTCUTS.has(String(_0x52d289 || ""));
}
function resolveCommentNoteJumpActionId(_0x30646b, _0x1597db) {
  if (!_0x30646b || _0x1597db?.repeat) {
    return null;
  }
  const jumpShortcutBinding = buildJumpShortcutBinding(parseJumpShortcutFromKeydown(_0x1597db));
  if (!jumpShortcutBinding) {
    return null;
  }
  const nodes = _0x30646b.nodes || {};
  for (const [_0x306aca, _0x33be33] of Object.entries(nodes)) {
    if (!_0x33be33 || _0x33be33.type !== "comment-note") {
      continue;
    }
    const commentNoteJumpShortcut = normalizeCommentNoteJumpShortcut(_0x33be33.jumpShortcut);
    const jumpShortcutBinding2 = buildJumpShortcutBinding(commentNoteJumpShortcut.keys);
    if (!jumpShortcutBinding2 || jumpShortcutBinding2 !== jumpShortcutBinding) {
      continue;
    }
    return "comment-note-jump::" + _0x306aca;
  }
  return null;
}
function _clearAlignHoldState() {
  if (_alignHoldTimer) {
    clearTimeout(_alignHoldTimer);
    _alignHoldTimer = null;
  }
  _alignHoldActive = false;
  _alignHoldKey = "";
}
function isEditingText() {
  const activeElement = document.activeElement;
  const tagName = activeElement?.tagName;
  return tagName === "INPUT" || tagName === "TEXTAREA" || activeElement?.contentEditable === "true" || activeElement?.isContentEditable === true;
}
function handleSettingsKeyDown(event_47e193) {
  if (event_47e193.isComposing || event_47e193.repeat || isRecording() || isCommentNoteShortcutRecording() || isEditingText()) {
    return;
  }
  if (resolveShortcutActionForEvent(event_47e193, ["open-settings"]) !== "open-settings") {
    return;
  }
  event_47e193.preventDefault();
  event_47e193.stopPropagation();
  dispatchShortcutAction("open-settings");
}
function isPlainCopyShortcut(_0x489d4e) {
  return (_0x489d4e?.ctrlKey || _0x489d4e?.metaKey) && !_0x489d4e?.shiftKey && !_0x489d4e?.altKey && (String(_0x489d4e?.key || "").toLowerCase() === "c" || _0x489d4e?.code === "KeyC");
}
function isActiveWhiteboardEditorTarget(_0x143ad0) {
  const target = _0x143ad0?.target || document.activeElement;
  return Boolean(target?.closest?.(ACTIVE_WHITEBOARD_EDITOR_SELECTOR));
}
function isDevModeToggleShortcut(_0x15717d) {
  if (window.LOCAL_DEV_BUILD !== true || _0x15717d?.repeat || _0x15717d?.ctrlKey || _0x15717d?.metaKey || _0x15717d?.altKey) {
    return false;
  }
  return _0x15717d?.code === "Backslash" || _0x15717d?.key === "\\" || _0x15717d?.key === "|" || _0x15717d?.key === "、";
}
function hasExpandedMediaClipNode(_0x4138d6) {
  const nodes = _0x4138d6?.nodes || {};
  return Object.values(nodes).some(_0x449136 => _0x449136?.type === "media-clip" && _0x449136?.mediaClip?.expanded === true);
}
function buildShortcutContext(_0x32747a, {
  audioClipModeActive = false
} = {}) {
  const _0x25a844 = Array.isArray(_0x32747a?.selectedNodeIds) ? _0x32747a.selectedNodeIds : [];
  const _0x2ada13 = _0x25a844.length === 1 ? _0x32747a?.nodes?.[_0x25a844[0]]?.type || "" : "";
  const _0x3fd0c3 = _0x25a844.length === 1 ? _0x32747a?.nodes?.[_0x25a844[0]] || null : null;
  const _0x4182a2 = _0x2ada13 === "panorama-360" ? _0x3fd0c3?.panorama360Node || null : _0x3fd0c3?.sceneNode || null;
  return {
    mattingActive: _0x32747a?.matting?.active,
    annotateActive: _0x32747a?.annotate?.active,
    videoKeyingActive: _0x32747a?.videoKeying?.active,
    featureModeActive: !!_0x32747a?.matting?.active || !!_0x32747a?.annotate?.active || !!_0x32747a?.videoClip?.active || !!_0x32747a?.videoKeying?.active || audioClipModeActive,
    alignFeatureEnabled: _0x32747a?.ui?.alignFeatureEnabled !== false,
    selectedNodeType: _0x2ada13,
    selectedSyncPlayableVideoCount: getSelectedSyncPlayableVideoCount(_0x32747a?.nodes || {}, _0x25a844),
    mediaClipExpandedEditing: hasExpandedMediaClipNode(_0x32747a),
    panoramaSceneEditing: (_0x2ada13 === "panorama-scene" || _0x2ada13 === "panorama-360") && _0x4182a2?.ui?.isEditing === true,
    panoramaSceneFlyMode: _0x2ada13 === "panorama-scene" && _0x4182a2?.ui?.isEditing === true && _0x4182a2?.ui?.navigationMode === "fly"
  };
}
function isPanoramaSceneNavigationKey(_0x5ae4dc, _0x582a57) {
  if (!_0x582a57?.panoramaSceneEditing || _0x5ae4dc?.ctrlKey || _0x5ae4dc?.metaKey || _0x5ae4dc?.altKey) {
    return false;
  }
  if (_0x5ae4dc?.code === "KeyF") {
    return true;
  }
  return _0x582a57.panoramaSceneFlyMode === true && ["KeyW", "KeyA", "KeyS", "KeyD", "KeyQ", "KeyE"].includes(_0x5ae4dc?.code);
}
function handleKeyDown(event) {
  if (hasActiveModalInteraction()) {
    return;
  }
  if (isRecording()) {
    return;
  }
  if (isCommentNoteShortcutRecording()) {
    return;
  }
  if (event.target?.closest?.(".v2-canvas-ctx-menu") || globalThis.document?.querySelector?.(".v2-canvas-ctx-menu, .v2-material-context-menu, .panorama-scene-object-menu.is-visible")) {
    return;
  }
  if (isDevModeToggleShortcut(event) && !isEditingText() && !isActiveWhiteboardEditorTarget(event)) {
    event.preventDefault();
    toggleDevMode();
    return;
  }
  if (document.body?.classList?.contains?.("storyboard-3d-editor-open")) {
    return;
  }
  const stateRaw = AppStoreDefault.getStateRaw();
  if (event.code === "Escape" && isEscFeatureModeActive(stateRaw)) {
    event.preventDefault();
    event.stopImmediatePropagation();
    dispatchShortcutAction("escape-all");
    return;
  }
  if (isEditingText()) {
    if (event.code === "Escape") {
      const {
        pickConnectMode: pickConnectMode
      } = AppStoreDefault.getStateRaw();
      if (pickConnectMode && pickConnectMode.active) {
        AppStoreDefault.setPickConnectMode({
          active: false
        });
        event.preventDefault();
        event.stopPropagation();
      }
    }
    return;
  }
  if (isActiveWhiteboardEditorTarget(event)) {
    return;
  }
  if (isPlainCopyShortcut(event) && hasActiveReadonlyTextSelection(document)) {
    return;
  }
  const isAudioClipModeActive2 = isAudioClipModeActive();
  if (isAudioClipModeActive2) {
    return;
  }
  if ((event.key === " " || event.code === "Space") && !event.ctrlKey && !event.metaKey && !event.altKey && !event.shiftKey && event.target?.closest?.("button")) {
    return;
  }
  if (stateRaw.videoKeying?.active || stateRaw.videoClip?.active) {
    if (event.code === "Escape") {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    return;
  }
  if (stateRaw.annotate?.active && !event.ctrlKey && !event.metaKey && !event.altKey && String(event.key || "").toUpperCase() === "T") {
    event.preventDefault();
    event.stopPropagation();
    window.dispatchEvent(new CustomEvent("shortcut-action", {
      detail: "editor-tool-text"
    }));
    return;
  }
  if (event.code === "Escape") {
    const {
      pickConnectMode: pickConnectMode
    } = AppStoreDefault.getStateRaw();
    if (pickConnectMode && pickConnectMode.active) {
      AppStoreDefault.setPickConnectMode({
        active: false
      });
      event.preventDefault();
      event.stopPropagation();
      return;
    }
  }
  if (event.key === "Control") {
    const elementById = document.getElementById("pick-connect-overlay");
    if (elementById && elementById.style.display !== "none") {
      elementById.style.cursor = "var(--connect-cursor)";
    }
  }
  const stateRaw2 = AppStoreDefault.getStateRaw();
  const shortcutContext = buildShortcutContext(stateRaw2, {
    audioClipModeActive: isAudioClipModeActive2
  });
  if (isPanoramaSceneNavigationKey(event, shortcutContext)) {
    event.preventDefault();
    return;
  }
  const _0x5385c9 = handleShortcutKeydown(event, shortcutContext);
  if (event.repeat && isRepeatSuppressedShortcut(_0x5385c9)) {
    event.preventDefault();
    return;
  }
  if (_0x5385c9 === "pan-canvas") {
    event.preventDefault();
    if (!event.repeat) {
      setCanvasPanShortcutHeld(true);
    }
    return;
  }
  if (_0x5385c9 === "align-feature") {
    const _0x22099a = String(stateRaw2.ui?.alignFeatureTriggerMode || "click");
    const _0x233caa = _0x22099a === "hold" || _0x22099a === "click" || _0x22099a === "off" ? _0x22099a : "click";
    if (_0x233caa === "off" || shortcutContext.alignFeatureEnabled === false) {
      return;
    }
    event.preventDefault();
    if (_0x233caa === "click") {
      dispatchShortcutAction("align-feature-toggle");
      return;
    }
    if (event.repeat) {
      return;
    }
    _clearAlignHoldState();
    _alignHoldKey = (event.code || "") + "|" + (event.key || "");
    _alignHoldTimer = setTimeout(() => {
      _alignHoldTimer = null;
      _alignHoldActive = true;
      dispatchShortcutAction("align-feature-hold-start");
    }, ALIGN_HOLD_TRIGGER_MS);
    return;
  }
  if (isInteractionModifierShortcut(_0x5385c9)) {
    return;
  }
  if (_0x5385c9) {
    event.preventDefault();
    window.dispatchEvent(new CustomEvent("shortcut-action", {
      detail: _0x5385c9
    }));
    return;
  }
  if (!shortcutContext.featureModeActive) {
    const commentNoteJumpActionId = resolveCommentNoteJumpActionId(stateRaw2, event);
    if (commentNoteJumpActionId) {
      event.preventDefault();
      dispatchShortcutAction(commentNoteJumpActionId);
      return;
    }
  }
  const _0x178d97 = event.key === "Delete" || event.key === "Del" || event.key === "Backspace" || event.code === "Delete" || event.code === "Backspace";
  if (!shortcutContext.featureModeActive && _0x178d97) {
    event.preventDefault();
    event.stopPropagation();
    event.stopImmediatePropagation();
  }
}
function handleKeyUp(_0x58c572) {
  if (_alignHoldKey) {
    const _0x9557aa = (_0x58c572.code || "") + "|" + (_0x58c572.key || "");
    const _0x576bc6 = _0x9557aa === _alignHoldKey || _0x58c572.code === "Tab" || String(_0x58c572.key || "").toLowerCase() === "tab";
    if (_0x576bc6) {
      const _0x441f63 = _alignHoldActive;
      _clearAlignHoldState();
      if (_0x441f63) {
        dispatchShortcutAction("align-feature-hold-end");
      }
    }
  }
  if (shouldReleasePanShortcut(_0x58c572)) {
    releaseCanvasPanShortcut();
  }
  if (_0x58c572.key === "Control") {
    const elementById = document.getElementById("pick-connect-overlay");
    if (elementById && elementById.style.display !== "none") {
      elementById.style.cursor = "";
    }
  }
}
export function isSpaceHeld() {
  return isCanvasPanShortcutHeld();
}
function handleWindowBlur() {
  _clearAlignHoldState();
  releaseCanvasPanShortcut();
}
export function addShortcutListener(_0x5a855d) {
  _listeners.push(_0x5a855d);
  const _0x27edb6 = _0x5d106e => _0x5a855d(_0x5d106e.detail);
  window.addEventListener("shortcut-action", _0x27edb6);
  return () => {
    const _0xc1aa1a = _listeners.indexOf(_0x5a855d);
    if (_0xc1aa1a > -1) {
      _listeners.splice(_0xc1aa1a, 1);
    }
    window.removeEventListener("shortcut-action", _0x27edb6);
  };
}
export function initKeyboardService() {
  window.addEventListener("keydown", handleKeyDown, true);
  window.addEventListener("keyup", handleKeyUp, true);
  window.addEventListener("blur", handleWindowBlur);
  _settingsShortcutRoot = document.querySelector?.("#settingsOverlay .settings-modal");
  _settingsShortcutRoot?.addEventListener("keydown", handleSettingsKeyDown);
  releaseCanvasPanShortcut();
}
export function destroyKeyboardService() {
  window.removeEventListener("keydown", handleKeyDown, true);
  window.removeEventListener("keyup", handleKeyUp, true);
  window.removeEventListener("blur", handleWindowBlur);
  _settingsShortcutRoot?.removeEventListener("keydown", handleSettingsKeyDown);
  _settingsShortcutRoot = null;
  _clearAlignHoldState();
  releaseCanvasPanShortcut();
}
