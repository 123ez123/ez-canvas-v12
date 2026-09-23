export function formatPersonReplacementPersonLabel(_0x4290fc = 0) {
  let _0x5d0f39 = Math.max(0, Math.trunc(Number(_0x4290fc) || 0));
  let _0xcede71 = "";
  do {
    _0xcede71 = String.fromCharCode(65 + _0x5d0f39 % 26) + _0xcede71;
    _0x5d0f39 = Math.floor(_0x5d0f39 / 26) - 1;
  } while (_0x5d0f39 >= 0);
  return "人物" + _0xcede71;
}
function labelIndex(_0xb9b95c) {
  const _0x4236a1 = /^人物([A-Z]+)$/u.exec(String(_0xb9b95c || ""))?.[1];
  if (!_0x4236a1) {
    return null;
  }
  const _0x27ef7c = [..._0x4236a1].reduce((_0x2ef3d3, _0x2469f9) => _0x2ef3d3 * 26 + _0x2469f9.charCodeAt(0) - 64, 0) - 1;
  if (Number.isSafeInteger(_0x27ef7c)) {
    return _0x27ef7c;
  } else {
    return null;
  }
}
export function resolvePersonReplacementPromptLabel(_0x59cd3b = {}) {
  return formatPersonReplacementPersonLabel(labelIndex(_0x59cd3b.label) ?? _0x59cd3b.promptMarkerIndex);
}
function initialPosition(_0x59f84d) {
  const bbox = _0x59f84d.locator?.bbox || _0x59f84d.bbox;
  if (bbox) {
    return Number(bbox.x) + Number(bbox.width) / 2;
  } else {
    return Infinity;
  }
}
export function assignPersonReplacementPromptIndexes(_0x2b8319 = []) {
  const set = new Set();
  const map = new Map();
  const _0x5797e4 = (_0x12541e, _0x37497c) => {
    if (!Number.isSafeInteger(_0x37497c) || _0x37497c < 0 || set.has(_0x37497c)) {
      return;
    }
    set.add(_0x37497c);
    map.set(_0x12541e, _0x37497c);
  };
  _0x2b8319.forEach(_0x47bb9a => _0x5797e4(_0x47bb9a, _0x47bb9a.promptMarkerIndex));
  _0x2b8319.forEach(_0x4fc97d => {
    if (!map.has(_0x4fc97d)) {
      _0x5797e4(_0x4fc97d, labelIndex(_0x4fc97d.label));
    }
  });
  let _0x356b34 = set.size ? Math.max(...set) + 1 : 0;
  [..._0x2b8319].sort((_0x1c7e15, _0x5b564b) => initialPosition(_0x1c7e15) - initialPosition(_0x5b564b)).forEach(_0x10a060 => {
    if (!map.has(_0x10a060)) {
      map.set(_0x10a060, _0x356b34++);
    }
  });
  return _0x2b8319.map(_0x2009bc => ({
    ..._0x2009bc,
    promptMarkerIndex: map.get(_0x2009bc)
  }));
}
