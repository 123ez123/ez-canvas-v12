import { bindRunningHubInstanceDevMode } from "./runningHubInstanceDevModeBinding.js";
export function notifyUiSchemaMenuAfterOpen(_0x1046e1, {
  fieldEl: _0x415795,
  popup: _0x5c10a0,
  shouldOpen: _0x5288b1
} = {}) {
  if (!_0x5288b1) {
    return;
  }
  _0x1046e1.dispatchEvent(new CustomEvent("ui-schema-menu-after-open", {
    detail: {
      fieldEl: _0x415795,
      popup: _0x5c10a0
    }
  }));
}
export function bindUiSchemaBindingEvents(element_95078, {
  handleClick: _0x984839,
  handleMouseDown: _0x2354c5,
  handleInput: _0x5a9abb,
  invalidatePendingMenuRestore: _0x499366,
  commitValue: _0x36ad1a,
  getNodeData: _0x4e08db,
  getNodeFieldValue: _0x287cb7
} = {}) {
  const _0x4ea4b2 = _0x3715b8 => {
    const nativeEvent = _0x3715b8?.detail?.nativeEvent;
    const fieldEl = _0x3715b8?.detail?.fieldEl || null;
    if (!nativeEvent) {
      return;
    }
    if (nativeEvent.type === "click") {
      _0x984839(nativeEvent, fieldEl);
      return;
    }
    if (nativeEvent.type === "mousedown") {
      _0x2354c5(nativeEvent, fieldEl);
      return;
    }
    if (nativeEvent.type === "input" || nativeEvent.type === "change") {
      _0x5a9abb(nativeEvent, fieldEl);
    }
  };
  const ownerDocument = element_95078.ownerDocument || (typeof document !== "undefined" ? document : null);
  const _0x4272f5 = _0x209889 => {
    const _0x249084 = _0x209889.target?.closest?.(".aigen-ui-schema-popup-portal");
    const _0x13bbc0 = _0x249084?.__uiSchemaPortalRoot === element_95078;
    if (typeof element_95078.contains === "function" && !element_95078.contains(_0x209889.target) && !_0x13bbc0) {
      _0x499366();
    }
  };
  element_95078.addEventListener("click", _0x984839, true);
  element_95078.addEventListener("mousedown", _0x2354c5, true);
  element_95078.addEventListener("input", _0x5a9abb);
  element_95078.addEventListener("change", _0x5a9abb);
  element_95078.addEventListener("ui-schema-portaled-interaction", _0x4ea4b2);
  ownerDocument?.addEventListener?.("click", _0x4272f5, true);
  const _0x166ce5 = bindRunningHubInstanceDevMode(element_95078, {
    commitValue: _0x36ad1a,
    getNodeData: _0x4e08db,
    getNodeFieldValue: _0x287cb7
  });
  return () => {
    _0x166ce5();
    element_95078.removeEventListener("click", _0x984839, true);
    element_95078.removeEventListener("mousedown", _0x2354c5, true);
    element_95078.removeEventListener("input", _0x5a9abb);
    element_95078.removeEventListener("change", _0x5a9abb);
    element_95078.removeEventListener("ui-schema-portaled-interaction", _0x4ea4b2);
    ownerDocument?.removeEventListener?.("click", _0x4272f5, true);
  };
}
