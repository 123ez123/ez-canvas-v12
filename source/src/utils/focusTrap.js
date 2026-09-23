export const FOCUSABLE_SELECTOR = ["a[href]", "area[href]", "button:not([disabled])", "input:not([disabled]):not([type='hidden'])", "select:not([disabled])", "textarea:not([disabled])", "[contenteditable='true']", "[tabindex]:not([tabindex='-1'])"].join(",");
function isFocusable(element_3f9520) {
  if (!isVisible(element_3f9520)) {
    return false;
  }
  if (!element_3f9520 || element_3f9520.disabled === true || element_3f9520.hidden === true) {
    return false;
  }
  if (element_3f9520.inert === true || element_3f9520.getAttribute?.("aria-hidden") === "true") {
    return false;
  }
  if (element_3f9520.closest?.("[hidden], [aria-hidden='true'], [inert]")) {
    return false;
  }
  if (Number.isFinite(Number(element_3f9520.tabIndex)) && Number(element_3f9520.tabIndex) < 0) {
    return false;
  }
  return typeof element_3f9520.focus === "function";
}
function focusProgrammatically(element_99472d) {
  if (!isVisible(element_99472d)) {
    return false;
  }
  if (!element_99472d || element_99472d.disabled === true || element_99472d.hidden === true) {
    return false;
  }
  if (element_99472d.inert === true || element_99472d.getAttribute?.("aria-hidden") === "true") {
    return false;
  }
  if (element_99472d.closest?.("[hidden], [aria-hidden='true'], [inert]")) {
    return false;
  }
  if (typeof element_99472d.focus !== "function") {
    return false;
  }
  element_99472d.focus({
    preventScroll: true
  });
  return true;
}
function isVisible(_0x3a5bcd) {
  if (_0x3a5bcd?.getClientRects && _0x3a5bcd.getClientRects().length === 0) {
    return false;
  }
  const _0x48aac3 = _0x3a5bcd?.ownerDocument?.defaultView?.getComputedStyle?.(_0x3a5bcd);
  return _0x48aac3?.visibility !== "hidden" && _0x48aac3?.visibility !== "collapse";
}
export function listFocusableElements(_0x593c34) {
  return [...(_0x593c34?.querySelectorAll?.(FOCUSABLE_SELECTOR) || [])].filter(isFocusable);
}
export function focusFirstElement(_0x44fe36, {
  preferredSelector = ""
} = {}) {
  const _0x5400dd = preferredSelector ? _0x44fe36?.querySelector?.(preferredSelector) : null;
  const _0x4f8a24 = isFocusable(_0x5400dd) ? _0x5400dd : listFocusableElements(_0x44fe36)[0] || _0x44fe36;
  return focusProgrammatically(_0x4f8a24);
}
export function trapTabKey(event, _0x91a978, _0x2bb1a7 = globalThis.document) {
  if (event?.key !== "Tab" || !_0x91a978) {
    return false;
  }
  const _0x46433f = listFocusableElements(_0x91a978);
  const activeElement = _0x2bb1a7?.activeElement || null;
  const _0x2c4e04 = _0x91a978.contains?.(activeElement) === true;
  let _0x37dcda = null;
  if (_0x46433f.length === 0) {
    _0x37dcda = _0x91a978;
  } else if (!_0x2c4e04 || activeElement === _0x91a978) {
    _0x37dcda = event.shiftKey ? _0x46433f.at(-1) : _0x46433f[0];
  } else if (event.shiftKey && activeElement === _0x46433f[0]) {
    _0x37dcda = _0x46433f.at(-1);
  } else if (!event.shiftKey && activeElement === _0x46433f.at(-1)) {
    _0x37dcda = _0x46433f[0];
  }
  if (!_0x37dcda || !focusProgrammatically(_0x37dcda)) {
    return false;
  }
  event.preventDefault?.();
  event.stopPropagation?.();
  return true;
}
export function restoreFocus(element_1c7379, _0x197ee9 = globalThis.document) {
  if (!isFocusable(element_1c7379) || element_1c7379.isConnected === false) {
    return false;
  }
  const documentElement = _0x197ee9?.documentElement;
  if (documentElement?.contains && !documentElement.contains(element_1c7379)) {
    return false;
  }
  element_1c7379.focus({
    preventScroll: true
  });
  return true;
}
