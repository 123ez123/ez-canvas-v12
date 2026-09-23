import { resolveCanvasImageSourceUrl } from "../services/canvasMediaLocalService.js";
import { firstNonEmpty } from "../utils/validators.js";
const caches = new WeakMap();
export function getComparisonOriginalKey(_0x45a87d) {
  const _0x36e452 = Array.isArray(_0x45a87d?.images) ? _0x45a87d.images[_0x45a87d.mainImageIndex || 0] : null;
  const _0x664126 = firstNonEmpty(_0x36e452?.sourceId, _0x45a87d?.sourceId);
  const canvasImageSourceUrl = resolveCanvasImageSourceUrl(_0x36e452) || resolveCanvasImageSourceUrl(_0x45a87d);
  if (_0x664126 || canvasImageSourceUrl) {
    return JSON.stringify([_0x664126, canvasImageSourceUrl]);
  } else {
    return "";
  }
}
export function createComparisonImageCache({
  maxBytes = 268435456,
  maxEntries = 4,
  ttlMs = 120000,
  now = Date.now,
  schedule = setTimeout,
  cancel = clearTimeout,
  revoke = _0x13c50f => URL.revokeObjectURL(_0x13c50f)
} = {}) {
  const map = new Map();
  let _0x510853 = 0;
  let _0x43af66 = null;
  let _0x3da0b7 = 0;
  function _0x7a4a5b(_0x94afc, _0x324471 = "") {
    const _0x194af1 = map.get(_0x94afc);
    if (!_0x194af1) {
      return;
    }
    map.delete(_0x94afc);
    _0x510853 -= _0x194af1.bytes;
    _0x194af1.image.removeAttribute?.("src");
    if (_0x194af1.revokeUrlOnClose && _0x194af1.url !== _0x324471) {
      revoke(_0x194af1.url);
    }
  }
  function _0x5e71f5() {
    for (const [_0x479626, _0x3f1eb2] of map) {
      if (_0x3f1eb2.expiresAt <= now()) {
        _0x7a4a5b(_0x479626);
      }
    }
  }
  function _0x5ab955() {
    if (_0x43af66 !== null) {
      cancel(_0x43af66);
    }
    _0x43af66 = null;
    if (!map.size) {
      return;
    }
    const _0x54d354 = Math.min(...[...map.values()].map(_0x16ce3b => _0x16ce3b.expiresAt));
    _0x43af66 = schedule(() => {
      _0x5e71f5();
      _0x5ab955();
    }, Math.max(1, _0x54d354 - now()));
    _0x43af66?.unref?.();
  }
  function _0x516d2f() {
    _0x3da0b7++;
    for (const _0x5e80a9 of map.keys()) {
      _0x7a4a5b(_0x5e80a9);
    }
    _0x5ab955();
  }
  return {
    get generation() {
      return _0x3da0b7;
    },
    clear: _0x516d2f,
    take(_0x211381) {
      _0x5e71f5();
      const _0xea0bf0 = map.get(_0x211381);
      if (_0xea0bf0) {
        map.delete(_0x211381);
        _0x510853 -= _0xea0bf0.bytes;
      }
      _0x5ab955();
      return _0xea0bf0 || null;
    },
    put(_0x4b8e8a, _0x50e9e9, _0x3abc16 = _0x3da0b7) {
      const {
        image: image,
        url: url
      } = _0x50e9e9;
      const _0x24e5d7 = Number(image?.naturalWidth) * Number(image?.naturalHeight) * 4;
      if (_0x3abc16 !== _0x3da0b7 || !_0x4b8e8a || !url || !image?.complete || !Number.isFinite(_0x24e5d7) || _0x24e5d7 <= 0 || _0x24e5d7 > maxBytes || maxEntries < 1) {
        return false;
      }
      _0x5e71f5();
      if (map.get(_0x4b8e8a)?.image === image) {
        return true;
      }
      const _0x17975a = map.get(_0x4b8e8a);
      const revokeUrlOnClose = _0x50e9e9.revokeUrlOnClose || _0x17975a?.url === url && _0x17975a.revokeUrlOnClose;
      _0x7a4a5b(_0x4b8e8a, url);
      while (map.size && (_0x510853 + _0x24e5d7 > maxBytes || map.size >= maxEntries)) {
        _0x7a4a5b(map.keys().next().value);
      }
      image.remove?.();
      map.set(_0x4b8e8a, {
        ..._0x50e9e9,
        revokeUrlOnClose: revokeUrlOnClose,
        bytes: _0x24e5d7,
        expiresAt: now() + ttlMs
      });
      _0x510853 += _0x24e5d7;
      _0x5ab955();
      return true;
    }
  };
}
export function getComparisonImageCache(_0x30575b) {
  let _0x47a54b = caches.get(_0x30575b);
  if (!_0x47a54b) {
    _0x47a54b = createComparisonImageCache();
    caches.set(_0x30575b, _0x47a54b);
    _0x30575b.defaultView?.addEventListener("aicanvas:active-canvas-changed", _0x47a54b.clear);
    _0x30575b.defaultView?.addEventListener("pagehide", _0x47a54b.clear);
  }
  return _0x47a54b;
}
