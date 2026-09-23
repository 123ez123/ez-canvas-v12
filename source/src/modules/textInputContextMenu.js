import { t } from "../i18n/index.js";
import { insertPlainTextAtSelection } from "../utils/editableText.js";
import { showContextMenu } from "./interaction/contextMenuPresenter.js";
const MENU_SELECTOR = ".v2-text-input-context-menu";
export const TEXT_CONTEXT_MENU_TARGET_SELECTOR = "input, textarea, [contenteditable]:not([contenteditable='false'])";
let activeTextInputContextMenuSession = null;
const TEXT_INPUT_TYPES = new Set(["", "text", "search", "url", "tel", "email", "password"]);
function getWindow() {
  return globalThis.window || null;
}
function getDocument() {
  return globalThis.document || null;
}
function textInputContextMenuText(_0x399177, _0x82ab7 = {}) {
  return t("textInputContextMenu." + _0x399177, _0x82ab7);
}
function isInputElement(_0x17de90) {
  return String(_0x17de90?.tagName || "").toUpperCase() === "INPUT";
}
function isTextAreaElement(_0x1f828e) {
  return String(_0x1f828e?.tagName || "").toUpperCase() === "TEXTAREA";
}
function isContentEditableElement(_0x3b1769) {
  if (_0x3b1769?.isContentEditable === true) {
    return true;
  }
  const _0x3345b8 = _0x3b1769?.getAttribute?.("contenteditable");
  if (_0x3345b8 !== null && _0x3345b8 !== undefined) {
    return String(_0x3345b8).toLowerCase() !== "false";
  }
  const _0x49e2f9 = String(_0x3b1769?.contentEditable || "").toLowerCase();
  return _0x49e2f9 === "true" || _0x49e2f9 === "plaintext-only";
}
function isWritableTextInput(_0x1929b0) {
  if (!isInputElement(_0x1929b0)) {
    return false;
  }
  const _0x534d28 = String(_0x1929b0.type || "").toLowerCase();
  return TEXT_INPUT_TYPES.has(_0x534d28) && !_0x1929b0.disabled && !_0x1929b0.readOnly;
}
function isWritableTextArea(_0x40314c) {
  return isTextAreaElement(_0x40314c) && !_0x40314c.disabled && !_0x40314c.readOnly;
}
function isSupportedTextInput(_0x31f330) {
  if (!isInputElement(_0x31f330) || _0x31f330.disabled) {
    return false;
  }
  return TEXT_INPUT_TYPES.has(String(_0x31f330.type || "").toLowerCase());
}
function isSupportedTextArea(_0xed55f0) {
  return isTextAreaElement(_0xed55f0) && !_0xed55f0.disabled;
}
function getTextContextMenuTarget(element_5850df) {
  if (!element_5850df) {
    return null;
  }
  const _0x596914 = element_5850df.closest?.(TEXT_CONTEXT_MENU_TARGET_SELECTOR) || element_5850df;
  if (isSupportedTextInput(_0x596914) || isSupportedTextArea(_0x596914) || isContentEditableElement(_0x596914)) {
    return _0x596914;
  }
  return null;
}
function isSensitiveTextTarget(_0x15c52d) {
  if (String(_0x15c52d?.type || "").toLowerCase() === "password") {
    return true;
  }
  const _0x449089 = [_0x15c52d?.id, _0x15c52d?.name, _0x15c52d?.autocomplete, _0x15c52d?.getAttribute?.("aria-label"), _0x15c52d?.getAttribute?.("title"), _0x15c52d?.getAttribute?.("placeholder"), _0x15c52d?.dataset?.sensitive].filter(Boolean).join(" ");
  return /(?:api[\s_-]*key|secret|access[\s_-]*token|password|密码|密钥|令牌)/iu.test(_0x449089);
}
export function getEditableTextTarget(element_424b4f) {
  if (!element_424b4f) {
    return null;
  }
  const _0x29f859 = element_424b4f.closest?.(TEXT_CONTEXT_MENU_TARGET_SELECTOR) || element_424b4f;
  if (isWritableTextInput(_0x29f859) || isWritableTextArea(_0x29f859) || isContentEditableElement(_0x29f859)) {
    return _0x29f859;
  }
  return null;
}
export function isEditableTextTargetInGroupedNode(_0x33bce5, _0x4b5ef9 = {}) {
  const editableTextTarget = getEditableTextTarget(_0x33bce5);
  if (!editableTextTarget) {
    return false;
  }
  const _0x441bca = editableTextTarget.closest?.(".v2-node");
  const _0x18dcaa = String(_0x441bca?.dataset?.nodeId || _0x441bca?.id || "").trim();
  if (!_0x18dcaa) {
    return false;
  }
  const _0x38a505 = _0x4b5ef9?.[_0x18dcaa];
  const _0x199b76 = String(_0x38a505?.parentId || "").trim();
  if (!_0x199b76) {
    return false;
  }
  return _0x4b5ef9?.[_0x199b76]?.type === "group";
}
function closeTextInputContextMenu() {
  activeTextInputContextMenuSession?.close?.();
  activeTextInputContextMenuSession = null;
  getDocument()?.querySelectorAll?.(MENU_SELECTOR)?.forEach(_0x191a27 => _0x191a27.remove());
}
function dispatchInputEvent(_0x19a7f3) {
  const defaultView = _0x19a7f3?.ownerDocument?.defaultView || getWindow();
  const InputEvent = defaultView?.InputEvent || defaultView?.Event || globalThis.Event;
  if (typeof InputEvent !== "function" || typeof _0x19a7f3?.dispatchEvent !== "function") {
    return;
  }
  _0x19a7f3.dispatchEvent(new InputEvent("input", {
    bubbles: true
  }));
}
function clampSelection(_0x2a3ea4, _0x43e697) {
  const _0x5cf8fe = Number(_0x2a3ea4);
  if (!Number.isFinite(_0x5cf8fe)) {
    return _0x43e697;
  }
  return Math.max(0, Math.min(_0x43e697, _0x5cf8fe));
}
function setFieldSelection(_0x1d0f93, _0x57eca8, _0x5ae384) {
  if (typeof _0x1d0f93?.setSelectionRange !== "function") {
    return;
  }
  try {
    _0x1d0f93.setSelectionRange(_0x57eca8, _0x5ae384);
  } catch {}
}
export function captureEditableSelection(_0x362e90) {
  if (isSupportedTextInput(_0x362e90) || isSupportedTextArea(_0x362e90)) {
    const _0x43cb55 = String(_0x362e90.value || "").length;
    return {
      kind: "field",
      start: clampSelection(_0x362e90.selectionStart, _0x43cb55),
      end: clampSelection(_0x362e90.selectionEnd, _0x43cb55)
    };
  }
  const defaultView = _0x362e90?.ownerDocument?.defaultView || getWindow();
  const _0x39e4b1 = defaultView?.getSelection?.();
  if (!_0x39e4b1 || _0x39e4b1.rangeCount === 0) {
    return null;
  }
  const rangeAt = _0x39e4b1.getRangeAt(0);
  const commonAncestorContainer = rangeAt.commonAncestorContainer;
  if (!_0x362e90.contains?.(commonAncestorContainer)) {
    return null;
  }
  return {
    kind: "contenteditable",
    range: rangeAt.cloneRange()
  };
}
function getSelectedText(_0x366b86, _0xc6282a) {
  if (_0xc6282a?.kind === "field") {
    return String(_0x366b86?.value || "").slice(_0xc6282a.start, _0xc6282a.end);
  }
  if (_0xc6282a?.kind === "contenteditable") {
    return String(_0xc6282a.range?.toString?.() || "");
  }
  return "";
}
function getTargetText(_0x156464) {
  if (isSupportedTextInput(_0x156464) || isSupportedTextArea(_0x156464)) {
    return String(_0x156464?.value || "");
  }
  return String(_0x156464?.textContent || "");
}
function deleteEditableSelection(_0x4cbebf, _0x9a7367) {
  const editableTextTarget = getEditableTextTarget(_0x4cbebf);
  if (!editableTextTarget || !_0x9a7367) {
    return false;
  }
  if (_0x9a7367.kind === "field") {
    const _0x2948a5 = String(editableTextTarget.value || "");
    const _0x38e7d1 = clampSelection(_0x9a7367.start, _0x2948a5.length);
    const _0x5c6d17 = clampSelection(_0x9a7367.end, _0x2948a5.length);
    if (_0x38e7d1 === _0x5c6d17) {
      return false;
    }
    return insertTextIntoField(editableTextTarget, "", {
      kind: "field",
      start: _0x38e7d1,
      end: _0x5c6d17
    });
  }
  if (_0x9a7367.kind !== "contenteditable" || !_0x9a7367.range) {
    return false;
  }
  restoreEditableSelection(editableTextTarget, _0x9a7367);
  _0x9a7367.range.deleteContents?.();
  dispatchInputEvent(editableTextTarget);
  return true;
}
function selectAllEditableText(element_d9f001) {
  if (isSupportedTextInput(element_d9f001) || isSupportedTextArea(element_d9f001)) {
    element_d9f001.focus?.({
      preventScroll: true
    });
    setFieldSelection(element_d9f001, 0, String(element_d9f001.value || "").length);
    return true;
  }
  if (!isContentEditableElement(element_d9f001)) {
    return false;
  }
  const ownerDocument = element_d9f001.ownerDocument || getDocument();
  const _0x44a080 = ownerDocument?.defaultView?.getSelection?.() || getWindow()?.getSelection?.();
  const _0x4eff9a = ownerDocument?.createRange?.();
  if (!_0x44a080 || !_0x4eff9a) {
    return false;
  }
  element_d9f001.focus?.({
    preventScroll: true
  });
  _0x4eff9a.selectNodeContents(element_d9f001);
  _0x44a080.removeAllRanges();
  _0x44a080.addRange(_0x4eff9a);
  return true;
}
async function writeClipboardText(_0xf2bec4) {
  const writeText = globalThis.navigator?.clipboard?.writeText;
  if (typeof writeText !== "function") {
    return false;
  }
  try {
    await writeText.call(globalThis.navigator.clipboard, _0xf2bec4);
    return true;
  } catch (error_3f217b) {
    getWindow()?.showToast?.(textInputContextMenuText("clipboardWriteFailed"), "error");
    return false;
  }
}
async function copyEditableSelection(_0x3aa78e, _0x56dddb) {
  const selectedText = getSelectedText(_0x3aa78e, _0x56dddb);
  if (!selectedText) {
    return false;
  }
  restoreEditableSelection(_0x3aa78e, _0x56dddb);
  return writeClipboardText(selectedText);
}
async function cutEditableSelection(_0x190056, _0x348154) {
  if (!(await copyEditableSelection(_0x190056, _0x348154))) {
    return false;
  }
  return deleteEditableSelection(_0x190056, _0x348154);
}
function undoEditableChange(_0x2ae971, _0x455d1d) {
  const ownerDocument = _0x2ae971?.ownerDocument || getDocument();
  if (ownerDocument?.queryCommandSupported?.("undo") !== true) {
    return false;
  }
  restoreEditableSelection(_0x2ae971, _0x455d1d);
  try {
    return ownerDocument.execCommand?.("undo") === true;
  } catch (error_5a114c) {
    return false;
  }
}
function restoreEditableSelection(element_39007e, _0x558401) {
  if (!_0x558401) {
    return;
  }
  if (_0x558401.kind === "field") {
    element_39007e.focus?.({
      preventScroll: true
    });
    setFieldSelection(element_39007e, _0x558401.start, _0x558401.end);
    return;
  }
  if (_0x558401.kind !== "contenteditable" || !_0x558401.range) {
    return;
  }
  element_39007e.focus?.({
    preventScroll: true
  });
  const defaultView = element_39007e?.ownerDocument?.defaultView || getWindow();
  const _0x4c14d7 = defaultView?.getSelection?.();
  if (!_0x4c14d7) {
    return;
  }
  _0x4c14d7.removeAllRanges();
  _0x4c14d7.addRange(_0x558401.range);
}
function insertTextIntoField(element_171adb, _0x99d3ae, _0x7a839c) {
  const _0x3544d0 = String(element_171adb.value || "");
  const _0x3b54e2 = clampSelection(_0x7a839c?.start ?? element_171adb.selectionStart, _0x3544d0.length);
  const _0x2948ef = clampSelection(_0x7a839c?.end ?? element_171adb.selectionEnd, _0x3544d0.length);
  element_171adb.focus?.({
    preventScroll: true
  });
  if (typeof element_171adb.setRangeText === "function") {
    try {
      element_171adb.setRangeText(_0x99d3ae, _0x3b54e2, _0x2948ef, "end");
    } catch (error_288bfc) {
      element_171adb.value = _0x3544d0.slice(0, _0x3b54e2) + _0x99d3ae + _0x3544d0.slice(_0x2948ef);
      const _0x26dfc8 = _0x3b54e2 + _0x99d3ae.length;
      setFieldSelection(element_171adb, _0x26dfc8, _0x26dfc8);
    }
  } else {
    element_171adb.value = _0x3544d0.slice(0, _0x3b54e2) + _0x99d3ae + _0x3544d0.slice(_0x2948ef);
    const _0x47de35 = _0x3b54e2 + _0x99d3ae.length;
    setFieldSelection(element_171adb, _0x47de35, _0x47de35);
  }
  dispatchInputEvent(element_171adb);
  return true;
}
function insertTextIntoContentEditable(element_1fe0f1, _0xca8543, _0x3af75e) {
  const ownerDocument = element_1fe0f1?.ownerDocument || getDocument();
  element_1fe0f1.focus?.({
    preventScroll: true
  });
  restoreEditableSelection(element_1fe0f1, _0x3af75e);
  const defaultView = ownerDocument?.defaultView;
  if (defaultView?.ClipboardEvent && defaultView?.DataTransfer) {
    const dataTransfer = new defaultView.DataTransfer();
    dataTransfer.setData("text/plain", _0xca8543);
    const clipboardEvent = new defaultView.ClipboardEvent("paste", {
      bubbles: true,
      cancelable: true,
      clipboardData: dataTransfer
    });
    element_1fe0f1.dispatchEvent(clipboardEvent);
    if (clipboardEvent.defaultPrevented) {
      return true;
    }
  }
  if (insertPlainTextAtSelection(_0xca8543, {
    documentObject: ownerDocument
  })) {
    return true;
  }
  const defaultView2 = ownerDocument?.defaultView || getWindow();
  const _0x363a8c = defaultView2?.getSelection?.();
  if (_0x363a8c && _0x363a8c.rangeCount > 0) {
    const rangeAt = _0x363a8c.getRangeAt(0);
    rangeAt.deleteContents();
    const textNode = ownerDocument.createTextNode(String(_0xca8543 || ""));
    rangeAt.insertNode(textNode);
    rangeAt.setStartAfter(textNode);
    rangeAt.collapse(true);
    _0x363a8c.removeAllRanges();
    _0x363a8c.addRange(rangeAt);
  } else if (typeof element_1fe0f1.appendChild === "function" && ownerDocument?.createTextNode) {
    element_1fe0f1.appendChild(ownerDocument.createTextNode(String(_0xca8543 || "")));
  } else {
    element_1fe0f1.textContent = "" + (element_1fe0f1.textContent || "") + _0xca8543;
  }
  dispatchInputEvent(element_1fe0f1);
  return true;
}
export function insertPlainTextIntoEditable(_0x5d7e57, _0x416633, _0x2c930e = null) {
  const editableTextTarget = getEditableTextTarget(_0x5d7e57);
  if (!editableTextTarget || typeof _0x416633 !== "string") {
    return false;
  }
  if (isWritableTextInput(editableTextTarget) || isWritableTextArea(editableTextTarget)) {
    return insertTextIntoField(editableTextTarget, _0x416633, _0x2c930e);
  }
  if (isContentEditableElement(editableTextTarget)) {
    return insertTextIntoContentEditable(editableTextTarget, _0x416633, _0x2c930e);
  }
  return false;
}
async function readClipboardText() {
  const readText = globalThis.navigator?.clipboard?.readText;
  if (typeof readText !== "function") {
    return null;
  }
  return readText.call(globalThis.navigator.clipboard);
}
export async function pasteTextIntoEditableFromClipboard(_0x2489da, _0x372be1) {
  let _0x26e888 = null;
  try {
    _0x26e888 = await readClipboardText();
  } catch (error_110bb1) {
    getWindow()?.showToast?.(textInputContextMenuText("clipboardReadFailed"), "error");
    return false;
  }
  if (typeof _0x26e888 !== "string") {
    getWindow()?.showToast?.(textInputContextMenuText("clipboardUnsupported"), "error");
    return false;
  }
  if (!_0x26e888) {
    getWindow()?.showToast?.(textInputContextMenuText("clipboardEmpty"), "warn");
    return false;
  }
  return insertPlainTextIntoEditable(_0x2489da, _0x26e888, _0x372be1);
}
export function showTextInputContextMenu({
  target: _0x31b522,
  screenX: _0x44974c,
  screenY: _0x65a856,
  snapshot: _0x39bad3
}) {
  const document = getDocument();
  if (!document?.createElement) {
    return null;
  }
  const textContextMenuTarget = getTextContextMenuTarget(_0x31b522);
  if (!textContextMenuTarget) {
    return null;
  }
  const _0x4596ef = _0x39bad3 === undefined ? captureEditableSelection(_0x31b522) : _0x39bad3;
  closeTextInputContextMenu();
  const _0xc417bd = !!getEditableTextTarget(textContextMenuTarget);
  const isSensitiveTextTarget2 = isSensitiveTextTarget(textContextMenuTarget);
  const _0x690d0d = typeof globalThis.navigator?.clipboard?.writeText === "function";
  const selectedText = getSelectedText(textContextMenuTarget, _0x4596ef);
  const _0x51d0aa = [];
  if (_0xc417bd && document.queryCommandSupported?.("undo") === true) {
    _0x51d0aa.push({
      label: textInputContextMenuText("undo"),
      icon: "undo",
      kbd: "Ctrl Z",
      shortcutActionId: "undo",
      action: () => undoEditableChange(textContextMenuTarget, _0x4596ef)
    });
  }
  if (selectedText && !isSensitiveTextTarget2 && _0x690d0d) {
    if (_0xc417bd) {
      _0x51d0aa.push({
        label: textInputContextMenuText("cut"),
        icon: "cut",
        kbd: "Ctrl X",
        shortcutActionId: "cut",
        action: () => void cutEditableSelection(textContextMenuTarget, _0x4596ef)
      });
    }
    _0x51d0aa.push({
      label: textInputContextMenuText("copy"),
      icon: "copy",
      kbd: "Ctrl C",
      shortcutActionId: "copy",
      action: () => void copyEditableSelection(textContextMenuTarget, _0x4596ef)
    });
  }
  if (_0xc417bd) {
    _0x51d0aa.push({
      label: textInputContextMenuText("pasteText"),
      icon: "paste",
      kbd: "Ctrl V",
      shortcutActionId: "paste",
      action: () => {
        restoreEditableSelection(textContextMenuTarget, _0x4596ef);
        pasteTextIntoEditableFromClipboard(textContextMenuTarget, _0x4596ef);
      }
    });
    if (selectedText) {
      _0x51d0aa.push({
        label: textInputContextMenuText("delete"),
        icon: "delete",
        shortcutActionId: "delete",
        action: () => deleteEditableSelection(textContextMenuTarget, _0x4596ef)
      });
    }
  }
  if (getTargetText(textContextMenuTarget)) {
    if (_0x51d0aa.length > 0) {
      _0x51d0aa.push("sep");
    }
    _0x51d0aa.push({
      label: textInputContextMenuText("selectAll"),
      icon: "select-all",
      kbd: "Ctrl A",
      shortcutActionId: "select-all",
      action: () => selectAllEditableText(textContextMenuTarget)
    });
  }
  if (_0x51d0aa.length === 0) {
    return null;
  }
  activeTextInputContextMenuSession = showContextMenu(_0x44974c, _0x65a856, _0x51d0aa, {
    className: "v2-canvas-ctx-menu v2-text-input-context-menu",
    ensureItemIcons: true,
    ownerElement: textContextMenuTarget,
    ownerRoot: textContextMenuTarget.parentElement || textContextMenuTarget,
    autoFocus: false
  });
  return activeTextInputContextMenuSession;
}
export function initTextInputContextMenu(element_4be070 = getDocument()) {
  if (!element_4be070?.addEventListener) {
    return () => {};
  }
  const _0x2af742 = event => {
    if (event.defaultPrevented) {
      return;
    }
    const textContextMenuTarget = getTextContextMenuTarget(event.target);
    if (!textContextMenuTarget) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const _0x32c6b8 = captureEditableSelection(textContextMenuTarget);
    textContextMenuTarget.focus?.({
      preventScroll: true
    });
    showTextInputContextMenu({
      target: textContextMenuTarget,
      screenX: event.clientX || 0,
      screenY: event.clientY || 0,
      snapshot: _0x32c6b8
    });
  };
  element_4be070.addEventListener("contextmenu", _0x2af742);
  return () => {
    element_4be070.removeEventListener("contextmenu", _0x2af742);
    closeTextInputContextMenu();
  };
}
