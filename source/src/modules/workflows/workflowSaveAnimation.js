function getRect(_0x53fb35) {
  const _0xd80393 = _0x53fb35?.getBoundingClientRect?.();
  if (!_0xd80393) {
    return null;
  }
  const _0x22715e = Number(_0xd80393.left ?? 0);
  const _0x1b85c0 = Number(_0xd80393.top ?? 0);
  const _0x18e988 = Number(_0xd80393.width);
  const _0x589004 = Number(_0xd80393.height);
  const _0x12d401 = Number(_0xd80393.right);
  const _0xb3fe0b = Number(_0xd80393.bottom);
  const _0x444cc9 = Number.isFinite(_0x18e988) && _0x18e988 > 0 ? _0x18e988 : Number.isFinite(_0x12d401) ? _0x12d401 - _0x22715e : 0;
  const _0x580fd7 = Number.isFinite(_0x589004) && _0x589004 > 0 ? _0x589004 : Number.isFinite(_0xb3fe0b) ? _0xb3fe0b - _0x1b85c0 : 0;
  if (!Number.isFinite(_0x22715e) || !Number.isFinite(_0x1b85c0) || !Number.isFinite(_0x444cc9) || !Number.isFinite(_0x580fd7) || _0x444cc9 <= 0 || _0x580fd7 <= 0) {
    return null;
  }
  return {
    left: _0x22715e,
    top: _0x1b85c0,
    width: _0x444cc9,
    height: _0x580fd7,
    right: _0x22715e + _0x444cc9,
    bottom: _0x1b85c0 + _0x580fd7
  };
}
function stripDuplicateIds(element_2d3a36) {
  if (!element_2d3a36) {
    return;
  }
  if (element_2d3a36.id && typeof element_2d3a36.removeAttribute === "function") {
    element_2d3a36.removeAttribute("id");
  }
  element_2d3a36.querySelectorAll?.("[id]")?.forEach(element_36c625 => {
    element_36c625.removeAttribute?.("id");
  });
}
export function playWorkflowSaveFly({
  sourceEl: _0x4a5f9c,
  targetEl = null,
  documentRef = globalThis.document,
  windowRef = globalThis.window
} = {}) {
  const ownerDocument = documentRef || _0x4a5f9c?.ownerDocument || globalThis.document;
  const window = windowRef || globalThis.window;
  if (!ownerDocument?.body || !_0x4a5f9c || !window) {
    return null;
  }
  const matches = window.matchMedia?.("(prefers-reduced-motion: reduce)")?.matches;
  if (matches) {
    return null;
  }
  const rect = getRect(_0x4a5f9c);
  const _0x347228 = targetEl || ownerDocument.getElementById?.("btnWorkflows");
  const rect2 = getRect(_0x347228);
  if (!rect || !rect2) {
    return null;
  }
  const element = ownerDocument.createElement("div");
  element.className = "v2-workflow-save-fly";
  element.style.left = rect.left + "px";
  element.style.top = rect.top + "px";
  element.style.width = rect.width + "px";
  element.style.height = rect.height + "px";
  const _0x5414e3 = _0x4a5f9c.cloneNode?.(true);
  if (_0x5414e3) {
    stripDuplicateIds(_0x5414e3);
    element.appendChild(_0x5414e3);
  }
  ownerDocument.body.appendChild(element);
  const _0x57352d = rect.left + rect.width / 2;
  const _0x12f1bb = rect.top + rect.height / 2;
  const _0x15cea5 = rect2.left + rect2.width / 2;
  const _0x324cc7 = rect2.top + rect2.height / 2;
  const _0x4a37d9 = _0x15cea5 - _0x57352d;
  const _0x49d6bd = _0x324cc7 - _0x12f1bb;
  const _0x457780 = (() => {
    let _0x3a94b6 = false;
    return () => {
      if (_0x3a94b6) {
        return;
      }
      _0x3a94b6 = true;
      element.remove?.();
      _0x347228?.animate?.([{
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
    };
  })();
  if (typeof element.animate === "function") {
    const _0xc77111 = element.animate([{
      transform: "translate(0,0) scale(1)",
      opacity: 1
    }, {
      transform: "translate(" + _0x4a37d9 + "px," + _0x49d6bd + "px) scale(0.12)",
      opacity: 0.2
    }], {
      duration: 520,
      easing: "cubic-bezier(0.2, 0, 0, 1)"
    });
    _0xc77111.onfinish = _0x457780;
    _0xc77111.oncancel = _0x457780;
    return {
      fly: element,
      animation: _0xc77111
    };
  }
  window.setTimeout?.(_0x457780, 520);
  return {
    fly: element,
    animation: null
  };
}
