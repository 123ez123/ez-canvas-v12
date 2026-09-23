export function installNativeContextMenuGuard(element_2bc96a = globalThis.window) {
  if (!element_2bc96a?.addEventListener) {
    return () => {};
  }
  const _0x8d0001 = _0x1902b8 => {
    _0x1902b8?.preventDefault?.();
  };
  element_2bc96a.addEventListener("contextmenu", _0x8d0001);
  return () => {
    element_2bc96a.removeEventListener?.("contextmenu", _0x8d0001);
  };
}