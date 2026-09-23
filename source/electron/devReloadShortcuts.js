function normalizeInputKey(_0x3fab68) {
  const _0xcda63c = String(_0x3fab68?.key || "").toLowerCase();
  if (_0xcda63c) {
    return _0xcda63c;
  }
  return String(_0x3fab68?.code || "").replace(/^Key/i, "").toLowerCase();
}
export function isPackagedBrowserShortcut(_0x11a6d5) {
  const inputKey = normalizeInputKey(_0x11a6d5);
  if (inputKey === "f5" || inputKey === "f12") {
    return true;
  }
  const _0x1cdac6 = _0x11a6d5?.control === true || _0x11a6d5?.meta === true;
  if (_0x1cdac6 && inputKey === "r") {
    return true;
  }
  const _0x5af371 = _0x11a6d5?.control === true && _0x11a6d5?.shift === true || _0x11a6d5?.meta === true && _0x11a6d5?.alt === true;
  return _0x5af371 && ["c", "i", "j"].includes(inputKey);
}
export function installDevReloadShortcuts({
  app: _0x3e618d,
  window: _0x4f1093
}) {
  if (!_0x4f1093) {
    return;
  }
  _0x4f1093.webContents.on("before-input-event", (event_1355ce, _0x31fa57) => {
    if (_0x31fa57?.type !== "keyDown") {
      return;
    }
    if (_0x3e618d?.isPackaged) {
      const inputKey = normalizeInputKey(_0x31fa57);
      const control = inputKey === "f5" || (_0x31fa57.control || _0x31fa57.meta) && inputKey === "r";
      if (control) {
        event_1355ce.preventDefault();
      }
      return;
    }
    const inputKey = normalizeInputKey(_0x31fa57);
    const control = inputKey === "f5" || (_0x31fa57.control || _0x31fa57.meta) && inputKey === "r";
    if (!control) {
      return;
    }
    event_1355ce.preventDefault();
    if (_0x31fa57.shift) {
      _0x4f1093.webContents.reloadIgnoringCache();
      return;
    }
    _0x4f1093.webContents.reload();
  });
}
