import { focusFirstElement, restoreFocus, trapTabKey } from "../utils/focusTrap.js";
const scopes = [];
export function hasActiveModalInteraction() {
  return scopes.some(({
    root: _0x41fad0
  }) => _0x41fad0.isConnected !== false);
}
export function beginModalInteraction({
  root: element_252e4f,
  onClose: _0x2fc2bf,
  onSuspend: _0x3c76c2,
  returnFocus: _0x34939f,
  preferredSelector = ""
}) {
  if (!element_252e4f) {
    return () => {};
  }
  const ownerDocument = element_252e4f.ownerDocument || globalThis.document;
  const defaultView = ownerDocument?.defaultView || globalThis.window;
  const _0x784e71 = {
    root: element_252e4f,
    onSuspend: _0x3c76c2
  };
  const activeElement = _0x34939f || ownerDocument?.activeElement;
  const _0x385b88 = () => scopes.at(-1) === _0x784e71;
  const _0x514a3b = _0x214ec5 => {
    if (!_0x385b88()) {
      return;
    }
    trapTabKey(_0x214ec5, element_252e4f, ownerDocument);
  };
  const _0x42d9d9 = _0x49e324 => {
    if (_0x385b88() && !element_252e4f.contains?.(_0x49e324.target)) {
      focusFirstElement(element_252e4f, {
        preferredSelector: preferredSelector
      });
    }
  };
  const _0x507191 = event => {
    if (!_0x385b88()) {
      return;
    }
    if (event.type === "keydown" && event.key === "Escape" && !event.isComposing && !event.defaultPrevented) {
      event.preventDefault();
      _0x2fc2bf?.();
    }
    event.stopPropagation();
  };
  scopes.at(-1)?.onSuspend?.();
  scopes.push(_0x784e71);
  defaultView?.addEventListener?.("keydown", _0x514a3b, true);
  ownerDocument?.addEventListener?.("focusin", _0x42d9d9);
  element_252e4f.addEventListener?.("keydown", _0x507191);
  element_252e4f.addEventListener?.("keyup", _0x507191);
  focusFirstElement(element_252e4f, {
    preferredSelector: preferredSelector
  });
  let _0x2391bf = false;
  return ({
    restoreFocus: _0x39e83f = true
  } = {}) => {
    if (_0x2391bf) {
      return;
    }
    _0x2391bf = true;
    const _0xc0352e = _0x385b88();
    scopes.splice(scopes.indexOf(_0x784e71), 1);
    defaultView?.removeEventListener?.("keydown", _0x514a3b, true);
    ownerDocument?.removeEventListener?.("focusin", _0x42d9d9);
    element_252e4f.removeEventListener?.("keydown", _0x507191);
    element_252e4f.removeEventListener?.("keyup", _0x507191);
    if (_0xc0352e && _0x39e83f) {
      restoreFocus(activeElement, ownerDocument);
    }
  };
}
