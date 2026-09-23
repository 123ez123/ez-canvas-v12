export function beginWorkspaceResizeSession({
  event: event_47c53c,
  splitter: element_27a8d1,
  layout: element_58ff9f,
  orientation = "horizontal",
  windowObject = globalThis.window,
  body = globalThis.document?.body,
  resizingClass = "",
  onRatio: _0x194c45,
  onFinish = null
} = {}) {
  if (!event_47c53c || !element_27a8d1 || !element_58ff9f || typeof _0x194c45 !== "function") {
    return false;
  }
  if (event_47c53c.isPrimary === false || Number.isFinite(event_47c53c.button) && event_47c53c.button !== 0) {
    return false;
  }
  const _0x5cc88d = element_58ff9f.getBoundingClientRect?.();
  const _0x5235c3 = orientation === "vertical";
  const _0x1bca1b = _0x5235c3 ? Number(_0x5cc88d?.height) : Number(_0x5cc88d?.width);
  if (!(_0x1bca1b > 0)) {
    return false;
  }
  event_47c53c.preventDefault?.();
  event_47c53c.stopPropagation?.();
  const pointerId = event_47c53c.pointerId;
  try {
    element_27a8d1.setPointerCapture?.(pointerId);
  } catch {}
  element_27a8d1.classList?.add?.("is-active");
  if (resizingClass) {
    body?.classList?.add?.(resizingClass);
  }
  const _0x292ade = event_39423c => !Number.isFinite(Number(pointerId)) || !Number.isFinite(Number(event_39423c?.pointerId)) || Number(event_39423c.pointerId) === Number(pointerId);
  const _0x588103 = event => {
    if (!_0x292ade(event)) {
      return;
    }
    const _0x58d1fc = _0x5235c3 ? event?.clientY : event?.clientX;
    const _0x1e5a34 = _0x5235c3 ? _0x5cc88d.top : _0x5cc88d.left;
    _0x194c45((Number(_0x58d1fc) - Number(_0x1e5a34 || 0)) / _0x1bca1b * 100, event);
  };
  const _0x36ac6a = _0x4b2464 => {
    if (!_0x292ade(_0x4b2464)) {
      return;
    }
    if (resizingClass) {
      body?.classList?.remove?.(resizingClass);
    }
    element_27a8d1.classList?.remove?.("is-active");
    try {
      if (element_27a8d1.hasPointerCapture?.(pointerId)) {
        element_27a8d1.releasePointerCapture(pointerId);
      }
    } catch {}
    windowObject?.removeEventListener?.("pointermove", _0x588103);
    windowObject?.removeEventListener?.("pointerup", _0x36ac6a);
    windowObject?.removeEventListener?.("pointercancel", _0x36ac6a);
    onFinish?.(_0x4b2464);
  };
  windowObject?.addEventListener?.("pointermove", _0x588103);
  windowObject?.addEventListener?.("pointerup", _0x36ac6a);
  windowObject?.addEventListener?.("pointercancel", _0x36ac6a);
  return true;
}
export function beginWorkspaceHorizontalResizeSession(_0x53ac8c = {}) {
  return beginWorkspaceResizeSession({
    ..._0x53ac8c,
    orientation: "horizontal"
  });
}
export function beginWorkspaceVerticalResizeSession(_0x58cd42 = {}) {
  return beginWorkspaceResizeSession({
    ..._0x58cd42,
    orientation: "vertical"
  });
}
