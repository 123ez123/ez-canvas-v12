import { loadCursorHotspot } from "../../api/cursorAssetApi.js";
const controllers = new WeakMap();
const EDGE_CURSOR_PROPERTY = "--viewport-edge-cursor";
const EMPTY_CURSOR = "url(\"data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%221%22 height=%221%22/%3E\") 0 0";
export function parseCursorImage(_0x2ced33) {
  const _0x691b44 = String(_0x2ced33).trim().match(/^url\(["']([^"']+)["']\)(?:\s+(\d+)\s+(\d+))?/);
  if (!_0x691b44) {
    return null;
  }
  return {
    url: _0x691b44[1],
    hotspot: _0x691b44[2] == null ? null : {
      x: Number(_0x691b44[2]),
      y: Number(_0x691b44[3])
    }
  };
}
export function cursorCrossesViewport(_0xcfac42, node, node2) {
  const _0x2d6355 = _0xcfac42.x - node.hotspot.x;
  const _0x5937af = _0xcfac42.y - node.hotspot.y;
  if (node.width > 32 || node.height > 32) {
    return _0x2d6355 < 0 || _0x5937af < 0 || _0x2d6355 + node.width > node2.width || _0x5937af + node.height > node2.height;
  } else {
    return false;
  }
}
export function initViewportCursor(_0x5ea4fa = globalThis.document) {
  const defaultView = _0x5ea4fa?.defaultView;
  if (!defaultView?.requestAnimationFrame || !_0x5ea4fa?.createElement) {
    return null;
  }
  if (controllers.has(_0x5ea4fa)) {
    return controllers.get(_0x5ea4fa);
  }
  const documentElement = _0x5ea4fa.documentElement;
  const map = new Map();
  const element = _0x5ea4fa.createElement("div");
  if (typeof element.showPopover !== "function") {
    return null;
  }
  element.className = "viewport-cursor-layer";
  element.setAttribute("popover", "manual");
  element.setAttribute("aria-hidden", "true");
  const element2 = _0x5ea4fa.createElement("img");
  element2.className = "viewport-cursor-image";
  element2.alt = "";
  element2.draggable = false;
  element.appendChild(element2);
  _0x5ea4fa.body.appendChild(element);
  let _0x369080 = null;
  let _0x45ff9a = 0;
  let _0x5f0cf6 = false;
  let _0x5e8861 = false;
  let _0x436149 = null;
  const _0x238401 = [];
  function _0x4272ef(_0x1f239c = true) {
    if (_0x1f239c && documentElement.style.getPropertyValue(EDGE_CURSOR_PROPERTY)) {
      documentElement.style.removeProperty(EDGE_CURSOR_PROPERTY);
    }
    if (_0x5e8861) {
      element.hidePopover();
    }
    _0x5e8861 = false;
  }
  function _0x1e360d() {
    if (!_0x5f0cf6 && _0x369080 && !_0x45ff9a) {
      _0x45ff9a = defaultView.requestAnimationFrame(_0x325894);
    }
  }
  function _0x2a8b4b(_0x4b3779) {
    const cursorImage = parseCursorImage(_0x4b3779);
    if (!cursorImage) {
      return null;
    }
    const _0x25c82e = JSON.stringify(cursorImage);
    if (map.has(_0x25c82e)) {
      return map.get(_0x25c82e);
    }
    const uRL = new URL(cursorImage.url, _0x5ea4fa.baseURI);
    if ((uRL.protocol !== "data:" || !cursorImage.url.startsWith("data:image/svg+xml")) && (uRL.origin !== defaultView.location.origin || !uRL.pathname.endsWith(".cur"))) {
      return null;
    }
    const _0x30e346 = {
      ready: false
    };
    map.set(_0x25c82e, _0x30e346);
    if (map.size > 128) {
      map.delete(map.keys().next().value);
    }
    const image = new defaultView.Image();
    image.src = uRL.href;
    Promise.all([image.decode(), cursorImage.hotspot || loadCursorHotspot(uRL.href)]).then(([, _0x146970]) => {
      if (_0x5f0cf6) {
        return;
      }
      Object.assign(_0x30e346, {
        ready: true,
        source: image,
        hotspot: _0x146970,
        width: image.naturalWidth,
        height: image.naturalHeight
      });
      _0x1e360d();
    }).catch(() => {});
    return _0x30e346;
  }
  function _0x325894() {
    _0x45ff9a = 0;
    if (!_0x369080 || _0x5f0cf6) {
      return _0x4272ef();
    }
    const element_386f82 = _0x5ea4fa.elementFromPoint(_0x369080.x, _0x369080.y);
    if (!element_386f82) {
      return _0x4272ef();
    }
    if (element_386f82 !== _0x436149) {
      mutationObserver.disconnect();
      mutationObserver.observe(documentElement, {
        attributes: true,
        attributeFilter: ["style", "class"]
      });
      mutationObserver.observe(element_386f82, {
        attributes: true,
        attributeFilter: ["style", "class", "disabled"]
      });
      _0x436149 = element_386f82;
    }
    const computedStyle = defaultView.getComputedStyle(element_386f82);
    let cursor = computedStyle.cursor;
    if (element_386f82.offsetWidth > element_386f82.clientWidth || element_386f82.offsetHeight > element_386f82.clientHeight) {
      const boundingClientRect = element_386f82.getBoundingClientRect();
      const _0x377667 = _0x369080.x - boundingClientRect.left;
      const _0x5b8061 = _0x369080.y - boundingClientRect.top;
      const _0xc71a75 = element_386f82.scrollHeight > element_386f82.clientHeight && (_0x377667 < element_386f82.clientLeft || _0x377667 >= element_386f82.clientLeft + element_386f82.clientWidth);
      const _0x944e12 = element_386f82.scrollWidth > element_386f82.clientWidth && _0x5b8061 >= element_386f82.clientTop + element_386f82.clientHeight;
      if (_0xc71a75 || _0x944e12) {
        cursor = defaultView.getComputedStyle(element_386f82, "::-webkit-scrollbar").cursor;
      }
    }
    if ((cursor.match(/url\(/g) || []).length < 2) {
      return _0x4272ef();
    }
    const _0x3a862a = _0x2a8b4b(cursor);
    if (!_0x3a862a?.ready) {
      return _0x4272ef();
    }
    if (documentElement.style.getPropertyValue(EDGE_CURSOR_PROPERTY) !== EMPTY_CURSOR) {
      documentElement.style.setProperty(EDGE_CURSOR_PROPERTY, EMPTY_CURSOR);
    }
    if (!cursorCrossesViewport(_0x369080, _0x3a862a, {
      width: defaultView.innerWidth,
      height: defaultView.innerHeight
    })) {
      return _0x4272ef(false);
    }
    if (element2.src !== _0x3a862a.source.src) {
      element2.src = _0x3a862a.source.src;
      element2.style.width = _0x3a862a.width + "px";
      element2.style.height = _0x3a862a.height + "px";
    }
    element2.style.transform = "translate(" + (_0x369080.x - _0x3a862a.hotspot.x) + "px, " + (_0x369080.y - _0x3a862a.hotspot.y) + "px)";
    if (!_0x5e8861) {
      element.showPopover();
    }
    _0x5e8861 = true;
  }
  function _0x4b9371() {
    _0x369080 = null;
    if (_0x45ff9a) {
      defaultView.cancelAnimationFrame(_0x45ff9a);
    }
    _0x45ff9a = 0;
    _0x4272ef();
  }
  function _0x13948d(element_5cb91b, _0x910606, _0x4c7505) {
    element_5cb91b.addEventListener(_0x910606, _0x4c7505, {
      capture: true,
      passive: true
    });
    _0x238401.push(() => element_5cb91b.removeEventListener(_0x910606, _0x4c7505, true));
  }
  function _0x85fa01(event) {
    if (event.pointerType === "touch") {
      return;
    }
    _0x369080 = {
      x: event.clientX,
      y: event.clientY
    };
    if (event.type === "pointermove" && !_0x5e8861 && !_0x45ff9a && event.target === _0x436149 && _0x369080.x > 128 && _0x369080.y > 128 && _0x369080.x < defaultView.innerWidth - 128 && _0x369080.y < defaultView.innerHeight - 128) {
      return;
    }
    if (_0x45ff9a) {
      defaultView.cancelAnimationFrame(_0x45ff9a);
    }
    _0x325894();
  }
  _0x13948d(_0x5ea4fa, "pointermove", _0x85fa01);
  _0x13948d(_0x5ea4fa, "pointerout", _0x340964 => {
    if (!_0x340964.relatedTarget) {
      _0x4b9371();
    }
  });
  _0x13948d(_0x5ea4fa, "pointercancel", _0x4b9371);
  _0x13948d(_0x5ea4fa, "pointerover", _0x85fa01);
  _0x13948d(_0x5ea4fa, "pointerdown", _0x85fa01);
  _0x13948d(_0x5ea4fa, "pointerup", _0x85fa01);
  _0x13948d(defaultView, "blur", _0x4b9371);
  _0x13948d(_0x5ea4fa, "visibilitychange", () => {
    if (_0x5ea4fa.hidden) {
      _0x4b9371();
    }
  });
  _0x13948d(defaultView, "resize", _0x1e360d);
  _0x13948d(_0x5ea4fa, "scroll", _0x1e360d);
  const mutationObserver = new defaultView.MutationObserver(_0x1e360d);
  mutationObserver.observe(documentElement, {
    attributes: true,
    attributeFilter: ["style", "class"]
  });
  const _0x582244 = {
    preload(_0xa2d0f0) {
      _0xa2d0f0.forEach(_0x2a8b4b);
      _0x1e360d();
    },
    destroy() {
      _0x5f0cf6 = true;
      _0x4b9371();
      _0x238401.forEach(_0xf8a8c2 => _0xf8a8c2());
      mutationObserver.disconnect();
      map.clear();
      element.remove();
      controllers.delete(_0x5ea4fa);
    }
  };
  _0x13948d(defaultView, "pagehide", _0x2295bb => {
    if (_0x2295bb.persisted) {
      _0x4b9371();
    } else {
      _0x582244.destroy();
    }
  });
  controllers.set(_0x5ea4fa, _0x582244);
  return _0x582244;
}
