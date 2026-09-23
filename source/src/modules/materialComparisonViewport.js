const MIN_ZOOM = 0.25;
const MAX_ZOOM = 6;
const WHEEL_ZOOM_INTENSITY = 0.0015;
function clamp(_0x2d3836, _0x4f1dde, _0x11554e) {
  return Math.min(_0x11554e, Math.max(_0x4f1dde, Number(_0x2d3836) || 0));
}
function fitAspectWithin(_0x35edb4, node) {
  const _0x2fef5f = Math.min(node.width, node.height * _0x35edb4);
  const _0x32c9fd = _0x2fef5f / _0x35edb4;
  return {
    width: _0x2fef5f,
    height: _0x32c9fd,
    area: _0x2fef5f * _0x32c9fd
  };
}
export function createMaterialComparisonViewport({
  state: _0x2bb237,
  main: element_2d4fc0,
  stage: element_294fbd,
  stageShell: _0x40d9a3,
  viewport: _0x1645fa,
  windowObject: _0x236df3
}) {
  let _0x56b67a = null;
  let _0x4bbac7 = null;
  let _0x826a2 = false;
  function _0x11a157() {
    const _0x23903b = element_2d4fc0.getBoundingClientRect?.();
    const _0x275827 = _0x236df3?.getComputedStyle?.(_0x40d9a3);
    const _0x3deb45 = {
      width: Math.max(1, Number(element_2d4fc0.clientWidth || _0x23903b?.width || _0x236df3?.innerWidth || 0) - (parseFloat(_0x275827?.paddingLeft) || 0) - (parseFloat(_0x275827?.paddingRight) || 0)),
      height: Math.max(1, Number(element_2d4fc0.clientHeight || _0x23903b?.height || _0x236df3?.innerHeight || 0) - (parseFloat(_0x275827?.paddingTop) || 0) - (parseFloat(_0x275827?.paddingBottom) || 0))
    };
    const _0x4438d5 = _0x2bb237.leftAspectRatio > 0 ? _0x2bb237.leftAspectRatio : 1;
    const _0x489267 = _0x2bb237.rightAspectRatio > 0 ? _0x2bb237.rightAspectRatio : 1;
    const _0x458683 = fitAspectWithin(_0x4438d5, _0x3deb45);
    const _0x2118e2 = fitAspectWithin(_0x489267, _0x3deb45);
    const _0x3c1bec = _0x2bb237.mode === "side-by-side" ? fitAspectWithin(_0x4438d5 + _0x489267, _0x3deb45) : _0x458683.area >= _0x2118e2.area ? _0x458683 : _0x2118e2;
    _0x2bb237.stageWidth = Math.max(1, _0x3c1bec.width * _0x2bb237.zoom);
    _0x2bb237.stageHeight = Math.max(1, _0x3c1bec.height * _0x2bb237.zoom);
    element_294fbd.style.setProperty("--material-comparison-stage-width", Math.round(_0x2bb237.stageWidth * 100) / 100 + "px");
    element_294fbd.style.setProperty("--material-comparison-stage-height", Math.round(_0x2bb237.stageHeight * 100) / 100 + "px");
    element_294fbd.dataset.zoom = String(Math.round(_0x2bb237.zoom * 1000) / 1000);
  }
  function _0x455367() {
    if (_0x826a2) {
      return;
    }
    const _0x47b20c = element_2d4fc0.getBoundingClientRect?.();
    const _0x23d8aa = element_294fbd.getBoundingClientRect?.();
    if (!_0x47b20c || !_0x23d8aa) {
      return;
    }
    const _0x284c08 = Number(element_2d4fc0.clientWidth || _0x47b20c.width);
    const _0x23a2be = Number(element_2d4fc0.clientHeight || _0x47b20c.height);
    const _0x5ceb4e = _0x284c08 * _0x2bb237.dividerPercent / 100;
    const _0x379fb6 = clamp((_0x47b20c.left + _0x5ceb4e - _0x23d8aa.left - Number(element_294fbd.clientLeft || 0)) / Math.max(1, Number(element_294fbd.clientWidth || _0x23d8aa.width)) * 100, 0, 100);
    _0x1645fa.style.setProperty("--material-comparison-divider-x", _0x5ceb4e + "px");
    _0x1645fa.style.setProperty("--material-comparison-divider-height", _0x23a2be + "px");
    element_294fbd.style.setProperty("--material-comparison-divider", _0x379fb6 + "%");
  }
  function _0x3cdeee() {
    if (_0x826a2) {
      return;
    }
    _0x11a157();
    _0x455367();
  }
  function _0x1c1803() {
    _0x56b67a = null;
    if (_0x826a2 || !_0x4bbac7) {
      return;
    }
    const {
      zoom: zoom,
      clientX: clientX,
      clientY: clientY
    } = _0x4bbac7;
    _0x4bbac7 = null;
    if (zoom === _0x2bb237.zoom) {
      return;
    }
    const _0x1a411a = element_294fbd.getBoundingClientRect?.();
    const _0x1d0906 = clamp((clientX - Number(_0x1a411a?.left || 0)) / Math.max(1, Number(_0x1a411a?.width || 0)), 0, 1);
    const _0x359584 = clamp((clientY - Number(_0x1a411a?.top || 0)) / Math.max(1, Number(_0x1a411a?.height || 0)), 0, 1);
    _0x2bb237.zoom = zoom;
    _0x11a157();
    const _0xc5bc28 = element_294fbd.getBoundingClientRect?.();
    if (_0x1a411a && _0xc5bc28) {
      const _0x2bf2e6 = Number(element_2d4fc0.scrollLeft || 0) + _0xc5bc28.left + _0xc5bc28.width * _0x1d0906 - clientX;
      const _0x2c1b3b = Number(element_2d4fc0.scrollTop || 0) + _0xc5bc28.top + _0xc5bc28.height * _0x359584 - clientY;
      element_2d4fc0.scrollLeft = _0x2bf2e6;
      element_2d4fc0.scrollTop = _0x2c1b3b;
    }
    _0x455367();
  }
  function _0x198418() {
    if (_0x56b67a !== null) {
      _0x236df3?.cancelAnimationFrame?.(_0x56b67a);
    }
    _0x56b67a = null;
    _0x4bbac7 = null;
  }
  return {
    syncGeometry: _0x3cdeee,
    syncDivider: _0x455367,
    zoomBy(event) {
      if (_0x826a2) {
        return;
      }
      const _0x9c1548 = Number(event?.deltaY || event?.deltaX || 0);
      if (!_0x9c1548) {
        return;
      }
      event.preventDefault?.();
      event.stopPropagation?.();
      const zoom = _0x4bbac7?.zoom ?? _0x2bb237.zoom;
      const _0xc4513c = Math.round(clamp(zoom * Math.exp(-_0x9c1548 * WHEEL_ZOOM_INTENSITY), MIN_ZOOM, MAX_ZOOM) * 1000) / 1000;
      _0x4bbac7 = {
        zoom: _0xc4513c,
        clientX: Number(event.clientX) || 0,
        clientY: Number(event.clientY) || 0
      };
      if (_0x56b67a !== null) {
        return;
      }
      if (typeof _0x236df3?.requestAnimationFrame === "function") {
        _0x56b67a = _0x236df3.requestAnimationFrame(_0x1c1803);
      } else {
        _0x1c1803();
      }
    },
    cancelZoom: _0x198418,
    dispose() {
      _0x826a2 = true;
      _0x198418();
    }
  };
}
