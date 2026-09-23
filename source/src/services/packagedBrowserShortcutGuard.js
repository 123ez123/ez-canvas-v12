function normalizeKeyboardKey(_0x1f4ddc) {
  const _0x18f05e = String(_0x1f4ddc?.key || "").toLowerCase();
  if (_0x18f05e) {
    return _0x18f05e;
  }
  return String(_0x1f4ddc?.code || "").replace(/^Key/i, "").toLowerCase();
}
const INITIAL_APP_SHORTCUT_BINDINGS = Object.freeze(["CTRL+SHIFT+C"]);
function eventBinding(_0x4601c2) {
  const _0x459052 = [];
  if (_0x4601c2?.ctrlKey === true || _0x4601c2?.metaKey === true) {
    _0x459052.push("CTRL");
  }
  if (_0x4601c2?.shiftKey === true) {
    _0x459052.push("SHIFT");
  }
  if (_0x4601c2?.altKey === true) {
    _0x459052.push("ALT");
  }
  const keyboardKey = normalizeKeyboardKey(_0x4601c2);
  if (keyboardKey && !["control", "ctrl", "meta", "shift", "alt"].includes(keyboardKey)) {
    _0x459052.push(keyboardKey.toUpperCase());
  }
  return _0x459052.join("+");
}
function isConfiguredAppShortcut(_0x1da3b9, _0x3ddd26) {
  const _0x5a6cbd = eventBinding(_0x3ddd26);
  const _0x218d04 = Array.isArray(_0x1da3b9?.__aicConfiguredShortcutBindings) ? _0x1da3b9.__aicConfiguredShortcutBindings : INITIAL_APP_SHORTCUT_BINDINGS;
  return !!_0x5a6cbd && _0x218d04.includes(_0x5a6cbd);
}
function isInspectElementShortcut(_0x289326) {
  const keyboardKey = normalizeKeyboardKey(_0x289326);
  return keyboardKey === "c" && (_0x289326?.ctrlKey === true && _0x289326?.shiftKey === true || _0x289326?.metaKey === true && _0x289326?.shiftKey === true);
}
export function isPackagedChromeShellLocation(_0x2671a8 = globalThis.location) {
  try {
    const uRLSearchParams = new URLSearchParams(String(_0x2671a8?.search || ""));
    return uRLSearchParams.get("aicRuntime") === "chrome-shell" && uRLSearchParams.get("aicPackaged") === "1";
  } catch {
    return false;
  }
}
export function isBlockedPackagedBrowserShortcut(_0xa8ef10) {
  const keyboardKey = normalizeKeyboardKey(_0xa8ef10);
  if (keyboardKey === "f5" || keyboardKey === "f12") {
    return true;
  }
  const _0xdcfd4d = _0xa8ef10?.ctrlKey === true || _0xa8ef10?.metaKey === true;
  if (_0xdcfd4d && keyboardKey === "r") {
    return true;
  }
  const _0x3575bd = _0xa8ef10?.ctrlKey === true && _0xa8ef10?.shiftKey === true || _0xa8ef10?.metaKey === true && _0xa8ef10?.altKey === true;
  const _0xc6ac56 = _0xa8ef10?.metaKey === true && _0xa8ef10?.shiftKey === true;
  return _0x3575bd && ["c", "i", "j"].includes(keyboardKey) || _0xc6ac56 && keyboardKey === "c";
}
export function installPackagedBrowserShortcutGuard({
  windowObject = globalThis.window,
  locationObject = windowObject?.location
} = {}) {
  if (!windowObject?.addEventListener) {
    return () => {};
  }
  const _0x59fe96 = event_2eb73f => {
    if (windowObject.__aicShortcutRecording === true) {
      return;
    }
    const isBlockedPackagedBrowserShortcut2 = isBlockedPackagedBrowserShortcut(event_2eb73f);
    if (isBlockedPackagedBrowserShortcut2 && isConfiguredAppShortcut(windowObject, event_2eb73f)) {
      event_2eb73f.preventDefault?.();
      return;
    }
    if (isInspectElementShortcut(event_2eb73f)) {
      event_2eb73f.preventDefault?.();
      return;
    }
    if (!isPackagedChromeShellLocation(locationObject)) {
      return;
    }
    if (!isBlockedPackagedBrowserShortcut2) {
      return;
    }
    event_2eb73f.preventDefault?.();
    event_2eb73f.stopImmediatePropagation?.();
  };
  windowObject.addEventListener("keydown", _0x59fe96, true);
  return () => {
    windowObject.removeEventListener?.("keydown", _0x59fe96, true);
  };
}
