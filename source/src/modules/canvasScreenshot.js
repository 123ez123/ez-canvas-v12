import { t } from "../i18n/index.js";
import { desktopBridge } from "../services/desktopBridge.js";
const MIN_SELECTION_SIZE = 8;
const ACTION_BAR_WIDTH = 92;
const ACTION_BAR_HEIGHT = 38;
const ACTION_BAR_MARGIN = 10;
const MAGNIFIER_SIZE = 172;
const MAGNIFIER_SAMPLE_SIZE = 56;
const MAGNIFIER_SCALE = 3;
const RESIZE_HANDLES = ["nw", "n", "ne", "e", "se", "s", "sw", "w"];
function normalizeNumber(_0x22864d, _0x2ac9c0 = 0) {
  const _0x36069d = Number(_0x22864d);
  if (Number.isFinite(_0x36069d)) {
    return _0x36069d;
  } else {
    return _0x2ac9c0;
  }
}
function clamp(_0x94fef5, _0x4989a7, _0x57deae) {
  return Math.min(Math.max(_0x94fef5, _0x4989a7), _0x57deae);
}
function getViewportSize() {
  return {
    width: Math.max(1, normalizeNumber(globalThis.window?.innerWidth, 1)),
    height: Math.max(1, normalizeNumber(globalThis.window?.innerHeight, 1))
  };
}
function getWindowScreenOrigin() {
  const window = globalThis.window || {};
  return {
    x: normalizeNumber(window.screenX ?? window.screenLeft, 0),
    y: normalizeNumber(window.screenY ?? window.screenTop, 0)
  };
}
function getScreenOriginFromPointerEvent(event, _0x44616e = getWindowScreenOrigin()) {
  const _0x50b8e4 = Number(event?.clientX);
  const _0xb95a53 = Number(event?.clientY);
  const _0x3e9fdf = Number(event?.screenX);
  const _0x4a7fe7 = Number(event?.screenY);
  if (Number.isFinite(_0x50b8e4) && Number.isFinite(_0xb95a53) && Number.isFinite(_0x3e9fdf) && Number.isFinite(_0x4a7fe7)) {
    return {
      x: _0x3e9fdf - _0x50b8e4,
      y: _0x4a7fe7 - _0xb95a53
    };
  }
  return _0x44616e;
}
function getCssTokenValue(_0x2dd9bf, _0x17e547 = "") {
  const document = globalThis.document;
  const _0x5b1c65 = String(_0x2dd9bf || "").trim();
  if (!document?.documentElement || !_0x5b1c65) {
    return _0x17e547;
  }
  const _0x20c0a6 = globalThis.getComputedStyle?.(document.documentElement)?.getPropertyValue(_0x5b1c65)?.trim();
  return _0x20c0a6 || _0x17e547;
}
function normalizeRect(node) {
  const number = normalizeNumber(node?.left, 0);
  const number2 = normalizeNumber(node?.top, 0);
  const _0x45045a = Math.max(0, normalizeNumber(node?.width, 0));
  const _0x34354f = Math.max(0, normalizeNumber(node?.height, 0));
  return {
    left: number,
    top: number2,
    width: _0x45045a,
    height: _0x34354f
  };
}
function rectFromPoints(_0x141a80, _0x48b341) {
  return normalizeRect({
    left: Math.min(_0x141a80.x, _0x48b341.x),
    top: Math.min(_0x141a80.y, _0x48b341.y),
    width: Math.abs(_0x48b341.x - _0x141a80.x),
    height: Math.abs(_0x48b341.y - _0x141a80.y)
  });
}
function clampRectToViewport(node) {
  const viewportSize = getViewportSize();
  const _0x31e4df = Math.min(Math.max(MIN_SELECTION_SIZE, node.width), viewportSize.width);
  const _0x50f42d = Math.min(Math.max(MIN_SELECTION_SIZE, node.height), viewportSize.height);
  return {
    left: clamp(node.left, 0, Math.max(0, viewportSize.width - _0x31e4df)),
    top: clamp(node.top, 0, Math.max(0, viewportSize.height - _0x50f42d)),
    width: _0x31e4df,
    height: _0x50f42d
  };
}
function applySelectionRect(element_468f75, _0x1fe703) {
  const rect = normalizeRect(_0x1fe703);
  element_468f75.style.left = rect.left + "px";
  element_468f75.style.top = rect.top + "px";
  element_468f75.style.width = rect.width + "px";
  element_468f75.style.height = rect.height + "px";
  element_468f75.classList.add("is-active");
  return rect;
}
function positionActionBar(_0x2208c9, node) {
  const viewportSize = getViewportSize();
  const _0x38ea2f = Math.min(Math.max(ACTION_BAR_MARGIN, node.left + node.width - ACTION_BAR_WIDTH), Math.max(ACTION_BAR_MARGIN, viewportSize.width - ACTION_BAR_WIDTH - ACTION_BAR_MARGIN));
  const _0x485aa8 = node.top + node.height + ACTION_BAR_MARGIN;
  const _0x4dec64 = _0x485aa8 + ACTION_BAR_HEIGHT <= viewportSize.height - ACTION_BAR_MARGIN ? _0x485aa8 : Math.max(ACTION_BAR_MARGIN, node.top - ACTION_BAR_HEIGHT - ACTION_BAR_MARGIN);
  _0x2208c9.style.left = _0x38ea2f + "px";
  _0x2208c9.style.top = _0x4dec64 + "px";
}
function positionMagnifier(_0xe9e68a, _0x216eb8, _0x26686d) {
  const viewportSize = getViewportSize();
  const _0x2ea221 = 18;
  let _0x27b9fe = _0x216eb8 + _0x2ea221;
  let _0x54ddd8 = _0x26686d + _0x2ea221;
  if (_0x27b9fe + MAGNIFIER_SIZE > viewportSize.width - 8) {
    _0x27b9fe = _0x216eb8 - MAGNIFIER_SIZE - _0x2ea221;
  }
  if (_0x54ddd8 + MAGNIFIER_SIZE > viewportSize.height - 8) {
    _0x54ddd8 = _0x26686d - MAGNIFIER_SIZE - _0x2ea221;
  }
  _0xe9e68a.style.left = clamp(_0x27b9fe, 8, Math.max(8, viewportSize.width - MAGNIFIER_SIZE - 8)) + "px";
  _0xe9e68a.style.top = clamp(_0x54ddd8, 8, Math.max(8, viewportSize.height - MAGNIFIER_SIZE - 8)) + "px";
}
function loadImage(_0x8f017) {
  return new Promise((_0x38edd8, _0xb5c635) => {
    const image = new Image();
    image.onload = () => _0x38edd8(image);
    image.onerror = () => _0xb5c635(new Error("screenshot image failed to load"));
    image.src = _0x8f017;
  });
}
function canvasToBlob(_0x74927) {
  return new Promise(_0x21a164 => {
    _0x74927.toBlob(_0x5fbaf6 => _0x21a164(_0x5fbaf6), "image/png");
  });
}
function mapClientPointToImage(_0x136295, node, _0x22fe7a, _0x3aa16c, _0x3ef707 = getWindowScreenOrigin()) {
  const display = _0x136295.display || {};
  const bounds = display.bounds || {};
  const imageSize = display.imageSize || {};
  const number = normalizeNumber(imageSize.width, node.naturalWidth || node.width);
  const number2 = normalizeNumber(imageSize.height, node.naturalHeight || node.height);
  const _0x302986 = number / Math.max(1, normalizeNumber(bounds.width, globalThis.window?.innerWidth || 1));
  const _0x3ee816 = number2 / Math.max(1, normalizeNumber(bounds.height, globalThis.window?.innerHeight || 1));
  const windowScreenOrigin = _0x3ef707 || getWindowScreenOrigin();
  const _0x538edb = Math.round((windowScreenOrigin.x + _0x22fe7a - normalizeNumber(bounds.x, 0)) * _0x302986);
  const _0x57ebf0 = Math.round((windowScreenOrigin.y + _0x3aa16c - normalizeNumber(bounds.y, 0)) * _0x3ee816);
  return {
    x: clamp(_0x538edb, 0, Math.max(0, number - 1)),
    y: clamp(_0x57ebf0, 0, Math.max(0, number2 - 1)),
    screenX: Math.round(windowScreenOrigin.x + _0x22fe7a),
    screenY: Math.round(windowScreenOrigin.y + _0x3aa16c)
  };
}
async function cropScreenshotToBlob(_0x3701dc, node, _0x5252d7 = null, _0x1291a5 = getWindowScreenOrigin()) {
  const image = _0x5252d7 || (await loadImage(_0x3701dc.dataUrl));
  const _0x351f4f = mapClientPointToImage(_0x3701dc, image, node.left, node.top, _0x1291a5);
  const _0x316fc9 = mapClientPointToImage(_0x3701dc, image, node.left + node.width, node.top + node.height, _0x1291a5);
  const x = _0x351f4f.x;
  const y = _0x351f4f.y;
  const _0x10eb40 = Math.max(1, _0x316fc9.x - _0x351f4f.x);
  const _0x5b57b7 = Math.max(1, _0x316fc9.y - _0x351f4f.y);
  const element = document.createElement("canvas");
  element.width = _0x10eb40;
  element.height = _0x5b57b7;
  const context = element.getContext("2d");
  if (!context) {
    return null;
  }
  context.drawImage(image, x, y, _0x10eb40, _0x5b57b7, 0, 0, _0x10eb40, _0x5b57b7);
  return await canvasToBlob(element);
}
function getPixelRgb(_0x35efed, _0x45dddc) {
  const element = document.createElement("canvas");
  element.width = 1;
  element.height = 1;
  const context = element.getContext("2d", {
    willReadFrequently: true
  });
  if (!context) {
    return [0, 0, 0];
  }
  context.drawImage(_0x35efed, _0x45dddc.x, _0x45dddc.y, 1, 1, 0, 0, 1, 1);
  return Array.from(context.getImageData(0, 0, 1, 1).data.slice(0, 3));
}
function drawMagnifier({
  magnifier: _0x253cf1,
  canvas: canvas_3df523,
  meta: _0x256ffa,
  image: _0x5e082a,
  capture: _0x4a0486,
  event: event_57df1f,
  screenOrigin: _0x4eff24
}) {
  if (!_0x5e082a) {
    return;
  }
  const _0xffaf86 = mapClientPointToImage(_0x4a0486, _0x5e082a, event_57df1f.clientX, event_57df1f.clientY, _0x4eff24);
  const context = canvas_3df523.getContext("2d");
  if (!context) {
    return;
  }
  const _0x3b36ff = MAGNIFIER_SAMPLE_SIZE;
  const _0x43a5e7 = Math.floor(_0x3b36ff / 2);
  const _0xbe2261 = clamp(_0xffaf86.x - _0x43a5e7, 0, Math.max(0, (_0x5e082a.naturalWidth || _0x5e082a.width) - _0x3b36ff));
  const _0x1ae172 = clamp(_0xffaf86.y - _0x43a5e7, 0, Math.max(0, (_0x5e082a.naturalHeight || _0x5e082a.height) - _0x3b36ff));
  const _0x2e9087 = _0x3b36ff * MAGNIFIER_SCALE;
  context.imageSmoothingEnabled = false;
  context.clearRect(0, 0, canvas_3df523.width, canvas_3df523.height);
  context.drawImage(_0x5e082a, _0xbe2261, _0x1ae172, _0x3b36ff, _0x3b36ff, 0, 0, _0x2e9087, _0x2e9087);
  const _0x4c2fe8 = Math.floor(_0x2e9087 / 2);
  context.strokeStyle = getCssTokenValue("--green", "limegreen");
  context.lineWidth = 1;
  context.beginPath();
  context.moveTo(_0x4c2fe8, 0);
  context.lineTo(_0x4c2fe8, _0x2e9087);
  context.moveTo(0, _0x4c2fe8);
  context.lineTo(_0x2e9087, _0x4c2fe8);
  context.stroke();
  const [_0xd26143, _0x139523, _0x249b2a] = getPixelRgb(_0x5e082a, _0xffaf86);
  _0x256ffa.textContent = "POS: (" + _0xffaf86.screenX + ", " + _0xffaf86.screenY + ")\nRGB: (" + _0xd26143 + "," + _0x139523 + "," + _0x249b2a + ")";
  positionMagnifier(_0x253cf1, event_57df1f.clientX, event_57df1f.clientY);
}
function buildResizeHandles() {
  return RESIZE_HANDLES.map(_0x57dceb => {
    const element = document.createElement("div");
    element.className = "canvas-screenshot-handle canvas-screenshot-handle--" + _0x57dceb;
    element.dataset.handle = _0x57dceb;
    return element;
  });
}
function resizeRectFromHandle(node, _0x48c893, _0x4ce69d, _0x5f30cf) {
  let left = node.left;
  let top = node.top;
  let width = node.width;
  let height = node.height;
  if (_0x48c893.includes("w")) {
    left = node.left + _0x4ce69d;
    width = node.width - _0x4ce69d;
  }
  if (_0x48c893.includes("e")) {
    width = node.width + _0x4ce69d;
  }
  if (_0x48c893.includes("n")) {
    top = node.top + _0x5f30cf;
    height = node.height - _0x5f30cf;
  }
  if (_0x48c893.includes("s")) {
    height = node.height + _0x5f30cf;
  }
  const _0x41966b = node.left + node.width;
  const _0x2fca24 = node.top + node.height;
  if (width < MIN_SELECTION_SIZE) {
    if (_0x48c893.includes("w")) {
      left = _0x41966b - MIN_SELECTION_SIZE;
    }
    width = MIN_SELECTION_SIZE;
  }
  if (height < MIN_SELECTION_SIZE) {
    if (_0x48c893.includes("n")) {
      top = _0x2fca24 - MIN_SELECTION_SIZE;
    }
    height = MIN_SELECTION_SIZE;
  }
  return clampRectToViewport({
    left: left,
    top: top,
    width: width,
    height: height
  });
}
function removeOverlay(_0x1b89c0) {
  _0x1b89c0?.remove?.();
}
export async function startCanvasScreenshot({
  createImageNodeFromBlob: _0x1917fe,
  showToast: _0x4c0d06
} = {}) {
  const _0x49068d = desktopBridge.screenshot.isAvailable() ? desktopBridge.screenshot : null;
  if (typeof _0x49068d?.captureDisplay !== "function") {
    _0x4c0d06?.(t("canvasScreenshot.unsupported"), "warn");
    return false;
  }
  if (typeof _0x1917fe !== "function") {
    _0x4c0d06?.(t("canvasScreenshot.entryNotReady"), "error");
    return false;
  }
  let _0x1ec53d = null;
  try {
    _0x1ec53d = await _0x49068d.captureDisplay();
  } catch {
    _0x1ec53d = null;
  }
  if (!_0x1ec53d?.ok || !_0x1ec53d.dataUrl) {
    _0x4c0d06?.(t("canvasScreenshot.captureFailed"), "error");
    return false;
  }
  const element = document.createElement("div");
  element.className = "canvas-screenshot-overlay is-idle";
  element.tabIndex = -1;
  const element2 = document.createElement("div");
  element2.className = "canvas-screenshot-backdrop";
  const element3 = document.createElement("div");
  element3.className = "canvas-screenshot-hint";
  element3.textContent = t("canvasScreenshot.hints.selectArea");
  const element4 = document.createElement("div");
  element4.className = "canvas-screenshot-selection";
  element4.append(...buildResizeHandles());
  const element5 = document.createElement("div");
  element5.className = "canvas-screenshot-actions";
  const element6 = document.createElement("button");
  element6.type = "button";
  element6.className = "canvas-screenshot-action canvas-screenshot-action--confirm";
  element6.setAttribute("aria-label", t("canvasScreenshot.confirmAria"));
  element6.textContent = "✓";
  const element7 = document.createElement("button");
  element7.type = "button";
  element7.className = "canvas-screenshot-action canvas-screenshot-action--cancel";
  element7.setAttribute("aria-label", t("canvasScreenshot.cancelAria"));
  element7.textContent = "×";
  element5.append(element6, element7);
  const element8 = document.createElement("div");
  element8.className = "canvas-screenshot-magnifier";
  const element9 = document.createElement("canvas");
  element9.width = MAGNIFIER_SAMPLE_SIZE * MAGNIFIER_SCALE;
  element9.height = MAGNIFIER_SAMPLE_SIZE * MAGNIFIER_SCALE;
  const element10 = document.createElement("div");
  element10.className = "canvas-screenshot-magnifier-meta";
  element8.append(element9, element10);
  element.append(element2, element3, element4, element5, element8);
  document.body.appendChild(element);
  element.focus?.();
  let _0x34ef3d = "idle";
  let _0x5887c1 = null;
  let _0xeec90d = null;
  let _0x2c260f = null;
  let _0x688268 = false;
  let _0x307574 = null;
  let windowScreenOrigin = getWindowScreenOrigin();
  const _0x438c2f = loadImage(_0x1ec53d.dataUrl).then(_0x2c7c98 => {
    _0x307574 = _0x2c7c98;
    return _0x2c7c98;
  }).catch(() => null);
  const _0x2d9238 = _0x35a371 => {
    _0x34ef3d = _0x35a371;
    element.classList.toggle("is-idle", _0x35a371 === "idle");
    element.classList.toggle("is-selecting", _0x35a371 === "selecting");
    element.classList.toggle("is-selected", _0x35a371 === "selected");
    element.classList.toggle("is-busy", _0x35a371 === "busy");
  };
  const _0x5c8c2a = () => {
    if (!_0x5887c1) {
      return;
    }
    _0x5887c1 = applySelectionRect(element4, _0x5887c1);
    positionActionBar(element5, _0x5887c1);
    element5.classList.add("is-active");
    element3.textContent = t("canvasScreenshot.hints.adjustArea");
  };
  const _0x2ca725 = () => {
    globalThis.window?.removeEventListener?.("keydown", _0x46ae72, true);
    element.removeEventListener("contextmenu", _0x34283a, true);
    removeOverlay(element);
  };
  const _0x39c9c5 = () => {
    _0x5887c1 = null;
    _0x2c260f = null;
    element4.classList.remove("is-active");
    element5.classList.remove("is-active", "is-busy");
    element3.textContent = t("canvasScreenshot.hints.selectArea");
    _0x2d9238("idle");
  };
  const _0x2fdbce = () => _0x2ca725();
  const _0xf3f031 = _0x55dec9 => {
    windowScreenOrigin = getScreenOriginFromPointerEvent(_0x55dec9, windowScreenOrigin);
    return windowScreenOrigin;
  };
  const _0xc435a5 = () => {
    if (_0xeec90d != null) {
      try {
        element.releasePointerCapture?.(_0xeec90d);
      } catch {}
    }
    _0xeec90d = null;
    element.removeEventListener("pointermove", _0x2e5a76);
    element.removeEventListener("pointerup", _0x2496b0);
    if (!_0x5887c1 || _0x5887c1.width < MIN_SELECTION_SIZE || _0x5887c1.height < MIN_SELECTION_SIZE) {
      _0x39c9c5();
      _0x4c0d06?.(t("canvasScreenshot.areaTooSmall"), "warn");
      return;
    }
    _0x5887c1 = clampRectToViewport(_0x5887c1);
    _0x2d9238("selected");
    _0x5c8c2a();
  };
  const _0x2e5a76 = event => {
    if (!_0x2c260f || _0x688268) {
      return;
    }
    _0xf3f031(event);
    const _0x4446b9 = event.clientX - _0x2c260f.startX;
    const _0x322ac2 = event.clientY - _0x2c260f.startY;
    if (_0x2c260f.type === "select") {
      _0x5887c1 = rectFromPoints({
        x: _0x2c260f.startX,
        y: _0x2c260f.startY
      }, {
        x: event.clientX,
        y: event.clientY
      });
      applySelectionRect(element4, _0x5887c1);
      return;
    }
    if (_0x2c260f.type === "move") {
      _0x5887c1 = clampRectToViewport({
        ..._0x2c260f.startRect,
        left: _0x2c260f.startRect.left + _0x4446b9,
        top: _0x2c260f.startRect.top + _0x322ac2
      });
      _0x5c8c2a();
      return;
    }
    if (_0x2c260f.type === "resize") {
      _0x5887c1 = resizeRectFromHandle(_0x2c260f.startRect, _0x2c260f.handle, _0x4446b9, _0x322ac2);
      _0x5c8c2a();
    }
  };
  const _0x2496b0 = () => {
    _0xc435a5();
  };
  const _0x176453 = (event, _0x49aa22) => {
    event.preventDefault();
    _0xf3f031(event);
    _0xeec90d = event.pointerId;
    _0x2c260f = {
      ..._0x49aa22,
      startX: event.clientX,
      startY: event.clientY
    };
    element.setPointerCapture?.(event.pointerId);
    element.addEventListener("pointermove", _0x2e5a76);
    element.addEventListener("pointerup", _0x2496b0, {
      once: true
    });
  };
  const _0x4fb98a = async () => {
    if (_0x688268 || _0x34ef3d !== "selected" || !_0x5887c1) {
      return;
    }
    _0x688268 = true;
    _0x2d9238("busy");
    element5.classList.add("is-busy");
    try {
      const _0xf67a2d = _0x307574 || (await _0x438c2f);
      const _0x466717 = await cropScreenshotToBlob(_0x1ec53d, _0x5887c1, _0xf67a2d, windowScreenOrigin);
      if (!_0x466717) {
        throw new Error("empty screenshot crop");
      }
      await _0x1917fe(_0x466717, "image/png", {
        name: t("canvasScreenshot.nodeName"),
        typeSlug: "screenshot"
      });
      _0x2ca725();
      _0x4c0d06?.(t("canvasScreenshot.added"), "success");
    } catch (error_43856e) {
      console.warn("[canvasScreenshot] crop failed:", error_43856e);
      _0x2ca725();
      _0x4c0d06?.(t("canvasScreenshot.addFailed"), "error");
    }
  };
  function _0x46ae72(event) {
    if (event.key !== "Escape") {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0x2fdbce();
  }
  function _0x34283a(event_51f9ea) {
    event_51f9ea.preventDefault();
    event_51f9ea.stopPropagation();
    if (_0x34ef3d === "idle") {
      _0x2fdbce();
      return;
    }
    _0x39c9c5();
  }
  element.addEventListener("pointermove", _0xbcfcb9 => {
    if (_0x34ef3d !== "idle" || !_0x307574) {
      return;
    }
    drawMagnifier({
      magnifier: element8,
      canvas: element9,
      meta: element10,
      image: _0x307574,
      capture: _0x1ec53d,
      event: _0xbcfcb9,
      screenOrigin: _0xf3f031(_0xbcfcb9)
    });
  });
  element.addEventListener("pointerdown", event => {
    if (event.button === 2) {
      event.preventDefault();
      if (_0x34ef3d === "idle") {
        _0x2fdbce();
      } else {
        _0x39c9c5();
      }
      return;
    }
    if (event.button !== 0 || _0x688268) {
      return;
    }
    const handle = event.target?.dataset?.handle || "";
    if (_0x34ef3d === "selected" && handle && _0x5887c1) {
      _0x176453(event, {
        type: "resize",
        handle: handle,
        startRect: {
          ..._0x5887c1
        }
      });
      return;
    }
    if (_0x34ef3d === "selected" && event.target === element4 && _0x5887c1) {
      _0x176453(event, {
        type: "move",
        startRect: {
          ..._0x5887c1
        }
      });
      return;
    }
    if (event.target !== element && event.target !== element2) {
      return;
    }
    element5.classList.remove("is-active");
    _0x2d9238("selecting");
    _0x5887c1 = applySelectionRect(element4, {
      left: event.clientX,
      top: event.clientY,
      width: 0,
      height: 0
    });
    _0x176453(event, {
      type: "select"
    });
  });
  element5.addEventListener("pointerdown", event_c79b7d => {
    event_c79b7d.stopPropagation();
  });
  element6.addEventListener("click", event_590070 => {
    event_590070.preventDefault();
    event_590070.stopPropagation();
    _0x4fb98a();
  });
  element7.addEventListener("click", event_1e4449 => {
    event_1e4449.preventDefault();
    event_1e4449.stopPropagation();
    _0x2fdbce();
  });
  globalThis.window?.addEventListener?.("keydown", _0x46ae72, true);
  element.addEventListener("contextmenu", _0x34283a, true);
  return true;
}
