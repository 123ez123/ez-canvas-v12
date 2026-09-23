const SELECTION_RECT_ID = "v2-selection-rect";
let active = false;
let rafId = 0;
let pendingBox = null;
function toFiniteNumber(_0x1307e3, _0x5db640 = 0) {
  const _0x35433e = Number(_0x1307e3);
  if (Number.isFinite(_0x35433e)) {
    return _0x35433e;
  } else {
    return _0x5db640;
  }
}
function normalizeBox(_0x3114de = {}) {
  const _0x1c1619 = toFiniteNumber(_0x3114de.x1, 0);
  const _0x4fb793 = toFiniteNumber(_0x3114de.y1, 0);
  const _0x364566 = toFiniteNumber(_0x3114de.x2, _0x1c1619);
  const _0x598317 = toFiniteNumber(_0x3114de.y2, _0x4fb793);
  return {
    x: Math.min(_0x1c1619, _0x364566),
    y: Math.min(_0x4fb793, _0x598317),
    width: Math.abs(_0x364566 - _0x1c1619),
    height: Math.abs(_0x598317 - _0x4fb793)
  };
}
function resolveSelectionRectEl() {
  if (typeof document === "undefined") {
    return null;
  }
  return document.getElementById?.(SELECTION_RECT_ID) || null;
}
function applySelectionBox(_0x278f74) {
  const selectionRectEl = resolveSelectionRectEl();
  if (!selectionRectEl?.style) {
    return false;
  }
  const box = normalizeBox(_0x278f74);
  selectionRectEl.style.display = "block";
  selectionRectEl.style.left = box.x + "px";
  selectionRectEl.style.top = box.y + "px";
  selectionRectEl.style.width = box.width + "px";
  selectionRectEl.style.height = box.height + "px";
  return true;
}
function cancelScheduledFrame() {
  if (!rafId) {
    return;
  }
  if (typeof cancelAnimationFrame === "function") {
    cancelAnimationFrame(rafId);
  }
  rafId = 0;
}
function flushPreviewFrame() {
  rafId = 0;
  if (!pendingBox) {
    return;
  }
  const _0x18accc = pendingBox;
  pendingBox = null;
  applySelectionBox(_0x18accc);
}
function schedulePreviewFrame() {
  if (rafId) {
    return;
  }
  if (typeof requestAnimationFrame === "function") {
    rafId = requestAnimationFrame(flushPreviewFrame);
    return;
  }
  flushPreviewFrame();
}
export function beginSelectionBoxPreview(_0x455811) {
  active = true;
  pendingBox = null;
  applySelectionBox(_0x455811);
}
export function updateSelectionBoxPreview(_0x3688c7) {
  if (!active) {
    beginSelectionBoxPreview(_0x3688c7);
    return;
  }
  pendingBox = _0x3688c7;
  schedulePreviewFrame();
}
export function cancelSelectionBoxPreview() {
  cancelScheduledFrame();
  active = false;
  pendingBox = null;
  const selectionRectEl = resolveSelectionRectEl();
  if (selectionRectEl?.style) {
    selectionRectEl.style.display = "none";
  }
}
export function isSelectionBoxPreviewActive() {
  return active;
}
