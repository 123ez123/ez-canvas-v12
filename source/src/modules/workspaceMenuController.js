function getEnabledOptions(_0xd097fc, _0x4ad817) {
  return Array.from(_0xd097fc?.querySelectorAll?.(_0x4ad817) || []).filter(_0x317459 => _0x317459?.disabled !== true && _0x317459?.getAttribute?.("aria-disabled") !== "true");
}
function focusMenuOption(_0x182c3c) {
  try {
    _0x182c3c?.focus?.({
      preventScroll: true
    });
  } catch {
    _0x182c3c?.focus?.();
  }
  if (!_0x182c3c?.ownerDocument || _0x182c3c.ownerDocument.activeElement === _0x182c3c) {
    return;
  }
  const defaultView = _0x182c3c.ownerDocument.defaultView;
  const _0x323c0a = () => {
    try {
      _0x182c3c?.focus?.({
        preventScroll: true
      });
    } catch {
      _0x182c3c?.focus?.();
    }
  };
  defaultView?.requestAnimationFrame?.(() => {
    _0x323c0a();
    if (_0x182c3c.ownerDocument.activeElement === _0x182c3c) {
      return;
    }
    defaultView?.requestAnimationFrame?.(_0x323c0a);
  });
}
export function syncWorkspaceInlineMenuExpandedWidth(_0x361a64) {
  const _0x267964 = Math.ceil(Number(_0x361a64?.scrollWidth) || 0);
  if (_0x267964 <= 0) {
    return 0;
  }
  _0x361a64.style?.setProperty?.("--workspace-inline-menu-expanded-width", _0x267964 + "px");
  return _0x267964;
}
export function createWorkspaceMenuController({
  root: _0x47cdb9,
  wrapperSelector: _0x2ffc15,
  triggerSelector: _0x511e59,
  menuSelector: _0x35711a,
  optionSelector: _0x16d440,
  openClass = "is-open"
} = {}) {
  const _0x41bb2d = () => typeof _0x47cdb9 === "function" ? _0x47cdb9() : _0x47cdb9;
  const _0x44d971 = (_0x3eb616 = null) => {
    _0x41bb2d()?.querySelectorAll?.(_0x2ffc15)?.forEach?.(element_5e26c5 => {
      if (element_5e26c5 === _0x3eb616 || !element_5e26c5.classList?.contains?.(openClass)) {
        return;
      }
      element_5e26c5.classList?.remove?.(openClass);
      element_5e26c5.querySelector?.(_0x511e59)?.setAttribute?.("aria-expanded", "false");
      element_5e26c5.querySelector?.(_0x35711a)?.setAttribute?.("aria-hidden", "true");
    });
  };
  const _0x1d7099 = (element_3594f3, element_3e4c8b = element_3594f3?.querySelector?.(_0x511e59)) => {
    const element_3cc3b5 = element_3594f3?.querySelector?.(_0x35711a);
    if (!element_3594f3 || !element_3e4c8b || !element_3cc3b5 || element_3e4c8b.disabled === true) {
      return false;
    }
    _0x44d971(element_3594f3);
    element_3594f3.classList?.add?.(openClass);
    element_3e4c8b.setAttribute?.("aria-expanded", "true");
    element_3cc3b5.setAttribute?.("aria-hidden", "false");
    return true;
  };
  const _0x34f5dc = _0x2edd69 => {
    const element_126885 = _0x2edd69?.closest?.(_0x2ffc15);
    if (!element_126885 || _0x2edd69?.disabled === true) {
      return false;
    }
    if (element_126885.classList?.contains?.(openClass)) {
      _0x44d971();
      return false;
    }
    return _0x1d7099(element_126885, _0x2edd69);
  };
  const _0x406df1 = event => {
    const element_2f281b = event?.target?.closest?.(_0x511e59);
    const _0xa9b85e = event?.target?.closest?.(_0x16d440);
    if (element_2f281b && ["ArrowDown", "ArrowUp"].includes(event.key)) {
      const _0x50a988 = element_2f281b.closest?.(_0x2ffc15);
      const enabledOptions = getEnabledOptions(_0x50a988, _0x16d440);
      if (!_0x1d7099(_0x50a988, element_2f281b)) {
        return false;
      }
      event.preventDefault?.();
      event.stopPropagation?.();
      focusMenuOption(enabledOptions[event.key === "ArrowUp" ? enabledOptions.length - 1 : 0]);
      return true;
    }
    const element_4cba15 = _0xa9b85e?.closest?.(_0x2ffc15) || element_2f281b?.closest?.(_0x2ffc15);
    if (element_2f281b && event.key === "Escape" && element_4cba15?.classList?.contains?.(openClass)) {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x44d971();
      element_2f281b.focus?.();
      return true;
    }
    if (!_0xa9b85e || !element_4cba15) {
      return false;
    }
    if (event.key === "Escape") {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x44d971();
      element_4cba15.querySelector?.(_0x511e59)?.focus?.();
      return true;
    }
    const enabledOptions = getEnabledOptions(element_4cba15, _0x16d440);
    const _0x18a6cd = enabledOptions.indexOf(_0xa9b85e);
    if (_0x18a6cd < 0 || !enabledOptions.length) {
      return false;
    }
    let _0x8241bb = _0x18a6cd;
    if (event.key === "ArrowDown") {
      _0x8241bb = (_0x18a6cd + 1) % enabledOptions.length;
    } else if (event.key === "ArrowUp") {
      _0x8241bb = (_0x18a6cd - 1 + enabledOptions.length) % enabledOptions.length;
    } else if (event.key === "Home") {
      _0x8241bb = 0;
    } else if (event.key === "End") {
      _0x8241bb = enabledOptions.length - 1;
    } else {
      return false;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    focusMenuOption(enabledOptions[_0x8241bb]);
    return true;
  };
  return Object.freeze({
    close: _0x44d971,
    open: _0x1d7099,
    toggle: _0x34f5dc,
    handleKeyDown: _0x406df1
  });
}
