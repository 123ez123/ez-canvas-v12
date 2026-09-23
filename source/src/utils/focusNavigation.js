const NAVIGATION_KEYS = new Set(["Tab", "ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight", "Home", "End"]);
const ATTRIBUTE = "data-focus-navigation";
export function createFocusNavigation() {
  const set = new Set();
  let _0x9fca14 = "pointer";
  let _0x41d290 = null;
  let _0x2be354 = null;
  const _0x237f57 = _0x58e794 => {
    if (_0x9fca14 === _0x58e794) {
      return;
    }
    _0x9fca14 = _0x58e794;
    set.forEach(element_5f5418 => element_5f5418.setAttribute?.(ATTRIBUTE, _0x9fca14));
  };
  const _0x49e459 = event => {
    if (event.isComposing || event.altKey || event.ctrlKey || event.metaKey) {
      return;
    }
    if (!NAVIGATION_KEYS.has(event.key)) {
      return;
    }
    if ([...set].some(_0x131816 => _0x131816 === event.target || _0x131816.contains?.(event.target))) {
      _0x237f57("keyboard");
    }
  };
  const _0x583172 = () => _0x237f57("pointer");
  const _0x27f9b9 = event => {
    const _0x261455 = !_0x2be354 || _0x2be354.x !== event.clientX || _0x2be354.y !== event.clientY;
    _0x2be354 = {
      x: event.clientX,
      y: event.clientY
    };
    if (_0x261455 || event.movementX || event.movementY) {
      _0x237f57("pointer");
    }
  };
  const _0x2fa5f0 = element_1b841e => {
    if (!set.delete(element_1b841e)) {
      return;
    }
    element_1b841e.removeEventListener?.("pointerdown", _0x583172, true);
    element_1b841e.removeEventListener?.("pointermove", _0x27f9b9, true);
    element_1b841e.removeAttribute?.(ATTRIBUTE);
    if (!set.size) {
      _0x41d290?.removeEventListener?.("keydown", _0x49e459, true);
      _0x41d290 = null;
      _0x9fca14 = "pointer";
      _0x2be354 = null;
    }
  };
  return {
    addRoot(element_4faa25) {
      if (!element_4faa25 || set.has(element_4faa25)) {
        return;
      }
      if (!set.size) {
        _0x41d290 = element_4faa25.ownerDocument?.defaultView || globalThis.window;
        _0x41d290?.addEventListener?.("keydown", _0x49e459, true);
      }
      set.add(element_4faa25);
      element_4faa25.setAttribute?.(ATTRIBUTE, _0x9fca14);
      element_4faa25.addEventListener("pointerdown", _0x583172, true);
      element_4faa25.addEventListener("pointermove", _0x27f9b9, true);
    },
    removeRoot: _0x2fa5f0,
    destroy() {
      [...set].forEach(_0x2fa5f0);
    }
  };
}
