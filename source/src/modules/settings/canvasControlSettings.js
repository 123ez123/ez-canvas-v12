export const CANVAS_WHEEL_BEHAVIOR_STORAGE_KEY = "v2-canvas-wheel-behavior";
export const CANVAS_WHEEL_BEHAVIOR_ZOOM = "zoom";
export const CANVAS_WHEEL_BEHAVIOR_PAN = "pan";
function getRuntimeRoot() {
  if (typeof window !== "undefined") {
    return window;
  }
  return globalThis;
}
function getRuntimeStorage() {
  const runtimeRoot = getRuntimeRoot();
  try {
    if (runtimeRoot?.localStorage) {
      return runtimeRoot.localStorage;
    }
  } catch {}
  try {
    if (typeof localStorage !== "undefined" && localStorage) {
      return localStorage;
    }
  } catch {}
  return null;
}
export function normalizeCanvasWheelBehavior(_0x2860fb) {
  if (_0x2860fb === CANVAS_WHEEL_BEHAVIOR_PAN) {
    return CANVAS_WHEEL_BEHAVIOR_PAN;
  } else {
    return CANVAS_WHEEL_BEHAVIOR_ZOOM;
  }
}
export function readCanvasWheelBehavior() {
  const runtimeRoot = getRuntimeRoot();
  const canvasWheelBehavior = normalizeCanvasWheelBehavior(runtimeRoot?.v2CanvasWheelBehavior);
  if (runtimeRoot?.v2CanvasWheelBehavior === CANVAS_WHEEL_BEHAVIOR_ZOOM || runtimeRoot?.v2CanvasWheelBehavior === CANVAS_WHEEL_BEHAVIOR_PAN) {
    return canvasWheelBehavior;
  }
  let _0x31c8f9 = null;
  try {
    _0x31c8f9 = getRuntimeStorage()?.getItem(CANVAS_WHEEL_BEHAVIOR_STORAGE_KEY);
  } catch {}
  const canvasWheelBehavior2 = normalizeCanvasWheelBehavior(_0x31c8f9);
  if (runtimeRoot) {
    runtimeRoot.v2CanvasWheelBehavior = canvasWheelBehavior2;
  }
  return canvasWheelBehavior2;
}
function syncCanvasWheelBehaviorButtons(_0x42e941) {
  if (typeof document === "undefined") {
    return;
  }
  const canvasWheelBehavior = normalizeCanvasWheelBehavior(_0x42e941);
  document.querySelectorAll("#canvasWheelBehaviorGroup [data-canvas-wheel-behavior]").forEach(element_3e718b => {
    const _0x174c81 = element_3e718b.dataset.canvasWheelBehavior === canvasWheelBehavior;
    element_3e718b.classList.toggle("active", _0x174c81);
    element_3e718b.setAttribute?.("aria-pressed", _0x174c81 ? "true" : "false");
  });
}
export function setCanvasWheelBehavior(_0x31c848) {
  const canvasWheelBehavior = normalizeCanvasWheelBehavior(_0x31c848);
  const runtimeRoot = getRuntimeRoot();
  if (runtimeRoot) {
    runtimeRoot.v2CanvasWheelBehavior = canvasWheelBehavior;
  }
  try {
    getRuntimeStorage()?.setItem(CANVAS_WHEEL_BEHAVIOR_STORAGE_KEY, canvasWheelBehavior);
  } catch {}
  syncCanvasWheelBehaviorButtons(canvasWheelBehavior);
  return canvasWheelBehavior;
}
export function initCanvasControlSettings() {
  if (typeof document === "undefined") {
    return;
  }
  const _0xa303bb = Array.from(document.querySelectorAll("#canvasWheelBehaviorGroup [data-canvas-wheel-behavior]"));
  if (_0xa303bb.length === 0) {
    return;
  }
  setCanvasWheelBehavior(readCanvasWheelBehavior());
  _0xa303bb.forEach(element_15fa47 => {
    element_15fa47.addEventListener("click", () => {
      setCanvasWheelBehavior(element_15fa47.dataset.canvasWheelBehavior);
    });
  });
}
