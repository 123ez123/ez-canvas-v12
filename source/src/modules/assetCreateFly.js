export function playAssetCreateFly({
  fromElement = null,
  fromRect = null,
  contentElement = null,
  toElement = null,
  documentObject = globalThis.document,
  windowObject = globalThis.window
} = {}) {
  const matches = windowObject?.matchMedia?.("(prefers-reduced-motion: reduce)")?.matches;
  if (matches || !documentObject?.body || !toElement) {
    return null;
  }
  const _0x34e381 = fromRect || fromElement?.getBoundingClientRect?.();
  const _0x42af7b = toElement.getBoundingClientRect?.();
  const _0x37f6b6 = contentElement || fromElement;
  if (!_0x37f6b6?.cloneNode || !_0x34e381?.width || !_0x34e381?.height || !_0x42af7b) {
    return null;
  }
  const element = documentObject.createElement("div");
  element.className = "v2-asset-create-fly";
  element.style.left = _0x34e381.left + "px";
  element.style.top = _0x34e381.top + "px";
  element.style.width = _0x34e381.width + "px";
  element.style.height = _0x34e381.height + "px";
  const element_10597b = _0x37f6b6.cloneNode(true);
  if (element_10597b?.id) {
    element_10597b.removeAttribute("id");
  }
  element.appendChild(element_10597b);
  documentObject.body.appendChild(element);
  if (typeof element.animate !== "function") {
    element.remove();
    return null;
  }
  const _0x4da8 = _0x34e381.left + _0x34e381.width / 2;
  const _0x139762 = _0x34e381.top + _0x34e381.height / 2;
  const _0x485069 = _0x42af7b.left + _0x42af7b.width / 2;
  const _0x2f96a8 = _0x42af7b.top + _0x42af7b.height / 2;
  const _0xdeb296 = element.animate([{
    transform: "translate(0,0) scale(1)",
    opacity: 1
  }, {
    transform: "translate(" + (_0x485069 - _0x4da8) + "px," + (_0x2f96a8 - _0x139762) + "px) scale(0.12)",
    opacity: 0.2
  }], {
    duration: 520,
    easing: "cubic-bezier(0.2, 0, 0, 1)"
  });
  _0xdeb296.onfinish = () => {
    element.remove();
    if (typeof toElement.animate === "function") {
      toElement.animate([{
        transform: "scale(1)",
        filter: "brightness(1)"
      }, {
        transform: "scale(1.08)",
        filter: "brightness(1.2)"
      }, {
        transform: "scale(1)",
        filter: "brightness(1)"
      }], {
        duration: 260,
        easing: "cubic-bezier(0.2, 0, 0, 1)"
      });
    }
  };
  return element;
}
