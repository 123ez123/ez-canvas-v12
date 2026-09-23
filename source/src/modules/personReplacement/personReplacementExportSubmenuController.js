const GROUP_SELECTOR = "[data-person-replacement-export-group]";
const TRIGGER_SELECTOR = "[data-person-replacement-export-submenu-trigger]";
const SUBMENU_SELECTOR = "[data-person-replacement-export-submenu]";
function focusElement(_0x434f9a) {
  try {
    _0x434f9a?.focus?.({
      preventScroll: true
    });
  } catch {
    _0x434f9a?.focus?.();
  }
}
export function createPersonReplacementExportSubmenuController({
  root: _0x4c8e30
} = {}) {
  const _0x2a18b6 = () => typeof _0x4c8e30 === "function" ? _0x4c8e30() : _0x4c8e30;
  const _0x48383b = (_0x1aedc0 = null) => {
    _0x2a18b6()?.querySelectorAll?.(GROUP_SELECTOR)?.forEach?.(element_26ad05 => {
      if (element_26ad05 === _0x1aedc0) {
        return;
      }
      element_26ad05.classList?.remove?.("is-open");
      element_26ad05.querySelector?.(TRIGGER_SELECTOR)?.setAttribute?.("aria-expanded", "false");
      element_26ad05.querySelector?.(SUBMENU_SELECTOR)?.setAttribute?.("aria-hidden", "true");
    });
  };
  const _0x21cc99 = (element_33ab86, _0x396cc5) => {
    if (!element_33ab86) {
      return false;
    }
    if (_0x396cc5) {
      _0x48383b(element_33ab86);
    }
    element_33ab86.classList?.toggle?.("is-open", _0x396cc5);
    element_33ab86.querySelector?.(TRIGGER_SELECTOR)?.setAttribute?.("aria-expanded", String(_0x396cc5));
    element_33ab86.querySelector?.(SUBMENU_SELECTOR)?.setAttribute?.("aria-hidden", String(!_0x396cc5));
    return true;
  };
  const _0x3dbd33 = _0x3d060e => {
    const _0x348a8e = _0x3d060e?.closest?.(GROUP_SELECTOR);
    if (_0x348a8e && _0x2a18b6()?.contains?.(_0x348a8e)) {
      return _0x348a8e;
    } else {
      return null;
    }
  };
  const _0x40a43d = event => {
    const _0x153f4c = event?.target?.closest?.(TRIGGER_SELECTOR);
    const _0x330774 = _0x3dbd33(_0x153f4c);
    if (!_0x330774 || _0x153f4c?.disabled === true) {
      return false;
    }
    event.preventDefault?.();
    _0x21cc99(_0x330774, true);
    return true;
  };
  const _0x100ddb = _0x40c7a4 => {
    const _0x70c530 = _0x3dbd33(_0x40c7a4?.target);
    if (!_0x70c530) {
      return false;
    }
    _0x21cc99(_0x70c530, true);
    return true;
  };
  const _0x20dc26 = _0xdb0fc5 => {
    const _0x28e83d = _0x3dbd33(_0xdb0fc5?.target);
    if (!_0x28e83d || _0x28e83d.contains?.(_0xdb0fc5?.relatedTarget)) {
      return false;
    }
    _0x21cc99(_0x28e83d, false);
    return true;
  };
  const _0x324a11 = _0x1607ce => {
    const _0x57e283 = _0x3dbd33(_0x1607ce?.target);
    if (!_0x57e283) {
      return false;
    }
    _0x21cc99(_0x57e283, true);
    return true;
  };
  const _0x43eac5 = _0x1c938f => {
    const _0x437826 = _0x3dbd33(_0x1c938f?.target);
    if (!_0x437826 || _0x437826.contains?.(_0x1c938f?.relatedTarget)) {
      return false;
    }
    _0x21cc99(_0x437826, false);
    return true;
  };
  const _0x5a1d96 = event => {
    const _0x5a5095 = event?.target?.closest?.(TRIGGER_SELECTOR);
    const element_504f45 = _0x3dbd33(event?.target);
    if (!element_504f45) {
      return false;
    }
    if (_0x5a5095 && ["ArrowRight", "Enter", " "].includes(event.key)) {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x21cc99(element_504f45, true);
      focusElement(element_504f45.querySelector?.(SUBMENU_SELECTOR + " .story-canvas-sync-option:not(:disabled)"));
      return true;
    }
    if (_0x5a5095) {
      return false;
    }
    const _0x55f0c3 = Array.from(element_504f45.querySelectorAll?.(SUBMENU_SELECTOR + " .story-canvas-sync-option") || []).filter(_0x18b6b9 => _0x18b6b9.disabled !== true && _0x18b6b9.getAttribute?.("aria-disabled") !== "true");
    const target = event.target?.closest?.(".story-canvas-sync-option") || event.target;
    const _0x208a52 = _0x55f0c3.indexOf(target);
    if (["ArrowLeft", "Escape"].includes(event.key)) {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x21cc99(element_504f45, false);
      focusElement(element_504f45.querySelector?.(TRIGGER_SELECTOR));
      return true;
    }
    if (_0x208a52 < 0 || !_0x55f0c3.length) {
      return false;
    }
    let _0x486e07 = _0x208a52;
    if (event.key === "ArrowDown") {
      _0x486e07 = (_0x208a52 + 1) % _0x55f0c3.length;
    } else if (event.key === "ArrowUp") {
      _0x486e07 = (_0x208a52 - 1 + _0x55f0c3.length) % _0x55f0c3.length;
    } else if (event.key === "Home") {
      _0x486e07 = 0;
    } else if (event.key === "End") {
      _0x486e07 = _0x55f0c3.length - 1;
    } else {
      return false;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    focusElement(_0x55f0c3[_0x486e07]);
    return true;
  };
  return Object.freeze({
    close: _0x48383b,
    handleClick: _0x40a43d,
    handleFocusIn: _0x324a11,
    handleFocusOut: _0x43eac5,
    handleKeyDown: _0x5a1d96,
    handlePointerOut: _0x20dc26,
    handlePointerOver: _0x100ddb
  });
}
