const WORKSPACE_STEP_SHORTCUT_EDITABLE_SELECTOR = ["input", "textarea", "select", "[contenteditable=\"true\"]", "[contenteditable=\"plaintext-only\"]", "[role=\"textbox\"]", "[role=\"dialog\"]", "[aria-modal=\"true\"]"].join(",");
function isEditableShortcutTarget(_0x4c73b8) {
  return Boolean(_0x4c73b8?.isContentEditable || _0x4c73b8?.closest?.(WORKSPACE_STEP_SHORTCUT_EDITABLE_SELECTOR));
}
export function resolveWorkspaceStepShortcut(event, _0x13b691) {
  if (!event || event.defaultPrevented || event.isComposing || event.repeat || event.ctrlKey || event.metaKey || event.altKey || event.shiftKey || isEditableShortcutTarget(event.target)) {
    return 0;
  }
  const _0x57bd43 = String(event.key || "");
  const _0x753a0 = /^[1-9]$/.test(_0x57bd43) ? Number(_0x57bd43) : 0;
  const _0x3ca4f9 = Math.max(0, Math.trunc(Number(_0x13b691) || 0));
  if (_0x753a0 <= _0x3ca4f9) {
    return _0x753a0;
  } else {
    return 0;
  }
}
export function handleWorkspaceStepShortcut(event_4f259b, {
  enabled = true,
  stepCount = 0,
  navigate: _0x1909a0
} = {}) {
  if (!enabled) {
    return false;
  }
  const workspaceStepShortcut = resolveWorkspaceStepShortcut(event_4f259b, stepCount);
  if (!workspaceStepShortcut) {
    return false;
  }
  event_4f259b.preventDefault?.();
  event_4f259b.stopPropagation?.();
  _0x1909a0?.(workspaceStepShortcut);
  return true;
}
