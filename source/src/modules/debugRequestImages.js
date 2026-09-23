import { resolveDebugImageSource } from "../utils/debugImagePreview.js";
export function renderDebugRequestImages(element_1c48e6, _0xb0ad51, _0x57186b = [], element_398bf6) {
  const ownerDocument = element_1c48e6.ownerDocument;
  element_398bf6.hidden = true;
  element_398bf6.replaceChildren();
  element_1c48e6.replaceChildren();
  let _0x35572b = 0;
  _0x57186b.forEach(_0x5e00cf => {
    const debugImageSource = resolveDebugImageSource(_0x5e00cf.src);
    if (!debugImageSource || _0x5e00cf.start < _0x35572b || _0x5e00cf.end > _0xb0ad51.length || _0x5e00cf.end <= _0x5e00cf.start) {
      return;
    }
    element_1c48e6.append(ownerDocument.createTextNode(_0xb0ad51.slice(_0x35572b, _0x5e00cf.start)));
    const element = ownerDocument.createElement("span");
    element.className = "request-debug-image-row";
    const element2 = ownerDocument.createElement("span");
    element2.className = "request-debug-thumbnail";
    element2.tabIndex = 0;
    element2.setAttribute("role", "img");
    element2.setAttribute("aria-label", _0x5e00cf.label + " · " + _0x5e00cf.path);
    element2.dataset.label = _0x5e00cf.label;
    element2.dataset.state = "loading";
    const element3 = ownerDocument.createElement("img");
    element3.alt = "";
    element3.loading = "lazy";
    element3.decoding = "async";
    element3.referrerPolicy = "no-referrer";
    element3.draggable = false;
    element3.addEventListener("load", () => {
      element2.dataset.state = "ready";
    });
    element3.addEventListener("error", () => {
      element2.dataset.state = "error";
      element2.setAttribute("aria-label", _0x5e00cf.label + " · 图片加载失败 · " + _0x5e00cf.path);
    });
    element3.src = debugImageSource;
    element2.append(element3);
    const _0x1ff6b8 = () => {
      if (element2.dataset.state !== "ready") {
        return;
      }
      const element_4d3be0 = element3.cloneNode();
      element_4d3be0.removeAttribute("loading");
      element_4d3be0.alt = _0x5e00cf.label;
      element_398bf6.replaceChildren(element_4d3be0);
      element_398bf6.hidden = false;
    };
    const _0x1237ac = () => {
      element_398bf6.hidden = true;
      element_398bf6.replaceChildren();
    };
    element2.addEventListener("mouseenter", _0x1ff6b8);
    element2.addEventListener("mouseleave", _0x1237ac);
    element2.addEventListener("focus", _0x1ff6b8);
    element2.addEventListener("blur", _0x1237ac);
    const element4 = ownerDocument.createElement("span");
    element4.className = "request-debug-image-value";
    element4.textContent = _0xb0ad51.slice(_0x5e00cf.start, _0x5e00cf.end);
    element.append(element2, element4);
    element_1c48e6.append(element);
    _0x35572b = _0x5e00cf.end;
  });
  element_1c48e6.append(ownerDocument.createTextNode(_0xb0ad51.slice(_0x35572b)));
}
