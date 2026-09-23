import { maskDebugPayloadSecrets } from "../utils/debugRequestMasking.js";
import { DEBUG_WRENCH_ICON_HTML } from "../utils/debugRequestPreview.js";
import { buildDebugJsonPreview } from "../utils/debugImagePreview.js";
import { renderDebugRequestImages } from "./debugRequestImages.js";
const windows = new WeakMap();
const rememberedBounds = new WeakMap();
const BOUNDS_STORAGE_KEY = "aicanvas.request-debug-window.bounds.v1";
function readWindowBounds(_0x3e0e37) {
  if (rememberedBounds.has(_0x3e0e37)) {
    return rememberedBounds.get(_0x3e0e37);
  }
  try {
    const _0x223b4c = JSON.parse(_0x3e0e37.localStorage?.getItem(BOUNDS_STORAGE_KEY) || "null");
    if (_0x223b4c && ["left", "top", "width", "height"].every(_0x599413 => Number.isFinite(_0x223b4c[_0x599413])) && _0x223b4c.width > 0 && _0x223b4c.height > 0) {
      return _0x223b4c;
    }
  } catch {}
  return null;
}
export const DEBUG_GEAR_ICON = "<svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\"><path d=\"m9 3-.6 2.2-2 .9-2-.6-2 3.4 1.5 1.6v2.3L2.4 15l2 3.4 2-.6 2 .9L9 21h4l.6-2.3 2-.9 2 .6 2-3.4-1.5-1.6v-2.3l1.5-1.6-2-3.4-2 .6-2-.9L13 3Z\"/><circle cx=\"11\" cy=\"12\" r=\"3\"/></svg>";
export function isRequestDebugEnabled(_0x18f06c = globalThis.window) {
  return _0x18f06c?.DEV_MODE === true;
}
export function renderRequestDebugButton(_0x13e6f1 = "") {
  return "<button type=\"button\" class=\"request-debug-trigger debug-wrench-btn\" aria-label=\"调试请求\" data-tooltip=\"预览生成提示词和请求参数\" " + _0x13e6f1 + ">" + DEBUG_GEAR_ICON + "</button>";
}
export function closeDebugRequestWindow(_0x466867 = globalThis.document) {
  windows.get(_0x466867)?.close();
}
export function openDebugRequestWindow({
  documentObject = globalThis.document,
  windowObject = documentObject?.defaultView || globalThis.window,
  title = "API 请求调试",
  subtitle = "",
  outputText: _0x5cdac5,
  payload: _0x3fe303,
  tabs: _0xed68af,
  images: _0xf41945,
  prepare: _0x7ef24,
  requireDeveloperMode = true
} = {}) {
  if (!documentObject?.body || requireDeveloperMode && !isRequestDebugEnabled(windowObject)) {
    return null;
  }
  closeDebugRequestWindow(documentObject);
  const activeElement = documentObject.activeElement;
  const element = documentObject.createElement("section");
  element.className = "request-debug-window";
  element.setAttribute("role", "dialog");
  element.setAttribute("aria-label", title);
  element.innerHTML = "<header class=\"request-debug-header\"><strong></strong><button type=\"button\" aria-label=\"关闭调试窗口\">×</button></header><p class=\"request-debug-subtitle\"></p><nav class=\"request-debug-tabs\"></nav><pre class=\"request-debug-code custom-scrollbar\" tabindex=\"0\"></pre><footer><span role=\"status\"></span><button type=\"button\">复制当前内容</button></footer>";
  element.querySelector("strong").textContent = title;
  element.querySelector(".request-debug-subtitle").textContent = subtitle;
  const _0x59831e = element.querySelector("pre");
  const element_214ed8 = element.querySelector("nav");
  const _0x559616 = element.querySelector("[role=\"status\"]");
  const _0x4689e0 = element.querySelector("footer button");
  const element2 = documentObject.createElement("div");
  element2.className = "request-debug-image-preview";
  element2.hidden = true;
  element.append(element2);
  let _0x542584 = "";
  let _0x3c8e2a = false;
  let _0x47eec2 = null;
  let _0x4259c3 = null;
  const _0x3bce4d = [];
  const _0x21c3b6 = (element_52a599, _0x2fff5a, _0x344dd9, _0x1b869d) => {
    element_52a599.addEventListener(_0x2fff5a, _0x344dd9, _0x1b869d);
    _0x3bce4d.push(() => element_52a599.removeEventListener(_0x2fff5a, _0x344dd9, _0x1b869d));
  };
  const _0x372544 = () => {
    windowObject.clearTimeout(_0x4259c3);
    _0x4259c3 = null;
    if (!element.isConnected) {
      return;
    }
    const boundingClientRect = element.getBoundingClientRect();
    const computedStyle = windowObject.getComputedStyle(element);
    const _0x3983d3 = {
      left: boundingClientRect.left,
      top: boundingClientRect.top,
      width: parseFloat(computedStyle.width),
      height: parseFloat(computedStyle.height)
    };
    if (!(_0x3983d3.width > 0) || !(_0x3983d3.height > 0)) {
      return;
    }
    rememberedBounds.set(windowObject, _0x3983d3);
    try {
      windowObject.localStorage?.setItem(BOUNDS_STORAGE_KEY, JSON.stringify(_0x3983d3));
    } catch {}
  };
  const _0x426a23 = () => {
    windowObject.clearTimeout(_0x4259c3);
    _0x4259c3 = windowObject.setTimeout(_0x372544, 150);
  };
  const _0x4dda71 = () => {
    if (_0x3c8e2a) {
      return;
    }
    _0x372544();
    _0x3c8e2a = true;
    _0x3bce4d.forEach(_0x6beaac => _0x6beaac());
    element.remove();
    windows.delete(documentObject);
    if (activeElement?.isConnected) {
      activeElement.focus?.({
        preventScroll: true
      });
    }
  };
  const _0x1e1f1c = (_0x3d8291, _0x35fb12) => {
    const boundingClientRect = element.getBoundingClientRect();
    element.style.left = Math.max(0, Math.min(_0x3d8291, windowObject.innerWidth - boundingClientRect.width)) + "px";
    element.style.top = Math.max(0, Math.min(_0x35fb12, windowObject.innerHeight - boundingClientRect.height)) + "px";
    element.style.right = "auto";
  };
  _0x21c3b6(element.querySelector("header button"), "click", _0x4dda71);
  _0x21c3b6(element, "keydown", event => {
    event.stopPropagation();
    if (event.key === "Escape") {
      event.preventDefault();
      _0x4dda71();
    }
    if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === "a" && event.target === _0x59831e) {
      event.preventDefault();
      const range = documentObject.createRange();
      range.selectNodeContents(_0x59831e);
      const selection = windowObject.getSelection();
      selection.removeAllRanges();
      selection.addRange(range);
    }
  });
  _0x21c3b6(element, "pointerdown", event_5cb4de => event_5cb4de.stopPropagation());
  _0x21c3b6(element, "wheel", event_376142 => event_376142.stopPropagation(), {
    passive: true
  });
  _0x21c3b6(_0x59831e, "scroll", () => {
    element2.hidden = true;
    element2.replaceChildren();
  }, {
    passive: true
  });
  _0x21c3b6(element.querySelector("header"), "pointerdown", event => {
    if (event.button !== 0 || event.target.closest("button")) {
      return;
    }
    event.preventDefault();
    const boundingClientRect = element.getBoundingClientRect();
    _0x47eec2 = {
      x: event.clientX - boundingClientRect.left,
      y: event.clientY - boundingClientRect.top
    };
  });
  _0x21c3b6(windowObject, "pointermove", event => {
    if (_0x47eec2) {
      _0x1e1f1c(event.clientX - _0x47eec2.x, event.clientY - _0x47eec2.y);
    }
  });
  _0x21c3b6(windowObject, "pointerup", () => {
    if (_0x47eec2) {
      _0x372544();
    }
    _0x47eec2 = null;
  });
  _0x21c3b6(windowObject, "pointercancel", () => {
    if (_0x47eec2) {
      _0x372544();
    }
    _0x47eec2 = null;
  });
  _0x21c3b6(windowObject, "pagehide", _0x372544);
  _0x21c3b6(windowObject, "resize", () => {
    const boundingClientRect = element.getBoundingClientRect();
    _0x1e1f1c(boundingClientRect.left, boundingClientRect.top);
  });
  _0x21c3b6(windowObject, "dev-mode-changed", () => {
    if (!isRequestDebugEnabled(windowObject)) {
      _0x4dda71();
    }
  });
  _0x21c3b6(_0x4689e0, "click", async () => {
    try {
      await windowObject.navigator.clipboard.writeText(_0x542584);
      if (!_0x3c8e2a) {
        _0x559616.textContent = "已复制";
      }
    } catch {
      if (!_0x3c8e2a) {
        _0x559616.textContent = "复制失败，可选择文本手动复制";
      }
    }
  });
  const _0x63fefd = (_0x534100 = {}) => {
    if (_0x3c8e2a) {
      return;
    }
    element.removeAttribute("aria-busy");
    _0x4689e0.disabled = false;
    _0x559616.textContent = "只读预览 · 未提交生成";
    const tabs = _0x534100.tabs || [{
      label: "请求参数",
      ...(_0x534100.outputText != null ? {
        content: _0x534100.outputText,
        images: _0x534100.images
      } : buildDebugJsonPreview(maskDebugPayloadSecrets(_0x534100.payload || {})))
    }];
    element_214ed8.replaceChildren();
    tabs.forEach((_0x3500ab, _0x58badc) => {
      const element3 = documentObject.createElement("button");
      element3.type = "button";
      element3.textContent = _0x3500ab.label;
      element3.addEventListener("click", () => {
        _0x542584 = _0x3500ab.content || "";
        renderDebugRequestImages(_0x59831e, _0x542584, _0x3500ab.images, element2);
        element_214ed8.querySelectorAll("button").forEach(element_1bf1f1 => element_1bf1f1.setAttribute("aria-pressed", String(element_1bf1f1 === element3)));
      });
      element_214ed8.append(element3);
      if (!_0x58badc) {
        element3.click();
      }
    });
  };
  documentObject.body.append(element);
  const windowBounds = readWindowBounds(windowObject);
  if (windowBounds) {
    element.style.width = windowBounds.width + "px";
    element.style.height = windowBounds.height + "px";
    _0x1e1f1c(windowBounds.left, windowBounds.top);
  }
  if (windowObject.ResizeObserver) {
    const resizeObserver = new windowObject.ResizeObserver(() => {
      if (!_0x3c8e2a) {
        const boundingClientRect = element.getBoundingClientRect();
        _0x1e1f1c(boundingClientRect.left, boundingClientRect.top);
        _0x426a23();
      }
    });
    resizeObserver.observe(element);
    _0x3bce4d.push(() => resizeObserver.disconnect());
  }
  windows.set(documentObject, {
    close: _0x4dda71,
    root: element
  });
  element.querySelector("header button").focus({
    preventScroll: true
  });
  if (_0x7ef24) {
    element.setAttribute("aria-busy", "true");
    _0x59831e.textContent = "正在组装调试内容…";
    _0x4689e0.disabled = true;
    _0x559616.innerHTML = DEBUG_WRENCH_ICON_HTML;
    Promise.resolve().then(_0x7ef24).then(_0x63fefd, _0x4cff7c => {
      _0x63fefd({
        outputText: _0x4cff7c?.message || "请求预览失败"
      });
      if (!_0x3c8e2a) {
        _0x559616.textContent = "组装失败 · 未提交生成";
      }
    });
  } else {
    _0x63fefd({
      outputText: _0x5cdac5,
      payload: _0x3fe303,
      tabs: _0xed68af,
      images: _0xf41945
    });
  }
  return {
    root: element,
    close: _0x4dda71,
    update: _0x63fefd
  };
}
